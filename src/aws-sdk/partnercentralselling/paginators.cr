module AWS::PartnerCentralSelling::Paginators
  class SearchCustomerAccounts
    include ::Iterator(::AWS::PartnerCentralSelling::SearchCustomerAccountsResponse)

    @input : ::AWS::PartnerCentralSelling::SearchCustomerAccountsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::SearchCustomerAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_customer_accounts(@input)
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

  class ListCustomerAccountBulkJobs
    include ::Iterator(::AWS::PartnerCentralSelling::ListCustomerAccountBulkJobsResponse)

    @input : ::AWS::PartnerCentralSelling::ListCustomerAccountBulkJobsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListCustomerAccountBulkJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_customer_account_bulk_jobs(@input)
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

  class ListCustomerAccountBulkJobResults
    include ::Iterator(::AWS::PartnerCentralSelling::ListCustomerAccountBulkJobResultsResponse)

    @input : ::AWS::PartnerCentralSelling::ListCustomerAccountBulkJobResultsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListCustomerAccountBulkJobResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_customer_account_bulk_job_results(@input)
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

  class ListEngagements
    include ::Iterator(::AWS::PartnerCentralSelling::ListEngagementsResponse)

    @input : ::AWS::PartnerCentralSelling::ListEngagementsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListEngagementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_engagements(@input)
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

  class ListEngagementMembers
    include ::Iterator(::AWS::PartnerCentralSelling::ListEngagementMembersResponse)

    @input : ::AWS::PartnerCentralSelling::ListEngagementMembersRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListEngagementMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_engagement_members(@input)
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

  class SearchEngagements
    include ::Iterator(::AWS::PartnerCentralSelling::SearchEngagementsResponse)

    @input : ::AWS::PartnerCentralSelling::SearchEngagementsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::SearchEngagementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_engagements(@input)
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

  class ListEngagementByAcceptingInvitationTasks
    include ::Iterator(::AWS::PartnerCentralSelling::ListEngagementByAcceptingInvitationTasksResponse)

    @input : ::AWS::PartnerCentralSelling::ListEngagementByAcceptingInvitationTasksRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListEngagementByAcceptingInvitationTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_engagement_by_accepting_invitation_tasks(@input)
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

  class ListEngagementFromOpportunityTasks
    include ::Iterator(::AWS::PartnerCentralSelling::ListEngagementFromOpportunityTasksResponse)

    @input : ::AWS::PartnerCentralSelling::ListEngagementFromOpportunityTasksRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListEngagementFromOpportunityTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_engagement_from_opportunity_tasks(@input)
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

  class ListEngagementGroups
    include ::Iterator(::AWS::PartnerCentralSelling::ListEngagementGroupsResponse)

    @input : ::AWS::PartnerCentralSelling::ListEngagementGroupsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListEngagementGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_engagement_groups(@input)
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

  class ListEngagementInvitations
    include ::Iterator(::AWS::PartnerCentralSelling::ListEngagementInvitationsResponse)

    @input : ::AWS::PartnerCentralSelling::ListEngagementInvitationsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListEngagementInvitationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_engagement_invitations(@input)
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

  class ListOpportunities
    include ::Iterator(::AWS::PartnerCentralSelling::ListOpportunitiesResponse)

    @input : ::AWS::PartnerCentralSelling::ListOpportunitiesRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListOpportunitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_opportunities(@input)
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

  class SearchOpportunities
    include ::Iterator(::AWS::PartnerCentralSelling::SearchOpportunitiesResponse)

    @input : ::AWS::PartnerCentralSelling::SearchOpportunitiesRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::SearchOpportunitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_opportunities(@input)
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

  class ListOpportunityBulkJobs
    include ::Iterator(::AWS::PartnerCentralSelling::ListOpportunityBulkJobsResponse)

    @input : ::AWS::PartnerCentralSelling::ListOpportunityBulkJobsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListOpportunityBulkJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_opportunity_bulk_jobs(@input)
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

  class ListOpportunityBulkJobResults
    include ::Iterator(::AWS::PartnerCentralSelling::ListOpportunityBulkJobResultsResponse)

    @input : ::AWS::PartnerCentralSelling::ListOpportunityBulkJobResultsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListOpportunityBulkJobResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_opportunity_bulk_job_results(@input)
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

  class ListOpportunityFromEngagementTasks
    include ::Iterator(::AWS::PartnerCentralSelling::ListOpportunityFromEngagementTasksResponse)

    @input : ::AWS::PartnerCentralSelling::ListOpportunityFromEngagementTasksRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListOpportunityFromEngagementTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_opportunity_from_engagement_tasks(@input)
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

  class ListProspectingFromEngagementTasks
    include ::Iterator(::AWS::PartnerCentralSelling::ListProspectingFromEngagementTasksResponse)

    @input : ::AWS::PartnerCentralSelling::ListProspectingFromEngagementTasksRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListProspectingFromEngagementTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_prospecting_from_engagement_tasks(@input)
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

  class ListEngagementResourceAssociations
    include ::Iterator(::AWS::PartnerCentralSelling::ListEngagementResourceAssociationsResponse)

    @input : ::AWS::PartnerCentralSelling::ListEngagementResourceAssociationsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListEngagementResourceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_engagement_resource_associations(@input)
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

  class ListResourceSnapshots
    include ::Iterator(::AWS::PartnerCentralSelling::ListResourceSnapshotsResponse)

    @input : ::AWS::PartnerCentralSelling::ListResourceSnapshotsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListResourceSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_snapshots(@input)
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

  class ListResourceSnapshotJobs
    include ::Iterator(::AWS::PartnerCentralSelling::ListResourceSnapshotJobsResponse)

    @input : ::AWS::PartnerCentralSelling::ListResourceSnapshotJobsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListResourceSnapshotJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_snapshot_jobs(@input)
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

  class ListSolutions
    include ::Iterator(::AWS::PartnerCentralSelling::ListSolutionsResponse)

    @input : ::AWS::PartnerCentralSelling::ListSolutionsRequest

    def initialize(@client : ::AWS::PartnerCentralSelling::Client, input : ::AWS::PartnerCentralSelling::ListSolutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_solutions(@input)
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

class AWS::PartnerCentralSelling::SearchCustomerAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListCustomerAccountBulkJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListCustomerAccountBulkJobResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListEngagementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListEngagementMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::SearchEngagementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListEngagementByAcceptingInvitationTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListEngagementFromOpportunityTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListEngagementGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListEngagementInvitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListOpportunitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::SearchOpportunitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListOpportunityBulkJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListOpportunityBulkJobResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListOpportunityFromEngagementTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListProspectingFromEngagementTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListEngagementResourceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListResourceSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListResourceSnapshotJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralSelling::ListSolutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
