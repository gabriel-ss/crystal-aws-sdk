module AWS::MarketplaceCatalog::Paginators
  class DescribeAssessment
    include ::Iterator(::AWS::MarketplaceCatalog::DescribeAssessmentResponse)

    @input : ::AWS::MarketplaceCatalog::DescribeAssessmentRequest

    def initialize(@client : ::AWS::MarketplaceCatalog::Client, input : ::AWS::MarketplaceCatalog::DescribeAssessmentRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_assessment(@input)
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
    include ::Iterator(::AWS::MarketplaceCatalog::ListAssessmentsResponse)

    @input : ::AWS::MarketplaceCatalog::ListAssessmentsRequest

    def initialize(@client : ::AWS::MarketplaceCatalog::Client, input : ::AWS::MarketplaceCatalog::ListAssessmentsRequest)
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

  class ListChangeSets
    include ::Iterator(::AWS::MarketplaceCatalog::ListChangeSetsResponse)

    @input : ::AWS::MarketplaceCatalog::ListChangeSetsRequest

    def initialize(@client : ::AWS::MarketplaceCatalog::Client, input : ::AWS::MarketplaceCatalog::ListChangeSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_change_sets(@input)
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

  class ListEntities
    include ::Iterator(::AWS::MarketplaceCatalog::ListEntitiesResponse)

    @input : ::AWS::MarketplaceCatalog::ListEntitiesRequest

    def initialize(@client : ::AWS::MarketplaceCatalog::Client, input : ::AWS::MarketplaceCatalog::ListEntitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entities(@input)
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

class AWS::MarketplaceCatalog::DescribeAssessmentRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceCatalog::ListAssessmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceCatalog::ListChangeSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceCatalog::ListEntitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
