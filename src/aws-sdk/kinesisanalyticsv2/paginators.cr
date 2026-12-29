module AWS::KinesisAnalyticsV2::Paginators
  class ListApplicationOperations
    include ::Iterator(::AWS::KinesisAnalyticsV2::ListApplicationOperationsResponse)

    @input : ::AWS::KinesisAnalyticsV2::ListApplicationOperationsRequest

    def initialize(@client : ::AWS::KinesisAnalyticsV2::Client, input : ::AWS::KinesisAnalyticsV2::ListApplicationOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_operations(@input)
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

  class ListApplications
    include ::Iterator(::AWS::KinesisAnalyticsV2::ListApplicationsResponse)

    @input : ::AWS::KinesisAnalyticsV2::ListApplicationsRequest

    def initialize(@client : ::AWS::KinesisAnalyticsV2::Client, input : ::AWS::KinesisAnalyticsV2::ListApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_applications(@input)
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

  class ListApplicationSnapshots
    include ::Iterator(::AWS::KinesisAnalyticsV2::ListApplicationSnapshotsResponse)

    @input : ::AWS::KinesisAnalyticsV2::ListApplicationSnapshotsRequest

    def initialize(@client : ::AWS::KinesisAnalyticsV2::Client, input : ::AWS::KinesisAnalyticsV2::ListApplicationSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_snapshots(@input)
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

  class ListApplicationVersions
    include ::Iterator(::AWS::KinesisAnalyticsV2::ListApplicationVersionsResponse)

    @input : ::AWS::KinesisAnalyticsV2::ListApplicationVersionsRequest

    def initialize(@client : ::AWS::KinesisAnalyticsV2::Client, input : ::AWS::KinesisAnalyticsV2::ListApplicationVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_versions(@input)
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

  class ListSnapshotOperations
    include ::Iterator(::AWS::KinesisAnalyticsV2::ListSnapshotOperationsResponse)

    @input : ::AWS::KinesisAnalyticsV2::ListSnapshotOperationsRequest

    def initialize(@client : ::AWS::KinesisAnalyticsV2::Client, input : ::AWS::KinesisAnalyticsV2::ListSnapshotOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_snapshot_operations(@input)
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

  class ListSnapshots
    include ::Iterator(::AWS::KinesisAnalyticsV2::ListSnapshotsResponse)

    @input : ::AWS::KinesisAnalyticsV2::ListSnapshotsRequest

    def initialize(@client : ::AWS::KinesisAnalyticsV2::Client, input : ::AWS::KinesisAnalyticsV2::ListSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_snapshots(@input)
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

class AWS::KinesisAnalyticsV2::ListApplicationOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KinesisAnalyticsV2::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KinesisAnalyticsV2::ListApplicationSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KinesisAnalyticsV2::ListApplicationVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KinesisAnalyticsV2::ListSnapshotOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KinesisAnalyticsV2::ListSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
