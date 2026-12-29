require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DataExchange
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("dataexchange", config, sdk_id: "DataExchange")
    end

    # This operation accepts a data grant.
    rest_operation accept_data_grant, "AcceptDataGrant", ::AWS::DataExchange::AcceptDataGrantRequest, ::AWS::DataExchange::AcceptDataGrantResponse, "POST", "/v1/data-grants/{DataGrantArn}/accept", path_shape: "AcceptDataGrantRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation cancels a job. Jobs can be cancelled only when they are
    # in the WAITING state.
    rest_operation cancel_job, "CancelJob", ::AWS::DataExchange::CancelJobRequest, nil, "DELETE", "/v1/jobs/{JobId}", return_type: Nil, path_shape: "CancelJobRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation creates a data grant.
    rest_operation create_data_grant, "CreateDataGrant", ::AWS::DataExchange::CreateDataGrantRequest, ::AWS::DataExchange::CreateDataGrantResponse, "POST", "/v1/data-grants",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceLimitExceededException, ThrottlingException, ValidationException]

    # This operation creates a data set.
    rest_operation create_data_set, "CreateDataSet", ::AWS::DataExchange::CreateDataSetRequest, ::AWS::DataExchange::CreateDataSetResponse, "POST", "/v1/data-sets",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceLimitExceededException, ThrottlingException, ValidationException]

    # This operation creates an event action.
    rest_operation create_event_action, "CreateEventAction", ::AWS::DataExchange::CreateEventActionRequest, ::AWS::DataExchange::CreateEventActionResponse, "POST", "/v1/event-actions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceLimitExceededException, ThrottlingException, ValidationException]

    # This operation creates a job.
    rest_operation create_job, "CreateJob", ::AWS::DataExchange::CreateJobRequest, ::AWS::DataExchange::CreateJobResponse, "POST", "/v1/jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation creates a revision for a data set.
    rest_operation create_revision, "CreateRevision", ::AWS::DataExchange::CreateRevisionRequest, ::AWS::DataExchange::CreateRevisionResponse, "POST", "/v1/data-sets/{DataSetId}/revisions", path_shape: "CreateRevisionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation deletes an asset.
    rest_operation delete_asset, "DeleteAsset", ::AWS::DataExchange::DeleteAssetRequest, nil, "DELETE", "/v1/data-sets/{DataSetId}/revisions/{RevisionId}/assets/{AssetId}", return_type: Nil, path_shape: "DeleteAssetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation deletes a data grant.
    rest_operation delete_data_grant, "DeleteDataGrant", ::AWS::DataExchange::DeleteDataGrantRequest, nil, "DELETE", "/v1/data-grants/{DataGrantId}", return_type: Nil, path_shape: "DeleteDataGrantRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation deletes a data set.
    rest_operation delete_data_set, "DeleteDataSet", ::AWS::DataExchange::DeleteDataSetRequest, nil, "DELETE", "/v1/data-sets/{DataSetId}", return_type: Nil, path_shape: "DeleteDataSetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation deletes the event action.
    rest_operation delete_event_action, "DeleteEventAction", ::AWS::DataExchange::DeleteEventActionRequest, nil, "DELETE", "/v1/event-actions/{EventActionId}", return_type: Nil, path_shape: "DeleteEventActionRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation deletes a revision.
    rest_operation delete_revision, "DeleteRevision", ::AWS::DataExchange::DeleteRevisionRequest, nil, "DELETE", "/v1/data-sets/{DataSetId}/revisions/{RevisionId}", return_type: Nil, path_shape: "DeleteRevisionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation returns information about an asset.
    rest_operation get_asset, "GetAsset", ::AWS::DataExchange::GetAssetRequest, ::AWS::DataExchange::GetAssetResponse, "GET", "/v1/data-sets/{DataSetId}/revisions/{RevisionId}/assets/{AssetId}", path_shape: "GetAssetRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation returns information about a data grant.
    rest_operation get_data_grant, "GetDataGrant", ::AWS::DataExchange::GetDataGrantRequest, ::AWS::DataExchange::GetDataGrantResponse, "GET", "/v1/data-grants/{DataGrantId}", path_shape: "GetDataGrantRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation returns information about a data set.
    rest_operation get_data_set, "GetDataSet", ::AWS::DataExchange::GetDataSetRequest, ::AWS::DataExchange::GetDataSetResponse, "GET", "/v1/data-sets/{DataSetId}", path_shape: "GetDataSetRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation retrieves information about an event action.
    rest_operation get_event_action, "GetEventAction", ::AWS::DataExchange::GetEventActionRequest, ::AWS::DataExchange::GetEventActionResponse, "GET", "/v1/event-actions/{EventActionId}", path_shape: "GetEventActionRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation returns information about a job.
    rest_operation get_job, "GetJob", ::AWS::DataExchange::GetJobRequest, ::AWS::DataExchange::GetJobResponse, "GET", "/v1/jobs/{JobId}", path_shape: "GetJobRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation returns information about a received data grant.
    rest_operation get_received_data_grant, "GetReceivedDataGrant", ::AWS::DataExchange::GetReceivedDataGrantRequest, ::AWS::DataExchange::GetReceivedDataGrantResponse, "GET", "/v1/received-data-grants/{DataGrantArn}", path_shape: "GetReceivedDataGrantRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation returns information about a revision.
    rest_operation get_revision, "GetRevision", ::AWS::DataExchange::GetRevisionRequest, ::AWS::DataExchange::GetRevisionResponse, "GET", "/v1/data-sets/{DataSetId}/revisions/{RevisionId}", path_shape: "GetRevisionRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation returns information about all data grants.
    rest_operation list_data_grants, "ListDataGrants", ::AWS::DataExchange::ListDataGrantsRequest, ::AWS::DataExchange::ListDataGrantsResponse, "GET", "/v1/data-grants",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation lists a data set's revisions sorted by CreatedAt in
    # descending order.
    rest_operation list_data_set_revisions, "ListDataSetRevisions", ::AWS::DataExchange::ListDataSetRevisionsRequest, ::AWS::DataExchange::ListDataSetRevisionsResponse, "GET", "/v1/data-sets/{DataSetId}/revisions", path_shape: "ListDataSetRevisionsRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation lists your data sets. When listing by origin OWNED,
    # results are sorted by CreatedAt in descending order. When listing by
    # origin ENTITLED, there is no order.
    rest_operation list_data_sets, "ListDataSets", ::AWS::DataExchange::ListDataSetsRequest, ::AWS::DataExchange::ListDataSetsResponse, "GET", "/v1/data-sets",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation lists your event actions.
    rest_operation list_event_actions, "ListEventActions", ::AWS::DataExchange::ListEventActionsRequest, ::AWS::DataExchange::ListEventActionsResponse, "GET", "/v1/event-actions",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation lists your jobs sorted by CreatedAt in descending
    # order.
    rest_operation list_jobs, "ListJobs", ::AWS::DataExchange::ListJobsRequest, ::AWS::DataExchange::ListJobsResponse, "GET", "/v1/jobs",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation returns information about all received data grants.
    rest_operation list_received_data_grants, "ListReceivedDataGrants", ::AWS::DataExchange::ListReceivedDataGrantsRequest, ::AWS::DataExchange::ListReceivedDataGrantsResponse, "GET", "/v1/received-data-grants",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation lists a revision's assets sorted alphabetically in
    # descending order.
    rest_operation list_revision_assets, "ListRevisionAssets", ::AWS::DataExchange::ListRevisionAssetsRequest, ::AWS::DataExchange::ListRevisionAssetsResponse, "GET", "/v1/data-sets/{DataSetId}/revisions/{RevisionId}/assets", path_shape: "ListRevisionAssetsRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation lists the tags on the resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DataExchange::ListTagsForResourceRequest, ::AWS::DataExchange::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest"

    # This operation revokes subscribers' access to a revision.
    rest_operation revoke_revision, "RevokeRevision", ::AWS::DataExchange::RevokeRevisionRequest, ::AWS::DataExchange::RevokeRevisionResponse, "POST", "/v1/data-sets/{DataSetId}/revisions/{RevisionId}/revoke", path_shape: "RevokeRevisionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation invokes an API Gateway API asset. The request is
    # proxied to the provider’s API Gateway API.
    rest_operation send_api_asset, "SendApiAsset", ::AWS::DataExchange::SendApiAssetRequest, ::AWS::DataExchange::SendApiAssetResponse, "POST", "/v1", decode: :response,
      body: input.body, content_type: "text/plain",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api-fulfill."

    # The type of event associated with the data set.
    rest_operation send_data_set_notification, "SendDataSetNotification", ::AWS::DataExchange::SendDataSetNotificationRequest, ::AWS::DataExchange::SendDataSetNotificationResponse, "POST", "/v1/data-sets/{DataSetId}/notification", path_shape: "SendDataSetNotificationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # This operation starts a job.
    rest_operation start_job, "StartJob", ::AWS::DataExchange::StartJobRequest, ::AWS::DataExchange::StartJobResponse, "PATCH", "/v1/jobs/{JobId}", path_shape: "StartJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation tags a resource.
    rest_operation tag_resource, "TagResource", ::AWS::DataExchange::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json"

    # This operation removes one or more tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::DataExchange::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest"

    # This operation updates an asset.
    rest_operation update_asset, "UpdateAsset", ::AWS::DataExchange::UpdateAssetRequest, ::AWS::DataExchange::UpdateAssetResponse, "PATCH", "/v1/data-sets/{DataSetId}/revisions/{RevisionId}/assets/{AssetId}", path_shape: "UpdateAssetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation updates a data set.
    rest_operation update_data_set, "UpdateDataSet", ::AWS::DataExchange::UpdateDataSetRequest, ::AWS::DataExchange::UpdateDataSetResponse, "PATCH", "/v1/data-sets/{DataSetId}", path_shape: "UpdateDataSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation updates the event action.
    rest_operation update_event_action, "UpdateEventAction", ::AWS::DataExchange::UpdateEventActionRequest, ::AWS::DataExchange::UpdateEventActionResponse, "PATCH", "/v1/event-actions/{EventActionId}", path_shape: "UpdateEventActionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This operation updates a revision.
    rest_operation update_revision, "UpdateRevision", ::AWS::DataExchange::UpdateRevisionRequest, ::AWS::DataExchange::UpdateRevisionResponse, "PATCH", "/v1/data-sets/{DataSetId}/revisions/{RevisionId}", path_shape: "UpdateRevisionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_data_grants_pages(input : ListDataGrantsRequest) : ::Iterator(ListDataGrantsResponse)
      Paginators::ListDataGrants.new(self, input)
    end

    define_kwargs_overload(:list_data_grants_pages, ListDataGrantsRequest, ::Iterator(ListDataGrantsResponse))

    def list_data_grants_each_item(input : ListDataGrantsRequest) : ::Iterator(DataGrantSummaryEntry)
      list_data_grants_pages(input).flat_map do |page|
        page.data_grant_summaries || ::Array(DataGrantSummaryEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_grants_each_item, ListDataGrantsRequest, ::Iterator(DataGrantSummaryEntry))

    def list_data_set_revisions_pages(input : ListDataSetRevisionsRequest) : ::Iterator(ListDataSetRevisionsResponse)
      Paginators::ListDataSetRevisions.new(self, input)
    end

    define_kwargs_overload(:list_data_set_revisions_pages, ListDataSetRevisionsRequest, ::Iterator(ListDataSetRevisionsResponse))

    def list_data_set_revisions_each_item(input : ListDataSetRevisionsRequest) : ::Iterator(RevisionEntry)
      list_data_set_revisions_pages(input).flat_map do |page|
        page.revisions || ::Array(RevisionEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_set_revisions_each_item, ListDataSetRevisionsRequest, ::Iterator(RevisionEntry))

    def list_data_sets_pages(input : ListDataSetsRequest) : ::Iterator(ListDataSetsResponse)
      Paginators::ListDataSets.new(self, input)
    end

    define_kwargs_overload(:list_data_sets_pages, ListDataSetsRequest, ::Iterator(ListDataSetsResponse))

    def list_data_sets_each_item(input : ListDataSetsRequest) : ::Iterator(DataSetEntry)
      list_data_sets_pages(input).flat_map do |page|
        page.data_sets || ::Array(DataSetEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_sets_each_item, ListDataSetsRequest, ::Iterator(DataSetEntry))

    def list_event_actions_pages(input : ListEventActionsRequest) : ::Iterator(ListEventActionsResponse)
      Paginators::ListEventActions.new(self, input)
    end

    define_kwargs_overload(:list_event_actions_pages, ListEventActionsRequest, ::Iterator(ListEventActionsResponse))

    def list_event_actions_each_item(input : ListEventActionsRequest) : ::Iterator(EventActionEntry)
      list_event_actions_pages(input).flat_map do |page|
        page.event_actions || ::Array(EventActionEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_actions_each_item, ListEventActionsRequest, ::Iterator(EventActionEntry))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(JobEntry)
      list_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(JobEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(JobEntry))

    def list_received_data_grants_pages(input : ListReceivedDataGrantsRequest) : ::Iterator(ListReceivedDataGrantsResponse)
      Paginators::ListReceivedDataGrants.new(self, input)
    end

    define_kwargs_overload(:list_received_data_grants_pages, ListReceivedDataGrantsRequest, ::Iterator(ListReceivedDataGrantsResponse))

    def list_received_data_grants_each_item(input : ListReceivedDataGrantsRequest) : ::Iterator(ReceivedDataGrantSummariesEntry)
      list_received_data_grants_pages(input).flat_map do |page|
        page.data_grant_summaries || ::Array(ReceivedDataGrantSummariesEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_received_data_grants_each_item, ListReceivedDataGrantsRequest, ::Iterator(ReceivedDataGrantSummariesEntry))

    def list_revision_assets_pages(input : ListRevisionAssetsRequest) : ::Iterator(ListRevisionAssetsResponse)
      Paginators::ListRevisionAssets.new(self, input)
    end

    define_kwargs_overload(:list_revision_assets_pages, ListRevisionAssetsRequest, ::Iterator(ListRevisionAssetsResponse))

    def list_revision_assets_each_item(input : ListRevisionAssetsRequest) : ::Iterator(AssetEntry)
      list_revision_assets_pages(input).flat_map do |page|
        page.assets || ::Array(AssetEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_revision_assets_each_item, ListRevisionAssetsRequest, ::Iterator(AssetEntry))
    OPERATIONS = {
      {name: :accept_data_grant, input: AcceptDataGrantRequest, output: AcceptDataGrantResponse, kind: :request},
      {name: :cancel_job, input: CancelJobRequest, output: Nil, kind: :request},
      {name: :create_data_grant, input: CreateDataGrantRequest, output: CreateDataGrantResponse, kind: :request},
      {name: :create_data_set, input: CreateDataSetRequest, output: CreateDataSetResponse, kind: :request},
      {name: :create_event_action, input: CreateEventActionRequest, output: CreateEventActionResponse, kind: :request},
      {name: :create_job, input: CreateJobRequest, output: CreateJobResponse, kind: :request},
      {name: :create_revision, input: CreateRevisionRequest, output: CreateRevisionResponse, kind: :request},
      {name: :delete_asset, input: DeleteAssetRequest, output: Nil, kind: :request},
      {name: :delete_data_grant, input: DeleteDataGrantRequest, output: Nil, kind: :request},
      {name: :delete_data_set, input: DeleteDataSetRequest, output: Nil, kind: :request},
      {name: :delete_event_action, input: DeleteEventActionRequest, output: Nil, kind: :request},
      {name: :delete_revision, input: DeleteRevisionRequest, output: Nil, kind: :request},
      {name: :get_asset, input: GetAssetRequest, output: GetAssetResponse, kind: :request},
      {name: :get_data_grant, input: GetDataGrantRequest, output: GetDataGrantResponse, kind: :request},
      {name: :get_data_set, input: GetDataSetRequest, output: GetDataSetResponse, kind: :request},
      {name: :get_event_action, input: GetEventActionRequest, output: GetEventActionResponse, kind: :request},
      {name: :get_job, input: GetJobRequest, output: GetJobResponse, kind: :request},
      {name: :get_received_data_grant, input: GetReceivedDataGrantRequest, output: GetReceivedDataGrantResponse, kind: :request},
      {name: :get_revision, input: GetRevisionRequest, output: GetRevisionResponse, kind: :request},
      {name: :list_data_grants, input: ListDataGrantsRequest, output: ListDataGrantsResponse, kind: :request},
      {name: :list_data_set_revisions, input: ListDataSetRevisionsRequest, output: ListDataSetRevisionsResponse, kind: :request},
      {name: :list_data_sets, input: ListDataSetsRequest, output: ListDataSetsResponse, kind: :request},
      {name: :list_event_actions, input: ListEventActionsRequest, output: ListEventActionsResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_received_data_grants, input: ListReceivedDataGrantsRequest, output: ListReceivedDataGrantsResponse, kind: :request},
      {name: :list_revision_assets, input: ListRevisionAssetsRequest, output: ListRevisionAssetsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :revoke_revision, input: RevokeRevisionRequest, output: RevokeRevisionResponse, kind: :request},
      {name: :send_api_asset, input: SendApiAssetRequest, output: SendApiAssetResponse, kind: :request},
      {name: :send_data_set_notification, input: SendDataSetNotificationRequest, output: SendDataSetNotificationResponse, kind: :request},
      {name: :start_job, input: StartJobRequest, output: StartJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_asset, input: UpdateAssetRequest, output: UpdateAssetResponse, kind: :request},
      {name: :update_data_set, input: UpdateDataSetRequest, output: UpdateDataSetResponse, kind: :request},
      {name: :update_event_action, input: UpdateEventActionRequest, output: UpdateEventActionResponse, kind: :request},
      {name: :update_revision, input: UpdateRevisionRequest, output: UpdateRevisionResponse, kind: :request},
    }
  end
end
