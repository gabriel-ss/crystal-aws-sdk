module AWS::AuditManager::Paginators
  class GetChangeLogs
    include ::Iterator(::AWS::AuditManager::GetChangeLogsResponse)

    @input : ::AWS::AuditManager::GetChangeLogsRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::GetChangeLogsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_change_logs(@input)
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

  class GetDelegations
    include ::Iterator(::AWS::AuditManager::GetDelegationsResponse)

    @input : ::AWS::AuditManager::GetDelegationsRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::GetDelegationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_delegations(@input)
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

  class GetEvidenceByEvidenceFolder
    include ::Iterator(::AWS::AuditManager::GetEvidenceByEvidenceFolderResponse)

    @input : ::AWS::AuditManager::GetEvidenceByEvidenceFolderRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::GetEvidenceByEvidenceFolderRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_evidence_by_evidence_folder(@input)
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

  class GetEvidenceFoldersByAssessment
    include ::Iterator(::AWS::AuditManager::GetEvidenceFoldersByAssessmentResponse)

    @input : ::AWS::AuditManager::GetEvidenceFoldersByAssessmentRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::GetEvidenceFoldersByAssessmentRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_evidence_folders_by_assessment(@input)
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

  class GetEvidenceFoldersByAssessmentControl
    include ::Iterator(::AWS::AuditManager::GetEvidenceFoldersByAssessmentControlResponse)

    @input : ::AWS::AuditManager::GetEvidenceFoldersByAssessmentControlRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::GetEvidenceFoldersByAssessmentControlRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_evidence_folders_by_assessment_control(@input)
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

  class ListAssessmentControlInsightsByControlDomain
    include ::Iterator(::AWS::AuditManager::ListAssessmentControlInsightsByControlDomainResponse)

    @input : ::AWS::AuditManager::ListAssessmentControlInsightsByControlDomainRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::ListAssessmentControlInsightsByControlDomainRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_control_insights_by_control_domain(@input)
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

  class ListAssessmentFrameworks
    include ::Iterator(::AWS::AuditManager::ListAssessmentFrameworksResponse)

    @input : ::AWS::AuditManager::ListAssessmentFrameworksRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::ListAssessmentFrameworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_frameworks(@input)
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

  class ListAssessmentFrameworkShareRequests
    include ::Iterator(::AWS::AuditManager::ListAssessmentFrameworkShareRequestsResponse)

    @input : ::AWS::AuditManager::ListAssessmentFrameworkShareRequestsRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::ListAssessmentFrameworkShareRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_framework_share_requests(@input)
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

  class ListAssessmentReports
    include ::Iterator(::AWS::AuditManager::ListAssessmentReportsResponse)

    @input : ::AWS::AuditManager::ListAssessmentReportsRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::ListAssessmentReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_reports(@input)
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
    include ::Iterator(::AWS::AuditManager::ListAssessmentsResponse)

    @input : ::AWS::AuditManager::ListAssessmentsRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::ListAssessmentsRequest)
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

  class ListControlDomainInsights
    include ::Iterator(::AWS::AuditManager::ListControlDomainInsightsResponse)

    @input : ::AWS::AuditManager::ListControlDomainInsightsRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::ListControlDomainInsightsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_control_domain_insights(@input)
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

  class ListControlDomainInsightsByAssessment
    include ::Iterator(::AWS::AuditManager::ListControlDomainInsightsByAssessmentResponse)

    @input : ::AWS::AuditManager::ListControlDomainInsightsByAssessmentRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::ListControlDomainInsightsByAssessmentRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_control_domain_insights_by_assessment(@input)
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

  class ListControlInsightsByControlDomain
    include ::Iterator(::AWS::AuditManager::ListControlInsightsByControlDomainResponse)

    @input : ::AWS::AuditManager::ListControlInsightsByControlDomainRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::ListControlInsightsByControlDomainRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_control_insights_by_control_domain(@input)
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
    include ::Iterator(::AWS::AuditManager::ListControlsResponse)

    @input : ::AWS::AuditManager::ListControlsRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::ListControlsRequest)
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

  class ListKeywordsForDataSource
    include ::Iterator(::AWS::AuditManager::ListKeywordsForDataSourceResponse)

    @input : ::AWS::AuditManager::ListKeywordsForDataSourceRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::ListKeywordsForDataSourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_keywords_for_data_source(@input)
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
    include ::Iterator(::AWS::AuditManager::ListNotificationsResponse)

    @input : ::AWS::AuditManager::ListNotificationsRequest

    def initialize(@client : ::AWS::AuditManager::Client, input : ::AWS::AuditManager::ListNotificationsRequest)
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
end

class AWS::AuditManager::GetChangeLogsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::GetDelegationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::GetEvidenceByEvidenceFolderRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::GetEvidenceFoldersByAssessmentRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::GetEvidenceFoldersByAssessmentControlRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::ListAssessmentControlInsightsByControlDomainRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::ListAssessmentFrameworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::ListAssessmentFrameworkShareRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::ListAssessmentReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::ListAssessmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::ListControlDomainInsightsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::ListControlDomainInsightsByAssessmentRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::ListControlInsightsByControlDomainRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::ListControlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::ListKeywordsForDataSourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AuditManager::ListNotificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
