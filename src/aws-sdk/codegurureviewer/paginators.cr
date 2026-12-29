module AWS::CodeGuruReviewer::Paginators
  class ListCodeReviews
    include ::Iterator(::AWS::CodeGuruReviewer::ListCodeReviewsResponse)

    @input : ::AWS::CodeGuruReviewer::ListCodeReviewsRequest

    def initialize(@client : ::AWS::CodeGuruReviewer::Client, input : ::AWS::CodeGuruReviewer::ListCodeReviewsRequest)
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

  class ListRecommendationFeedback
    include ::Iterator(::AWS::CodeGuruReviewer::ListRecommendationFeedbackResponse)

    @input : ::AWS::CodeGuruReviewer::ListRecommendationFeedbackRequest

    def initialize(@client : ::AWS::CodeGuruReviewer::Client, input : ::AWS::CodeGuruReviewer::ListRecommendationFeedbackRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommendation_feedback(@input)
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
    include ::Iterator(::AWS::CodeGuruReviewer::ListRecommendationsResponse)

    @input : ::AWS::CodeGuruReviewer::ListRecommendationsRequest

    def initialize(@client : ::AWS::CodeGuruReviewer::Client, input : ::AWS::CodeGuruReviewer::ListRecommendationsRequest)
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

  class ListRepositoryAssociations
    include ::Iterator(::AWS::CodeGuruReviewer::ListRepositoryAssociationsResponse)

    @input : ::AWS::CodeGuruReviewer::ListRepositoryAssociationsRequest

    def initialize(@client : ::AWS::CodeGuruReviewer::Client, input : ::AWS::CodeGuruReviewer::ListRepositoryAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_repository_associations(@input)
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

class AWS::CodeGuruReviewer::ListCodeReviewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeGuruReviewer::ListRecommendationFeedbackRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeGuruReviewer::ListRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeGuruReviewer::ListRepositoryAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
