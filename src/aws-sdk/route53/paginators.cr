module AWS::Route53::Paginators
  class ListCidrBlocks
    include ::Iterator(::AWS::Route53::ListCidrBlocksResponse)

    @input : ::AWS::Route53::ListCidrBlocksRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListCidrBlocksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cidr_blocks(@input)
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

  class ListCidrCollections
    include ::Iterator(::AWS::Route53::ListCidrCollectionsResponse)

    @input : ::AWS::Route53::ListCidrCollectionsRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListCidrCollectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cidr_collections(@input)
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

  class ListCidrLocations
    include ::Iterator(::AWS::Route53::ListCidrLocationsResponse)

    @input : ::AWS::Route53::ListCidrLocationsRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListCidrLocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cidr_locations(@input)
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

  class ListHealthChecks
    include ::Iterator(::AWS::Route53::ListHealthChecksResponse)

    @input : ::AWS::Route53::ListHealthChecksRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListHealthChecksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_health_checks(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListHealthChecksBySource
    include ::Iterator(::AWS::Route53::ListHealthChecksBySourceResponse)

    @input : ::AWS::Route53::ListHealthChecksBySourceRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListHealthChecksBySourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_health_checks_by_source(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListHealthCheckSources
    include ::Iterator(::AWS::Route53::ListHealthCheckSourcesResponse)

    @input : ::AWS::Route53::ListHealthCheckSourcesRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListHealthCheckSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_health_check_sources(@input)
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

  class ListHostedZoneChangeBatches
    include ::Iterator(::AWS::Route53::ListHostedZoneChangeBatchesResponse)

    @input : ::AWS::Route53::ListHostedZoneChangeBatchesRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListHostedZoneChangeBatchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_hosted_zone_change_batches(@input)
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

  class ListHostedZones
    include ::Iterator(::AWS::Route53::ListHostedZonesResponse)

    @input : ::AWS::Route53::ListHostedZonesRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListHostedZonesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_hosted_zones(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListHostedZonesByVPC
    include ::Iterator(::AWS::Route53::ListHostedZonesByVPCResponse)

    @input : ::AWS::Route53::ListHostedZonesByVPCRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListHostedZonesByVPCRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_hosted_zones_by_vpc(@input)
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

  class ListQueryLoggingConfigs
    include ::Iterator(::AWS::Route53::ListQueryLoggingConfigsResponse)

    @input : ::AWS::Route53::ListQueryLoggingConfigsRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListQueryLoggingConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_query_logging_configs(@input)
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

  class ListResourceRecordSetChanges
    include ::Iterator(::AWS::Route53::ListResourceRecordSetChangesResponse)

    @input : ::AWS::Route53::ListResourceRecordSetChangesRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListResourceRecordSetChangesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_record_set_changes(@input)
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

  class ListResourceRecordSetProtections
    include ::Iterator(::AWS::Route53::ListResourceRecordSetProtectionsResponse)

    @input : ::AWS::Route53::ListResourceRecordSetProtectionsRequest

    def initialize(@client : ::AWS::Route53::Client, input : ::AWS::Route53::ListResourceRecordSetProtectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_record_set_protections(@input)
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

class AWS::Route53::ListCidrBlocksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53::ListCidrCollectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53::ListCidrLocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53::ListHealthChecksRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Route53::ListHealthChecksBySourceRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Route53::ListHealthCheckSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53::ListHostedZoneChangeBatchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53::ListHostedZonesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Route53::ListHostedZonesByVPCRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53::ListQueryLoggingConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53::ListResourceRecordSetChangesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53::ListResourceRecordSetProtectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
