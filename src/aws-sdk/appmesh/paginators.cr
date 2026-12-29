module AWS::AppMesh::Paginators
  class ListTagsForResource
    include ::Iterator(::AWS::AppMesh::ListTagsForResourceResponse)

    @input : ::AWS::AppMesh::ListTagsForResourceRequest

    def initialize(@client : ::AWS::AppMesh::Client, input : ::AWS::AppMesh::ListTagsForResourceRequest)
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

  class ListMeshes
    include ::Iterator(::AWS::AppMesh::ListMeshesResponse)

    @input : ::AWS::AppMesh::ListMeshesRequest

    def initialize(@client : ::AWS::AppMesh::Client, input : ::AWS::AppMesh::ListMeshesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_meshes(@input)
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

  class ListVirtualGateways
    include ::Iterator(::AWS::AppMesh::ListVirtualGatewaysResponse)

    @input : ::AWS::AppMesh::ListVirtualGatewaysRequest

    def initialize(@client : ::AWS::AppMesh::Client, input : ::AWS::AppMesh::ListVirtualGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_virtual_gateways(@input)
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

  class ListGatewayRoutes
    include ::Iterator(::AWS::AppMesh::ListGatewayRoutesResponse)

    @input : ::AWS::AppMesh::ListGatewayRoutesRequest

    def initialize(@client : ::AWS::AppMesh::Client, input : ::AWS::AppMesh::ListGatewayRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateway_routes(@input)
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

  class ListVirtualNodes
    include ::Iterator(::AWS::AppMesh::ListVirtualNodesResponse)

    @input : ::AWS::AppMesh::ListVirtualNodesRequest

    def initialize(@client : ::AWS::AppMesh::Client, input : ::AWS::AppMesh::ListVirtualNodesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_virtual_nodes(@input)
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

  class ListVirtualRouters
    include ::Iterator(::AWS::AppMesh::ListVirtualRoutersResponse)

    @input : ::AWS::AppMesh::ListVirtualRoutersRequest

    def initialize(@client : ::AWS::AppMesh::Client, input : ::AWS::AppMesh::ListVirtualRoutersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_virtual_routers(@input)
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

  class ListRoutes
    include ::Iterator(::AWS::AppMesh::ListRoutesResponse)

    @input : ::AWS::AppMesh::ListRoutesRequest

    def initialize(@client : ::AWS::AppMesh::Client, input : ::AWS::AppMesh::ListRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_routes(@input)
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

  class ListVirtualServices
    include ::Iterator(::AWS::AppMesh::ListVirtualServicesResponse)

    @input : ::AWS::AppMesh::ListVirtualServicesRequest

    def initialize(@client : ::AWS::AppMesh::Client, input : ::AWS::AppMesh::ListVirtualServicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_virtual_services(@input)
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

class AWS::AppMesh::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMesh::ListMeshesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMesh::ListVirtualGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMesh::ListGatewayRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMesh::ListVirtualNodesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMesh::ListVirtualRoutersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMesh::ListRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppMesh::ListVirtualServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
