module AWS::AmplifyUIBuilder::Paginators
  class ListCodegenJobs
    include ::Iterator(::AWS::AmplifyUIBuilder::ListCodegenJobsResponse)

    @input : ::AWS::AmplifyUIBuilder::ListCodegenJobsRequest

    def initialize(@client : ::AWS::AmplifyUIBuilder::Client, input : ::AWS::AmplifyUIBuilder::ListCodegenJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_codegen_jobs(@input)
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

  class ListComponents
    include ::Iterator(::AWS::AmplifyUIBuilder::ListComponentsResponse)

    @input : ::AWS::AmplifyUIBuilder::ListComponentsRequest

    def initialize(@client : ::AWS::AmplifyUIBuilder::Client, input : ::AWS::AmplifyUIBuilder::ListComponentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_components(@input)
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

  class ExportComponents
    include ::Iterator(::AWS::AmplifyUIBuilder::ExportComponentsResponse)

    @input : ::AWS::AmplifyUIBuilder::ExportComponentsRequest

    def initialize(@client : ::AWS::AmplifyUIBuilder::Client, input : ::AWS::AmplifyUIBuilder::ExportComponentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.export_components(@input)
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

  class ListForms
    include ::Iterator(::AWS::AmplifyUIBuilder::ListFormsResponse)

    @input : ::AWS::AmplifyUIBuilder::ListFormsRequest

    def initialize(@client : ::AWS::AmplifyUIBuilder::Client, input : ::AWS::AmplifyUIBuilder::ListFormsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_forms(@input)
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

  class ExportForms
    include ::Iterator(::AWS::AmplifyUIBuilder::ExportFormsResponse)

    @input : ::AWS::AmplifyUIBuilder::ExportFormsRequest

    def initialize(@client : ::AWS::AmplifyUIBuilder::Client, input : ::AWS::AmplifyUIBuilder::ExportFormsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.export_forms(@input)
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

  class ListThemes
    include ::Iterator(::AWS::AmplifyUIBuilder::ListThemesResponse)

    @input : ::AWS::AmplifyUIBuilder::ListThemesRequest

    def initialize(@client : ::AWS::AmplifyUIBuilder::Client, input : ::AWS::AmplifyUIBuilder::ListThemesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_themes(@input)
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

  class ExportThemes
    include ::Iterator(::AWS::AmplifyUIBuilder::ExportThemesResponse)

    @input : ::AWS::AmplifyUIBuilder::ExportThemesRequest

    def initialize(@client : ::AWS::AmplifyUIBuilder::Client, input : ::AWS::AmplifyUIBuilder::ExportThemesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.export_themes(@input)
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

class AWS::AmplifyUIBuilder::ListCodegenJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyUIBuilder::ListComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyUIBuilder::ExportComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyUIBuilder::ListFormsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyUIBuilder::ExportFormsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyUIBuilder::ListThemesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyUIBuilder::ExportThemesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
