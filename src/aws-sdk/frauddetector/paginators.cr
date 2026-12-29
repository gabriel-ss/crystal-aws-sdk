module AWS::FraudDetector::Paginators
  class DescribeModelVersions
    include ::Iterator(::AWS::FraudDetector::DescribeModelVersionsResponse)

    @input : ::AWS::FraudDetector::DescribeModelVersionsRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::DescribeModelVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_model_versions(@input)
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

  class GetBatchImportJobs
    include ::Iterator(::AWS::FraudDetector::GetBatchImportJobsResponse)

    @input : ::AWS::FraudDetector::GetBatchImportJobsRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetBatchImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_batch_import_jobs(@input)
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

  class GetBatchPredictionJobs
    include ::Iterator(::AWS::FraudDetector::GetBatchPredictionJobsResponse)

    @input : ::AWS::FraudDetector::GetBatchPredictionJobsRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetBatchPredictionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_batch_prediction_jobs(@input)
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

  class GetDetectors
    include ::Iterator(::AWS::FraudDetector::GetDetectorsResponse)

    @input : ::AWS::FraudDetector::GetDetectorsRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetDetectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_detectors(@input)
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

  class GetEntityTypes
    include ::Iterator(::AWS::FraudDetector::GetEntityTypesResponse)

    @input : ::AWS::FraudDetector::GetEntityTypesRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetEntityTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_entity_types(@input)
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

  class GetEventTypes
    include ::Iterator(::AWS::FraudDetector::GetEventTypesResponse)

    @input : ::AWS::FraudDetector::GetEventTypesRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetEventTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_event_types(@input)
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

  class GetExternalModels
    include ::Iterator(::AWS::FraudDetector::GetExternalModelsResponse)

    @input : ::AWS::FraudDetector::GetExternalModelsRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetExternalModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_external_models(@input)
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

  class GetLabels
    include ::Iterator(::AWS::FraudDetector::GetLabelsResponse)

    @input : ::AWS::FraudDetector::GetLabelsRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetLabelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_labels(@input)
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

  class GetListElements
    include ::Iterator(::AWS::FraudDetector::GetListElementsResponse)

    @input : ::AWS::FraudDetector::GetListElementsRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetListElementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_list_elements(@input)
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

  class GetListsMetadata
    include ::Iterator(::AWS::FraudDetector::GetListsMetadataResponse)

    @input : ::AWS::FraudDetector::GetListsMetadataRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetListsMetadataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_lists_metadata(@input)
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

  class GetModels
    include ::Iterator(::AWS::FraudDetector::GetModelsResponse)

    @input : ::AWS::FraudDetector::GetModelsRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_models(@input)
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

  class GetOutcomes
    include ::Iterator(::AWS::FraudDetector::GetOutcomesResponse)

    @input : ::AWS::FraudDetector::GetOutcomesRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetOutcomesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_outcomes(@input)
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

  class GetRules
    include ::Iterator(::AWS::FraudDetector::GetRulesResponse)

    @input : ::AWS::FraudDetector::GetRulesRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_rules(@input)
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

  class GetVariables
    include ::Iterator(::AWS::FraudDetector::GetVariablesResponse)

    @input : ::AWS::FraudDetector::GetVariablesRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::GetVariablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_variables(@input)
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

  class ListEventPredictions
    include ::Iterator(::AWS::FraudDetector::ListEventPredictionsResponse)

    @input : ::AWS::FraudDetector::ListEventPredictionsRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::ListEventPredictionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_predictions(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::FraudDetector::ListTagsForResourceResponse)

    @input : ::AWS::FraudDetector::ListTagsForResourceRequest

    def initialize(@client : ::AWS::FraudDetector::Client, input : ::AWS::FraudDetector::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

class AWS::FraudDetector::DescribeModelVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetBatchImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetBatchPredictionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetDetectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetEntityTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetEventTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetExternalModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetLabelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetListElementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetListsMetadataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetOutcomesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::GetVariablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::ListEventPredictionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FraudDetector::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
