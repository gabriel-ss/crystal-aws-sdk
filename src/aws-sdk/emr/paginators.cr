module AWS::EMR::Paginators
  class ListBootstrapActions
    include ::Iterator(::AWS::EMR::ListBootstrapActionsResponse)

    @input : ::AWS::EMR::ListBootstrapActionsRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListBootstrapActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_bootstrap_actions(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListClusters
    include ::Iterator(::AWS::EMR::ListClustersResponse)

    @input : ::AWS::EMR::ListClustersRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_clusters(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListInstanceFleets
    include ::Iterator(::AWS::EMR::ListInstanceFleetsResponse)

    @input : ::AWS::EMR::ListInstanceFleetsRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListInstanceFleetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_instance_fleets(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListInstanceGroups
    include ::Iterator(::AWS::EMR::ListInstanceGroupsResponse)

    @input : ::AWS::EMR::ListInstanceGroupsRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListInstanceGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_instance_groups(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListInstances
    include ::Iterator(::AWS::EMR::ListInstancesResponse)

    @input : ::AWS::EMR::ListInstancesRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_instances(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListNotebookExecutions
    include ::Iterator(::AWS::EMR::ListNotebookExecutionsResponse)

    @input : ::AWS::EMR::ListNotebookExecutionsRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListNotebookExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_notebook_executions(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListReleaseLabels
    include ::Iterator(::AWS::EMR::ListReleaseLabelsResponse)

    @input : ::AWS::EMR::ListReleaseLabelsRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListReleaseLabelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_release_labels(@input)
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

  class ListSecurityConfigurations
    include ::Iterator(::AWS::EMR::ListSecurityConfigurationsResponse)

    @input : ::AWS::EMR::ListSecurityConfigurationsRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListSecurityConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_security_configurations(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListSessions
    include ::Iterator(::AWS::EMR::ListSessionsResponse)

    @input : ::AWS::EMR::ListSessionsRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sessions(@input)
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

  class ListSteps
    include ::Iterator(::AWS::EMR::ListStepsResponse)

    @input : ::AWS::EMR::ListStepsRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListStepsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_steps(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListStudios
    include ::Iterator(::AWS::EMR::ListStudiosResponse)

    @input : ::AWS::EMR::ListStudiosRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListStudiosRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_studios(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListStudioSessionMappings
    include ::Iterator(::AWS::EMR::ListStudioSessionMappingsResponse)

    @input : ::AWS::EMR::ListStudioSessionMappingsRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListStudioSessionMappingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_studio_session_mappings(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListSupportedInstanceTypes
    include ::Iterator(::AWS::EMR::ListSupportedInstanceTypesResponse)

    @input : ::AWS::EMR::ListSupportedInstanceTypesRequest

    def initialize(@client : ::AWS::EMR::Client, input : ::AWS::EMR::ListSupportedInstanceTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_supported_instance_types(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end
end

class AWS::EMR::ListBootstrapActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EMR::ListClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EMR::ListInstanceFleetsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EMR::ListInstanceGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EMR::ListInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EMR::ListNotebookExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EMR::ListReleaseLabelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EMR::ListSecurityConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EMR::ListSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EMR::ListStepsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EMR::ListStudiosRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EMR::ListStudioSessionMappingsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EMR::ListSupportedInstanceTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
