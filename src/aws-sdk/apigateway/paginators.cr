module AWS::APIGateway::Paginators
  class GetApiKeys
    include ::Iterator(::AWS::APIGateway::ApiKeys)

    @input : ::AWS::APIGateway::GetApiKeysRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetApiKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_api_keys(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end

  class GetBasePathMappings
    include ::Iterator(::AWS::APIGateway::BasePathMappings)

    @input : ::AWS::APIGateway::GetBasePathMappingsRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetBasePathMappingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_base_path_mappings(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end

  class GetClientCertificates
    include ::Iterator(::AWS::APIGateway::ClientCertificates)

    @input : ::AWS::APIGateway::GetClientCertificatesRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetClientCertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_client_certificates(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end

  class GetDeployments
    include ::Iterator(::AWS::APIGateway::Deployments)

    @input : ::AWS::APIGateway::GetDeploymentsRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetDeploymentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_deployments(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end

  class GetDomainNames
    include ::Iterator(::AWS::APIGateway::DomainNames)

    @input : ::AWS::APIGateway::GetDomainNamesRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetDomainNamesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_domain_names(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end

  class GetModels
    include ::Iterator(::AWS::APIGateway::Models)

    @input : ::AWS::APIGateway::GetModelsRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_models(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end

  class GetResources
    include ::Iterator(::AWS::APIGateway::Resources)

    @input : ::AWS::APIGateway::GetResourcesRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_resources(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end

  class GetRestApis
    include ::Iterator(::AWS::APIGateway::RestApis)

    @input : ::AWS::APIGateway::GetRestApisRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetRestApisRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_rest_apis(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end

  class GetUsage
    include ::Iterator(::AWS::APIGateway::Usage)

    @input : ::AWS::APIGateway::GetUsageRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetUsageRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_usage(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end

  class GetUsagePlanKeys
    include ::Iterator(::AWS::APIGateway::UsagePlanKeys)

    @input : ::AWS::APIGateway::GetUsagePlanKeysRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetUsagePlanKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_usage_plan_keys(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end

  class GetUsagePlans
    include ::Iterator(::AWS::APIGateway::UsagePlans)

    @input : ::AWS::APIGateway::GetUsagePlansRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetUsagePlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_usage_plans(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end

  class GetVpcLinks
    include ::Iterator(::AWS::APIGateway::VpcLinks)

    @input : ::AWS::APIGateway::GetVpcLinksRequest

    def initialize(@client : ::AWS::APIGateway::Client, input : ::AWS::APIGateway::GetVpcLinksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.position
      output = @client.get_vpc_links(@input)
      next_token = output.position
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.position = next_token
      end
      output
    end
  end
end

class AWS::APIGateway::GetApiKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end

class AWS::APIGateway::GetBasePathMappingsRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end

class AWS::APIGateway::GetClientCertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end

class AWS::APIGateway::GetDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end

class AWS::APIGateway::GetDomainNamesRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end

class AWS::APIGateway::GetModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end

class AWS::APIGateway::GetResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end

class AWS::APIGateway::GetRestApisRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end

class AWS::APIGateway::GetUsageRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end

class AWS::APIGateway::GetUsagePlanKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end

class AWS::APIGateway::GetUsagePlansRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end

class AWS::APIGateway::GetVpcLinksRequest
  # Paginator-only setter for the `inputToken` field.
  def position=(value : ::String?)
    @position = value
  end
end
