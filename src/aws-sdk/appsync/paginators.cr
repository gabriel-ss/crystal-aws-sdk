module AWS::AppSync::Paginators
  class ListApiKeys
    include ::Iterator(::AWS::AppSync::ListApiKeysResponse)

    @input : ::AWS::AppSync::ListApiKeysRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListApiKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_api_keys(@input)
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

  class ListApis
    include ::Iterator(::AWS::AppSync::ListApisResponse)

    @input : ::AWS::AppSync::ListApisRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListApisRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_apis(@input)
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

  class ListChannelNamespaces
    include ::Iterator(::AWS::AppSync::ListChannelNamespacesResponse)

    @input : ::AWS::AppSync::ListChannelNamespacesRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListChannelNamespacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channel_namespaces(@input)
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

  class ListDataSources
    include ::Iterator(::AWS::AppSync::ListDataSourcesResponse)

    @input : ::AWS::AppSync::ListDataSourcesRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListDataSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_sources(@input)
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

  class ListDomainNames
    include ::Iterator(::AWS::AppSync::ListDomainNamesResponse)

    @input : ::AWS::AppSync::ListDomainNamesRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListDomainNamesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domain_names(@input)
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
    include ::Iterator(::AWS::AppSync::ListFunctionsResponse)

    @input : ::AWS::AppSync::ListFunctionsRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListFunctionsRequest)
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

  class ListGraphqlApis
    include ::Iterator(::AWS::AppSync::ListGraphqlApisResponse)

    @input : ::AWS::AppSync::ListGraphqlApisRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListGraphqlApisRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_graphql_apis(@input)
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

  class ListResolvers
    include ::Iterator(::AWS::AppSync::ListResolversResponse)

    @input : ::AWS::AppSync::ListResolversRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListResolversRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resolvers(@input)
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

  class ListResolversByFunction
    include ::Iterator(::AWS::AppSync::ListResolversByFunctionResponse)

    @input : ::AWS::AppSync::ListResolversByFunctionRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListResolversByFunctionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resolvers_by_function(@input)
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

  class ListSourceApiAssociations
    include ::Iterator(::AWS::AppSync::ListSourceApiAssociationsResponse)

    @input : ::AWS::AppSync::ListSourceApiAssociationsRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListSourceApiAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_source_api_associations(@input)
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
    include ::Iterator(::AWS::AppSync::ListTypesResponse)

    @input : ::AWS::AppSync::ListTypesRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListTypesRequest)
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

  class ListTypesByAssociation
    include ::Iterator(::AWS::AppSync::ListTypesByAssociationResponse)

    @input : ::AWS::AppSync::ListTypesByAssociationRequest

    def initialize(@client : ::AWS::AppSync::Client, input : ::AWS::AppSync::ListTypesByAssociationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_types_by_association(@input)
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

class AWS::AppSync::ListApiKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppSync::ListApisRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppSync::ListChannelNamespacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppSync::ListDataSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppSync::ListDomainNamesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppSync::ListFunctionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppSync::ListGraphqlApisRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppSync::ListResolversRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppSync::ListResolversByFunctionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppSync::ListSourceApiAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppSync::ListTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppSync::ListTypesByAssociationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
