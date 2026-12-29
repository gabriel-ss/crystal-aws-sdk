module AWS::AccessAnalyzer::Paginators
  class GetFindingRecommendation
    include ::Iterator(::AWS::AccessAnalyzer::GetFindingRecommendationResponse)

    @input : ::AWS::AccessAnalyzer::GetFindingRecommendationRequest

    def initialize(@client : ::AWS::AccessAnalyzer::Client, input : ::AWS::AccessAnalyzer::GetFindingRecommendationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_finding_recommendation(@input)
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

  class GetFindingV2
    include ::Iterator(::AWS::AccessAnalyzer::GetFindingV2Response)

    @input : ::AWS::AccessAnalyzer::GetFindingV2Request

    def initialize(@client : ::AWS::AccessAnalyzer::Client, input : ::AWS::AccessAnalyzer::GetFindingV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_finding_v2(@input)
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

  class ListAccessPreviewFindings
    include ::Iterator(::AWS::AccessAnalyzer::ListAccessPreviewFindingsResponse)

    @input : ::AWS::AccessAnalyzer::ListAccessPreviewFindingsRequest

    def initialize(@client : ::AWS::AccessAnalyzer::Client, input : ::AWS::AccessAnalyzer::ListAccessPreviewFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_preview_findings(@input)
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

  class ListAccessPreviews
    include ::Iterator(::AWS::AccessAnalyzer::ListAccessPreviewsResponse)

    @input : ::AWS::AccessAnalyzer::ListAccessPreviewsRequest

    def initialize(@client : ::AWS::AccessAnalyzer::Client, input : ::AWS::AccessAnalyzer::ListAccessPreviewsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_previews(@input)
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

  class ListAnalyzedResources
    include ::Iterator(::AWS::AccessAnalyzer::ListAnalyzedResourcesResponse)

    @input : ::AWS::AccessAnalyzer::ListAnalyzedResourcesRequest

    def initialize(@client : ::AWS::AccessAnalyzer::Client, input : ::AWS::AccessAnalyzer::ListAnalyzedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_analyzed_resources(@input)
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
    include ::Iterator(::AWS::AccessAnalyzer::ListFindingsResponse)

    @input : ::AWS::AccessAnalyzer::ListFindingsRequest

    def initialize(@client : ::AWS::AccessAnalyzer::Client, input : ::AWS::AccessAnalyzer::ListFindingsRequest)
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

  class ListFindingsV2
    include ::Iterator(::AWS::AccessAnalyzer::ListFindingsV2Response)

    @input : ::AWS::AccessAnalyzer::ListFindingsV2Request

    def initialize(@client : ::AWS::AccessAnalyzer::Client, input : ::AWS::AccessAnalyzer::ListFindingsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_findings_v2(@input)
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

  class ListPolicyGenerations
    include ::Iterator(::AWS::AccessAnalyzer::ListPolicyGenerationsResponse)

    @input : ::AWS::AccessAnalyzer::ListPolicyGenerationsRequest

    def initialize(@client : ::AWS::AccessAnalyzer::Client, input : ::AWS::AccessAnalyzer::ListPolicyGenerationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_generations(@input)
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

  class ValidatePolicy
    include ::Iterator(::AWS::AccessAnalyzer::ValidatePolicyResponse)

    @input : ::AWS::AccessAnalyzer::ValidatePolicyRequest

    def initialize(@client : ::AWS::AccessAnalyzer::Client, input : ::AWS::AccessAnalyzer::ValidatePolicyRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.validate_policy(@input)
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

  class ListAnalyzers
    include ::Iterator(::AWS::AccessAnalyzer::ListAnalyzersResponse)

    @input : ::AWS::AccessAnalyzer::ListAnalyzersRequest

    def initialize(@client : ::AWS::AccessAnalyzer::Client, input : ::AWS::AccessAnalyzer::ListAnalyzersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_analyzers(@input)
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

  class ListArchiveRules
    include ::Iterator(::AWS::AccessAnalyzer::ListArchiveRulesResponse)

    @input : ::AWS::AccessAnalyzer::ListArchiveRulesRequest

    def initialize(@client : ::AWS::AccessAnalyzer::Client, input : ::AWS::AccessAnalyzer::ListArchiveRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_archive_rules(@input)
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

class AWS::AccessAnalyzer::GetFindingRecommendationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AccessAnalyzer::GetFindingV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AccessAnalyzer::ListAccessPreviewFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AccessAnalyzer::ListAccessPreviewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AccessAnalyzer::ListAnalyzedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AccessAnalyzer::ListFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AccessAnalyzer::ListFindingsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AccessAnalyzer::ListPolicyGenerationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AccessAnalyzer::ValidatePolicyRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AccessAnalyzer::ListAnalyzersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AccessAnalyzer::ListArchiveRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
