module AWS::KMS::Paginators
  class DescribeCustomKeyStores
    include ::Iterator(::AWS::KMS::DescribeCustomKeyStoresResponse)

    @input : ::AWS::KMS::DescribeCustomKeyStoresRequest

    def initialize(@client : ::AWS::KMS::Client, input : ::AWS::KMS::DescribeCustomKeyStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_custom_key_stores(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListAliases
    include ::Iterator(::AWS::KMS::ListAliasesResponse)

    @input : ::AWS::KMS::ListAliasesRequest

    def initialize(@client : ::AWS::KMS::Client, input : ::AWS::KMS::ListAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_aliases(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListGrants
    include ::Iterator(::AWS::KMS::ListGrantsResponse)

    @input : ::AWS::KMS::ListGrantsRequest

    def initialize(@client : ::AWS::KMS::Client, input : ::AWS::KMS::ListGrantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_grants(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListKeyPolicies
    include ::Iterator(::AWS::KMS::ListKeyPoliciesResponse)

    @input : ::AWS::KMS::ListKeyPoliciesRequest

    def initialize(@client : ::AWS::KMS::Client, input : ::AWS::KMS::ListKeyPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_key_policies(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListKeyRotations
    include ::Iterator(::AWS::KMS::ListKeyRotationsResponse)

    @input : ::AWS::KMS::ListKeyRotationsRequest

    def initialize(@client : ::AWS::KMS::Client, input : ::AWS::KMS::ListKeyRotationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_key_rotations(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListKeys
    include ::Iterator(::AWS::KMS::ListKeysResponse)

    @input : ::AWS::KMS::ListKeysRequest

    def initialize(@client : ::AWS::KMS::Client, input : ::AWS::KMS::ListKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_keys(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListResourceTags
    include ::Iterator(::AWS::KMS::ListResourceTagsResponse)

    @input : ::AWS::KMS::ListResourceTagsRequest

    def initialize(@client : ::AWS::KMS::Client, input : ::AWS::KMS::ListResourceTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_resource_tags(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListRetirableGrants
    include ::Iterator(::AWS::KMS::ListGrantsResponse)

    @input : ::AWS::KMS::ListRetirableGrantsRequest

    def initialize(@client : ::AWS::KMS::Client, input : ::AWS::KMS::ListRetirableGrantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_retirable_grants(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end
end

class AWS::KMS::DescribeCustomKeyStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::KMS::ListAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::KMS::ListGrantsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::KMS::ListKeyPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::KMS::ListKeyRotationsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::KMS::ListKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::KMS::ListResourceTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::KMS::ListRetirableGrantsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
