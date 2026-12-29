module AWS::ResourceGroups::Paginators
  class ListGroupingStatuses
    include ::Iterator(::AWS::ResourceGroups::ListGroupingStatusesResponse)

    @input : ::AWS::ResourceGroups::ListGroupingStatusesRequest

    def initialize(@client : ::AWS::ResourceGroups::Client, input : ::AWS::ResourceGroups::ListGroupingStatusesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_grouping_statuses(@input)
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

  class ListGroupResources
    include ::Iterator(::AWS::ResourceGroups::ListGroupResourcesResponse)

    @input : ::AWS::ResourceGroups::ListGroupResourcesRequest

    def initialize(@client : ::AWS::ResourceGroups::Client, input : ::AWS::ResourceGroups::ListGroupResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_group_resources(@input)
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

  class ListGroups
    include ::Iterator(::AWS::ResourceGroups::ListGroupsResponse)

    @input : ::AWS::ResourceGroups::ListGroupsRequest

    def initialize(@client : ::AWS::ResourceGroups::Client, input : ::AWS::ResourceGroups::ListGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_groups(@input)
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

  class ListTagSyncTasks
    include ::Iterator(::AWS::ResourceGroups::ListTagSyncTasksResponse)

    @input : ::AWS::ResourceGroups::ListTagSyncTasksRequest

    def initialize(@client : ::AWS::ResourceGroups::Client, input : ::AWS::ResourceGroups::ListTagSyncTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tag_sync_tasks(@input)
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

  class SearchResources
    include ::Iterator(::AWS::ResourceGroups::SearchResourcesResponse)

    @input : ::AWS::ResourceGroups::SearchResourcesRequest

    def initialize(@client : ::AWS::ResourceGroups::Client, input : ::AWS::ResourceGroups::SearchResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_resources(@input)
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

class AWS::ResourceGroups::ListGroupingStatusesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceGroups::ListGroupResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceGroups::ListGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceGroups::ListTagSyncTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceGroups::SearchResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
