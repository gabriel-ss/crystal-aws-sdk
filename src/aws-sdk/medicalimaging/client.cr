require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MedicalImaging
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("medical-imaging", config, sdk_id: "Medical Imaging")
    end

    # Copy an image set.
    rest_operation copy_image_set, "CopyImageSet", ::AWS::MedicalImaging::CopyImageSetRequest, ::AWS::MedicalImaging::CopyImageSetResponse, "POST", "/datastore/{datastoreId}/imageSet/{sourceImageSetId}/copyImageSet", path_shape: "CopyImageSetRequest",
      body: (input.copy_image_set_information.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "runtime-"

    # Delete an image set.
    rest_operation delete_image_set, "DeleteImageSet", ::AWS::MedicalImaging::DeleteImageSetRequest, ::AWS::MedicalImaging::DeleteImageSetResponse, "POST", "/datastore/{datastoreId}/imageSet/{imageSetId}/deleteImageSet", path_shape: "DeleteImageSetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "runtime-"

    # Get the import job properties to learn more about the job or job
    # progress.
    #
    # **Note:**
    #
    # The `jobStatus` refers to the execution of the import job. Therefore,
    # an import job can return a `jobStatus` as `COMPLETED` even if
    # validation issues are discovered during the import process. If a
    # `jobStatus` returns as `COMPLETED`, we still recommend you review the
    # output manifests written to S3, as they provide details on the success
    # or failure of individual P10 object imports.
    rest_operation get_dicom_import_job, "GetDICOMImportJob", ::AWS::MedicalImaging::GetDICOMImportJobRequest, ::AWS::MedicalImaging::GetDICOMImportJobResponse, "GET", "/getDICOMImportJob/datastore/{datastoreId}/job/{jobId}", path_shape: "GetDICOMImportJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Get an image frame (pixel data) for an image set.
    def get_image_frame(input : GetImageFrameRequest, &__user_block : GetImageFrameResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/datastore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.datastore_id, "GetImageFrameRequest", "datastore_id"))), "/imageSet/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.image_set_id, "GetImageFrameRequest", "image_set_id"))), "/getImageFrame"}.join("")
      headers = input.make_headers
      body = (input.image_frame_information.try(&.to_json) || "{}")
      stream_exec("POST", path, "GetImageFrame", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::MedicalImaging::Client::EndpointParams.new, static_endpoint_params: ::AWS::MedicalImaging::Client::EndpointParams.new, host_prefix: "runtime-") do |__response|
        if __response.success?
          __user_block.call(GetImageFrameResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadRequestException"       then raise BadRequestException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "NotAcceptableException"    then raise NotAcceptableException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_image_frame, ::AWS::MedicalImaging::GetImageFrameRequest, ::AWS::MedicalImaging::GetImageFrameResponse)

    def get_image_frame(input : GetImageFrameRequest) : GetImageFrameResponse
      input.validate! if @config.validate_input?
      path = {"/datastore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.datastore_id, "GetImageFrameRequest", "datastore_id"))), "/imageSet/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.image_set_id, "GetImageFrameRequest", "image_set_id"))), "/getImageFrame"}.join("")
      headers = input.make_headers
      body = (input.image_frame_information.try(&.to_json) || "{}")
      __captured : GetImageFrameResponse? = nil
      stream_exec("POST", path, "GetImageFrame", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::MedicalImaging::Client::EndpointParams.new, static_endpoint_params: ::AWS::MedicalImaging::Client::EndpointParams.new, host_prefix: "runtime-") do |__response|
        if __response.success?
          __resp = GetImageFrameResponse.from_streaming_response(__response)
          if __body = __resp.image_frame_blob
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.image_frame_blob = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadRequestException"       then raise BadRequestException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "NotAcceptableException"    then raise NotAcceptableException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:get_image_frame, ::AWS::MedicalImaging::GetImageFrameRequest, ::AWS::MedicalImaging::GetImageFrameResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_image_frame_request_parts(input : GetImageFrameRequest) : ::AWS::PreparedRequest(::AWS::MedicalImaging::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/datastore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.datastore_id, "GetImageFrameRequest", "datastore_id"))), "/imageSet/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.image_set_id, "GetImageFrameRequest", "image_set_id"))), "/getImageFrame"}.join("")
      ::AWS::PreparedRequest(::AWS::MedicalImaging::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "GetImageFrame",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::MedicalImaging::Client::EndpointParams.new,
        host_prefix: "runtime-",
        body: (input.image_frame_information.try(&.to_json) || "{}"),
        content_type: "application/json",
      )
    end

    # Get image set properties.
    rest_operation get_image_set, "GetImageSet", ::AWS::MedicalImaging::GetImageSetRequest, ::AWS::MedicalImaging::GetImageSetResponse, "POST", "/datastore/{datastoreId}/imageSet/{imageSetId}/getImageSet", path_shape: "GetImageSetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "runtime-"

    # Get metadata attributes for an image set.
    def get_image_set_metadata(input : GetImageSetMetadataRequest, &__user_block : GetImageSetMetadataResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/datastore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.datastore_id, "GetImageSetMetadataRequest", "datastore_id"))), "/imageSet/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.image_set_id, "GetImageSetMetadataRequest", "image_set_id"))), "/getImageSetMetadata"}.join("")
      headers = input.make_headers
      body = nil
      stream_exec("POST", path, "GetImageSetMetadata", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::MedicalImaging::Client::EndpointParams.new, static_endpoint_params: ::AWS::MedicalImaging::Client::EndpointParams.new, host_prefix: "runtime-") do |__response|
        if __response.success?
          __user_block.call(GetImageSetMetadataResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_image_set_metadata, ::AWS::MedicalImaging::GetImageSetMetadataRequest, ::AWS::MedicalImaging::GetImageSetMetadataResponse)

    def get_image_set_metadata(input : GetImageSetMetadataRequest) : GetImageSetMetadataResponse
      input.validate! if @config.validate_input?
      path = {"/datastore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.datastore_id, "GetImageSetMetadataRequest", "datastore_id"))), "/imageSet/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.image_set_id, "GetImageSetMetadataRequest", "image_set_id"))), "/getImageSetMetadata"}.join("")
      headers = input.make_headers
      body = nil
      __captured : GetImageSetMetadataResponse? = nil
      stream_exec("POST", path, "GetImageSetMetadata", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::MedicalImaging::Client::EndpointParams.new, static_endpoint_params: ::AWS::MedicalImaging::Client::EndpointParams.new, host_prefix: "runtime-") do |__response|
        if __response.success?
          __resp = GetImageSetMetadataResponse.from_streaming_response(__response)
          if __body = __resp.image_set_metadata_blob
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.image_set_metadata_blob = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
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

    define_kwargs_overload(:get_image_set_metadata, ::AWS::MedicalImaging::GetImageSetMetadataRequest, ::AWS::MedicalImaging::GetImageSetMetadataResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_image_set_metadata_request_parts(input : GetImageSetMetadataRequest) : ::AWS::PreparedRequest(::AWS::MedicalImaging::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/datastore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.datastore_id, "GetImageSetMetadataRequest", "datastore_id"))), "/imageSet/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.image_set_id, "GetImageSetMetadataRequest", "image_set_id"))), "/getImageSetMetadata"}.join("")
      ::AWS::PreparedRequest(::AWS::MedicalImaging::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "GetImageSetMetadata",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::MedicalImaging::Client::EndpointParams.new,
        host_prefix: "runtime-",
        body: nil,
      )
    end

    # List import jobs created for a specific data store.
    rest_operation list_dicom_import_jobs, "ListDICOMImportJobs", ::AWS::MedicalImaging::ListDICOMImportJobsRequest, ::AWS::MedicalImaging::ListDICOMImportJobsResponse, "GET", "/listDICOMImportJobs/datastore/{datastoreId}", path_shape: "ListDICOMImportJobsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List image set versions.
    rest_operation list_image_set_versions, "ListImageSetVersions", ::AWS::MedicalImaging::ListImageSetVersionsRequest, ::AWS::MedicalImaging::ListImageSetVersionsResponse, "POST", "/datastore/{datastoreId}/imageSet/{imageSetId}/listImageSetVersions", path_shape: "ListImageSetVersionsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "runtime-"

    # Lists all tags associated with a medical imaging resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MedicalImaging::ListTagsForResourceRequest, ::AWS::MedicalImaging::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Search image sets based on defined input attributes.
    #
    # **Note:**
    #
    # `SearchImageSets` accepts a single search query parameter and returns
    # a paginated response of all image sets that have the matching
    # criteria. All date range queries must be input as `(lowerBound,
    # upperBound)`.
    #
    # By default, `SearchImageSets` uses the `updatedAt` field for sorting
    # in descending order from newest to oldest.
    rest_operation search_image_sets, "SearchImageSets", ::AWS::MedicalImaging::SearchImageSetsRequest, ::AWS::MedicalImaging::SearchImageSetsResponse, "POST", "/datastore/{datastoreId}/searchImageSets", path_shape: "SearchImageSetsRequest",
      body: (input.search_criteria.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "runtime-"

    # Start importing bulk data into an `ACTIVE` data store. The import job
    # imports DICOM P10 files or enhances existing DICOM files with JSON
    # metadata. The `importConfiguration` parameter specifies the import
    # type. The data is found in the S3 prefix specified by the `inputS3Uri`
    # parameter. The import job stores processing results in the file
    # specified by the `outputS3Uri` parameter.
    rest_operation start_dicom_import_job, "StartDICOMImportJob", ::AWS::MedicalImaging::StartDICOMImportJobRequest, ::AWS::MedicalImaging::StartDICOMImportJobResponse, "POST", "/startDICOMImportJob/datastore/{datastoreId}", path_shape: "StartDICOMImportJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Adds a user-specifed key and value tag to a medical imaging resource.
    rest_operation tag_resource, "TagResource", ::AWS::MedicalImaging::TagResourceRequest, ::AWS::MedicalImaging::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes tags from a medical imaging resource.
    rest_operation untag_resource, "UntagResource", ::AWS::MedicalImaging::UntagResourceRequest, ::AWS::MedicalImaging::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update image set metadata attributes.
    rest_operation update_image_set_metadata, "UpdateImageSetMetadata", ::AWS::MedicalImaging::UpdateImageSetMetadataRequest, ::AWS::MedicalImaging::UpdateImageSetMetadataResponse, "POST", "/datastore/{datastoreId}/imageSet/{imageSetId}/updateImageSetMetadata", path_shape: "UpdateImageSetMetadataRequest",
      body: input.update_image_set_metadata_updates.try { |__u| MetadataUpdates.to_json(__u) }, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "runtime-"

    # Create a data store.
    rest_operation create_datastore, "CreateDatastore", ::AWS::MedicalImaging::CreateDatastoreRequest, ::AWS::MedicalImaging::CreateDatastoreResponse, "POST", "/datastore",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Get data store properties.
    rest_operation get_datastore, "GetDatastore", ::AWS::MedicalImaging::GetDatastoreRequest, ::AWS::MedicalImaging::GetDatastoreResponse, "GET", "/datastore/{datastoreId}", path_shape: "GetDatastoreRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Delete a data store.
    #
    # **Note:**
    #
    # Before a data store can be deleted, you must first delete all image
    # sets within it.
    rest_operation delete_datastore, "DeleteDatastore", ::AWS::MedicalImaging::DeleteDatastoreRequest, ::AWS::MedicalImaging::DeleteDatastoreResponse, "DELETE", "/datastore/{datastoreId}", path_shape: "DeleteDatastoreRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List data stores.
    rest_operation list_datastores, "ListDatastores", ::AWS::MedicalImaging::ListDatastoresRequest, ::AWS::MedicalImaging::ListDatastoresResponse, "GET", "/datastore",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    def list_dicom_import_jobs_pages(input : ListDICOMImportJobsRequest) : ::Iterator(ListDICOMImportJobsResponse)
      Paginators::ListDICOMImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_dicom_import_jobs_pages, ListDICOMImportJobsRequest, ::Iterator(ListDICOMImportJobsResponse))

    def list_dicom_import_jobs_each_item(input : ListDICOMImportJobsRequest) : ::Iterator(DICOMImportJobSummary)
      list_dicom_import_jobs_pages(input).flat_map do |page|
        page.job_summaries || ::Array(DICOMImportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dicom_import_jobs_each_item, ListDICOMImportJobsRequest, ::Iterator(DICOMImportJobSummary))

    def list_image_set_versions_pages(input : ListImageSetVersionsRequest) : ::Iterator(ListImageSetVersionsResponse)
      Paginators::ListImageSetVersions.new(self, input)
    end

    define_kwargs_overload(:list_image_set_versions_pages, ListImageSetVersionsRequest, ::Iterator(ListImageSetVersionsResponse))

    def list_image_set_versions_each_item(input : ListImageSetVersionsRequest) : ::Iterator(ImageSetProperties)
      list_image_set_versions_pages(input).flat_map do |page|
        page.image_set_properties_list || ::Array(ImageSetProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_image_set_versions_each_item, ListImageSetVersionsRequest, ::Iterator(ImageSetProperties))

    def search_image_sets_pages(input : SearchImageSetsRequest) : ::Iterator(SearchImageSetsResponse)
      Paginators::SearchImageSets.new(self, input)
    end

    define_kwargs_overload(:search_image_sets_pages, SearchImageSetsRequest, ::Iterator(SearchImageSetsResponse))

    def search_image_sets_each_item(input : SearchImageSetsRequest) : ::Iterator(ImageSetsMetadataSummary)
      search_image_sets_pages(input).flat_map do |page|
        page.image_sets_metadata_summaries || ::Array(ImageSetsMetadataSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_image_sets_each_item, SearchImageSetsRequest, ::Iterator(ImageSetsMetadataSummary))

    def list_datastores_pages(input : ListDatastoresRequest) : ::Iterator(ListDatastoresResponse)
      Paginators::ListDatastores.new(self, input)
    end

    define_kwargs_overload(:list_datastores_pages, ListDatastoresRequest, ::Iterator(ListDatastoresResponse))

    def list_datastores_each_item(input : ListDatastoresRequest) : ::Iterator(DatastoreSummary)
      list_datastores_pages(input).flat_map do |page|
        page.datastore_summaries || ::Array(DatastoreSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_datastores_each_item, ListDatastoresRequest, ::Iterator(DatastoreSummary))
    OPERATIONS = {
      {name: :copy_image_set, input: CopyImageSetRequest, output: CopyImageSetResponse, kind: :request},
      {name: :delete_image_set, input: DeleteImageSetRequest, output: DeleteImageSetResponse, kind: :request},
      {name: :get_dicom_import_job, input: GetDICOMImportJobRequest, output: GetDICOMImportJobResponse, kind: :request},
      {name: :get_image_frame, input: GetImageFrameRequest, output: GetImageFrameResponse, kind: :streaming},
      {name: :get_image_set, input: GetImageSetRequest, output: GetImageSetResponse, kind: :request},
      {name: :get_image_set_metadata, input: GetImageSetMetadataRequest, output: GetImageSetMetadataResponse, kind: :streaming},
      {name: :list_dicom_import_jobs, input: ListDICOMImportJobsRequest, output: ListDICOMImportJobsResponse, kind: :request},
      {name: :list_image_set_versions, input: ListImageSetVersionsRequest, output: ListImageSetVersionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :search_image_sets, input: SearchImageSetsRequest, output: SearchImageSetsResponse, kind: :request},
      {name: :start_dicom_import_job, input: StartDICOMImportJobRequest, output: StartDICOMImportJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_image_set_metadata, input: UpdateImageSetMetadataRequest, output: UpdateImageSetMetadataResponse, kind: :request},
      {name: :create_datastore, input: CreateDatastoreRequest, output: CreateDatastoreResponse, kind: :request},
      {name: :get_datastore, input: GetDatastoreRequest, output: GetDatastoreResponse, kind: :request},
      {name: :delete_datastore, input: DeleteDatastoreRequest, output: DeleteDatastoreResponse, kind: :request},
      {name: :list_datastores, input: ListDatastoresRequest, output: ListDatastoresResponse, kind: :request},
    }
  end
end
