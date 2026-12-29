module AWS::CleanRoomsML::Paginators
  class ListCollaborationConfiguredModelAlgorithmAssociations
    include ::Iterator(::AWS::CleanRoomsML::ListCollaborationConfiguredModelAlgorithmAssociationsResponse)

    @input : ::AWS::CleanRoomsML::ListCollaborationConfiguredModelAlgorithmAssociationsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListCollaborationConfiguredModelAlgorithmAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaboration_configured_model_algorithm_associations(@input)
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

  class ListCollaborationMLInputChannels
    include ::Iterator(::AWS::CleanRoomsML::ListCollaborationMLInputChannelsResponse)

    @input : ::AWS::CleanRoomsML::ListCollaborationMLInputChannelsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListCollaborationMLInputChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaboration_ml_input_channels(@input)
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

  class ListCollaborationTrainedModelExportJobs
    include ::Iterator(::AWS::CleanRoomsML::ListCollaborationTrainedModelExportJobsResponse)

    @input : ::AWS::CleanRoomsML::ListCollaborationTrainedModelExportJobsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListCollaborationTrainedModelExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaboration_trained_model_export_jobs(@input)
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

  class ListCollaborationTrainedModelInferenceJobs
    include ::Iterator(::AWS::CleanRoomsML::ListCollaborationTrainedModelInferenceJobsResponse)

    @input : ::AWS::CleanRoomsML::ListCollaborationTrainedModelInferenceJobsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListCollaborationTrainedModelInferenceJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaboration_trained_model_inference_jobs(@input)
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

  class ListCollaborationTrainedModels
    include ::Iterator(::AWS::CleanRoomsML::ListCollaborationTrainedModelsResponse)

    @input : ::AWS::CleanRoomsML::ListCollaborationTrainedModelsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListCollaborationTrainedModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaboration_trained_models(@input)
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

  class ListAudienceExportJobs
    include ::Iterator(::AWS::CleanRoomsML::ListAudienceExportJobsResponse)

    @input : ::AWS::CleanRoomsML::ListAudienceExportJobsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListAudienceExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_audience_export_jobs(@input)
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

  class ListAudienceGenerationJobs
    include ::Iterator(::AWS::CleanRoomsML::ListAudienceGenerationJobsResponse)

    @input : ::AWS::CleanRoomsML::ListAudienceGenerationJobsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListAudienceGenerationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_audience_generation_jobs(@input)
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

  class ListAudienceModels
    include ::Iterator(::AWS::CleanRoomsML::ListAudienceModelsResponse)

    @input : ::AWS::CleanRoomsML::ListAudienceModelsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListAudienceModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_audience_models(@input)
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

  class ListConfiguredAudienceModels
    include ::Iterator(::AWS::CleanRoomsML::ListConfiguredAudienceModelsResponse)

    @input : ::AWS::CleanRoomsML::ListConfiguredAudienceModelsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListConfiguredAudienceModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configured_audience_models(@input)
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

  class ListConfiguredModelAlgorithms
    include ::Iterator(::AWS::CleanRoomsML::ListConfiguredModelAlgorithmsResponse)

    @input : ::AWS::CleanRoomsML::ListConfiguredModelAlgorithmsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListConfiguredModelAlgorithmsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configured_model_algorithms(@input)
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

  class ListConfiguredModelAlgorithmAssociations
    include ::Iterator(::AWS::CleanRoomsML::ListConfiguredModelAlgorithmAssociationsResponse)

    @input : ::AWS::CleanRoomsML::ListConfiguredModelAlgorithmAssociationsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListConfiguredModelAlgorithmAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configured_model_algorithm_associations(@input)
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

  class ListMLInputChannels
    include ::Iterator(::AWS::CleanRoomsML::ListMLInputChannelsResponse)

    @input : ::AWS::CleanRoomsML::ListMLInputChannelsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListMLInputChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ml_input_channels(@input)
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

  class ListTrainedModels
    include ::Iterator(::AWS::CleanRoomsML::ListTrainedModelsResponse)

    @input : ::AWS::CleanRoomsML::ListTrainedModelsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListTrainedModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trained_models(@input)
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

  class ListTrainedModelVersions
    include ::Iterator(::AWS::CleanRoomsML::ListTrainedModelVersionsResponse)

    @input : ::AWS::CleanRoomsML::ListTrainedModelVersionsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListTrainedModelVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trained_model_versions(@input)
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

  class ListTrainedModelInferenceJobs
    include ::Iterator(::AWS::CleanRoomsML::ListTrainedModelInferenceJobsResponse)

    @input : ::AWS::CleanRoomsML::ListTrainedModelInferenceJobsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListTrainedModelInferenceJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trained_model_inference_jobs(@input)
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

  class ListTrainingDatasets
    include ::Iterator(::AWS::CleanRoomsML::ListTrainingDatasetsResponse)

    @input : ::AWS::CleanRoomsML::ListTrainingDatasetsRequest

    def initialize(@client : ::AWS::CleanRoomsML::Client, input : ::AWS::CleanRoomsML::ListTrainingDatasetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_training_datasets(@input)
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

class AWS::CleanRoomsML::ListCollaborationConfiguredModelAlgorithmAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListCollaborationMLInputChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListCollaborationTrainedModelExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListCollaborationTrainedModelInferenceJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListCollaborationTrainedModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListAudienceExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListAudienceGenerationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListAudienceModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListConfiguredAudienceModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListConfiguredModelAlgorithmsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListConfiguredModelAlgorithmAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListMLInputChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListTrainedModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListTrainedModelVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListTrainedModelInferenceJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRoomsML::ListTrainingDatasetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
