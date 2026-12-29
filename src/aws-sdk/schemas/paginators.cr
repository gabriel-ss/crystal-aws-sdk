module AWS::Schemas::Paginators
  class ListDiscoverers
    include ::Iterator(::AWS::Schemas::ListDiscoverersResponse)

    @input : ::AWS::Schemas::ListDiscoverersRequest

    def initialize(@client : ::AWS::Schemas::Client, input : ::AWS::Schemas::ListDiscoverersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_discoverers(@input)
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

  class ListRegistries
    include ::Iterator(::AWS::Schemas::ListRegistriesResponse)

    @input : ::AWS::Schemas::ListRegistriesRequest

    def initialize(@client : ::AWS::Schemas::Client, input : ::AWS::Schemas::ListRegistriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_registries(@input)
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

  class ListSchemas
    include ::Iterator(::AWS::Schemas::ListSchemasResponse)

    @input : ::AWS::Schemas::ListSchemasRequest

    def initialize(@client : ::AWS::Schemas::Client, input : ::AWS::Schemas::ListSchemasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_schemas(@input)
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

  class ListSchemaVersions
    include ::Iterator(::AWS::Schemas::ListSchemaVersionsResponse)

    @input : ::AWS::Schemas::ListSchemaVersionsRequest

    def initialize(@client : ::AWS::Schemas::Client, input : ::AWS::Schemas::ListSchemaVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_schema_versions(@input)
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

  class SearchSchemas
    include ::Iterator(::AWS::Schemas::SearchSchemasResponse)

    @input : ::AWS::Schemas::SearchSchemasRequest

    def initialize(@client : ::AWS::Schemas::Client, input : ::AWS::Schemas::SearchSchemasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_schemas(@input)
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

class AWS::Schemas::ListDiscoverersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Schemas::ListRegistriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Schemas::ListSchemasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Schemas::ListSchemaVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Schemas::SearchSchemasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
