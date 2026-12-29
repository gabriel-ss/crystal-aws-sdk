module AWS::IVSRealTime::Paginators
  class ListCompositions
    include ::Iterator(::AWS::IVSRealTime::ListCompositionsResponse)

    @input : ::AWS::IVSRealTime::ListCompositionsRequest

    def initialize(@client : ::AWS::IVSRealTime::Client, input : ::AWS::IVSRealTime::ListCompositionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_compositions(@input)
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

  class ListEncoderConfigurations
    include ::Iterator(::AWS::IVSRealTime::ListEncoderConfigurationsResponse)

    @input : ::AWS::IVSRealTime::ListEncoderConfigurationsRequest

    def initialize(@client : ::AWS::IVSRealTime::Client, input : ::AWS::IVSRealTime::ListEncoderConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_encoder_configurations(@input)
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

  class ListIngestConfigurations
    include ::Iterator(::AWS::IVSRealTime::ListIngestConfigurationsResponse)

    @input : ::AWS::IVSRealTime::ListIngestConfigurationsRequest

    def initialize(@client : ::AWS::IVSRealTime::Client, input : ::AWS::IVSRealTime::ListIngestConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ingest_configurations(@input)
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

  class ListParticipantEvents
    include ::Iterator(::AWS::IVSRealTime::ListParticipantEventsResponse)

    @input : ::AWS::IVSRealTime::ListParticipantEventsRequest

    def initialize(@client : ::AWS::IVSRealTime::Client, input : ::AWS::IVSRealTime::ListParticipantEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_participant_events(@input)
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

  class ListParticipantReplicas
    include ::Iterator(::AWS::IVSRealTime::ListParticipantReplicasResponse)

    @input : ::AWS::IVSRealTime::ListParticipantReplicasRequest

    def initialize(@client : ::AWS::IVSRealTime::Client, input : ::AWS::IVSRealTime::ListParticipantReplicasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_participant_replicas(@input)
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

  class ListParticipants
    include ::Iterator(::AWS::IVSRealTime::ListParticipantsResponse)

    @input : ::AWS::IVSRealTime::ListParticipantsRequest

    def initialize(@client : ::AWS::IVSRealTime::Client, input : ::AWS::IVSRealTime::ListParticipantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_participants(@input)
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

  class ListPublicKeys
    include ::Iterator(::AWS::IVSRealTime::ListPublicKeysResponse)

    @input : ::AWS::IVSRealTime::ListPublicKeysRequest

    def initialize(@client : ::AWS::IVSRealTime::Client, input : ::AWS::IVSRealTime::ListPublicKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_public_keys(@input)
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

  class ListStages
    include ::Iterator(::AWS::IVSRealTime::ListStagesResponse)

    @input : ::AWS::IVSRealTime::ListStagesRequest

    def initialize(@client : ::AWS::IVSRealTime::Client, input : ::AWS::IVSRealTime::ListStagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stages(@input)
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

  class ListStageSessions
    include ::Iterator(::AWS::IVSRealTime::ListStageSessionsResponse)

    @input : ::AWS::IVSRealTime::ListStageSessionsRequest

    def initialize(@client : ::AWS::IVSRealTime::Client, input : ::AWS::IVSRealTime::ListStageSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stage_sessions(@input)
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

  class ListStorageConfigurations
    include ::Iterator(::AWS::IVSRealTime::ListStorageConfigurationsResponse)

    @input : ::AWS::IVSRealTime::ListStorageConfigurationsRequest

    def initialize(@client : ::AWS::IVSRealTime::Client, input : ::AWS::IVSRealTime::ListStorageConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_storage_configurations(@input)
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

class AWS::IVSRealTime::ListCompositionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVSRealTime::ListEncoderConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVSRealTime::ListIngestConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVSRealTime::ListParticipantEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVSRealTime::ListParticipantReplicasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVSRealTime::ListParticipantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVSRealTime::ListPublicKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVSRealTime::ListStagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVSRealTime::ListStageSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IVSRealTime::ListStorageConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
