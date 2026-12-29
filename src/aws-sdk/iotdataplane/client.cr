require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IoTDataPlane
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("data-ats.iot", config, signing_name: "iotdata", sdk_id: "IoT Data Plane")
    end

    # Disconnects a connected MQTT client from Amazon Web Services IoT Core.
    # When you disconnect a client, Amazon Web Services IoT Core closes the
    # client's network connection and optionally cleans the session state.
    #
    # Requires permission to access the
    # [DeleteConnection](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation delete_connection, "DeleteConnection", ::AWS::IoTDataPlane::DeleteConnectionRequest, nil, "DELETE", "/connections/{clientId}", return_type: Nil, path_shape: "DeleteConnectionRequest",
      errors: [ForbiddenException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the shadow for the specified thing.
    #
    # Requires permission to access the
    # [DeleteThingShadow](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # For more information, see
    # [DeleteThingShadow](http://docs.aws.amazon.com/iot/latest/developerguide/API_DeleteThingShadow.html)
    # in the IoT Developer Guide.
    rest_operation delete_thing_shadow, "DeleteThingShadow", ::AWS::IoTDataPlane::DeleteThingShadowRequest, ::AWS::IoTDataPlane::DeleteThingShadowResponse, "DELETE", "/things/{thingName}/shadow", path_shape: "DeleteThingShadowRequest", decode: :response,
      errors: [InternalFailureException, InvalidRequestException, MethodNotAllowedException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, UnsupportedDocumentEncodingException]

    # Retrieves connection information for the specified MQTT client.
    #
    # Requires permission to access the
    # [GetConnection](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_connection, "GetConnection", ::AWS::IoTDataPlane::GetConnectionRequest, ::AWS::IoTDataPlane::GetConnectionResponse, "GET", "/connections/{clientId}", path_shape: "GetConnectionRequest",
      errors: [ForbiddenException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets the details of a single retained message for the specified topic.
    #
    # This action returns the message payload of the retained message, which
    # can incur messaging costs. To list only the topic names of the
    # retained messages, call
    # [ListRetainedMessages](https://docs.aws.amazon.com/iot/latest/apireference/API_iotdata_ListRetainedMessages.html).
    #
    # Requires permission to access the
    # [GetRetainedMessage](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html)
    # action.
    #
    # For more information about messaging costs, see [Amazon Web Services
    # IoT Core pricing -
    # Messaging](http://aws.amazon.com/iot-core/pricing/#Messaging).
    rest_operation get_retained_message, "GetRetainedMessage", ::AWS::IoTDataPlane::GetRetainedMessageRequest, ::AWS::IoTDataPlane::GetRetainedMessageResponse, "GET", "/retainedMessage/{topic}", path_shape: "GetRetainedMessageRequest",
      errors: [InternalFailureException, InvalidRequestException, MethodNotAllowedException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets the shadow for the specified thing.
    #
    # Requires permission to access the
    # [GetThingShadow](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # For more information, see
    # [GetThingShadow](http://docs.aws.amazon.com/iot/latest/developerguide/API_GetThingShadow.html)
    # in the IoT Developer Guide.
    rest_operation get_thing_shadow, "GetThingShadow", ::AWS::IoTDataPlane::GetThingShadowRequest, ::AWS::IoTDataPlane::GetThingShadowResponse, "GET", "/things/{thingName}/shadow", path_shape: "GetThingShadowRequest", decode: :response,
      errors: [InternalFailureException, InvalidRequestException, MethodNotAllowedException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, UnsupportedDocumentEncodingException]

    # Lists the shadows for the specified thing.
    #
    # Requires permission to access the
    # [ListNamedShadowsForThing](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_named_shadows_for_thing, "ListNamedShadowsForThing", ::AWS::IoTDataPlane::ListNamedShadowsForThingRequest, ::AWS::IoTDataPlane::ListNamedShadowsForThingResponse, "GET", "/api/things/shadow/ListNamedShadowsForThing/{thingName}", path_shape: "ListNamedShadowsForThingRequest",
      errors: [InternalFailureException, InvalidRequestException, MethodNotAllowedException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Lists summary information about the retained messages stored for the
    # account.
    #
    # This action returns only the topic names of the retained messages. It
    # doesn't return any message payloads. Although this action doesn't
    # return a message payload, it can still incur messaging costs.
    #
    # To get the message payload of a retained message, call
    # [GetRetainedMessage](https://docs.aws.amazon.com/iot/latest/apireference/API_iotdata_GetRetainedMessage.html)
    # with the topic name of the retained message.
    #
    # Requires permission to access the
    # [ListRetainedMessages](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html)
    # action.
    #
    # For more information about messaging costs, see [Amazon Web Services
    # IoT Core pricing -
    # Messaging](http://aws.amazon.com/iot-core/pricing/#Messaging).
    rest_operation list_retained_messages, "ListRetainedMessages", ::AWS::IoTDataPlane::ListRetainedMessagesRequest, ::AWS::IoTDataPlane::ListRetainedMessagesResponse, "GET", "/retainedMessage",
      errors: [InternalFailureException, InvalidRequestException, MethodNotAllowedException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Returns a list of all subscriptions for MQTT clients with active
    # sessions, including offline clients with persistent sessions.
    #
    # Requires permission to access the
    # [ListSubscriptions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation list_subscriptions, "ListSubscriptions", ::AWS::IoTDataPlane::ListSubscriptionsRequest, ::AWS::IoTDataPlane::ListSubscriptionsResponse, "GET", "/connections/{clientId}/subscriptions", path_shape: "ListSubscriptionsRequest",
      errors: [ForbiddenException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Publishes an MQTT message.
    #
    # Requires permission to access the
    # [Publish](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # For more information about MQTT messages, see [MQTT
    # Protocol](http://docs.aws.amazon.com/iot/latest/developerguide/mqtt.html)
    # in the IoT Developer Guide.
    #
    # For more information about messaging costs, see [Amazon Web Services
    # IoT Core pricing -
    # Messaging](http://aws.amazon.com/iot-core/pricing/#Messaging).
    rest_operation publish, "Publish", ::AWS::IoTDataPlane::PublishRequest, nil, "POST", "/topics/{topic}", return_type: Nil, path_shape: "PublishRequest",
      body: input.payload, content_type: "application/octet-stream",
      errors: [InternalFailureException, InvalidRequestException, MethodNotAllowedException, ThrottlingException, UnauthorizedException]

    # Sends an MQTT message directly to a specific client identified by its
    # client ID.
    #
    # `SendDirectMessage` targets a single client ID. The receiving client
    # does not need to subscribe to the topic, but the receiver's policy
    # must allow `iot:Receive` on the specified topic.
    #
    # Requires permission to access the
    # [SendDirectMessage](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # For more information about messaging costs, see [Amazon Web Services
    # IoT Core pricing](http://aws.amazon.com/iot-core/pricing/).
    rest_operation send_direct_message, "SendDirectMessage", ::AWS::IoTDataPlane::SendDirectMessageRequest, ::AWS::IoTDataPlane::SendDirectMessageResponse, "POST", "/connections/{clientId}/messages", path_shape: "SendDirectMessageRequest",
      body: input.payload, content_type: "application/octet-stream",
      errors: [ForbiddenException, GatewayTimeoutException, InternalFailureException, InvalidRequestException, RequestEntityTooLargeException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Updates the shadow for the specified thing.
    #
    # Requires permission to access the
    # [UpdateThingShadow](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # For more information, see
    # [UpdateThingShadow](http://docs.aws.amazon.com/iot/latest/developerguide/API_UpdateThingShadow.html)
    # in the IoT Developer Guide.
    rest_operation update_thing_shadow, "UpdateThingShadow", ::AWS::IoTDataPlane::UpdateThingShadowRequest, ::AWS::IoTDataPlane::UpdateThingShadowResponse, "POST", "/things/{thingName}/shadow", path_shape: "UpdateThingShadowRequest", decode: :response,
      body: input.payload, content_type: "application/octet-stream",
      errors: [ConflictException, InternalFailureException, InvalidRequestException, MethodNotAllowedException, RequestEntityTooLargeException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, UnsupportedDocumentEncodingException]

    def list_retained_messages_pages(input : ListRetainedMessagesRequest) : ::Iterator(ListRetainedMessagesResponse)
      Paginators::ListRetainedMessages.new(self, input)
    end

    define_kwargs_overload(:list_retained_messages_pages, ListRetainedMessagesRequest, ::Iterator(ListRetainedMessagesResponse))

    def list_retained_messages_each_item(input : ListRetainedMessagesRequest) : ::Iterator(RetainedMessageSummary)
      list_retained_messages_pages(input).flat_map do |page|
        page.retained_topics || ::Array(RetainedMessageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_retained_messages_each_item, ListRetainedMessagesRequest, ::Iterator(RetainedMessageSummary))

    def list_subscriptions_pages(input : ListSubscriptionsRequest) : ::Iterator(ListSubscriptionsResponse)
      Paginators::ListSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_subscriptions_pages, ListSubscriptionsRequest, ::Iterator(ListSubscriptionsResponse))

    def list_subscriptions_each_item(input : ListSubscriptionsRequest) : ::Iterator(SubscriptionSummary)
      list_subscriptions_pages(input).flat_map do |page|
        page.subscriptions || ::Array(SubscriptionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscriptions_each_item, ListSubscriptionsRequest, ::Iterator(SubscriptionSummary))
    OPERATIONS = {
      {name: :delete_connection, input: DeleteConnectionRequest, output: Nil, kind: :request},
      {name: :delete_thing_shadow, input: DeleteThingShadowRequest, output: DeleteThingShadowResponse, kind: :request},
      {name: :get_connection, input: GetConnectionRequest, output: GetConnectionResponse, kind: :request},
      {name: :get_retained_message, input: GetRetainedMessageRequest, output: GetRetainedMessageResponse, kind: :request},
      {name: :get_thing_shadow, input: GetThingShadowRequest, output: GetThingShadowResponse, kind: :request},
      {name: :list_named_shadows_for_thing, input: ListNamedShadowsForThingRequest, output: ListNamedShadowsForThingResponse, kind: :request},
      {name: :list_retained_messages, input: ListRetainedMessagesRequest, output: ListRetainedMessagesResponse, kind: :request},
      {name: :list_subscriptions, input: ListSubscriptionsRequest, output: ListSubscriptionsResponse, kind: :request},
      {name: :publish, input: PublishRequest, output: Nil, kind: :request},
      {name: :send_direct_message, input: SendDirectMessageRequest, output: SendDirectMessageResponse, kind: :request},
      {name: :update_thing_shadow, input: UpdateThingShadowRequest, output: UpdateThingShadowResponse, kind: :request},
    }
  end
end
