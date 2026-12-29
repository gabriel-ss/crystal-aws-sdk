module AWS::ControlCatalog::Paginators
  class ListControlMappings
    include ::Iterator(::AWS::ControlCatalog::ListControlMappingsResponse)

    @input : ::AWS::ControlCatalog::ListControlMappingsRequest

    def initialize(@client : ::AWS::ControlCatalog::Client, input : ::AWS::ControlCatalog::ListControlMappingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_control_mappings(@input)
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

  class ListCommonControls
    include ::Iterator(::AWS::ControlCatalog::ListCommonControlsResponse)

    @input : ::AWS::ControlCatalog::ListCommonControlsRequest

    def initialize(@client : ::AWS::ControlCatalog::Client, input : ::AWS::ControlCatalog::ListCommonControlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_common_controls(@input)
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

  class ListControls
    include ::Iterator(::AWS::ControlCatalog::ListControlsResponse)

    @input : ::AWS::ControlCatalog::ListControlsRequest

    def initialize(@client : ::AWS::ControlCatalog::Client, input : ::AWS::ControlCatalog::ListControlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_controls(@input)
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

  class ListDomains
    include ::Iterator(::AWS::ControlCatalog::ListDomainsResponse)

    @input : ::AWS::ControlCatalog::ListDomainsRequest

    def initialize(@client : ::AWS::ControlCatalog::Client, input : ::AWS::ControlCatalog::ListDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domains(@input)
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

  class ListObjectives
    include ::Iterator(::AWS::ControlCatalog::ListObjectivesResponse)

    @input : ::AWS::ControlCatalog::ListObjectivesRequest

    def initialize(@client : ::AWS::ControlCatalog::Client, input : ::AWS::ControlCatalog::ListObjectivesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_objectives(@input)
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

class AWS::ControlCatalog::ListControlMappingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ControlCatalog::ListCommonControlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ControlCatalog::ListControlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ControlCatalog::ListDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ControlCatalog::ListObjectivesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
