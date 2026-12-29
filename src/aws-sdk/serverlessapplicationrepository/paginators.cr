module AWS::ServerlessApplicationRepository::Paginators
  class ListApplicationDependencies
    include ::Iterator(::AWS::ServerlessApplicationRepository::ListApplicationDependenciesResponse)

    @input : ::AWS::ServerlessApplicationRepository::ListApplicationDependenciesRequest

    def initialize(@client : ::AWS::ServerlessApplicationRepository::Client, input : ::AWS::ServerlessApplicationRepository::ListApplicationDependenciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_dependencies(@input)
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
    include ::Iterator(::AWS::ServerlessApplicationRepository::ListApplicationsResponse)

    @input : ::AWS::ServerlessApplicationRepository::ListApplicationsRequest

    def initialize(@client : ::AWS::ServerlessApplicationRepository::Client, input : ::AWS::ServerlessApplicationRepository::ListApplicationsRequest)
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

  class ListApplicationVersions
    include ::Iterator(::AWS::ServerlessApplicationRepository::ListApplicationVersionsResponse)

    @input : ::AWS::ServerlessApplicationRepository::ListApplicationVersionsRequest

    def initialize(@client : ::AWS::ServerlessApplicationRepository::Client, input : ::AWS::ServerlessApplicationRepository::ListApplicationVersionsRequest)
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
end

class AWS::ServerlessApplicationRepository::ListApplicationDependenciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServerlessApplicationRepository::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServerlessApplicationRepository::ListApplicationVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
