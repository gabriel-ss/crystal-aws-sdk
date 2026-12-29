module AWS::MediaLive::Paginators
  class DescribeSchedule
    include ::Iterator(::AWS::MediaLive::DescribeScheduleResponse)

    @input : ::AWS::MediaLive::DescribeScheduleRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::DescribeScheduleRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_schedule(@input)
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

  class ListAlerts
    include ::Iterator(::AWS::MediaLive::ListAlertsResponse)

    @input : ::AWS::MediaLive::ListAlertsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListAlertsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_alerts(@input)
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

  class ListChannelPlacementGroups
    include ::Iterator(::AWS::MediaLive::ListChannelPlacementGroupsResponse)

    @input : ::AWS::MediaLive::ListChannelPlacementGroupsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListChannelPlacementGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channel_placement_groups(@input)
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

  class ListChannels
    include ::Iterator(::AWS::MediaLive::ListChannelsResponse)

    @input : ::AWS::MediaLive::ListChannelsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channels(@input)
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

  class ListCloudWatchAlarmTemplateGroups
    include ::Iterator(::AWS::MediaLive::ListCloudWatchAlarmTemplateGroupsResponse)

    @input : ::AWS::MediaLive::ListCloudWatchAlarmTemplateGroupsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListCloudWatchAlarmTemplateGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cloud_watch_alarm_template_groups(@input)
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

  class ListCloudWatchAlarmTemplates
    include ::Iterator(::AWS::MediaLive::ListCloudWatchAlarmTemplatesResponse)

    @input : ::AWS::MediaLive::ListCloudWatchAlarmTemplatesRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListCloudWatchAlarmTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cloud_watch_alarm_templates(@input)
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

  class ListClusterAlerts
    include ::Iterator(::AWS::MediaLive::ListClusterAlertsResponse)

    @input : ::AWS::MediaLive::ListClusterAlertsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListClusterAlertsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cluster_alerts(@input)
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

  class ListClusters
    include ::Iterator(::AWS::MediaLive::ListClustersResponse)

    @input : ::AWS::MediaLive::ListClustersRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_clusters(@input)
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

  class ListEventBridgeRuleTemplateGroups
    include ::Iterator(::AWS::MediaLive::ListEventBridgeRuleTemplateGroupsResponse)

    @input : ::AWS::MediaLive::ListEventBridgeRuleTemplateGroupsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListEventBridgeRuleTemplateGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_bridge_rule_template_groups(@input)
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

  class ListEventBridgeRuleTemplates
    include ::Iterator(::AWS::MediaLive::ListEventBridgeRuleTemplatesResponse)

    @input : ::AWS::MediaLive::ListEventBridgeRuleTemplatesRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListEventBridgeRuleTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_bridge_rule_templates(@input)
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

  class ListInputDevices
    include ::Iterator(::AWS::MediaLive::ListInputDevicesResponse)

    @input : ::AWS::MediaLive::ListInputDevicesRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListInputDevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_input_devices(@input)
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

  class ListInputDeviceTransfers
    include ::Iterator(::AWS::MediaLive::ListInputDeviceTransfersResponse)

    @input : ::AWS::MediaLive::ListInputDeviceTransfersRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListInputDeviceTransfersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_input_device_transfers(@input)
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

  class ListInputs
    include ::Iterator(::AWS::MediaLive::ListInputsResponse)

    @input : ::AWS::MediaLive::ListInputsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListInputsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inputs(@input)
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

  class ListInputSecurityGroups
    include ::Iterator(::AWS::MediaLive::ListInputSecurityGroupsResponse)

    @input : ::AWS::MediaLive::ListInputSecurityGroupsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListInputSecurityGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_input_security_groups(@input)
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

  class ListMultiplexAlerts
    include ::Iterator(::AWS::MediaLive::ListMultiplexAlertsResponse)

    @input : ::AWS::MediaLive::ListMultiplexAlertsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListMultiplexAlertsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_multiplex_alerts(@input)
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

  class ListMultiplexes
    include ::Iterator(::AWS::MediaLive::ListMultiplexesResponse)

    @input : ::AWS::MediaLive::ListMultiplexesRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListMultiplexesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_multiplexes(@input)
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

  class ListMultiplexPrograms
    include ::Iterator(::AWS::MediaLive::ListMultiplexProgramsResponse)

    @input : ::AWS::MediaLive::ListMultiplexProgramsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListMultiplexProgramsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_multiplex_programs(@input)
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

  class ListNetworks
    include ::Iterator(::AWS::MediaLive::ListNetworksResponse)

    @input : ::AWS::MediaLive::ListNetworksRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListNetworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_networks(@input)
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
    include ::Iterator(::AWS::MediaLive::ListNodesResponse)

    @input : ::AWS::MediaLive::ListNodesRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListNodesRequest)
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

  class ListOfferings
    include ::Iterator(::AWS::MediaLive::ListOfferingsResponse)

    @input : ::AWS::MediaLive::ListOfferingsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListOfferingsRequest)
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

  class ListReservations
    include ::Iterator(::AWS::MediaLive::ListReservationsResponse)

    @input : ::AWS::MediaLive::ListReservationsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListReservationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_reservations(@input)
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

  class ListSdiSources
    include ::Iterator(::AWS::MediaLive::ListSdiSourcesResponse)

    @input : ::AWS::MediaLive::ListSdiSourcesRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListSdiSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sdi_sources(@input)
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

  class ListSignalMaps
    include ::Iterator(::AWS::MediaLive::ListSignalMapsResponse)

    @input : ::AWS::MediaLive::ListSignalMapsRequest

    def initialize(@client : ::AWS::MediaLive::Client, input : ::AWS::MediaLive::ListSignalMapsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_signal_maps(@input)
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

class AWS::MediaLive::DescribeScheduleRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListAlertsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListChannelPlacementGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListCloudWatchAlarmTemplateGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListCloudWatchAlarmTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListClusterAlertsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListEventBridgeRuleTemplateGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListEventBridgeRuleTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListInputDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListInputDeviceTransfersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListInputsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListInputSecurityGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListMultiplexAlertsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListMultiplexesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListMultiplexProgramsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListNetworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListNodesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListReservationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListSdiSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaLive::ListSignalMapsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
