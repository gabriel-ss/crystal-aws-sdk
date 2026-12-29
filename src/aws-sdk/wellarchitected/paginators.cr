module AWS::WellArchitected::Paginators
  class GetConsolidatedReport
    include ::Iterator(::AWS::WellArchitected::GetConsolidatedReportResponse)

    @input : ::AWS::WellArchitected::GetConsolidatedReportRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::GetConsolidatedReportRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_consolidated_report(@input)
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

  class ListAgentContexts
    include ::Iterator(::AWS::WellArchitected::ListAgentContextsResponse)

    @input : ::AWS::WellArchitected::ListAgentContextsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListAgentContextsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_contexts(@input)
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

  class ListAgentGoals
    include ::Iterator(::AWS::WellArchitected::ListAgentGoalsResponse)

    @input : ::AWS::WellArchitected::ListAgentGoalsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListAgentGoalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_goals(@input)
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

  class ListAgentOrganizationalReports
    include ::Iterator(::AWS::WellArchitected::ListAgentOrganizationalReportsResponse)

    @input : ::AWS::WellArchitected::ListAgentOrganizationalReportsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListAgentOrganizationalReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_organizational_reports(@input)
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

  class ListAgentProfiles
    include ::Iterator(::AWS::WellArchitected::ListAgentProfilesResponse)

    @input : ::AWS::WellArchitected::ListAgentProfilesRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListAgentProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_profiles(@input)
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

  class ListAgentRecommendationGenerations
    include ::Iterator(::AWS::WellArchitected::ListAgentRecommendationGenerationsResponse)

    @input : ::AWS::WellArchitected::ListAgentRecommendationGenerationsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListAgentRecommendationGenerationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_recommendation_generations(@input)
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

  class ListAgentRecommendationItems
    include ::Iterator(::AWS::WellArchitected::ListAgentRecommendationItemsResponse)

    @input : ::AWS::WellArchitected::ListAgentRecommendationItemsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListAgentRecommendationItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_recommendation_items(@input)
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

  class ListAgentRecommendations
    include ::Iterator(::AWS::WellArchitected::ListAgentRecommendationsResponse)

    @input : ::AWS::WellArchitected::ListAgentRecommendationsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListAgentRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_recommendations(@input)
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

  class ListAnswers
    include ::Iterator(::AWS::WellArchitected::ListAnswersResponse)

    @input : ::AWS::WellArchitected::ListAnswersRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListAnswersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_answers(@input)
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

  class ListCheckDetails
    include ::Iterator(::AWS::WellArchitected::ListCheckDetailsResponse)

    @input : ::AWS::WellArchitected::ListCheckDetailsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListCheckDetailsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_check_details(@input)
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

  class ListCheckSummaries
    include ::Iterator(::AWS::WellArchitected::ListCheckSummariesResponse)

    @input : ::AWS::WellArchitected::ListCheckSummariesRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListCheckSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_check_summaries(@input)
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

  class ListLenses
    include ::Iterator(::AWS::WellArchitected::ListLensesResponse)

    @input : ::AWS::WellArchitected::ListLensesRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListLensesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lenses(@input)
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

  class ListLensReviewImprovements
    include ::Iterator(::AWS::WellArchitected::ListLensReviewImprovementsResponse)

    @input : ::AWS::WellArchitected::ListLensReviewImprovementsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListLensReviewImprovementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lens_review_improvements(@input)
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

  class ListLensReviews
    include ::Iterator(::AWS::WellArchitected::ListLensReviewsResponse)

    @input : ::AWS::WellArchitected::ListLensReviewsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListLensReviewsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lens_reviews(@input)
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

  class ListLensShares
    include ::Iterator(::AWS::WellArchitected::ListLensSharesResponse)

    @input : ::AWS::WellArchitected::ListLensSharesRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListLensSharesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lens_shares(@input)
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

  class ListMilestones
    include ::Iterator(::AWS::WellArchitected::ListMilestonesResponse)

    @input : ::AWS::WellArchitected::ListMilestonesRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListMilestonesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_milestones(@input)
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

  class ListNotifications
    include ::Iterator(::AWS::WellArchitected::ListNotificationsResponse)

    @input : ::AWS::WellArchitected::ListNotificationsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListNotificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notifications(@input)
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

  class ListProfileNotifications
    include ::Iterator(::AWS::WellArchitected::ListProfileNotificationsResponse)

    @input : ::AWS::WellArchitected::ListProfileNotificationsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListProfileNotificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profile_notifications(@input)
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

  class ListProfiles
    include ::Iterator(::AWS::WellArchitected::ListProfilesResponse)

    @input : ::AWS::WellArchitected::ListProfilesRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profiles(@input)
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

  class ListProfileShares
    include ::Iterator(::AWS::WellArchitected::ListProfileSharesResponse)

    @input : ::AWS::WellArchitected::ListProfileSharesRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListProfileSharesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profile_shares(@input)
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

  class ListReviewTemplateAnswers
    include ::Iterator(::AWS::WellArchitected::ListReviewTemplateAnswersResponse)

    @input : ::AWS::WellArchitected::ListReviewTemplateAnswersRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListReviewTemplateAnswersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_review_template_answers(@input)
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

  class ListReviewTemplates
    include ::Iterator(::AWS::WellArchitected::ListReviewTemplatesResponse)

    @input : ::AWS::WellArchitected::ListReviewTemplatesRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListReviewTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_review_templates(@input)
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

  class ListShareInvitations
    include ::Iterator(::AWS::WellArchitected::ListShareInvitationsResponse)

    @input : ::AWS::WellArchitected::ListShareInvitationsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListShareInvitationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_share_invitations(@input)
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

  class ListTemplateShares
    include ::Iterator(::AWS::WellArchitected::ListTemplateSharesResponse)

    @input : ::AWS::WellArchitected::ListTemplateSharesRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListTemplateSharesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_template_shares(@input)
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

  class ListWorkloads
    include ::Iterator(::AWS::WellArchitected::ListWorkloadsResponse)

    @input : ::AWS::WellArchitected::ListWorkloadsRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListWorkloadsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workloads(@input)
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

  class ListWorkloadShares
    include ::Iterator(::AWS::WellArchitected::ListWorkloadSharesResponse)

    @input : ::AWS::WellArchitected::ListWorkloadSharesRequest

    def initialize(@client : ::AWS::WellArchitected::Client, input : ::AWS::WellArchitected::ListWorkloadSharesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workload_shares(@input)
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

class AWS::WellArchitected::GetConsolidatedReportRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListAgentContextsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListAgentGoalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListAgentOrganizationalReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListAgentProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListAgentRecommendationGenerationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListAgentRecommendationItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListAgentRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListAnswersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListCheckDetailsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListCheckSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListLensesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListLensReviewImprovementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListLensReviewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListLensSharesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListMilestonesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListNotificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListProfileNotificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListProfileSharesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListReviewTemplateAnswersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListReviewTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListShareInvitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListTemplateSharesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListWorkloadsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WellArchitected::ListWorkloadSharesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
