module AWS::BackupExternal::Paginators
  class ListAppliances
    include ::Iterator(::AWS::BackupExternal::ListAppliancesResponse)

    @input : ::AWS::BackupExternal::ListAppliancesRequest

    def initialize(@client : ::AWS::BackupExternal::Client, input : ::AWS::BackupExternal::ListAppliancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_appliances(@input)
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

  class ListDisks
    include ::Iterator(::AWS::BackupExternal::ListDisksResponse)

    @input : ::AWS::BackupExternal::ListDisksRequest

    def initialize(@client : ::AWS::BackupExternal::Client, input : ::AWS::BackupExternal::ListDisksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_disks(@input)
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

  class ListNodes
    include ::Iterator(::AWS::BackupExternal::ListNodesResponse)

    @input : ::AWS::BackupExternal::ListNodesRequest

    def initialize(@client : ::AWS::BackupExternal::Client, input : ::AWS::BackupExternal::ListNodesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_nodes(@input)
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

  class ListResourceProviders
    include ::Iterator(::AWS::BackupExternal::ListResourceProvidersResponse)

    @input : ::AWS::BackupExternal::ListResourceProvidersRequest

    def initialize(@client : ::AWS::BackupExternal::Client, input : ::AWS::BackupExternal::ListResourceProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_providers(@input)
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

  class ListResourceTargets
    include ::Iterator(::AWS::BackupExternal::ListResourceTargetsResponse)

    @input : ::AWS::BackupExternal::ListResourceTargetsRequest

    def initialize(@client : ::AWS::BackupExternal::Client, input : ::AWS::BackupExternal::ListResourceTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_targets(@input)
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

class AWS::BackupExternal::ListAppliancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BackupExternal::ListDisksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BackupExternal::ListNodesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BackupExternal::ListResourceProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BackupExternal::ListResourceTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
