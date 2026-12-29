module AWS::ApplicationSignals::Paginators
  class GetInstrumentationConfigurationStatus
    include ::Iterator(::AWS::ApplicationSignals::GetInstrumentationConfigurationStatusResponse)

    @input : ::AWS::ApplicationSignals::GetInstrumentationConfigurationStatusRequest

    def initialize(@client : ::AWS::ApplicationSignals::Client, input : ::AWS::ApplicationSignals::GetInstrumentationConfigurationStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_instrumentation_configuration_status(@input)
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

  class ListEntityEvents
    include ::Iterator(::AWS::ApplicationSignals::ListEntityEventsResponse)

    @input : ::AWS::ApplicationSignals::ListEntityEventsRequest

    def initialize(@client : ::AWS::ApplicationSignals::Client, input : ::AWS::ApplicationSignals::ListEntityEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entity_events(@input)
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

  class ListInstrumentationConfigurations
    include ::Iterator(::AWS::ApplicationSignals::InstrumentationConfigurationsPage)

    @input : ::AWS::ApplicationSignals::ListInstrumentationConfigurationsRequest

    def initialize(@client : ::AWS::ApplicationSignals::Client, input : ::AWS::ApplicationSignals::ListInstrumentationConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_instrumentation_configurations(@input)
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

  class ListServiceDependencies
    include ::Iterator(::AWS::ApplicationSignals::ListServiceDependenciesResponse)

    @input : ::AWS::ApplicationSignals::ListServiceDependenciesRequest

    def initialize(@client : ::AWS::ApplicationSignals::Client, input : ::AWS::ApplicationSignals::ListServiceDependenciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_dependencies(@input)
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

  class ListServiceDependents
    include ::Iterator(::AWS::ApplicationSignals::ListServiceDependentsResponse)

    @input : ::AWS::ApplicationSignals::ListServiceDependentsRequest

    def initialize(@client : ::AWS::ApplicationSignals::Client, input : ::AWS::ApplicationSignals::ListServiceDependentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_dependents(@input)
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

  class ListServiceLevelObjectiveExclusionWindows
    include ::Iterator(::AWS::ApplicationSignals::ListServiceLevelObjectiveExclusionWindowsResponse)

    @input : ::AWS::ApplicationSignals::ListServiceLevelObjectiveExclusionWindowsRequest

    def initialize(@client : ::AWS::ApplicationSignals::Client, input : ::AWS::ApplicationSignals::ListServiceLevelObjectiveExclusionWindowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_level_objective_exclusion_windows(@input)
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

  class ListServiceOperations
    include ::Iterator(::AWS::ApplicationSignals::ListServiceOperationsResponse)

    @input : ::AWS::ApplicationSignals::ListServiceOperationsRequest

    def initialize(@client : ::AWS::ApplicationSignals::Client, input : ::AWS::ApplicationSignals::ListServiceOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_operations(@input)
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

  class ListServices
    include ::Iterator(::AWS::ApplicationSignals::ListServicesResponse)

    @input : ::AWS::ApplicationSignals::ListServicesRequest

    def initialize(@client : ::AWS::ApplicationSignals::Client, input : ::AWS::ApplicationSignals::ListServicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_services(@input)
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

  class ListServiceStates
    include ::Iterator(::AWS::ApplicationSignals::ListServiceStatesResponse)

    @input : ::AWS::ApplicationSignals::ListServiceStatesRequest

    def initialize(@client : ::AWS::ApplicationSignals::Client, input : ::AWS::ApplicationSignals::ListServiceStatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_states(@input)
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

  class ListServiceLevelObjectives
    include ::Iterator(::AWS::ApplicationSignals::ListServiceLevelObjectivesResponse)

    @input : ::AWS::ApplicationSignals::ListServiceLevelObjectivesRequest

    def initialize(@client : ::AWS::ApplicationSignals::Client, input : ::AWS::ApplicationSignals::ListServiceLevelObjectivesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_level_objectives(@input)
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

class AWS::ApplicationSignals::GetInstrumentationConfigurationStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationSignals::ListEntityEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationSignals::ListInstrumentationConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationSignals::ListServiceDependenciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationSignals::ListServiceDependentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationSignals::ListServiceLevelObjectiveExclusionWindowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationSignals::ListServiceOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationSignals::ListServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationSignals::ListServiceStatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationSignals::ListServiceLevelObjectivesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
