module AWS::Kafka::Paginators
  class DescribeTopicPartitions
    include ::Iterator(::AWS::Kafka::DescribeTopicPartitionsResponse)

    @input : ::AWS::Kafka::DescribeTopicPartitionsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::DescribeTopicPartitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_topic_partitions(@input)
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

  class ListAssessmentFindings
    include ::Iterator(::AWS::Kafka::ListAssessmentFindingsResponse)

    @input : ::AWS::Kafka::ListAssessmentFindingsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListAssessmentFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_findings(@input)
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

  class ListAssessments
    include ::Iterator(::AWS::Kafka::ListAssessmentsResponse)

    @input : ::AWS::Kafka::ListAssessmentsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListAssessmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessments(@input)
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

  class ListClientVpcConnections
    include ::Iterator(::AWS::Kafka::ListClientVpcConnectionsResponse)

    @input : ::AWS::Kafka::ListClientVpcConnectionsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListClientVpcConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_client_vpc_connections(@input)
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

  class ListClusterOperations
    include ::Iterator(::AWS::Kafka::ListClusterOperationsResponse)

    @input : ::AWS::Kafka::ListClusterOperationsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListClusterOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cluster_operations(@input)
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

  class ListClusterOperationsV2
    include ::Iterator(::AWS::Kafka::ListClusterOperationsV2Response)

    @input : ::AWS::Kafka::ListClusterOperationsV2Request

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListClusterOperationsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cluster_operations_v2(@input)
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
    include ::Iterator(::AWS::Kafka::ListClustersResponse)

    @input : ::AWS::Kafka::ListClustersRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListClustersRequest)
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

  class ListClustersV2
    include ::Iterator(::AWS::Kafka::ListClustersV2Response)

    @input : ::AWS::Kafka::ListClustersV2Request

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListClustersV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_clusters_v2(@input)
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

  class ListConfigurationRevisions
    include ::Iterator(::AWS::Kafka::ListConfigurationRevisionsResponse)

    @input : ::AWS::Kafka::ListConfigurationRevisionsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListConfigurationRevisionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configuration_revisions(@input)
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

  class ListConfigurations
    include ::Iterator(::AWS::Kafka::ListConfigurationsResponse)

    @input : ::AWS::Kafka::ListConfigurationsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configurations(@input)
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

  class ListKafkaVersions
    include ::Iterator(::AWS::Kafka::ListKafkaVersionsResponse)

    @input : ::AWS::Kafka::ListKafkaVersionsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListKafkaVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_kafka_versions(@input)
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
    include ::Iterator(::AWS::Kafka::ListNodesResponse)

    @input : ::AWS::Kafka::ListNodesRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListNodesRequest)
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

  class ListReplicators
    include ::Iterator(::AWS::Kafka::ListReplicatorsResponse)

    @input : ::AWS::Kafka::ListReplicatorsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListReplicatorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_replicators(@input)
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

  class ListScramSecrets
    include ::Iterator(::AWS::Kafka::ListScramSecretsResponse)

    @input : ::AWS::Kafka::ListScramSecretsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListScramSecretsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scram_secrets(@input)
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

  class ListTopicReassignments
    include ::Iterator(::AWS::Kafka::ListTopicReassignmentsResponse)

    @input : ::AWS::Kafka::ListTopicReassignmentsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListTopicReassignmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_topic_reassignments(@input)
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

  class ListTopics
    include ::Iterator(::AWS::Kafka::ListTopicsResponse)

    @input : ::AWS::Kafka::ListTopicsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListTopicsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_topics(@input)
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

  class ListVpcConnections
    include ::Iterator(::AWS::Kafka::ListVpcConnectionsResponse)

    @input : ::AWS::Kafka::ListVpcConnectionsRequest

    def initialize(@client : ::AWS::Kafka::Client, input : ::AWS::Kafka::ListVpcConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vpc_connections(@input)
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

class AWS::Kafka::DescribeTopicPartitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListAssessmentFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListAssessmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListClientVpcConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListClusterOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListClusterOperationsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListClustersV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListConfigurationRevisionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListKafkaVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListNodesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListReplicatorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListScramSecretsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListTopicReassignmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListTopicsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kafka::ListVpcConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
