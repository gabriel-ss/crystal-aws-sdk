module AWS::ChimeSDKMediaPipelines::Paginators
  class ListMediaCapturePipelines
    include ::Iterator(::AWS::ChimeSDKMediaPipelines::ListMediaCapturePipelinesResponse)

    @input : ::AWS::ChimeSDKMediaPipelines::ListMediaCapturePipelinesRequest

    def initialize(@client : ::AWS::ChimeSDKMediaPipelines::Client, input : ::AWS::ChimeSDKMediaPipelines::ListMediaCapturePipelinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_media_capture_pipelines(@input)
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

  class ListMediaInsightsPipelineConfigurations
    include ::Iterator(::AWS::ChimeSDKMediaPipelines::ListMediaInsightsPipelineConfigurationsResponse)

    @input : ::AWS::ChimeSDKMediaPipelines::ListMediaInsightsPipelineConfigurationsRequest

    def initialize(@client : ::AWS::ChimeSDKMediaPipelines::Client, input : ::AWS::ChimeSDKMediaPipelines::ListMediaInsightsPipelineConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_media_insights_pipeline_configurations(@input)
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

  class ListMediaPipelineKinesisVideoStreamPools
    include ::Iterator(::AWS::ChimeSDKMediaPipelines::ListMediaPipelineKinesisVideoStreamPoolsResponse)

    @input : ::AWS::ChimeSDKMediaPipelines::ListMediaPipelineKinesisVideoStreamPoolsRequest

    def initialize(@client : ::AWS::ChimeSDKMediaPipelines::Client, input : ::AWS::ChimeSDKMediaPipelines::ListMediaPipelineKinesisVideoStreamPoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_media_pipeline_kinesis_video_stream_pools(@input)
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

  class ListMediaPipelines
    include ::Iterator(::AWS::ChimeSDKMediaPipelines::ListMediaPipelinesResponse)

    @input : ::AWS::ChimeSDKMediaPipelines::ListMediaPipelinesRequest

    def initialize(@client : ::AWS::ChimeSDKMediaPipelines::Client, input : ::AWS::ChimeSDKMediaPipelines::ListMediaPipelinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_media_pipelines(@input)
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

class AWS::ChimeSDKMediaPipelines::ListMediaCapturePipelinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMediaPipelines::ListMediaInsightsPipelineConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMediaPipelines::ListMediaPipelineKinesisVideoStreamPoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ChimeSDKMediaPipelines::ListMediaPipelinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
