module AWS::EBS::Paginators
  class ListChangedBlocks
    include ::Iterator(::AWS::EBS::ListChangedBlocksResponse)

    @input : ::AWS::EBS::ListChangedBlocksRequest

    def initialize(@client : ::AWS::EBS::Client, input : ::AWS::EBS::ListChangedBlocksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_changed_blocks(@input)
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

  class ListSnapshotBlocks
    include ::Iterator(::AWS::EBS::ListSnapshotBlocksResponse)

    @input : ::AWS::EBS::ListSnapshotBlocksRequest

    def initialize(@client : ::AWS::EBS::Client, input : ::AWS::EBS::ListSnapshotBlocksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_snapshot_blocks(@input)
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

class AWS::EBS::ListChangedBlocksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EBS::ListSnapshotBlocksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
