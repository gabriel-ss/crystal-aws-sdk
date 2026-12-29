module AWS::Mgn::Paginators
  class ListImportFileEnrichments
    include ::Iterator(::AWS::Mgn::ListImportFileEnrichmentsResponse)

    @input : ::AWS::Mgn::ListImportFileEnrichmentsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListImportFileEnrichmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_import_file_enrichments(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListManagedAccounts
    include ::Iterator(::AWS::Mgn::ListManagedAccountsResponse)

    @input : ::AWS::Mgn::ListManagedAccountsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListManagedAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_accounts(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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
    include ::Iterator(::AWS::Mgn::ListApplicationsResponse)

    @input : ::AWS::Mgn::ListApplicationsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListApplicationsRequest)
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

  class ListConnectors
    include ::Iterator(::AWS::Mgn::ListConnectorsResponse)

    @input : ::AWS::Mgn::ListConnectorsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connectors(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListExports
    include ::Iterator(::AWS::Mgn::ListExportsResponse)

    @input : ::AWS::Mgn::ListExportsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListExportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_exports(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListExportErrors
    include ::Iterator(::AWS::Mgn::ListExportErrorsResponse)

    @input : ::AWS::Mgn::ListExportErrorsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListExportErrorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_export_errors(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListImports
    include ::Iterator(::AWS::Mgn::ListImportsResponse)

    @input : ::AWS::Mgn::ListImportsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListImportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_imports(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListImportErrors
    include ::Iterator(::AWS::Mgn::ListImportErrorsResponse)

    @input : ::AWS::Mgn::ListImportErrorsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListImportErrorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_import_errors(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeJobs
    include ::Iterator(::AWS::Mgn::DescribeJobsResponse)

    @input : ::AWS::Mgn::DescribeJobsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::DescribeJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeJobLogItems
    include ::Iterator(::AWS::Mgn::DescribeJobLogItemsResponse)

    @input : ::AWS::Mgn::DescribeJobLogItemsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::DescribeJobLogItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_job_log_items(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeLaunchConfigurationTemplates
    include ::Iterator(::AWS::Mgn::DescribeLaunchConfigurationTemplatesResponse)

    @input : ::AWS::Mgn::DescribeLaunchConfigurationTemplatesRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::DescribeLaunchConfigurationTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_launch_configuration_templates(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListTemplateActions
    include ::Iterator(::AWS::Mgn::ListTemplateActionsResponse)

    @input : ::AWS::Mgn::ListTemplateActionsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListTemplateActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_template_actions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationDefinitions
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationDefinitionsResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationDefinitionsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_definitions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationAnalyses
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationAnalysesResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationAnalysesRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationAnalysesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_analyses(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationAnalysisResults
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationAnalysisResultsResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationAnalysisResultsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationAnalysisResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_analysis_results(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationCodeGenerations
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationCodeGenerationsResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationCodeGenerationsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationCodeGenerationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_code_generations(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationCodeGenerationSegments
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationCodeGenerationSegmentsResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationCodeGenerationSegmentsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationCodeGenerationSegmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_code_generation_segments(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationDeployedStacks
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationDeployedStacksResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationDeployedStacksRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationDeployedStacksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_deployed_stacks(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationDeployments
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationDeployerJobResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationDeploymentsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationDeploymentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_deployments(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationExecutions
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationExecutionsResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationExecutionsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_executions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationInsights
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationInsightsResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationInsightsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationInsightsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_insights(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationMapperSegmentConstructs
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationMapperSegmentConstructsResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationMapperSegmentConstructsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationMapperSegmentConstructsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_mapper_segment_constructs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationMapperSegments
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationMapperSegmentsResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationMapperSegmentsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationMapperSegmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_mapper_segments(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationMappings
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationMappingsResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationMappingsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationMappingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_mappings(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListNetworkMigrationMappingUpdates
    include ::Iterator(::AWS::Mgn::ListNetworkMigrationMappingUpdatesResponse)

    @input : ::AWS::Mgn::ListNetworkMigrationMappingUpdatesRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListNetworkMigrationMappingUpdatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_migration_mapping_updates(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRemoteSourceActionJobs
    include ::Iterator(::AWS::Mgn::ListRemoteSourceActionJobsResponse)

    @input : ::AWS::Mgn::ListRemoteSourceActionJobsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListRemoteSourceActionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_remote_source_action_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRemoteSourceActionInvocations
    include ::Iterator(::AWS::Mgn::ListRemoteSourceActionInvocationsResponse)

    @input : ::AWS::Mgn::ListRemoteSourceActionInvocationsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListRemoteSourceActionInvocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_remote_source_action_invocations(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRemoteSourceActions
    include ::Iterator(::AWS::Mgn::ListRemoteSourceActionsResponse)

    @input : ::AWS::Mgn::ListRemoteSourceActionsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListRemoteSourceActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_remote_source_actions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeReplicationConfigurationTemplates
    include ::Iterator(::AWS::Mgn::DescribeReplicationConfigurationTemplatesResponse)

    @input : ::AWS::Mgn::DescribeReplicationConfigurationTemplatesRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::DescribeReplicationConfigurationTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_replication_configuration_templates(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeSourceServers
    include ::Iterator(::AWS::Mgn::DescribeSourceServersResponse)

    @input : ::AWS::Mgn::DescribeSourceServersRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::DescribeSourceServersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_source_servers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRemoteSourceActionInvocationResults
    include ::Iterator(::AWS::Mgn::ListRemoteSourceActionInvocationResultsResponse)

    @input : ::AWS::Mgn::ListRemoteSourceActionInvocationResultsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListRemoteSourceActionInvocationResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_remote_source_action_invocation_results(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListSourceServerActions
    include ::Iterator(::AWS::Mgn::ListSourceServerActionsResponse)

    @input : ::AWS::Mgn::ListSourceServerActionsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListSourceServerActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_source_server_actions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeVcenterClients
    include ::Iterator(::AWS::Mgn::DescribeVcenterClientsResponse)

    @input : ::AWS::Mgn::DescribeVcenterClientsRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::DescribeVcenterClientsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_vcenter_clients(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListWaves
    include ::Iterator(::AWS::Mgn::ListWavesResponse)

    @input : ::AWS::Mgn::ListWavesRequest

    def initialize(@client : ::AWS::Mgn::Client, input : ::AWS::Mgn::ListWavesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_waves(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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

class AWS::Mgn::ListImportFileEnrichmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListManagedAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListExportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListExportErrorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListImportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListImportErrorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::DescribeJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::DescribeJobLogItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::DescribeLaunchConfigurationTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListTemplateActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationAnalysesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationAnalysisResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationCodeGenerationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationCodeGenerationSegmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationDeployedStacksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationInsightsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationMapperSegmentConstructsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationMapperSegmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationMappingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListNetworkMigrationMappingUpdatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListRemoteSourceActionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListRemoteSourceActionInvocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListRemoteSourceActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::DescribeReplicationConfigurationTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::DescribeSourceServersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListRemoteSourceActionInvocationResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListSourceServerActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::DescribeVcenterClientsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Mgn::ListWavesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
