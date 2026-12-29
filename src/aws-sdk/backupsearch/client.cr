require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BackupSearch
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("backup-search", config, sdk_id: "BackupSearch")
    end

    private RETRYABLE_ERRORS_LISTSEARCHJOBBACKUPS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSEARCHJOBBACKUPS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSEARCHJOBRESULTS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSEARCHJOBRESULTS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTSEARCHJOB              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTSEARCHJOB             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSEARCHJOB                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSEARCHJOB               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPSEARCHJOB               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPSEARCHJOB              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSEARCHJOBS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSEARCHJOBS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTSEARCHRESULTEXPORTJOB  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTSEARCHRESULTEXPORTJOB = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSEARCHRESULTEXPORTJOB    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSEARCHRESULTEXPORTJOB   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSEARCHRESULTEXPORTJOBS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSEARCHRESULTEXPORTJOBS = ::Set(::String){"ThrottlingException"}
    # This operation returns a list of all backups (recovery points) in a
    # paginated format that were included in the search job.
    #
    # If a search does not display an expected backup in the results, you
    # can call this operation to display each backup included in the search.
    # Any backups that were not included because they have a `FAILED` status
    # from a permissions issue will be displayed, along with a status
    # message.
    #
    # Only recovery points with a backup index that has a status of `ACTIVE`
    # will be included in search results. If the index has any other status,
    # its status will be displayed along with a status message.
    rest_operation list_search_job_backups, "ListSearchJobBackups", ::AWS::BackupSearch::ListSearchJobBackupsRequest, ::AWS::BackupSearch::ListSearchJobBackupsResponse, "GET", "/search-jobs/{SearchJobIdentifier}/backups", path_shape: "ListSearchJobBackupsInput",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSEARCHJOBBACKUPS, throttling_error_codes: THROTTLING_ERRORS_LISTSEARCHJOBBACKUPS}

    # This operation returns a list of a specified search job.
    rest_operation list_search_job_results, "ListSearchJobResults", ::AWS::BackupSearch::ListSearchJobResultsRequest, ::AWS::BackupSearch::ListSearchJobResultsResponse, "GET", "/search-jobs/{SearchJobIdentifier}/search-results", path_shape: "ListSearchJobResultsInput",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSEARCHJOBRESULTS, throttling_error_codes: THROTTLING_ERRORS_LISTSEARCHJOBRESULTS}

    # This operation returns the tags for a resource type.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::BackupSearch::ListTagsForResourceRequest, ::AWS::BackupSearch::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # This operation puts tags on the resource you indicate.
    rest_operation tag_resource, "TagResource", ::AWS::BackupSearch::TagResourceRequest, ::AWS::BackupSearch::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # This operation removes tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::BackupSearch::UntagResourceRequest, ::AWS::BackupSearch::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # This operation creates a search job which returns recovery points
    # filtered by SearchScope and items filtered by ItemFilters.
    #
    # You can optionally include ClientToken, EncryptionKeyArn, Name, and/or
    # Tags.
    rest_operation start_search_job, "StartSearchJob", ::AWS::BackupSearch::StartSearchJobRequest, ::AWS::BackupSearch::StartSearchJobResponse, "PUT", "/search-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTSEARCHJOB, throttling_error_codes: THROTTLING_ERRORS_STARTSEARCHJOB}

    # This operation retrieves metadata of a search job, including its
    # progress.
    rest_operation get_search_job, "GetSearchJob", ::AWS::BackupSearch::GetSearchJobRequest, ::AWS::BackupSearch::GetSearchJobResponse, "GET", "/search-jobs/{SearchJobIdentifier}", path_shape: "GetSearchJobInput",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSEARCHJOB, throttling_error_codes: THROTTLING_ERRORS_GETSEARCHJOB}

    # This operations ends a search job.
    #
    # Only a search job with a status of `RUNNING` can be stopped.
    rest_operation stop_search_job, "StopSearchJob", ::AWS::BackupSearch::StopSearchJobRequest, ::AWS::BackupSearch::StopSearchJobResponse, "PUT", "/search-jobs/{SearchJobIdentifier}/actions/cancel", path_shape: "StopSearchJobInput",
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPSEARCHJOB, throttling_error_codes: THROTTLING_ERRORS_STOPSEARCHJOB}

    # This operation returns a list of search jobs belonging to an account.
    rest_operation list_search_jobs, "ListSearchJobs", ::AWS::BackupSearch::ListSearchJobsRequest, ::AWS::BackupSearch::ListSearchJobsResponse, "GET", "/search-jobs",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSEARCHJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTSEARCHJOBS}

    # This operations starts a job to export the results of search job to a
    # designated S3 bucket.
    rest_operation start_search_result_export_job, "StartSearchResultExportJob", ::AWS::BackupSearch::StartSearchResultExportJobRequest, ::AWS::BackupSearch::StartSearchResultExportJobResponse, "PUT", "/export-search-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTSEARCHRESULTEXPORTJOB, throttling_error_codes: THROTTLING_ERRORS_STARTSEARCHRESULTEXPORTJOB}

    # This operation retrieves the metadata of an export job.
    #
    # An export job is an operation that transmits the results of a search
    # job to a specified S3 bucket in a .csv file.
    #
    # An export job allows you to retain results of a search beyond the
    # search job's scheduled retention of 7 days.
    rest_operation get_search_result_export_job, "GetSearchResultExportJob", ::AWS::BackupSearch::GetSearchResultExportJobRequest, ::AWS::BackupSearch::GetSearchResultExportJobResponse, "GET", "/export-search-jobs/{ExportJobIdentifier}", path_shape: "GetSearchResultExportJobInput",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSEARCHRESULTEXPORTJOB, throttling_error_codes: THROTTLING_ERRORS_GETSEARCHRESULTEXPORTJOB}

    # This operation exports search results of a search job to a specified
    # destination S3 bucket.
    rest_operation list_search_result_export_jobs, "ListSearchResultExportJobs", ::AWS::BackupSearch::ListSearchResultExportJobsRequest, ::AWS::BackupSearch::ListSearchResultExportJobsResponse, "GET", "/export-search-jobs",
      errors: [ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSEARCHRESULTEXPORTJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTSEARCHRESULTEXPORTJOBS}

    def list_search_job_backups_pages(input : ListSearchJobBackupsRequest) : ::Iterator(ListSearchJobBackupsResponse)
      Paginators::ListSearchJobBackups.new(self, input)
    end

    define_kwargs_overload(:list_search_job_backups_pages, ListSearchJobBackupsRequest, ::Iterator(ListSearchJobBackupsResponse))

    def list_search_job_backups_each_item(input : ListSearchJobBackupsRequest) : ::Iterator(SearchJobBackupsResult)
      list_search_job_backups_pages(input).flat_map do |page|
        page.results || ::Array(SearchJobBackupsResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_search_job_backups_each_item, ListSearchJobBackupsRequest, ::Iterator(SearchJobBackupsResult))

    def list_search_job_results_pages(input : ListSearchJobResultsRequest) : ::Iterator(ListSearchJobResultsResponse)
      Paginators::ListSearchJobResults.new(self, input)
    end

    define_kwargs_overload(:list_search_job_results_pages, ListSearchJobResultsRequest, ::Iterator(ListSearchJobResultsResponse))

    def list_search_job_results_each_item(input : ListSearchJobResultsRequest) : ::Iterator(ResultItem::Type)
      list_search_job_results_pages(input).flat_map do |page|
        page.results || ::Array(ResultItem::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_search_job_results_each_item, ListSearchJobResultsRequest, ::Iterator(ResultItem::Type))

    def list_search_jobs_pages(input : ListSearchJobsRequest) : ::Iterator(ListSearchJobsResponse)
      Paginators::ListSearchJobs.new(self, input)
    end

    define_kwargs_overload(:list_search_jobs_pages, ListSearchJobsRequest, ::Iterator(ListSearchJobsResponse))

    def list_search_jobs_each_item(input : ListSearchJobsRequest) : ::Iterator(SearchJobSummary)
      list_search_jobs_pages(input).flat_map do |page|
        page.search_jobs || ::Array(SearchJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_search_jobs_each_item, ListSearchJobsRequest, ::Iterator(SearchJobSummary))

    def list_search_result_export_jobs_pages(input : ListSearchResultExportJobsRequest) : ::Iterator(ListSearchResultExportJobsResponse)
      Paginators::ListSearchResultExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_search_result_export_jobs_pages, ListSearchResultExportJobsRequest, ::Iterator(ListSearchResultExportJobsResponse))

    def list_search_result_export_jobs_each_item(input : ListSearchResultExportJobsRequest) : ::Iterator(ExportJobSummary)
      list_search_result_export_jobs_pages(input).flat_map do |page|
        page.export_jobs || ::Array(ExportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_search_result_export_jobs_each_item, ListSearchResultExportJobsRequest, ::Iterator(ExportJobSummary))
    OPERATIONS = {
      {name: :list_search_job_backups, input: ListSearchJobBackupsRequest, output: ListSearchJobBackupsResponse, kind: :request},
      {name: :list_search_job_results, input: ListSearchJobResultsRequest, output: ListSearchJobResultsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :start_search_job, input: StartSearchJobRequest, output: StartSearchJobResponse, kind: :request},
      {name: :get_search_job, input: GetSearchJobRequest, output: GetSearchJobResponse, kind: :request},
      {name: :stop_search_job, input: StopSearchJobRequest, output: StopSearchJobResponse, kind: :request},
      {name: :list_search_jobs, input: ListSearchJobsRequest, output: ListSearchJobsResponse, kind: :request},
      {name: :start_search_result_export_job, input: StartSearchResultExportJobRequest, output: StartSearchResultExportJobResponse, kind: :request},
      {name: :get_search_result_export_job, input: GetSearchResultExportJobRequest, output: GetSearchResultExportJobResponse, kind: :request},
      {name: :list_search_result_export_jobs, input: ListSearchResultExportJobsRequest, output: ListSearchResultExportJobsResponse, kind: :request},
    }
  end
end
