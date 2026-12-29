module AWS::LookoutEquipment::Paginators
  class ListDataIngestionJobs
    include ::Iterator(::AWS::LookoutEquipment::ListDataIngestionJobsResponse)

    @input : ::AWS::LookoutEquipment::ListDataIngestionJobsRequest

    def initialize(@client : ::AWS::LookoutEquipment::Client, input : ::AWS::LookoutEquipment::ListDataIngestionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_ingestion_jobs(@input)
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

  class ListDatasets
    include ::Iterator(::AWS::LookoutEquipment::ListDatasetsResponse)

    @input : ::AWS::LookoutEquipment::ListDatasetsRequest

    def initialize(@client : ::AWS::LookoutEquipment::Client, input : ::AWS::LookoutEquipment::ListDatasetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_datasets(@input)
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

  class ListInferenceEvents
    include ::Iterator(::AWS::LookoutEquipment::ListInferenceEventsResponse)

    @input : ::AWS::LookoutEquipment::ListInferenceEventsRequest

    def initialize(@client : ::AWS::LookoutEquipment::Client, input : ::AWS::LookoutEquipment::ListInferenceEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inference_events(@input)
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

  class ListInferenceExecutions
    include ::Iterator(::AWS::LookoutEquipment::ListInferenceExecutionsResponse)

    @input : ::AWS::LookoutEquipment::ListInferenceExecutionsRequest

    def initialize(@client : ::AWS::LookoutEquipment::Client, input : ::AWS::LookoutEquipment::ListInferenceExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inference_executions(@input)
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

  class ListInferenceSchedulers
    include ::Iterator(::AWS::LookoutEquipment::ListInferenceSchedulersResponse)

    @input : ::AWS::LookoutEquipment::ListInferenceSchedulersRequest

    def initialize(@client : ::AWS::LookoutEquipment::Client, input : ::AWS::LookoutEquipment::ListInferenceSchedulersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inference_schedulers(@input)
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

  class ListLabelGroups
    include ::Iterator(::AWS::LookoutEquipment::ListLabelGroupsResponse)

    @input : ::AWS::LookoutEquipment::ListLabelGroupsRequest

    def initialize(@client : ::AWS::LookoutEquipment::Client, input : ::AWS::LookoutEquipment::ListLabelGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_label_groups(@input)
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

  class ListLabels
    include ::Iterator(::AWS::LookoutEquipment::ListLabelsResponse)

    @input : ::AWS::LookoutEquipment::ListLabelsRequest

    def initialize(@client : ::AWS::LookoutEquipment::Client, input : ::AWS::LookoutEquipment::ListLabelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_labels(@input)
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

  class ListModels
    include ::Iterator(::AWS::LookoutEquipment::ListModelsResponse)

    @input : ::AWS::LookoutEquipment::ListModelsRequest

    def initialize(@client : ::AWS::LookoutEquipment::Client, input : ::AWS::LookoutEquipment::ListModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_models(@input)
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

  class ListModelVersions
    include ::Iterator(::AWS::LookoutEquipment::ListModelVersionsResponse)

    @input : ::AWS::LookoutEquipment::ListModelVersionsRequest

    def initialize(@client : ::AWS::LookoutEquipment::Client, input : ::AWS::LookoutEquipment::ListModelVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_versions(@input)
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

  class ListRetrainingSchedulers
    include ::Iterator(::AWS::LookoutEquipment::ListRetrainingSchedulersResponse)

    @input : ::AWS::LookoutEquipment::ListRetrainingSchedulersRequest

    def initialize(@client : ::AWS::LookoutEquipment::Client, input : ::AWS::LookoutEquipment::ListRetrainingSchedulersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_retraining_schedulers(@input)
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

  class ListSensorStatistics
    include ::Iterator(::AWS::LookoutEquipment::ListSensorStatisticsResponse)

    @input : ::AWS::LookoutEquipment::ListSensorStatisticsRequest

    def initialize(@client : ::AWS::LookoutEquipment::Client, input : ::AWS::LookoutEquipment::ListSensorStatisticsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sensor_statistics(@input)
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

class AWS::LookoutEquipment::ListDataIngestionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LookoutEquipment::ListDatasetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LookoutEquipment::ListInferenceEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LookoutEquipment::ListInferenceExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LookoutEquipment::ListInferenceSchedulersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LookoutEquipment::ListLabelGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LookoutEquipment::ListLabelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LookoutEquipment::ListModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LookoutEquipment::ListModelVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LookoutEquipment::ListRetrainingSchedulersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LookoutEquipment::ListSensorStatisticsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
