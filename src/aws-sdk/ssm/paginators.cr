module AWS::SSM::Paginators
  class DescribeActivations
    include ::Iterator(::AWS::SSM::DescribeActivationsResponse)

    @input : ::AWS::SSM::DescribeActivationsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeActivationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_activations(@input)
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

  class DescribeAssociationExecutions
    include ::Iterator(::AWS::SSM::DescribeAssociationExecutionsResponse)

    @input : ::AWS::SSM::DescribeAssociationExecutionsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeAssociationExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_association_executions(@input)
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

  class DescribeAssociationExecutionTargets
    include ::Iterator(::AWS::SSM::DescribeAssociationExecutionTargetsResponse)

    @input : ::AWS::SSM::DescribeAssociationExecutionTargetsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeAssociationExecutionTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_association_execution_targets(@input)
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

  class DescribeAutomationExecutions
    include ::Iterator(::AWS::SSM::DescribeAutomationExecutionsResponse)

    @input : ::AWS::SSM::DescribeAutomationExecutionsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeAutomationExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_automation_executions(@input)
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

  class DescribeAutomationStepExecutions
    include ::Iterator(::AWS::SSM::DescribeAutomationStepExecutionsResponse)

    @input : ::AWS::SSM::DescribeAutomationStepExecutionsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeAutomationStepExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_automation_step_executions(@input)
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

  class DescribeAvailablePatches
    include ::Iterator(::AWS::SSM::DescribeAvailablePatchesResponse)

    @input : ::AWS::SSM::DescribeAvailablePatchesRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeAvailablePatchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_available_patches(@input)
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

  class DescribeEffectiveInstanceAssociations
    include ::Iterator(::AWS::SSM::DescribeEffectiveInstanceAssociationsResponse)

    @input : ::AWS::SSM::DescribeEffectiveInstanceAssociationsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeEffectiveInstanceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_effective_instance_associations(@input)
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

  class DescribeEffectivePatchesForPatchBaseline
    include ::Iterator(::AWS::SSM::DescribeEffectivePatchesForPatchBaselineResponse)

    @input : ::AWS::SSM::DescribeEffectivePatchesForPatchBaselineRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeEffectivePatchesForPatchBaselineRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_effective_patches_for_patch_baseline(@input)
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

  class DescribeInstanceAssociationsStatus
    include ::Iterator(::AWS::SSM::DescribeInstanceAssociationsStatusResponse)

    @input : ::AWS::SSM::DescribeInstanceAssociationsStatusRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeInstanceAssociationsStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_associations_status(@input)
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

  class DescribeInstanceInformation
    include ::Iterator(::AWS::SSM::DescribeInstanceInformationResponse)

    @input : ::AWS::SSM::DescribeInstanceInformationRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeInstanceInformationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_information(@input)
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

  class DescribeInstancePatches
    include ::Iterator(::AWS::SSM::DescribeInstancePatchesResponse)

    @input : ::AWS::SSM::DescribeInstancePatchesRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeInstancePatchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_patches(@input)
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

  class DescribeInstancePatchStates
    include ::Iterator(::AWS::SSM::DescribeInstancePatchStatesResponse)

    @input : ::AWS::SSM::DescribeInstancePatchStatesRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeInstancePatchStatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_patch_states(@input)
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

  class DescribeInstancePatchStatesForPatchGroup
    include ::Iterator(::AWS::SSM::DescribeInstancePatchStatesForPatchGroupResponse)

    @input : ::AWS::SSM::DescribeInstancePatchStatesForPatchGroupRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeInstancePatchStatesForPatchGroupRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_patch_states_for_patch_group(@input)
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

  class DescribeInstanceProperties
    include ::Iterator(::AWS::SSM::DescribeInstancePropertiesResponse)

    @input : ::AWS::SSM::DescribeInstancePropertiesRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeInstancePropertiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_properties(@input)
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

  class DescribeInventoryDeletions
    include ::Iterator(::AWS::SSM::DescribeInventoryDeletionsResponse)

    @input : ::AWS::SSM::DescribeInventoryDeletionsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeInventoryDeletionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_inventory_deletions(@input)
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

  class DescribeMaintenanceWindowExecutions
    include ::Iterator(::AWS::SSM::DescribeMaintenanceWindowExecutionsResponse)

    @input : ::AWS::SSM::DescribeMaintenanceWindowExecutionsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeMaintenanceWindowExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_maintenance_window_executions(@input)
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

  class DescribeMaintenanceWindowExecutionTaskInvocations
    include ::Iterator(::AWS::SSM::DescribeMaintenanceWindowExecutionTaskInvocationsResponse)

    @input : ::AWS::SSM::DescribeMaintenanceWindowExecutionTaskInvocationsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeMaintenanceWindowExecutionTaskInvocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_maintenance_window_execution_task_invocations(@input)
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

  class DescribeMaintenanceWindowExecutionTasks
    include ::Iterator(::AWS::SSM::DescribeMaintenanceWindowExecutionTasksResponse)

    @input : ::AWS::SSM::DescribeMaintenanceWindowExecutionTasksRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeMaintenanceWindowExecutionTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_maintenance_window_execution_tasks(@input)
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

  class DescribeMaintenanceWindows
    include ::Iterator(::AWS::SSM::DescribeMaintenanceWindowsResponse)

    @input : ::AWS::SSM::DescribeMaintenanceWindowsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeMaintenanceWindowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_maintenance_windows(@input)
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

  class DescribeMaintenanceWindowSchedule
    include ::Iterator(::AWS::SSM::DescribeMaintenanceWindowScheduleResponse)

    @input : ::AWS::SSM::DescribeMaintenanceWindowScheduleRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeMaintenanceWindowScheduleRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_maintenance_window_schedule(@input)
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

  class DescribeMaintenanceWindowsForTarget
    include ::Iterator(::AWS::SSM::DescribeMaintenanceWindowsForTargetResponse)

    @input : ::AWS::SSM::DescribeMaintenanceWindowsForTargetRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeMaintenanceWindowsForTargetRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_maintenance_windows_for_target(@input)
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

  class DescribeMaintenanceWindowTargets
    include ::Iterator(::AWS::SSM::DescribeMaintenanceWindowTargetsResponse)

    @input : ::AWS::SSM::DescribeMaintenanceWindowTargetsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeMaintenanceWindowTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_maintenance_window_targets(@input)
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

  class DescribeMaintenanceWindowTasks
    include ::Iterator(::AWS::SSM::DescribeMaintenanceWindowTasksResponse)

    @input : ::AWS::SSM::DescribeMaintenanceWindowTasksRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeMaintenanceWindowTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_maintenance_window_tasks(@input)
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

  class DescribeOpsItems
    include ::Iterator(::AWS::SSM::DescribeOpsItemsResponse)

    @input : ::AWS::SSM::DescribeOpsItemsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeOpsItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ops_items(@input)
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

  class DescribeParameters
    include ::Iterator(::AWS::SSM::DescribeParametersResponse)

    @input : ::AWS::SSM::DescribeParametersRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeParametersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_parameters(@input)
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

  class DescribePatchBaselines
    include ::Iterator(::AWS::SSM::DescribePatchBaselinesResponse)

    @input : ::AWS::SSM::DescribePatchBaselinesRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribePatchBaselinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_patch_baselines(@input)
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

  class DescribePatchGroups
    include ::Iterator(::AWS::SSM::DescribePatchGroupsResponse)

    @input : ::AWS::SSM::DescribePatchGroupsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribePatchGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_patch_groups(@input)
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

  class DescribePatchProperties
    include ::Iterator(::AWS::SSM::DescribePatchPropertiesResponse)

    @input : ::AWS::SSM::DescribePatchPropertiesRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribePatchPropertiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_patch_properties(@input)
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

  class DescribeSessions
    include ::Iterator(::AWS::SSM::DescribeSessionsResponse)

    @input : ::AWS::SSM::DescribeSessionsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::DescribeSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_sessions(@input)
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

  class GetInventory
    include ::Iterator(::AWS::SSM::GetInventoryResponse)

    @input : ::AWS::SSM::GetInventoryRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::GetInventoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_inventory(@input)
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

  class GetInventorySchema
    include ::Iterator(::AWS::SSM::GetInventorySchemaResponse)

    @input : ::AWS::SSM::GetInventorySchemaRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::GetInventorySchemaRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_inventory_schema(@input)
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

  class GetOpsSummary
    include ::Iterator(::AWS::SSM::GetOpsSummaryResponse)

    @input : ::AWS::SSM::GetOpsSummaryRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::GetOpsSummaryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ops_summary(@input)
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

  class GetParameterHistory
    include ::Iterator(::AWS::SSM::GetParameterHistoryResponse)

    @input : ::AWS::SSM::GetParameterHistoryRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::GetParameterHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_parameter_history(@input)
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

  class GetParametersByPath
    include ::Iterator(::AWS::SSM::GetParametersByPathResponse)

    @input : ::AWS::SSM::GetParametersByPathRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::GetParametersByPathRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_parameters_by_path(@input)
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

  class GetResourcePolicies
    include ::Iterator(::AWS::SSM::GetResourcePoliciesResponse)

    @input : ::AWS::SSM::GetResourcePoliciesRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::GetResourcePoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resource_policies(@input)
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

  class ListAssociations
    include ::Iterator(::AWS::SSM::ListAssociationsResponse)

    @input : ::AWS::SSM::ListAssociationsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associations(@input)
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

  class ListAssociationVersions
    include ::Iterator(::AWS::SSM::ListAssociationVersionsResponse)

    @input : ::AWS::SSM::ListAssociationVersionsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListAssociationVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_association_versions(@input)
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

  class ListCloudConnectors
    include ::Iterator(::AWS::SSM::ListCloudConnectorsResponse)

    @input : ::AWS::SSM::ListCloudConnectorsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListCloudConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cloud_connectors(@input)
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

  class ListCommandInvocations
    include ::Iterator(::AWS::SSM::ListCommandInvocationsResponse)

    @input : ::AWS::SSM::ListCommandInvocationsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListCommandInvocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_command_invocations(@input)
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

  class ListCommands
    include ::Iterator(::AWS::SSM::ListCommandsResponse)

    @input : ::AWS::SSM::ListCommandsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListCommandsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_commands(@input)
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

  class ListComplianceItems
    include ::Iterator(::AWS::SSM::ListComplianceItemsResponse)

    @input : ::AWS::SSM::ListComplianceItemsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListComplianceItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_compliance_items(@input)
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

  class ListComplianceSummaries
    include ::Iterator(::AWS::SSM::ListComplianceSummariesResponse)

    @input : ::AWS::SSM::ListComplianceSummariesRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListComplianceSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_compliance_summaries(@input)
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

  class ListDocuments
    include ::Iterator(::AWS::SSM::ListDocumentsResponse)

    @input : ::AWS::SSM::ListDocumentsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListDocumentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_documents(@input)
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

  class ListDocumentVersions
    include ::Iterator(::AWS::SSM::ListDocumentVersionsResponse)

    @input : ::AWS::SSM::ListDocumentVersionsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListDocumentVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_document_versions(@input)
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

  class ListNodes
    include ::Iterator(::AWS::SSM::ListNodesResponse)

    @input : ::AWS::SSM::ListNodesRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListNodesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_nodes(@input)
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

  class ListNodesSummary
    include ::Iterator(::AWS::SSM::ListNodesSummaryResponse)

    @input : ::AWS::SSM::ListNodesSummaryRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListNodesSummaryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_nodes_summary(@input)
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

  class ListOpsItemEvents
    include ::Iterator(::AWS::SSM::ListOpsItemEventsResponse)

    @input : ::AWS::SSM::ListOpsItemEventsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListOpsItemEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ops_item_events(@input)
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

  class ListOpsItemRelatedItems
    include ::Iterator(::AWS::SSM::ListOpsItemRelatedItemsResponse)

    @input : ::AWS::SSM::ListOpsItemRelatedItemsRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListOpsItemRelatedItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ops_item_related_items(@input)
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

  class ListOpsMetadata
    include ::Iterator(::AWS::SSM::ListOpsMetadataResponse)

    @input : ::AWS::SSM::ListOpsMetadataRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListOpsMetadataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ops_metadata(@input)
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

  class ListResourceComplianceSummaries
    include ::Iterator(::AWS::SSM::ListResourceComplianceSummariesResponse)

    @input : ::AWS::SSM::ListResourceComplianceSummariesRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListResourceComplianceSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_compliance_summaries(@input)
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

  class ListResourceDataSync
    include ::Iterator(::AWS::SSM::ListResourceDataSyncResponse)

    @input : ::AWS::SSM::ListResourceDataSyncRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ListResourceDataSyncRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_data_sync(@input)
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

  class ValidateCloudConnector
    include ::Iterator(::AWS::SSM::ValidateCloudConnectorResponse)

    @input : ::AWS::SSM::ValidateCloudConnectorRequest

    def initialize(@client : ::AWS::SSM::Client, input : ::AWS::SSM::ValidateCloudConnectorRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.validate_cloud_connector(@input)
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

class AWS::SSM::DescribeActivationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeAssociationExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeAssociationExecutionTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeAutomationExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeAutomationStepExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeAvailablePatchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeEffectiveInstanceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeEffectivePatchesForPatchBaselineRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeInstanceAssociationsStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeInstanceInformationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeInstancePatchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeInstancePatchStatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeInstancePatchStatesForPatchGroupRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeInstancePropertiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeInventoryDeletionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeMaintenanceWindowExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeMaintenanceWindowExecutionTaskInvocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeMaintenanceWindowExecutionTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeMaintenanceWindowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeMaintenanceWindowScheduleRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeMaintenanceWindowsForTargetRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeMaintenanceWindowTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeMaintenanceWindowTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeOpsItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeParametersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribePatchBaselinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribePatchGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribePatchPropertiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::DescribeSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::GetInventoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::GetInventorySchemaRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::GetOpsSummaryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::GetParameterHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::GetParametersByPathRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::GetResourcePoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListAssociationVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListCloudConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListCommandInvocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListCommandsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListComplianceItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListComplianceSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListDocumentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListDocumentVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListNodesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListNodesSummaryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListOpsItemEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListOpsItemRelatedItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListOpsMetadataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListResourceComplianceSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ListResourceDataSyncRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSM::ValidateCloudConnectorRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
