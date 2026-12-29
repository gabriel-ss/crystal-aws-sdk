module AWS::CodeCommit::Paginators
  class DescribeMergeConflicts
    include ::Iterator(::AWS::CodeCommit::DescribeMergeConflictsResponse)

    @input : ::AWS::CodeCommit::DescribeMergeConflictsRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::DescribeMergeConflictsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_merge_conflicts(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribePullRequestEvents
    include ::Iterator(::AWS::CodeCommit::DescribePullRequestEventsResponse)

    @input : ::AWS::CodeCommit::DescribePullRequestEventsRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::DescribePullRequestEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_pull_request_events(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetBlobDifferences
    include ::Iterator(::AWS::CodeCommit::GetBlobDifferencesResponse)

    @input : ::AWS::CodeCommit::GetBlobDifferencesRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::GetBlobDifferencesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_blob_differences(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetCommentReactions
    include ::Iterator(::AWS::CodeCommit::GetCommentReactionsResponse)

    @input : ::AWS::CodeCommit::GetCommentReactionsRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::GetCommentReactionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_comment_reactions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetCommentsForComparedCommit
    include ::Iterator(::AWS::CodeCommit::GetCommentsForComparedCommitResponse)

    @input : ::AWS::CodeCommit::GetCommentsForComparedCommitRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::GetCommentsForComparedCommitRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_comments_for_compared_commit(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetCommentsForPullRequest
    include ::Iterator(::AWS::CodeCommit::GetCommentsForPullRequestResponse)

    @input : ::AWS::CodeCommit::GetCommentsForPullRequestRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::GetCommentsForPullRequestRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_comments_for_pull_request(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetDifferences
    include ::Iterator(::AWS::CodeCommit::GetDifferencesResponse)

    @input : ::AWS::CodeCommit::GetDifferencesRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::GetDifferencesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_differences(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetMergeConflicts
    include ::Iterator(::AWS::CodeCommit::GetMergeConflictsResponse)

    @input : ::AWS::CodeCommit::GetMergeConflictsRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::GetMergeConflictsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_merge_conflicts(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListApprovalRuleTemplates
    include ::Iterator(::AWS::CodeCommit::ListApprovalRuleTemplatesResponse)

    @input : ::AWS::CodeCommit::ListApprovalRuleTemplatesRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::ListApprovalRuleTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_approval_rule_templates(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAssociatedApprovalRuleTemplatesForRepository
    include ::Iterator(::AWS::CodeCommit::ListAssociatedApprovalRuleTemplatesForRepositoryResponse)

    @input : ::AWS::CodeCommit::ListAssociatedApprovalRuleTemplatesForRepositoryRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::ListAssociatedApprovalRuleTemplatesForRepositoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associated_approval_rule_templates_for_repository(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBranches
    include ::Iterator(::AWS::CodeCommit::ListBranchesResponse)

    @input : ::AWS::CodeCommit::ListBranchesRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::ListBranchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_branches(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListFileCommitHistory
    include ::Iterator(::AWS::CodeCommit::ListFileCommitHistoryResponse)

    @input : ::AWS::CodeCommit::ListFileCommitHistoryRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::ListFileCommitHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_file_commit_history(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPullRequests
    include ::Iterator(::AWS::CodeCommit::ListPullRequestsResponse)

    @input : ::AWS::CodeCommit::ListPullRequestsRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::ListPullRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pull_requests(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRepositories
    include ::Iterator(::AWS::CodeCommit::ListRepositoriesResponse)

    @input : ::AWS::CodeCommit::ListRepositoriesRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::ListRepositoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_repositories(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRepositoriesForApprovalRuleTemplate
    include ::Iterator(::AWS::CodeCommit::ListRepositoriesForApprovalRuleTemplateResponse)

    @input : ::AWS::CodeCommit::ListRepositoriesForApprovalRuleTemplateRequest

    def initialize(@client : ::AWS::CodeCommit::Client, input : ::AWS::CodeCommit::ListRepositoriesForApprovalRuleTemplateRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_repositories_for_approval_rule_template(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end
end

class AWS::CodeCommit::DescribeMergeConflictsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::DescribePullRequestEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::GetBlobDifferencesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::GetCommentReactionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::GetCommentsForComparedCommitRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::GetCommentsForPullRequestRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::GetDifferencesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::GetMergeConflictsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::ListApprovalRuleTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::ListAssociatedApprovalRuleTemplatesForRepositoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::ListBranchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::ListFileCommitHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::ListPullRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::ListRepositoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCommit::ListRepositoriesForApprovalRuleTemplateRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
