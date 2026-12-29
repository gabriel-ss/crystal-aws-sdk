module AWS::Textract::Paginators
  class ListAdapters
    include ::Iterator(::AWS::Textract::ListAdaptersResponse)

    @input : ::AWS::Textract::ListAdaptersRequest

    def initialize(@client : ::AWS::Textract::Client, input : ::AWS::Textract::ListAdaptersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_adapters(@input)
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

  class ListAdapterVersions
    include ::Iterator(::AWS::Textract::ListAdapterVersionsResponse)

    @input : ::AWS::Textract::ListAdapterVersionsRequest

    def initialize(@client : ::AWS::Textract::Client, input : ::AWS::Textract::ListAdapterVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_adapter_versions(@input)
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

  class ListBlueprints
    include ::Iterator(::AWS::Textract::ListBlueprintsResponse)

    @input : ::AWS::Textract::ListBlueprintsRequest

    def initialize(@client : ::AWS::Textract::Client, input : ::AWS::Textract::ListBlueprintsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_blueprints(@input)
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

  class ListProjects
    include ::Iterator(::AWS::Textract::ListProjectsResponse)

    @input : ::AWS::Textract::ListProjectsRequest

    def initialize(@client : ::AWS::Textract::Client, input : ::AWS::Textract::ListProjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_projects(@input)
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

class AWS::Textract::ListAdaptersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Textract::ListAdapterVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Textract::ListBlueprintsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Textract::ListProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
