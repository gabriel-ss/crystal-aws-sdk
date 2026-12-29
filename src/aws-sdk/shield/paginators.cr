module AWS::Shield::Paginators
  class ListAttacks
    include ::Iterator(::AWS::Shield::ListAttacksResponse)

    @input : ::AWS::Shield::ListAttacksRequest

    def initialize(@client : ::AWS::Shield::Client, input : ::AWS::Shield::ListAttacksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attacks(@input)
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

  class ListProtectionGroups
    include ::Iterator(::AWS::Shield::ListProtectionGroupsResponse)

    @input : ::AWS::Shield::ListProtectionGroupsRequest

    def initialize(@client : ::AWS::Shield::Client, input : ::AWS::Shield::ListProtectionGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_protection_groups(@input)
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

  class ListProtections
    include ::Iterator(::AWS::Shield::ListProtectionsResponse)

    @input : ::AWS::Shield::ListProtectionsRequest

    def initialize(@client : ::AWS::Shield::Client, input : ::AWS::Shield::ListProtectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_protections(@input)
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

  class ListResourcesInProtectionGroup
    include ::Iterator(::AWS::Shield::ListResourcesInProtectionGroupResponse)

    @input : ::AWS::Shield::ListResourcesInProtectionGroupRequest

    def initialize(@client : ::AWS::Shield::Client, input : ::AWS::Shield::ListResourcesInProtectionGroupRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resources_in_protection_group(@input)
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

class AWS::Shield::ListAttacksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Shield::ListProtectionGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Shield::ListProtectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Shield::ListResourcesInProtectionGroupRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
