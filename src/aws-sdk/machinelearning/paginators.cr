module AWS::MachineLearning::Paginators
  class DescribeBatchPredictions
    include ::Iterator(::AWS::MachineLearning::DescribeBatchPredictionsResponse)

    @input : ::AWS::MachineLearning::DescribeBatchPredictionsRequest

    def initialize(@client : ::AWS::MachineLearning::Client, input : ::AWS::MachineLearning::DescribeBatchPredictionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_batch_predictions(@input)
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

  class DescribeDataSources
    include ::Iterator(::AWS::MachineLearning::DescribeDataSourcesResponse)

    @input : ::AWS::MachineLearning::DescribeDataSourcesRequest

    def initialize(@client : ::AWS::MachineLearning::Client, input : ::AWS::MachineLearning::DescribeDataSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_data_sources(@input)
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

  class DescribeEvaluations
    include ::Iterator(::AWS::MachineLearning::DescribeEvaluationsResponse)

    @input : ::AWS::MachineLearning::DescribeEvaluationsRequest

    def initialize(@client : ::AWS::MachineLearning::Client, input : ::AWS::MachineLearning::DescribeEvaluationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_evaluations(@input)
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

  class DescribeMLModels
    include ::Iterator(::AWS::MachineLearning::DescribeMLModelsResponse)

    @input : ::AWS::MachineLearning::DescribeMLModelsRequest

    def initialize(@client : ::AWS::MachineLearning::Client, input : ::AWS::MachineLearning::DescribeMLModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ml_models(@input)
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

class AWS::MachineLearning::DescribeBatchPredictionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MachineLearning::DescribeDataSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MachineLearning::DescribeEvaluationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MachineLearning::DescribeMLModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
