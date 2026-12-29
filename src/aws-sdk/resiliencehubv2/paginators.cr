module AWS::Resiliencehubv2::Paginators
  class ListAssertions
    include ::Iterator(::AWS::Resiliencehubv2::ListAssertionsResponse)

    @input : ::AWS::Resiliencehubv2::ListAssertionsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListAssertionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assertions(@input)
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

  class ListDependencies
    include ::Iterator(::AWS::Resiliencehubv2::ListDependenciesResponse)

    @input : ::AWS::Resiliencehubv2::ListDependenciesRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListDependenciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dependencies(@input)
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

  class ListFailureModeAssessments
    include ::Iterator(::AWS::Resiliencehubv2::ListFailureModeAssessmentsResponse)

    @input : ::AWS::Resiliencehubv2::ListFailureModeAssessmentsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListFailureModeAssessmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_failure_mode_assessments(@input)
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

  class ListFailureModeFindings
    include ::Iterator(::AWS::Resiliencehubv2::ListFailureModeFindingsResponse)

    @input : ::AWS::Resiliencehubv2::ListFailureModeFindingsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListFailureModeFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_failure_mode_findings(@input)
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

  class ListInputSources
    include ::Iterator(::AWS::Resiliencehubv2::ListInputSourcesResponse)

    @input : ::AWS::Resiliencehubv2::ListInputSourcesRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListInputSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_input_sources(@input)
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

  class ListPolicies
    include ::Iterator(::AWS::Resiliencehubv2::ListPoliciesResponse)

    @input : ::AWS::Resiliencehubv2::ListPoliciesRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policies(@input)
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

  class ListPolicyEvents
    include ::Iterator(::AWS::Resiliencehubv2::ListPolicyEventsResponse)

    @input : ::AWS::Resiliencehubv2::ListPolicyEventsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListPolicyEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_events(@input)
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

  class ListReports
    include ::Iterator(::AWS::Resiliencehubv2::ListReportsResponse)

    @input : ::AWS::Resiliencehubv2::ListReportsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_reports(@input)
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

  class ListResolvedTestRunTargetResources
    include ::Iterator(::AWS::Resiliencehubv2::ListResolvedTestRunTargetResourcesResponse)

    @input : ::AWS::Resiliencehubv2::ListResolvedTestRunTargetResourcesRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListResolvedTestRunTargetResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resolved_test_run_target_resources(@input)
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

  class ListResources
    include ::Iterator(::AWS::Resiliencehubv2::ListResourcesResponse)

    @input : ::AWS::Resiliencehubv2::ListResourcesRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resources(@input)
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

  class ListServiceEvents
    include ::Iterator(::AWS::Resiliencehubv2::ListServiceEventsResponse)

    @input : ::AWS::Resiliencehubv2::ListServiceEventsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListServiceEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_events(@input)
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

  class ListServiceFunctions
    include ::Iterator(::AWS::Resiliencehubv2::ListServiceFunctionsResponse)

    @input : ::AWS::Resiliencehubv2::ListServiceFunctionsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListServiceFunctionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_functions(@input)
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

  class ListServices
    include ::Iterator(::AWS::Resiliencehubv2::ListServicesResponse)

    @input : ::AWS::Resiliencehubv2::ListServicesRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListServicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_services(@input)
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

  class ListServiceScoreEvents
    include ::Iterator(::AWS::Resiliencehubv2::ListServiceScoreEventsResponse)

    @input : ::AWS::Resiliencehubv2::ListServiceScoreEventsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListServiceScoreEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_score_events(@input)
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

  class ListServiceTopologyEdges
    include ::Iterator(::AWS::Resiliencehubv2::ListServiceTopologyEdgesResponse)

    @input : ::AWS::Resiliencehubv2::ListServiceTopologyEdgesRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListServiceTopologyEdgesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_topology_edges(@input)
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

  class ListSystemEvents
    include ::Iterator(::AWS::Resiliencehubv2::ListSystemEventsResponse)

    @input : ::AWS::Resiliencehubv2::ListSystemEventsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListSystemEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_system_events(@input)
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

  class ListSystems
    include ::Iterator(::AWS::Resiliencehubv2::ListSystemsResponse)

    @input : ::AWS::Resiliencehubv2::ListSystemsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListSystemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_systems(@input)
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

  class ListTestRunDependencies
    include ::Iterator(::AWS::Resiliencehubv2::ListTestRunDependenciesResponse)

    @input : ::AWS::Resiliencehubv2::ListTestRunDependenciesRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListTestRunDependenciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_run_dependencies(@input)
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

  class ListTestRunEvents
    include ::Iterator(::AWS::Resiliencehubv2::ListTestRunEventsResponse)

    @input : ::AWS::Resiliencehubv2::ListTestRunEventsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListTestRunEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_run_events(@input)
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

  class ListTestRuns
    include ::Iterator(::AWS::Resiliencehubv2::ListTestRunsResponse)

    @input : ::AWS::Resiliencehubv2::ListTestRunsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListTestRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_runs(@input)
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

  class ListTestRunSourceEvents
    include ::Iterator(::AWS::Resiliencehubv2::ListTestRunSourceEventsResponse)

    @input : ::AWS::Resiliencehubv2::ListTestRunSourceEventsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListTestRunSourceEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_run_source_events(@input)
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

  class ListTestRunSources
    include ::Iterator(::AWS::Resiliencehubv2::ListTestRunSourcesResponse)

    @input : ::AWS::Resiliencehubv2::ListTestRunSourcesRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListTestRunSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_run_sources(@input)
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

  class ListTests
    include ::Iterator(::AWS::Resiliencehubv2::ListTestsResponse)

    @input : ::AWS::Resiliencehubv2::ListTestsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListTestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tests(@input)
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

  class ListTestSources
    include ::Iterator(::AWS::Resiliencehubv2::ListTestSourcesResponse)

    @input : ::AWS::Resiliencehubv2::ListTestSourcesRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListTestSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_sources(@input)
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

  class ListTestTemplates
    include ::Iterator(::AWS::Resiliencehubv2::ListTestTemplatesResponse)

    @input : ::AWS::Resiliencehubv2::ListTestTemplatesRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListTestTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_templates(@input)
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

  class ListTestTemplateVersions
    include ::Iterator(::AWS::Resiliencehubv2::ListTestTemplateVersionsResponse)

    @input : ::AWS::Resiliencehubv2::ListTestTemplateVersionsRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListTestTemplateVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_template_versions(@input)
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

  class ListUserJourneys
    include ::Iterator(::AWS::Resiliencehubv2::ListUserJourneysResponse)

    @input : ::AWS::Resiliencehubv2::ListUserJourneysRequest

    def initialize(@client : ::AWS::Resiliencehubv2::Client, input : ::AWS::Resiliencehubv2::ListUserJourneysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_user_journeys(@input)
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

class AWS::Resiliencehubv2::ListAssertionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListDependenciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListFailureModeAssessmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListFailureModeFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListInputSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListPolicyEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListResolvedTestRunTargetResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListServiceEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListServiceFunctionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListServiceScoreEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListServiceTopologyEdgesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListSystemEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListSystemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListTestRunDependenciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListTestRunEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListTestRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListTestRunSourceEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListTestRunSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListTestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListTestSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListTestTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListTestTemplateVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Resiliencehubv2::ListUserJourneysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
