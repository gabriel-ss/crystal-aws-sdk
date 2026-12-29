module AWS::RedshiftServerless::Paginators
  class ListCustomDomainAssociations
    include ::Iterator(::AWS::RedshiftServerless::ListCustomDomainAssociationsResponse)

    @input : ::AWS::RedshiftServerless::ListCustomDomainAssociationsRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListCustomDomainAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_domain_associations(@input)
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

  class ListTracks
    include ::Iterator(::AWS::RedshiftServerless::ListTracksResponse)

    @input : ::AWS::RedshiftServerless::ListTracksRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListTracksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tracks(@input)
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

  class ListEndpointAccess
    include ::Iterator(::AWS::RedshiftServerless::ListEndpointAccessResponse)

    @input : ::AWS::RedshiftServerless::ListEndpointAccessRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListEndpointAccessRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_endpoint_access(@input)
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

  class ListManagedWorkgroups
    include ::Iterator(::AWS::RedshiftServerless::ListManagedWorkgroupsResponse)

    @input : ::AWS::RedshiftServerless::ListManagedWorkgroupsRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListManagedWorkgroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_workgroups(@input)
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

  class ListNamespaces
    include ::Iterator(::AWS::RedshiftServerless::ListNamespacesResponse)

    @input : ::AWS::RedshiftServerless::ListNamespacesRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListNamespacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_namespaces(@input)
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

  class ListRecoveryPoints
    include ::Iterator(::AWS::RedshiftServerless::ListRecoveryPointsResponse)

    @input : ::AWS::RedshiftServerless::ListRecoveryPointsRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListRecoveryPointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recovery_points(@input)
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

  class ListReservationOfferings
    include ::Iterator(::AWS::RedshiftServerless::ListReservationOfferingsResponse)

    @input : ::AWS::RedshiftServerless::ListReservationOfferingsRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListReservationOfferingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_reservation_offerings(@input)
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
    include ::Iterator(::AWS::RedshiftServerless::ListReservationsResponse)

    @input : ::AWS::RedshiftServerless::ListReservationsRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListReservationsRequest)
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

  class ListScheduledActions
    include ::Iterator(::AWS::RedshiftServerless::ListScheduledActionsResponse)

    @input : ::AWS::RedshiftServerless::ListScheduledActionsRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListScheduledActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scheduled_actions(@input)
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

  class ListSnapshotCopyConfigurations
    include ::Iterator(::AWS::RedshiftServerless::ListSnapshotCopyConfigurationsResponse)

    @input : ::AWS::RedshiftServerless::ListSnapshotCopyConfigurationsRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListSnapshotCopyConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_snapshot_copy_configurations(@input)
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

  class ListSnapshots
    include ::Iterator(::AWS::RedshiftServerless::ListSnapshotsResponse)

    @input : ::AWS::RedshiftServerless::ListSnapshotsRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_snapshots(@input)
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

  class ListTableRestoreStatus
    include ::Iterator(::AWS::RedshiftServerless::ListTableRestoreStatusResponse)

    @input : ::AWS::RedshiftServerless::ListTableRestoreStatusRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListTableRestoreStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_table_restore_status(@input)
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

  class ListUsageLimits
    include ::Iterator(::AWS::RedshiftServerless::ListUsageLimitsResponse)

    @input : ::AWS::RedshiftServerless::ListUsageLimitsRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListUsageLimitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_usage_limits(@input)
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

  class ListWorkgroups
    include ::Iterator(::AWS::RedshiftServerless::ListWorkgroupsResponse)

    @input : ::AWS::RedshiftServerless::ListWorkgroupsRequest

    def initialize(@client : ::AWS::RedshiftServerless::Client, input : ::AWS::RedshiftServerless::ListWorkgroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workgroups(@input)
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

class AWS::RedshiftServerless::ListCustomDomainAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListTracksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListEndpointAccessRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListManagedWorkgroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListNamespacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListRecoveryPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListReservationOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListReservationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListScheduledActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListSnapshotCopyConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListTableRestoreStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListUsageLimitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftServerless::ListWorkgroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
