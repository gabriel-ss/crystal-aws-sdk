require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MediaConvert
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("mediaconvert", config, sdk_id: "MediaConvert")
    end

    # Associates an AWS Certificate Manager (ACM) Amazon Resource Name (ARN)
    # with AWS Elemental MediaConvert.
    rest_operation associate_certificate, "AssociateCertificate", ::AWS::MediaConvert::AssociateCertificateRequest, ::AWS::MediaConvert::AssociateCertificateResponse, "POST", "/2017-08-29/certificates",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Permanently cancel a job. Once you have canceled a job, you can't
    # start it again.
    rest_operation cancel_job, "CancelJob", ::AWS::MediaConvert::CancelJobRequest, ::AWS::MediaConvert::CancelJobResponse, "DELETE", "/2017-08-29/jobs/{Id}", path_shape: "CancelJobRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Create a new transcoding job. For information about jobs and job
    # settings, see the User Guide at
    # http://docs.aws.amazon.com/mediaconvert/latest/ug/what-is.html
    rest_operation create_job, "CreateJob", ::AWS::MediaConvert::CreateJobRequest, ::AWS::MediaConvert::CreateJobResponse, "POST", "/2017-08-29/jobs",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException],
      idempotency_token: true

    # Create a new job template. For information about job templates see the
    # User Guide at
    # http://docs.aws.amazon.com/mediaconvert/latest/ug/what-is.html
    rest_operation create_job_template, "CreateJobTemplate", ::AWS::MediaConvert::CreateJobTemplateRequest, ::AWS::MediaConvert::CreateJobTemplateResponse, "POST", "/2017-08-29/jobTemplates",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Create a new preset. For information about job templates see the User
    # Guide at
    # http://docs.aws.amazon.com/mediaconvert/latest/ug/what-is.html
    rest_operation create_preset, "CreatePreset", ::AWS::MediaConvert::CreatePresetRequest, ::AWS::MediaConvert::CreatePresetResponse, "POST", "/2017-08-29/presets",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Create a new transcoding queue. For information about queues, see
    # Working With Queues in the User Guide at
    # https://docs.aws.amazon.com/mediaconvert/latest/ug/working-with-queues.html
    rest_operation create_queue, "CreateQueue", ::AWS::MediaConvert::CreateQueueRequest, ::AWS::MediaConvert::CreateQueueResponse, "POST", "/2017-08-29/queues",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Create a new resource share request for MediaConvert resources with
    # AWS Support.
    rest_operation create_resource_share, "CreateResourceShare", ::AWS::MediaConvert::CreateResourceShareRequest, ::AWS::MediaConvert::CreateResourceShareResponse, "POST", "/2017-08-29/resourceShares",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Permanently delete a job template you have created.
    rest_operation delete_job_template, "DeleteJobTemplate", ::AWS::MediaConvert::DeleteJobTemplateRequest, ::AWS::MediaConvert::DeleteJobTemplateResponse, "DELETE", "/2017-08-29/jobTemplates/{Name}", path_shape: "DeleteJobTemplateRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Permanently delete a policy that you created.
    rest_operation delete_policy, "DeletePolicy", ::AWS::MediaConvert::DeletePolicyRequest, ::AWS::MediaConvert::DeletePolicyResponse, "DELETE", "/2017-08-29/policy",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Permanently delete a preset you have created.
    rest_operation delete_preset, "DeletePreset", ::AWS::MediaConvert::DeletePresetRequest, ::AWS::MediaConvert::DeletePresetResponse, "DELETE", "/2017-08-29/presets/{Name}", path_shape: "DeletePresetRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Permanently delete a queue you have created.
    rest_operation delete_queue, "DeleteQueue", ::AWS::MediaConvert::DeleteQueueRequest, ::AWS::MediaConvert::DeleteQueueResponse, "DELETE", "/2017-08-29/queues/{Name}", path_shape: "DeleteQueueRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # **Deprecated.** DescribeEndpoints and account specific endpoints are
    # no longer required. We recommend that you send your requests directly
    # to the regional endpoint instead.
    #
    # Send a request with an empty body to the regional API endpoint to get
    # your account API endpoint. Note that DescribeEndpoints is no longer
    # required. We recommend that you send your requests directly to the
    # regional endpoint instead.
    @[Deprecated("DescribeEndpoints and account specific endpoints are no longer required. We recommend that you send your requests directly to the regional endpoint instead.")]
    rest_operation describe_endpoints, "DescribeEndpoints", ::AWS::MediaConvert::DescribeEndpointsRequest, ::AWS::MediaConvert::DescribeEndpointsResponse, "POST", "/2017-08-29/endpoints",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Removes an association between the Amazon Resource Name (ARN) of an
    # AWS Certificate Manager (ACM) certificate and an AWS Elemental
    # MediaConvert resource.
    rest_operation disassociate_certificate, "DisassociateCertificate", ::AWS::MediaConvert::DisassociateCertificateRequest, ::AWS::MediaConvert::DisassociateCertificateResponse, "DELETE", "/2017-08-29/certificates/{Arn}", path_shape: "DisassociateCertificateRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve the JSON for a specific transcoding job.
    rest_operation get_job, "GetJob", ::AWS::MediaConvert::GetJobRequest, ::AWS::MediaConvert::GetJobResponse, "GET", "/2017-08-29/jobs/{Id}", path_shape: "GetJobRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve a JSON array of up to twenty of your most recent jobs matched
    # by a jobs query.
    rest_operation get_jobs_query_results, "GetJobsQueryResults", ::AWS::MediaConvert::GetJobsQueryResultsRequest, ::AWS::MediaConvert::GetJobsQueryResultsResponse, "GET", "/2017-08-29/jobsQueries/{Id}", path_shape: "GetJobsQueryResultsRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve the JSON for a specific job template.
    rest_operation get_job_template, "GetJobTemplate", ::AWS::MediaConvert::GetJobTemplateRequest, ::AWS::MediaConvert::GetJobTemplateResponse, "GET", "/2017-08-29/jobTemplates/{Name}", path_shape: "GetJobTemplateRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve the JSON for your policy.
    rest_operation get_policy, "GetPolicy", ::AWS::MediaConvert::GetPolicyRequest, ::AWS::MediaConvert::GetPolicyResponse, "GET", "/2017-08-29/policy",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve the JSON for a specific preset.
    rest_operation get_preset, "GetPreset", ::AWS::MediaConvert::GetPresetRequest, ::AWS::MediaConvert::GetPresetResponse, "GET", "/2017-08-29/presets/{Name}", path_shape: "GetPresetRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve the JSON for a specific queue.
    rest_operation get_queue, "GetQueue", ::AWS::MediaConvert::GetQueueRequest, ::AWS::MediaConvert::GetQueueResponse, "GET", "/2017-08-29/queues/{Name}", path_shape: "GetQueueRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve a JSON array of up to twenty of your most recently created
    # jobs. This array includes in-process, completed, and errored jobs.
    # This will return the jobs themselves, not just a list of the jobs. To
    # retrieve the twenty next most recent jobs, use the nextToken string
    # returned with the array.
    rest_operation list_jobs, "ListJobs", ::AWS::MediaConvert::ListJobsRequest, ::AWS::MediaConvert::ListJobsResponse, "GET", "/2017-08-29/jobs",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve a JSON array of up to twenty of your job templates. This will
    # return the templates themselves, not just a list of them. To retrieve
    # the next twenty templates, use the nextToken string returned with the
    # array
    rest_operation list_job_templates, "ListJobTemplates", ::AWS::MediaConvert::ListJobTemplatesRequest, ::AWS::MediaConvert::ListJobTemplatesResponse, "GET", "/2017-08-29/jobTemplates",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve a JSON array of up to twenty of your presets. This will
    # return the presets themselves, not just a list of them. To retrieve
    # the next twenty presets, use the nextToken string returned with the
    # array.
    rest_operation list_presets, "ListPresets", ::AWS::MediaConvert::ListPresetsRequest, ::AWS::MediaConvert::ListPresetsResponse, "GET", "/2017-08-29/presets",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve a JSON array of up to twenty of your queues. This will return
    # the queues themselves, not just a list of them. To retrieve the next
    # twenty queues, use the nextToken string returned with the array.
    rest_operation list_queues, "ListQueues", ::AWS::MediaConvert::ListQueuesRequest, ::AWS::MediaConvert::ListQueuesResponse, "GET", "/2017-08-29/queues",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve the tags for a MediaConvert resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MediaConvert::ListTagsForResourceRequest, ::AWS::MediaConvert::ListTagsForResourceResponse, "GET", "/2017-08-29/tags/{Arn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve a JSON array of all available Job engine versions and the
    # date they expire.
    rest_operation list_versions, "ListVersions", ::AWS::MediaConvert::ListVersionsRequest, ::AWS::MediaConvert::ListVersionsResponse, "GET", "/2017-08-29/versions",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Use Probe to obtain detailed information about your input media files.
    # Probe returns a JSON that includes container, codec, frame rate,
    # resolution, track count, audio layout, captions, and more. You can use
    # this information to learn more about your media files, or to help make
    # decisions while automating your transcoding workflow. Probe supports
    # the following input container formats: MP4, QuickTime (MOV), 3GP, 3G2,
    # Matroska (MKV), WebM, MXF, MPEG-TS, MPEG-PS, AVI, WAV, MP3, FLAC, Ogg,
    # and ASF (Windows Media / WMA). The fields that Probe returns vary by
    # container and codec. A field isn't returned when the source doesn't
    # contain it, or when it isn't available for that container and codec.
    rest_operation probe, "Probe", ::AWS::MediaConvert::ProbeRequest, ::AWS::MediaConvert::ProbeResponse, "POST", "/2017-08-29/probe",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException, UnprocessableEntityException]

    # Create or change your policy. For more information about policies, see
    # the user guide at
    # http://docs.aws.amazon.com/mediaconvert/latest/ug/what-is.html
    rest_operation put_policy, "PutPolicy", ::AWS::MediaConvert::PutPolicyRequest, ::AWS::MediaConvert::PutPolicyResponse, "PUT", "/2017-08-29/policy",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieve a JSON array that includes job details for up to twenty of
    # your most recent jobs. Optionally filter results further according to
    # input file, queue, or status. To retrieve the twenty next most recent
    # jobs, use the nextToken string returned with the array.
    rest_operation search_jobs, "SearchJobs", ::AWS::MediaConvert::SearchJobsRequest, ::AWS::MediaConvert::SearchJobsResponse, "GET", "/2017-08-29/search",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Start an asynchronous jobs query using the provided filters. To
    # receive the list of jobs that match your query, call the
    # GetJobsQueryResults API using the query ID returned by this API.
    rest_operation start_jobs_query, "StartJobsQuery", ::AWS::MediaConvert::StartJobsQueryRequest, ::AWS::MediaConvert::StartJobsQueryResponse, "POST", "/2017-08-29/jobsQueries",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Add tags to a MediaConvert queue, preset, job, or job template. For
    # information about tagging, see the User Guide at
    # https://docs.aws.amazon.com/mediaconvert/latest/ug/tagging-mediaconvert-resources.html.
    rest_operation tag_resource, "TagResource", ::AWS::MediaConvert::TagResourceRequest, ::AWS::MediaConvert::TagResourceResponse, "POST", "/2017-08-29/tags",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Remove tags from a MediaConvert queue, preset, job, or job template.
    # For information about tagging, see the User Guide at
    # https://docs.aws.amazon.com/mediaconvert/latest/ug/tagging-mediaconvert-resources.html.
    rest_operation untag_resource, "UntagResource", ::AWS::MediaConvert::UntagResourceRequest, ::AWS::MediaConvert::UntagResourceResponse, "PUT", "/2017-08-29/tags/{Arn}", path_shape: "UntagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Modify one of your existing job templates.
    rest_operation update_job_template, "UpdateJobTemplate", ::AWS::MediaConvert::UpdateJobTemplateRequest, ::AWS::MediaConvert::UpdateJobTemplateResponse, "PUT", "/2017-08-29/jobTemplates/{Name}", path_shape: "UpdateJobTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Modify one of your existing presets.
    rest_operation update_preset, "UpdatePreset", ::AWS::MediaConvert::UpdatePresetRequest, ::AWS::MediaConvert::UpdatePresetResponse, "PUT", "/2017-08-29/presets/{Name}", path_shape: "UpdatePresetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Modify one of your existing queues.
    rest_operation update_queue, "UpdateQueue", ::AWS::MediaConvert::UpdateQueueRequest, ::AWS::MediaConvert::UpdateQueueResponse, "PUT", "/2017-08-29/queues/{Name}", path_shape: "UpdateQueueRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    def describe_endpoints_pages(input : DescribeEndpointsRequest) : ::Iterator(DescribeEndpointsResponse)
      Paginators::DescribeEndpoints.new(self, input)
    end

    define_kwargs_overload(:describe_endpoints_pages, DescribeEndpointsRequest, ::Iterator(DescribeEndpointsResponse))

    def describe_endpoints_each_item(input : DescribeEndpointsRequest) : ::Iterator(Endpoint)
      describe_endpoints_pages(input).flat_map do |page|
        page.endpoints || ::Array(Endpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_endpoints_each_item, DescribeEndpointsRequest, ::Iterator(Endpoint))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(Job)
      list_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(Job?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(Job))

    def list_job_templates_pages(input : ListJobTemplatesRequest) : ::Iterator(ListJobTemplatesResponse)
      Paginators::ListJobTemplates.new(self, input)
    end

    define_kwargs_overload(:list_job_templates_pages, ListJobTemplatesRequest, ::Iterator(ListJobTemplatesResponse))

    def list_job_templates_each_item(input : ListJobTemplatesRequest) : ::Iterator(JobTemplate)
      list_job_templates_pages(input).flat_map do |page|
        page.job_templates || ::Array(JobTemplate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_templates_each_item, ListJobTemplatesRequest, ::Iterator(JobTemplate))

    def list_presets_pages(input : ListPresetsRequest) : ::Iterator(ListPresetsResponse)
      Paginators::ListPresets.new(self, input)
    end

    define_kwargs_overload(:list_presets_pages, ListPresetsRequest, ::Iterator(ListPresetsResponse))

    def list_presets_each_item(input : ListPresetsRequest) : ::Iterator(Preset)
      list_presets_pages(input).flat_map do |page|
        page.presets || ::Array(Preset?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_presets_each_item, ListPresetsRequest, ::Iterator(Preset))

    def list_queues_pages(input : ListQueuesRequest) : ::Iterator(ListQueuesResponse)
      Paginators::ListQueues.new(self, input)
    end

    define_kwargs_overload(:list_queues_pages, ListQueuesRequest, ::Iterator(ListQueuesResponse))

    def list_queues_each_item(input : ListQueuesRequest) : ::Iterator(Queue)
      list_queues_pages(input).flat_map do |page|
        page.queues || ::Array(Queue?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queues_each_item, ListQueuesRequest, ::Iterator(Queue))

    def list_versions_pages(input : ListVersionsRequest) : ::Iterator(ListVersionsResponse)
      Paginators::ListVersions.new(self, input)
    end

    define_kwargs_overload(:list_versions_pages, ListVersionsRequest, ::Iterator(ListVersionsResponse))

    def list_versions_each_item(input : ListVersionsRequest) : ::Iterator(JobEngineVersion)
      list_versions_pages(input).flat_map do |page|
        page.versions || ::Array(JobEngineVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_versions_each_item, ListVersionsRequest, ::Iterator(JobEngineVersion))

    def search_jobs_pages(input : SearchJobsRequest) : ::Iterator(SearchJobsResponse)
      Paginators::SearchJobs.new(self, input)
    end

    define_kwargs_overload(:search_jobs_pages, SearchJobsRequest, ::Iterator(SearchJobsResponse))

    def search_jobs_each_item(input : SearchJobsRequest) : ::Iterator(Job)
      search_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(Job?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_jobs_each_item, SearchJobsRequest, ::Iterator(Job))
    OPERATIONS = {
      {name: :associate_certificate, input: AssociateCertificateRequest, output: AssociateCertificateResponse, kind: :request},
      {name: :cancel_job, input: CancelJobRequest, output: CancelJobResponse, kind: :request},
      {name: :create_job, input: CreateJobRequest, output: CreateJobResponse, kind: :request},
      {name: :create_job_template, input: CreateJobTemplateRequest, output: CreateJobTemplateResponse, kind: :request},
      {name: :create_preset, input: CreatePresetRequest, output: CreatePresetResponse, kind: :request},
      {name: :create_queue, input: CreateQueueRequest, output: CreateQueueResponse, kind: :request},
      {name: :create_resource_share, input: CreateResourceShareRequest, output: CreateResourceShareResponse, kind: :request},
      {name: :delete_job_template, input: DeleteJobTemplateRequest, output: DeleteJobTemplateResponse, kind: :request},
      {name: :delete_policy, input: DeletePolicyRequest, output: DeletePolicyResponse, kind: :request},
      {name: :delete_preset, input: DeletePresetRequest, output: DeletePresetResponse, kind: :request},
      {name: :delete_queue, input: DeleteQueueRequest, output: DeleteQueueResponse, kind: :request},
      {name: :describe_endpoints, input: DescribeEndpointsRequest, output: DescribeEndpointsResponse, kind: :request},
      {name: :disassociate_certificate, input: DisassociateCertificateRequest, output: DisassociateCertificateResponse, kind: :request},
      {name: :get_job, input: GetJobRequest, output: GetJobResponse, kind: :request},
      {name: :get_jobs_query_results, input: GetJobsQueryResultsRequest, output: GetJobsQueryResultsResponse, kind: :request},
      {name: :get_job_template, input: GetJobTemplateRequest, output: GetJobTemplateResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :get_preset, input: GetPresetRequest, output: GetPresetResponse, kind: :request},
      {name: :get_queue, input: GetQueueRequest, output: GetQueueResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_job_templates, input: ListJobTemplatesRequest, output: ListJobTemplatesResponse, kind: :request},
      {name: :list_presets, input: ListPresetsRequest, output: ListPresetsResponse, kind: :request},
      {name: :list_queues, input: ListQueuesRequest, output: ListQueuesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_versions, input: ListVersionsRequest, output: ListVersionsResponse, kind: :request},
      {name: :probe, input: ProbeRequest, output: ProbeResponse, kind: :request},
      {name: :put_policy, input: PutPolicyRequest, output: PutPolicyResponse, kind: :request},
      {name: :search_jobs, input: SearchJobsRequest, output: SearchJobsResponse, kind: :request},
      {name: :start_jobs_query, input: StartJobsQueryRequest, output: StartJobsQueryResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_job_template, input: UpdateJobTemplateRequest, output: UpdateJobTemplateResponse, kind: :request},
      {name: :update_preset, input: UpdatePresetRequest, output: UpdatePresetResponse, kind: :request},
      {name: :update_queue, input: UpdateQueueRequest, output: UpdateQueueResponse, kind: :request},
    }
  end
end
