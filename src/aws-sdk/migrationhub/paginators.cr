module AWS::MigrationHub::Paginators
  class ListApplicationStates
    include ::Iterator(::AWS::MigrationHub::ListApplicationStatesResponse)

    @input : ::AWS::MigrationHub::ListApplicationStatesRequest

    def initialize(@client : ::AWS::MigrationHub::Client, input : ::AWS::MigrationHub::ListApplicationStatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_states(@input)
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

  class ListCreatedArtifacts
    include ::Iterator(::AWS::MigrationHub::ListCreatedArtifactsResponse)

    @input : ::AWS::MigrationHub::ListCreatedArtifactsRequest

    def initialize(@client : ::AWS::MigrationHub::Client, input : ::AWS::MigrationHub::ListCreatedArtifactsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_created_artifacts(@input)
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

  class ListDiscoveredResources
    include ::Iterator(::AWS::MigrationHub::ListDiscoveredResourcesResponse)

    @input : ::AWS::MigrationHub::ListDiscoveredResourcesRequest

    def initialize(@client : ::AWS::MigrationHub::Client, input : ::AWS::MigrationHub::ListDiscoveredResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_discovered_resources(@input)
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

  class ListMigrationTasks
    include ::Iterator(::AWS::MigrationHub::ListMigrationTasksResponse)

    @input : ::AWS::MigrationHub::ListMigrationTasksRequest

    def initialize(@client : ::AWS::MigrationHub::Client, input : ::AWS::MigrationHub::ListMigrationTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_migration_tasks(@input)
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

  class ListMigrationTaskUpdates
    include ::Iterator(::AWS::MigrationHub::ListMigrationTaskUpdatesResponse)

    @input : ::AWS::MigrationHub::ListMigrationTaskUpdatesRequest

    def initialize(@client : ::AWS::MigrationHub::Client, input : ::AWS::MigrationHub::ListMigrationTaskUpdatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_migration_task_updates(@input)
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

  class ListProgressUpdateStreams
    include ::Iterator(::AWS::MigrationHub::ListProgressUpdateStreamsResponse)

    @input : ::AWS::MigrationHub::ListProgressUpdateStreamsRequest

    def initialize(@client : ::AWS::MigrationHub::Client, input : ::AWS::MigrationHub::ListProgressUpdateStreamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_progress_update_streams(@input)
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

  class ListSourceResources
    include ::Iterator(::AWS::MigrationHub::ListSourceResourcesResponse)

    @input : ::AWS::MigrationHub::ListSourceResourcesRequest

    def initialize(@client : ::AWS::MigrationHub::Client, input : ::AWS::MigrationHub::ListSourceResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_source_resources(@input)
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

class AWS::MigrationHub::ListApplicationStatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHub::ListCreatedArtifactsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHub::ListDiscoveredResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHub::ListMigrationTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHub::ListMigrationTaskUpdatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHub::ListProgressUpdateStreamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHub::ListSourceResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
