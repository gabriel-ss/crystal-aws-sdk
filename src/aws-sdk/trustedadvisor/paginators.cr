module AWS::TrustedAdvisor::Paginators
  class ListChecks
    include ::Iterator(::AWS::TrustedAdvisor::ListChecksResponse)

    @input : ::AWS::TrustedAdvisor::ListChecksRequest

    def initialize(@client : ::AWS::TrustedAdvisor::Client, input : ::AWS::TrustedAdvisor::ListChecksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_checks(@input)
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

  class ListOrganizationRecommendationAccounts
    include ::Iterator(::AWS::TrustedAdvisor::ListOrganizationRecommendationAccountsResponse)

    @input : ::AWS::TrustedAdvisor::ListOrganizationRecommendationAccountsRequest

    def initialize(@client : ::AWS::TrustedAdvisor::Client, input : ::AWS::TrustedAdvisor::ListOrganizationRecommendationAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_organization_recommendation_accounts(@input)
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

  class ListOrganizationRecommendationResources
    include ::Iterator(::AWS::TrustedAdvisor::ListOrganizationRecommendationResourcesResponse)

    @input : ::AWS::TrustedAdvisor::ListOrganizationRecommendationResourcesRequest

    def initialize(@client : ::AWS::TrustedAdvisor::Client, input : ::AWS::TrustedAdvisor::ListOrganizationRecommendationResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_organization_recommendation_resources(@input)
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

  class ListOrganizationRecommendations
    include ::Iterator(::AWS::TrustedAdvisor::ListOrganizationRecommendationsResponse)

    @input : ::AWS::TrustedAdvisor::ListOrganizationRecommendationsRequest

    def initialize(@client : ::AWS::TrustedAdvisor::Client, input : ::AWS::TrustedAdvisor::ListOrganizationRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_organization_recommendations(@input)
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

  class ListRecommendationResources
    include ::Iterator(::AWS::TrustedAdvisor::ListRecommendationResourcesResponse)

    @input : ::AWS::TrustedAdvisor::ListRecommendationResourcesRequest

    def initialize(@client : ::AWS::TrustedAdvisor::Client, input : ::AWS::TrustedAdvisor::ListRecommendationResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommendation_resources(@input)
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

  class ListRecommendations
    include ::Iterator(::AWS::TrustedAdvisor::ListRecommendationsResponse)

    @input : ::AWS::TrustedAdvisor::ListRecommendationsRequest

    def initialize(@client : ::AWS::TrustedAdvisor::Client, input : ::AWS::TrustedAdvisor::ListRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommendations(@input)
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

  class ListRecommendationsForResource
    include ::Iterator(::AWS::TrustedAdvisor::ListRecommendationsForResourceResponse)

    @input : ::AWS::TrustedAdvisor::ListRecommendationsForResourceRequest

    def initialize(@client : ::AWS::TrustedAdvisor::Client, input : ::AWS::TrustedAdvisor::ListRecommendationsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommendations_for_resource(@input)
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

class AWS::TrustedAdvisor::ListChecksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TrustedAdvisor::ListOrganizationRecommendationAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TrustedAdvisor::ListOrganizationRecommendationResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TrustedAdvisor::ListOrganizationRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TrustedAdvisor::ListRecommendationResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TrustedAdvisor::ListRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TrustedAdvisor::ListRecommendationsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
