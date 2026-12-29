module AWS::GameLift::Paginators
  class DescribeFleetAttributes
    include ::Iterator(::AWS::GameLift::DescribeFleetAttributesResponse)

    @input : ::AWS::GameLift::DescribeFleetAttributesRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeFleetAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fleet_attributes(@input)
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

  class DescribeFleetCapacity
    include ::Iterator(::AWS::GameLift::DescribeFleetCapacityResponse)

    @input : ::AWS::GameLift::DescribeFleetCapacityRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeFleetCapacityRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fleet_capacity(@input)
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

  class DescribeFleetEvents
    include ::Iterator(::AWS::GameLift::DescribeFleetEventsResponse)

    @input : ::AWS::GameLift::DescribeFleetEventsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeFleetEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fleet_events(@input)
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

  class DescribeFleetLocationAttributes
    include ::Iterator(::AWS::GameLift::DescribeFleetLocationAttributesResponse)

    @input : ::AWS::GameLift::DescribeFleetLocationAttributesRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeFleetLocationAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fleet_location_attributes(@input)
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

  class DescribeFleetUtilization
    include ::Iterator(::AWS::GameLift::DescribeFleetUtilizationResponse)

    @input : ::AWS::GameLift::DescribeFleetUtilizationRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeFleetUtilizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fleet_utilization(@input)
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

  class DescribeGameServerInstances
    include ::Iterator(::AWS::GameLift::DescribeGameServerInstancesResponse)

    @input : ::AWS::GameLift::DescribeGameServerInstancesRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeGameServerInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_game_server_instances(@input)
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

  class DescribeGameSessionDetails
    include ::Iterator(::AWS::GameLift::DescribeGameSessionDetailsResponse)

    @input : ::AWS::GameLift::DescribeGameSessionDetailsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeGameSessionDetailsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_game_session_details(@input)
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

  class DescribeGameSessionQueues
    include ::Iterator(::AWS::GameLift::DescribeGameSessionQueuesResponse)

    @input : ::AWS::GameLift::DescribeGameSessionQueuesRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeGameSessionQueuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_game_session_queues(@input)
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

  class DescribeGameSessions
    include ::Iterator(::AWS::GameLift::DescribeGameSessionsResponse)

    @input : ::AWS::GameLift::DescribeGameSessionsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeGameSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_game_sessions(@input)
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

  class DescribeInstances
    include ::Iterator(::AWS::GameLift::DescribeInstancesResponse)

    @input : ::AWS::GameLift::DescribeInstancesRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instances(@input)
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

  class DescribeMatchmakingConfigurations
    include ::Iterator(::AWS::GameLift::DescribeMatchmakingConfigurationsResponse)

    @input : ::AWS::GameLift::DescribeMatchmakingConfigurationsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeMatchmakingConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_matchmaking_configurations(@input)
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

  class DescribeMatchmakingRuleSets
    include ::Iterator(::AWS::GameLift::DescribeMatchmakingRuleSetsResponse)

    @input : ::AWS::GameLift::DescribeMatchmakingRuleSetsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeMatchmakingRuleSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_matchmaking_rule_sets(@input)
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

  class DescribePlayerSessions
    include ::Iterator(::AWS::GameLift::DescribePlayerSessionsResponse)

    @input : ::AWS::GameLift::DescribePlayerSessionsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribePlayerSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_player_sessions(@input)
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

  class DescribeScalingPolicies
    include ::Iterator(::AWS::GameLift::DescribeScalingPoliciesResponse)

    @input : ::AWS::GameLift::DescribeScalingPoliciesRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::DescribeScalingPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_scaling_policies(@input)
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

  class ListAliases
    include ::Iterator(::AWS::GameLift::ListAliasesResponse)

    @input : ::AWS::GameLift::ListAliasesRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aliases(@input)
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

  class ListBuilds
    include ::Iterator(::AWS::GameLift::ListBuildsResponse)

    @input : ::AWS::GameLift::ListBuildsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListBuildsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_builds(@input)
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

  class ListCompute
    include ::Iterator(::AWS::GameLift::ListComputeResponse)

    @input : ::AWS::GameLift::ListComputeRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListComputeRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_compute(@input)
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

  class ListContainerFleets
    include ::Iterator(::AWS::GameLift::ListContainerFleetsResponse)

    @input : ::AWS::GameLift::ListContainerFleetsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListContainerFleetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_container_fleets(@input)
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

  class ListContainerGroupDefinitions
    include ::Iterator(::AWS::GameLift::ListContainerGroupDefinitionsResponse)

    @input : ::AWS::GameLift::ListContainerGroupDefinitionsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListContainerGroupDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_container_group_definitions(@input)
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

  class ListContainerGroupDefinitionVersions
    include ::Iterator(::AWS::GameLift::ListContainerGroupDefinitionVersionsResponse)

    @input : ::AWS::GameLift::ListContainerGroupDefinitionVersionsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListContainerGroupDefinitionVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_container_group_definition_versions(@input)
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

  class ListFleetDeployments
    include ::Iterator(::AWS::GameLift::ListFleetDeploymentsResponse)

    @input : ::AWS::GameLift::ListFleetDeploymentsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListFleetDeploymentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fleet_deployments(@input)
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
    include ::Iterator(::AWS::GameLift::ListFleetsResponse)

    @input : ::AWS::GameLift::ListFleetsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListFleetsRequest)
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

  class ListGameServerGroups
    include ::Iterator(::AWS::GameLift::ListGameServerGroupsResponse)

    @input : ::AWS::GameLift::ListGameServerGroupsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListGameServerGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_game_server_groups(@input)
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

  class ListGameServers
    include ::Iterator(::AWS::GameLift::ListGameServersResponse)

    @input : ::AWS::GameLift::ListGameServersRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListGameServersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_game_servers(@input)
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

  class ListLocations
    include ::Iterator(::AWS::GameLift::ListLocationsResponse)

    @input : ::AWS::GameLift::ListLocationsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListLocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_locations(@input)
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

  class ListScripts
    include ::Iterator(::AWS::GameLift::ListScriptsResponse)

    @input : ::AWS::GameLift::ListScriptsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::ListScriptsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scripts(@input)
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

  class SearchGameSessions
    include ::Iterator(::AWS::GameLift::SearchGameSessionsResponse)

    @input : ::AWS::GameLift::SearchGameSessionsRequest

    def initialize(@client : ::AWS::GameLift::Client, input : ::AWS::GameLift::SearchGameSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_game_sessions(@input)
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

class AWS::GameLift::DescribeFleetAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeFleetCapacityRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeFleetEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeFleetLocationAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeFleetUtilizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeGameServerInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeGameSessionDetailsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeGameSessionQueuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeGameSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeMatchmakingConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeMatchmakingRuleSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribePlayerSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::DescribeScalingPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListBuildsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListComputeRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListContainerFleetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListContainerGroupDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListContainerGroupDefinitionVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListFleetDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListFleetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListGameServerGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListGameServersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListLocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::ListScriptsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLift::SearchGameSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
