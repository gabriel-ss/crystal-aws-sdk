module AWS::ControlTower::Paginators
  class ListBaselines
    include ::Iterator(::AWS::ControlTower::ListBaselinesResponse)

    @input : ::AWS::ControlTower::ListBaselinesRequest

    def initialize(@client : ::AWS::ControlTower::Client, input : ::AWS::ControlTower::ListBaselinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_baselines(@input)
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

  class ListControlOperations
    include ::Iterator(::AWS::ControlTower::ListControlOperationsResponse)

    @input : ::AWS::ControlTower::ListControlOperationsRequest

    def initialize(@client : ::AWS::ControlTower::Client, input : ::AWS::ControlTower::ListControlOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_control_operations(@input)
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

  class ListEnabledBaselines
    include ::Iterator(::AWS::ControlTower::ListEnabledBaselinesResponse)

    @input : ::AWS::ControlTower::ListEnabledBaselinesRequest

    def initialize(@client : ::AWS::ControlTower::Client, input : ::AWS::ControlTower::ListEnabledBaselinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_enabled_baselines(@input)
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

  class ListEnabledControls
    include ::Iterator(::AWS::ControlTower::ListEnabledControlsResponse)

    @input : ::AWS::ControlTower::ListEnabledControlsRequest

    def initialize(@client : ::AWS::ControlTower::Client, input : ::AWS::ControlTower::ListEnabledControlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_enabled_controls(@input)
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

  class ListLandingZoneOperations
    include ::Iterator(::AWS::ControlTower::ListLandingZoneOperationsResponse)

    @input : ::AWS::ControlTower::ListLandingZoneOperationsRequest

    def initialize(@client : ::AWS::ControlTower::Client, input : ::AWS::ControlTower::ListLandingZoneOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_landing_zone_operations(@input)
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

  class ListLandingZones
    include ::Iterator(::AWS::ControlTower::ListLandingZonesResponse)

    @input : ::AWS::ControlTower::ListLandingZonesRequest

    def initialize(@client : ::AWS::ControlTower::Client, input : ::AWS::ControlTower::ListLandingZonesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_landing_zones(@input)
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

class AWS::ControlTower::ListBaselinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ControlTower::ListControlOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ControlTower::ListEnabledBaselinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ControlTower::ListEnabledControlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ControlTower::ListLandingZoneOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ControlTower::ListLandingZonesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
