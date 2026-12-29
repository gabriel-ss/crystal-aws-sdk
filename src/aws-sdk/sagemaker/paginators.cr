module AWS::SageMaker::Paginators
  class CreateHubContentPresignedUrls
    include ::Iterator(::AWS::SageMaker::CreateHubContentPresignedUrlsResponse)

    @input : ::AWS::SageMaker::CreateHubContentPresignedUrlsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::CreateHubContentPresignedUrlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.create_hub_content_presigned_urls(@input)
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

  class DescribeResourceAssociations
    include ::Iterator(::AWS::SageMaker::DescribeResourceAssociationsResponse)

    @input : ::AWS::SageMaker::DescribeResourceAssociationsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::DescribeResourceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_resource_associations(@input)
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

  class DescribeTrainingPlanExtensionHistory
    include ::Iterator(::AWS::SageMaker::DescribeTrainingPlanExtensionHistoryResponse)

    @input : ::AWS::SageMaker::DescribeTrainingPlanExtensionHistoryRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::DescribeTrainingPlanExtensionHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_training_plan_extension_history(@input)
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

  class GetCapacityReservationUsage
    include ::Iterator(::AWS::SageMaker::GetCapacityReservationUsageResponse)

    @input : ::AWS::SageMaker::GetCapacityReservationUsageRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::GetCapacityReservationUsageRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_capacity_reservation_usage(@input)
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

  class ListActions
    include ::Iterator(::AWS::SageMaker::ListActionsResponse)

    @input : ::AWS::SageMaker::ListActionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_actions(@input)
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

  class ListAIBenchmarkJobs
    include ::Iterator(::AWS::SageMaker::ListAIBenchmarkJobsResponse)

    @input : ::AWS::SageMaker::ListAIBenchmarkJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListAIBenchmarkJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ai_benchmark_jobs(@input)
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

  class ListAIRecommendationJobs
    include ::Iterator(::AWS::SageMaker::ListAIRecommendationJobsResponse)

    @input : ::AWS::SageMaker::ListAIRecommendationJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListAIRecommendationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ai_recommendation_jobs(@input)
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

  class ListAIWorkloadConfigs
    include ::Iterator(::AWS::SageMaker::ListAIWorkloadConfigsResponse)

    @input : ::AWS::SageMaker::ListAIWorkloadConfigsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListAIWorkloadConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ai_workload_configs(@input)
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

  class ListAlgorithms
    include ::Iterator(::AWS::SageMaker::ListAlgorithmsResponse)

    @input : ::AWS::SageMaker::ListAlgorithmsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListAlgorithmsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_algorithms(@input)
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

  class ListAliases
    include ::Iterator(::AWS::SageMaker::ListAliasesResponse)

    @input : ::AWS::SageMaker::ListAliasesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aliases(@input)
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

  class ListAppImageConfigs
    include ::Iterator(::AWS::SageMaker::ListAppImageConfigsResponse)

    @input : ::AWS::SageMaker::ListAppImageConfigsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListAppImageConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_image_configs(@input)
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

  class ListApps
    include ::Iterator(::AWS::SageMaker::ListAppsResponse)

    @input : ::AWS::SageMaker::ListAppsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListAppsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_apps(@input)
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

  class ListArtifacts
    include ::Iterator(::AWS::SageMaker::ListArtifactsResponse)

    @input : ::AWS::SageMaker::ListArtifactsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListArtifactsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_artifacts(@input)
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
    include ::Iterator(::AWS::SageMaker::ListAssociationsResponse)

    @input : ::AWS::SageMaker::ListAssociationsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListAssociationsRequest)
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

  class ListAutoMLJobs
    include ::Iterator(::AWS::SageMaker::ListAutoMLJobsResponse)

    @input : ::AWS::SageMaker::ListAutoMLJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListAutoMLJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_auto_ml_jobs(@input)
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

  class ListCandidates
    include ::Iterator(::AWS::SageMaker::ListCandidatesResponse)

    @input : ::AWS::SageMaker::ListCandidatesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListCandidatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_candidates(@input)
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

  class ListCandidatesForAutoMLJob
    include ::Iterator(::AWS::SageMaker::ListCandidatesForAutoMLJobResponse)

    @input : ::AWS::SageMaker::ListCandidatesForAutoMLJobRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListCandidatesForAutoMLJobRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_candidates_for_auto_ml_job(@input)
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

  class ListCapacityReservations
    include ::Iterator(::AWS::SageMaker::ListCapacityReservationsResponse)

    @input : ::AWS::SageMaker::ListCapacityReservationsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListCapacityReservationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_capacity_reservations(@input)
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

  class ListClusterEvents
    include ::Iterator(::AWS::SageMaker::ListClusterEventsResponse)

    @input : ::AWS::SageMaker::ListClusterEventsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListClusterEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cluster_events(@input)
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

  class ListClusterExtensions
    include ::Iterator(::AWS::SageMaker::ListClusterExtensionsResponse)

    @input : ::AWS::SageMaker::ListClusterExtensionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListClusterExtensionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cluster_extensions(@input)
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

  class ListClusterExtensionVersions
    include ::Iterator(::AWS::SageMaker::ListClusterExtensionVersionsResponse)

    @input : ::AWS::SageMaker::ListClusterExtensionVersionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListClusterExtensionVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cluster_extension_versions(@input)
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

  class ListClusterNodes
    include ::Iterator(::AWS::SageMaker::ListClusterNodesResponse)

    @input : ::AWS::SageMaker::ListClusterNodesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListClusterNodesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cluster_nodes(@input)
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
    include ::Iterator(::AWS::SageMaker::ListClusterOperationsResponse)

    @input : ::AWS::SageMaker::ListClusterOperationsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListClusterOperationsRequest)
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

  class ListClusters
    include ::Iterator(::AWS::SageMaker::ListClustersResponse)

    @input : ::AWS::SageMaker::ListClustersRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListClustersRequest)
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

  class ListClusterSchedulerConfigs
    include ::Iterator(::AWS::SageMaker::ListClusterSchedulerConfigsResponse)

    @input : ::AWS::SageMaker::ListClusterSchedulerConfigsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListClusterSchedulerConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cluster_scheduler_configs(@input)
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

  class ListCodeRepositories
    include ::Iterator(::AWS::SageMaker::ListCodeRepositoriesResponse)

    @input : ::AWS::SageMaker::ListCodeRepositoriesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListCodeRepositoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_code_repositories(@input)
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

  class ListCompilationJobs
    include ::Iterator(::AWS::SageMaker::ListCompilationJobsResponse)

    @input : ::AWS::SageMaker::ListCompilationJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListCompilationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_compilation_jobs(@input)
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

  class ListComputeQuotas
    include ::Iterator(::AWS::SageMaker::ListComputeQuotasResponse)

    @input : ::AWS::SageMaker::ListComputeQuotasRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListComputeQuotasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_compute_quotas(@input)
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

  class ListContexts
    include ::Iterator(::AWS::SageMaker::ListContextsResponse)

    @input : ::AWS::SageMaker::ListContextsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListContextsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contexts(@input)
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

  class ListDataQualityJobDefinitions
    include ::Iterator(::AWS::SageMaker::ListDataQualityJobDefinitionsResponse)

    @input : ::AWS::SageMaker::ListDataQualityJobDefinitionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListDataQualityJobDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_quality_job_definitions(@input)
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

  class ListDeviceFleets
    include ::Iterator(::AWS::SageMaker::ListDeviceFleetsResponse)

    @input : ::AWS::SageMaker::ListDeviceFleetsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListDeviceFleetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_device_fleets(@input)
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

  class ListDevices
    include ::Iterator(::AWS::SageMaker::ListDevicesResponse)

    @input : ::AWS::SageMaker::ListDevicesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListDevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_devices(@input)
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

  class ListDomains
    include ::Iterator(::AWS::SageMaker::ListDomainsResponse)

    @input : ::AWS::SageMaker::ListDomainsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domains(@input)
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

  class ListEdgeDeploymentPlans
    include ::Iterator(::AWS::SageMaker::ListEdgeDeploymentPlansResponse)

    @input : ::AWS::SageMaker::ListEdgeDeploymentPlansRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListEdgeDeploymentPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_edge_deployment_plans(@input)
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

  class ListEdgePackagingJobs
    include ::Iterator(::AWS::SageMaker::ListEdgePackagingJobsResponse)

    @input : ::AWS::SageMaker::ListEdgePackagingJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListEdgePackagingJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_edge_packaging_jobs(@input)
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

  class ListEndpointConfigs
    include ::Iterator(::AWS::SageMaker::ListEndpointConfigsResponse)

    @input : ::AWS::SageMaker::ListEndpointConfigsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListEndpointConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_endpoint_configs(@input)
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

  class ListEndpoints
    include ::Iterator(::AWS::SageMaker::ListEndpointsResponse)

    @input : ::AWS::SageMaker::ListEndpointsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_endpoints(@input)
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

  class ListExperiments
    include ::Iterator(::AWS::SageMaker::ListExperimentsResponse)

    @input : ::AWS::SageMaker::ListExperimentsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListExperimentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_experiments(@input)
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

  class ListFeatureGroups
    include ::Iterator(::AWS::SageMaker::ListFeatureGroupsResponse)

    @input : ::AWS::SageMaker::ListFeatureGroupsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListFeatureGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_feature_groups(@input)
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

  class ListFlowDefinitions
    include ::Iterator(::AWS::SageMaker::ListFlowDefinitionsResponse)

    @input : ::AWS::SageMaker::ListFlowDefinitionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListFlowDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flow_definitions(@input)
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

  class ListGlobalInferenceGateways
    include ::Iterator(::AWS::SageMaker::ListGlobalInferenceGatewaysResponse)

    @input : ::AWS::SageMaker::ListGlobalInferenceGatewaysRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListGlobalInferenceGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_global_inference_gateways(@input)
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

  class ListHumanTaskUis
    include ::Iterator(::AWS::SageMaker::ListHumanTaskUisResponse)

    @input : ::AWS::SageMaker::ListHumanTaskUisRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListHumanTaskUisRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_human_task_uis(@input)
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

  class ListHyperParameterTuningJobs
    include ::Iterator(::AWS::SageMaker::ListHyperParameterTuningJobsResponse)

    @input : ::AWS::SageMaker::ListHyperParameterTuningJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListHyperParameterTuningJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_hyper_parameter_tuning_jobs(@input)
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

  class ListImages
    include ::Iterator(::AWS::SageMaker::ListImagesResponse)

    @input : ::AWS::SageMaker::ListImagesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_images(@input)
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

  class ListImageVersions
    include ::Iterator(::AWS::SageMaker::ListImageVersionsResponse)

    @input : ::AWS::SageMaker::ListImageVersionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListImageVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_image_versions(@input)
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

  class ListInferenceComponents
    include ::Iterator(::AWS::SageMaker::ListInferenceComponentsResponse)

    @input : ::AWS::SageMaker::ListInferenceComponentsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListInferenceComponentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inference_components(@input)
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

  class ListInferenceExperiments
    include ::Iterator(::AWS::SageMaker::ListInferenceExperimentsResponse)

    @input : ::AWS::SageMaker::ListInferenceExperimentsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListInferenceExperimentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inference_experiments(@input)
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

  class ListInferenceGateways
    include ::Iterator(::AWS::SageMaker::ListInferenceGatewaysResponse)

    @input : ::AWS::SageMaker::ListInferenceGatewaysRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListInferenceGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inference_gateways(@input)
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

  class ListInferenceRecommendationsJobs
    include ::Iterator(::AWS::SageMaker::ListInferenceRecommendationsJobsResponse)

    @input : ::AWS::SageMaker::ListInferenceRecommendationsJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListInferenceRecommendationsJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inference_recommendations_jobs(@input)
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

  class ListInferenceRecommendationsJobSteps
    include ::Iterator(::AWS::SageMaker::ListInferenceRecommendationsJobStepsResponse)

    @input : ::AWS::SageMaker::ListInferenceRecommendationsJobStepsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListInferenceRecommendationsJobStepsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inference_recommendations_job_steps(@input)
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

  class ListInferenceRouters
    include ::Iterator(::AWS::SageMaker::ListInferenceRoutersResponse)

    @input : ::AWS::SageMaker::ListInferenceRoutersRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListInferenceRoutersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inference_routers(@input)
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
    include ::Iterator(::AWS::SageMaker::ListJobsResponse)

    @input : ::AWS::SageMaker::ListJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListJobsRequest)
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

  class ListJobSchemaVersions
    include ::Iterator(::AWS::SageMaker::ListJobSchemaVersionsResponse)

    @input : ::AWS::SageMaker::ListJobSchemaVersionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListJobSchemaVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_schema_versions(@input)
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

  class ListLabelingJobs
    include ::Iterator(::AWS::SageMaker::ListLabelingJobsResponse)

    @input : ::AWS::SageMaker::ListLabelingJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListLabelingJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_labeling_jobs(@input)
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

  class ListLabelingJobsForWorkteam
    include ::Iterator(::AWS::SageMaker::ListLabelingJobsForWorkteamResponse)

    @input : ::AWS::SageMaker::ListLabelingJobsForWorkteamRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListLabelingJobsForWorkteamRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_labeling_jobs_for_workteam(@input)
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

  class ListLeaderboards
    include ::Iterator(::AWS::SageMaker::ListLeaderboardsResponse)

    @input : ::AWS::SageMaker::ListLeaderboardsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListLeaderboardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_leaderboards(@input)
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

  class ListLineageGroups
    include ::Iterator(::AWS::SageMaker::ListLineageGroupsResponse)

    @input : ::AWS::SageMaker::ListLineageGroupsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListLineageGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lineage_groups(@input)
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

  class ListMlflowApps
    include ::Iterator(::AWS::SageMaker::ListMlflowAppsResponse)

    @input : ::AWS::SageMaker::ListMlflowAppsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListMlflowAppsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_mlflow_apps(@input)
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

  class ListMlflowTrackingServers
    include ::Iterator(::AWS::SageMaker::ListMlflowTrackingServersResponse)

    @input : ::AWS::SageMaker::ListMlflowTrackingServersRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListMlflowTrackingServersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_mlflow_tracking_servers(@input)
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

  class ListModelBiasJobDefinitions
    include ::Iterator(::AWS::SageMaker::ListModelBiasJobDefinitionsResponse)

    @input : ::AWS::SageMaker::ListModelBiasJobDefinitionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelBiasJobDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_bias_job_definitions(@input)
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

  class ListModelCardExportJobs
    include ::Iterator(::AWS::SageMaker::ListModelCardExportJobsResponse)

    @input : ::AWS::SageMaker::ListModelCardExportJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelCardExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_card_export_jobs(@input)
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

  class ListModelCards
    include ::Iterator(::AWS::SageMaker::ListModelCardsResponse)

    @input : ::AWS::SageMaker::ListModelCardsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelCardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_cards(@input)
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

  class ListModelCardVersions
    include ::Iterator(::AWS::SageMaker::ListModelCardVersionsResponse)

    @input : ::AWS::SageMaker::ListModelCardVersionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelCardVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_card_versions(@input)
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

  class ListModelExplainabilityJobDefinitions
    include ::Iterator(::AWS::SageMaker::ListModelExplainabilityJobDefinitionsResponse)

    @input : ::AWS::SageMaker::ListModelExplainabilityJobDefinitionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelExplainabilityJobDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_explainability_job_definitions(@input)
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

  class ListModelMetadata
    include ::Iterator(::AWS::SageMaker::ListModelMetadataResponse)

    @input : ::AWS::SageMaker::ListModelMetadataRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelMetadataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_metadata(@input)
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

  class ListModelMonitorConfigs
    include ::Iterator(::AWS::SageMaker::ListModelMonitorConfigsResponse)

    @input : ::AWS::SageMaker::ListModelMonitorConfigsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelMonitorConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_monitor_configs(@input)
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

  class ListModelMonitorExecutions
    include ::Iterator(::AWS::SageMaker::ListModelMonitorExecutionsResponse)

    @input : ::AWS::SageMaker::ListModelMonitorExecutionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelMonitorExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_monitor_executions(@input)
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

  class ListModelPackageGroups
    include ::Iterator(::AWS::SageMaker::ListModelPackageGroupsResponse)

    @input : ::AWS::SageMaker::ListModelPackageGroupsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelPackageGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_package_groups(@input)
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

  class ListModelPackages
    include ::Iterator(::AWS::SageMaker::ListModelPackagesResponse)

    @input : ::AWS::SageMaker::ListModelPackagesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelPackagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_packages(@input)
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

  class ListModelQualityJobDefinitions
    include ::Iterator(::AWS::SageMaker::ListModelQualityJobDefinitionsResponse)

    @input : ::AWS::SageMaker::ListModelQualityJobDefinitionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelQualityJobDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_quality_job_definitions(@input)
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

  class ListModels
    include ::Iterator(::AWS::SageMaker::ListModelsResponse)

    @input : ::AWS::SageMaker::ListModelsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_models(@input)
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

  class ListMonitoringAlertHistory
    include ::Iterator(::AWS::SageMaker::ListMonitoringAlertHistoryResponse)

    @input : ::AWS::SageMaker::ListMonitoringAlertHistoryRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListMonitoringAlertHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_monitoring_alert_history(@input)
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

  class ListMonitoringAlerts
    include ::Iterator(::AWS::SageMaker::ListMonitoringAlertsResponse)

    @input : ::AWS::SageMaker::ListMonitoringAlertsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListMonitoringAlertsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_monitoring_alerts(@input)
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

  class ListMonitoringExecutions
    include ::Iterator(::AWS::SageMaker::ListMonitoringExecutionsResponse)

    @input : ::AWS::SageMaker::ListMonitoringExecutionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListMonitoringExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_monitoring_executions(@input)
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

  class ListMonitoringSchedules
    include ::Iterator(::AWS::SageMaker::ListMonitoringSchedulesResponse)

    @input : ::AWS::SageMaker::ListMonitoringSchedulesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListMonitoringSchedulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_monitoring_schedules(@input)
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

  class ListNotebookInstanceLifecycleConfigs
    include ::Iterator(::AWS::SageMaker::ListNotebookInstanceLifecycleConfigsResponse)

    @input : ::AWS::SageMaker::ListNotebookInstanceLifecycleConfigsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListNotebookInstanceLifecycleConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notebook_instance_lifecycle_configs(@input)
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

  class ListNotebookInstances
    include ::Iterator(::AWS::SageMaker::ListNotebookInstancesResponse)

    @input : ::AWS::SageMaker::ListNotebookInstancesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListNotebookInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notebook_instances(@input)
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

  class ListOptimizationJobs
    include ::Iterator(::AWS::SageMaker::ListOptimizationJobsResponse)

    @input : ::AWS::SageMaker::ListOptimizationJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListOptimizationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_optimization_jobs(@input)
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

  class ListPartnerApps
    include ::Iterator(::AWS::SageMaker::ListPartnerAppsResponse)

    @input : ::AWS::SageMaker::ListPartnerAppsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListPartnerAppsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_partner_apps(@input)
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

  class ListPipelineExecutions
    include ::Iterator(::AWS::SageMaker::ListPipelineExecutionsResponse)

    @input : ::AWS::SageMaker::ListPipelineExecutionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListPipelineExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pipeline_executions(@input)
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

  class ListPipelineExecutionSteps
    include ::Iterator(::AWS::SageMaker::ListPipelineExecutionStepsResponse)

    @input : ::AWS::SageMaker::ListPipelineExecutionStepsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListPipelineExecutionStepsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pipeline_execution_steps(@input)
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

  class ListPipelineParametersForExecution
    include ::Iterator(::AWS::SageMaker::ListPipelineParametersForExecutionResponse)

    @input : ::AWS::SageMaker::ListPipelineParametersForExecutionRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListPipelineParametersForExecutionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pipeline_parameters_for_execution(@input)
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

  class ListPipelines
    include ::Iterator(::AWS::SageMaker::ListPipelinesResponse)

    @input : ::AWS::SageMaker::ListPipelinesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListPipelinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pipelines(@input)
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

  class ListPipelineVersions
    include ::Iterator(::AWS::SageMaker::ListPipelineVersionsResponse)

    @input : ::AWS::SageMaker::ListPipelineVersionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListPipelineVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pipeline_versions(@input)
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

  class ListProcessingJobs
    include ::Iterator(::AWS::SageMaker::ListProcessingJobsResponse)

    @input : ::AWS::SageMaker::ListProcessingJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListProcessingJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_processing_jobs(@input)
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

  class ListProjects
    include ::Iterator(::AWS::SageMaker::ListProjectsResponse)

    @input : ::AWS::SageMaker::ListProjectsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListProjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_projects(@input)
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

  class ListResourceCatalogs
    include ::Iterator(::AWS::SageMaker::ListResourceCatalogsResponse)

    @input : ::AWS::SageMaker::ListResourceCatalogsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListResourceCatalogsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_catalogs(@input)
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

  class ListSpaces
    include ::Iterator(::AWS::SageMaker::ListSpacesResponse)

    @input : ::AWS::SageMaker::ListSpacesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListSpacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_spaces(@input)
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

  class ListStageDevices
    include ::Iterator(::AWS::SageMaker::ListStageDevicesResponse)

    @input : ::AWS::SageMaker::ListStageDevicesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListStageDevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stage_devices(@input)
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

  class ListStudioLifecycleConfigs
    include ::Iterator(::AWS::SageMaker::ListStudioLifecycleConfigsResponse)

    @input : ::AWS::SageMaker::ListStudioLifecycleConfigsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListStudioLifecycleConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_studio_lifecycle_configs(@input)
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

  class ListSubscribedWorkteams
    include ::Iterator(::AWS::SageMaker::ListSubscribedWorkteamsResponse)

    @input : ::AWS::SageMaker::ListSubscribedWorkteamsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListSubscribedWorkteamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscribed_workteams(@input)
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

  class ListTags
    include ::Iterator(::AWS::SageMaker::ListTagsResponse)

    @input : ::AWS::SageMaker::ListTagsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags(@input)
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

  class ListTrainingJobs
    include ::Iterator(::AWS::SageMaker::ListTrainingJobsResponse)

    @input : ::AWS::SageMaker::ListTrainingJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListTrainingJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_training_jobs(@input)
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

  class ListTrainingJobsForHyperParameterTuningJob
    include ::Iterator(::AWS::SageMaker::ListTrainingJobsForHyperParameterTuningJobResponse)

    @input : ::AWS::SageMaker::ListTrainingJobsForHyperParameterTuningJobRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListTrainingJobsForHyperParameterTuningJobRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_training_jobs_for_hyper_parameter_tuning_job(@input)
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

  class ListTrainingPlans
    include ::Iterator(::AWS::SageMaker::ListTrainingPlansResponse)

    @input : ::AWS::SageMaker::ListTrainingPlansRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListTrainingPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_training_plans(@input)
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

  class ListTrainingSessions
    include ::Iterator(::AWS::SageMaker::ListTrainingSessionsResponse)

    @input : ::AWS::SageMaker::ListTrainingSessionsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListTrainingSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_training_sessions(@input)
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

  class ListTransformJobs
    include ::Iterator(::AWS::SageMaker::ListTransformJobsResponse)

    @input : ::AWS::SageMaker::ListTransformJobsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListTransformJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_transform_jobs(@input)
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

  class ListTrialComponents
    include ::Iterator(::AWS::SageMaker::ListTrialComponentsResponse)

    @input : ::AWS::SageMaker::ListTrialComponentsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListTrialComponentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trial_components(@input)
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

  class ListTrials
    include ::Iterator(::AWS::SageMaker::ListTrialsResponse)

    @input : ::AWS::SageMaker::ListTrialsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListTrialsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trials(@input)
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

  class ListUltraServersByReservedCapacity
    include ::Iterator(::AWS::SageMaker::ListUltraServersByReservedCapacityResponse)

    @input : ::AWS::SageMaker::ListUltraServersByReservedCapacityRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListUltraServersByReservedCapacityRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ultra_servers_by_reserved_capacity(@input)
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

  class ListUserProfiles
    include ::Iterator(::AWS::SageMaker::ListUserProfilesResponse)

    @input : ::AWS::SageMaker::ListUserProfilesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListUserProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_user_profiles(@input)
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

  class ListWorkforces
    include ::Iterator(::AWS::SageMaker::ListWorkforcesResponse)

    @input : ::AWS::SageMaker::ListWorkforcesRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListWorkforcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workforces(@input)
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

  class ListWorkteams
    include ::Iterator(::AWS::SageMaker::ListWorkteamsResponse)

    @input : ::AWS::SageMaker::ListWorkteamsRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::ListWorkteamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workteams(@input)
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

  class QueryLineage
    include ::Iterator(::AWS::SageMaker::QueryLineageResponse)

    @input : ::AWS::SageMaker::QueryLineageRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::QueryLineageRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.query_lineage(@input)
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

  class Search
    include ::Iterator(::AWS::SageMaker::SearchResponse)

    @input : ::AWS::SageMaker::SearchRequest

    def initialize(@client : ::AWS::SageMaker::Client, input : ::AWS::SageMaker::SearchRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search(@input)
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

class AWS::SageMaker::CreateHubContentPresignedUrlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::DescribeResourceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::DescribeTrainingPlanExtensionHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::GetCapacityReservationUsageRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListAIBenchmarkJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListAIRecommendationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListAIWorkloadConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListAlgorithmsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListAppImageConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListAppsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListArtifactsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListAutoMLJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListCandidatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListCandidatesForAutoMLJobRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListCapacityReservationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListClusterEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListClusterExtensionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListClusterExtensionVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListClusterNodesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListClusterOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListClusterSchedulerConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListCodeRepositoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListCompilationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListComputeQuotasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListContextsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListDataQualityJobDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListDeviceFleetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListEdgeDeploymentPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListEdgePackagingJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListEndpointConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListExperimentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListFeatureGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListFlowDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListGlobalInferenceGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListHumanTaskUisRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListHyperParameterTuningJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListImageVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListInferenceComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListInferenceExperimentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListInferenceGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListInferenceRecommendationsJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListInferenceRecommendationsJobStepsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListInferenceRoutersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListJobSchemaVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListLabelingJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListLabelingJobsForWorkteamRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListLeaderboardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListLineageGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListMlflowAppsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListMlflowTrackingServersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelBiasJobDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelCardExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelCardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelCardVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelExplainabilityJobDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelMetadataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelMonitorConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelMonitorExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelPackageGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelPackagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelQualityJobDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListMonitoringAlertHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListMonitoringAlertsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListMonitoringExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListMonitoringSchedulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListNotebookInstanceLifecycleConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListNotebookInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListOptimizationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListPartnerAppsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListPipelineExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListPipelineExecutionStepsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListPipelineParametersForExecutionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListPipelinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListPipelineVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListProcessingJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListResourceCatalogsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListSpacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListStageDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListStudioLifecycleConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListSubscribedWorkteamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListTrainingJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListTrainingJobsForHyperParameterTuningJobRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListTrainingPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListTrainingSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListTransformJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListTrialComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListTrialsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListUltraServersByReservedCapacityRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListUserProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListWorkforcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::ListWorkteamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::QueryLineageRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMaker::SearchRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
