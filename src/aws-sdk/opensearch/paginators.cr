module AWS::OpenSearch::Paginators
  class DescribeDomainAutoTunes
    include ::Iterator(::AWS::OpenSearch::DescribeDomainAutoTunesResponse)

    @input : ::AWS::OpenSearch::DescribeDomainAutoTunesRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::DescribeDomainAutoTunesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_domain_auto_tunes(@input)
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

  class DescribeInboundConnections
    include ::Iterator(::AWS::OpenSearch::DescribeInboundConnectionsResponse)

    @input : ::AWS::OpenSearch::DescribeInboundConnectionsRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::DescribeInboundConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_inbound_connections(@input)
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

  class DescribeOutboundConnections
    include ::Iterator(::AWS::OpenSearch::DescribeOutboundConnectionsResponse)

    @input : ::AWS::OpenSearch::DescribeOutboundConnectionsRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::DescribeOutboundConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_outbound_connections(@input)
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

  class DescribePackages
    include ::Iterator(::AWS::OpenSearch::DescribePackagesResponse)

    @input : ::AWS::OpenSearch::DescribePackagesRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::DescribePackagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_packages(@input)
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

  class DescribeReservedInstanceOfferings
    include ::Iterator(::AWS::OpenSearch::DescribeReservedInstanceOfferingsResponse)

    @input : ::AWS::OpenSearch::DescribeReservedInstanceOfferingsRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::DescribeReservedInstanceOfferingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_reserved_instance_offerings(@input)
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

  class DescribeReservedInstances
    include ::Iterator(::AWS::OpenSearch::DescribeReservedInstancesResponse)

    @input : ::AWS::OpenSearch::DescribeReservedInstancesRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::DescribeReservedInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_reserved_instances(@input)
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

  class GetPackageVersionHistory
    include ::Iterator(::AWS::OpenSearch::GetPackageVersionHistoryResponse)

    @input : ::AWS::OpenSearch::GetPackageVersionHistoryRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::GetPackageVersionHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_package_version_history(@input)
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

  class GetUpgradeHistory
    include ::Iterator(::AWS::OpenSearch::GetUpgradeHistoryResponse)

    @input : ::AWS::OpenSearch::GetUpgradeHistoryRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::GetUpgradeHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_upgrade_history(@input)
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
    include ::Iterator(::AWS::OpenSearch::ListApplicationsResponse)

    @input : ::AWS::OpenSearch::ListApplicationsRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::ListApplicationsRequest)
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

  class ListDomainMaintenances
    include ::Iterator(::AWS::OpenSearch::ListDomainMaintenancesResponse)

    @input : ::AWS::OpenSearch::ListDomainMaintenancesRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::ListDomainMaintenancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domain_maintenances(@input)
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

  class ListDomainsForPackage
    include ::Iterator(::AWS::OpenSearch::ListDomainsForPackageResponse)

    @input : ::AWS::OpenSearch::ListDomainsForPackageRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::ListDomainsForPackageRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domains_for_package(@input)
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

  class ListIngestionJobs
    include ::Iterator(::AWS::OpenSearch::ListIngestionJobsResponse)

    @input : ::AWS::OpenSearch::ListIngestionJobsRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::ListIngestionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ingestion_jobs(@input)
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

  class ListIngestionStreams
    include ::Iterator(::AWS::OpenSearch::ListIngestionStreamsResponse)

    @input : ::AWS::OpenSearch::ListIngestionStreamsRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::ListIngestionStreamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ingestion_streams(@input)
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

  class ListInstanceTypeDetails
    include ::Iterator(::AWS::OpenSearch::ListInstanceTypeDetailsResponse)

    @input : ::AWS::OpenSearch::ListInstanceTypeDetailsRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::ListInstanceTypeDetailsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_instance_type_details(@input)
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

  class ListPackagesForDomain
    include ::Iterator(::AWS::OpenSearch::ListPackagesForDomainResponse)

    @input : ::AWS::OpenSearch::ListPackagesForDomainRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::ListPackagesForDomainRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_packages_for_domain(@input)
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
    include ::Iterator(::AWS::OpenSearch::ListScheduledActionsResponse)

    @input : ::AWS::OpenSearch::ListScheduledActionsRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::ListScheduledActionsRequest)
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

  class ListVersions
    include ::Iterator(::AWS::OpenSearch::ListVersionsResponse)

    @input : ::AWS::OpenSearch::ListVersionsRequest

    def initialize(@client : ::AWS::OpenSearch::Client, input : ::AWS::OpenSearch::ListVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_versions(@input)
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

class AWS::OpenSearch::DescribeDomainAutoTunesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::DescribeInboundConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::DescribeOutboundConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::DescribePackagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::DescribeReservedInstanceOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::DescribeReservedInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::GetPackageVersionHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::GetUpgradeHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::ListDomainMaintenancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::ListDomainsForPackageRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::ListIngestionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::ListIngestionStreamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::ListInstanceTypeDetailsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::ListPackagesForDomainRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::ListScheduledActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearch::ListVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
