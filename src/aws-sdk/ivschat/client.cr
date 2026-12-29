require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Ivschat
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "ivschat", sdk_id: "ivschat")
    end

    # Creates an encrypted token that is used by a chat participant to
    # establish an individual WebSocket chat connection to a room. When the
    # token is used to connect to chat, the connection is valid for the
    # session duration specified in the request. The token becomes invalid
    # at the token-expiration timestamp included in the response.
    #
    # Use the `capabilities` field to permit an end user to send messages or
    # moderate a room.
    #
    # The `attributes` field securely attaches structured data to the chat
    # session; the data is included within each message sent by the end user
    # and received by other participants in the room. Common use cases for
    # attributes include passing end-user profile data like an icon, display
    # name, colors, badges, and other display features.
    #
    # Encryption keys are owned by Amazon IVS Chat and never used directly
    # by your application.
    rest_operation create_chat_token, "CreateChatToken", ::AWS::Ivschat::CreateChatTokenRequest, ::AWS::Ivschat::CreateChatTokenResponse, "POST", "/CreateChatToken",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a logging configuration that allows clients to store and
    # record sent messages.
    rest_operation create_logging_configuration, "CreateLoggingConfiguration", ::AWS::Ivschat::CreateLoggingConfigurationRequest, ::AWS::Ivschat::CreateLoggingConfigurationResponse, "POST", "/CreateLoggingConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Creates a room that allows clients to connect and pass messages.
    rest_operation create_room, "CreateRoom", ::AWS::Ivschat::CreateRoomRequest, ::AWS::Ivschat::CreateRoomResponse, "POST", "/CreateRoom",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Deletes the specified logging configuration.
    rest_operation delete_logging_configuration, "DeleteLoggingConfiguration", ::AWS::Ivschat::DeleteLoggingConfigurationRequest, nil, "POST", "/DeleteLoggingConfiguration", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Sends an event to a specific room which directs clients to delete a
    # specific message; that is, unrender it from view and delete it from
    # the client’s chat history. This event’s `EventName` is
    # `aws:DELETE_MESSAGE`. This replicates the
    # [DeleteMessage](https://docs.aws.amazon.com/ivs/latest/chatmsgapireference/actions-deletemessage-publish.html)
    # WebSocket operation in the Amazon IVS Chat Messaging API.
    rest_operation delete_message, "DeleteMessage", ::AWS::Ivschat::DeleteMessageRequest, ::AWS::Ivschat::DeleteMessageResponse, "POST", "/DeleteMessage",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified room.
    rest_operation delete_room, "DeleteRoom", ::AWS::Ivschat::DeleteRoomRequest, nil, "POST", "/DeleteRoom", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Disconnects all connections using a specified user ID from a room.
    # This replicates the
    # [DisconnectUser](https://docs.aws.amazon.com/ivs/latest/chatmsgapireference/actions-disconnectuser-publish.html)
    # WebSocket operation in the Amazon IVS Chat Messaging API.
    rest_operation disconnect_user, "DisconnectUser", ::AWS::Ivschat::DisconnectUserRequest, ::AWS::Ivschat::DisconnectUserResponse, "POST", "/DisconnectUser",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the specified logging configuration.
    rest_operation get_logging_configuration, "GetLoggingConfiguration", ::AWS::Ivschat::GetLoggingConfigurationRequest, ::AWS::Ivschat::GetLoggingConfigurationResponse, "POST", "/GetLoggingConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Gets the specified room.
    rest_operation get_room, "GetRoom", ::AWS::Ivschat::GetRoomRequest, ::AWS::Ivschat::GetRoomResponse, "POST", "/GetRoom",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Gets summary information about all your logging configurations in the
    # AWS region where the API request is processed.
    rest_operation list_logging_configurations, "ListLoggingConfigurations", ::AWS::Ivschat::ListLoggingConfigurationsRequest, ::AWS::Ivschat::ListLoggingConfigurationsResponse, "POST", "/ListLoggingConfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ValidationException]

    # Gets summary information about all your rooms in the AWS region where
    # the API request is processed. Results are sorted in descending order
    # of `updateTime`.
    rest_operation list_rooms, "ListRooms", ::AWS::Ivschat::ListRoomsRequest, ::AWS::Ivschat::ListRoomsResponse, "POST", "/ListRooms",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Gets information about AWS tags for the specified ARN.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Ivschat::ListTagsForResourceRequest, ::AWS::Ivschat::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Sends an event to a room. Use this within your application’s
    # business logic to send events to clients of a room; e.g., to notify
    # clients to change the way the chat UI is rendered.
    rest_operation send_event, "SendEvent", ::AWS::Ivschat::SendEventRequest, ::AWS::Ivschat::SendEventResponse, "POST", "/SendEvent",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds or updates tags for the AWS resource with the specified ARN.
    rest_operation tag_resource, "TagResource", ::AWS::Ivschat::TagResourceRequest, ::AWS::Ivschat::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes tags from the resource with the specified ARN.
    rest_operation untag_resource, "UntagResource", ::AWS::Ivschat::UntagResourceRequest, ::AWS::Ivschat::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates a specified logging configuration.
    rest_operation update_logging_configuration, "UpdateLoggingConfiguration", ::AWS::Ivschat::UpdateLoggingConfigurationRequest, ::AWS::Ivschat::UpdateLoggingConfigurationResponse, "POST", "/UpdateLoggingConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Updates a room’s configuration.
    rest_operation update_room, "UpdateRoom", ::AWS::Ivschat::UpdateRoomRequest, ::AWS::Ivschat::UpdateRoomResponse, "POST", "/UpdateRoom",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ValidationException]

    def list_logging_configurations_pages(input : ListLoggingConfigurationsRequest) : ::Iterator(ListLoggingConfigurationsResponse)
      Paginators::ListLoggingConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_logging_configurations_pages, ListLoggingConfigurationsRequest, ::Iterator(ListLoggingConfigurationsResponse))

    def list_logging_configurations_each_item(input : ListLoggingConfigurationsRequest) : ::Iterator(LoggingConfigurationSummary)
      list_logging_configurations_pages(input).flat_map do |page|
        page.logging_configurations || ::Array(LoggingConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_logging_configurations_each_item, ListLoggingConfigurationsRequest, ::Iterator(LoggingConfigurationSummary))

    def list_rooms_pages(input : ListRoomsRequest) : ::Iterator(ListRoomsResponse)
      Paginators::ListRooms.new(self, input)
    end

    define_kwargs_overload(:list_rooms_pages, ListRoomsRequest, ::Iterator(ListRoomsResponse))

    def list_rooms_each_item(input : ListRoomsRequest) : ::Iterator(RoomSummary)
      list_rooms_pages(input).flat_map do |page|
        page.rooms || ::Array(RoomSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rooms_each_item, ListRoomsRequest, ::Iterator(RoomSummary))
    OPERATIONS = {
      {name: :create_chat_token, input: CreateChatTokenRequest, output: CreateChatTokenResponse, kind: :request},
      {name: :create_logging_configuration, input: CreateLoggingConfigurationRequest, output: CreateLoggingConfigurationResponse, kind: :request},
      {name: :create_room, input: CreateRoomRequest, output: CreateRoomResponse, kind: :request},
      {name: :delete_logging_configuration, input: DeleteLoggingConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_message, input: DeleteMessageRequest, output: DeleteMessageResponse, kind: :request},
      {name: :delete_room, input: DeleteRoomRequest, output: Nil, kind: :request},
      {name: :disconnect_user, input: DisconnectUserRequest, output: DisconnectUserResponse, kind: :request},
      {name: :get_logging_configuration, input: GetLoggingConfigurationRequest, output: GetLoggingConfigurationResponse, kind: :request},
      {name: :get_room, input: GetRoomRequest, output: GetRoomResponse, kind: :request},
      {name: :list_logging_configurations, input: ListLoggingConfigurationsRequest, output: ListLoggingConfigurationsResponse, kind: :request},
      {name: :list_rooms, input: ListRoomsRequest, output: ListRoomsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :send_event, input: SendEventRequest, output: SendEventResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_logging_configuration, input: UpdateLoggingConfigurationRequest, output: UpdateLoggingConfigurationResponse, kind: :request},
      {name: :update_room, input: UpdateRoomRequest, output: UpdateRoomResponse, kind: :request},
    }
  end
end
