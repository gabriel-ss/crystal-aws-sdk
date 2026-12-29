module AWS::Keyspaces::Paginators
  class ListKeyspaces
    include ::Iterator(::AWS::Keyspaces::ListKeyspacesResponse)

    @input : ::AWS::Keyspaces::ListKeyspacesRequest

    def initialize(@client : ::AWS::Keyspaces::Client, input : ::AWS::Keyspaces::ListKeyspacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_keyspaces(@input)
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

  class ListTables
    include ::Iterator(::AWS::Keyspaces::ListTablesResponse)

    @input : ::AWS::Keyspaces::ListTablesRequest

    def initialize(@client : ::AWS::Keyspaces::Client, input : ::AWS::Keyspaces::ListTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tables(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::Keyspaces::ListTagsForResourceResponse)

    @input : ::AWS::Keyspaces::ListTagsForResourceRequest

    def initialize(@client : ::AWS::Keyspaces::Client, input : ::AWS::Keyspaces::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

  class ListTypes
    include ::Iterator(::AWS::Keyspaces::ListTypesResponse)

    @input : ::AWS::Keyspaces::ListTypesRequest

    def initialize(@client : ::AWS::Keyspaces::Client, input : ::AWS::Keyspaces::ListTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_types(@input)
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

class AWS::Keyspaces::ListKeyspacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Keyspaces::ListTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Keyspaces::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Keyspaces::ListTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
