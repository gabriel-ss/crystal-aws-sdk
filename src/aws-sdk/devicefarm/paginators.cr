module AWS::DeviceFarm::Paginators
  class GetOfferingStatus
    include ::Iterator(::AWS::DeviceFarm::GetOfferingStatusResponse)

    @input : ::AWS::DeviceFarm::GetOfferingStatusRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::GetOfferingStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_offering_status(@input)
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

  class ListArtifacts
    include ::Iterator(::AWS::DeviceFarm::ListArtifactsResponse)

    @input : ::AWS::DeviceFarm::ListArtifactsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListArtifactsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_artifacts(@input)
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

  class ListDevicePools
    include ::Iterator(::AWS::DeviceFarm::ListDevicePoolsResponse)

    @input : ::AWS::DeviceFarm::ListDevicePoolsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListDevicePoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_device_pools(@input)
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

  class ListDevices
    include ::Iterator(::AWS::DeviceFarm::ListDevicesResponse)

    @input : ::AWS::DeviceFarm::ListDevicesRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListDevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_devices(@input)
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

  class ListJobs
    include ::Iterator(::AWS::DeviceFarm::ListJobsResponse)

    @input : ::AWS::DeviceFarm::ListJobsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_jobs(@input)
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

  class ListOfferings
    include ::Iterator(::AWS::DeviceFarm::ListOfferingsResponse)

    @input : ::AWS::DeviceFarm::ListOfferingsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListOfferingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_offerings(@input)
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

  class ListOfferingTransactions
    include ::Iterator(::AWS::DeviceFarm::ListOfferingTransactionsResponse)

    @input : ::AWS::DeviceFarm::ListOfferingTransactionsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListOfferingTransactionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_offering_transactions(@input)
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
    include ::Iterator(::AWS::DeviceFarm::ListProjectsResponse)

    @input : ::AWS::DeviceFarm::ListProjectsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListProjectsRequest)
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

  class ListRuns
    include ::Iterator(::AWS::DeviceFarm::ListRunsResponse)

    @input : ::AWS::DeviceFarm::ListRunsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_runs(@input)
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

  class ListSamples
    include ::Iterator(::AWS::DeviceFarm::ListSamplesResponse)

    @input : ::AWS::DeviceFarm::ListSamplesRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListSamplesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_samples(@input)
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

  class ListSuites
    include ::Iterator(::AWS::DeviceFarm::ListSuitesResponse)

    @input : ::AWS::DeviceFarm::ListSuitesRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListSuitesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_suites(@input)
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

  class ListTestGridProjects
    include ::Iterator(::AWS::DeviceFarm::ListTestGridProjectsResponse)

    @input : ::AWS::DeviceFarm::ListTestGridProjectsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListTestGridProjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_grid_projects(@input)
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

  class ListTestGridSessionActions
    include ::Iterator(::AWS::DeviceFarm::ListTestGridSessionActionsResponse)

    @input : ::AWS::DeviceFarm::ListTestGridSessionActionsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListTestGridSessionActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_grid_session_actions(@input)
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

  class ListTestGridSessionArtifacts
    include ::Iterator(::AWS::DeviceFarm::ListTestGridSessionArtifactsResponse)

    @input : ::AWS::DeviceFarm::ListTestGridSessionArtifactsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListTestGridSessionArtifactsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_grid_session_artifacts(@input)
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

  class ListTestGridSessions
    include ::Iterator(::AWS::DeviceFarm::ListTestGridSessionsResponse)

    @input : ::AWS::DeviceFarm::ListTestGridSessionsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListTestGridSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_grid_sessions(@input)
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

  class ListTests
    include ::Iterator(::AWS::DeviceFarm::ListTestsResponse)

    @input : ::AWS::DeviceFarm::ListTestsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListTestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tests(@input)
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

  class ListUniqueProblems
    include ::Iterator(::AWS::DeviceFarm::ListUniqueProblemsResponse)

    @input : ::AWS::DeviceFarm::ListUniqueProblemsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListUniqueProblemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_unique_problems(@input)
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

  class ListUploads
    include ::Iterator(::AWS::DeviceFarm::ListUploadsResponse)

    @input : ::AWS::DeviceFarm::ListUploadsRequest

    def initialize(@client : ::AWS::DeviceFarm::Client, input : ::AWS::DeviceFarm::ListUploadsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_uploads(@input)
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

class AWS::DeviceFarm::GetOfferingStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListArtifactsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListDevicePoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListOfferingTransactionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListSamplesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListSuitesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListTestGridProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListTestGridSessionActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListTestGridSessionArtifactsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListTestGridSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListTestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListUniqueProblemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DeviceFarm::ListUploadsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
