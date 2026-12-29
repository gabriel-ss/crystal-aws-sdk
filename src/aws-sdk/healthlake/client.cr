require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::HealthLake
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("HealthLake", "healthlake", "1.0", config, sdk_id: "HealthLake")
    end

    # Creates a data transformation profile in DRAFT state. Specify a
    # built-in starter profile, an existing profile version, raw profile
    # content, or a sample data file as the source.
    json_operation create_data_transformation_profile, "CreateDataTransformationProfile", ::AWS::HealthLake::CreateDataTransformationProfileRequest, ::AWS::HealthLake::CreateDataTransformationProfileResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "datatransformation.",
      idempotency_token: true

    # Create a FHIR-enabled data store.
    json_operation create_fhir_datastore, "CreateFHIRDatastore", ::AWS::HealthLake::CreateFHIRDatastoreRequest, ::AWS::HealthLake::CreateFHIRDatastoreResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a data transformation profile and all its versions, including
    # the DRAFT and all published versions.
    json_operation delete_data_transformation_profile, "DeleteDataTransformationProfile", ::AWS::HealthLake::DeleteDataTransformationProfileRequest, ::AWS::HealthLake::DeleteDataTransformationProfileResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "datatransformation."

    # Delete a FHIR-enabled data store.
    json_operation delete_fhir_datastore, "DeleteFHIRDatastore", ::AWS::HealthLake::DeleteFHIRDatastoreRequest, ::AWS::HealthLake::DeleteFHIRDatastoreResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes a data transformation job, including its current status,
    # configuration, and progress information.
    json_operation describe_data_transformation_job, "DescribeDataTransformationJob", ::AWS::HealthLake::DescribeDataTransformationJobRequest, ::AWS::HealthLake::DescribeDataTransformationJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "datatransformation."

    # Get properties for a FHIR-enabled data store.
    json_operation describe_fhir_datastore, "DescribeFHIRDatastore", ::AWS::HealthLake::DescribeFHIRDatastoreRequest, ::AWS::HealthLake::DescribeFHIRDatastoreResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get FHIR export job properties.
    json_operation describe_fhir_export_job, "DescribeFHIRExportJob", ::AWS::HealthLake::DescribeFHIRExportJobRequest, ::AWS::HealthLake::DescribeFHIRExportJobResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get the import job properties to learn more about the job or job
    # progress.
    json_operation describe_fhir_import_job, "DescribeFHIRImportJob", ::AWS::HealthLake::DescribeFHIRImportJobRequest, ::AWS::HealthLake::DescribeFHIRImportJobResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a data transformation profile's metadata and profile content
    # at a specific version. Specify version 0 to retrieve the DRAFT, a
    # version number between 1 and 99 to retrieve a specific published
    # version, or omit the version to retrieve the latest published version.
    json_operation get_data_transformation_profile, "GetDataTransformationProfile", ::AWS::HealthLake::GetDataTransformationProfileRequest, ::AWS::HealthLake::GetDataTransformationProfileResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "datatransformation."

    # Lists data transformation jobs for your Amazon Web Services account.
    # Results can be filtered by status, job name, and submit time window.
    # Results are paginated. Use the `NextToken` parameter to retrieve
    # additional results.
    json_operation list_data_transformation_jobs, "ListDataTransformationJobs", ::AWS::HealthLake::ListDataTransformationJobsRequest, ::AWS::HealthLake::ListDataTransformationJobsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      host_prefix: "datatransformation."

    # Lists all data transformation profiles in your account, returning the
    # latest version summary for each. Use `GetDataTransformationProfile` to
    # retrieve profile content. Results are paginated. Use the `NextToken`
    # parameter to retrieve additional results.
    json_operation list_data_transformation_profiles, "ListDataTransformationProfiles", ::AWS::HealthLake::ListDataTransformationProfilesRequest, ::AWS::HealthLake::ListDataTransformationProfilesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      host_prefix: "datatransformation."

    # Lists all versions of a specific data transformation profile (DRAFT
    # and published), in reverse chronological order (newest first). Use
    # `GetDataTransformationProfile` to retrieve profile content. Results
    # are paginated. Use the `NextToken` parameter to retrieve additional
    # results.
    json_operation list_data_transformation_profile_versions, "ListDataTransformationProfileVersions", ::AWS::HealthLake::ListDataTransformationProfileVersionsRequest, ::AWS::HealthLake::ListDataTransformationProfileVersionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "datatransformation."

    # List all FHIR-enabled data stores in a user’s account, regardless of
    # data store status.
    json_operation list_fhir_datastores, "ListFHIRDatastores", ::AWS::HealthLake::ListFHIRDatastoresRequest, ::AWS::HealthLake::ListFHIRDatastoresResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Lists all FHIR export jobs associated with an account and their
    # statuses.
    json_operation list_fhir_export_jobs, "ListFHIRExportJobs", ::AWS::HealthLake::ListFHIRExportJobsRequest, ::AWS::HealthLake::ListFHIRExportJobsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List all FHIR import jobs associated with an account and their
    # statuses.
    json_operation list_fhir_import_jobs, "ListFHIRImportJobs", ::AWS::HealthLake::ListFHIRImportJobsRequest, ::AWS::HealthLake::ListFHIRImportJobsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of all existing tags associated with a data store.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::HealthLake::ListTagsForResourceRequest, ::AWS::HealthLake::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Promotes the current DRAFT version of a data transformation profile to
    # a new immutable published version. Also supports rollback by
    # publishing from a previously published version.
    json_operation publish_data_transformation_profile, "PublishDataTransformationProfile", ::AWS::HealthLake::PublishDataTransformationProfileRequest, ::AWS::HealthLake::PublishDataTransformationProfileResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      host_prefix: "datatransformation."

    # Restore a backup-enabled data store to a point in time. Creates a new
    # data store from the backup. This operation is in preview and is
    # available only to allowlisted accounts.
    json_operation restore_fhir_datastore, "RestoreFHIRDatastore", ::AWS::HealthLake::RestoreFHIRDatastoreRequest, ::AWS::HealthLake::RestoreFHIRDatastoreResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Starts an asynchronous data transformation job that converts source
    # files from Amazon Simple Storage Service (Amazon S3) and writes the
    # output to Amazon S3 or HealthLake.
    json_operation start_data_transformation_job, "StartDataTransformationJob", ::AWS::HealthLake::StartDataTransformationJobRequest, ::AWS::HealthLake::StartDataTransformationJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "datatransformation."

    # Start a FHIR export job.
    json_operation start_fhir_export_job, "StartFHIRExportJob", ::AWS::HealthLake::StartFHIRExportJobRequest, ::AWS::HealthLake::StartFHIRExportJobResponse,
      errors: [AccessDeniedException, FailedDependencyException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Start importing bulk FHIR data into an ACTIVE data store. The import
    # job imports FHIR data found in the `InputDataConfig` object and stores
    # processing results in the `JobOutputDataConfig` object.
    json_operation start_fhir_import_job, "StartFHIRImportJob", ::AWS::HealthLake::StartFHIRImportJobRequest, ::AWS::HealthLake::StartFHIRImportJobResponse,
      errors: [AccessDeniedException, FailedDependencyException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Add a user-specifed key and value tag to a data store.
    json_operation tag_resource, "TagResource", ::AWS::HealthLake::TagResourceRequest, ::AWS::HealthLake::TagResourceResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Remove a user-specifed key and value tag from a data store.
    json_operation untag_resource, "UntagResource", ::AWS::HealthLake::UntagResourceRequest, ::AWS::HealthLake::UntagResourceResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Updates the DRAFT version (version 0) of a data transformation profile
    # with new profile content. The update replaces all existing DRAFT
    # content.
    json_operation update_data_transformation_profile, "UpdateDataTransformationProfile", ::AWS::HealthLake::UpdateDataTransformationProfileRequest, ::AWS::HealthLake::UpdateDataTransformationProfileResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "datatransformation."

    # Update the properties of a FHIR-enabled data store.
    json_operation update_fhir_datastore, "UpdateFHIRDatastore", ::AWS::HealthLake::UpdateFHIRDatastoreRequest, ::AWS::HealthLake::UpdateFHIRDatastoreResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a data transformation profile using chat-based interaction
    # with an agent. Supports multi-turn conversations for iteratively
    # customizing profiles.
    def update_profile_with_agent(input : UpdateProfileWithAgentRequest, &__user_block : ::AWS::HealthLake::UpdateProfileWithAgentResponse ->) : Nil
      input.validate! if @config.validate_input?
      stream_exec("UpdateProfileWithAgent", input.to_json, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true), endpoint_params: ::AWS::HealthLake::Client::EndpointParams.new, static_endpoint_params: ::AWS::HealthLake::Client::EndpointParams.new, host_prefix: "datatransformation.") do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "TextMessageEvent"
              ::AWS::HealthLake::AgentOutputMessageStream::Variants::TextMessageEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::HealthLake::AgentOutputMessageStream::Type?)
            when "ProgressEvent"
              ::AWS::HealthLake::AgentOutputMessageStream::Variants::ProgressEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::HealthLake::AgentOutputMessageStream::Type?)
            when "HeartbeatEvent"
              ::AWS::HealthLake::AgentOutputMessageStream::Variants::HeartbeatEvent.new(::AWS::HealthLake::HeartbeatEvent.new).as(::AWS::HealthLake::AgentOutputMessageStream::Type?)
            when "ErrorEvent"
              ::AWS::HealthLake::AgentOutputMessageStream::Variants::ErrorEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::HealthLake::AgentOutputMessageStream::Type?)
            when "EndOfOutputEvent"
              ::AWS::HealthLake::AgentOutputMessageStream::Variants::EndOfOutputEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::HealthLake::AgentOutputMessageStream::Type?)
            else ::AWS::HealthLake::AgentOutputMessageStream::Unknown.new.as(::AWS::HealthLake::AgentOutputMessageStream::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            end
          }
          __body_io = __response.body_io? || ::IO::Memory.new(__response.body || "")
          __decoder = ::AWS::Core::EventStream::Decoder.new(__body_io)
          __initial = ::AWS::Core::EventStream.read_initial_response!(__decoder, __on_exception)
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::HealthLake::AgentOutputMessageStream::Type).new(__decoder, __on_event, __on_exception)
          __user_block.call(::AWS::HealthLake::UpdateProfileWithAgentResponse.from_awsjson_event_stream_response(__response, __initial, __stream))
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

    define_kwargs_overload_with_block(:update_profile_with_agent, ::AWS::HealthLake::UpdateProfileWithAgentRequest, ::AWS::HealthLake::UpdateProfileWithAgentResponse)

    def list_data_transformation_jobs_pages(input : ListDataTransformationJobsRequest) : ::Iterator(ListDataTransformationJobsResponse)
      Paginators::ListDataTransformationJobs.new(self, input)
    end

    define_kwargs_overload(:list_data_transformation_jobs_pages, ListDataTransformationJobsRequest, ::Iterator(ListDataTransformationJobsResponse))

    def list_data_transformation_jobs_each_item(input : ListDataTransformationJobsRequest) : ::Iterator(TransformationJobSummary)
      list_data_transformation_jobs_pages(input).flat_map do |page|
        page.items || ::Array(TransformationJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_transformation_jobs_each_item, ListDataTransformationJobsRequest, ::Iterator(TransformationJobSummary))

    def list_data_transformation_profiles_pages(input : ListDataTransformationProfilesRequest) : ::Iterator(ListDataTransformationProfilesResponse)
      Paginators::ListDataTransformationProfiles.new(self, input)
    end

    define_kwargs_overload(:list_data_transformation_profiles_pages, ListDataTransformationProfilesRequest, ::Iterator(ListDataTransformationProfilesResponse))

    def list_data_transformation_profiles_each_item(input : ListDataTransformationProfilesRequest) : ::Iterator(DataTransformationProfileSummary)
      list_data_transformation_profiles_pages(input).flat_map do |page|
        page.items || ::Array(DataTransformationProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_transformation_profiles_each_item, ListDataTransformationProfilesRequest, ::Iterator(DataTransformationProfileSummary))

    def list_data_transformation_profile_versions_pages(input : ListDataTransformationProfileVersionsRequest) : ::Iterator(ListDataTransformationProfileVersionsResponse)
      Paginators::ListDataTransformationProfileVersions.new(self, input)
    end

    define_kwargs_overload(:list_data_transformation_profile_versions_pages, ListDataTransformationProfileVersionsRequest, ::Iterator(ListDataTransformationProfileVersionsResponse))

    def list_data_transformation_profile_versions_each_item(input : ListDataTransformationProfileVersionsRequest) : ::Iterator(DataTransformationProfileVersionSummary)
      list_data_transformation_profile_versions_pages(input).flat_map do |page|
        page.items || ::Array(DataTransformationProfileVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_transformation_profile_versions_each_item, ListDataTransformationProfileVersionsRequest, ::Iterator(DataTransformationProfileVersionSummary))

    def list_fhir_datastores_pages(input : ListFHIRDatastoresRequest) : ::Iterator(ListFHIRDatastoresResponse)
      Paginators::ListFHIRDatastores.new(self, input)
    end

    define_kwargs_overload(:list_fhir_datastores_pages, ListFHIRDatastoresRequest, ::Iterator(ListFHIRDatastoresResponse))

    def list_fhir_datastores_each_item(input : ListFHIRDatastoresRequest) : ::Iterator(DatastoreProperties)
      list_fhir_datastores_pages(input).flat_map do |page|
        page.datastore_properties_list || ::Array(DatastoreProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fhir_datastores_each_item, ListFHIRDatastoresRequest, ::Iterator(DatastoreProperties))

    def list_fhir_export_jobs_pages(input : ListFHIRExportJobsRequest) : ::Iterator(ListFHIRExportJobsResponse)
      Paginators::ListFHIRExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_fhir_export_jobs_pages, ListFHIRExportJobsRequest, ::Iterator(ListFHIRExportJobsResponse))

    def list_fhir_export_jobs_each_item(input : ListFHIRExportJobsRequest) : ::Iterator(ExportJobProperties)
      list_fhir_export_jobs_pages(input).flat_map do |page|
        page.export_job_properties_list || ::Array(ExportJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fhir_export_jobs_each_item, ListFHIRExportJobsRequest, ::Iterator(ExportJobProperties))

    def list_fhir_import_jobs_pages(input : ListFHIRImportJobsRequest) : ::Iterator(ListFHIRImportJobsResponse)
      Paginators::ListFHIRImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_fhir_import_jobs_pages, ListFHIRImportJobsRequest, ::Iterator(ListFHIRImportJobsResponse))

    def list_fhir_import_jobs_each_item(input : ListFHIRImportJobsRequest) : ::Iterator(ImportJobProperties)
      list_fhir_import_jobs_pages(input).flat_map do |page|
        page.import_job_properties_list || ::Array(ImportJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fhir_import_jobs_each_item, ListFHIRImportJobsRequest, ::Iterator(ImportJobProperties))

    def wait_until_data_transformation_job_completed(input : DescribeDataTransformationJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeDataTransformationJobResponse
      AWS::Waiters.poll(
        waiter_name: "DataTransformationJobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeDataTransformationJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_data_transformation_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.transformation_job_properties).try(&.job_status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.transformation_job_properties).try(&.job_status).try { |__v| __v.to_s == "COMPLETED_WITH_ERRORS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.transformation_job_properties).try(&.job_status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeDataTransformationJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_data_transformation_job_completed, DescribeDataTransformationJobRequest, DescribeDataTransformationJobResponse)

    def wait_until_fhir_datastore_active(input : DescribeFHIRDatastoreRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeFHIRDatastoreResponse
      AWS::Waiters.poll(
        waiter_name: "FHIRDatastoreActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFHIRDatastoreResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_fhir_datastore(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.datastore_properties).try(&.datastore_status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.datastore_properties).try(&.datastore_status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.datastore_properties).try(&.datastore_status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeFHIRDatastoreResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_fhir_datastore_active, DescribeFHIRDatastoreRequest, DescribeFHIRDatastoreResponse)

    def wait_until_fhir_datastore_deleted(input : DescribeFHIRDatastoreRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeFHIRDatastoreResponse
      AWS::Waiters.poll(
        waiter_name: "FHIRDatastoreDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 120.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFHIRDatastoreResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_fhir_datastore(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.datastore_properties).try(&.datastore_status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeFHIRDatastoreResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_fhir_datastore_deleted, DescribeFHIRDatastoreRequest, DescribeFHIRDatastoreResponse)

    def wait_until_fhir_export_job_completed(input : DescribeFHIRExportJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeFHIRExportJobResponse
      AWS::Waiters.poll(
        waiter_name: "FHIRExportJobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 120.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFHIRExportJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_fhir_export_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_job_properties).try(&.job_status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_job_properties).try(&.job_status).try { |__v| __v.to_s == "COMPLETED_WITH_ERRORS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_job_properties).try(&.job_status).try { |__v| __v.to_s == "CANCEL_COMPLETED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_job_properties).try(&.job_status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_job_properties).try(&.job_status).try { |__v| __v.to_s == "CANCEL_FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeFHIRExportJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_fhir_export_job_completed, DescribeFHIRExportJobRequest, DescribeFHIRExportJobResponse)

    def wait_until_fhir_import_job_completed(input : DescribeFHIRImportJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeFHIRImportJobResponse
      AWS::Waiters.poll(
        waiter_name: "FHIRImportJobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 120.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFHIRImportJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_fhir_import_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.import_job_properties).try(&.job_status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.import_job_properties).try(&.job_status).try { |__v| __v.to_s == "COMPLETED_WITH_ERRORS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.import_job_properties).try(&.job_status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeFHIRImportJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_fhir_import_job_completed, DescribeFHIRImportJobRequest, DescribeFHIRImportJobResponse)
    OPERATIONS = {
      {name: :create_data_transformation_profile, input: CreateDataTransformationProfileRequest, output: CreateDataTransformationProfileResponse, kind: :request},
      {name: :create_fhir_datastore, input: CreateFHIRDatastoreRequest, output: CreateFHIRDatastoreResponse, kind: :request},
      {name: :delete_data_transformation_profile, input: DeleteDataTransformationProfileRequest, output: DeleteDataTransformationProfileResponse, kind: :request},
      {name: :delete_fhir_datastore, input: DeleteFHIRDatastoreRequest, output: DeleteFHIRDatastoreResponse, kind: :request},
      {name: :describe_data_transformation_job, input: DescribeDataTransformationJobRequest, output: DescribeDataTransformationJobResponse, kind: :request},
      {name: :describe_fhir_datastore, input: DescribeFHIRDatastoreRequest, output: DescribeFHIRDatastoreResponse, kind: :request},
      {name: :describe_fhir_export_job, input: DescribeFHIRExportJobRequest, output: DescribeFHIRExportJobResponse, kind: :request},
      {name: :describe_fhir_import_job, input: DescribeFHIRImportJobRequest, output: DescribeFHIRImportJobResponse, kind: :request},
      {name: :get_data_transformation_profile, input: GetDataTransformationProfileRequest, output: GetDataTransformationProfileResponse, kind: :request},
      {name: :list_data_transformation_jobs, input: ListDataTransformationJobsRequest, output: ListDataTransformationJobsResponse, kind: :request},
      {name: :list_data_transformation_profiles, input: ListDataTransformationProfilesRequest, output: ListDataTransformationProfilesResponse, kind: :request},
      {name: :list_data_transformation_profile_versions, input: ListDataTransformationProfileVersionsRequest, output: ListDataTransformationProfileVersionsResponse, kind: :request},
      {name: :list_fhir_datastores, input: ListFHIRDatastoresRequest, output: ListFHIRDatastoresResponse, kind: :request},
      {name: :list_fhir_export_jobs, input: ListFHIRExportJobsRequest, output: ListFHIRExportJobsResponse, kind: :request},
      {name: :list_fhir_import_jobs, input: ListFHIRImportJobsRequest, output: ListFHIRImportJobsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :publish_data_transformation_profile, input: PublishDataTransformationProfileRequest, output: PublishDataTransformationProfileResponse, kind: :request},
      {name: :restore_fhir_datastore, input: RestoreFHIRDatastoreRequest, output: RestoreFHIRDatastoreResponse, kind: :request},
      {name: :start_data_transformation_job, input: StartDataTransformationJobRequest, output: StartDataTransformationJobResponse, kind: :request},
      {name: :start_fhir_export_job, input: StartFHIRExportJobRequest, output: StartFHIRExportJobResponse, kind: :request},
      {name: :start_fhir_import_job, input: StartFHIRImportJobRequest, output: StartFHIRImportJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_data_transformation_profile, input: UpdateDataTransformationProfileRequest, output: UpdateDataTransformationProfileResponse, kind: :request},
      {name: :update_fhir_datastore, input: UpdateFHIRDatastoreRequest, output: UpdateFHIRDatastoreResponse, kind: :request},
      {name: :update_profile_with_agent, input: UpdateProfileWithAgentRequest, output: UpdateProfileWithAgentResponse, kind: :event_stream},
    }
  end
end
