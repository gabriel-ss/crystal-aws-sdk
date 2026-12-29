module AWS::MediaTailor::Paginators
  class ListAlerts
    include ::Iterator(::AWS::MediaTailor::ListAlertsResponse)

    @input : ::AWS::MediaTailor::ListAlertsRequest

    def initialize(@client : ::AWS::MediaTailor::Client, input : ::AWS::MediaTailor::ListAlertsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_alerts(@input)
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

  class ListChannels
    include ::Iterator(::AWS::MediaTailor::ListChannelsResponse)

    @input : ::AWS::MediaTailor::ListChannelsRequest

    def initialize(@client : ::AWS::MediaTailor::Client, input : ::AWS::MediaTailor::ListChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channels(@input)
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

  class GetChannelSchedule
    include ::Iterator(::AWS::MediaTailor::GetChannelScheduleResponse)

    @input : ::AWS::MediaTailor::GetChannelScheduleRequest

    def initialize(@client : ::AWS::MediaTailor::Client, input : ::AWS::MediaTailor::GetChannelScheduleRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_channel_schedule(@input)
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

  class ListFunctions
    include ::Iterator(::AWS::MediaTailor::ListFunctionsResponse)

    @input : ::AWS::MediaTailor::ListFunctionsRequest

    def initialize(@client : ::AWS::MediaTailor::Client, input : ::AWS::MediaTailor::ListFunctionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_functions(@input)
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

  class ListLiveSources
    include ::Iterator(::AWS::MediaTailor::ListLiveSourcesResponse)

    @input : ::AWS::MediaTailor::ListLiveSourcesRequest

    def initialize(@client : ::AWS::MediaTailor::Client, input : ::AWS::MediaTailor::ListLiveSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_live_sources(@input)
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

  class ListPlaybackConfigurations
    include ::Iterator(::AWS::MediaTailor::ListPlaybackConfigurationsResponse)

    @input : ::AWS::MediaTailor::ListPlaybackConfigurationsRequest

    def initialize(@client : ::AWS::MediaTailor::Client, input : ::AWS::MediaTailor::ListPlaybackConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_playback_configurations(@input)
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

  class ListPrefetchSchedules
    include ::Iterator(::AWS::MediaTailor::ListPrefetchSchedulesResponse)

    @input : ::AWS::MediaTailor::ListPrefetchSchedulesRequest

    def initialize(@client : ::AWS::MediaTailor::Client, input : ::AWS::MediaTailor::ListPrefetchSchedulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_prefetch_schedules(@input)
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

  class ListSourceLocations
    include ::Iterator(::AWS::MediaTailor::ListSourceLocationsResponse)

    @input : ::AWS::MediaTailor::ListSourceLocationsRequest

    def initialize(@client : ::AWS::MediaTailor::Client, input : ::AWS::MediaTailor::ListSourceLocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_source_locations(@input)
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

  class ListVodSources
    include ::Iterator(::AWS::MediaTailor::ListVodSourcesResponse)

    @input : ::AWS::MediaTailor::ListVodSourcesRequest

    def initialize(@client : ::AWS::MediaTailor::Client, input : ::AWS::MediaTailor::ListVodSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vod_sources(@input)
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

class AWS::MediaTailor::ListAlertsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaTailor::ListChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaTailor::GetChannelScheduleRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaTailor::ListFunctionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaTailor::ListLiveSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaTailor::ListPlaybackConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaTailor::ListPrefetchSchedulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaTailor::ListSourceLocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaTailor::ListVodSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
