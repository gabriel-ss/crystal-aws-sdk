require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SageMakerGeospatial
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "sagemaker-geospatial", sdk_id: "SageMaker Geospatial")
    end

    # Lists the tags attached to the resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SageMakerGeospatial::ListTagsForResourceRequest, ::AWS::SageMakerGeospatial::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # The resource you want to tag.
    rest_operation tag_resource, "TagResource", ::AWS::SageMakerGeospatial::TagResourceRequest, ::AWS::SageMakerGeospatial::TagResourceResponse, "PUT", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # The resource you want to untag.
    rest_operation untag_resource, "UntagResource", ::AWS::SageMakerGeospatial::UntagResourceRequest, ::AWS::SageMakerGeospatial::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Use this operation to create an Earth observation job.
    rest_operation start_earth_observation_job, "StartEarthObservationJob", ::AWS::SageMakerGeospatial::StartEarthObservationJobRequest, ::AWS::SageMakerGeospatial::StartEarthObservationJobResponse, "POST", "/earth-observation-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Get the details for a previously initiated Earth Observation job.
    rest_operation get_earth_observation_job, "GetEarthObservationJob", ::AWS::SageMakerGeospatial::GetEarthObservationJobRequest, ::AWS::SageMakerGeospatial::GetEarthObservationJobResponse, "GET", "/earth-observation-jobs/{Arn}", path_shape: "GetEarthObservationJobInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Use this operation to delete an Earth Observation job.
    rest_operation delete_earth_observation_job, "DeleteEarthObservationJob", ::AWS::SageMakerGeospatial::DeleteEarthObservationJobRequest, ::AWS::SageMakerGeospatial::DeleteEarthObservationJobResponse, "DELETE", "/earth-observation-jobs/{Arn}", path_shape: "DeleteEarthObservationJobInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Use this operation to get a list of the Earth Observation jobs
    # associated with the calling Amazon Web Services account.
    rest_operation list_earth_observation_jobs, "ListEarthObservationJobs", ::AWS::SageMakerGeospatial::ListEarthObservationJobRequest, ::AWS::SageMakerGeospatial::ListEarthObservationJobResponse, "POST", "/list-earth-observation-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Use this operation to export results of an Earth Observation job and
    # optionally source images used as input to the EOJ to an Amazon S3
    # location.
    rest_operation export_earth_observation_job, "ExportEarthObservationJob", ::AWS::SageMakerGeospatial::ExportEarthObservationJobRequest, ::AWS::SageMakerGeospatial::ExportEarthObservationJobResponse, "POST", "/export-earth-observation-job",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets a web mercator tile for the given Earth Observation job.
    def get_tile(input : GetTileRequest, &__user_block : GetTileResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/tile/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.z, "GetTileInput", "z"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.x, "GetTileInput", "x"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.y, "GetTileInput", "y")))}.join("")
      headers = input.make_headers
      body = nil
      stream_exec("GET", path, "GetTile", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::SageMakerGeospatial::Client::EndpointParams.new, static_endpoint_params: ::AWS::SageMakerGeospatial::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(GetTileResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_tile, ::AWS::SageMakerGeospatial::GetTileRequest, ::AWS::SageMakerGeospatial::GetTileResponse)

    def get_tile(input : GetTileRequest) : GetTileResponse
      input.validate! if @config.validate_input?
      path = {"/tile/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.z, "GetTileInput", "z"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.x, "GetTileInput", "x"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.y, "GetTileInput", "y")))}.join("")
      headers = input.make_headers
      body = nil
      __captured : GetTileResponse? = nil
      stream_exec("GET", path, "GetTile", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::SageMakerGeospatial::Client::EndpointParams.new, static_endpoint_params: ::AWS::SageMakerGeospatial::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = GetTileResponse.from_streaming_response(__response)
          if __body = __resp.binary_file
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.binary_file = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:get_tile, ::AWS::SageMakerGeospatial::GetTileRequest, ::AWS::SageMakerGeospatial::GetTileResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_tile_request_parts(input : GetTileRequest) : ::AWS::PreparedRequest(::AWS::SageMakerGeospatial::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/tile/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.z, "GetTileInput", "z"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.x, "GetTileInput", "x"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.y, "GetTileInput", "y")))}.join("")
      ::AWS::PreparedRequest(::AWS::SageMakerGeospatial::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetTile",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::SageMakerGeospatial::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Use this operation to stop an existing earth observation job.
    rest_operation stop_earth_observation_job, "StopEarthObservationJob", ::AWS::SageMakerGeospatial::StopEarthObservationJobRequest, ::AWS::SageMakerGeospatial::StopEarthObservationJobResponse, "POST", "/earth-observation-jobs/stop",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Use this operation to get details of a specific raster data
    # collection.
    rest_operation get_raster_data_collection, "GetRasterDataCollection", ::AWS::SageMakerGeospatial::GetRasterDataCollectionRequest, ::AWS::SageMakerGeospatial::GetRasterDataCollectionResponse, "GET", "/raster-data-collection/{Arn}", path_shape: "GetRasterDataCollectionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Use this operation to get raster data collections.
    rest_operation list_raster_data_collections, "ListRasterDataCollections", ::AWS::SageMakerGeospatial::ListRasterDataCollectionsRequest, ::AWS::SageMakerGeospatial::ListRasterDataCollectionsResponse, "GET", "/raster-data-collections",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Allows you run image query on a specific raster data collection to get
    # a list of the satellite imagery matching the selected filters.
    rest_operation search_raster_data_collection, "SearchRasterDataCollection", ::AWS::SageMakerGeospatial::SearchRasterDataCollectionRequest, ::AWS::SageMakerGeospatial::SearchRasterDataCollectionResponse, "POST", "/search-raster-data-collection",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a Vector Enrichment job for the supplied job type. Currently,
    # there are two supported job types: reverse geocoding and map matching.
    rest_operation start_vector_enrichment_job, "StartVectorEnrichmentJob", ::AWS::SageMakerGeospatial::StartVectorEnrichmentJobRequest, ::AWS::SageMakerGeospatial::StartVectorEnrichmentJobResponse, "POST", "/vector-enrichment-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves details of a Vector Enrichment Job for a given job Amazon
    # Resource Name (ARN).
    rest_operation get_vector_enrichment_job, "GetVectorEnrichmentJob", ::AWS::SageMakerGeospatial::GetVectorEnrichmentJobRequest, ::AWS::SageMakerGeospatial::GetVectorEnrichmentJobResponse, "GET", "/vector-enrichment-jobs/{Arn}", path_shape: "GetVectorEnrichmentJobInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Use this operation to delete a Vector Enrichment job.
    rest_operation delete_vector_enrichment_job, "DeleteVectorEnrichmentJob", ::AWS::SageMakerGeospatial::DeleteVectorEnrichmentJobRequest, ::AWS::SageMakerGeospatial::DeleteVectorEnrichmentJobResponse, "DELETE", "/vector-enrichment-jobs/{Arn}", path_shape: "DeleteVectorEnrichmentJobInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of vector enrichment jobs.
    rest_operation list_vector_enrichment_jobs, "ListVectorEnrichmentJobs", ::AWS::SageMakerGeospatial::ListVectorEnrichmentJobRequest, ::AWS::SageMakerGeospatial::ListVectorEnrichmentJobResponse, "POST", "/list-vector-enrichment-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Use this operation to copy results of a Vector Enrichment job to an
    # Amazon S3 location.
    rest_operation export_vector_enrichment_job, "ExportVectorEnrichmentJob", ::AWS::SageMakerGeospatial::ExportVectorEnrichmentJobRequest, ::AWS::SageMakerGeospatial::ExportVectorEnrichmentJobResponse, "POST", "/export-vector-enrichment-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Stops the Vector Enrichment job for a given job ARN.
    rest_operation stop_vector_enrichment_job, "StopVectorEnrichmentJob", ::AWS::SageMakerGeospatial::StopVectorEnrichmentJobRequest, ::AWS::SageMakerGeospatial::StopVectorEnrichmentJobResponse, "POST", "/vector-enrichment-jobs/stop",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_earth_observation_jobs_pages(input : ListEarthObservationJobRequest) : ::Iterator(ListEarthObservationJobResponse)
      Paginators::ListEarthObservationJobs.new(self, input)
    end

    define_kwargs_overload(:list_earth_observation_jobs_pages, ListEarthObservationJobRequest, ::Iterator(ListEarthObservationJobResponse))

    def list_earth_observation_jobs_each_item(input : ListEarthObservationJobRequest) : ::Iterator(ListEarthObservationJobOutputConfig)
      list_earth_observation_jobs_pages(input).flat_map do |page|
        page.earth_observation_job_summaries || ::Array(ListEarthObservationJobOutputConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_earth_observation_jobs_each_item, ListEarthObservationJobRequest, ::Iterator(ListEarthObservationJobOutputConfig))

    def list_raster_data_collections_pages(input : ListRasterDataCollectionsRequest) : ::Iterator(ListRasterDataCollectionsResponse)
      Paginators::ListRasterDataCollections.new(self, input)
    end

    define_kwargs_overload(:list_raster_data_collections_pages, ListRasterDataCollectionsRequest, ::Iterator(ListRasterDataCollectionsResponse))

    def list_raster_data_collections_each_item(input : ListRasterDataCollectionsRequest) : ::Iterator(RasterDataCollectionMetadata)
      list_raster_data_collections_pages(input).flat_map do |page|
        page.raster_data_collection_summaries || ::Array(RasterDataCollectionMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_raster_data_collections_each_item, ListRasterDataCollectionsRequest, ::Iterator(RasterDataCollectionMetadata))

    def search_raster_data_collection_pages(input : SearchRasterDataCollectionRequest) : ::Iterator(SearchRasterDataCollectionResponse)
      Paginators::SearchRasterDataCollection.new(self, input)
    end

    define_kwargs_overload(:search_raster_data_collection_pages, SearchRasterDataCollectionRequest, ::Iterator(SearchRasterDataCollectionResponse))

    def search_raster_data_collection_each_item(input : SearchRasterDataCollectionRequest) : ::Iterator(ItemSource)
      search_raster_data_collection_pages(input).flat_map do |page|
        page.items || ::Array(ItemSource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_raster_data_collection_each_item, SearchRasterDataCollectionRequest, ::Iterator(ItemSource))

    def list_vector_enrichment_jobs_pages(input : ListVectorEnrichmentJobRequest) : ::Iterator(ListVectorEnrichmentJobResponse)
      Paginators::ListVectorEnrichmentJobs.new(self, input)
    end

    define_kwargs_overload(:list_vector_enrichment_jobs_pages, ListVectorEnrichmentJobRequest, ::Iterator(ListVectorEnrichmentJobResponse))

    def list_vector_enrichment_jobs_each_item(input : ListVectorEnrichmentJobRequest) : ::Iterator(ListVectorEnrichmentJobOutputConfig)
      list_vector_enrichment_jobs_pages(input).flat_map do |page|
        page.vector_enrichment_job_summaries || ::Array(ListVectorEnrichmentJobOutputConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vector_enrichment_jobs_each_item, ListVectorEnrichmentJobRequest, ::Iterator(ListVectorEnrichmentJobOutputConfig))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :start_earth_observation_job, input: StartEarthObservationJobRequest, output: StartEarthObservationJobResponse, kind: :request},
      {name: :get_earth_observation_job, input: GetEarthObservationJobRequest, output: GetEarthObservationJobResponse, kind: :request},
      {name: :delete_earth_observation_job, input: DeleteEarthObservationJobRequest, output: DeleteEarthObservationJobResponse, kind: :request},
      {name: :list_earth_observation_jobs, input: ListEarthObservationJobRequest, output: ListEarthObservationJobResponse, kind: :request},
      {name: :export_earth_observation_job, input: ExportEarthObservationJobRequest, output: ExportEarthObservationJobResponse, kind: :request},
      {name: :get_tile, input: GetTileRequest, output: GetTileResponse, kind: :streaming},
      {name: :stop_earth_observation_job, input: StopEarthObservationJobRequest, output: StopEarthObservationJobResponse, kind: :request},
      {name: :get_raster_data_collection, input: GetRasterDataCollectionRequest, output: GetRasterDataCollectionResponse, kind: :request},
      {name: :list_raster_data_collections, input: ListRasterDataCollectionsRequest, output: ListRasterDataCollectionsResponse, kind: :request},
      {name: :search_raster_data_collection, input: SearchRasterDataCollectionRequest, output: SearchRasterDataCollectionResponse, kind: :request},
      {name: :start_vector_enrichment_job, input: StartVectorEnrichmentJobRequest, output: StartVectorEnrichmentJobResponse, kind: :request},
      {name: :get_vector_enrichment_job, input: GetVectorEnrichmentJobRequest, output: GetVectorEnrichmentJobResponse, kind: :request},
      {name: :delete_vector_enrichment_job, input: DeleteVectorEnrichmentJobRequest, output: DeleteVectorEnrichmentJobResponse, kind: :request},
      {name: :list_vector_enrichment_jobs, input: ListVectorEnrichmentJobRequest, output: ListVectorEnrichmentJobResponse, kind: :request},
      {name: :export_vector_enrichment_job, input: ExportVectorEnrichmentJobRequest, output: ExportVectorEnrichmentJobResponse, kind: :request},
      {name: :stop_vector_enrichment_job, input: StopVectorEnrichmentJobRequest, output: StopVectorEnrichmentJobResponse, kind: :request},
    }
  end
end
