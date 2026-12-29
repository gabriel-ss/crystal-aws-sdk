module AWS::ApplicationDiscoveryService::Paginators
  class DescribeAgents
    include ::Iterator(::AWS::ApplicationDiscoveryService::DescribeAgentsResponse)

    @input : ::AWS::ApplicationDiscoveryService::DescribeAgentsRequest

    def initialize(@client : ::AWS::ApplicationDiscoveryService::Client, input : ::AWS::ApplicationDiscoveryService::DescribeAgentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_agents(@input)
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

  class DescribeContinuousExports
    include ::Iterator(::AWS::ApplicationDiscoveryService::DescribeContinuousExportsResponse)

    @input : ::AWS::ApplicationDiscoveryService::DescribeContinuousExportsRequest

    def initialize(@client : ::AWS::ApplicationDiscoveryService::Client, input : ::AWS::ApplicationDiscoveryService::DescribeContinuousExportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_continuous_exports(@input)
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

  class DescribeExportConfigurations
    include ::Iterator(::AWS::ApplicationDiscoveryService::DescribeExportConfigurationsResponse)

    @input : ::AWS::ApplicationDiscoveryService::DescribeExportConfigurationsRequest

    def initialize(@client : ::AWS::ApplicationDiscoveryService::Client, input : ::AWS::ApplicationDiscoveryService::DescribeExportConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_export_configurations(@input)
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

  class DescribeExportTasks
    include ::Iterator(::AWS::ApplicationDiscoveryService::DescribeExportTasksResponse)

    @input : ::AWS::ApplicationDiscoveryService::DescribeExportTasksRequest

    def initialize(@client : ::AWS::ApplicationDiscoveryService::Client, input : ::AWS::ApplicationDiscoveryService::DescribeExportTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_export_tasks(@input)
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

  class DescribeImportTasks
    include ::Iterator(::AWS::ApplicationDiscoveryService::DescribeImportTasksResponse)

    @input : ::AWS::ApplicationDiscoveryService::DescribeImportTasksRequest

    def initialize(@client : ::AWS::ApplicationDiscoveryService::Client, input : ::AWS::ApplicationDiscoveryService::DescribeImportTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_import_tasks(@input)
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

  class DescribeTags
    include ::Iterator(::AWS::ApplicationDiscoveryService::DescribeTagsResponse)

    @input : ::AWS::ApplicationDiscoveryService::DescribeTagsRequest

    def initialize(@client : ::AWS::ApplicationDiscoveryService::Client, input : ::AWS::ApplicationDiscoveryService::DescribeTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_tags(@input)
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

  class ListConfigurations
    include ::Iterator(::AWS::ApplicationDiscoveryService::ListConfigurationsResponse)

    @input : ::AWS::ApplicationDiscoveryService::ListConfigurationsRequest

    def initialize(@client : ::AWS::ApplicationDiscoveryService::Client, input : ::AWS::ApplicationDiscoveryService::ListConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configurations(@input)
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

class AWS::ApplicationDiscoveryService::DescribeAgentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationDiscoveryService::DescribeContinuousExportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationDiscoveryService::DescribeExportConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationDiscoveryService::DescribeExportTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationDiscoveryService::DescribeImportTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationDiscoveryService::DescribeTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationDiscoveryService::ListConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
