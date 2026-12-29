module AWS::IoTManagedIntegrations::Paginators
  class ListAccountAssociations
    include ::Iterator(::AWS::IoTManagedIntegrations::ListAccountAssociationsResponse)

    @input : ::AWS::IoTManagedIntegrations::ListAccountAssociationsRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListAccountAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_associations(@input)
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
    include ::Iterator(::AWS::IoTManagedIntegrations::ListCloudConnectorsResponse)

    @input : ::AWS::IoTManagedIntegrations::ListCloudConnectorsRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListCloudConnectorsRequest)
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

  class ListConnectorDestinations
    include ::Iterator(::AWS::IoTManagedIntegrations::ListConnectorDestinationsResponse)

    @input : ::AWS::IoTManagedIntegrations::ListConnectorDestinationsRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListConnectorDestinationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connector_destinations(@input)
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

  class ListCredentialLockers
    include ::Iterator(::AWS::IoTManagedIntegrations::ListCredentialLockersResponse)

    @input : ::AWS::IoTManagedIntegrations::ListCredentialLockersRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListCredentialLockersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_credential_lockers(@input)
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

  class ListDestinations
    include ::Iterator(::AWS::IoTManagedIntegrations::ListDestinationsResponse)

    @input : ::AWS::IoTManagedIntegrations::ListDestinationsRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListDestinationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_destinations(@input)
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

  class ListDeviceDiscoveries
    include ::Iterator(::AWS::IoTManagedIntegrations::ListDeviceDiscoveriesResponse)

    @input : ::AWS::IoTManagedIntegrations::ListDeviceDiscoveriesRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListDeviceDiscoveriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_device_discoveries(@input)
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

  class ListDiscoveredDevices
    include ::Iterator(::AWS::IoTManagedIntegrations::ListDiscoveredDevicesResponse)

    @input : ::AWS::IoTManagedIntegrations::ListDiscoveredDevicesRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListDiscoveredDevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_discovered_devices(@input)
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

  class ListEventLogConfigurations
    include ::Iterator(::AWS::IoTManagedIntegrations::ListEventLogConfigurationsResponse)

    @input : ::AWS::IoTManagedIntegrations::ListEventLogConfigurationsRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListEventLogConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_log_configurations(@input)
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

  class ListManagedThingAccountAssociations
    include ::Iterator(::AWS::IoTManagedIntegrations::ListManagedThingAccountAssociationsResponse)

    @input : ::AWS::IoTManagedIntegrations::ListManagedThingAccountAssociationsRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListManagedThingAccountAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_thing_account_associations(@input)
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

  class ListManagedThings
    include ::Iterator(::AWS::IoTManagedIntegrations::ListManagedThingsResponse)

    @input : ::AWS::IoTManagedIntegrations::ListManagedThingsRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListManagedThingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_things(@input)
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

  class ListManagedThingSchemas
    include ::Iterator(::AWS::IoTManagedIntegrations::ListManagedThingSchemasResponse)

    @input : ::AWS::IoTManagedIntegrations::ListManagedThingSchemasRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListManagedThingSchemasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_thing_schemas(@input)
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

  class ListNotificationConfigurations
    include ::Iterator(::AWS::IoTManagedIntegrations::ListNotificationConfigurationsResponse)

    @input : ::AWS::IoTManagedIntegrations::ListNotificationConfigurationsRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListNotificationConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notification_configurations(@input)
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

  class ListOtaTaskConfigurations
    include ::Iterator(::AWS::IoTManagedIntegrations::ListOtaTaskConfigurationsResponse)

    @input : ::AWS::IoTManagedIntegrations::ListOtaTaskConfigurationsRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListOtaTaskConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ota_task_configurations(@input)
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

  class ListOtaTasks
    include ::Iterator(::AWS::IoTManagedIntegrations::ListOtaTasksResponse)

    @input : ::AWS::IoTManagedIntegrations::ListOtaTasksRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListOtaTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ota_tasks(@input)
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

  class ListOtaTaskExecutions
    include ::Iterator(::AWS::IoTManagedIntegrations::ListOtaTaskExecutionsResponse)

    @input : ::AWS::IoTManagedIntegrations::ListOtaTaskExecutionsRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListOtaTaskExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ota_task_executions(@input)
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

  class ListProvisioningProfiles
    include ::Iterator(::AWS::IoTManagedIntegrations::ListProvisioningProfilesResponse)

    @input : ::AWS::IoTManagedIntegrations::ListProvisioningProfilesRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListProvisioningProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_provisioning_profiles(@input)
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

  class ListSchemaVersions
    include ::Iterator(::AWS::IoTManagedIntegrations::ListSchemaVersionsResponse)

    @input : ::AWS::IoTManagedIntegrations::ListSchemaVersionsRequest

    def initialize(@client : ::AWS::IoTManagedIntegrations::Client, input : ::AWS::IoTManagedIntegrations::ListSchemaVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_schema_versions(@input)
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

class AWS::IoTManagedIntegrations::ListAccountAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListCloudConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListConnectorDestinationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListCredentialLockersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListDestinationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListDeviceDiscoveriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListDiscoveredDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListEventLogConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListManagedThingAccountAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListManagedThingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListManagedThingSchemasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListNotificationConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListOtaTaskConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListOtaTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListOtaTaskExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListProvisioningProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTManagedIntegrations::ListSchemaVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
