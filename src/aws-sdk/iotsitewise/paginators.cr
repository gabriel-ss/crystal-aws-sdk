module AWS::IoTSiteWise::Paginators
  class BatchGetAssetPropertyAggregates
    include ::Iterator(::AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesResponse)

    @input : ::AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.batch_get_asset_property_aggregates(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class BatchGetAssetPropertyValue
    include ::Iterator(::AWS::IoTSiteWise::BatchGetAssetPropertyValueResponse)

    @input : ::AWS::IoTSiteWise::BatchGetAssetPropertyValueRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::BatchGetAssetPropertyValueRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.batch_get_asset_property_value(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class BatchGetAssetPropertyValueHistory
    include ::Iterator(::AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryResponse)

    @input : ::AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.batch_get_asset_property_value_history(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribePipelineExecution
    include ::Iterator(::AWS::IoTSiteWise::DescribePipelineExecutionResponse)

    @input : ::AWS::IoTSiteWise::DescribePipelineExecutionRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::DescribePipelineExecutionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_pipeline_execution(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ExecuteQuery
    include ::Iterator(::AWS::IoTSiteWise::ExecuteQueryResponse)

    @input : ::AWS::IoTSiteWise::ExecuteQueryRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ExecuteQueryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.execute_query(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetAssetPropertyAggregates
    include ::Iterator(::AWS::IoTSiteWise::GetAssetPropertyAggregatesResponse)

    @input : ::AWS::IoTSiteWise::GetAssetPropertyAggregatesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::GetAssetPropertyAggregatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_asset_property_aggregates(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetAssetPropertyValueHistory
    include ::Iterator(::AWS::IoTSiteWise::GetAssetPropertyValueHistoryResponse)

    @input : ::AWS::IoTSiteWise::GetAssetPropertyValueHistoryRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::GetAssetPropertyValueHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_asset_property_value_history(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetInterpolatedAssetPropertyValues
    include ::Iterator(::AWS::IoTSiteWise::GetInterpolatedAssetPropertyValuesResponse)

    @input : ::AWS::IoTSiteWise::GetInterpolatedAssetPropertyValuesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::GetInterpolatedAssetPropertyValuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_interpolated_asset_property_values(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetQueryResults
    include ::Iterator(::AWS::IoTSiteWise::GetQueryResultsResponse)

    @input : ::AWS::IoTSiteWise::GetQueryResultsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::GetQueryResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_query_results(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class GetSearchResults
    include ::Iterator(::AWS::IoTSiteWise::GetSearchResultsResponse)

    @input : ::AWS::IoTSiteWise::GetSearchResultsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::GetSearchResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_search_results(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAccessPolicies
    include ::Iterator(::AWS::IoTSiteWise::ListAccessPoliciesResponse)

    @input : ::AWS::IoTSiteWise::ListAccessPoliciesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListAccessPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_policies(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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
    include ::Iterator(::AWS::IoTSiteWise::ListActionsResponse)

    @input : ::AWS::IoTSiteWise::ListActionsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListActionsRequest)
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

  class ListApplications
    include ::Iterator(::AWS::IoTSiteWise::ListApplicationsResponse)

    @input : ::AWS::IoTSiteWise::ListApplicationsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListApplicationsRequest)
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

  class ListAssetModelCompositeModels
    include ::Iterator(::AWS::IoTSiteWise::ListAssetModelCompositeModelsResponse)

    @input : ::AWS::IoTSiteWise::ListAssetModelCompositeModelsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListAssetModelCompositeModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_model_composite_models(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAssetModelProperties
    include ::Iterator(::AWS::IoTSiteWise::ListAssetModelPropertiesResponse)

    @input : ::AWS::IoTSiteWise::ListAssetModelPropertiesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListAssetModelPropertiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_model_properties(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAssetModels
    include ::Iterator(::AWS::IoTSiteWise::ListAssetModelsResponse)

    @input : ::AWS::IoTSiteWise::ListAssetModelsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListAssetModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_models(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAssetProperties
    include ::Iterator(::AWS::IoTSiteWise::ListAssetPropertiesResponse)

    @input : ::AWS::IoTSiteWise::ListAssetPropertiesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListAssetPropertiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_properties(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAssetRelationships
    include ::Iterator(::AWS::IoTSiteWise::ListAssetRelationshipsResponse)

    @input : ::AWS::IoTSiteWise::ListAssetRelationshipsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListAssetRelationshipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_relationships(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAssets
    include ::Iterator(::AWS::IoTSiteWise::ListAssetsResponse)

    @input : ::AWS::IoTSiteWise::ListAssetsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAssociatedAssets
    include ::Iterator(::AWS::IoTSiteWise::ListAssociatedAssetsResponse)

    @input : ::AWS::IoTSiteWise::ListAssociatedAssetsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListAssociatedAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associated_assets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBulkImportJobs
    include ::Iterator(::AWS::IoTSiteWise::ListBulkImportJobsResponse)

    @input : ::AWS::IoTSiteWise::ListBulkImportJobsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListBulkImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bulk_import_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListCompositionRelationships
    include ::Iterator(::AWS::IoTSiteWise::ListCompositionRelationshipsResponse)

    @input : ::AWS::IoTSiteWise::ListCompositionRelationshipsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListCompositionRelationshipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_composition_relationships(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListComputationModelDataBindingUsages
    include ::Iterator(::AWS::IoTSiteWise::ListComputationModelDataBindingUsagesResponse)

    @input : ::AWS::IoTSiteWise::ListComputationModelDataBindingUsagesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListComputationModelDataBindingUsagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_computation_model_data_binding_usages(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListComputationModelResolveToResources
    include ::Iterator(::AWS::IoTSiteWise::ListComputationModelResolveToResourcesResponse)

    @input : ::AWS::IoTSiteWise::ListComputationModelResolveToResourcesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListComputationModelResolveToResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_computation_model_resolve_to_resources(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListComputationModels
    include ::Iterator(::AWS::IoTSiteWise::ListComputationModelsResponse)

    @input : ::AWS::IoTSiteWise::ListComputationModelsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListComputationModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_computation_models(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDashboards
    include ::Iterator(::AWS::IoTSiteWise::ListDashboardsResponse)

    @input : ::AWS::IoTSiteWise::ListDashboardsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListDashboardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dashboards(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDatasetDataSegmentRelationships
    include ::Iterator(::AWS::IoTSiteWise::ListDatasetDataSegmentRelationshipsResponse)

    @input : ::AWS::IoTSiteWise::ListDatasetDataSegmentRelationshipsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListDatasetDataSegmentRelationshipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_data_segment_relationships(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDatasetDataSegments
    include ::Iterator(::AWS::IoTSiteWise::ListDatasetDataSegmentsResponse)

    @input : ::AWS::IoTSiteWise::ListDatasetDataSegmentsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListDatasetDataSegmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_data_segments(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDatasetExportJobs
    include ::Iterator(::AWS::IoTSiteWise::ListDatasetExportJobsResponse)

    @input : ::AWS::IoTSiteWise::ListDatasetExportJobsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListDatasetExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_export_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDatasets
    include ::Iterator(::AWS::IoTSiteWise::ListDatasetsResponse)

    @input : ::AWS::IoTSiteWise::ListDatasetsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListDatasetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_datasets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListEnrichmentJobs
    include ::Iterator(::AWS::IoTSiteWise::ListEnrichmentJobsResponse)

    @input : ::AWS::IoTSiteWise::ListEnrichmentJobsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListEnrichmentJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_enrichment_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListExecutions
    include ::Iterator(::AWS::IoTSiteWise::ListExecutionsResponse)

    @input : ::AWS::IoTSiteWise::ListExecutionsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_executions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListGateways
    include ::Iterator(::AWS::IoTSiteWise::ListGatewaysResponse)

    @input : ::AWS::IoTSiteWise::ListGatewaysRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateways(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListInterfaceRelationships
    include ::Iterator(::AWS::IoTSiteWise::ListInterfaceRelationshipsResponse)

    @input : ::AWS::IoTSiteWise::ListInterfaceRelationshipsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListInterfaceRelationshipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_interface_relationships(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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
    include ::Iterator(::AWS::IoTSiteWise::ListPipelineExecutionsResponse)

    @input : ::AWS::IoTSiteWise::ListPipelineExecutionsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListPipelineExecutionsRequest)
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

  class ListPipelines
    include ::Iterator(::AWS::IoTSiteWise::ListPipelinesResponse)

    @input : ::AWS::IoTSiteWise::ListPipelinesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListPipelinesRequest)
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

  class ListPortals
    include ::Iterator(::AWS::IoTSiteWise::ListPortalsResponse)

    @input : ::AWS::IoTSiteWise::ListPortalsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListPortalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_portals(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListProjectAssets
    include ::Iterator(::AWS::IoTSiteWise::ListProjectAssetsResponse)

    @input : ::AWS::IoTSiteWise::ListProjectAssetsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListProjectAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_project_assets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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
    include ::Iterator(::AWS::IoTSiteWise::ListProjectsResponse)

    @input : ::AWS::IoTSiteWise::ListProjectsRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListProjectsRequest)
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

  class ListQueries
    include ::Iterator(::AWS::IoTSiteWise::ListQueriesResponse)

    @input : ::AWS::IoTSiteWise::ListQueriesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListQueriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queries(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListSearches
    include ::Iterator(::AWS::IoTSiteWise::ListSearchesResponse)

    @input : ::AWS::IoTSiteWise::ListSearchesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListSearchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_searches(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListTasks
    include ::Iterator(::AWS::IoTSiteWise::ListTasksResponse)

    @input : ::AWS::IoTSiteWise::ListTasksRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tasks(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListTimeSeries
    include ::Iterator(::AWS::IoTSiteWise::ListTimeSeriesResponse)

    @input : ::AWS::IoTSiteWise::ListTimeSeriesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListTimeSeriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_time_series(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListWorkspaces
    include ::Iterator(::AWS::IoTSiteWise::ListWorkspacesResponse)

    @input : ::AWS::IoTSiteWise::ListWorkspacesRequest

    def initialize(@client : ::AWS::IoTSiteWise::Client, input : ::AWS::IoTSiteWise::ListWorkspacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workspaces(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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

class AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::BatchGetAssetPropertyValueRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::DescribePipelineExecutionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ExecuteQueryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::GetAssetPropertyAggregatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::GetAssetPropertyValueHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::GetInterpolatedAssetPropertyValuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::GetQueryResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::GetSearchResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListAccessPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListAssetModelCompositeModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListAssetModelPropertiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListAssetModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListAssetPropertiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListAssetRelationshipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListAssociatedAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListBulkImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListCompositionRelationshipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListComputationModelDataBindingUsagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListComputationModelResolveToResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListComputationModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListDashboardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListDatasetDataSegmentRelationshipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListDatasetDataSegmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListDatasetExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListDatasetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListEnrichmentJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListInterfaceRelationshipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListPipelineExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListPipelinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListPortalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListProjectAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListQueriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListSearchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListTimeSeriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTSiteWise::ListWorkspacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
