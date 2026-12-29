module AWS::Deadline::Paginators
  class GetSessionsStatisticsAggregation
    include ::Iterator(::AWS::Deadline::GetSessionsStatisticsAggregationResponse)

    @input : ::AWS::Deadline::GetSessionsStatisticsAggregationRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::GetSessionsStatisticsAggregationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_sessions_statistics_aggregation(@input)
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

  class ListAvailableMeteredProducts
    include ::Iterator(::AWS::Deadline::ListAvailableMeteredProductsResponse)

    @input : ::AWS::Deadline::ListAvailableMeteredProductsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListAvailableMeteredProductsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_available_metered_products(@input)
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

  class ListMemberships
    include ::Iterator(::AWS::Deadline::ListMembershipsResponse)

    @input : ::AWS::Deadline::ListMembershipsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListMembershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_memberships(@input)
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

  class ListQueueFleetAssociations
    include ::Iterator(::AWS::Deadline::ListQueueFleetAssociationsResponse)

    @input : ::AWS::Deadline::ListQueueFleetAssociationsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListQueueFleetAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queue_fleet_associations(@input)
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

  class ListQueueLimitAssociations
    include ::Iterator(::AWS::Deadline::ListQueueLimitAssociationsResponse)

    @input : ::AWS::Deadline::ListQueueLimitAssociationsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListQueueLimitAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queue_limit_associations(@input)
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

  class ListFarms
    include ::Iterator(::AWS::Deadline::ListFarmsResponse)

    @input : ::AWS::Deadline::ListFarmsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListFarmsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_farms(@input)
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

  class ListFarmMembers
    include ::Iterator(::AWS::Deadline::ListFarmMembersResponse)

    @input : ::AWS::Deadline::ListFarmMembersRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListFarmMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_farm_members(@input)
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

  class ListLimits
    include ::Iterator(::AWS::Deadline::ListLimitsResponse)

    @input : ::AWS::Deadline::ListLimitsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListLimitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_limits(@input)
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

  class ListStorageProfiles
    include ::Iterator(::AWS::Deadline::ListStorageProfilesResponse)

    @input : ::AWS::Deadline::ListStorageProfilesRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListStorageProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_storage_profiles(@input)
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

  class ListBudgets
    include ::Iterator(::AWS::Deadline::ListBudgetsResponse)

    @input : ::AWS::Deadline::ListBudgetsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListBudgetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_budgets(@input)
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

  class ListFleets
    include ::Iterator(::AWS::Deadline::ListFleetsResponse)

    @input : ::AWS::Deadline::ListFleetsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListFleetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fleets(@input)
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

  class ListFleetMembers
    include ::Iterator(::AWS::Deadline::ListFleetMembersResponse)

    @input : ::AWS::Deadline::ListFleetMembersRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListFleetMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fleet_members(@input)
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

  class ListVolumes
    include ::Iterator(::AWS::Deadline::ListVolumesResponse)

    @input : ::AWS::Deadline::ListVolumesRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListVolumesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_volumes(@input)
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

  class ListWorkers
    include ::Iterator(::AWS::Deadline::ListWorkersResponse)

    @input : ::AWS::Deadline::ListWorkersRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListWorkersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workers(@input)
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

  class ListSessionsForWorker
    include ::Iterator(::AWS::Deadline::ListSessionsForWorkerResponse)

    @input : ::AWS::Deadline::ListSessionsForWorkerRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListSessionsForWorkerRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sessions_for_worker(@input)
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

  class ListQueues
    include ::Iterator(::AWS::Deadline::ListQueuesResponse)

    @input : ::AWS::Deadline::ListQueuesRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListQueuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queues(@input)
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

  class ListQueueEnvironments
    include ::Iterator(::AWS::Deadline::ListQueueEnvironmentsResponse)

    @input : ::AWS::Deadline::ListQueueEnvironmentsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListQueueEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queue_environments(@input)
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

  class ListQueueMembers
    include ::Iterator(::AWS::Deadline::ListQueueMembersResponse)

    @input : ::AWS::Deadline::ListQueueMembersRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListQueueMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queue_members(@input)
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

  class ListStorageProfilesForQueue
    include ::Iterator(::AWS::Deadline::ListStorageProfilesForQueueResponse)

    @input : ::AWS::Deadline::ListStorageProfilesForQueueRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListStorageProfilesForQueueRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_storage_profiles_for_queue(@input)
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
    include ::Iterator(::AWS::Deadline::ListJobsResponse)

    @input : ::AWS::Deadline::ListJobsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListJobsRequest)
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

  class ListJobMembers
    include ::Iterator(::AWS::Deadline::ListJobMembersResponse)

    @input : ::AWS::Deadline::ListJobMembersRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListJobMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_members(@input)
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

  class ListJobParameterDefinitions
    include ::Iterator(::AWS::Deadline::ListJobParameterDefinitionsResponse)

    @input : ::AWS::Deadline::ListJobParameterDefinitionsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListJobParameterDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_parameter_definitions(@input)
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

  class ListSessionActions
    include ::Iterator(::AWS::Deadline::ListSessionActionsResponse)

    @input : ::AWS::Deadline::ListSessionActionsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListSessionActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_session_actions(@input)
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

  class ListSessions
    include ::Iterator(::AWS::Deadline::ListSessionsResponse)

    @input : ::AWS::Deadline::ListSessionsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sessions(@input)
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

  class ListStepConsumers
    include ::Iterator(::AWS::Deadline::ListStepConsumersResponse)

    @input : ::AWS::Deadline::ListStepConsumersRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListStepConsumersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_step_consumers(@input)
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

  class ListStepDependencies
    include ::Iterator(::AWS::Deadline::ListStepDependenciesResponse)

    @input : ::AWS::Deadline::ListStepDependenciesRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListStepDependenciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_step_dependencies(@input)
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

  class ListSteps
    include ::Iterator(::AWS::Deadline::ListStepsResponse)

    @input : ::AWS::Deadline::ListStepsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListStepsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_steps(@input)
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

  class ListTasks
    include ::Iterator(::AWS::Deadline::ListTasksResponse)

    @input : ::AWS::Deadline::ListTasksRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tasks(@input)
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

  class ListLicenseEndpoints
    include ::Iterator(::AWS::Deadline::ListLicenseEndpointsResponse)

    @input : ::AWS::Deadline::ListLicenseEndpointsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListLicenseEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_license_endpoints(@input)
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

  class ListMeteredProducts
    include ::Iterator(::AWS::Deadline::ListMeteredProductsResponse)

    @input : ::AWS::Deadline::ListMeteredProductsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListMeteredProductsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_metered_products(@input)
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

  class ListMonitors
    include ::Iterator(::AWS::Deadline::ListMonitorsResponse)

    @input : ::AWS::Deadline::ListMonitorsRequest

    def initialize(@client : ::AWS::Deadline::Client, input : ::AWS::Deadline::ListMonitorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_monitors(@input)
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

class AWS::Deadline::GetSessionsStatisticsAggregationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListAvailableMeteredProductsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListMembershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListQueueFleetAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListQueueLimitAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListFarmsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListFarmMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListLimitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListStorageProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListBudgetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListFleetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListFleetMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListVolumesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListWorkersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListSessionsForWorkerRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListQueuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListQueueEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListQueueMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListStorageProfilesForQueueRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListJobMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListJobParameterDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListSessionActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListStepConsumersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListStepDependenciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListStepsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListLicenseEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListMeteredProductsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Deadline::ListMonitorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
