module AWS::ResilienceHub::Paginators
  class ListAlarmRecommendations
    include ::Iterator(::AWS::ResilienceHub::ListAlarmRecommendationsResponse)

    @input : ::AWS::ResilienceHub::ListAlarmRecommendationsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAlarmRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_alarm_recommendations(@input)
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

  class ListAppAssessmentComplianceDrifts
    include ::Iterator(::AWS::ResilienceHub::ListAppAssessmentComplianceDriftsResponse)

    @input : ::AWS::ResilienceHub::ListAppAssessmentComplianceDriftsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAppAssessmentComplianceDriftsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_assessment_compliance_drifts(@input)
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

  class ListAppAssessmentResourceDrifts
    include ::Iterator(::AWS::ResilienceHub::ListAppAssessmentResourceDriftsResponse)

    @input : ::AWS::ResilienceHub::ListAppAssessmentResourceDriftsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAppAssessmentResourceDriftsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_assessment_resource_drifts(@input)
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

  class ListAppAssessments
    include ::Iterator(::AWS::ResilienceHub::ListAppAssessmentsResponse)

    @input : ::AWS::ResilienceHub::ListAppAssessmentsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAppAssessmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_assessments(@input)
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

  class ListAppComponentCompliances
    include ::Iterator(::AWS::ResilienceHub::ListAppComponentCompliancesResponse)

    @input : ::AWS::ResilienceHub::ListAppComponentCompliancesRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAppComponentCompliancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_component_compliances(@input)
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

  class ListAppComponentRecommendations
    include ::Iterator(::AWS::ResilienceHub::ListAppComponentRecommendationsResponse)

    @input : ::AWS::ResilienceHub::ListAppComponentRecommendationsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAppComponentRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_component_recommendations(@input)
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

  class ListAppInputSources
    include ::Iterator(::AWS::ResilienceHub::ListAppInputSourcesResponse)

    @input : ::AWS::ResilienceHub::ListAppInputSourcesRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAppInputSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_input_sources(@input)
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

  class ListApps
    include ::Iterator(::AWS::ResilienceHub::ListAppsResponse)

    @input : ::AWS::ResilienceHub::ListAppsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAppsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_apps(@input)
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

  class ListAppVersionAppComponents
    include ::Iterator(::AWS::ResilienceHub::ListAppVersionAppComponentsResponse)

    @input : ::AWS::ResilienceHub::ListAppVersionAppComponentsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAppVersionAppComponentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_version_app_components(@input)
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

  class ListAppVersionResourceMappings
    include ::Iterator(::AWS::ResilienceHub::ListAppVersionResourceMappingsResponse)

    @input : ::AWS::ResilienceHub::ListAppVersionResourceMappingsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAppVersionResourceMappingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_version_resource_mappings(@input)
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

  class ListAppVersionResources
    include ::Iterator(::AWS::ResilienceHub::ListAppVersionResourcesResponse)

    @input : ::AWS::ResilienceHub::ListAppVersionResourcesRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAppVersionResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_version_resources(@input)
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

  class ListAppVersions
    include ::Iterator(::AWS::ResilienceHub::ListAppVersionsResponse)

    @input : ::AWS::ResilienceHub::ListAppVersionsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListAppVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_versions(@input)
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

  class ListMetrics
    include ::Iterator(::AWS::ResilienceHub::ListMetricsResponse)

    @input : ::AWS::ResilienceHub::ListMetricsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_metrics(@input)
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

  class ListRecommendationTemplates
    include ::Iterator(::AWS::ResilienceHub::ListRecommendationTemplatesResponse)

    @input : ::AWS::ResilienceHub::ListRecommendationTemplatesRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListRecommendationTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommendation_templates(@input)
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

  class ListResiliencyPolicies
    include ::Iterator(::AWS::ResilienceHub::ListResiliencyPoliciesResponse)

    @input : ::AWS::ResilienceHub::ListResiliencyPoliciesRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListResiliencyPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resiliency_policies(@input)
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

  class ListResourceGroupingRecommendations
    include ::Iterator(::AWS::ResilienceHub::ListResourceGroupingRecommendationsResponse)

    @input : ::AWS::ResilienceHub::ListResourceGroupingRecommendationsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListResourceGroupingRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_grouping_recommendations(@input)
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

  class ListSopRecommendations
    include ::Iterator(::AWS::ResilienceHub::ListSopRecommendationsResponse)

    @input : ::AWS::ResilienceHub::ListSopRecommendationsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListSopRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sop_recommendations(@input)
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

  class ListSuggestedResiliencyPolicies
    include ::Iterator(::AWS::ResilienceHub::ListSuggestedResiliencyPoliciesResponse)

    @input : ::AWS::ResilienceHub::ListSuggestedResiliencyPoliciesRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListSuggestedResiliencyPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_suggested_resiliency_policies(@input)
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

  class ListTestRecommendations
    include ::Iterator(::AWS::ResilienceHub::ListTestRecommendationsResponse)

    @input : ::AWS::ResilienceHub::ListTestRecommendationsRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListTestRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_recommendations(@input)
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

  class ListUnsupportedAppVersionResources
    include ::Iterator(::AWS::ResilienceHub::ListUnsupportedAppVersionResourcesResponse)

    @input : ::AWS::ResilienceHub::ListUnsupportedAppVersionResourcesRequest

    def initialize(@client : ::AWS::ResilienceHub::Client, input : ::AWS::ResilienceHub::ListUnsupportedAppVersionResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_unsupported_app_version_resources(@input)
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

class AWS::ResilienceHub::ListAlarmRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListAppAssessmentComplianceDriftsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListAppAssessmentResourceDriftsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListAppAssessmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListAppComponentCompliancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListAppComponentRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListAppInputSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListAppsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListAppVersionAppComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListAppVersionResourceMappingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListAppVersionResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListAppVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListRecommendationTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListResiliencyPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListResourceGroupingRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListSopRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListSuggestedResiliencyPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListTestRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResilienceHub::ListUnsupportedAppVersionResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
