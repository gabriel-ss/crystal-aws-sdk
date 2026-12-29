module AWS::Assurance::Paginators
  class GetChatMessages
    include ::Iterator(::AWS::Assurance::GetChatMessagesResponse)

    @input : ::AWS::Assurance::GetChatMessagesRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::GetChatMessagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_chat_messages(@input)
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

  class GetResourceActivitiesQueryResults
    include ::Iterator(::AWS::Assurance::GetResourceActivitiesQueryResultsResponse)

    @input : ::AWS::Assurance::GetResourceActivitiesQueryResultsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::GetResourceActivitiesQueryResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resource_activities_query_results(@input)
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

  class ListAssessmentAnnotations
    include ::Iterator(::AWS::Assurance::ListAssessmentAnnotationsResponse)

    @input : ::AWS::Assurance::ListAssessmentAnnotationsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListAssessmentAnnotationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_annotations(@input)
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

  class ListAssessmentJournalRecords
    include ::Iterator(::AWS::Assurance::ListAssessmentJournalRecordsResponse)

    @input : ::AWS::Assurance::ListAssessmentJournalRecordsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListAssessmentJournalRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_journal_records(@input)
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

  class ListAssessmentOutcomes
    include ::Iterator(::AWS::Assurance::ListAssessmentOutcomesResponse)

    @input : ::AWS::Assurance::ListAssessmentOutcomesRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListAssessmentOutcomesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_outcomes(@input)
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

  class ListAssessments
    include ::Iterator(::AWS::Assurance::ListAssessmentsResponse)

    @input : ::AWS::Assurance::ListAssessmentsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListAssessmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessments(@input)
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

  class ListChatSessions
    include ::Iterator(::AWS::Assurance::ListChatSessionsResponse)

    @input : ::AWS::Assurance::ListChatSessionsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListChatSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_chat_sessions(@input)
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

  class ListComments
    include ::Iterator(::AWS::Assurance::ListCommentsResponse)

    @input : ::AWS::Assurance::ListCommentsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListCommentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_comments(@input)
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

  class ListConnectionItems
    include ::Iterator(::AWS::Assurance::ListConnectionItemsResponse)

    @input : ::AWS::Assurance::ListConnectionItemsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListConnectionItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connection_items(@input)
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

  class ListControlGroups
    include ::Iterator(::AWS::Assurance::ListControlGroupsResponse)

    @input : ::AWS::Assurance::ListControlGroupsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListControlGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_control_groups(@input)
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

  class ListControlResources
    include ::Iterator(::AWS::Assurance::ListControlResourcesResponse)

    @input : ::AWS::Assurance::ListControlResourcesRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListControlResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_control_resources(@input)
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

  class ListControls
    include ::Iterator(::AWS::Assurance::ListControlsResponse)

    @input : ::AWS::Assurance::ListControlsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListControlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_controls(@input)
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

  class ListDiscoveredResources
    include ::Iterator(::AWS::Assurance::ListDiscoveredResourcesResponse)

    @input : ::AWS::Assurance::ListDiscoveredResourcesRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListDiscoveredResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_discovered_resources(@input)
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

  class ListEnabledFrameworks
    include ::Iterator(::AWS::Assurance::ListEnabledFrameworksResponse)

    @input : ::AWS::Assurance::ListEnabledFrameworksRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListEnabledFrameworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_enabled_frameworks(@input)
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

  class ListEnvironmentConnections
    include ::Iterator(::AWS::Assurance::ListEnvironmentConnectionsResponse)

    @input : ::AWS::Assurance::ListEnvironmentConnectionsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListEnvironmentConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_connections(@input)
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

  class ListEnvironments
    include ::Iterator(::AWS::Assurance::ListEnvironmentsResponse)

    @input : ::AWS::Assurance::ListEnvironmentsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environments(@input)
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

  class ListEvidence
    include ::Iterator(::AWS::Assurance::ListEvidenceResponse)

    @input : ::AWS::Assurance::ListEvidenceRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListEvidenceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_evidence(@input)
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

  class ListEvidenceAnnotations
    include ::Iterator(::AWS::Assurance::ListEvidenceAnnotationsResponse)

    @input : ::AWS::Assurance::ListEvidenceAnnotationsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListEvidenceAnnotationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_evidence_annotations(@input)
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

  class ListFrameworks
    include ::Iterator(::AWS::Assurance::ListFrameworksResponse)

    @input : ::AWS::Assurance::ListFrameworksRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListFrameworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_frameworks(@input)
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

  class ListInboundInvitations
    include ::Iterator(::AWS::Assurance::ListInboundInvitationsResponse)

    @input : ::AWS::Assurance::ListInboundInvitationsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListInboundInvitationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inbound_invitations(@input)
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

  class ListOutboundInvitations
    include ::Iterator(::AWS::Assurance::ListOutboundInvitationsResponse)

    @input : ::AWS::Assurance::ListOutboundInvitationsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListOutboundInvitationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_outbound_invitations(@input)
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

  class ListPermissionSetAssignments
    include ::Iterator(::AWS::Assurance::ListPermissionSetAssignmentsResponse)

    @input : ::AWS::Assurance::ListPermissionSetAssignmentsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListPermissionSetAssignmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_permission_set_assignments(@input)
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

  class ListPermissionSets
    include ::Iterator(::AWS::Assurance::ListPermissionSetsResponse)

    @input : ::AWS::Assurance::ListPermissionSetsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListPermissionSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_permission_sets(@input)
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

  class ListProjects
    include ::Iterator(::AWS::Assurance::ListProjectsResponse)

    @input : ::AWS::Assurance::ListProjectsRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListProjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_projects(@input)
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

  class ListTaskHistory
    include ::Iterator(::AWS::Assurance::ListTaskHistoryResponse)

    @input : ::AWS::Assurance::ListTaskHistoryRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListTaskHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_task_history(@input)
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

  class ListTasks
    include ::Iterator(::AWS::Assurance::ListTasksResponse)

    @input : ::AWS::Assurance::ListTasksRequest

    def initialize(@client : ::AWS::Assurance::Client, input : ::AWS::Assurance::ListTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tasks(@input)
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

class AWS::Assurance::GetChatMessagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::GetResourceActivitiesQueryResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListAssessmentAnnotationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListAssessmentJournalRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListAssessmentOutcomesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListAssessmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListChatSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListCommentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListConnectionItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListControlGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListControlResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListControlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListDiscoveredResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListEnabledFrameworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListEnvironmentConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListEvidenceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListEvidenceAnnotationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListFrameworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListInboundInvitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListOutboundInvitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListPermissionSetAssignmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListPermissionSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListTaskHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Assurance::ListTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
