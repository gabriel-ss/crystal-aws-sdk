module AWS::Location::Paginators
  class ListKeys
    include ::Iterator(::AWS::Location::ListKeysResponse)

    @input : ::AWS::Location::ListKeysRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::ListKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_keys(@input)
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

  class ListGeofenceCollections
    include ::Iterator(::AWS::Location::ListGeofenceCollectionsResponse)

    @input : ::AWS::Location::ListGeofenceCollectionsRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::ListGeofenceCollectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_geofence_collections(@input)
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

  class ForecastGeofenceEvents
    include ::Iterator(::AWS::Location::ForecastGeofenceEventsResponse)

    @input : ::AWS::Location::ForecastGeofenceEventsRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::ForecastGeofenceEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.forecast_geofence_events(@input)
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

  class ListGeofences
    include ::Iterator(::AWS::Location::ListGeofencesResponse)

    @input : ::AWS::Location::ListGeofencesRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::ListGeofencesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_geofences(@input)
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

  class ListJobs
    include ::Iterator(::AWS::Location::ListJobsResponse)

    @input : ::AWS::Location::ListJobsRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::ListJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_jobs(@input)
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

  class ListMaps
    include ::Iterator(::AWS::Location::ListMapsResponse)

    @input : ::AWS::Location::ListMapsRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::ListMapsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_maps(@input)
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

  class ListPlaceIndexes
    include ::Iterator(::AWS::Location::ListPlaceIndexesResponse)

    @input : ::AWS::Location::ListPlaceIndexesRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::ListPlaceIndexesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_place_indexes(@input)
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

  class ListRouteCalculators
    include ::Iterator(::AWS::Location::ListRouteCalculatorsResponse)

    @input : ::AWS::Location::ListRouteCalculatorsRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::ListRouteCalculatorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_route_calculators(@input)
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

  class ListTrackers
    include ::Iterator(::AWS::Location::ListTrackersResponse)

    @input : ::AWS::Location::ListTrackersRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::ListTrackersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trackers(@input)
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

  class GetDevicePositionHistory
    include ::Iterator(::AWS::Location::GetDevicePositionHistoryResponse)

    @input : ::AWS::Location::GetDevicePositionHistoryRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::GetDevicePositionHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_device_position_history(@input)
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

  class ListDevicePositions
    include ::Iterator(::AWS::Location::ListDevicePositionsResponse)

    @input : ::AWS::Location::ListDevicePositionsRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::ListDevicePositionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_device_positions(@input)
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

  class ListTrackerConsumers
    include ::Iterator(::AWS::Location::ListTrackerConsumersResponse)

    @input : ::AWS::Location::ListTrackerConsumersRequest

    def initialize(@client : ::AWS::Location::Client, input : ::AWS::Location::ListTrackerConsumersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tracker_consumers(@input)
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

class AWS::Location::ListKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Location::ListGeofenceCollectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Location::ForecastGeofenceEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Location::ListGeofencesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Location::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Location::ListMapsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Location::ListPlaceIndexesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Location::ListRouteCalculatorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Location::ListTrackersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Location::GetDevicePositionHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Location::ListDevicePositionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Location::ListTrackerConsumersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
