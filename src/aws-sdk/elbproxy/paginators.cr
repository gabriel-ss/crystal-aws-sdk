module AWS::ELBProxy::Paginators
  class ListProxyVersions
    include ::Iterator(::AWS::ELBProxy::ListProxyVersionsResponse)

    @input : ::AWS::ELBProxy::ListProxyVersionsRequest

    def initialize(@client : ::AWS::ELBProxy::Client, input : ::AWS::ELBProxy::ListProxyVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_proxy_versions(@input)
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

  class ListProxies
    include ::Iterator(::AWS::ELBProxy::ListProxiesResponse)

    @input : ::AWS::ELBProxy::ListProxiesRequest

    def initialize(@client : ::AWS::ELBProxy::Client, input : ::AWS::ELBProxy::ListProxiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_proxies(@input)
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

  class ListCertificateAssociations
    include ::Iterator(::AWS::ELBProxy::ListCertificateAssociationsResponse)

    @input : ::AWS::ELBProxy::ListCertificateAssociationsRequest

    def initialize(@client : ::AWS::ELBProxy::Client, input : ::AWS::ELBProxy::ListCertificateAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_certificate_associations(@input)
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

  class ListProxyUpdates
    include ::Iterator(::AWS::ELBProxy::ListProxyUpdatesResponse)

    @input : ::AWS::ELBProxy::ListProxyUpdatesRequest

    def initialize(@client : ::AWS::ELBProxy::Client, input : ::AWS::ELBProxy::ListProxyUpdatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_proxy_updates(@input)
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

class AWS::ELBProxy::ListProxyVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ELBProxy::ListProxiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ELBProxy::ListCertificateAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ELBProxy::ListProxyUpdatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
