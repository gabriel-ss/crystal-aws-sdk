module AWS::GroundStation::Paginators
  class ListConfigs
    include ::Iterator(::AWS::GroundStation::ListConfigsResponse)

    @input : ::AWS::GroundStation::ListConfigsRequest

    def initialize(@client : ::AWS::GroundStation::Client, input : ::AWS::GroundStation::ListConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configs(@input)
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

  class ListContacts
    include ::Iterator(::AWS::GroundStation::ListContactsResponse)

    @input : ::AWS::GroundStation::ListContactsRequest

    def initialize(@client : ::AWS::GroundStation::Client, input : ::AWS::GroundStation::ListContactsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contacts(@input)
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

  class ListContactVersions
    include ::Iterator(::AWS::GroundStation::ListContactVersionsResponse)

    @input : ::AWS::GroundStation::ListContactVersionsRequest

    def initialize(@client : ::AWS::GroundStation::Client, input : ::AWS::GroundStation::ListContactVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contact_versions(@input)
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

  class ListDataflowEndpointGroups
    include ::Iterator(::AWS::GroundStation::ListDataflowEndpointGroupsResponse)

    @input : ::AWS::GroundStation::ListDataflowEndpointGroupsRequest

    def initialize(@client : ::AWS::GroundStation::Client, input : ::AWS::GroundStation::ListDataflowEndpointGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataflow_endpoint_groups(@input)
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

  class ListEphemerides
    include ::Iterator(::AWS::GroundStation::ListEphemeridesResponse)

    @input : ::AWS::GroundStation::ListEphemeridesRequest

    def initialize(@client : ::AWS::GroundStation::Client, input : ::AWS::GroundStation::ListEphemeridesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ephemerides(@input)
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

  class ListGroundStations
    include ::Iterator(::AWS::GroundStation::ListGroundStationsResponse)

    @input : ::AWS::GroundStation::ListGroundStationsRequest

    def initialize(@client : ::AWS::GroundStation::Client, input : ::AWS::GroundStation::ListGroundStationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ground_stations(@input)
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

  class ListAntennas
    include ::Iterator(::AWS::GroundStation::ListAntennasResponse)

    @input : ::AWS::GroundStation::ListAntennasRequest

    def initialize(@client : ::AWS::GroundStation::Client, input : ::AWS::GroundStation::ListAntennasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_antennas(@input)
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

  class ListGroundStationReservations
    include ::Iterator(::AWS::GroundStation::ListGroundStationReservationsResponse)

    @input : ::AWS::GroundStation::ListGroundStationReservationsRequest

    def initialize(@client : ::AWS::GroundStation::Client, input : ::AWS::GroundStation::ListGroundStationReservationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ground_station_reservations(@input)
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

  class ListMissionProfiles
    include ::Iterator(::AWS::GroundStation::ListMissionProfilesResponse)

    @input : ::AWS::GroundStation::ListMissionProfilesRequest

    def initialize(@client : ::AWS::GroundStation::Client, input : ::AWS::GroundStation::ListMissionProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_mission_profiles(@input)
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

  class ListSatellites
    include ::Iterator(::AWS::GroundStation::ListSatellitesResponse)

    @input : ::AWS::GroundStation::ListSatellitesRequest

    def initialize(@client : ::AWS::GroundStation::Client, input : ::AWS::GroundStation::ListSatellitesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_satellites(@input)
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

class AWS::GroundStation::ListConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GroundStation::ListContactsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GroundStation::ListContactVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GroundStation::ListDataflowEndpointGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GroundStation::ListEphemeridesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GroundStation::ListGroundStationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GroundStation::ListAntennasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GroundStation::ListGroundStationReservationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GroundStation::ListMissionProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GroundStation::ListSatellitesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
