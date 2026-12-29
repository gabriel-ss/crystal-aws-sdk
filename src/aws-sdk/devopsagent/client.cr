require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DevOpsAgent
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("aidevops", config, sdk_id: "DevOps Agent")
    end

    private RETRYABLE_ERRORS_CREATEASSET                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEASSETFILE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEBACKLOGTASK                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECHAT                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETRIGGER                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEASSET                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEASSETFILE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETRIGGER                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCOUNTUSAGE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETASSET                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETASSETCONTENT                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETASSETFILE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETBACKLOGTASK                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCHAT                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETRECOMMENDATION                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETTRIGGER                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTASSETFILES                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTASSETS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTASSETTYPES                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTASSETVERSIONS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBACKLOGTASKS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCHATS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEXECUTIONS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGOALS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTJOURNALRECORDS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPENDINGMESSAGES                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRECOMMENDATIONS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTRIGGERS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SENDMESSAGE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAPPROVALACTION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEASSET                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEASSETFILE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEBACKLOGTASK                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECHAT                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEGOAL                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERECOMMENDATION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATETRIGGER                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAGENTSPACE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETAGENTSPACE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAGENTSPACE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAGENTSPACE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DISABLEOPERATORAPP                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ENABLEOPERATORAPP                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETOPERATORAPP                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEOPERATORAPPIDPCONFIG         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAGENTSPACES                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATESERVICE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETASSOCIATION                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEASSOCIATION                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATESERVICE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWEBHOOKS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTASSOCIATIONS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_VALIDATEAWSASSOCIATIONS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEPRIVATECONNECTION          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPRIVATECONNECTION            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPRIVATECONNECTION            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPRIVATECONNECTIONS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPRIVATECONNECTIONCERTIFICATE = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REGISTERSERVICE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DEREGISTERSERVICE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICES                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Creates a new asset in the specified agent space
    rest_operation create_asset, "CreateAsset", ::AWS::DevOpsAgent::CreateAssetRequest, ::AWS::DevOpsAgent::CreateAssetResponse, "POST", "/asset/agent-space/{agentSpaceId}/assets", path_shape: "CreateAssetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEASSET},
      host_prefix: "dp.",
      idempotency_token: true

    # Creates a file in an asset
    rest_operation create_asset_file, "CreateAssetFile", ::AWS::DevOpsAgent::CreateAssetFileRequest, ::AWS::DevOpsAgent::CreateAssetFileResponse, "POST", "/asset/agent-space/{agentSpaceId}/assets/{assetId}/files/{path+}", path_shape: "CreateAssetFileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ContentSizeExceededException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEASSETFILE},
      host_prefix: "dp.",
      idempotency_token: true

    # Creates a new backlog task in the specified agent space
    rest_operation create_backlog_task, "CreateBacklogTask", ::AWS::DevOpsAgent::CreateBacklogTaskRequest, ::AWS::DevOpsAgent::CreateBacklogTaskResponse, "POST", "/backlog/agent-space/{agentSpaceId}/tasks", path_shape: "CreateBacklogTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEBACKLOGTASK},
      host_prefix: "dp.",
      idempotency_token: true

    # Creates a new chat execution in the specified agent space
    rest_operation create_chat, "CreateChat", ::AWS::DevOpsAgent::CreateChatRequest, ::AWS::DevOpsAgent::CreateChatResponse, "POST", "/agents/agent-space/{agentSpaceId}/chat/create", path_shape: "CreateChatRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECHAT},
      host_prefix: "dp."

    # Creates a new Trigger in the specified agent space
    rest_operation create_trigger, "CreateTrigger", ::AWS::DevOpsAgent::CreateTriggerRequest, ::AWS::DevOpsAgent::CreateTriggerResponse, "POST", "/trigger/agent-space/{agentSpaceId}/triggers", path_shape: "CreateTriggerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETRIGGER},
      host_prefix: "dp.",
      idempotency_token: true

    # Deletes an asset and all its files from the specified agent space
    rest_operation delete_asset, "DeleteAsset", ::AWS::DevOpsAgent::DeleteAssetRequest, ::AWS::DevOpsAgent::DeleteAssetResponse, "DELETE", "/asset/agent-space/{agentSpaceId}/assets/{assetId}", path_shape: "DeleteAssetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEASSET},
      host_prefix: "dp."

    # Deletes a file from an asset
    rest_operation delete_asset_file, "DeleteAssetFile", ::AWS::DevOpsAgent::DeleteAssetFileRequest, ::AWS::DevOpsAgent::DeleteAssetFileResponse, "DELETE", "/asset/agent-space/{agentSpaceId}/assets/{assetId}/files/{path+}", path_shape: "DeleteAssetFileRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEASSETFILE},
      host_prefix: "dp."

    # Deletes a Trigger from the specified agent space
    rest_operation delete_trigger, "DeleteTrigger", ::AWS::DevOpsAgent::DeleteTriggerRequest, ::AWS::DevOpsAgent::DeleteTriggerResponse, "DELETE", "/trigger/agent-space/{agentSpaceId}/triggers/{triggerId}", path_shape: "DeleteTriggerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETRIGGER},
      host_prefix: "dp."

    # Retrieves monthly account usage metrics and limits for the AWS
    # account.
    rest_operation get_account_usage, "GetAccountUsage", ::AWS::DevOpsAgent::GetAccountUsageRequest, ::AWS::DevOpsAgent::GetAccountUsageResponse, "GET", "/usage/account",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCOUNTUSAGE},
      host_prefix: "dp."

    # Gets an asset from the specified agent space
    rest_operation get_asset, "GetAsset", ::AWS::DevOpsAgent::GetAssetRequest, ::AWS::DevOpsAgent::GetAssetResponse, "GET", "/asset/agent-space/{agentSpaceId}/assets/{assetId}", path_shape: "GetAssetRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETASSET},
      host_prefix: "dp."

    # Gets an asset's content as a zip bundle
    rest_operation get_asset_content, "GetAssetContent", ::AWS::DevOpsAgent::GetAssetContentRequest, ::AWS::DevOpsAgent::GetAssetContentResponse, "GET", "/asset/agent-space/{agentSpaceId}/assets/{assetId}/content", path_shape: "GetAssetContentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETASSETCONTENT},
      host_prefix: "dp."

    # Gets a file from an asset
    rest_operation get_asset_file, "GetAssetFile", ::AWS::DevOpsAgent::GetAssetFileRequest, ::AWS::DevOpsAgent::GetAssetFileResponse, "GET", "/asset/agent-space/{agentSpaceId}/assets/{assetId}/files/{path+}", path_shape: "GetAssetFileRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETASSETFILE},
      host_prefix: "dp."

    # Gets a backlog task for the specified agent space and task id
    rest_operation get_backlog_task, "GetBacklogTask", ::AWS::DevOpsAgent::GetBacklogTaskRequest, ::AWS::DevOpsAgent::GetBacklogTaskResponse, "GET", "/backlog/agent-space/{agentSpaceId}/tasks/{taskId}", path_shape: "GetBacklogTaskRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBACKLOGTASK},
      host_prefix: "dp."

    # Retrieves the details of a chat execution, including its execution ID,
    # summary, timestamps, and archive status.
    rest_operation get_chat, "GetChat", ::AWS::DevOpsAgent::GetChatRequest, ::AWS::DevOpsAgent::GetChatResponse, "GET", "/agents/agent-space/{agentSpaceId}/chat/get/{executionId}", path_shape: "GetChatRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCHAT},
      host_prefix: "dp."

    # Retrieves a specific recommendation by its ID
    rest_operation get_recommendation, "GetRecommendation", ::AWS::DevOpsAgent::GetRecommendationRequest, ::AWS::DevOpsAgent::GetRecommendationResponse, "GET", "/backlog/agent-space/{agentSpaceId}/recommendations/{recommendationId}", path_shape: "GetRecommendationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRECOMMENDATION},
      host_prefix: "dp."

    # Gets a Trigger from the specified agent space
    rest_operation get_trigger, "GetTrigger", ::AWS::DevOpsAgent::GetTriggerRequest, ::AWS::DevOpsAgent::GetTriggerResponse, "GET", "/trigger/agent-space/{agentSpaceId}/triggers/{triggerId}", path_shape: "GetTriggerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTRIGGER},
      host_prefix: "dp."

    # Lists files in an asset
    rest_operation list_asset_files, "ListAssetFiles", ::AWS::DevOpsAgent::ListAssetFilesRequest, ::AWS::DevOpsAgent::ListAssetFilesResponse, "GET", "/asset/agent-space/{agentSpaceId}/assets/{assetId}/files", path_shape: "ListAssetFilesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTASSETFILES},
      host_prefix: "dp."

    # Lists assets in the specified agent space
    rest_operation list_assets, "ListAssets", ::AWS::DevOpsAgent::ListAssetsRequest, ::AWS::DevOpsAgent::ListAssetsResponse, "GET", "/asset/agent-space/{agentSpaceId}/assets", path_shape: "ListAssetsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTASSETS},
      host_prefix: "dp."

    # Lists the supported asset types
    rest_operation list_asset_types, "ListAssetTypes", ::AWS::DevOpsAgent::ListAssetTypesRequest, ::AWS::DevOpsAgent::ListAssetTypesResponse, "GET", "/asset/types",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTASSETTYPES},
      host_prefix: "dp."

    # Lists versions of an asset in the specified agent space
    rest_operation list_asset_versions, "ListAssetVersions", ::AWS::DevOpsAgent::ListAssetVersionsRequest, ::AWS::DevOpsAgent::ListAssetVersionsResponse, "GET", "/asset/agent-space/{agentSpaceId}/assets/{assetId}/versions", path_shape: "ListAssetVersionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTASSETVERSIONS},
      host_prefix: "dp."

    # Lists backlog tasks in the specified agent space with optional
    # filtering and sorting
    rest_operation list_backlog_tasks, "ListBacklogTasks", ::AWS::DevOpsAgent::ListBacklogTasksRequest, ::AWS::DevOpsAgent::ListBacklogTasksResponse, "POST", "/backlog/agent-space/{agentSpaceId}/tasks/list", path_shape: "ListBacklogTasksRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBACKLOGTASKS},
      host_prefix: "dp."

    # Retrieves a paginated list of the user's recent chat executions
    rest_operation list_chats, "ListChats", ::AWS::DevOpsAgent::ListChatsRequest, ::AWS::DevOpsAgent::ListChatsResponse, "GET", "/agents/agent-space/{agentSpaceId}/chat/list", path_shape: "ListChatsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCHATS},
      host_prefix: "dp."

    # List executions
    rest_operation list_executions, "ListExecutions", ::AWS::DevOpsAgent::ListExecutionsRequest, ::AWS::DevOpsAgent::ListExecutionsResponse, "POST", "/journal/agent-space/{agentSpaceId}/executions", path_shape: "ListExecutionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEXECUTIONS},
      host_prefix: "dp."

    # Lists goals in the specified agent space with optional filtering
    rest_operation list_goals, "ListGoals", ::AWS::DevOpsAgent::ListGoalsRequest, ::AWS::DevOpsAgent::ListGoalsResponse, "POST", "/backlog/agent-space/{agentSpaceId}/goals/list", path_shape: "ListGoalsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGOALS},
      host_prefix: "dp."

    # List journal records for a specific execution
    rest_operation list_journal_records, "ListJournalRecords", ::AWS::DevOpsAgent::ListJournalRecordsRequest, ::AWS::DevOpsAgent::ListJournalRecordsResponse, "POST", "/journal/agent-space/{agentSpaceId}/journalRecords", path_shape: "ListJournalRecordsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTJOURNALRECORDS},
      host_prefix: "dp."

    # List pending messages for a specific execution.
    rest_operation list_pending_messages, "ListPendingMessages", ::AWS::DevOpsAgent::ListPendingMessagesRequest, ::AWS::DevOpsAgent::ListPendingMessagesResponse, "POST", "/agents/agent-space/{agentSpaceId}/pendingMessages", path_shape: "ListPendingMessagesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPENDINGMESSAGES},
      host_prefix: "dp."

    # Lists recommendations for the specified agent space
    rest_operation list_recommendations, "ListRecommendations", ::AWS::DevOpsAgent::ListRecommendationsRequest, ::AWS::DevOpsAgent::ListRecommendationsResponse, "POST", "/backlog/agent-space/{agentSpaceId}/recommendations/list", path_shape: "ListRecommendationsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRECOMMENDATIONS},
      host_prefix: "dp."

    # Lists tags for the specified AWS Ops Agent resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DevOpsAgent::ListTagsForResourceRequest, ::AWS::DevOpsAgent::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE},
      host_prefix: "cp."

    # Lists Triggers in the specified agent space
    rest_operation list_triggers, "ListTriggers", ::AWS::DevOpsAgent::ListTriggersRequest, ::AWS::DevOpsAgent::ListTriggersResponse, "GET", "/trigger/agent-space/{agentSpaceId}/triggers", path_shape: "ListTriggersRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTRIGGERS},
      host_prefix: "dp."

    # Sends a chat message and streams the response for the specified agent
    # space execution
    def send_message(input : SendMessageRequest, &__user_block : ::AWS::DevOpsAgent::SendMessageResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/agents/agent-space/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.agent_space_id, "SendMessageRequest", "agent_space_id"))), "/chat/sendMessage"}.join("")
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "SendMessage", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true, event_stream: true, retryable_error_codes: RETRYABLE_ERRORS_SENDMESSAGE), endpoint_params: ::AWS::DevOpsAgent::Client::EndpointParams.new, static_endpoint_params: ::AWS::DevOpsAgent::Client::EndpointParams.new, host_prefix: "dp.") do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "responseCreated"
              ::AWS::DevOpsAgent::SendMessageEvents::Variants::ResponseCreated.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::DevOpsAgent::SendMessageEvents::Type?)
            when "responseInProgress"
              ::AWS::DevOpsAgent::SendMessageEvents::Variants::ResponseInProgress.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::DevOpsAgent::SendMessageEvents::Type?)
            when "responseCompleted"
              ::AWS::DevOpsAgent::SendMessageEvents::Variants::ResponseCompleted.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::DevOpsAgent::SendMessageEvents::Type?)
            when "responseFailed"
              ::AWS::DevOpsAgent::SendMessageEvents::Variants::ResponseFailed.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::DevOpsAgent::SendMessageEvents::Type?)
            when "summary"
              ::AWS::DevOpsAgent::SendMessageEvents::Variants::Summary.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::DevOpsAgent::SendMessageEvents::Type?)
            when "heartbeat"
              ::AWS::DevOpsAgent::SendMessageEvents::Variants::Heartbeat.new(::AWS::DevOpsAgent::SendMessageHeartbeatEvent.new).as(::AWS::DevOpsAgent::SendMessageEvents::Type?)
            when "contentBlockStart"
              ::AWS::DevOpsAgent::SendMessageEvents::Variants::ContentBlockStart.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::DevOpsAgent::SendMessageEvents::Type?)
            when "contentBlockDelta"
              ::AWS::DevOpsAgent::SendMessageEvents::Variants::ContentBlockDelta.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::DevOpsAgent::SendMessageEvents::Type?)
            when "contentBlockStop"
              ::AWS::DevOpsAgent::SendMessageEvents::Variants::ContentBlockStop.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::DevOpsAgent::SendMessageEvents::Type?)
            else ::AWS::DevOpsAgent::SendMessageEvents::Unknown.new.as(::AWS::DevOpsAgent::SendMessageEvents::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::DevOpsAgent::SendMessageEvents::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::DevOpsAgent::SendMessageResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "ConflictException"             then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          when "ContentSizeExceededException"  then raise ContentSizeExceededException.from_response(__response, __err_body)
          when "InvalidParameterException"     then raise InvalidParameterException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:send_message, ::AWS::DevOpsAgent::SendMessageRequest, ::AWS::DevOpsAgent::SendMessageResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _send_message_request_parts(input : SendMessageRequest) : ::AWS::PreparedRequest(::AWS::DevOpsAgent::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/agents/agent-space/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.agent_space_id, "SendMessageRequest", "agent_space_id"))), "/chat/sendMessage"}.join("")
      ::AWS::PreparedRequest(::AWS::DevOpsAgent::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "SendMessage",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::DevOpsAgent::Client::EndpointParams.new,
        host_prefix: "dp.",
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Adds or overwrites tags for the specified AWS Ops Agent resource.
    rest_operation tag_resource, "TagResource", ::AWS::DevOpsAgent::TagResourceRequest, ::AWS::DevOpsAgent::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE},
      host_prefix: "cp."

    # Removes tags from the specified AWS Ops Agent resource.
    rest_operation untag_resource, "UntagResource", ::AWS::DevOpsAgent::UntagResourceRequest, ::AWS::DevOpsAgent::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE},
      host_prefix: "cp."

    # Updates an approval request with the terminal decision (APPROVED or
    # REJECTED). A single operation handles both verbs via the action enum.
    rest_operation update_approval_action, "UpdateApprovalAction", ::AWS::DevOpsAgent::UpdateApprovalActionRequest, ::AWS::DevOpsAgent::UpdateApprovalActionResponse, "POST", "/agents/agent-space/{agentSpaceId}/approvals/{approvalId}/update-action", path_shape: "UpdateApprovalActionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAPPROVALACTION},
      host_prefix: "dp."

    # Updates an asset in the specified agent space
    rest_operation update_asset, "UpdateAsset", ::AWS::DevOpsAgent::UpdateAssetRequest, ::AWS::DevOpsAgent::UpdateAssetResponse, "PATCH", "/asset/agent-space/{agentSpaceId}/assets/{assetId}", path_shape: "UpdateAssetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEASSET},
      host_prefix: "dp.",
      idempotency_token: true

    # Updates a file in an asset
    rest_operation update_asset_file, "UpdateAssetFile", ::AWS::DevOpsAgent::UpdateAssetFileRequest, ::AWS::DevOpsAgent::UpdateAssetFileResponse, "PATCH", "/asset/agent-space/{agentSpaceId}/assets/{assetId}/files/{path+}", path_shape: "UpdateAssetFileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ContentSizeExceededException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEASSETFILE},
      host_prefix: "dp.",
      idempotency_token: true

    # Update an existing backlog task.
    rest_operation update_backlog_task, "UpdateBacklogTask", ::AWS::DevOpsAgent::UpdateBacklogTaskRequest, ::AWS::DevOpsAgent::UpdateBacklogTaskResponse, "PATCH", "/backlog/agent-space/{agentSpaceId}/tasks/{taskId}", path_shape: "UpdateBacklogTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEBACKLOGTASK},
      host_prefix: "dp.",
      idempotency_token: true

    # Updates a chat execution. You can use this operation to change the
    # chat execution's summary or to archive or unarchive it.
    #
    # Archiving a chat execution hides it from the default chat list.
    # Unarchiving a chat execution restores it to the default chat list.
    rest_operation update_chat, "UpdateChat", ::AWS::DevOpsAgent::UpdateChatRequest, ::AWS::DevOpsAgent::UpdateChatResponse, "PATCH", "/agents/agent-space/{agentSpaceId}/chat/{executionId}", path_shape: "UpdateChatRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECHAT},
      host_prefix: "dp.",
      idempotency_token: true

    # Update an existing goal
    rest_operation update_goal, "UpdateGoal", ::AWS::DevOpsAgent::UpdateGoalRequest, ::AWS::DevOpsAgent::UpdateGoalResponse, "PATCH", "/backlog/agent-space/{agentSpaceId}/goals/{goalId}", path_shape: "UpdateGoalRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEGOAL},
      host_prefix: "dp.",
      idempotency_token: true

    # Updates an existing recommendation with new content, status, or
    # metadata
    rest_operation update_recommendation, "UpdateRecommendation", ::AWS::DevOpsAgent::UpdateRecommendationRequest, ::AWS::DevOpsAgent::UpdateRecommendationResponse, "PATCH", "/backlog/agent-space/{agentSpaceId}/recommendations/{recommendationId}", path_shape: "UpdateRecommendationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERECOMMENDATION},
      host_prefix: "dp.",
      idempotency_token: true

    # Updates the status of an existing Trigger
    rest_operation update_trigger, "UpdateTrigger", ::AWS::DevOpsAgent::UpdateTriggerRequest, ::AWS::DevOpsAgent::UpdateTriggerResponse, "PATCH", "/trigger/agent-space/{agentSpaceId}/triggers/{triggerId}", path_shape: "UpdateTriggerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATETRIGGER},
      host_prefix: "dp.",
      idempotency_token: true

    # Creates a new AgentSpace with the specified name and description.
    # Duplicate space names are allowed.
    rest_operation create_agent_space, "CreateAgentSpace", ::AWS::DevOpsAgent::CreateAgentSpaceRequest, ::AWS::DevOpsAgent::CreateAgentSpaceResponse, "POST", "/v1/agentspaces",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, InvalidParameterException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, ContentSizeExceededException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEAGENTSPACE},
      host_prefix: "cp.",
      idempotency_token: true

    # Retrieves detailed information about a specific AgentSpace.
    rest_operation get_agent_space, "GetAgentSpace", ::AWS::DevOpsAgent::GetAgentSpaceRequest, ::AWS::DevOpsAgent::GetAgentSpaceResponse, "GET", "/v1/agentspaces/{agentSpaceId}", path_shape: "GetAgentSpaceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAGENTSPACE},
      host_prefix: "cp."

    # Updates the information of an existing AgentSpace.
    rest_operation update_agent_space, "UpdateAgentSpace", ::AWS::DevOpsAgent::UpdateAgentSpaceRequest, ::AWS::DevOpsAgent::UpdateAgentSpaceResponse, "PATCH", "/v1/agentspaces/{agentSpaceId}", path_shape: "UpdateAgentSpaceInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEAGENTSPACE},
      host_prefix: "cp."

    # Deletes an AgentSpace. This operation is idempotent and returns a 204
    # No Content response on success.
    rest_operation delete_agent_space, "DeleteAgentSpace", ::AWS::DevOpsAgent::DeleteAgentSpaceRequest, ::AWS::DevOpsAgent::DeleteAgentSpaceResponse, "DELETE", "/v1/agentspaces/{agentSpaceId}", path_shape: "DeleteAgentSpaceInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAGENTSPACE},
      host_prefix: "cp."

    # Disable the Operator App for the specified AgentSpace
    rest_operation disable_operator_app, "DisableOperatorApp", ::AWS::DevOpsAgent::DisableOperatorAppRequest, nil, "DELETE", "/v1/agentspaces/{agentSpaceId}/operator", return_type: Nil, path_shape: "DisableOperatorAppInput",
      errors: [IdentityCenterServiceException, InternalServerException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLEOPERATORAPP},
      host_prefix: "cp."

    # Enable the Operator App to access the given AgentSpace
    rest_operation enable_operator_app, "EnableOperatorApp", ::AWS::DevOpsAgent::EnableOperatorAppRequest, ::AWS::DevOpsAgent::EnableOperatorAppResponse, "POST", "/v1/agentspaces/{agentSpaceId}/operator", path_shape: "EnableOperatorAppInput",
      body: input.to_json, content_type: "application/json",
      errors: [IdentityCenterServiceException, InternalServerException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ENABLEOPERATORAPP},
      host_prefix: "cp."

    # Get the full auth configuration of operator including any enabled auth
    # flow
    rest_operation get_operator_app, "GetOperatorApp", ::AWS::DevOpsAgent::GetOperatorAppRequest, ::AWS::DevOpsAgent::GetOperatorAppResponse, "GET", "/v2/agentspaces/{agentSpaceId}/operator", path_shape: "GetOperatorAppInput",
      errors: [InternalServerException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETOPERATORAPP},
      host_prefix: "cp."

    # Update the external Identity Provider configuration for the Operator
    # App
    rest_operation update_operator_app_idp_config, "UpdateOperatorAppIdpConfig", ::AWS::DevOpsAgent::UpdateOperatorAppIdpConfigRequest, ::AWS::DevOpsAgent::UpdateOperatorAppIdpConfigResponse, "PATCH", "/v1/agentspaces/{agentSpaceId}/operator/idp", path_shape: "UpdateOperatorAppIdpConfigInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEOPERATORAPPIDPCONFIG},
      host_prefix: "cp."

    # Lists all AgentSpaces with optional pagination.
    rest_operation list_agent_spaces, "ListAgentSpaces", ::AWS::DevOpsAgent::ListAgentSpacesRequest, ::AWS::DevOpsAgent::ListAgentSpacesResponse, "POST", "/v1/agentspaces/list",
      errors: [InternalServerException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTAGENTSPACES},
      host_prefix: "cp."

    # Adds a specific service association to an AgentSpace. It overwrites
    # the existing association of the same service. Returns 201 Created on
    # success.
    rest_operation associate_service, "AssociateService", ::AWS::DevOpsAgent::AssociateServiceRequest, ::AWS::DevOpsAgent::AssociateServiceResponse, "POST", "/v1/agentspaces/{agentSpaceId}/associations", path_shape: "AssociateServiceInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, ContentSizeExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATESERVICE},
      host_prefix: "cp."

    # Retrieves given associations configured for a specific AgentSpace.
    rest_operation get_association, "GetAssociation", ::AWS::DevOpsAgent::GetAssociationRequest, ::AWS::DevOpsAgent::GetAssociationResponse, "GET", "/v1/agentspaces/{agentSpaceId}/associations/{associationId}", path_shape: "GetAssociationInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETASSOCIATION},
      host_prefix: "cp."

    # Partially updates the configuration of an existing service association
    # for an AgentSpace. Present fields are fully replaced; absent fields
    # are left unchanged. Returns 200 OK on success.
    rest_operation update_association, "UpdateAssociation", ::AWS::DevOpsAgent::UpdateAssociationRequest, ::AWS::DevOpsAgent::UpdateAssociationResponse, "PATCH", "/v1/agentspaces/{agentSpaceId}/associations/{associationId}", path_shape: "UpdateAssociationInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, ContentSizeExceededException, InvalidParameterException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEASSOCIATION},
      host_prefix: "cp."

    # Deletes a specific service association from an AgentSpace. This
    # operation is idempotent and returns a 204 No Content response on
    # success.
    rest_operation disassociate_service, "DisassociateService", ::AWS::DevOpsAgent::DisassociateServiceRequest, ::AWS::DevOpsAgent::DisassociateServiceResponse, "DELETE", "/v1/agentspaces/{agentSpaceId}/associations/{associationId}", path_shape: "DisassociateServiceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATESERVICE},
      host_prefix: "cp."

    # List all webhooks for given Association
    rest_operation list_webhooks, "ListWebhooks", ::AWS::DevOpsAgent::ListWebhooksRequest, ::AWS::DevOpsAgent::ListWebhooksResponse, "POST", "/v1/agentspaces/{agentSpaceId}/associations/{associationId}/webhooks/list", path_shape: "ListWebhooksInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWEBHOOKS},
      host_prefix: "cp."

    # List all associations for given AgentSpace
    rest_operation list_associations, "ListAssociations", ::AWS::DevOpsAgent::ListAssociationsRequest, ::AWS::DevOpsAgent::ListAssociationsResponse, "POST", "/v1/agentspaces/{agentSpaceId}/associations/list", path_shape: "ListAssociationsInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTASSOCIATIONS},
      host_prefix: "cp."

    # Validates an aws association and set status and returns a 204 No
    # Content response on success.
    rest_operation validate_aws_associations, "ValidateAwsAssociations", ::AWS::DevOpsAgent::ValidateAwsAssociationsRequest, ::AWS::DevOpsAgent::ValidateAwsAssociationsResponse, "POST", "/v1/agentspaces/{agentSpaceId}/associations/validate", path_shape: "ValidateAwsAssociationsInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_VALIDATEAWSASSOCIATIONS},
      host_prefix: "cp."

    # Retrieves details of an existing Private Connection.
    rest_operation describe_private_connection, "DescribePrivateConnection", ::AWS::DevOpsAgent::DescribePrivateConnectionRequest, ::AWS::DevOpsAgent::DescribePrivateConnectionResponse, "GET", "/v1/private-connections/{name}", path_shape: "DescribePrivateConnectionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEPRIVATECONNECTION},
      host_prefix: "cp."

    # Deletes a Private Connection. The deletion is asynchronous and returns
    # DELETE_IN_PROGRESS status.
    rest_operation delete_private_connection, "DeletePrivateConnection", ::AWS::DevOpsAgent::DeletePrivateConnectionRequest, ::AWS::DevOpsAgent::DeletePrivateConnectionResponse, "DELETE", "/v1/private-connections/{name}", path_shape: "DeletePrivateConnectionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPRIVATECONNECTION},
      host_prefix: "cp."

    # Creates a Private Connection to a target resource.
    rest_operation create_private_connection, "CreatePrivateConnection", ::AWS::DevOpsAgent::CreatePrivateConnectionRequest, ::AWS::DevOpsAgent::CreatePrivateConnectionResponse, "POST", "/v1/private-connections",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, InvalidParameterException, ValidationException, ConflictException, ContentSizeExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPRIVATECONNECTION},
      host_prefix: "cp."

    # Lists all Private Connections in the caller's account.
    rest_operation list_private_connections, "ListPrivateConnections", ::AWS::DevOpsAgent::ListPrivateConnectionsRequest, ::AWS::DevOpsAgent::ListPrivateConnectionsResponse, "GET", "/v1/private-connections",
      errors: [AccessDeniedException, InternalServerException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPRIVATECONNECTIONS},
      host_prefix: "cp."

    # Updates the certificate associated with a Private Connection.
    rest_operation update_private_connection_certificate, "UpdatePrivateConnectionCertificate", ::AWS::DevOpsAgent::UpdatePrivateConnectionCertificateRequest, ::AWS::DevOpsAgent::UpdatePrivateConnectionCertificateResponse, "POST", "/v1/private-connections/{name}/certificate", path_shape: "UpdatePrivateConnectionCertificateInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPRIVATECONNECTIONCERTIFICATE},
      host_prefix: "cp."

    # This operation registers the specified service
    rest_operation register_service, "RegisterService", ::AWS::DevOpsAgent::RegisterServiceRequest, ::AWS::DevOpsAgent::RegisterServiceResponse, "POST", "/v1/register/{service}", path_shape: "RegisterServiceInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidParameterException, ResourceNotFoundException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REGISTERSERVICE},
      host_prefix: "cp."

    # Retrieves given service by it's unique identifier
    rest_operation get_service, "GetService", ::AWS::DevOpsAgent::GetServiceRequest, ::AWS::DevOpsAgent::GetServiceResponse, "GET", "/v1/services/{serviceId}", path_shape: "GetServiceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSERVICE},
      host_prefix: "cp."

    # Deregister a service
    rest_operation deregister_service, "DeregisterService", ::AWS::DevOpsAgent::DeregisterServiceRequest, ::AWS::DevOpsAgent::DeregisterServiceResponse, "DELETE", "/v1/services/{serviceId}", path_shape: "DeregisterServiceInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException, AccessDeniedException, ContentSizeExceededException, InvalidParameterException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEREGISTERSERVICE},
      host_prefix: "cp."

    # List a list of registered service on the account level.
    rest_operation list_services, "ListServices", ::AWS::DevOpsAgent::ListServicesRequest, ::AWS::DevOpsAgent::ListServicesResponse, "POST", "/v1/services/list",
      errors: [InternalServerException, ValidationException, AccessDeniedException, ConflictException, ContentSizeExceededException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICES},
      host_prefix: "cp."

    def list_asset_files_pages(input : ListAssetFilesRequest) : ::Iterator(ListAssetFilesResponse)
      Paginators::ListAssetFiles.new(self, input)
    end

    define_kwargs_overload(:list_asset_files_pages, ListAssetFilesRequest, ::Iterator(ListAssetFilesResponse))

    def list_asset_files_each_item(input : ListAssetFilesRequest) : ::Iterator(AssetFileSummary)
      list_asset_files_pages(input).flat_map do |page|
        page.items || ::Array(AssetFileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_files_each_item, ListAssetFilesRequest, ::Iterator(AssetFileSummary))

    def list_assets_pages(input : ListAssetsRequest) : ::Iterator(ListAssetsResponse)
      Paginators::ListAssets.new(self, input)
    end

    define_kwargs_overload(:list_assets_pages, ListAssetsRequest, ::Iterator(ListAssetsResponse))

    def list_assets_each_item(input : ListAssetsRequest) : ::Iterator(Asset)
      list_assets_pages(input).flat_map do |page|
        page.items || ::Array(Asset?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assets_each_item, ListAssetsRequest, ::Iterator(Asset))

    def list_asset_types_pages(input : ListAssetTypesRequest) : ::Iterator(ListAssetTypesResponse)
      Paginators::ListAssetTypes.new(self, input)
    end

    define_kwargs_overload(:list_asset_types_pages, ListAssetTypesRequest, ::Iterator(ListAssetTypesResponse))

    def list_asset_types_each_item(input : ListAssetTypesRequest) : ::Iterator(AssetTypeSummary)
      list_asset_types_pages(input).flat_map do |page|
        page.items || ::Array(AssetTypeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_types_each_item, ListAssetTypesRequest, ::Iterator(AssetTypeSummary))

    def list_asset_versions_pages(input : ListAssetVersionsRequest) : ::Iterator(ListAssetVersionsResponse)
      Paginators::ListAssetVersions.new(self, input)
    end

    define_kwargs_overload(:list_asset_versions_pages, ListAssetVersionsRequest, ::Iterator(ListAssetVersionsResponse))

    def list_asset_versions_each_item(input : ListAssetVersionsRequest) : ::Iterator(AssetVersionMetadata)
      list_asset_versions_pages(input).flat_map do |page|
        page.items || ::Array(AssetVersionMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_versions_each_item, ListAssetVersionsRequest, ::Iterator(AssetVersionMetadata))

    def list_backlog_tasks_pages(input : ListBacklogTasksRequest) : ::Iterator(ListBacklogTasksResponse)
      Paginators::ListBacklogTasks.new(self, input)
    end

    define_kwargs_overload(:list_backlog_tasks_pages, ListBacklogTasksRequest, ::Iterator(ListBacklogTasksResponse))

    def list_backlog_tasks_each_item(input : ListBacklogTasksRequest) : ::Iterator(Task)
      list_backlog_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(Task?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_backlog_tasks_each_item, ListBacklogTasksRequest, ::Iterator(Task))

    def list_executions_pages(input : ListExecutionsRequest) : ::Iterator(ListExecutionsResponse)
      Paginators::ListExecutions.new(self, input)
    end

    define_kwargs_overload(:list_executions_pages, ListExecutionsRequest, ::Iterator(ListExecutionsResponse))

    def list_executions_each_item(input : ListExecutionsRequest) : ::Iterator(Execution)
      list_executions_pages(input).flat_map do |page|
        page.executions || ::Array(Execution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_executions_each_item, ListExecutionsRequest, ::Iterator(Execution))

    def list_goals_pages(input : ListGoalsRequest) : ::Iterator(ListGoalsResponse)
      Paginators::ListGoals.new(self, input)
    end

    define_kwargs_overload(:list_goals_pages, ListGoalsRequest, ::Iterator(ListGoalsResponse))

    def list_goals_each_item(input : ListGoalsRequest) : ::Iterator(Goal)
      list_goals_pages(input).flat_map do |page|
        page.goals || ::Array(Goal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_goals_each_item, ListGoalsRequest, ::Iterator(Goal))

    def list_journal_records_pages(input : ListJournalRecordsRequest) : ::Iterator(ListJournalRecordsResponse)
      Paginators::ListJournalRecords.new(self, input)
    end

    define_kwargs_overload(:list_journal_records_pages, ListJournalRecordsRequest, ::Iterator(ListJournalRecordsResponse))

    def list_journal_records_each_item(input : ListJournalRecordsRequest) : ::Iterator(JournalRecord)
      list_journal_records_pages(input).flat_map do |page|
        page.records || ::Array(JournalRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_journal_records_each_item, ListJournalRecordsRequest, ::Iterator(JournalRecord))

    def list_triggers_pages(input : ListTriggersRequest) : ::Iterator(ListTriggersResponse)
      Paginators::ListTriggers.new(self, input)
    end

    define_kwargs_overload(:list_triggers_pages, ListTriggersRequest, ::Iterator(ListTriggersResponse))

    def list_triggers_each_item(input : ListTriggersRequest) : ::Iterator(Trigger)
      list_triggers_pages(input).flat_map do |page|
        page.items || ::Array(Trigger?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_triggers_each_item, ListTriggersRequest, ::Iterator(Trigger))

    def list_agent_spaces_pages(input : ListAgentSpacesRequest) : ::Iterator(ListAgentSpacesResponse)
      Paginators::ListAgentSpaces.new(self, input)
    end

    define_kwargs_overload(:list_agent_spaces_pages, ListAgentSpacesRequest, ::Iterator(ListAgentSpacesResponse))

    def list_agent_spaces_each_item(input : ListAgentSpacesRequest) : ::Iterator(AgentSpace)
      list_agent_spaces_pages(input).flat_map do |page|
        page.agent_spaces || ::Array(AgentSpace?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_spaces_each_item, ListAgentSpacesRequest, ::Iterator(AgentSpace))

    def list_associations_pages(input : ListAssociationsRequest) : ::Iterator(ListAssociationsResponse)
      Paginators::ListAssociations.new(self, input)
    end

    define_kwargs_overload(:list_associations_pages, ListAssociationsRequest, ::Iterator(ListAssociationsResponse))

    def list_associations_each_item(input : ListAssociationsRequest) : ::Iterator(Association)
      list_associations_pages(input).flat_map do |page|
        page.associations || ::Array(Association?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associations_each_item, ListAssociationsRequest, ::Iterator(Association))

    def list_services_pages(input : ListServicesRequest) : ::Iterator(ListServicesResponse)
      Paginators::ListServices.new(self, input)
    end

    define_kwargs_overload(:list_services_pages, ListServicesRequest, ::Iterator(ListServicesResponse))

    def list_services_each_item(input : ListServicesRequest) : ::Iterator(RegisteredService)
      list_services_pages(input).flat_map do |page|
        page.services || ::Array(RegisteredService?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_each_item, ListServicesRequest, ::Iterator(RegisteredService))
    OPERATIONS = {
      {name: :create_asset, input: CreateAssetRequest, output: CreateAssetResponse, kind: :request},
      {name: :create_asset_file, input: CreateAssetFileRequest, output: CreateAssetFileResponse, kind: :request},
      {name: :create_backlog_task, input: CreateBacklogTaskRequest, output: CreateBacklogTaskResponse, kind: :request},
      {name: :create_chat, input: CreateChatRequest, output: CreateChatResponse, kind: :request},
      {name: :create_trigger, input: CreateTriggerRequest, output: CreateTriggerResponse, kind: :request},
      {name: :delete_asset, input: DeleteAssetRequest, output: DeleteAssetResponse, kind: :request},
      {name: :delete_asset_file, input: DeleteAssetFileRequest, output: DeleteAssetFileResponse, kind: :request},
      {name: :delete_trigger, input: DeleteTriggerRequest, output: DeleteTriggerResponse, kind: :request},
      {name: :get_account_usage, input: GetAccountUsageRequest, output: GetAccountUsageResponse, kind: :request},
      {name: :get_asset, input: GetAssetRequest, output: GetAssetResponse, kind: :request},
      {name: :get_asset_content, input: GetAssetContentRequest, output: GetAssetContentResponse, kind: :request},
      {name: :get_asset_file, input: GetAssetFileRequest, output: GetAssetFileResponse, kind: :request},
      {name: :get_backlog_task, input: GetBacklogTaskRequest, output: GetBacklogTaskResponse, kind: :request},
      {name: :get_chat, input: GetChatRequest, output: GetChatResponse, kind: :request},
      {name: :get_recommendation, input: GetRecommendationRequest, output: GetRecommendationResponse, kind: :request},
      {name: :get_trigger, input: GetTriggerRequest, output: GetTriggerResponse, kind: :request},
      {name: :list_asset_files, input: ListAssetFilesRequest, output: ListAssetFilesResponse, kind: :request},
      {name: :list_assets, input: ListAssetsRequest, output: ListAssetsResponse, kind: :request},
      {name: :list_asset_types, input: ListAssetTypesRequest, output: ListAssetTypesResponse, kind: :request},
      {name: :list_asset_versions, input: ListAssetVersionsRequest, output: ListAssetVersionsResponse, kind: :request},
      {name: :list_backlog_tasks, input: ListBacklogTasksRequest, output: ListBacklogTasksResponse, kind: :request},
      {name: :list_chats, input: ListChatsRequest, output: ListChatsResponse, kind: :request},
      {name: :list_executions, input: ListExecutionsRequest, output: ListExecutionsResponse, kind: :request},
      {name: :list_goals, input: ListGoalsRequest, output: ListGoalsResponse, kind: :request},
      {name: :list_journal_records, input: ListJournalRecordsRequest, output: ListJournalRecordsResponse, kind: :request},
      {name: :list_pending_messages, input: ListPendingMessagesRequest, output: ListPendingMessagesResponse, kind: :request},
      {name: :list_recommendations, input: ListRecommendationsRequest, output: ListRecommendationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_triggers, input: ListTriggersRequest, output: ListTriggersResponse, kind: :request},
      {name: :send_message, input: SendMessageRequest, output: SendMessageResponse, kind: :event_stream},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_approval_action, input: UpdateApprovalActionRequest, output: UpdateApprovalActionResponse, kind: :request},
      {name: :update_asset, input: UpdateAssetRequest, output: UpdateAssetResponse, kind: :request},
      {name: :update_asset_file, input: UpdateAssetFileRequest, output: UpdateAssetFileResponse, kind: :request},
      {name: :update_backlog_task, input: UpdateBacklogTaskRequest, output: UpdateBacklogTaskResponse, kind: :request},
      {name: :update_chat, input: UpdateChatRequest, output: UpdateChatResponse, kind: :request},
      {name: :update_goal, input: UpdateGoalRequest, output: UpdateGoalResponse, kind: :request},
      {name: :update_recommendation, input: UpdateRecommendationRequest, output: UpdateRecommendationResponse, kind: :request},
      {name: :update_trigger, input: UpdateTriggerRequest, output: UpdateTriggerResponse, kind: :request},
      {name: :create_agent_space, input: CreateAgentSpaceRequest, output: CreateAgentSpaceResponse, kind: :request},
      {name: :get_agent_space, input: GetAgentSpaceRequest, output: GetAgentSpaceResponse, kind: :request},
      {name: :update_agent_space, input: UpdateAgentSpaceRequest, output: UpdateAgentSpaceResponse, kind: :request},
      {name: :delete_agent_space, input: DeleteAgentSpaceRequest, output: DeleteAgentSpaceResponse, kind: :request},
      {name: :disable_operator_app, input: DisableOperatorAppRequest, output: Nil, kind: :request},
      {name: :enable_operator_app, input: EnableOperatorAppRequest, output: EnableOperatorAppResponse, kind: :request},
      {name: :get_operator_app, input: GetOperatorAppRequest, output: GetOperatorAppResponse, kind: :request},
      {name: :update_operator_app_idp_config, input: UpdateOperatorAppIdpConfigRequest, output: UpdateOperatorAppIdpConfigResponse, kind: :request},
      {name: :list_agent_spaces, input: ListAgentSpacesRequest, output: ListAgentSpacesResponse, kind: :request},
      {name: :associate_service, input: AssociateServiceRequest, output: AssociateServiceResponse, kind: :request},
      {name: :get_association, input: GetAssociationRequest, output: GetAssociationResponse, kind: :request},
      {name: :update_association, input: UpdateAssociationRequest, output: UpdateAssociationResponse, kind: :request},
      {name: :disassociate_service, input: DisassociateServiceRequest, output: DisassociateServiceResponse, kind: :request},
      {name: :list_webhooks, input: ListWebhooksRequest, output: ListWebhooksResponse, kind: :request},
      {name: :list_associations, input: ListAssociationsRequest, output: ListAssociationsResponse, kind: :request},
      {name: :validate_aws_associations, input: ValidateAwsAssociationsRequest, output: ValidateAwsAssociationsResponse, kind: :request},
      {name: :describe_private_connection, input: DescribePrivateConnectionRequest, output: DescribePrivateConnectionResponse, kind: :request},
      {name: :delete_private_connection, input: DeletePrivateConnectionRequest, output: DeletePrivateConnectionResponse, kind: :request},
      {name: :create_private_connection, input: CreatePrivateConnectionRequest, output: CreatePrivateConnectionResponse, kind: :request},
      {name: :list_private_connections, input: ListPrivateConnectionsRequest, output: ListPrivateConnectionsResponse, kind: :request},
      {name: :update_private_connection_certificate, input: UpdatePrivateConnectionCertificateRequest, output: UpdatePrivateConnectionCertificateResponse, kind: :request},
      {name: :register_service, input: RegisterServiceRequest, output: RegisterServiceResponse, kind: :request},
      {name: :get_service, input: GetServiceRequest, output: GetServiceResponse, kind: :request},
      {name: :deregister_service, input: DeregisterServiceRequest, output: DeregisterServiceResponse, kind: :request},
      {name: :list_services, input: ListServicesRequest, output: ListServicesResponse, kind: :request},
    }
  end
end
