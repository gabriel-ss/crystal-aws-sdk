module AWS::SecurityAgent::Paginators
  class ListActorMessages
    include ::Iterator(::AWS::SecurityAgent::ListActorMessagesResponse)

    @input : ::AWS::SecurityAgent::ListActorMessagesRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListActorMessagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_actor_messages(@input)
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

  class ListArtifacts
    include ::Iterator(::AWS::SecurityAgent::ListArtifactsResponse)

    @input : ::AWS::SecurityAgent::ListArtifactsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListArtifactsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_artifacts(@input)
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

  class ListCodeReviewJobsForCodeReview
    include ::Iterator(::AWS::SecurityAgent::ListCodeReviewJobsForCodeReviewResponse)

    @input : ::AWS::SecurityAgent::ListCodeReviewJobsForCodeReviewRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListCodeReviewJobsForCodeReviewRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_code_review_jobs_for_code_review(@input)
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

  class ListCodeReviewJobTasks
    include ::Iterator(::AWS::SecurityAgent::ListCodeReviewJobTasksResponse)

    @input : ::AWS::SecurityAgent::ListCodeReviewJobTasksRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListCodeReviewJobTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_code_review_job_tasks(@input)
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

  class ListCodeReviews
    include ::Iterator(::AWS::SecurityAgent::ListCodeReviewsResponse)

    @input : ::AWS::SecurityAgent::ListCodeReviewsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListCodeReviewsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_code_reviews(@input)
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

  class ListDiscoveredEndpoints
    include ::Iterator(::AWS::SecurityAgent::ListDiscoveredEndpointsResponse)

    @input : ::AWS::SecurityAgent::ListDiscoveredEndpointsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListDiscoveredEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_discovered_endpoints(@input)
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

  class ListFindings
    include ::Iterator(::AWS::SecurityAgent::ListFindingsResponse)

    @input : ::AWS::SecurityAgent::ListFindingsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_findings(@input)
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

  class ListIntegratedResources
    include ::Iterator(::AWS::SecurityAgent::ListIntegratedResourcesResponse)

    @input : ::AWS::SecurityAgent::ListIntegratedResourcesRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListIntegratedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_integrated_resources(@input)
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

  class ListMemberships
    include ::Iterator(::AWS::SecurityAgent::ListMembershipsResponse)

    @input : ::AWS::SecurityAgent::ListMembershipsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListMembershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_memberships(@input)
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

  class ListPentestJobsForPentest
    include ::Iterator(::AWS::SecurityAgent::ListPentestJobsForPentestResponse)

    @input : ::AWS::SecurityAgent::ListPentestJobsForPentestRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListPentestJobsForPentestRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pentest_jobs_for_pentest(@input)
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
    include ::Iterator(::AWS::SecurityAgent::ListPentestJobTasksResponse)

    @input : ::AWS::SecurityAgent::ListPentestJobTasksRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListPentestJobTasksRequest)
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
    include ::Iterator(::AWS::SecurityAgent::ListPentestsResponse)

    @input : ::AWS::SecurityAgent::ListPentestsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListPentestsRequest)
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

  class ListSecurityRequirements
    include ::Iterator(::AWS::SecurityAgent::ListSecurityRequirementsResponse)

    @input : ::AWS::SecurityAgent::ListSecurityRequirementsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListSecurityRequirementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_requirements(@input)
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

  class ListThreatModelJobs
    include ::Iterator(::AWS::SecurityAgent::ListThreatModelJobsResponse)

    @input : ::AWS::SecurityAgent::ListThreatModelJobsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListThreatModelJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_threat_model_jobs(@input)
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

  class ListThreatModelJobTasks
    include ::Iterator(::AWS::SecurityAgent::ListThreatModelJobTasksResponse)

    @input : ::AWS::SecurityAgent::ListThreatModelJobTasksRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListThreatModelJobTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_threat_model_job_tasks(@input)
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

  class ListThreatModels
    include ::Iterator(::AWS::SecurityAgent::ListThreatModelsResponse)

    @input : ::AWS::SecurityAgent::ListThreatModelsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListThreatModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_threat_models(@input)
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

  class ListThreats
    include ::Iterator(::AWS::SecurityAgent::ListThreatsResponse)

    @input : ::AWS::SecurityAgent::ListThreatsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListThreatsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_threats(@input)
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

  class ListAgentSpaces
    include ::Iterator(::AWS::SecurityAgent::ListAgentSpacesResponse)

    @input : ::AWS::SecurityAgent::ListAgentSpacesRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListAgentSpacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_spaces(@input)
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

  class ListApplications
    include ::Iterator(::AWS::SecurityAgent::ListApplicationsResponse)

    @input : ::AWS::SecurityAgent::ListApplicationsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_applications(@input)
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
    include ::Iterator(::AWS::SecurityAgent::ListIntegrationsResponse)

    @input : ::AWS::SecurityAgent::ListIntegrationsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListIntegrationsRequest)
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

  class ListPrivateConnections
    include ::Iterator(::AWS::SecurityAgent::ListPrivateConnectionsResponse)

    @input : ::AWS::SecurityAgent::ListPrivateConnectionsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListPrivateConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_private_connections(@input)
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

  class ListSecurityRequirementPacks
    include ::Iterator(::AWS::SecurityAgent::ListSecurityRequirementPacksResponse)

    @input : ::AWS::SecurityAgent::ListSecurityRequirementPacksRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListSecurityRequirementPacksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_requirement_packs(@input)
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
    include ::Iterator(::AWS::SecurityAgent::ListTargetDomainsResponse)

    @input : ::AWS::SecurityAgent::ListTargetDomainsRequest

    def initialize(@client : ::AWS::SecurityAgent::Client, input : ::AWS::SecurityAgent::ListTargetDomainsRequest)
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
end

class AWS::SecurityAgent::ListActorMessagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListArtifactsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListCodeReviewJobsForCodeReviewRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListCodeReviewJobTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListCodeReviewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListDiscoveredEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListIntegratedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListMembershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListPentestJobsForPentestRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListPentestJobTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListPentestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListSecurityRequirementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListThreatModelJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListThreatModelJobTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListThreatModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListThreatsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListAgentSpacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListIntegrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListPrivateConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListSecurityRequirementPacksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityAgent::ListTargetDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
