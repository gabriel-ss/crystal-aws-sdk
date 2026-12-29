require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::EventBridgeV2
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AWSEventsV2", "eventsv2", config, signing_name: "events", sdk_id: "EventBridgeV2")
    end

    private RETRYABLE_ERRORS_CREATEEVENTBUS            = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEEVENTBUS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEEVENTSOURCE         = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEEVENTSOURCE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESUBSCRIBER          = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESUBSCRIBER         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEEVENTBUS            = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEEVENTBUS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEEVENTSOURCE         = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEEVENTSOURCE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCEPOLICY      = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERESOURCEPOLICY     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESUBSCRIBER          = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESUBSCRIBER         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEEVENTBUS          = ::Set(::String){"InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEEVENTBUS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEEVENTSOURCE       = ::Set(::String){"InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEEVENTSOURCE      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBESUBSCRIBER        = ::Set(::String){"InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBESUBSCRIBER       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCEPOLICY         = ::Set(::String){"InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCEPOLICY        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEVENTBUSES            = ::Set(::String){"InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTEVENTBUSES           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEVENTSOURCES          = ::Set(::String){"InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTEVENTSOURCES         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRESOURCEPOLICIES      = ::Set(::String){"InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRESOURCEPOLICIES     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUBSCRIBERS           = ::Set(::String){"InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSUBSCRIBERS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE       = ::Set(::String){"InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTEVENTS                 = ::Set(::String){"InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTEVENTS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTRAWEVENTS              = ::Set(::String){"SchemaRegistryUnavailableException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTRAWEVENTS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTRESOURCEPOLICY         = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTRESOURCEPOLICY        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REVOKERESOURCE            = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_REVOKERESOURCE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ROTATEWEBHOOKCREDENTIALS  = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_ROTATEWEBHOOKCREDENTIALS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE               = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE             = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEEVENTBUS            = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEEVENTBUS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEEVENTSOURCE         = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEEVENTSOURCE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESUBSCRIBER          = ::Set(::String){"ConcurrentModificationException", "InternalException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESUBSCRIBER         = ::Set(::String){"ThrottlingException"}
    # Creates an event bus. Provisioning is asynchronous: the bus is
    # returned in the CREATING state and transitions to ACTIVE when ready
    # (see the EventBusActive waiter). Retries carrying the same ClientToken
    # are idempotent.
    cbor_operation create_event_bus, "CreateEventBus", ::AWS::EventBridgeV2::CreateEventBusRequest, ::AWS::EventBridgeV2::CreateEventBusResponse,
      errors: [ConcurrentModificationException, IdempotentParameterMismatchException, InvalidStateException, LimitExceededException, ResourceAlreadyExistsException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEEVENTBUS, throttling_error_codes: THROTTLING_ERRORS_CREATEEVENTBUS},
      idempotency_token: true

    # Creates an EventSource, which forwards events from an origin (an AWS
    # service, a partner, or a third-party webhook provider) to an event
    # bus. The event bus must be in the ACTIVE state. This operation is
    # idempotent: retries that use the same ClientToken return the same
    # result.
    cbor_operation create_event_source, "CreateEventSource", ::AWS::EventBridgeV2::CreateEventSourceRequest, ::AWS::EventBridgeV2::CreateEventSourceResponse,
      errors: [ConcurrentModificationException, IdempotentParameterMismatchException, InvalidStateException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEEVENTSOURCE, throttling_error_codes: THROTTLING_ERRORS_CREATEEVENTSOURCE},
      endpoint_params: input.context_params,
      idempotency_token: true

    # Creates a subscriber on an event bus, which delivers matching events
    # to the configured target. The bus must be ACTIVE. Retries carrying the
    # same ClientToken are idempotent. A subscriber that targets an Amazon
    # MSK cluster provisions its connectivity asynchronously after this call
    # returns and begins delivering when its ConnectivityState reaches
    # ACTIVE (see the MskSubscriberActive waiter).
    cbor_operation create_subscriber, "CreateSubscriber", ::AWS::EventBridgeV2::CreateSubscriberRequest, ::AWS::EventBridgeV2::CreateSubscriberResponse,
      errors: [ConcurrentModificationException, IdempotentParameterMismatchException, InvalidStateException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESUBSCRIBER, throttling_error_codes: THROTTLING_ERRORS_CREATESUBSCRIBER},
      endpoint_params: input.context_params,
      idempotency_token: true

    # Deletes an event bus. Deletion is asynchronous: the bus moves to
    # DELETING and disappears when complete (see the EventBusDeleted
    # waiter). A bus with subscribers or event sources cannot be deleted.
    cbor_operation delete_event_bus, "DeleteEventBus", ::AWS::EventBridgeV2::DeleteEventBusRequest, ::AWS::EventBridgeV2::DeleteEventBusResponse,
      errors: [ConcurrentModificationException, InvalidStateException, ResourceInUseException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEEVENTBUS, throttling_error_codes: THROTTLING_ERRORS_DELETEEVENTBUS},
      endpoint_params: input.context_params

    # Deletes an EventSource. Forwarding from its origin stops.
    cbor_operation delete_event_source, "DeleteEventSource", ::AWS::EventBridgeV2::DeleteEventSourceRequest, ::AWS::EventBridgeV2::DeleteEventSourceResponse,
      errors: [ConcurrentModificationException, InvalidStateException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEEVENTSOURCE, throttling_error_codes: THROTTLING_ERRORS_DELETEEVENTSOURCE}

    # Deletes the named resource policy attached to an event bus.
    cbor_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::EventBridgeV2::DeleteResourcePolicyRequest, ::AWS::EventBridgeV2::DeleteResourcePolicyResponse,
      errors: [ConcurrentModificationException, ConflictException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETERESOURCEPOLICY},
      endpoint_params: input.context_params

    # Deletes a subscriber. Events are no longer delivered to its target.
    cbor_operation delete_subscriber, "DeleteSubscriber", ::AWS::EventBridgeV2::DeleteSubscriberRequest, ::AWS::EventBridgeV2::DeleteSubscriberResponse,
      errors: [ConcurrentModificationException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESUBSCRIBER, throttling_error_codes: THROTTLING_ERRORS_DELETESUBSCRIBER}

    # Returns the full configuration and lifecycle state of an event bus.
    cbor_operation describe_event_bus, "DescribeEventBus", ::AWS::EventBridgeV2::DescribeEventBusRequest, ::AWS::EventBridgeV2::DescribeEventBusResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEEVENTBUS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEEVENTBUS},
      endpoint_params: input.context_params

    # Returns the full configuration and lifecycle state of an EventSource.
    cbor_operation describe_event_source, "DescribeEventSource", ::AWS::EventBridgeV2::DescribeEventSourceRequest, ::AWS::EventBridgeV2::DescribeEventSourceResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEEVENTSOURCE, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEEVENTSOURCE}

    # Returns the full configuration and state of a subscriber.
    cbor_operation describe_subscriber, "DescribeSubscriber", ::AWS::EventBridgeV2::DescribeSubscriberRequest, ::AWS::EventBridgeV2::DescribeSubscriberResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBESUBSCRIBER, throttling_error_codes: THROTTLING_ERRORS_DESCRIBESUBSCRIBER}

    # Returns the named resource policy attached to an event bus. Fails with
    # ResourceNotFoundException when the event bus or the named policy does
    # not exist.
    cbor_operation get_resource_policy, "GetResourcePolicy", ::AWS::EventBridgeV2::GetResourcePolicyRequest, ::AWS::EventBridgeV2::GetResourcePolicyResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCEPOLICY},
      endpoint_params: input.context_params

    # Lists the event buses visible to the caller: buses the account owns
    # and buses shared with it through AWS RAM. Shared entries carry
    # identity fields only (Name, EventBusArn, EventBusAccountId); owned
    # entries carry every summary field. Set EventBusAccountId to scope the
    # list to one owner account.
    cbor_operation list_event_buses, "ListEventBuses", ::AWS::EventBridgeV2::ListEventBusesRequest, ::AWS::EventBridgeV2::ListEventBusesResponse,
      errors: [AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEVENTBUSES, throttling_error_codes: THROTTLING_ERRORS_LISTEVENTBUSES}

    # Lists EventSources as summaries. By default the list spans the
    # EventSources the caller account owns; set EventBusArn to scope it to
    # one bus. Use DescribeEventSource to retrieve full configuration.
    cbor_operation list_event_sources, "ListEventSources", ::AWS::EventBridgeV2::ListEventSourcesRequest, ::AWS::EventBridgeV2::ListEventSourcesResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEVENTSOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTEVENTSOURCES},
      endpoint_params: input.context_params

    # Lists the resource policies attached to an event bus as summaries
    # (policy name and revision ID). Use GetResourcePolicy to retrieve a
    # policy document.
    cbor_operation list_resource_policies, "ListResourcePolicies", ::AWS::EventBridgeV2::ListResourcePoliciesRequest, ::AWS::EventBridgeV2::ListResourcePoliciesResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESOURCEPOLICIES, throttling_error_codes: THROTTLING_ERRORS_LISTRESOURCEPOLICIES},
      endpoint_params: input.context_params

    # Lists subscribers as summaries. By default the list spans the
    # subscribers the caller account owns across all buses; set EventBusArn
    # to scope it to one bus. Use DescribeSubscriber to retrieve full
    # configuration.
    cbor_operation list_subscribers, "ListSubscribers", ::AWS::EventBridgeV2::ListSubscribersRequest, ::AWS::EventBridgeV2::ListSubscribersResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSUBSCRIBERS, throttling_error_codes: THROTTLING_ERRORS_LISTSUBSCRIBERS},
      endpoint_params: input.context_params

    # Lists the tags on an event bus, subscriber, or event source.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::EventBridgeV2::ListTagsForResourceRequest, ::AWS::EventBridgeV2::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Publishes events to an event bus.
    #
    # The total size of all event entries in a request must not exceed 1 MB
    # (1,048,576 bytes). The limit applies to the request as a whole, not to
    # individual entries. If you exceed the limit, the request fails with
    # `InvalidInputException` and the service publishes none of the entries
    # in the request.
    cbor_operation put_events, "PutEvents", ::AWS::EventBridgeV2::PutEventsRequest, ::AWS::EventBridgeV2::PutEventsResponse,
      errors: [InternalException, InvalidStateException, ResourceNotFoundException, AccessDeniedException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTEVENTS, throttling_error_codes: THROTTLING_ERRORS_PUTEVENTS},
      endpoint_params: input.context_params

    # Publishes pre-shaped events to an event bus.
    #
    # The total size of all event entries in a request must not exceed 1 MB
    # (1,048,576 bytes), including the `Data` payload and the keys and
    # values of `Metadata` for each entry. The limit applies to the request
    # as a whole, not to individual entries.
    #
    # If you exceed the limit, the request fails with
    # `InvalidInputException`, and the service doesn't publish any of the
    # entries in the request.
    cbor_operation put_raw_events, "PutRawEvents", ::AWS::EventBridgeV2::PutRawEventsRequest, ::AWS::EventBridgeV2::PutRawEventsResponse,
      errors: [InvalidStateException, ResourceNotFoundException, SchemaRegistryUnavailableException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRAWEVENTS, throttling_error_codes: THROTTLING_ERRORS_PUTRAWEVENTS},
      endpoint_params: input.context_params

    # Attaches a named resource policy to an event bus — the only resource
    # type that supports policies; other resource ARNs are rejected. Each
    # bus holds two named policies: "default" (customer-managed, full IAM
    # policy language including Deny) and "AWS_RAM" (written exclusively by
    # AWS Resource Access Manager to reflect resource shares). Both policies
    # are evaluated on cross-account authorization; an explicit Deny in
    # either overrides an Allow in the other. Operations that omit
    # PolicyName target "default". A "default" policy that would grant
    # public access is rejected with PublicPolicyException and is not
    # attached; this check is always on and cannot be disabled.
    cbor_operation put_resource_policy, "PutResourcePolicy", ::AWS::EventBridgeV2::PutResourcePolicyRequest, ::AWS::EventBridgeV2::PutResourcePolicyResponse,
      errors: [ConcurrentModificationException, ConflictException, PolicyLengthExceededException, PublicPolicyException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTRESOURCEPOLICY},
      endpoint_params: input.context_params

    # Revokes a subscriber or an EventSource. The bus owner calls this to
    # withdraw a misbehaving resource attached to their bus. Revocation is
    # terminal: there is no operation that clears it. A revoked resource
    # refuses mutating operations with InvalidStateException; delete stays
    # available for cleanup.
    cbor_operation revoke_resource, "RevokeResource", ::AWS::EventBridgeV2::RevokeResourceRequest, ::AWS::EventBridgeV2::RevokeResourceResponse,
      errors: [ConcurrentModificationException, InvalidStateException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REVOKERESOURCE, throttling_error_codes: THROTTLING_ERRORS_REVOKERESOURCE}

    # Sets a new credential on a webhook EventSource. If you supply
    # Credential, EventBridge uses that value. Otherwise, EventBridge
    # generates one. For HTTP Basic authentication, only the password
    # changes. The username does not change. EventBridge never returns the
    # credential. To read a generated value, call
    # secretsmanager:GetSecretValue on the secret that SecretArn identifies.
    #
    # You can rotate the credential of an EventSource in the ACTIVE,
    # UPDATING, or UPDATE_FAILED state. For a revoked EventSource or an
    # EventSource in any other state, EventBridge returns
    # InvalidStateException. EventBridge also returns InvalidStateException
    # if the secret of the EventSource is scheduled for deletion or has been
    # deleted.
    #
    # If you rotate the credential of one EventSource too many times in 24
    # hours, EventBridge returns LimitExceededException. Retry later. The
    # limit becomes available again automatically.
    #
    # If AWS Secrets Manager throttles the call, EventBridge returns
    # ThrottlingException. Retry later.
    #
    # To use this operation, you must have the following permissions in your
    # IAM policy:
    #
    # - secretsmanager:PutSecretValue on the secret of the EventSource
    # - secretsmanager:GetSecretValue on the secret of the EventSource, for
    #   HTTP Basic authentication only
    # - kms:GenerateDataKey and kms:Decrypt on the AWS KMS key that encrypts
    #   the secret
    #
    # The resource policy of the secret must not deny the secretsmanager
    # actions.
    #
    # EventBridge accepts the new credential when this call returns. In rare
    # cases, the new credential takes up to 2 minutes to reach every
    # EventBridge endpoint.
    #
    # EventBridge also accepts the previous credential for 15 minutes after
    # the rotation. The window ends at the CreatedDate of the AWSCURRENT
    # secret version plus 15 minutes. Only the credential that the most
    # recent rotation replaced stays valid. If you rotate again within 15
    # minutes, the older credential stops working immediately.
    #
    # A retry with the same ClientToken within 8 hours returns the same
    # result and does not rotate again. A retry of a rotation that supplied
    # a value can arrive after a later rotation completed. In that case, the
    # retried value becomes the current credential, and the credential it
    # replaces does not stay valid.
    cbor_operation rotate_webhook_credentials, "RotateWebhookCredentials", ::AWS::EventBridgeV2::RotateWebhookCredentialsRequest, ::AWS::EventBridgeV2::RotateWebhookCredentialsResponse,
      errors: [ConcurrentModificationException, IdempotentParameterMismatchException, InvalidStateException, LimitExceededException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ROTATEWEBHOOKCREDENTIALS, throttling_error_codes: THROTTLING_ERRORS_ROTATEWEBHOOKCREDENTIALS},
      idempotency_token: true

    # Adds or replaces tags on an event bus, subscriber, or event source.
    cbor_operation tag_resource, "TagResource", ::AWS::EventBridgeV2::TagResourceRequest, ::AWS::EventBridgeV2::TagResourceResponse,
      errors: [ConcurrentModificationException, InvalidStateException, LimitExceededException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from an event bus, subscriber, or event source.
    cbor_operation untag_resource, "UntagResource", ::AWS::EventBridgeV2::UntagResourceRequest, ::AWS::EventBridgeV2::UntagResourceResponse,
      errors: [ConcurrentModificationException, InvalidStateException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates an event bus. The update is asynchronous: the bus moves to
    # UPDATING and returns to ACTIVE when the change is applied. Fields
    # omitted from the request are left unchanged.
    cbor_operation update_event_bus, "UpdateEventBus", ::AWS::EventBridgeV2::UpdateEventBusRequest, ::AWS::EventBridgeV2::UpdateEventBusResponse,
      errors: [ConcurrentModificationException, InvalidStateException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEEVENTBUS, throttling_error_codes: THROTTLING_ERRORS_UPDATEEVENTBUS},
      endpoint_params: input.context_params

    # Updates an EventSource. Fields omitted from the request are left
    # unchanged.
    cbor_operation update_event_source, "UpdateEventSource", ::AWS::EventBridgeV2::UpdateEventSourceRequest, ::AWS::EventBridgeV2::UpdateEventSourceResponse,
      errors: [ConcurrentModificationException, InvalidStateException, LimitExceededException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEEVENTSOURCE, throttling_error_codes: THROTTLING_ERRORS_UPDATEEVENTSOURCE}

    # Updates a subscriber. Fields omitted from the request are left
    # unchanged. Changing an Amazon MSK subscriber's connectivity can
    # re-provision it; when it does, the subscriber resumes delivering once
    # its ConnectivityState returns to ACTIVE (see the MskSubscriberActive
    # waiter).
    cbor_operation update_subscriber, "UpdateSubscriber", ::AWS::EventBridgeV2::UpdateSubscriberRequest, ::AWS::EventBridgeV2::UpdateSubscriberResponse,
      errors: [ConcurrentModificationException, InvalidStateException, LimitExceededException, ResourceNotFoundException, AccessDeniedException, InternalException, InvalidInputException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESUBSCRIBER, throttling_error_codes: THROTTLING_ERRORS_UPDATESUBSCRIBER}

    def list_event_buses_pages(input : ListEventBusesRequest) : ::Iterator(ListEventBusesResponse)
      Paginators::ListEventBuses.new(self, input)
    end

    define_kwargs_overload(:list_event_buses_pages, ListEventBusesRequest, ::Iterator(ListEventBusesResponse))

    def list_event_buses_each_item(input : ListEventBusesRequest) : ::Iterator(EventBusSummary)
      list_event_buses_pages(input).flat_map do |page|
        page.event_buses || ::Array(EventBusSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_buses_each_item, ListEventBusesRequest, ::Iterator(EventBusSummary))

    def list_event_sources_pages(input : ListEventSourcesRequest) : ::Iterator(ListEventSourcesResponse)
      Paginators::ListEventSources.new(self, input)
    end

    define_kwargs_overload(:list_event_sources_pages, ListEventSourcesRequest, ::Iterator(ListEventSourcesResponse))

    def list_event_sources_each_item(input : ListEventSourcesRequest) : ::Iterator(EventSourceSummary)
      list_event_sources_pages(input).flat_map do |page|
        page.event_sources || ::Array(EventSourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_sources_each_item, ListEventSourcesRequest, ::Iterator(EventSourceSummary))

    def list_resource_policies_pages(input : ListResourcePoliciesRequest) : ::Iterator(ListResourcePoliciesResponse)
      Paginators::ListResourcePolicies.new(self, input)
    end

    define_kwargs_overload(:list_resource_policies_pages, ListResourcePoliciesRequest, ::Iterator(ListResourcePoliciesResponse))

    def list_resource_policies_each_item(input : ListResourcePoliciesRequest) : ::Iterator(ResourcePolicySummary)
      list_resource_policies_pages(input).flat_map do |page|
        page.policy_summaries || ::Array(ResourcePolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_policies_each_item, ListResourcePoliciesRequest, ::Iterator(ResourcePolicySummary))

    def list_subscribers_pages(input : ListSubscribersRequest) : ::Iterator(ListSubscribersResponse)
      Paginators::ListSubscribers.new(self, input)
    end

    define_kwargs_overload(:list_subscribers_pages, ListSubscribersRequest, ::Iterator(ListSubscribersResponse))

    def list_subscribers_each_item(input : ListSubscribersRequest) : ::Iterator(SubscriberSummary)
      list_subscribers_pages(input).flat_map do |page|
        page.subscribers || ::Array(SubscriberSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscribers_each_item, ListSubscribersRequest, ::Iterator(SubscriberSummary))

    # Waits until the event bus reports ACTIVE. Use after CreateEventBus
    # (bus starts in CREATING) or UpdateEventBus (bus moves to UPDATING)
    # before invoking operations that require an ACTIVE bus. Fails fast on
    # the terminal failure states CREATE_FAILED, UPDATE_FAILED, and
    # DELETE_FAILED, surfacing StateReason. CREATING, UPDATING, and DELETING
    # are intentionally unmodeled intermediate states that fall through to
    # the implicit retry.
    def wait_until_event_bus_active(input : DescribeEventBusRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeEventBusResponse
      AWS::Waiters.poll(
        waiter_name: "EventBusActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeEventBusResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_event_bus(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "ACTIVE" }))))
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
      end.as(DescribeEventBusResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_event_bus_active, DescribeEventBusRequest, DescribeEventBusResponse)

    # Waits until the event bus is fully deleted, signaled by
    # DescribeEventBus returning ResourceNotFoundException. Use after
    # DeleteEventBus. Fails fast on the terminal DELETE_FAILED state,
    # surfacing StateReason; retry DeleteEventBus after removing
    # subscribers.
    def wait_until_event_bus_deleted(input : DescribeEventBusRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "EventBusDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeEventBusResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_event_bus(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_event_bus_deleted, DescribeEventBusRequest, ::Nil)

    # Waits until an Amazon MSK subscriber's connectivity reports ACTIVE.
    # Use after CreateSubscriber or UpdateSubscriber on a subscriber that
    # targets an MSK cluster. Fails fast on PROVISION_FAILED, surfacing
    # MskDetails.StateReason. PROVISIONING falls through to the implicit
    # retry. Applies only to MSK subscribers; other subscribers return no
    # MskDetails, so the waiter times out.
    def wait_until_msk_subscriber_active(input : DescribeSubscriberRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSubscriberResponse
      AWS::Waiters.poll(
        waiter_name: "MskSubscriberActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 300.seconds,
      ) do
        __output : DescribeSubscriberResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_subscriber(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.subscriber_details).try(&.msk_details).try(&.connectivity_state).try { |__v| __v.to_s == "PROVISION_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.subscriber_details).try(&.msk_details).try(&.connectivity_state).try { |__v| __v.to_s == "ACTIVE" }))))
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
      end.as(DescribeSubscriberResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_msk_subscriber_active, DescribeSubscriberRequest, DescribeSubscriberResponse)
    OPERATIONS = {
      {name: :create_event_bus, input: CreateEventBusRequest, output: CreateEventBusResponse, kind: :request},
      {name: :create_event_source, input: CreateEventSourceRequest, output: CreateEventSourceResponse, kind: :request},
      {name: :create_subscriber, input: CreateSubscriberRequest, output: CreateSubscriberResponse, kind: :request},
      {name: :delete_event_bus, input: DeleteEventBusRequest, output: DeleteEventBusResponse, kind: :request},
      {name: :delete_event_source, input: DeleteEventSourceRequest, output: DeleteEventSourceResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_subscriber, input: DeleteSubscriberRequest, output: DeleteSubscriberResponse, kind: :request},
      {name: :describe_event_bus, input: DescribeEventBusRequest, output: DescribeEventBusResponse, kind: :request},
      {name: :describe_event_source, input: DescribeEventSourceRequest, output: DescribeEventSourceResponse, kind: :request},
      {name: :describe_subscriber, input: DescribeSubscriberRequest, output: DescribeSubscriberResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_event_buses, input: ListEventBusesRequest, output: ListEventBusesResponse, kind: :request},
      {name: :list_event_sources, input: ListEventSourcesRequest, output: ListEventSourcesResponse, kind: :request},
      {name: :list_resource_policies, input: ListResourcePoliciesRequest, output: ListResourcePoliciesResponse, kind: :request},
      {name: :list_subscribers, input: ListSubscribersRequest, output: ListSubscribersResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_events, input: PutEventsRequest, output: PutEventsResponse, kind: :request},
      {name: :put_raw_events, input: PutRawEventsRequest, output: PutRawEventsResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :revoke_resource, input: RevokeResourceRequest, output: RevokeResourceResponse, kind: :request},
      {name: :rotate_webhook_credentials, input: RotateWebhookCredentialsRequest, output: RotateWebhookCredentialsResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_event_bus, input: UpdateEventBusRequest, output: UpdateEventBusResponse, kind: :request},
      {name: :update_event_source, input: UpdateEventSourceRequest, output: UpdateEventSourceResponse, kind: :request},
      {name: :update_subscriber, input: UpdateSubscriberRequest, output: UpdateSubscriberResponse, kind: :request},
    }
  end
end
