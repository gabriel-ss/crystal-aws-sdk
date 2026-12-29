module AWS::SageMakerGeospatial::Paginators
  class ListEarthObservationJobs
    include ::Iterator(::AWS::SageMakerGeospatial::ListEarthObservationJobResponse)

    @input : ::AWS::SageMakerGeospatial::ListEarthObservationJobRequest

    def initialize(@client : ::AWS::SageMakerGeospatial::Client, input : ::AWS::SageMakerGeospatial::ListEarthObservationJobRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_earth_observation_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRasterDataCollections
    include ::Iterator(::AWS::SageMakerGeospatial::ListRasterDataCollectionsResponse)

    @input : ::AWS::SageMakerGeospatial::ListRasterDataCollectionsRequest

    def initialize(@client : ::AWS::SageMakerGeospatial::Client, input : ::AWS::SageMakerGeospatial::ListRasterDataCollectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_raster_data_collections(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class SearchRasterDataCollection
    include ::Iterator(::AWS::SageMakerGeospatial::SearchRasterDataCollectionResponse)

    @input : ::AWS::SageMakerGeospatial::SearchRasterDataCollectionRequest

    def initialize(@client : ::AWS::SageMakerGeospatial::Client, input : ::AWS::SageMakerGeospatial::SearchRasterDataCollectionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_raster_data_collection(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListVectorEnrichmentJobs
    include ::Iterator(::AWS::SageMakerGeospatial::ListVectorEnrichmentJobResponse)

    @input : ::AWS::SageMakerGeospatial::ListVectorEnrichmentJobRequest

    def initialize(@client : ::AWS::SageMakerGeospatial::Client, input : ::AWS::SageMakerGeospatial::ListVectorEnrichmentJobRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vector_enrichment_jobs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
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

class AWS::SageMakerGeospatial::ListEarthObservationJobRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMakerGeospatial::ListRasterDataCollectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMakerGeospatial::SearchRasterDataCollectionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SageMakerGeospatial::ListVectorEnrichmentJobRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
