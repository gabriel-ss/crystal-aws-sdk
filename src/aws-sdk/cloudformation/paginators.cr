module AWS::CloudFormation::Paginators
  class DescribeAccountLimits
    include ::Iterator(::AWS::CloudFormation::DescribeAccountLimitsResponse)

    @input : ::AWS::CloudFormation::DescribeAccountLimitsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::DescribeAccountLimitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_account_limits(@input)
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

  class DescribeChangeSet
    include ::Iterator(::AWS::CloudFormation::DescribeChangeSetResponse)

    @input : ::AWS::CloudFormation::DescribeChangeSetRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::DescribeChangeSetRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_change_set(@input)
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

  class DescribeEvents
    include ::Iterator(::AWS::CloudFormation::DescribeEventsResponse)

    @input : ::AWS::CloudFormation::DescribeEventsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::DescribeEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_events(@input)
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

  class DescribeStackEvents
    include ::Iterator(::AWS::CloudFormation::DescribeStackEventsResponse)

    @input : ::AWS::CloudFormation::DescribeStackEventsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::DescribeStackEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_stack_events(@input)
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

  class DescribeStackResourceDrifts
    include ::Iterator(::AWS::CloudFormation::DescribeStackResourceDriftsResponse)

    @input : ::AWS::CloudFormation::DescribeStackResourceDriftsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::DescribeStackResourceDriftsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_stack_resource_drifts(@input)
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

  class DescribeStacks
    include ::Iterator(::AWS::CloudFormation::DescribeStacksResponse)

    @input : ::AWS::CloudFormation::DescribeStacksRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::DescribeStacksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_stacks(@input)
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

  class ListChangeSets
    include ::Iterator(::AWS::CloudFormation::ListChangeSetsResponse)

    @input : ::AWS::CloudFormation::ListChangeSetsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListChangeSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_change_sets(@input)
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

  class ListExports
    include ::Iterator(::AWS::CloudFormation::ListExportsResponse)

    @input : ::AWS::CloudFormation::ListExportsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListExportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_exports(@input)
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

  class ListGeneratedTemplates
    include ::Iterator(::AWS::CloudFormation::ListGeneratedTemplatesResponse)

    @input : ::AWS::CloudFormation::ListGeneratedTemplatesRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListGeneratedTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_generated_templates(@input)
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

  class ListImports
    include ::Iterator(::AWS::CloudFormation::ListImportsResponse)

    @input : ::AWS::CloudFormation::ListImportsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListImportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_imports(@input)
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

  class ListResourceScanRelatedResources
    include ::Iterator(::AWS::CloudFormation::ListResourceScanRelatedResourcesResponse)

    @input : ::AWS::CloudFormation::ListResourceScanRelatedResourcesRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListResourceScanRelatedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_scan_related_resources(@input)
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

  class ListResourceScanResources
    include ::Iterator(::AWS::CloudFormation::ListResourceScanResourcesResponse)

    @input : ::AWS::CloudFormation::ListResourceScanResourcesRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListResourceScanResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_scan_resources(@input)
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

  class ListResourceScans
    include ::Iterator(::AWS::CloudFormation::ListResourceScansResponse)

    @input : ::AWS::CloudFormation::ListResourceScansRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListResourceScansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_scans(@input)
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

  class ListStackInstances
    include ::Iterator(::AWS::CloudFormation::ListStackInstancesResponse)

    @input : ::AWS::CloudFormation::ListStackInstancesRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListStackInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stack_instances(@input)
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

  class ListStackRefactorActions
    include ::Iterator(::AWS::CloudFormation::ListStackRefactorActionsResponse)

    @input : ::AWS::CloudFormation::ListStackRefactorActionsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListStackRefactorActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stack_refactor_actions(@input)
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

  class ListStackRefactors
    include ::Iterator(::AWS::CloudFormation::ListStackRefactorsResponse)

    @input : ::AWS::CloudFormation::ListStackRefactorsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListStackRefactorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stack_refactors(@input)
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

  class ListStackResources
    include ::Iterator(::AWS::CloudFormation::ListStackResourcesResponse)

    @input : ::AWS::CloudFormation::ListStackResourcesRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListStackResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stack_resources(@input)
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

  class ListStacks
    include ::Iterator(::AWS::CloudFormation::ListStacksResponse)

    @input : ::AWS::CloudFormation::ListStacksRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListStacksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stacks(@input)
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

  class ListStackSetOperationResults
    include ::Iterator(::AWS::CloudFormation::ListStackSetOperationResultsResponse)

    @input : ::AWS::CloudFormation::ListStackSetOperationResultsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListStackSetOperationResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stack_set_operation_results(@input)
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

  class ListStackSetOperations
    include ::Iterator(::AWS::CloudFormation::ListStackSetOperationsResponse)

    @input : ::AWS::CloudFormation::ListStackSetOperationsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListStackSetOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stack_set_operations(@input)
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

  class ListStackSets
    include ::Iterator(::AWS::CloudFormation::ListStackSetsResponse)

    @input : ::AWS::CloudFormation::ListStackSetsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListStackSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stack_sets(@input)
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

  class ListTypeRegistrations
    include ::Iterator(::AWS::CloudFormation::ListTypeRegistrationsResponse)

    @input : ::AWS::CloudFormation::ListTypeRegistrationsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListTypeRegistrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_type_registrations(@input)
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
    include ::Iterator(::AWS::CloudFormation::ListTypesResponse)

    @input : ::AWS::CloudFormation::ListTypesRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListTypesRequest)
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

  class ListTypeVersions
    include ::Iterator(::AWS::CloudFormation::ListTypeVersionsResponse)

    @input : ::AWS::CloudFormation::ListTypeVersionsRequest

    def initialize(@client : ::AWS::CloudFormation::Client, input : ::AWS::CloudFormation::ListTypeVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_type_versions(@input)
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

class AWS::CloudFormation::DescribeAccountLimitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::DescribeChangeSetRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::DescribeEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::DescribeStackEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::DescribeStackResourceDriftsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::DescribeStacksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListChangeSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListExportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListGeneratedTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListImportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListResourceScanRelatedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListResourceScanResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListResourceScansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListStackInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListStackRefactorActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListStackRefactorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListStackResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListStacksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListStackSetOperationResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListStackSetOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListStackSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListTypeRegistrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudFormation::ListTypeVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
