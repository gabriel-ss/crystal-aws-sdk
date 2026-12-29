module AWS::Personalize::Paginators
  class ListBatchInferenceJobs
    include ::Iterator(::AWS::Personalize::ListBatchInferenceJobsResponse)

    @input : ::AWS::Personalize::ListBatchInferenceJobsRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListBatchInferenceJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_batch_inference_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBatchSegmentJobs
    include ::Iterator(::AWS::Personalize::ListBatchSegmentJobsResponse)

    @input : ::AWS::Personalize::ListBatchSegmentJobsRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListBatchSegmentJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_batch_segment_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListCampaigns
    include ::Iterator(::AWS::Personalize::ListCampaignsResponse)

    @input : ::AWS::Personalize::ListCampaignsRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListCampaignsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_campaigns(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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
    include ::Iterator(::AWS::Personalize::ListDatasetExportJobsResponse)

    @input : ::AWS::Personalize::ListDatasetExportJobsRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListDatasetExportJobsRequest)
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

  class ListDatasetGroups
    include ::Iterator(::AWS::Personalize::ListDatasetGroupsResponse)

    @input : ::AWS::Personalize::ListDatasetGroupsRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListDatasetGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_groups(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDatasetImportJobs
    include ::Iterator(::AWS::Personalize::ListDatasetImportJobsResponse)

    @input : ::AWS::Personalize::ListDatasetImportJobsRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListDatasetImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_import_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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
    include ::Iterator(::AWS::Personalize::ListDatasetsResponse)

    @input : ::AWS::Personalize::ListDatasetsRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListDatasetsRequest)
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

  class ListEventTrackers
    include ::Iterator(::AWS::Personalize::ListEventTrackersResponse)

    @input : ::AWS::Personalize::ListEventTrackersRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListEventTrackersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_trackers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListFilters
    include ::Iterator(::AWS::Personalize::ListFiltersResponse)

    @input : ::AWS::Personalize::ListFiltersRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListFiltersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_filters(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListMetricAttributionMetrics
    include ::Iterator(::AWS::Personalize::ListMetricAttributionMetricsResponse)

    @input : ::AWS::Personalize::ListMetricAttributionMetricsRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListMetricAttributionMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_metric_attribution_metrics(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListMetricAttributions
    include ::Iterator(::AWS::Personalize::ListMetricAttributionsResponse)

    @input : ::AWS::Personalize::ListMetricAttributionsRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListMetricAttributionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_metric_attributions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRecipes
    include ::Iterator(::AWS::Personalize::ListRecipesResponse)

    @input : ::AWS::Personalize::ListRecipesRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListRecipesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recipes(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRecommenders
    include ::Iterator(::AWS::Personalize::ListRecommendersResponse)

    @input : ::AWS::Personalize::ListRecommendersRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListRecommendersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommenders(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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
    include ::Iterator(::AWS::Personalize::ListSchemasResponse)

    @input : ::AWS::Personalize::ListSchemasRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListSchemasRequest)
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

  class ListSolutions
    include ::Iterator(::AWS::Personalize::ListSolutionsResponse)

    @input : ::AWS::Personalize::ListSolutionsRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListSolutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_solutions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListSolutionVersions
    include ::Iterator(::AWS::Personalize::ListSolutionVersionsResponse)

    @input : ::AWS::Personalize::ListSolutionVersionsRequest

    def initialize(@client : ::AWS::Personalize::Client, input : ::AWS::Personalize::ListSolutionVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_solution_versions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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

class AWS::Personalize::ListBatchInferenceJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListBatchSegmentJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListCampaignsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListDatasetExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListDatasetGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListDatasetImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListDatasetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListEventTrackersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListFiltersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListMetricAttributionMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListMetricAttributionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListRecipesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListRecommendersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListSchemasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListSolutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Personalize::ListSolutionVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
