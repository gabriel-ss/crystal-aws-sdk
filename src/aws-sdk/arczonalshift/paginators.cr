module AWS::ARCZonalShift::Paginators
  class ListAutoshifts
    include ::Iterator(::AWS::ARCZonalShift::ListAutoshiftsResponse)

    @input : ::AWS::ARCZonalShift::ListAutoshiftsRequest

    def initialize(@client : ::AWS::ARCZonalShift::Client, input : ::AWS::ARCZonalShift::ListAutoshiftsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_autoshifts(@input)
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

  class ListManagedResources
    include ::Iterator(::AWS::ARCZonalShift::ListManagedResourcesResponse)

    @input : ::AWS::ARCZonalShift::ListManagedResourcesRequest

    def initialize(@client : ::AWS::ARCZonalShift::Client, input : ::AWS::ARCZonalShift::ListManagedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_resources(@input)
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

  class ListZonalShifts
    include ::Iterator(::AWS::ARCZonalShift::ListZonalShiftsResponse)

    @input : ::AWS::ARCZonalShift::ListZonalShiftsRequest

    def initialize(@client : ::AWS::ARCZonalShift::Client, input : ::AWS::ARCZonalShift::ListZonalShiftsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_zonal_shifts(@input)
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

class AWS::ARCZonalShift::ListAutoshiftsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ARCZonalShift::ListManagedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ARCZonalShift::ListZonalShiftsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
