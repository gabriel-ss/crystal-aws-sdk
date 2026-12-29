module AWS::MedicalImaging::Paginators
  class ListDICOMImportJobs
    include ::Iterator(::AWS::MedicalImaging::ListDICOMImportJobsResponse)

    @input : ::AWS::MedicalImaging::ListDICOMImportJobsRequest

    def initialize(@client : ::AWS::MedicalImaging::Client, input : ::AWS::MedicalImaging::ListDICOMImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dicom_import_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListImageSetVersions
    include ::Iterator(::AWS::MedicalImaging::ListImageSetVersionsResponse)

    @input : ::AWS::MedicalImaging::ListImageSetVersionsRequest

    def initialize(@client : ::AWS::MedicalImaging::Client, input : ::AWS::MedicalImaging::ListImageSetVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_image_set_versions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class SearchImageSets
    include ::Iterator(::AWS::MedicalImaging::SearchImageSetsResponse)

    @input : ::AWS::MedicalImaging::SearchImageSetsRequest

    def initialize(@client : ::AWS::MedicalImaging::Client, input : ::AWS::MedicalImaging::SearchImageSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_image_sets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDatastores
    include ::Iterator(::AWS::MedicalImaging::ListDatastoresResponse)

    @input : ::AWS::MedicalImaging::ListDatastoresRequest

    def initialize(@client : ::AWS::MedicalImaging::Client, input : ::AWS::MedicalImaging::ListDatastoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_datastores(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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

class AWS::MedicalImaging::ListDICOMImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MedicalImaging::ListImageSetVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MedicalImaging::SearchImageSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MedicalImaging::ListDatastoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
