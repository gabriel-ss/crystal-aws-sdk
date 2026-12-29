module AWS::Glue::Paginators
  class DescribeEntity
    include ::Iterator(::AWS::Glue::DescribeEntityResponse)

    @input : ::AWS::Glue::DescribeEntityRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::DescribeEntityRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_entity(@input)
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

  class GetBlueprintRuns
    include ::Iterator(::AWS::Glue::GetBlueprintRunsResponse)

    @input : ::AWS::Glue::GetBlueprintRunsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetBlueprintRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_blueprint_runs(@input)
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

  class GetClassifiers
    include ::Iterator(::AWS::Glue::GetClassifiersResponse)

    @input : ::AWS::Glue::GetClassifiersRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetClassifiersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_classifiers(@input)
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

  class GetColumnStatisticsTaskRuns
    include ::Iterator(::AWS::Glue::GetColumnStatisticsTaskRunsResponse)

    @input : ::AWS::Glue::GetColumnStatisticsTaskRunsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetColumnStatisticsTaskRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_column_statistics_task_runs(@input)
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

  class GetConnections
    include ::Iterator(::AWS::Glue::GetConnectionsResponse)

    @input : ::AWS::Glue::GetConnectionsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_connections(@input)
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

  class GetCrawlerMetrics
    include ::Iterator(::AWS::Glue::GetCrawlerMetricsResponse)

    @input : ::AWS::Glue::GetCrawlerMetricsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetCrawlerMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_crawler_metrics(@input)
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

  class GetCrawlers
    include ::Iterator(::AWS::Glue::GetCrawlersResponse)

    @input : ::AWS::Glue::GetCrawlersRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetCrawlersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_crawlers(@input)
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

  class GetDatabases
    include ::Iterator(::AWS::Glue::GetDatabasesResponse)

    @input : ::AWS::Glue::GetDatabasesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetDatabasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_databases(@input)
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

  class GetDevEndpoints
    include ::Iterator(::AWS::Glue::GetDevEndpointsResponse)

    @input : ::AWS::Glue::GetDevEndpointsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetDevEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_dev_endpoints(@input)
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

  class GetJobRuns
    include ::Iterator(::AWS::Glue::GetJobRunsResponse)

    @input : ::AWS::Glue::GetJobRunsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetJobRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_job_runs(@input)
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

  class GetJobs
    include ::Iterator(::AWS::Glue::GetJobsResponse)

    @input : ::AWS::Glue::GetJobsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_jobs(@input)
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

  class GetMLTaskRuns
    include ::Iterator(::AWS::Glue::GetMLTaskRunsResponse)

    @input : ::AWS::Glue::GetMLTaskRunsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetMLTaskRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ml_task_runs(@input)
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

  class GetMLTransforms
    include ::Iterator(::AWS::Glue::GetMLTransformsResponse)

    @input : ::AWS::Glue::GetMLTransformsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetMLTransformsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_ml_transforms(@input)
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

  class GetPartitionIndexes
    include ::Iterator(::AWS::Glue::GetPartitionIndexesResponse)

    @input : ::AWS::Glue::GetPartitionIndexesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetPartitionIndexesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_partition_indexes(@input)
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

  class GetPartitions
    include ::Iterator(::AWS::Glue::GetPartitionsResponse)

    @input : ::AWS::Glue::GetPartitionsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetPartitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_partitions(@input)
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
    include ::Iterator(::AWS::Glue::GetResourcePoliciesResponse)

    @input : ::AWS::Glue::GetResourcePoliciesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetResourcePoliciesRequest)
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

  class GetSecurityConfigurations
    include ::Iterator(::AWS::Glue::GetSecurityConfigurationsResponse)

    @input : ::AWS::Glue::GetSecurityConfigurationsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetSecurityConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_security_configurations(@input)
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

  class GetTables
    include ::Iterator(::AWS::Glue::GetTablesResponse)

    @input : ::AWS::Glue::GetTablesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_tables(@input)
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

  class GetTableVersions
    include ::Iterator(::AWS::Glue::GetTableVersionsResponse)

    @input : ::AWS::Glue::GetTableVersionsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetTableVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_table_versions(@input)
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

  class GetTriggers
    include ::Iterator(::AWS::Glue::GetTriggersResponse)

    @input : ::AWS::Glue::GetTriggersRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetTriggersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_triggers(@input)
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

  class GetUnfilteredPartitionsMetadata
    include ::Iterator(::AWS::Glue::GetUnfilteredPartitionsMetadataResponse)

    @input : ::AWS::Glue::GetUnfilteredPartitionsMetadataRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetUnfilteredPartitionsMetadataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_unfiltered_partitions_metadata(@input)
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

  class GetUserDefinedFunctions
    include ::Iterator(::AWS::Glue::GetUserDefinedFunctionsResponse)

    @input : ::AWS::Glue::GetUserDefinedFunctionsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetUserDefinedFunctionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_user_defined_functions(@input)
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

  class GetWorkflowRuns
    include ::Iterator(::AWS::Glue::GetWorkflowRunsResponse)

    @input : ::AWS::Glue::GetWorkflowRunsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::GetWorkflowRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_workflow_runs(@input)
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

  class ListAssetTypes
    include ::Iterator(::AWS::Glue::ListAssetTypesResponse)

    @input : ::AWS::Glue::ListAssetTypesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListAssetTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_types(@input)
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

  class ListBlueprints
    include ::Iterator(::AWS::Glue::ListBlueprintsResponse)

    @input : ::AWS::Glue::ListBlueprintsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListBlueprintsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_blueprints(@input)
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

  class ListColumnStatisticsTaskRuns
    include ::Iterator(::AWS::Glue::ListColumnStatisticsTaskRunsResponse)

    @input : ::AWS::Glue::ListColumnStatisticsTaskRunsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListColumnStatisticsTaskRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_column_statistics_task_runs(@input)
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

  class ListConnectionTypes
    include ::Iterator(::AWS::Glue::ListConnectionTypesResponse)

    @input : ::AWS::Glue::ListConnectionTypesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListConnectionTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connection_types(@input)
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

  class ListCrawlers
    include ::Iterator(::AWS::Glue::ListCrawlersResponse)

    @input : ::AWS::Glue::ListCrawlersRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListCrawlersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_crawlers(@input)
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

  class ListCustomEntityTypes
    include ::Iterator(::AWS::Glue::ListCustomEntityTypesResponse)

    @input : ::AWS::Glue::ListCustomEntityTypesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListCustomEntityTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_entity_types(@input)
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

  class ListDataQualityEvaluationConfigs
    include ::Iterator(::AWS::Glue::ListDataQualityEvaluationConfigsResponse)

    @input : ::AWS::Glue::ListDataQualityEvaluationConfigsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListDataQualityEvaluationConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_quality_evaluation_configs(@input)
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

  class ListDataQualityResults
    include ::Iterator(::AWS::Glue::ListDataQualityResultsResponse)

    @input : ::AWS::Glue::ListDataQualityResultsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListDataQualityResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_quality_results(@input)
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

  class ListDataQualityResultsV2
    include ::Iterator(::AWS::Glue::ListDataQualityResultsV2Response)

    @input : ::AWS::Glue::ListDataQualityResultsV2Request

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListDataQualityResultsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_quality_results_v2(@input)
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

  class ListDataQualityRuleRecommendationRuns
    include ::Iterator(::AWS::Glue::ListDataQualityRuleRecommendationRunsResponse)

    @input : ::AWS::Glue::ListDataQualityRuleRecommendationRunsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListDataQualityRuleRecommendationRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_quality_rule_recommendation_runs(@input)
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

  class ListDataQualityRulesetEvaluationRuns
    include ::Iterator(::AWS::Glue::ListDataQualityRulesetEvaluationRunsResponse)

    @input : ::AWS::Glue::ListDataQualityRulesetEvaluationRunsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListDataQualityRulesetEvaluationRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_quality_ruleset_evaluation_runs(@input)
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

  class ListDataQualityRulesets
    include ::Iterator(::AWS::Glue::ListDataQualityRulesetsResponse)

    @input : ::AWS::Glue::ListDataQualityRulesetsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListDataQualityRulesetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_quality_rulesets(@input)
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

  class ListDevEndpoints
    include ::Iterator(::AWS::Glue::ListDevEndpointsResponse)

    @input : ::AWS::Glue::ListDevEndpointsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListDevEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dev_endpoints(@input)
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

  class ListEntities
    include ::Iterator(::AWS::Glue::ListEntitiesResponse)

    @input : ::AWS::Glue::ListEntitiesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListEntitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entities(@input)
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

  class ListFormTypes
    include ::Iterator(::AWS::Glue::ListFormTypesResponse)

    @input : ::AWS::Glue::ListFormTypesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListFormTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_form_types(@input)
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

  class ListGlossaries
    include ::Iterator(::AWS::Glue::ListGlossariesResponse)

    @input : ::AWS::Glue::ListGlossariesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListGlossariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_glossaries(@input)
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

  class ListGlossaryTerms
    include ::Iterator(::AWS::Glue::ListGlossaryTermsResponse)

    @input : ::AWS::Glue::ListGlossaryTermsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListGlossaryTermsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_glossary_terms(@input)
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

  class ListIterableForms
    include ::Iterator(::AWS::Glue::ListIterableFormsResponse)

    @input : ::AWS::Glue::ListIterableFormsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListIterableFormsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_iterable_forms(@input)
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

  class ListJobs
    include ::Iterator(::AWS::Glue::ListJobsResponse)

    @input : ::AWS::Glue::ListJobsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_jobs(@input)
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

  class ListMaterializedViewRefreshTaskRuns
    include ::Iterator(::AWS::Glue::ListMaterializedViewRefreshTaskRunsResponse)

    @input : ::AWS::Glue::ListMaterializedViewRefreshTaskRunsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListMaterializedViewRefreshTaskRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_materialized_view_refresh_task_runs(@input)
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

  class ListMLTransforms
    include ::Iterator(::AWS::Glue::ListMLTransformsResponse)

    @input : ::AWS::Glue::ListMLTransformsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListMLTransformsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ml_transforms(@input)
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

  class ListRegistries
    include ::Iterator(::AWS::Glue::ListRegistriesResponse)

    @input : ::AWS::Glue::ListRegistriesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListRegistriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_registries(@input)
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

  class ListSchemas
    include ::Iterator(::AWS::Glue::ListSchemasResponse)

    @input : ::AWS::Glue::ListSchemasRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListSchemasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_schemas(@input)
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
    include ::Iterator(::AWS::Glue::ListSchemaVersionsResponse)

    @input : ::AWS::Glue::ListSchemaVersionsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListSchemaVersionsRequest)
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

  class ListSessions
    include ::Iterator(::AWS::Glue::ListSessionsResponse)

    @input : ::AWS::Glue::ListSessionsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sessions(@input)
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

  class ListTableOptimizerRuns
    include ::Iterator(::AWS::Glue::ListTableOptimizerRunsResponse)

    @input : ::AWS::Glue::ListTableOptimizerRunsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListTableOptimizerRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_table_optimizer_runs(@input)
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

  class ListTriggers
    include ::Iterator(::AWS::Glue::ListTriggersResponse)

    @input : ::AWS::Glue::ListTriggersRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListTriggersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_triggers(@input)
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

  class ListUsageProfiles
    include ::Iterator(::AWS::Glue::ListUsageProfilesResponse)

    @input : ::AWS::Glue::ListUsageProfilesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListUsageProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_usage_profiles(@input)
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

  class ListWorkflows
    include ::Iterator(::AWS::Glue::ListWorkflowsResponse)

    @input : ::AWS::Glue::ListWorkflowsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::ListWorkflowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflows(@input)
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

  class SearchAssets
    include ::Iterator(::AWS::Glue::SearchAssetsResponse)

    @input : ::AWS::Glue::SearchAssetsRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::SearchAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_assets(@input)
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

  class SearchTables
    include ::Iterator(::AWS::Glue::SearchTablesResponse)

    @input : ::AWS::Glue::SearchTablesRequest

    def initialize(@client : ::AWS::Glue::Client, input : ::AWS::Glue::SearchTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_tables(@input)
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

class AWS::Glue::DescribeEntityRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetBlueprintRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetClassifiersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetColumnStatisticsTaskRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetCrawlerMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetCrawlersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetDatabasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetDevEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetJobRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetMLTaskRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetMLTransformsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetPartitionIndexesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetPartitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetResourcePoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetSecurityConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetTableVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetTriggersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetUnfilteredPartitionsMetadataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetUserDefinedFunctionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::GetWorkflowRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListAssetTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListBlueprintsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListColumnStatisticsTaskRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListConnectionTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListCrawlersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListCustomEntityTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListDataQualityEvaluationConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListDataQualityResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListDataQualityResultsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListDataQualityRuleRecommendationRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListDataQualityRulesetEvaluationRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListDataQualityRulesetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListDevEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListEntitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListFormTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListGlossariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListGlossaryTermsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListIterableFormsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListMaterializedViewRefreshTaskRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListMLTransformsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListRegistriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListSchemasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListSchemaVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListTableOptimizerRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListTriggersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListUsageProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::ListWorkflowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::SearchAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Glue::SearchTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
