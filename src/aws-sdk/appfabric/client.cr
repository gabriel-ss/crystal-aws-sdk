require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AppFabric
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "appfabric", sdk_id: "AppFabric")
    end

    private RETRYABLE_ERRORS_BATCHGETUSERACCESSTASKS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETUSERACCESSTASKS    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CONNECTAPPAUTHORIZATION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CONNECTAPPAUTHORIZATION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAPPAUTHORIZATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAPPAUTHORIZATION     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAPPBUNDLE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAPPBUNDLE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEINGESTION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEINGESTION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEINGESTIONDESTINATION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEINGESTIONDESTINATION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAPPAUTHORIZATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAPPAUTHORIZATION     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAPPBUNDLE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAPPBUNDLE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEINGESTION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEINGESTION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEINGESTIONDESTINATION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEINGESTIONDESTINATION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPAUTHORIZATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPAUTHORIZATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPBUNDLE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPBUNDLE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETINGESTION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETINGESTION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETINGESTIONDESTINATION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETINGESTIONDESTINATION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAPPAUTHORIZATIONS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAPPAUTHORIZATIONS      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAPPBUNDLES              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAPPBUNDLES             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTINGESTIONDESTINATIONS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTINGESTIONDESTINATIONS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTINGESTIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTINGESTIONS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTINGESTION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTINGESTION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTUSERACCESSTASKS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTUSERACCESSTASKS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPINGESTION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPINGESTION              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAPPAUTHORIZATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEAPPAUTHORIZATION     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEINGESTIONDESTINATION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEINGESTIONDESTINATION = ::Set(::String){"ThrottlingException"}
    # Gets user access details in a batch request.
    #
    # This action polls data from the tasks that are kicked off by the
    # `StartUserAccessTasks` action.
    rest_operation batch_get_user_access_tasks, "BatchGetUserAccessTasks", ::AWS::AppFabric::BatchGetUserAccessTasksRequest, ::AWS::AppFabric::BatchGetUserAccessTasksResponse, "POST", "/useraccess/batchget",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETUSERACCESSTASKS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETUSERACCESSTASKS}

    # Establishes a connection between Amazon Web Services AppFabric and an
    # application, which allows AppFabric to call the APIs of the
    # application.
    rest_operation connect_app_authorization, "ConnectAppAuthorization", ::AWS::AppFabric::ConnectAppAuthorizationRequest, ::AWS::AppFabric::ConnectAppAuthorizationResponse, "POST", "/appbundles/{appBundleIdentifier}/appauthorizations/{appAuthorizationIdentifier}/connect", path_shape: "ConnectAppAuthorizationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CONNECTAPPAUTHORIZATION, throttling_error_codes: THROTTLING_ERRORS_CONNECTAPPAUTHORIZATION}

    # Creates an app authorization within an app bundle, which allows
    # AppFabric to connect to an application.
    rest_operation create_app_authorization, "CreateAppAuthorization", ::AWS::AppFabric::CreateAppAuthorizationRequest, ::AWS::AppFabric::CreateAppAuthorizationResponse, "POST", "/appbundles/{appBundleIdentifier}/appauthorizations", path_shape: "CreateAppAuthorizationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAPPAUTHORIZATION, throttling_error_codes: THROTTLING_ERRORS_CREATEAPPAUTHORIZATION},
      idempotency_token: true

    # Creates an app bundle to collect data from an application using
    # AppFabric.
    rest_operation create_app_bundle, "CreateAppBundle", ::AWS::AppFabric::CreateAppBundleRequest, ::AWS::AppFabric::CreateAppBundleResponse, "POST", "/appbundles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAPPBUNDLE, throttling_error_codes: THROTTLING_ERRORS_CREATEAPPBUNDLE},
      idempotency_token: true

    # Creates a data ingestion for an application.
    rest_operation create_ingestion, "CreateIngestion", ::AWS::AppFabric::CreateIngestionRequest, ::AWS::AppFabric::CreateIngestionResponse, "POST", "/appbundles/{appBundleIdentifier}/ingestions", path_shape: "CreateIngestionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEINGESTION, throttling_error_codes: THROTTLING_ERRORS_CREATEINGESTION},
      idempotency_token: true

    # Creates an ingestion destination, which specifies how an application's
    # ingested data is processed by Amazon Web Services AppFabric and where
    # it's delivered.
    rest_operation create_ingestion_destination, "CreateIngestionDestination", ::AWS::AppFabric::CreateIngestionDestinationRequest, ::AWS::AppFabric::CreateIngestionDestinationResponse, "POST", "/appbundles/{appBundleIdentifier}/ingestions/{ingestionIdentifier}/ingestiondestinations", path_shape: "CreateIngestionDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEINGESTIONDESTINATION, throttling_error_codes: THROTTLING_ERRORS_CREATEINGESTIONDESTINATION},
      idempotency_token: true

    # Deletes an app authorization. You must delete the associated ingestion
    # before you can delete an app authorization.
    rest_operation delete_app_authorization, "DeleteAppAuthorization", ::AWS::AppFabric::DeleteAppAuthorizationRequest, ::AWS::AppFabric::DeleteAppAuthorizationResponse, "DELETE", "/appbundles/{appBundleIdentifier}/appauthorizations/{appAuthorizationIdentifier}", path_shape: "DeleteAppAuthorizationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAPPAUTHORIZATION, throttling_error_codes: THROTTLING_ERRORS_DELETEAPPAUTHORIZATION}

    # Deletes an app bundle. You must delete all associated app
    # authorizations before you can delete an app bundle.
    rest_operation delete_app_bundle, "DeleteAppBundle", ::AWS::AppFabric::DeleteAppBundleRequest, ::AWS::AppFabric::DeleteAppBundleResponse, "DELETE", "/appbundles/{appBundleIdentifier}", path_shape: "DeleteAppBundleRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAPPBUNDLE, throttling_error_codes: THROTTLING_ERRORS_DELETEAPPBUNDLE}

    # Deletes an ingestion. You must stop (disable) the ingestion and you
    # must delete all associated ingestion destinations before you can
    # delete an app ingestion.
    rest_operation delete_ingestion, "DeleteIngestion", ::AWS::AppFabric::DeleteIngestionRequest, ::AWS::AppFabric::DeleteIngestionResponse, "DELETE", "/appbundles/{appBundleIdentifier}/ingestions/{ingestionIdentifier}", path_shape: "DeleteIngestionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINGESTION, throttling_error_codes: THROTTLING_ERRORS_DELETEINGESTION}

    # Deletes an ingestion destination.
    #
    # This deletes the association between an ingestion and it's
    # destination. It doesn't delete previously ingested data or the storage
    # destination, such as the Amazon S3 bucket where the data is delivered.
    # If the ingestion destination is deleted while the associated ingestion
    # is enabled, the ingestion will fail and is eventually disabled.
    rest_operation delete_ingestion_destination, "DeleteIngestionDestination", ::AWS::AppFabric::DeleteIngestionDestinationRequest, ::AWS::AppFabric::DeleteIngestionDestinationResponse, "DELETE", "/appbundles/{appBundleIdentifier}/ingestions/{ingestionIdentifier}/ingestiondestinations/{ingestionDestinationIdentifier}", path_shape: "DeleteIngestionDestinationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINGESTIONDESTINATION, throttling_error_codes: THROTTLING_ERRORS_DELETEINGESTIONDESTINATION}

    # Returns information about an app authorization.
    rest_operation get_app_authorization, "GetAppAuthorization", ::AWS::AppFabric::GetAppAuthorizationRequest, ::AWS::AppFabric::GetAppAuthorizationResponse, "GET", "/appbundles/{appBundleIdentifier}/appauthorizations/{appAuthorizationIdentifier}", path_shape: "GetAppAuthorizationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPAUTHORIZATION, throttling_error_codes: THROTTLING_ERRORS_GETAPPAUTHORIZATION}

    # Returns information about an app bundle.
    rest_operation get_app_bundle, "GetAppBundle", ::AWS::AppFabric::GetAppBundleRequest, ::AWS::AppFabric::GetAppBundleResponse, "GET", "/appbundles/{appBundleIdentifier}", path_shape: "GetAppBundleRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPBUNDLE, throttling_error_codes: THROTTLING_ERRORS_GETAPPBUNDLE}

    # Returns information about an ingestion.
    rest_operation get_ingestion, "GetIngestion", ::AWS::AppFabric::GetIngestionRequest, ::AWS::AppFabric::GetIngestionResponse, "GET", "/appbundles/{appBundleIdentifier}/ingestions/{ingestionIdentifier}", path_shape: "GetIngestionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINGESTION, throttling_error_codes: THROTTLING_ERRORS_GETINGESTION}

    # Returns information about an ingestion destination.
    rest_operation get_ingestion_destination, "GetIngestionDestination", ::AWS::AppFabric::GetIngestionDestinationRequest, ::AWS::AppFabric::GetIngestionDestinationResponse, "GET", "/appbundles/{appBundleIdentifier}/ingestions/{ingestionIdentifier}/ingestiondestinations/{ingestionDestinationIdentifier}", path_shape: "GetIngestionDestinationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINGESTIONDESTINATION, throttling_error_codes: THROTTLING_ERRORS_GETINGESTIONDESTINATION}

    # Returns a list of all app authorizations configured for an app bundle.
    rest_operation list_app_authorizations, "ListAppAuthorizations", ::AWS::AppFabric::ListAppAuthorizationsRequest, ::AWS::AppFabric::ListAppAuthorizationsResponse, "GET", "/appbundles/{appBundleIdentifier}/appauthorizations", path_shape: "ListAppAuthorizationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAPPAUTHORIZATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTAPPAUTHORIZATIONS}

    # Returns a list of app bundles.
    rest_operation list_app_bundles, "ListAppBundles", ::AWS::AppFabric::ListAppBundlesRequest, ::AWS::AppFabric::ListAppBundlesResponse, "GET", "/appbundles",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAPPBUNDLES, throttling_error_codes: THROTTLING_ERRORS_LISTAPPBUNDLES}

    # Returns a list of all ingestion destinations configured for an
    # ingestion.
    rest_operation list_ingestion_destinations, "ListIngestionDestinations", ::AWS::AppFabric::ListIngestionDestinationsRequest, ::AWS::AppFabric::ListIngestionDestinationsResponse, "GET", "/appbundles/{appBundleIdentifier}/ingestions/{ingestionIdentifier}/ingestiondestinations", path_shape: "ListIngestionDestinationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINGESTIONDESTINATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTINGESTIONDESTINATIONS}

    # Returns a list of all ingestions configured for an app bundle.
    rest_operation list_ingestions, "ListIngestions", ::AWS::AppFabric::ListIngestionsRequest, ::AWS::AppFabric::ListIngestionsResponse, "GET", "/appbundles/{appBundleIdentifier}/ingestions", path_shape: "ListIngestionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINGESTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTINGESTIONS}

    # Returns a list of tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AppFabric::ListTagsForResourceRequest, ::AWS::AppFabric::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Starts (enables) an ingestion, which collects data from an
    # application.
    rest_operation start_ingestion, "StartIngestion", ::AWS::AppFabric::StartIngestionRequest, ::AWS::AppFabric::StartIngestionResponse, "POST", "/appbundles/{appBundleIdentifier}/ingestions/{ingestionIdentifier}/start", path_shape: "StartIngestionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTINGESTION, throttling_error_codes: THROTTLING_ERRORS_STARTINGESTION}

    # Starts the tasks to search user access status for a specific email
    # address.
    #
    # The tasks are stopped when the user access status data is found. The
    # tasks are terminated when the API calls to the application time out.
    rest_operation start_user_access_tasks, "StartUserAccessTasks", ::AWS::AppFabric::StartUserAccessTasksRequest, ::AWS::AppFabric::StartUserAccessTasksResponse, "POST", "/useraccess/start",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTUSERACCESSTASKS, throttling_error_codes: THROTTLING_ERRORS_STARTUSERACCESSTASKS}

    # Stops (disables) an ingestion.
    rest_operation stop_ingestion, "StopIngestion", ::AWS::AppFabric::StopIngestionRequest, ::AWS::AppFabric::StopIngestionResponse, "POST", "/appbundles/{appBundleIdentifier}/ingestions/{ingestionIdentifier}/stop", path_shape: "StopIngestionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPINGESTION, throttling_error_codes: THROTTLING_ERRORS_STOPINGESTION}

    # Assigns one or more tags (key-value pairs) to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::AppFabric::TagResourceRequest, ::AWS::AppFabric::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes a tag or tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::AppFabric::UntagResourceRequest, ::AWS::AppFabric::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates an app authorization within an app bundle, which allows
    # AppFabric to connect to an application.
    #
    # If the app authorization was in a `connected` state, updating the app
    # authorization will set it back to a `PendingConnect` state.
    rest_operation update_app_authorization, "UpdateAppAuthorization", ::AWS::AppFabric::UpdateAppAuthorizationRequest, ::AWS::AppFabric::UpdateAppAuthorizationResponse, "PATCH", "/appbundles/{appBundleIdentifier}/appauthorizations/{appAuthorizationIdentifier}", path_shape: "UpdateAppAuthorizationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAPPAUTHORIZATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEAPPAUTHORIZATION}

    # Updates an ingestion destination, which specifies how an application's
    # ingested data is processed by Amazon Web Services AppFabric and where
    # it's delivered.
    rest_operation update_ingestion_destination, "UpdateIngestionDestination", ::AWS::AppFabric::UpdateIngestionDestinationRequest, ::AWS::AppFabric::UpdateIngestionDestinationResponse, "PATCH", "/appbundles/{appBundleIdentifier}/ingestions/{ingestionIdentifier}/ingestiondestinations/{ingestionDestinationIdentifier}", path_shape: "UpdateIngestionDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEINGESTIONDESTINATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEINGESTIONDESTINATION}

    def list_app_authorizations_pages(input : ListAppAuthorizationsRequest) : ::Iterator(ListAppAuthorizationsResponse)
      Paginators::ListAppAuthorizations.new(self, input)
    end

    define_kwargs_overload(:list_app_authorizations_pages, ListAppAuthorizationsRequest, ::Iterator(ListAppAuthorizationsResponse))

    def list_app_authorizations_each_item(input : ListAppAuthorizationsRequest) : ::Iterator(AppAuthorizationSummary)
      list_app_authorizations_pages(input).flat_map do |page|
        page.app_authorization_summary_list || ::Array(AppAuthorizationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_authorizations_each_item, ListAppAuthorizationsRequest, ::Iterator(AppAuthorizationSummary))

    def list_app_bundles_pages(input : ListAppBundlesRequest) : ::Iterator(ListAppBundlesResponse)
      Paginators::ListAppBundles.new(self, input)
    end

    define_kwargs_overload(:list_app_bundles_pages, ListAppBundlesRequest, ::Iterator(ListAppBundlesResponse))

    def list_app_bundles_each_item(input : ListAppBundlesRequest) : ::Iterator(AppBundleSummary)
      list_app_bundles_pages(input).flat_map do |page|
        page.app_bundle_summary_list || ::Array(AppBundleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_bundles_each_item, ListAppBundlesRequest, ::Iterator(AppBundleSummary))

    def list_ingestion_destinations_pages(input : ListIngestionDestinationsRequest) : ::Iterator(ListIngestionDestinationsResponse)
      Paginators::ListIngestionDestinations.new(self, input)
    end

    define_kwargs_overload(:list_ingestion_destinations_pages, ListIngestionDestinationsRequest, ::Iterator(ListIngestionDestinationsResponse))

    def list_ingestion_destinations_each_item(input : ListIngestionDestinationsRequest) : ::Iterator(IngestionDestinationSummary)
      list_ingestion_destinations_pages(input).flat_map do |page|
        page.ingestion_destinations || ::Array(IngestionDestinationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ingestion_destinations_each_item, ListIngestionDestinationsRequest, ::Iterator(IngestionDestinationSummary))

    def list_ingestions_pages(input : ListIngestionsRequest) : ::Iterator(ListIngestionsResponse)
      Paginators::ListIngestions.new(self, input)
    end

    define_kwargs_overload(:list_ingestions_pages, ListIngestionsRequest, ::Iterator(ListIngestionsResponse))

    def list_ingestions_each_item(input : ListIngestionsRequest) : ::Iterator(IngestionSummary)
      list_ingestions_pages(input).flat_map do |page|
        page.ingestions || ::Array(IngestionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ingestions_each_item, ListIngestionsRequest, ::Iterator(IngestionSummary))
    OPERATIONS = {
      {name: :batch_get_user_access_tasks, input: BatchGetUserAccessTasksRequest, output: BatchGetUserAccessTasksResponse, kind: :request},
      {name: :connect_app_authorization, input: ConnectAppAuthorizationRequest, output: ConnectAppAuthorizationResponse, kind: :request},
      {name: :create_app_authorization, input: CreateAppAuthorizationRequest, output: CreateAppAuthorizationResponse, kind: :request},
      {name: :create_app_bundle, input: CreateAppBundleRequest, output: CreateAppBundleResponse, kind: :request},
      {name: :create_ingestion, input: CreateIngestionRequest, output: CreateIngestionResponse, kind: :request},
      {name: :create_ingestion_destination, input: CreateIngestionDestinationRequest, output: CreateIngestionDestinationResponse, kind: :request},
      {name: :delete_app_authorization, input: DeleteAppAuthorizationRequest, output: DeleteAppAuthorizationResponse, kind: :request},
      {name: :delete_app_bundle, input: DeleteAppBundleRequest, output: DeleteAppBundleResponse, kind: :request},
      {name: :delete_ingestion, input: DeleteIngestionRequest, output: DeleteIngestionResponse, kind: :request},
      {name: :delete_ingestion_destination, input: DeleteIngestionDestinationRequest, output: DeleteIngestionDestinationResponse, kind: :request},
      {name: :get_app_authorization, input: GetAppAuthorizationRequest, output: GetAppAuthorizationResponse, kind: :request},
      {name: :get_app_bundle, input: GetAppBundleRequest, output: GetAppBundleResponse, kind: :request},
      {name: :get_ingestion, input: GetIngestionRequest, output: GetIngestionResponse, kind: :request},
      {name: :get_ingestion_destination, input: GetIngestionDestinationRequest, output: GetIngestionDestinationResponse, kind: :request},
      {name: :list_app_authorizations, input: ListAppAuthorizationsRequest, output: ListAppAuthorizationsResponse, kind: :request},
      {name: :list_app_bundles, input: ListAppBundlesRequest, output: ListAppBundlesResponse, kind: :request},
      {name: :list_ingestion_destinations, input: ListIngestionDestinationsRequest, output: ListIngestionDestinationsResponse, kind: :request},
      {name: :list_ingestions, input: ListIngestionsRequest, output: ListIngestionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_ingestion, input: StartIngestionRequest, output: StartIngestionResponse, kind: :request},
      {name: :start_user_access_tasks, input: StartUserAccessTasksRequest, output: StartUserAccessTasksResponse, kind: :request},
      {name: :stop_ingestion, input: StopIngestionRequest, output: StopIngestionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_app_authorization, input: UpdateAppAuthorizationRequest, output: UpdateAppAuthorizationResponse, kind: :request},
      {name: :update_ingestion_destination, input: UpdateIngestionDestinationRequest, output: UpdateIngestionDestinationResponse, kind: :request},
    }
  end
end
