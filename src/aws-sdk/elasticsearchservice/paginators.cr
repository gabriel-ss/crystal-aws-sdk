module AWS::ElasticsearchService::Paginators
  class DescribeDomainAutoTunes
    include ::Iterator(::AWS::ElasticsearchService::DescribeDomainAutoTunesResponse)

    @input : ::AWS::ElasticsearchService::DescribeDomainAutoTunesRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::DescribeDomainAutoTunesRequest)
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

  class DescribeInboundCrossClusterSearchConnections
    include ::Iterator(::AWS::ElasticsearchService::DescribeInboundCrossClusterSearchConnectionsResponse)

    @input : ::AWS::ElasticsearchService::DescribeInboundCrossClusterSearchConnectionsRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::DescribeInboundCrossClusterSearchConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_inbound_cross_cluster_search_connections(@input)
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

  class DescribeOutboundCrossClusterSearchConnections
    include ::Iterator(::AWS::ElasticsearchService::DescribeOutboundCrossClusterSearchConnectionsResponse)

    @input : ::AWS::ElasticsearchService::DescribeOutboundCrossClusterSearchConnectionsRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::DescribeOutboundCrossClusterSearchConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_outbound_cross_cluster_search_connections(@input)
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
    include ::Iterator(::AWS::ElasticsearchService::DescribePackagesResponse)

    @input : ::AWS::ElasticsearchService::DescribePackagesRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::DescribePackagesRequest)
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

  class DescribeReservedElasticsearchInstanceOfferings
    include ::Iterator(::AWS::ElasticsearchService::DescribeReservedElasticsearchInstanceOfferingsResponse)

    @input : ::AWS::ElasticsearchService::DescribeReservedElasticsearchInstanceOfferingsRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::DescribeReservedElasticsearchInstanceOfferingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_reserved_elasticsearch_instance_offerings(@input)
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

  class DescribeReservedElasticsearchInstances
    include ::Iterator(::AWS::ElasticsearchService::DescribeReservedElasticsearchInstancesResponse)

    @input : ::AWS::ElasticsearchService::DescribeReservedElasticsearchInstancesRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::DescribeReservedElasticsearchInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_reserved_elasticsearch_instances(@input)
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
    include ::Iterator(::AWS::ElasticsearchService::GetPackageVersionHistoryResponse)

    @input : ::AWS::ElasticsearchService::GetPackageVersionHistoryRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::GetPackageVersionHistoryRequest)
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
    include ::Iterator(::AWS::ElasticsearchService::GetUpgradeHistoryResponse)

    @input : ::AWS::ElasticsearchService::GetUpgradeHistoryRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::GetUpgradeHistoryRequest)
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

  class ListDomainsForPackage
    include ::Iterator(::AWS::ElasticsearchService::ListDomainsForPackageResponse)

    @input : ::AWS::ElasticsearchService::ListDomainsForPackageRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::ListDomainsForPackageRequest)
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

  class ListElasticsearchInstanceTypes
    include ::Iterator(::AWS::ElasticsearchService::ListElasticsearchInstanceTypesResponse)

    @input : ::AWS::ElasticsearchService::ListElasticsearchInstanceTypesRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::ListElasticsearchInstanceTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_elasticsearch_instance_types(@input)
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

  class ListElasticsearchVersions
    include ::Iterator(::AWS::ElasticsearchService::ListElasticsearchVersionsResponse)

    @input : ::AWS::ElasticsearchService::ListElasticsearchVersionsRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::ListElasticsearchVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_elasticsearch_versions(@input)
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
    include ::Iterator(::AWS::ElasticsearchService::ListPackagesForDomainResponse)

    @input : ::AWS::ElasticsearchService::ListPackagesForDomainRequest

    def initialize(@client : ::AWS::ElasticsearchService::Client, input : ::AWS::ElasticsearchService::ListPackagesForDomainRequest)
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
end

class AWS::ElasticsearchService::DescribeDomainAutoTunesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticsearchService::DescribeInboundCrossClusterSearchConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticsearchService::DescribeOutboundCrossClusterSearchConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticsearchService::DescribePackagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticsearchService::DescribeReservedElasticsearchInstanceOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticsearchService::DescribeReservedElasticsearchInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticsearchService::GetPackageVersionHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticsearchService::GetUpgradeHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticsearchService::ListDomainsForPackageRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticsearchService::ListElasticsearchInstanceTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticsearchService::ListElasticsearchVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticsearchService::ListPackagesForDomainRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
