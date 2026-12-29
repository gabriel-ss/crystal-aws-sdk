module AWS::CloudExtensions::Paginators
  class ListExtensions
    include ::Iterator(::AWS::CloudExtensions::ListExtensionsResponse)

    @input : ::AWS::CloudExtensions::ListExtensionsRequest

    def initialize(@client : ::AWS::CloudExtensions::Client, input : ::AWS::CloudExtensions::ListExtensionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_extensions(@input)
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

  class ListExtensionVersions
    include ::Iterator(::AWS::CloudExtensions::ListExtensionVersionsResponse)

    @input : ::AWS::CloudExtensions::ListExtensionVersionsRequest

    def initialize(@client : ::AWS::CloudExtensions::Client, input : ::AWS::CloudExtensions::ListExtensionVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_extension_versions(@input)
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

  class ListProfiles
    include ::Iterator(::AWS::CloudExtensions::ListProfilesResponse)

    @input : ::AWS::CloudExtensions::ListProfilesRequest

    def initialize(@client : ::AWS::CloudExtensions::Client, input : ::AWS::CloudExtensions::ListProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profiles(@input)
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

  class ListProfileEntries
    include ::Iterator(::AWS::CloudExtensions::ListProfileEntriesResponse)

    @input : ::AWS::CloudExtensions::ListProfileEntriesRequest

    def initialize(@client : ::AWS::CloudExtensions::Client, input : ::AWS::CloudExtensions::ListProfileEntriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profile_entries(@input)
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

class AWS::CloudExtensions::ListExtensionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudExtensions::ListExtensionVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudExtensions::ListProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudExtensions::ListProfileEntriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
