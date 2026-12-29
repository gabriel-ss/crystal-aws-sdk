module AWS::Omics::Paginators
  class ListAnnotationImportJobs
    include ::Iterator(::AWS::Omics::ListAnnotationImportJobsResponse)

    @input : ::AWS::Omics::ListAnnotationImportJobsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListAnnotationImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_annotation_import_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAnnotationStores
    include ::Iterator(::AWS::Omics::ListAnnotationStoresResponse)

    @input : ::AWS::Omics::ListAnnotationStoresRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListAnnotationStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_annotation_stores(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAnnotationStoreVersions
    include ::Iterator(::AWS::Omics::ListAnnotationStoreVersionsResponse)

    @input : ::AWS::Omics::ListAnnotationStoreVersionsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListAnnotationStoreVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_annotation_store_versions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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
    include ::Iterator(::AWS::Omics::ListConfigurationsResponse)

    @input : ::AWS::Omics::ListConfigurationsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.starting_token
      output = @client.list_configurations(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.starting_token = next_token
      end
      output
    end
  end

  class ListReferenceStores
    include ::Iterator(::AWS::Omics::ListReferenceStoresResponse)

    @input : ::AWS::Omics::ListReferenceStoresRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListReferenceStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_reference_stores(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListReferenceImportJobs
    include ::Iterator(::AWS::Omics::ListReferenceImportJobsResponse)

    @input : ::AWS::Omics::ListReferenceImportJobsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListReferenceImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_reference_import_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListReferences
    include ::Iterator(::AWS::Omics::ListReferencesResponse)

    @input : ::AWS::Omics::ListReferencesRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListReferencesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_references(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBatch
    include ::Iterator(::AWS::Omics::ListBatchResponse)

    @input : ::AWS::Omics::ListBatchRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListBatchRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.starting_token
      output = @client.list_batch(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.starting_token = next_token
      end
      output
    end
  end

  class ListRunsInBatch
    include ::Iterator(::AWS::Omics::ListRunsInBatchResponse)

    @input : ::AWS::Omics::ListRunsInBatchRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListRunsInBatchRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.starting_token
      output = @client.list_runs_in_batch(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.starting_token = next_token
      end
      output
    end
  end

  class ListRunCaches
    include ::Iterator(::AWS::Omics::ListRunCachesResponse)

    @input : ::AWS::Omics::ListRunCachesRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListRunCachesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.starting_token
      output = @client.list_run_caches(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.starting_token = next_token
      end
      output
    end
  end

  class ListRunGroups
    include ::Iterator(::AWS::Omics::ListRunGroupsResponse)

    @input : ::AWS::Omics::ListRunGroupsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListRunGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.starting_token
      output = @client.list_run_groups(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.starting_token = next_token
      end
      output
    end
  end

  class ListRuns
    include ::Iterator(::AWS::Omics::ListRunsResponse)

    @input : ::AWS::Omics::ListRunsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.starting_token
      output = @client.list_runs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.starting_token = next_token
      end
      output
    end
  end

  class ListRunTasks
    include ::Iterator(::AWS::Omics::ListRunTasksResponse)

    @input : ::AWS::Omics::ListRunTasksRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListRunTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.starting_token
      output = @client.list_run_tasks(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.starting_token = next_token
      end
      output
    end
  end

  class ListSequenceStores
    include ::Iterator(::AWS::Omics::ListSequenceStoresResponse)

    @input : ::AWS::Omics::ListSequenceStoresRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListSequenceStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sequence_stores(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListMultipartReadSetUploads
    include ::Iterator(::AWS::Omics::ListMultipartReadSetUploadsResponse)

    @input : ::AWS::Omics::ListMultipartReadSetUploadsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListMultipartReadSetUploadsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_multipart_read_set_uploads(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListReadSetActivationJobs
    include ::Iterator(::AWS::Omics::ListReadSetActivationJobsResponse)

    @input : ::AWS::Omics::ListReadSetActivationJobsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListReadSetActivationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_read_set_activation_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListReadSetExportJobs
    include ::Iterator(::AWS::Omics::ListReadSetExportJobsResponse)

    @input : ::AWS::Omics::ListReadSetExportJobsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListReadSetExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_read_set_export_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListReadSetImportJobs
    include ::Iterator(::AWS::Omics::ListReadSetImportJobsResponse)

    @input : ::AWS::Omics::ListReadSetImportJobsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListReadSetImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_read_set_import_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListReadSetUploadParts
    include ::Iterator(::AWS::Omics::ListReadSetUploadPartsResponse)

    @input : ::AWS::Omics::ListReadSetUploadPartsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListReadSetUploadPartsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_read_set_upload_parts(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListReadSets
    include ::Iterator(::AWS::Omics::ListReadSetsResponse)

    @input : ::AWS::Omics::ListReadSetsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListReadSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_read_sets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListShares
    include ::Iterator(::AWS::Omics::ListSharesResponse)

    @input : ::AWS::Omics::ListSharesRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListSharesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_shares(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListVariantImportJobs
    include ::Iterator(::AWS::Omics::ListVariantImportJobsResponse)

    @input : ::AWS::Omics::ListVariantImportJobsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListVariantImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_variant_import_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListVariantStores
    include ::Iterator(::AWS::Omics::ListVariantStoresResponse)

    @input : ::AWS::Omics::ListVariantStoresRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListVariantStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_variant_stores(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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
    include ::Iterator(::AWS::Omics::ListWorkflowsResponse)

    @input : ::AWS::Omics::ListWorkflowsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListWorkflowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.starting_token
      output = @client.list_workflows(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.starting_token = next_token
      end
      output
    end
  end

  class ListWorkflowVersions
    include ::Iterator(::AWS::Omics::ListWorkflowVersionsResponse)

    @input : ::AWS::Omics::ListWorkflowVersionsRequest

    def initialize(@client : ::AWS::Omics::Client, input : ::AWS::Omics::ListWorkflowVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.starting_token
      output = @client.list_workflow_versions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.starting_token = next_token
      end
      output
    end
  end
end

class AWS::Omics::ListAnnotationImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListAnnotationStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListAnnotationStoreVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def starting_token=(value : ::String?)
    @starting_token = value
  end
end

class AWS::Omics::ListReferenceStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListReferenceImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListReferencesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListBatchRequest
  # Paginator-only setter for the `inputToken` field.
  def starting_token=(value : ::String?)
    @starting_token = value
  end
end

class AWS::Omics::ListRunsInBatchRequest
  # Paginator-only setter for the `inputToken` field.
  def starting_token=(value : ::String?)
    @starting_token = value
  end
end

class AWS::Omics::ListRunCachesRequest
  # Paginator-only setter for the `inputToken` field.
  def starting_token=(value : ::String?)
    @starting_token = value
  end
end

class AWS::Omics::ListRunGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def starting_token=(value : ::String?)
    @starting_token = value
  end
end

class AWS::Omics::ListRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def starting_token=(value : ::String?)
    @starting_token = value
  end
end

class AWS::Omics::ListRunTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def starting_token=(value : ::String?)
    @starting_token = value
  end
end

class AWS::Omics::ListSequenceStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListMultipartReadSetUploadsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListReadSetActivationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListReadSetExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListReadSetImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListReadSetUploadPartsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListReadSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListSharesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListVariantImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListVariantStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Omics::ListWorkflowsRequest
  # Paginator-only setter for the `inputToken` field.
  def starting_token=(value : ::String?)
    @starting_token = value
  end
end

class AWS::Omics::ListWorkflowVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def starting_token=(value : ::String?)
    @starting_token = value
  end
end
