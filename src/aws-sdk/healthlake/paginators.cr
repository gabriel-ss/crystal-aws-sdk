module AWS::HealthLake::Paginators
  class ListDataTransformationJobs
    include ::Iterator(::AWS::HealthLake::ListDataTransformationJobsResponse)

    @input : ::AWS::HealthLake::ListDataTransformationJobsRequest

    def initialize(@client : ::AWS::HealthLake::Client, input : ::AWS::HealthLake::ListDataTransformationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_transformation_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDataTransformationProfiles
    include ::Iterator(::AWS::HealthLake::ListDataTransformationProfilesResponse)

    @input : ::AWS::HealthLake::ListDataTransformationProfilesRequest

    def initialize(@client : ::AWS::HealthLake::Client, input : ::AWS::HealthLake::ListDataTransformationProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_transformation_profiles(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDataTransformationProfileVersions
    include ::Iterator(::AWS::HealthLake::ListDataTransformationProfileVersionsResponse)

    @input : ::AWS::HealthLake::ListDataTransformationProfileVersionsRequest

    def initialize(@client : ::AWS::HealthLake::Client, input : ::AWS::HealthLake::ListDataTransformationProfileVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_transformation_profile_versions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListFHIRDatastores
    include ::Iterator(::AWS::HealthLake::ListFHIRDatastoresResponse)

    @input : ::AWS::HealthLake::ListFHIRDatastoresRequest

    def initialize(@client : ::AWS::HealthLake::Client, input : ::AWS::HealthLake::ListFHIRDatastoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fhir_datastores(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListFHIRExportJobs
    include ::Iterator(::AWS::HealthLake::ListFHIRExportJobsResponse)

    @input : ::AWS::HealthLake::ListFHIRExportJobsRequest

    def initialize(@client : ::AWS::HealthLake::Client, input : ::AWS::HealthLake::ListFHIRExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fhir_export_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListFHIRImportJobs
    include ::Iterator(::AWS::HealthLake::ListFHIRImportJobsResponse)

    @input : ::AWS::HealthLake::ListFHIRImportJobsRequest

    def initialize(@client : ::AWS::HealthLake::Client, input : ::AWS::HealthLake::ListFHIRImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fhir_import_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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

class AWS::HealthLake::ListDataTransformationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::HealthLake::ListDataTransformationProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::HealthLake::ListDataTransformationProfileVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::HealthLake::ListFHIRDatastoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::HealthLake::ListFHIRExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::HealthLake::ListFHIRImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
