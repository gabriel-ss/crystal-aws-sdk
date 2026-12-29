module AWS::Continuum::Paginators
  class ListDecisionEvidence
    include ::Iterator(::AWS::Continuum::ListDecisionEvidenceResponse)

    @input : ::AWS::Continuum::ListDecisionEvidenceRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListDecisionEvidenceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_decision_evidence(@input)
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

  class ListPackageDecisions
    include ::Iterator(::AWS::Continuum::ListPackageDecisionsResponse)

    @input : ::AWS::Continuum::ListPackageDecisionsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListPackageDecisionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_package_decisions(@input)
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

  class ListPentestActorMessages
    include ::Iterator(::AWS::Continuum::ListPentestActorMessagesResponse)

    @input : ::AWS::Continuum::ListPentestActorMessagesRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListPentestActorMessagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pentest_actor_messages(@input)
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

  class ListPentestDiscoveredEndpoints
    include ::Iterator(::AWS::Continuum::ListPentestDiscoveredEndpointsResponse)

    @input : ::AWS::Continuum::ListPentestDiscoveredEndpointsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListPentestDiscoveredEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pentest_discovered_endpoints(@input)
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

  class ListPentestFindings
    include ::Iterator(::AWS::Continuum::ListPentestFindingsResponse)

    @input : ::AWS::Continuum::ListPentestFindingsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListPentestFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pentest_findings(@input)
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

  class ListPentestIntegratedResources
    include ::Iterator(::AWS::Continuum::ListPentestIntegratedResourcesResponse)

    @input : ::AWS::Continuum::ListPentestIntegratedResourcesRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListPentestIntegratedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pentest_integrated_resources(@input)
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

  class ListPentestJobs
    include ::Iterator(::AWS::Continuum::ListPentestJobsResponse)

    @input : ::AWS::Continuum::ListPentestJobsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListPentestJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pentest_jobs(@input)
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

  class ListPentestJobTasks
    include ::Iterator(::AWS::Continuum::ListPentestJobTasksResponse)

    @input : ::AWS::Continuum::ListPentestJobTasksRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListPentestJobTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pentest_job_tasks(@input)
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

  class ListPentests
    include ::Iterator(::AWS::Continuum::ListPentestsResponse)

    @input : ::AWS::Continuum::ListPentestsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListPentestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pentests(@input)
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

  class ListPentestThreatModelRuns
    include ::Iterator(::AWS::Continuum::ListPentestThreatModelRunsResponse)

    @input : ::AWS::Continuum::ListPentestThreatModelRunsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListPentestThreatModelRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pentest_threat_model_runs(@input)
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

  class ListPentestThreats
    include ::Iterator(::AWS::Continuum::ListPentestThreatsResponse)

    @input : ::AWS::Continuum::ListPentestThreatsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListPentestThreatsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pentest_threats(@input)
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

  class ListSupplyChainPolicies
    include ::Iterator(::AWS::Continuum::ListSupplyChainPoliciesResponse)

    @input : ::AWS::Continuum::ListSupplyChainPoliciesRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListSupplyChainPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_supply_chain_policies(@input)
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

  class ListSupplyChainPolicyExceptions
    include ::Iterator(::AWS::Continuum::ListSupplyChainPolicyExceptionsResponse)

    @input : ::AWS::Continuum::ListSupplyChainPolicyExceptionsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListSupplyChainPolicyExceptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_supply_chain_policy_exceptions(@input)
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

  class ListTargetDomains
    include ::Iterator(::AWS::Continuum::ListTargetDomainsResponse)

    @input : ::AWS::Continuum::ListTargetDomainsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListTargetDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_target_domains(@input)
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

  class ListAssociatedEnvironments
    include ::Iterator(::AWS::Continuum::ListAssociatedEnvironmentsResponse)

    @input : ::AWS::Continuum::ListAssociatedEnvironmentsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListAssociatedEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associated_environments(@input)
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
    include ::Iterator(::AWS::Continuum::ListEnvironmentsResponse)

    @input : ::AWS::Continuum::ListEnvironmentsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListEnvironmentsRequest)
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

  class ListAssociatedCollectors
    include ::Iterator(::AWS::Continuum::ListAssociatedCollectorsResponse)

    @input : ::AWS::Continuum::ListAssociatedCollectorsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListAssociatedCollectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associated_collectors(@input)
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

  class ListCodeFindings
    include ::Iterator(::AWS::Continuum::ListCodeFindingsResponse)

    @input : ::AWS::Continuum::ListCodeFindingsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListCodeFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_code_findings(@input)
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

  class ListCodeIssues
    include ::Iterator(::AWS::Continuum::ListCodeIssuesResponse)

    @input : ::AWS::Continuum::ListCodeIssuesRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListCodeIssuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_code_issues(@input)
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

  class ListCodeIssueArtifacts
    include ::Iterator(::AWS::Continuum::ListCodeIssueArtifactsResponse)

    @input : ::AWS::Continuum::ListCodeIssueArtifactsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListCodeIssueArtifactsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_code_issue_artifacts(@input)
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

  class ListCodeScans
    include ::Iterator(::AWS::Continuum::ListCodeScansResponse)

    @input : ::AWS::Continuum::ListCodeScansRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListCodeScansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_code_scans(@input)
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

  class ListIntegrations
    include ::Iterator(::AWS::Continuum::ListIntegrationsResponse)

    @input : ::AWS::Continuum::ListIntegrationsRequest

    def initialize(@client : ::AWS::Continuum::Client, input : ::AWS::Continuum::ListIntegrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_integrations(@input)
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

class AWS::Continuum::ListDecisionEvidenceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListPackageDecisionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListPentestActorMessagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListPentestDiscoveredEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListPentestFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListPentestIntegratedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListPentestJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListPentestJobTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListPentestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListPentestThreatModelRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListPentestThreatsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListSupplyChainPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListSupplyChainPolicyExceptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListTargetDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListAssociatedEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListAssociatedCollectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListCodeFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListCodeIssuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListCodeIssueArtifactsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListCodeScansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Continuum::ListIntegrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
