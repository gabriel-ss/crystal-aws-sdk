module AWS::IoTTwinMaker::Paginators
  class ExecuteQuery
    include ::Iterator(::AWS::IoTTwinMaker::ExecuteQueryResponse)

    @input : ::AWS::IoTTwinMaker::ExecuteQueryRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::ExecuteQueryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.execute_query(@input)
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

  class GetPropertyValue
    include ::Iterator(::AWS::IoTTwinMaker::GetPropertyValueResponse)

    @input : ::AWS::IoTTwinMaker::GetPropertyValueRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::GetPropertyValueRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_property_value(@input)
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

  class GetPropertyValueHistory
    include ::Iterator(::AWS::IoTTwinMaker::GetPropertyValueHistoryResponse)

    @input : ::AWS::IoTTwinMaker::GetPropertyValueHistoryRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::GetPropertyValueHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_property_value_history(@input)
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

  class ListComponents
    include ::Iterator(::AWS::IoTTwinMaker::ListComponentsResponse)

    @input : ::AWS::IoTTwinMaker::ListComponentsRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::ListComponentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_components(@input)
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

  class ListComponentTypes
    include ::Iterator(::AWS::IoTTwinMaker::ListComponentTypesResponse)

    @input : ::AWS::IoTTwinMaker::ListComponentTypesRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::ListComponentTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_component_types(@input)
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

  class ListEntities
    include ::Iterator(::AWS::IoTTwinMaker::ListEntitiesResponse)

    @input : ::AWS::IoTTwinMaker::ListEntitiesRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::ListEntitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entities(@input)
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

  class ListMetadataTransferJobs
    include ::Iterator(::AWS::IoTTwinMaker::ListMetadataTransferJobsResponse)

    @input : ::AWS::IoTTwinMaker::ListMetadataTransferJobsRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::ListMetadataTransferJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_metadata_transfer_jobs(@input)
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

  class ListProperties
    include ::Iterator(::AWS::IoTTwinMaker::ListPropertiesResponse)

    @input : ::AWS::IoTTwinMaker::ListPropertiesRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::ListPropertiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_properties(@input)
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

  class ListScenes
    include ::Iterator(::AWS::IoTTwinMaker::ListScenesResponse)

    @input : ::AWS::IoTTwinMaker::ListScenesRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::ListScenesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scenes(@input)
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

  class ListSyncJobs
    include ::Iterator(::AWS::IoTTwinMaker::ListSyncJobsResponse)

    @input : ::AWS::IoTTwinMaker::ListSyncJobsRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::ListSyncJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sync_jobs(@input)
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

  class ListSyncResources
    include ::Iterator(::AWS::IoTTwinMaker::ListSyncResourcesResponse)

    @input : ::AWS::IoTTwinMaker::ListSyncResourcesRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::ListSyncResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sync_resources(@input)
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

  class ListWorkspaces
    include ::Iterator(::AWS::IoTTwinMaker::ListWorkspacesResponse)

    @input : ::AWS::IoTTwinMaker::ListWorkspacesRequest

    def initialize(@client : ::AWS::IoTTwinMaker::Client, input : ::AWS::IoTTwinMaker::ListWorkspacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workspaces(@input)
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

class AWS::IoTTwinMaker::ExecuteQueryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTTwinMaker::GetPropertyValueRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTTwinMaker::GetPropertyValueHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTTwinMaker::ListComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTTwinMaker::ListComponentTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTTwinMaker::ListEntitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTTwinMaker::ListMetadataTransferJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTTwinMaker::ListPropertiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTTwinMaker::ListScenesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTTwinMaker::ListSyncJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTTwinMaker::ListSyncResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTTwinMaker::ListWorkspacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
