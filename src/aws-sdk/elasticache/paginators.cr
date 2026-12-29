module AWS::ElastiCache::Paginators
  class DescribeCacheClusters
    include ::Iterator(::AWS::ElastiCache::CacheClusterMessage)

    @input : ::AWS::ElastiCache::DescribeCacheClustersMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeCacheClustersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cache_clusters(@input)
      next_token = output.marker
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

  class DescribeCacheEngineVersions
    include ::Iterator(::AWS::ElastiCache::CacheEngineVersionMessage)

    @input : ::AWS::ElastiCache::DescribeCacheEngineVersionsMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeCacheEngineVersionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cache_engine_versions(@input)
      next_token = output.marker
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

  class DescribeCacheParameterGroups
    include ::Iterator(::AWS::ElastiCache::CacheParameterGroupsMessage)

    @input : ::AWS::ElastiCache::DescribeCacheParameterGroupsMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeCacheParameterGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cache_parameter_groups(@input)
      next_token = output.marker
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

  class DescribeCacheParameters
    include ::Iterator(::AWS::ElastiCache::CacheParameterGroupDetails)

    @input : ::AWS::ElastiCache::DescribeCacheParametersMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeCacheParametersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cache_parameters(@input)
      next_token = output.marker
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

  class DescribeCacheSecurityGroups
    include ::Iterator(::AWS::ElastiCache::CacheSecurityGroupMessage)

    @input : ::AWS::ElastiCache::DescribeCacheSecurityGroupsMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeCacheSecurityGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cache_security_groups(@input)
      next_token = output.marker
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

  class DescribeCacheSubnetGroups
    include ::Iterator(::AWS::ElastiCache::CacheSubnetGroupMessage)

    @input : ::AWS::ElastiCache::DescribeCacheSubnetGroupsMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeCacheSubnetGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cache_subnet_groups(@input)
      next_token = output.marker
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

  class DescribeEngineDefaultParameters
    include ::Iterator(::AWS::ElastiCache::DescribeEngineDefaultParametersResponse)

    @input : ::AWS::ElastiCache::DescribeEngineDefaultParametersMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeEngineDefaultParametersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_engine_default_parameters(@input)
      next_token = output.engine_defaults.try(&.marker)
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

  class DescribeEvents
    include ::Iterator(::AWS::ElastiCache::EventsMessage)

    @input : ::AWS::ElastiCache::DescribeEventsMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeEventsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_events(@input)
      next_token = output.marker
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

  class DescribeGlobalReplicationGroups
    include ::Iterator(::AWS::ElastiCache::DescribeGlobalReplicationGroupsResponse)

    @input : ::AWS::ElastiCache::DescribeGlobalReplicationGroupsMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeGlobalReplicationGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_global_replication_groups(@input)
      next_token = output.marker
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

  class DescribeReplicationGroups
    include ::Iterator(::AWS::ElastiCache::ReplicationGroupMessage)

    @input : ::AWS::ElastiCache::DescribeReplicationGroupsMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeReplicationGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_replication_groups(@input)
      next_token = output.marker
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

  class DescribeReservedCacheNodes
    include ::Iterator(::AWS::ElastiCache::ReservedCacheNodeMessage)

    @input : ::AWS::ElastiCache::DescribeReservedCacheNodesMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeReservedCacheNodesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_reserved_cache_nodes(@input)
      next_token = output.marker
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

  class DescribeReservedCacheNodesOfferings
    include ::Iterator(::AWS::ElastiCache::ReservedCacheNodesOfferingMessage)

    @input : ::AWS::ElastiCache::DescribeReservedCacheNodesOfferingsMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeReservedCacheNodesOfferingsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_reserved_cache_nodes_offerings(@input)
      next_token = output.marker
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

  class DescribeServerlessCaches
    include ::Iterator(::AWS::ElastiCache::DescribeServerlessCachesResponse)

    @input : ::AWS::ElastiCache::DescribeServerlessCachesRequest

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeServerlessCachesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_serverless_caches(@input)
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

  class DescribeServerlessCacheSnapshots
    include ::Iterator(::AWS::ElastiCache::DescribeServerlessCacheSnapshotsResponse)

    @input : ::AWS::ElastiCache::DescribeServerlessCacheSnapshotsRequest

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeServerlessCacheSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_serverless_cache_snapshots(@input)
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

  class DescribeServiceUpdates
    include ::Iterator(::AWS::ElastiCache::ServiceUpdatesMessage)

    @input : ::AWS::ElastiCache::DescribeServiceUpdatesMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeServiceUpdatesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_service_updates(@input)
      next_token = output.marker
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

  class DescribeSnapshots
    include ::Iterator(::AWS::ElastiCache::DescribeSnapshotsListMessage)

    @input : ::AWS::ElastiCache::DescribeSnapshotsMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeSnapshotsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_snapshots(@input)
      next_token = output.marker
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

  class DescribeUpdateActions
    include ::Iterator(::AWS::ElastiCache::UpdateActionsMessage)

    @input : ::AWS::ElastiCache::DescribeUpdateActionsMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeUpdateActionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_update_actions(@input)
      next_token = output.marker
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

  class DescribeUserGroups
    include ::Iterator(::AWS::ElastiCache::DescribeUserGroupsResponse)

    @input : ::AWS::ElastiCache::DescribeUserGroupsMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeUserGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_user_groups(@input)
      next_token = output.marker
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

  class DescribeUsers
    include ::Iterator(::AWS::ElastiCache::DescribeUsersResponse)

    @input : ::AWS::ElastiCache::DescribeUsersMessage

    def initialize(@client : ::AWS::ElastiCache::Client, input : ::AWS::ElastiCache::DescribeUsersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_users(@input)
      next_token = output.marker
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
end

class AWS::ElastiCache::DescribeCacheClustersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeCacheEngineVersionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeCacheParameterGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeCacheParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeCacheSecurityGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeCacheSubnetGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeEngineDefaultParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeEventsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeGlobalReplicationGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeReplicationGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeReservedCacheNodesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeReservedCacheNodesOfferingsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeServerlessCachesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElastiCache::DescribeServerlessCacheSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElastiCache::DescribeServiceUpdatesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeSnapshotsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeUpdateActionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeUserGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElastiCache::DescribeUsersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
