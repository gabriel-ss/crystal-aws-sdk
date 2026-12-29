require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::EventBridgeV2
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The caller does not have the permissions required to perform the
  # operation. This error is also returned when the operation cannot use the
  # AWS KMS key for the event bus.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # Configuration for forwarding a single AWS service's events from the
  # account's default event bus.
  class AwsServiceEventsSourceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A single AWS service source identifier, e.g. "aws.s3". Wildcards and
    # lists are rejected.
    member aws_service : ::String, "AwsService", required: true

    # A filter pattern, as a JSON string, that defines which of the
    # service's events are forwarded to the event bus. Do not include
    # source, account, or region as top-level fields. If no pattern is
    # specified, all events from the service are forwarded.
    member pattern : ::String, "Pattern"

    # The destination for events that could not be forwarded.
    member on_failure_configuration : AWS::EventBridgeV2::OnFailureConfiguration, "OnFailureConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " aws_service="
      @aws_service.inspect(io)
      io << ", pattern="
      io << "[REDACTED]"
      io << ", on_failure_configuration="
      @on_failure_configuration.inspect(io)
      io << ">"
    end
  end

  # Batching configuration for a subscriber.
  class BatchConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of events to include in a single batch delivered to
    # the target. The service delivers up to this many events per batch;
    # fewer may be delivered when the batch window elapses or the target's
    # per-batch limit is smaller. This is a maximum, not a guaranteed count.
    # Valid range is 1-500 (default: 10, or the target API's per-batch
    # maximum). The resolved value applied by the service is returned on
    # read.
    member max_batch_size : ::Int32, "MaxBatchSize"

    # The maximum time in seconds to wait for a batch to fill before
    # delivering it to the target. This is a maximum; a batch may be
    # delivered sooner if it reaches MaxBatchSize or another delivery
    # condition is met. Valid range is 0-300 (default: 0, meaning no wait).
    # The resolved value applied by the service is always returned on read.
    member max_batch_window_in_seconds : ::Int32, "MaxBatchWindowInSeconds"

    define_shape_methods
  end

  # Lifecycle state of an event bus.
  #
  # - CREATING: Bus creation is in progress.
  # - CREATE_FAILED: Bus creation failed; see StateReason. The bus cannot be
  #   recovered or recreated in place: delete it with DeleteEventBus, then
  #   create a new bus.
  # - ACTIVE: Bus is fully operational and can accept events.
  # - UPDATING: Bus update is in progress.
  # - UPDATE_FAILED: Bus update failed; the bus remains operational with its
  #   previous configuration.
  # - DELETING: Bus deletion is actively in progress.
  # - DELETE_FAILED: Bus deletion failed; see StateReason. Retry
  #   DeleteEventBus after removing subscribers and event sources.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::BusState, BusState,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {Active, "ACTIVE", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  struct ConcurrentModificationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Another change to the resource is already in progress. Retry the
  # request.
  class ConcurrentModificationException < ServiceError
    cbor_error ConcurrentModificationExceptionPayload, message: message
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # A client-supplied precondition (e.g. ExpectedRevisionId on a
  # resource-policy write) did not match the current state of the resource.
  # Retrying the same request will fail again; re-read the resource and
  # re-evaluate before retrying.
  #
  # A conditional request is not retry-safe on its own. If an earlier
  # attempt committed but its response never reached the caller, retrying
  # fails with this error, which is indistinguishable from another writer
  # having won. Compare the resource's current contents with what the
  # request intended: a successful attempt stores a revision ID the caller
  # never saw, so the revision alone cannot tell the two apart, but matching
  # contents mean the change took effect.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # Authentication configuration for public Confluent Schema Registry via
  # EventBridge Connection.
  class ConfluentPublicRegistryConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # EventBridge Connection ARN that provides API Key or OAuth credentials
    # for the registry.
    member connection_arn : ::String, "ConnectionArn", required: true

    define_shape_methods
  end

  # Provisioning state of the connectivity EventBridge sets up between a
  # subscriber and its target cluster. Covers all of that setup (for PRIVATE
  # connectivity: the VPC connection, DNS records, and related resources),
  # so it can lag the state the target service reports for the VPC
  # connection. Distinct from the customer-controlled subscriber State
  # (RUNNING/STOPPED). PROVISIONING: provisioning is in progress.
  # PROVISION_FAILED: provisioning failed; see StateReason. ACTIVE:
  # provisioning is complete and the subscriber is ready for delivery.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::ConnectivityState, ConnectivityState,
    {Provisioning, "PROVISIONING", ""},
    {ProvisionFailed, "PROVISION_FAILED", ""},
    {Active, "ACTIVE", ""},
  )

  class CreateEventBusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Name of an event bus. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'. The grammar
    # matches the name segment of EventBusArn (event-busv2/<name>/<id>), so
    # every valid name can be represented in the bus's ARN. The same type is
    # used everywhere a bus name appears.
    member name : ::String, "Name", required: true

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    # Encryption configuration for an event bus.
    member encryption_configuration : AWS::EventBridgeV2::EncryptionConfiguration, "EncryptionConfiguration"

    # Event storage configuration for an event bus.
    member storage_configuration : AWS::EventBridgeV2::StorageConfiguration, "StorageConfiguration"

    # Tags attached to a resource, as key-value pairs.
    member tags : ::Hash(::String, ::String), "Tags"

    # Unique, case-sensitive identifier that ensures the idempotency of the
    # request. The SDK generates one automatically when the field is
    # omitted.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEventBusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Name of an event bus. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'. The grammar
    # matches the name segment of EventBusArn (event-busv2/<name>/<id>), so
    # every valid name can be represented in the bus's ARN. The same type is
    # used everywhere a bus name appears.
    member name : ::String, "Name"

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    # Encryption configuration for an event bus.
    member encryption_configuration : AWS::EventBridgeV2::EncryptionConfiguration, "EncryptionConfiguration"

    # Event storage configuration of an event bus, as returned on reads.
    member storage_configuration : AWS::EventBridgeV2::StorageConfigurationOutput, "StorageConfiguration"

    # Lifecycle state of an event bus.
    #
    # - CREATING: Bus creation is in progress.
    # - CREATE_FAILED: Bus creation failed; see StateReason. The bus cannot
    #   be recovered or recreated in place: delete it with DeleteEventBus,
    #   then create a new bus.
    # - ACTIVE: Bus is fully operational and can accept events.
    # - UPDATING: Bus update is in progress.
    # - UPDATE_FAILED: Bus update failed; the bus remains operational with
    #   its previous configuration.
    # - DELETING: Bus deletion is actively in progress.
    # - DELETE_FAILED: Bus deletion failed; see StateReason. Retry
    #   DeleteEventBus after removing subscribers and event sources.
    member state : (AWS::EventBridgeV2::BusState | ::String), "State", converter: AWS::EventBridgeV2::Converters::BusState

    # Human-readable explanation of why an event bus is in its current
    # State. Omitted when the bus is in a normal operational state (ACTIVE).
    # It stands in for the error response an asynchronous failure cannot
    # return, so it applies only to resources with an asynchronous
    # lifecycle: event buses. EventSources and subscribers are provisioned
    # synchronously and report failures directly on the request.
    member state_reason : ::String, "StateReason"

    # The time the event bus was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateEventSourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # EventSource name. First character alphanumeric; the rest may add '.',
    # '-', '_'. Names may not begin with the reserved "aws." prefix. The
    # grammar matches the ARN local-name segment in EventSourceArn
    # (event-sourcev2/<type>/<name>/<id>), mirroring EventBusName, so a name
    # the ARN cannot represent cannot be created.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn", required: true, nonblank: true

    # **Required.**
    # Discriminated EventSource configuration. Exactly one variant must be
    # set.
    member configuration : AWS::EventBridgeV2::EventSourceConfiguration::Type, "Configuration", converter: AWS::EventBridgeV2::EventSourceConfiguration, required: true

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    # Tags attached to a resource, as key-value pairs.
    member tags : ::Hash(::String, ::String), "Tags"

    # Unique, case-sensitive identifier that ensures the idempotency of the
    # request. The SDK generates one automatically when the field is
    # omitted.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @event_bus_arn,
      )
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", event_bus_arn="
      @event_bus_arn.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateEventSourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # EventSource ARN: event-sourcev2/<type>/<name>/<id>. The type segment
    # is set by the service (aws.service for AWS service events, aws.partner
    # for partner events, webhook for webhook events) and is not part of the
    # resource's name. The id segment is a 25-character identifier generated
    # by the service.
    member event_source_arn : ::String, "EventSourceArn"

    # EventSource name. First character alphanumeric; the rest may add '.',
    # '-', '_'. Names may not begin with the reserved "aws." prefix. The
    # grammar matches the ARN local-name segment in EventSourceArn
    # (event-sourcev2/<type>/<name>/<id>), mirroring EventBusName, so a name
    # the ARN cannot represent cannot be created.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Lifecycle state of an EventSource. Revocation is reported by the
    # Revoked flag.
    member state : (AWS::EventBridgeV2::EventSourceState | ::String), "State", converter: AWS::EventBridgeV2::Converters::EventSourceState

    # Values EventBridge generated for this EventSource type, such as a
    # webhook's URL and the ARN of its secret. Absent for EventSource types
    # that have no generated values.
    member event_source_details : AWS::EventBridgeV2::EventSourceDetails, "EventSourceDetails"

    # The time the EventSource was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_source_arn="
      @event_source_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", event_bus_arn="
      @event_bus_arn.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", event_source_details="
      io << "[REDACTED]"
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ">"
    end
  end

  class CreateSubscriberRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Name of a subscriber. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn", required: true, nonblank: true

    # **Required.**
    # Configuration for how the subscriber invokes its target.
    member invoke_configuration : AWS::EventBridgeV2::InvokeConfiguration, "InvokeConfiguration", required: true

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    # Configuration for filtering events delivered to a subscriber. On
    # CreateSubscriber, Filters is required and must contain at least one
    # Filter with a non-empty Pattern. On UpdateSubscriber, an empty
    # `FilterConfiguration:{}` clears the existing filter. Any non-empty
    # shape (including `{Language:X}` without Filters) must contain a valid
    # Filters list — same contract as CreateSubscriber. A non-empty
    # Filters list overwrites; an omitted FilterConfiguration preserves
    # existing state. All Filters are implicitly ANDed — an event must
    # match every Filter to be delivered.
    member filter_configuration : AWS::EventBridgeV2::FilterConfiguration, "FilterConfiguration"

    # Delivery ordering mode of a subscriber: FIFO delivers events in order
    # within an event group; UNORDERED delivers without an ordering
    # guarantee.
    member type_ : (AWS::EventBridgeV2::OrderingType | ::String), "Type", converter: AWS::EventBridgeV2::Converters::OrderingType

    # Starting position for a subscriber.
    member starting_position : (AWS::EventBridgeV2::StartingPosition | ::String), "StartingPosition", converter: AWS::EventBridgeV2::Converters::StartingPosition

    # Point-in-time configuration for a subscriber. Only applicable when
    # StartingPosition is POINT_IN_TIME.
    member point_in_time_configuration : AWS::EventBridgeV2::PointInTimeConfiguration, "PointInTimeConfiguration"

    # Batching configuration for a subscriber.
    member batch_configuration : AWS::EventBridgeV2::BatchConfiguration, "BatchConfiguration"

    # Transformer configuration for a subscriber.
    member transformer : AWS::EventBridgeV2::Transformer, "Transformer"

    # Retry policy for a subscriber.
    member retry_policy : AWS::EventBridgeV2::RetryPolicy, "RetryPolicy"

    # On-failure configuration: where a failed delivery is sent. Shared by
    # the subscriber and the EventSource.
    member on_failure_configuration : AWS::EventBridgeV2::OnFailureConfiguration, "OnFailureConfiguration"

    # Log configuration for a subscriber.
    member log_configuration : AWS::EventBridgeV2::LogConfiguration, "LogConfiguration"

    # Customer-controlled run state of a subscriber, set on create or
    # update. Distinct from the bus lifecycle vocabulary, where ACTIVE means
    # "provisioned and healthy". Delivery requires State RUNNING on a
    # subscriber that is not revoked.
    member state : (AWS::EventBridgeV2::SubscriberState | ::String), "State", converter: AWS::EventBridgeV2::Converters::SubscriberState

    # Tags attached to a resource, as key-value pairs.
    member tags : ::Hash(::String, ::String), "Tags"

    # Unique, case-sensitive identifier that ensures the idempotency of the
    # request. The SDK generates one automatically when the field is
    # omitted.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @event_bus_arn,
      )
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", event_bus_arn="
      @event_bus_arn.inspect(io)
      io << ", invoke_configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", filter_configuration="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", starting_position="
      @starting_position.inspect(io)
      io << ", point_in_time_configuration="
      @point_in_time_configuration.inspect(io)
      io << ", batch_configuration="
      @batch_configuration.inspect(io)
      io << ", transformer="
      io << "[REDACTED]"
      io << ", retry_policy="
      @retry_policy.inspect(io)
      io << ", on_failure_configuration="
      @on_failure_configuration.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateSubscriberResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that uniquely identifies a subscriber.
    member subscriber_arn : ::String, "SubscriberArn"

    # Name of a subscriber. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Delivery ordering mode of a subscriber: FIFO delivers events in order
    # within an event group; UNORDERED delivers without an ordering
    # guarantee.
    member type_ : (AWS::EventBridgeV2::OrderingType | ::String), "Type", converter: AWS::EventBridgeV2::Converters::OrderingType

    # Starting position for a subscriber.
    member starting_position : (AWS::EventBridgeV2::StartingPosition | ::String), "StartingPosition", converter: AWS::EventBridgeV2::Converters::StartingPosition

    # Point-in-time configuration for a subscriber. Only applicable when
    # StartingPosition is POINT_IN_TIME.
    member point_in_time_configuration : AWS::EventBridgeV2::PointInTimeConfiguration, "PointInTimeConfiguration"

    # Customer-controlled run state of a subscriber, set on create or
    # update. Distinct from the bus lifecycle vocabulary, where ACTIVE means
    # "provisioned and healthy". Delivery requires State RUNNING on a
    # subscriber that is not revoked.
    member state : (AWS::EventBridgeV2::SubscriberState | ::String), "State", converter: AWS::EventBridgeV2::Converters::SubscriberState

    # The time the subscriber was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    member subscriber_details : AWS::EventBridgeV2::SubscriberDetails, "SubscriberDetails"

    define_shape_methods
  end

  # Deduplication settings for a publish request.
  class DeduplicationConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # How duplicate events are detected: by a hash of the event content
    # (CONTENT_BASED). To deduplicate by a caller-supplied token instead,
    # omit DeduplicationConfiguration and set DeduplicationId on each entry.
    member deduplication_type : (AWS::EventBridgeV2::DeduplicationType | ::String), "DeduplicationType", converter: AWS::EventBridgeV2::Converters::DeduplicationType, required: true

    define_shape_methods
  end

  # How duplicate events are detected: by a hash of the event content
  # (CONTENT_BASED). To deduplicate by a caller-supplied token instead, omit
  # DeduplicationConfiguration and set DeduplicationId on each entry.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::DeduplicationType, DeduplicationType,
    {ContentBased, "CONTENT_BASED", ""},
  )

  class DeleteEventBusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn", required: true, nonblank: true

    define_shape_methods

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @event_bus_arn,
      )
    end
  end

  class DeleteEventBusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteEventSourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # EventSource ARN: event-sourcev2/<type>/<name>/<id>. The type segment
    # is set by the service (aws.service for AWS service events, aws.partner
    # for partner events, webhook for webhook events) and is not part of the
    # resource's name. The id segment is a 25-character identifier generated
    # by the service.
    member event_source_arn : ::String, "EventSourceArn", required: true

    define_shape_methods
  end

  class DeleteEventSourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member resource_arn : ::String, "ResourceArn", required: true, nonblank: true

    # Which named policy to delete. Defaults to "default" when omitted (a
    # delete AWS Resource Access Manager makes on the owner's behalf
    # resolves to "AWS_RAM" instead). The two writers are exclusive in both
    # directions — only Resource Access Manager can delete "AWS_RAM", and
    # only the bus owner can delete "default" — so naming the other
    # party's policy fails with AccessDeniedException. A well-formed name
    # that is neither of the two fails with InvalidInputException.
    member policy_name : ::String, "PolicyName"

    # The delete succeeds only if the named policy's current revision ID
    # matches this value; if it differs or the policy does not exist, the
    # operation fails with ConflictException. The "NO_POLICY" sentinel is
    # not valid here. When omitted, deleting an absent policy is an
    # idempotent success. Supplying this value makes the delete
    # non-idempotent: once it succeeds the expected revision no longer
    # exists, so retrying an unanswered request fails with ConflictException
    # even though the policy was deleted. To establish the outcome, read the
    # policy back: ResourceNotFoundException means the delete took effect.
    member expected_revision_id : ::String, "ExpectedRevisionId"

    define_shape_methods

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @resource_arn,
      )
    end
  end

  class DeleteResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Revision ID of the policy that was deleted. Absent when no policy was
    # deleted.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  class DeleteSubscriberRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies a subscriber.
    member subscriber_arn : ::String, "SubscriberArn", required: true

    define_shape_methods
  end

  class DeleteSubscriberResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeEventBusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn", required: true, nonblank: true

    define_shape_methods

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @event_bus_arn,
      )
    end
  end

  class DescribeEventBusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Name of an event bus. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'. The grammar
    # matches the name segment of EventBusArn (event-busv2/<name>/<id>), so
    # every valid name can be represented in the bus's ARN. The same type is
    # used everywhere a bus name appears.
    member name : ::String, "Name"

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    # Encryption configuration for an event bus.
    member encryption_configuration : AWS::EventBridgeV2::EncryptionConfiguration, "EncryptionConfiguration"

    # Event storage configuration of an event bus, as returned on reads.
    member storage_configuration : AWS::EventBridgeV2::StorageConfigurationOutput, "StorageConfiguration"

    # The time the event bus was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the event bus was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # Lifecycle state of an event bus.
    #
    # - CREATING: Bus creation is in progress.
    # - CREATE_FAILED: Bus creation failed; see StateReason. The bus cannot
    #   be recovered or recreated in place: delete it with DeleteEventBus,
    #   then create a new bus.
    # - ACTIVE: Bus is fully operational and can accept events.
    # - UPDATING: Bus update is in progress.
    # - UPDATE_FAILED: Bus update failed; the bus remains operational with
    #   its previous configuration.
    # - DELETING: Bus deletion is actively in progress.
    # - DELETE_FAILED: Bus deletion failed; see StateReason. Retry
    #   DeleteEventBus after removing subscribers and event sources.
    member state : (AWS::EventBridgeV2::BusState | ::String), "State", converter: AWS::EventBridgeV2::Converters::BusState

    # Human-readable explanation of why an event bus is in its current
    # State. Omitted when the bus is in a normal operational state (ACTIVE).
    # It stands in for the error response an asynchronous failure cannot
    # return, so it applies only to resources with an asynchronous
    # lifecycle: event buses. EventSources and subscribers are provisioned
    # synchronously and report failures directly on the request.
    member state_reason : ::String, "StateReason"

    define_shape_methods
  end

  class DescribeEventSourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # EventSource ARN: event-sourcev2/<type>/<name>/<id>. The type segment
    # is set by the service (aws.service for AWS service events, aws.partner
    # for partner events, webhook for webhook events) and is not part of the
    # resource's name. The id segment is a 25-character identifier generated
    # by the service.
    member event_source_arn : ::String, "EventSourceArn", required: true

    define_shape_methods
  end

  class DescribeEventSourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # EventSource ARN: event-sourcev2/<type>/<name>/<id>. The type segment
    # is set by the service (aws.service for AWS service events, aws.partner
    # for partner events, webhook for webhook events) and is not part of the
    # resource's name. The id segment is a 25-character identifier generated
    # by the service.
    member event_source_arn : ::String, "EventSourceArn"

    # EventSource name. First character alphanumeric; the rest may add '.',
    # '-', '_'. Names may not begin with the reserved "aws." prefix. The
    # grammar matches the ARN local-name segment in EventSourceArn
    # (event-sourcev2/<type>/<name>/<id>), mirroring EventBusName, so a name
    # the ARN cannot represent cannot be created.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Discriminated EventSource configuration. Exactly one variant must be
    # set.
    member configuration : AWS::EventBridgeV2::EventSourceConfiguration::Type, "Configuration", converter: AWS::EventBridgeV2::EventSourceConfiguration

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    # Lifecycle state of an EventSource. Revocation is reported by the
    # Revoked flag.
    member state : (AWS::EventBridgeV2::EventSourceState | ::String), "State", converter: AWS::EventBridgeV2::Converters::EventSourceState

    # True when the bus owner has withdrawn this EventSource. Present only
    # when true, so an absent member means the EventSource is not revoked.
    # Revocation is terminal: it never returns to false. Mutating operations
    # on a revoked EventSource fail with InvalidStateException, except
    # DeleteEventSource, which stays available so a revoked EventSource can
    # still be cleaned up.
    member revoked : ::Bool, "Revoked"

    # Values EventBridge generated for this EventSource type, such as a
    # webhook's URL and the ARN of its secret. Absent for EventSource types
    # that have no generated values.
    member event_source_details : AWS::EventBridgeV2::EventSourceDetails, "EventSourceDetails"

    # The time the EventSource was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the EventSource was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_source_arn="
      @event_source_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", event_bus_arn="
      @event_bus_arn.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", revoked="
      @revoked.inspect(io)
      io << ", event_source_details="
      io << "[REDACTED]"
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ">"
    end
  end

  class DescribeSubscriberRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies a subscriber.
    member subscriber_arn : ::String, "SubscriberArn", required: true

    define_shape_methods
  end

  class DescribeSubscriberResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that uniquely identifies a subscriber.
    member subscriber_arn : ::String, "SubscriberArn"

    # Name of a subscriber. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Configuration for how the subscriber invokes its target.
    member invoke_configuration : AWS::EventBridgeV2::InvokeConfiguration, "InvokeConfiguration"

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    # Configuration for filtering events delivered to a subscriber. On
    # CreateSubscriber, Filters is required and must contain at least one
    # Filter with a non-empty Pattern. On UpdateSubscriber, an empty
    # `FilterConfiguration:{}` clears the existing filter. Any non-empty
    # shape (including `{Language:X}` without Filters) must contain a valid
    # Filters list — same contract as CreateSubscriber. A non-empty
    # Filters list overwrites; an omitted FilterConfiguration preserves
    # existing state. All Filters are implicitly ANDed — an event must
    # match every Filter to be delivered.
    member filter_configuration : AWS::EventBridgeV2::FilterConfiguration, "FilterConfiguration"

    # Delivery ordering mode of a subscriber: FIFO delivers events in order
    # within an event group; UNORDERED delivers without an ordering
    # guarantee.
    member type_ : (AWS::EventBridgeV2::OrderingType | ::String), "Type", converter: AWS::EventBridgeV2::Converters::OrderingType

    # Starting position for a subscriber.
    member starting_position : (AWS::EventBridgeV2::StartingPosition | ::String), "StartingPosition", converter: AWS::EventBridgeV2::Converters::StartingPosition

    # Point-in-time configuration for a subscriber. Only applicable when
    # StartingPosition is POINT_IN_TIME.
    member point_in_time_configuration : AWS::EventBridgeV2::PointInTimeConfiguration, "PointInTimeConfiguration"

    # Batching configuration for a subscriber.
    member batch_configuration : AWS::EventBridgeV2::BatchConfiguration, "BatchConfiguration"

    # Transformer configuration for a subscriber.
    member transformer : AWS::EventBridgeV2::Transformer, "Transformer"

    # Retry policy for a subscriber.
    member retry_policy : AWS::EventBridgeV2::RetryPolicy, "RetryPolicy"

    # On-failure configuration: where a failed delivery is sent. Shared by
    # the subscriber and the EventSource.
    member on_failure_configuration : AWS::EventBridgeV2::OnFailureConfiguration, "OnFailureConfiguration"

    # Log configuration for a subscriber.
    member log_configuration : AWS::EventBridgeV2::LogConfiguration, "LogConfiguration"

    # Customer-controlled run state of a subscriber, set on create or
    # update. Distinct from the bus lifecycle vocabulary, where ACTIVE means
    # "provisioned and healthy". Delivery requires State RUNNING on a
    # subscriber that is not revoked.
    member state : (AWS::EventBridgeV2::SubscriberState | ::String), "State", converter: AWS::EventBridgeV2::Converters::SubscriberState

    # True when the bus owner has revoked this subscriber. Present only when
    # true, so an absent member means the subscriber is not revoked.
    # Revocation is terminal: it never returns to false. Mutating operations
    # on a revoked subscriber fail with InvalidStateException, except
    # DeleteSubscriber, which stays available so a revoked subscriber can
    # still be cleaned up.
    member revoked : ::Bool, "Revoked"

    # The time the subscriber was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the subscriber was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    member subscriber_details : AWS::EventBridgeV2::SubscriberDetails, "SubscriberDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " subscriber_arn="
      @subscriber_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", event_bus_arn="
      @event_bus_arn.inspect(io)
      io << ", invoke_configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", filter_configuration="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", starting_position="
      @starting_position.inspect(io)
      io << ", point_in_time_configuration="
      @point_in_time_configuration.inspect(io)
      io << ", batch_configuration="
      @batch_configuration.inspect(io)
      io << ", transformer="
      io << "[REDACTED]"
      io << ", retry_policy="
      @retry_policy.inspect(io)
      io << ", on_failure_configuration="
      @on_failure_configuration.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", revoked="
      @revoked.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", subscriber_details="
      @subscriber_details.inspect(io)
      io << ">"
    end
  end

  # Encryption configuration for an event bus.
  class EncryptionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier of the AWS KMS customer managed key used to encrypt events:
    # a key ID, key ARN, alias name, or alias ARN. When absent, events are
    # encrypted with an AWS owned key.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    define_shape_methods
  end

  # Summary of an event bus, as returned by ListEventBuses.
  class EventBusSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Name of an event bus. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'. The grammar
    # matches the name segment of EventBusArn (event-busv2/<name>/<id>), so
    # every valid name can be represented in the bus's ARN. The same type is
    # used everywhere a bus name appears.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    # The time the event bus was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the event bus was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # Lifecycle state of an event bus.
    #
    # - CREATING: Bus creation is in progress.
    # - CREATE_FAILED: Bus creation failed; see StateReason. The bus cannot
    #   be recovered or recreated in place: delete it with DeleteEventBus,
    #   then create a new bus.
    # - ACTIVE: Bus is fully operational and can accept events.
    # - UPDATING: Bus update is in progress.
    # - UPDATE_FAILED: Bus update failed; the bus remains operational with
    #   its previous configuration.
    # - DELETING: Bus deletion is actively in progress.
    # - DELETE_FAILED: Bus deletion failed; see StateReason. Retry
    #   DeleteEventBus after removing subscribers and event sources.
    member state : (AWS::EventBridgeV2::BusState | ::String), "State", converter: AWS::EventBridgeV2::Converters::BusState

    # Human-readable explanation of why an event bus is in its current
    # State. Omitted when the bus is in a normal operational state (ACTIVE).
    # It stands in for the error response an asynchronous failure cannot
    # return, so it applies only to resources with an asynchronous
    # lifecycle: event buses. EventSources and subscribers are provisioned
    # synchronously and report failures directly on the request.
    member state_reason : ::String, "StateReason"

    # AWS Account Id.
    member event_bus_account_id : ::String, "EventBusAccountId"

    define_shape_methods
  end

  # Parameters for forwarding events to another EventBridge event bus.
  class EventBusV2Parameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Customer-defined metadata forwarded with each event.
    member metadata : ::Hash(::String, ::String), "Metadata"

    # Customer-controllable system metadata attached to each forwarded
    # event.
    member system_metadata : AWS::EventBridgeV2::EventBusV2SystemMetadata, "SystemMetadata"

    # Deduplication settings applied to the forwarded events on the
    # downstream bus.
    member deduplication_configuration : AWS::EventBridgeV2::DeduplicationConfiguration, "DeduplicationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " metadata="
      io << "[REDACTED]"
      io << ", system_metadata="
      io << "[REDACTED]"
      io << ", deduplication_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Customer-controllable system metadata attached to events forwarded to
  # the downstream event bus.
  class EventBusV2SystemMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Event group ID for FIFO ordering on the downstream bus. Accepts a
    # literal or a JSONata expression.
    member event_group_id : ::String, "EventGroupId"

    # Deduplication ID for FIFO deduplication on the downstream bus. Accepts
    # a literal or a JSONata expression.
    member deduplication_id : ::String, "DeduplicationId"

    define_shape_methods
  end

  # Discriminated EventSource configuration. Exactly one variant must be set.
  module EventSourceConfiguration
    module Readers
      define_variant_readers(
        {as_aws_service_events_configuration, Variants::AwsServiceEventsConfiguration, AWS::EventBridgeV2::AwsServiceEventsSourceConfiguration},
        {as_partner_events_configuration, Variants::PartnerEventsConfiguration, AWS::EventBridgeV2::PartnerEventsSourceConfiguration},
        {as_webhook_events_configuration, Variants::WebhookEventsConfiguration, AWS::EventBridgeV2::WebhookEventsSourceConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Configuration for forwarding a single AWS service's events from the
      # account's default event bus.
      class AwsServiceEventsConfiguration
        getter value : AWS::EventBridgeV2::AwsServiceEventsSourceConfiguration

        def initialize(@value : AWS::EventBridgeV2::AwsServiceEventsSourceConfiguration)
        end

        include Readers
        override_variant_reader(as_aws_service_events_configuration, AWS::EventBridgeV2::AwsServiceEventsSourceConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("AwsServiceEventsConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Configuration for forwarding a partner event source's events through a
      # managed partner event bus.
      class PartnerEventsConfiguration
        getter value : AWS::EventBridgeV2::PartnerEventsSourceConfiguration

        def initialize(@value : AWS::EventBridgeV2::PartnerEventsSourceConfiguration)
        end

        include Readers
        override_variant_reader(as_partner_events_configuration, AWS::EventBridgeV2::PartnerEventsSourceConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("PartnerEventsConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Configuration for receiving events that a third-party provider sends
      # to an HTTPS webhook URL.
      class WebhookEventsConfiguration
        getter value : AWS::EventBridgeV2::WebhookEventsSourceConfiguration

        def initialize(@value : AWS::EventBridgeV2::WebhookEventsSourceConfiguration)
        end

        include Readers
        override_variant_reader(as_webhook_events_configuration, AWS::EventBridgeV2::WebhookEventsSourceConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("WebhookEventsConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::AwsServiceEventsConfiguration | Variants::PartnerEventsConfiguration | Variants::WebhookEventsConfiguration | Unknown

    define_variant_factories(
      {aws_service_events_configuration, AwsServiceEventsConfiguration, AWS::EventBridgeV2::AwsServiceEventsSourceConfiguration},
      {partner_events_configuration, PartnerEventsConfiguration, AWS::EventBridgeV2::PartnerEventsSourceConfiguration},
      {webhook_events_configuration, WebhookEventsConfiguration, AWS::EventBridgeV2::WebhookEventsSourceConfiguration},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "AwsServiceEventsConfiguration" then Variants::AwsServiceEventsConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::EventBridgeV2::AwsServiceEventsSourceConfiguration))
                 when "PartnerEventsConfiguration"    then Variants::PartnerEventsConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::EventBridgeV2::PartnerEventsSourceConfiguration))
                 when "WebhookEventsConfiguration"    then Variants::WebhookEventsConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::EventBridgeV2::WebhookEventsSourceConfiguration))
                 else                                      (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("EventSourceConfiguration", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("EventSourceConfiguration", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Values EventBridge generated for an EventSource that depend on its type.
  # Only the member for the EventSource's type is set. Returned in responses
  # only. You never supply these values.
  class EventSourceDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Values generated for a webhook EventSource.
    member webhook_details : AWS::EventBridgeV2::WebhookDetails, "WebhookDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " webhook_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Lifecycle state of an EventSource. Revocation is reported by the Revoked
  # flag.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::EventSourceState, EventSourceState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Summary of an EventSource, as returned by ListEventSources.
  class EventSourceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # EventSource ARN: event-sourcev2/<type>/<name>/<id>. The type segment
    # is set by the service (aws.service for AWS service events, aws.partner
    # for partner events, webhook for webhook events) and is not part of the
    # resource's name. The id segment is a 25-character identifier generated
    # by the service.
    member event_source_arn : ::String, "EventSourceArn"

    # EventSource name. First character alphanumeric; the rest may add '.',
    # '-', '_'. Names may not begin with the reserved "aws." prefix. The
    # grammar matches the ARN local-name segment in EventSourceArn
    # (event-sourcev2/<type>/<name>/<id>), mirroring EventBusName, so a name
    # the ARN cannot represent cannot be created.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Origin type of an EventSource.
    #
    # - AWS_SERVICE_EVENTS - Events from an AWS service.
    # - PARTNER_EVENTS - Events from a partner event source.
    # - WEBHOOK_EVENTS - Events that a third-party provider sends to a
    #   webhook URL.
    member type_ : (AWS::EventBridgeV2::EventSourceType | ::String), "Type", converter: AWS::EventBridgeV2::Converters::EventSourceType

    # Lifecycle state of an EventSource. Revocation is reported by the
    # Revoked flag.
    member state : (AWS::EventBridgeV2::EventSourceState | ::String), "State", converter: AWS::EventBridgeV2::Converters::EventSourceState

    # True when the bus owner has withdrawn this EventSource. Present only
    # when true, so a bus owner listing EventSources sees at a glance which
    # ones they revoked. See DescribeEventSourceResponse$Revoked.
    member revoked : ::Bool, "Revoked"

    # The time the EventSource was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the EventSource was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # AWS Account Id.
    member event_source_account_id : ::String, "EventSourceAccountId"

    define_shape_methods
  end

  # Origin type of an EventSource.
  #
  # - AWS_SERVICE_EVENTS - Events from an AWS service.
  # - PARTNER_EVENTS - Events from a partner event source.
  # - WEBHOOK_EVENTS - Events that a third-party provider sends to a webhook
  #   URL.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::EventSourceType, EventSourceType,
    {AwsServiceEvents, "AWS_SERVICE_EVENTS", ""},
    {PartnerEvents, "PARTNER_EVENTS", ""},
    {WebhookEvents, "WEBHOOK_EVENTS", ""},
  )

  # A single filter entry within a FilterConfiguration.
  class Filter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An event pattern, as a JSON string, that selects which events match.
    member pattern : ::String, "Pattern", required: true

    # **Required.**
    # Scope of a filter pattern within a FilterConfiguration.
    member scope : (AWS::EventBridgeV2::FilterScope | ::String), "Scope", converter: AWS::EventBridgeV2::Converters::FilterScope, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pattern="
      io << "[REDACTED]"
      io << ", scope="
      @scope.inspect(io)
      io << ">"
    end
  end

  # Configuration for filtering events delivered to a subscriber. On
  # CreateSubscriber, Filters is required and must contain at least one
  # Filter with a non-empty Pattern. On UpdateSubscriber, an empty
  # `FilterConfiguration:{}` clears the existing filter. Any non-empty shape
  # (including `{Language:X}` without Filters) must contain a valid Filters
  # list — same contract as CreateSubscriber. A non-empty Filters list
  # overwrites; an omitted FilterConfiguration preserves existing state. All
  # Filters are implicitly ANDed — an event must match every Filter to be
  # delivered.
  class FilterConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Defaults to EVENT_BRIDGE_PATTERN when not specified.
    member language : (AWS::EventBridgeV2::FilterLanguage | ::String), "Language", converter: AWS::EventBridgeV2::Converters::FilterLanguage

    # List of filters. An event must match every filter to be delivered.
    member filters : ::Array(AWS::EventBridgeV2::Filter), "Filters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " language="
      @language.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Language used for filter pattern matching.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::FilterLanguage, FilterLanguage,
    {EventBridgePattern, "EVENT_BRIDGE_PATTERN", ""},
  )

  # Scope of a filter pattern within a FilterConfiguration.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::FilterScope, FilterScope,
    {Data, "DATA", ""},
    {Metadata, "METADATA", ""},
    {SystemMetadata, "SYSTEM_METADATA", ""},
  )

  class GetResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member resource_arn : ::String, "ResourceArn", required: true, nonblank: true

    # Which named policy to read. Defaults to "default" when omitted (a read
    # AWS Resource Access Manager makes on the owner's behalf resolves to
    # "AWS_RAM" instead). Unlike writing, neither name is reserved on a
    # read: the bus owner can read both. There is no fallback between the
    # two, so a bus shared only through Resource Access Manager fails with
    # ResourceNotFoundException until "AWS_RAM" is named explicitly. A
    # well-formed name that is neither of the two fails with
    # InvalidInputException.
    member policy_name : ::String, "PolicyName"

    define_shape_methods

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @resource_arn,
      )
    end
  end

  # Returned only when the named policy exists. A missing event bus or a
  # missing named policy fails with ResourceNotFoundException rather than
  # returning an empty or null policy document. Every member is therefore
  # always present on a successful response.
  class GetResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A resource policy document, as a JSON string. The maximum size is
    # 389,120 bytes of UTF-8; the byte limit is enforced by the service.
    member policy_document : ::String, "PolicyDocument", required: true

    # **Required.**
    # Name of a policy attached to a resource. Valid values: "default" (the
    # customer-managed policy) and "AWS_RAM" (managed exclusively by AWS
    # Resource Access Manager). Any other value is rejected.
    member policy_name : ::String, "PolicyName", required: true

    # **Required.**
    # Revision ID of a resource policy. A new revision ID is generated on
    # every successful write.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  # HTTP invocation parameters for subscribers (API Gateway / API
  # Destination). Values are forwarded to the HTTP endpoint.
  class HttpParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Values substituted, in order, for the path-parameter placeholders in
    # an HTTP target's endpoint path.
    member path_parameter_values : ::Array(::String), "PathParameterValues"

    # Map of HTTP header names to values, sent with the request to an HTTP
    # target.
    member header_parameters : ::Hash(::String, ::String), "HeaderParameters"

    # Map of query-string parameter names to values, appended to the request
    # to an HTTP target.
    member query_string_parameters : ::Hash(::String, ::String), "QueryStringParameters"

    # Timeout in seconds for each invocation of the target (1-30).
    # String-typed (not integer) so the value may be a JSONata expression.
    member invocation_timeout_seconds : ::String, "InvocationTimeoutSeconds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " path_parameter_values="
      io << "[REDACTED]"
      io << ", header_parameters="
      io << "[REDACTED]"
      io << ", query_string_parameters="
      io << "[REDACTED]"
      io << ", invocation_timeout_seconds="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct IdempotentParameterMismatchExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request reuses the client token of an earlier request with different
  # parameters. Use a new client token, or resend the earlier request
  # unchanged.
  class IdempotentParameterMismatchException < ServiceError
    cbor_error IdempotentParameterMismatchExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::IncludePayload, IncludePayload,
    {Full, "FULL", ""},
    {OnErrorOnly, "ON_ERROR_ONLY", ""},
  )

  struct InternalExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because of an internal service error. Retry the
  # request.
  class InternalException < ServiceError
    cbor_error InternalExceptionPayload, message: message
  end

  struct InvalidInputExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # A request parameter is missing or not valid.
  class InvalidInputException < ServiceError
    cbor_error InvalidInputExceptionPayload, message: message
  end

  struct InvalidStateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource is not in a state that allows the operation. For example,
  # an event bus that is still being created cannot accept events.
  class InvalidStateException < ServiceError
    cbor_error InvalidStateExceptionPayload, message: message
  end

  # How a compute target is invoked: EVENT invokes asynchronously and
  # returns once the target has accepted the request; REQUEST_RESPONSE waits
  # for the target to finish and surfaces its result.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::InvocationType, InvocationType,
    {Event, "EVENT", ""},
    {RequestResponse, "REQUEST_RESPONSE", ""},
  )

  # Configuration for how the subscriber invokes its target.
  class InvokeConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # IAM role the service assumes to invoke the target. Must belong to the
    # calling account.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # ARN of the target a subscriber invokes. The resource grammar is
    # service-neutral because target services use different separators and
    # the USI form omits region and account.
    member target_arn : ::String, "TargetArn", required: true

    # Lambda invocation parameters for subscribers. Values are forwarded to
    # the Lambda Invoke API. Every string member accepts a literal or a
    # JSONata expression (e.g. "{% $events.Data.qualifier %}").
    member lambda_parameters : AWS::EventBridgeV2::LambdaParameters, "LambdaParameters"

    # SQS invocation parameters for subscribers. Values are forwarded to the
    # SQS SendMessageBatch API. All scalar values accept a literal or a
    # JSONata expression (e.g. "{% $events.Data.groupId %}").
    member sqs_parameters : AWS::EventBridgeV2::SqsParameters, "SqsParameters"

    # SNS invocation parameters for subscribers. Values are forwarded to the
    # SNS PublishBatch API. All scalar values accept a literal or a JSONata
    # expression (e.g. "{% $events.Data.groupId %}").
    member sns_parameters : AWS::EventBridgeV2::SnsParameters, "SnsParameters"

    # Kinesis Data Streams invocation parameters for subscribers. Values are
    # forwarded to the Kinesis PutRecords API. All scalar values accept a
    # literal or a JSONata expression (e.g. "{% $events.Data.partitionKey
    # %}").
    member kinesis_parameters : AWS::EventBridgeV2::KinesisParameters, "KinesisParameters"

    # Step Functions invocation parameters for subscribers. Values are
    # forwarded to the Step Functions StartExecution or StartSyncExecution
    # API. Every string member accepts a literal or a JSONata expression
    # (e.g. "{% $events.Data.executionName %}").
    member step_functions_parameters : AWS::EventBridgeV2::StepFunctionsParameters, "StepFunctionsParameters"

    # HTTP invocation parameters for subscribers (API Gateway / API
    # Destination). Values are forwarded to the HTTP endpoint.
    member http_parameters : AWS::EventBridgeV2::HttpParameters, "HttpParameters"

    # Parameters for USI (Universal Service Integration) targets. Used when
    # TargetArn is in the format
    # arn:aws:events:::aws-sdk:{service}:{apiAction}
    member universal_target_parameters : AWS::EventBridgeV2::UniversalTargetParameters, "UniversalTargetParameters"

    # Parameters for forwarding events to another EventBridge event bus.
    member event_bus_v2_parameters : AWS::EventBridgeV2::EventBusV2Parameters, "EventBusV2Parameters"

    # MSK (Apache Kafka) invocation parameters for subscribers targeting an
    # Amazon MSK cluster.
    member msk_parameters : AWS::EventBridgeV2::MskParameters, "MskParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_arn="
      @role_arn.inspect(io)
      io << ", target_arn="
      @target_arn.inspect(io)
      io << ", lambda_parameters="
      io << "[REDACTED]"
      io << ", sqs_parameters="
      io << "[REDACTED]"
      io << ", sns_parameters="
      io << "[REDACTED]"
      io << ", kinesis_parameters="
      io << "[REDACTED]"
      io << ", step_functions_parameters="
      io << "[REDACTED]"
      io << ", http_parameters="
      io << "[REDACTED]"
      io << ", universal_target_parameters="
      io << "[REDACTED]"
      io << ", event_bus_v2_parameters="
      io << "[REDACTED]"
      io << ", msk_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # JSONata transform settings for a subscriber.
  class JsonataConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # JSONata expression to transform the event. Must be wrapped in {% %}
    # delimiters.
    member expression : ::String, "Expression", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " expression="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Kinesis Data Streams invocation parameters for subscribers. Values are
  # forwarded to the Kinesis PutRecords API. All scalar values accept a
  # literal or a JSONata expression (e.g. "{% $events.Data.partitionKey
  # %}").
  class KinesisParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Required by PutRecords even when an explicit hash key is supplied.
    # Accepts JSONata expression.
    member partition_key : ::String, "PartitionKey"

    # Explicit hash key forwarded to PutRecords unchanged. Accepts JSONata
    # expression.
    member explicit_hash_key : ::String, "ExplicitHashKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " partition_key="
      io << "[REDACTED]"
      io << ", explicit_hash_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Lambda invocation parameters for subscribers. Values are forwarded to
  # the Lambda Invoke API. Every string member accepts a literal or a
  # JSONata expression (e.g. "{% $events.Data.qualifier %}").
  class LambdaParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Lambda invocation type. EVENT invokes the function asynchronously;
    # REQUEST_RESPONSE waits for its result.
    member invocation_type : (AWS::EventBridgeV2::InvocationType | ::String), "InvocationType", converter: AWS::EventBridgeV2::Converters::InvocationType

    # Lambda qualifier: $LATEST, $LATEST.PUBLISHED, a numeric version, or an
    # alias. Accepts a JSONata expression.
    member qualifier : ::String, "Qualifier"

    # Durable execution name. Accepts a JSONata expression.
    member durable_execution_name : ::String, "DurableExecutionName"

    # Tenant identifier. Accepts a JSONata expression.
    member tenant_id : ::String, "TenantId"

    # Timeout in seconds for each invocation of the target. String-typed so
    # the value may be a JSONata expression.
    member invocation_timeout_seconds : ::String, "InvocationTimeoutSeconds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invocation_type="
      io << "[REDACTED]"
      io << ", qualifier="
      io << "[REDACTED]"
      io << ", durable_execution_name="
      io << "[REDACTED]"
      io << ", tenant_id="
      io << "[REDACTED]"
      io << ", invocation_timeout_seconds="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request would exceed a service quota for the account.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  class ListEventBusesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Name of an event bus. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'. The grammar
    # matches the name segment of EventBusArn (event-busv2/<name>/<id>), so
    # every valid name can be represented in the bus's ARN. The same type is
    # used everywhere a bus name appears.
    member name_prefix : ::String, "NamePrefix"

    # AWS Account Id.
    member event_bus_account_id : ::String, "EventBusAccountId"

    # Opaque pagination token returned by a List operation. Pass it back in
    # the next request to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in one page of a List operation.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEventBusesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of event bus summaries.
    member event_buses : ::Array(AWS::EventBridgeV2::EventBusSummary), "EventBuses"

    # Opaque pagination token returned by a List operation. Pass it back in
    # the next request to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEventSourcesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # EventSource name. First character alphanumeric; the rest may add '.',
    # '-', '_'. Names may not begin with the reserved "aws." prefix. The
    # grammar matches the ARN local-name segment in EventSourceArn
    # (event-sourcev2/<type>/<name>/<id>), mirroring EventBusName, so a name
    # the ARN cannot represent cannot be created.
    member name_prefix : ::String, "NamePrefix"

    # Opaque pagination token returned by a List operation. Pass it back in
    # the next request to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in one page of a List operation.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @event_bus_arn,
      )
    end
  end

  class ListEventSourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of EventSource summaries.
    member event_sources : ::Array(AWS::EventBridgeV2::EventSourceSummary), "EventSources"

    # Opaque pagination token returned by a List operation. Pass it back in
    # the next request to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourcePoliciesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member resource_arn : ::String, "ResourceArn", required: true, nonblank: true

    # Opaque pagination token returned by a List operation. Pass it back in
    # the next request to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in one page of a List operation.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @resource_arn,
      )
    end
  end

  # Summaries only (policy name and revision ID). Use GetResourcePolicy to
  # retrieve a policy document.
  class ListResourcePoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of resource policy summaries.
    member policy_summaries : ::Array(AWS::EventBridgeV2::ResourcePolicySummary), "PolicySummaries"

    # Opaque pagination token returned by a List operation. Pass it back in
    # the next request to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSubscribersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Name of a subscriber. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'.
    member name_prefix : ::String, "NamePrefix"

    # Opaque pagination token returned by a List operation. Pass it back in
    # the next request to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in one page of a List operation.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @event_bus_arn,
      )
    end
  end

  class ListSubscribersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of subscriber summaries.
    member subscribers : ::Array(AWS::EventBridgeV2::SubscriberSummary), "Subscribers"

    # Opaque pagination token returned by a List operation. Pass it back in
    # the next request to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # ARN for an EventBridge resource that supports tagging: event buses,
    # subscribers, and event sources.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Tags attached to a resource, as key-value pairs.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Log configuration for a resource that delivers vended logs: a subscriber
  # or a webhook EventSource.
  class LogConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Minimum log level. Records below this level are not emitted. Defaults
    # to OFF.
    member level : (AWS::EventBridgeV2::LogLevel | ::String), "Level", converter: AWS::EventBridgeV2::Converters::LogLevel

    # Whether the customer event payload is embedded in log records.
    # Defaults to ON_ERROR_ONLY.
    member include_payload : (AWS::EventBridgeV2::IncludePayload | ::String), "IncludePayload", converter: AWS::EventBridgeV2::Converters::IncludePayload

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::LogLevel, LogLevel,
    {Off, "OFF", ""},
    {Error, "ERROR", ""},
    {Info, "INFO", ""},
  )

  # Producer acknowledgement mode. ALL waits for all in-sync replicas;
  # LEADER waits for the partition leader only.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::MskAcks, MskAcks,
    {All, "ALL", ""},
    {Leader, "LEADER", ""},
  )

  # Producer compression codec.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::MskCompression, MskCompression,
    {None, "NONE", ""},
    {Gzip, "GZIP", ""},
    {Snappy, "SNAPPY", ""},
    {Lz4, "LZ4", ""},
    {Zstd, "ZSTD", ""},
  )

  # How the service connects to an Amazon MSK cluster. PUBLIC connects
  # through the cluster's public access; PRIVATE connects through the
  # cluster's multi-VPC private connectivity.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::MskConnectivity, MskConnectivity,
    {Public, "PUBLIC", ""},
    {Private, "PRIVATE", ""},
  )

  # Values EventBridge manages for a subscriber that targets an Amazon MSK
  # cluster.
  class MskDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provisioning state of the connectivity EventBridge sets up to the
    # cluster. Distinct from the subscriber's State, which the customer
    # controls.
    member connectivity_state : (AWS::EventBridgeV2::ConnectivityState | ::String), "ConnectivityState", converter: AWS::EventBridgeV2::Converters::ConnectivityState

    # Why provisioning failed. Present only when ConnectivityState is
    # PROVISION_FAILED.
    member state_reason : ::String, "StateReason"

    # ARN of the VPC connection EventBridge uses to reach the cluster.
    # Present only for PRIVATE connectivity, once the connection exists. It
    # is the connection the cluster owner sees through the MSK
    # ListClientVpcConnections API.
    member vpc_connection_arn : ::String, "VpcConnectionArn"

    define_shape_methods
  end

  # A single Kafka record header. Both Key and Value accept a literal or a
  # JSONata expression (e.g. "{% $events.metadata.source %}") resolved once
  # per delivered event.
  class MskHeader
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The header key. Accepts a literal or a JSONata expression.
    member key : ::String, "Key", required: true

    # The header value. Accepts a literal or a JSONata expression.
    member value : ::String, "Value"

    define_shape_methods
  end

  # MSK (Apache Kafka) invocation parameters for subscribers targeting an
  # Amazon MSK cluster.
  class MskParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Name of the Kafka topic events are produced to. Accepts a literal or a
    # JSONata expression resolved once per delivered event.
    member topic_name : ::String, "TopicName", required: true

    # **Required.**
    # How the service connects to the cluster. A cluster can have public
    # access and multi-VPC private connectivity turned on at the same time,
    # so the subscriber names the one to use. That path must be turned on,
    # with IAM access control, on the cluster.
    member connectivity : (AWS::EventBridgeV2::MskConnectivity | ::String), "Connectivity", converter: AWS::EventBridgeV2::Converters::MskConnectivity, required: true

    # Producer compression codec applied to the record batch. Defaults to
    # NONE.
    member compression : (AWS::EventBridgeV2::MskCompression | ::String), "Compression", converter: AWS::EventBridgeV2::Converters::MskCompression

    # Producer acknowledgement mode. Defaults to ALL.
    member acks : (AWS::EventBridgeV2::MskAcks | ::String), "Acks", converter: AWS::EventBridgeV2::Converters::MskAcks

    # Kafka record key. Accepts a literal or a JSONata expression (e.g. "{%
    # $events.data.customerId %}") resolved once per delivered event; the
    # resolved value selects the destination partition. If you omit it, the
    # producer selects the partition; on an ordered (FIFO) subscriber,
    # EventBridge instead uses the event group ID as the record key to
    # preserve ordering.
    member partition_key : ::String, "PartitionKey"

    # Kafka record headers attached to each produced record.
    member headers : ::Array(AWS::EventBridgeV2::MskHeader), "Headers"

    # Producer client.id passed to the Kafka broker. Identifies the producer
    # in broker-side logs, metrics, and quota enforcement. A literal, not a
    # JSONata expression: it is a connection-level setting resolved once
    # when the producer is created, not per event. If you do not set it,
    # EventBridge uses the subscriber ARN.
    member client_id : ::String, "ClientId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " topic_name="
      io << "[REDACTED]"
      io << ", connectivity="
      io << "[REDACTED]"
      io << ", compression="
      io << "[REDACTED]"
      io << ", acks="
      io << "[REDACTED]"
      io << ", partition_key="
      io << "[REDACTED]"
      io << ", headers="
      io << "[REDACTED]"
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # On-failure configuration: where a failed delivery is sent. Shared by the
  # subscriber and the EventSource.
  class OnFailureConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the destination that receives events that could not be
    # delivered. An Amazon SQS queue is the supported destination.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # Delivery ordering mode of a subscriber: FIFO delivers events in order
  # within an event group; UNORDERED delivers without an ordering guarantee.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::OrderingType, OrderingType,
    {Fifo, "FIFO", ""},
    {Unordered, "UNORDERED", ""},
  )

  # Configuration for forwarding a partner event source's events through a
  # managed partner event bus.
  class PartnerEventsSourceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # ARN of the partner event source to forward. It is a partner-owned
    # resource, so the account segment is empty:
    # arn:aws:events:<region>::event-source/aws.partner/<name>.
    member partner_event_source_arn : ::String, "PartnerEventSourceArn", required: true

    # A filter pattern, as a JSON string, that defines which of the partner
    # event source's events are forwarded to the event bus. If no pattern is
    # specified, all events from the partner event source are forwarded.
    member pattern : ::String, "Pattern"

    # Identifier of the AWS KMS customer managed key used to encrypt events:
    # a key ID, key ARN, alias name, or alias ARN. When absent, events are
    # encrypted with an AWS owned key.
    member partner_bus_kms_key_identifier : ::String, "PartnerBusKmsKeyIdentifier"

    # The destination for events that could not be forwarded, covering both
    # the forwarding target and the managed partner event bus.
    member on_failure_configuration : AWS::EventBridgeV2::OnFailureConfiguration, "OnFailureConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " partner_event_source_arn="
      @partner_event_source_arn.inspect(io)
      io << ", pattern="
      io << "[REDACTED]"
      io << ", partner_bus_kms_key_identifier="
      @partner_bus_kms_key_identifier.inspect(io)
      io << ", on_failure_configuration="
      @on_failure_configuration.inspect(io)
      io << ">"
    end
  end

  # Point-in-time configuration for a subscriber. Only applicable when
  # StartingPosition is POINT_IN_TIME.
  class PointInTimeConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Whether to start from the horizon or a specific timestamp.
    member point_type : (AWS::EventBridgeV2::PointType | ::String), "PointType", converter: AWS::EventBridgeV2::Converters::PointType, required: true

    # Timestamp to start from. Required when PointType is TIMESTAMP.
    member starting_point : ::Time, "StartingPoint", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp to stop at. Optional.
    member end_point : ::Time, "EndPoint", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::PointType, PointType,
    {Horizon, "HORIZON", "Start from the earliest available event."},
    {Timestamp, "TIMESTAMP", "Start from a specific timestamp."},
  )

  struct PolicyLengthExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The policy document exceeds the maximum allowed size.
  class PolicyLengthExceededException < ServiceError
    cbor_error PolicyLengthExceededExceptionPayload, message: message
  end

  struct PublicPolicyExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The policy was rejected because it would grant public access to the
  # event bus. A statement grants public access when its principal is a
  # wildcard and no condition limits the callers to specific AWS accounts or
  # principals. To fix it, replace the wildcard principal with specific
  # principals, or add a condition that limits the callers to specific AWS
  # accounts. Conditions on event content (events:source,
  # events:detail-type, events:Metadata/*) do not identify the caller and do
  # not make a wildcard principal non-public. Returned only for the
  # "default" policy; the "AWS_RAM" policy is composed by AWS Resource
  # Access Manager and never grants public access.
  class PublicPolicyException < ServiceError
    cbor_error PublicPolicyExceptionPayload, message: message
  end

  class PutEventsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn", required: true, nonblank: true

    # **Required.**
    # List of event entries to publish. Must contain at least one entry.
    member entries : ::Array(AWS::EventBridgeV2::PutEventsRequestEntry), "Entries", required: true

    # Request-level deduplication settings, applied to every entry in the
    # batch.
    member deduplication_configuration : AWS::EventBridgeV2::DeduplicationConfiguration, "DeduplicationConfiguration"

    define_shape_methods

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @event_bus_arn,
      )
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_bus_arn="
      @event_bus_arn.inspect(io)
      io << ", entries="
      io << "[REDACTED]"
      io << ", deduplication_configuration="
      @deduplication_configuration.inspect(io)
      io << ">"
    end
  end

  # A single event entry in a PutEvents request.
  class PutEventsRequestEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The source of the event. The `aws.` value prefix is service-reserved
    # and cannot be used as a value.
    member source : ::String, "Source", required: true

    # **Required.**
    # Free-form detail-type classifying an event within its source.
    member detail_type : ::String, "DetailType", required: true

    # The event payload, as a valid JSON string.
    member detail : ::String, "Detail"

    # ARNs of resources the event concerns. Included in the event delivered
    # to subscribers.
    member resources : ::Array(::String), "Resources"

    # The time the event occurred. Defaults to the time the service receives
    # the event when omitted.
    member time : ::Time, "Time", converter: AWS::JSON::EpochSecondsConverter

    # System metadata for PutEvents entries. ContentType is not applicable
    # (always application/eventbridge+json, set server-side).
    member system_metadata : AWS::EventBridgeV2::PutEventsSystemMetadata, "SystemMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      @source.inspect(io)
      io << ", detail_type="
      @detail_type.inspect(io)
      io << ", detail="
      io << "[REDACTED]"
      io << ", resources="
      @resources.inspect(io)
      io << ", time="
      @time.inspect(io)
      io << ", system_metadata="
      @system_metadata.inspect(io)
      io << ">"
    end
  end

  class PutEventsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of entries in the batch that failed to be published.
    member failed_entry_count : ::Int32, "FailedEntryCount", default: 0

    # List of per-entry publish results, in the same order as the request
    # entries.
    member entries : ::Array(AWS::EventBridgeV2::PutEventsResultEntry), "Entries"

    define_shape_methods
  end

  # Result entry for a published event. The position of each entry in the
  # response list aligns 1:1 with the corresponding request entry.
  class PutEventsResultEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique event ID assigned by the service.
    member event_id : ::String, "EventId"

    # Sequence number assigned to the message for ordering within the
    # message group.
    member sequence_number : ::String, "SequenceNumber"

    # Indicates the outcome for a successfully processed publish entry.
    member success_code : (AWS::EventBridgeV2::SuccessCode | ::String), "SuccessCode", converter: AWS::EventBridgeV2::Converters::SuccessCode

    # Error code if the entry failed.
    member error_code : ::String, "ErrorCode"

    # Error message if the entry failed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # System metadata for PutEvents entries. ContentType is not applicable
  # (always application/eventbridge+json, set server-side).
  class PutEventsSystemMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Event group ID for FIFO ordering.
    member event_group_id : ::String, "EventGroupId"

    # Deduplication ID for FIFO deduplication.
    member deduplication_id : ::String, "DeduplicationId"

    define_shape_methods
  end

  class PutRawEventsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn", required: true, nonblank: true

    # **Required.**
    # List of event entries to publish. Must contain at least one entry.
    member entries : ::Array(AWS::EventBridgeV2::PutRawEventsRequestEntry), "Entries", required: true

    # Schema-registry settings for encoding open-format (Avro/Protobuf)
    # events. Required for open-format entries; ignored for JSON entries.
    # The registry is read with the caller's credentials, so the caller
    # needs read access to the registry it references.
    member schema_registry_configuration : AWS::EventBridgeV2::SchemaRegistryConfiguration, "SchemaRegistryConfiguration"

    # Request-level deduplication settings, applied to every entry in the
    # batch.
    member deduplication_configuration : AWS::EventBridgeV2::DeduplicationConfiguration, "DeduplicationConfiguration"

    define_shape_methods

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @event_bus_arn,
      )
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_bus_arn="
      @event_bus_arn.inspect(io)
      io << ", entries="
      io << "[REDACTED]"
      io << ", schema_registry_configuration="
      @schema_registry_configuration.inspect(io)
      io << ", deduplication_configuration="
      @deduplication_configuration.inspect(io)
      io << ">"
    end
  end

  # A single event entry in a raw publish request.
  class PutRawEventsRequestEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The event data as a base64-encoded blob. Supports binary formats.
    member data : ::Bytes, "Data", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # Structured system metadata with defined properties.
    member system_metadata : AWS::EventBridgeV2::PutRawEventsSystemMetadata, "SystemMetadata", required: true

    # Metadata key-value pairs you define. Keys must be 1-128 characters and
    # must not contain "/".
    member metadata : ::Hash(::String, ::String), "Metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", system_metadata="
      @system_metadata.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutRawEventsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of entries in the batch that failed to be published.
    member failed_entry_count : ::Int32, "FailedEntryCount", default: 0

    # List of per-entry publish results, in the same order as the request
    # entries.
    member entries : ::Array(AWS::EventBridgeV2::PutRawEventsResultEntry), "Entries"

    define_shape_methods
  end

  # Result entry for a published event. The position of each entry in the
  # response list aligns 1:1 with the corresponding request entry, enabling
  # co-location by index.
  class PutRawEventsResultEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique event ID assigned by the service. Present on successful
    # entries.
    member event_id : ::String, "EventId"

    # Sequence number for ordering within the event group.
    member sequence_number : ::String, "SequenceNumber"

    # Indicates how the entry was processed. Present only on successful
    # entries.
    member success_code : (AWS::EventBridgeV2::SuccessCode | ::String), "SuccessCode", converter: AWS::EventBridgeV2::Converters::SuccessCode

    # Error code if the entry failed.
    member error_code : ::String, "ErrorCode"

    # Error message if the entry failed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # System metadata for PutRawEvents entries. ContentType is required
  # because PutRawEvents supports arbitrary binary formats.
  class PutRawEventsSystemMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Content type of the event data. Valid values: `application/json`,
    # `application/avro`, `application/protobuf`,
    # `application/octet-stream`.
    member content_type : ::String, "ContentType", required: true

    # Deduplication ID for FIFO deduplication.
    member deduplication_id : ::String, "DeduplicationId"

    # Event group ID for FIFO ordering.
    member event_group_id : ::String, "EventGroupId"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member resource_arn : ::String, "ResourceArn", required: true, nonblank: true

    # **Required.**
    # A resource policy document, as a JSON string. The maximum size is
    # 389,120 bytes of UTF-8; the byte limit is enforced by the service.
    member policy_document : ::String, "PolicyDocument", required: true

    # Which named policy to write. Defaults to "default", the
    # customer-managed policy, when omitted (a write AWS Resource Access
    # Manager makes on the owner's behalf resolves to "AWS_RAM" instead).
    # The two writers are exclusive in both directions — only Resource
    # Access Manager can write "AWS_RAM", and only the bus owner can write
    # "default" — so naming the other party's policy fails with
    # AccessDeniedException. A well-formed name that is neither of the two
    # fails with InvalidInputException.
    member policy_name : ::String, "PolicyName"

    # The write succeeds only if the named policy's current revision ID
    # matches this value; a policy that does not exist yet matches only the
    # sentinel "NO_POLICY" (create-only). On mismatch the operation fails
    # with ConflictException. When omitted, the write is unconditional.
    # Every attempt stores a newly generated revision ID, so retrying an
    # unanswered request can conflict with the caller's own earlier attempt;
    # read the policy back and compare it with the one you intended before
    # treating a conflict as another writer's change.
    member expected_revision_id : ::String, "ExpectedRevisionId"

    define_shape_methods

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @resource_arn,
      )
    end
  end

  class PutResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Name of a policy attached to a resource. Valid values: "default" (the
    # customer-managed policy) and "AWS_RAM" (managed exclusively by AWS
    # Resource Access Manager). Any other value is rejected.
    member policy_name : ::String, "PolicyName", required: true

    # Absent when the write removed the policy; a removal produces no new
    # revision.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource with the same name already exists.
  class ResourceAlreadyExistsException < ServiceError
    cbor_error ResourceAlreadyExistsExceptionPayload, message: message
  end

  struct ResourceInUseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource is in use and cannot be deleted. For example, an event bus
  # with subscribers or event sources cannot be deleted until they are
  # deleted.
  class ResourceInUseException < ServiceError
    cbor_error ResourceInUseExceptionPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource does not exist.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # Summary of a policy attached to a resource: its name and revision ID.
  class ResourcePolicySummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Name of a policy attached to a resource. Valid values: "default" (the
    # customer-managed policy) and "AWS_RAM" (managed exclusively by AWS
    # Resource Access Manager). Any other value is rejected.
    member policy_name : ::String, "PolicyName", required: true

    # **Required.**
    # Revision ID of a resource policy. A new revision ID is generated on
    # every successful write.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  # Position from which delivery resumes when a subscriber is unpaused.
  # Honored only on an UpdateSubscriber call that transitions State from
  # STOPPED to RUNNING (unpause); ignored on any other call and not accepted
  # on Create. Defaults to LAST_PROCESSED when omitted.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::ResumePosition, ResumePosition,
    {LastProcessed, "LAST_PROCESSED", "Continue delivery from where it stopped (last persisted progress)."},
    {Latest, "LATEST", "Skip the backlog accrued while stopped; deliver only new events (resume at\nthe tip)."},
  )

  # Retry policy for a subscriber.
  class RetryPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Maximum number of retry attempts (0-185, default: 5).
    member max_retry_attempts : ::Int32, "MaxRetryAttempts"

    # Maximum age of an event in seconds before it is discarded (60-86400,
    # default: 300).
    member max_event_age_in_seconds : ::Int32, "MaxEventAgeInSeconds"

    # Strategy for determining which exceptions are retried. Default: ALL.
    member retry_strategy : (AWS::EventBridgeV2::RetryStrategy | ::String), "RetryStrategy", converter: AWS::EventBridgeV2::Converters::RetryStrategy

    define_shape_methods
  end

  # Retry strategy — determines which exceptions are retried.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::RetryStrategy, RetryStrategy,
    {All, "ALL", "Retry all exceptions regardless of classification."},
  )

  class RevokeResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # ARN of a resource a bus owner can revoke: a subscriber or an
    # EventSource. The pattern is the revocable subset of
    # TaggableResourceArn; buses are not revocable.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class RevokeResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # ARN of a resource a bus owner can revoke: a subscriber or an
    # EventSource. The pattern is the revocable subset of
    # TaggableResourceArn; buses are not revocable.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class RotateWebhookCredentialsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the webhook EventSource.
    member event_source_arn : ::String, "EventSourceArn", required: true

    # The new credential. Set the member that matches the authentication
    # type of the EventSource. If you set a member that does not match the
    # authentication type, EventBridge returns InvalidInputException. If you
    # omit Credential, EventBridge generates a value.
    member credential : AWS::EventBridgeV2::WebhookCredential::Type, "Credential", converter: AWS::EventBridgeV2::WebhookCredential

    # Unique, case-sensitive identifier that ensures the idempotency of the
    # request. The SDK generates one automatically when the field is
    # omitted.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_source_arn="
      @event_source_arn.inspect(io)
      io << ", credential="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class RotateWebhookCredentialsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the AWS Secrets Manager secret that holds the credential.
    # It doesn't change when the credential is rotated.
    member secret_arn : ::String, "SecretArn", required: true

    define_shape_methods
  end

  # Schema registry settings used to encode open-format (Avro/Protobuf)
  # events.
  class SchemaRegistryConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Glue Schema Registry ARN, or Confluent Cloud HTTPS URL.
    member registry_uri : ::String, "RegistryUri", required: true

    # Required when RegistryUri is an HTTPS URL. Provides Connection-based
    # auth for Confluent Cloud.
    member confluent_public_registry_configuration : AWS::EventBridgeV2::ConfluentPublicRegistryConfiguration, "ConfluentPublicRegistryConfiguration"

    define_shape_methods
  end

  struct SchemaRegistryUnavailableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The configured schema registry could not be reached. Retry the request.
  class SchemaRegistryUnavailableException < ServiceError
    cbor_error SchemaRegistryUnavailableExceptionPayload, message: message
  end

  # A custom SNS message attribute (data type plus string or binary value).
  class SnsMessageAttributeValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Attribute data type. Requiredness and the accepted vocabulary belong
    # to SNS, which rejects an attribute without a data type on delivery.
    member data_type : ::String, "DataType", default: ""

    # String attribute value. A JSONata expression resolves once per
    # delivered event.
    member string_value : ::String, "StringValue"

    # Base64-encoded literal binary attribute value.
    member binary_value : ::String, "BinaryValue"

    define_shape_methods
  end

  # SNS invocation parameters for subscribers. Values are forwarded to the
  # SNS PublishBatch API. All scalar values accept a literal or a JSONata
  # expression (e.g. "{% $events.Data.groupId %}").
  class SnsParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Message group ID for FIFO topics. Accepts JSONata expression.
    member message_group_id : ::String, "MessageGroupId"

    # Message deduplication ID for FIFO topics. Accepts JSONata expression.
    member message_deduplication_id : ::String, "MessageDeduplicationId"

    # Subject line for email protocol subscriptions. Accepts JSONata
    # expression.
    member subject : ::String, "Subject"

    # Per-protocol message formatting mode, forwarded to SNS Publish
    # unchanged. Accepts JSONata expression.
    member message_structure : ::String, "MessageStructure"

    # Custom message attributes for SNS filtering.
    member message_attributes : ::Hash(::String, AWS::EventBridgeV2::SnsMessageAttributeValue), "MessageAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_group_id="
      io << "[REDACTED]"
      io << ", message_deduplication_id="
      io << "[REDACTED]"
      io << ", subject="
      io << "[REDACTED]"
      io << ", message_structure="
      io << "[REDACTED]"
      io << ", message_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A custom SQS message attribute (data type plus string or binary value).
  class SqsMessageAttributeValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Attribute data type. Requiredness, the accepted vocabulary, and any
    # custom label belong to SQS, which rejects an attribute without a data
    # type on delivery.
    member data_type : ::String, "DataType", default: ""

    # String attribute value. A JSONata expression resolves once per
    # delivered event.
    member string_value : ::String, "StringValue"

    # Base64-encoded literal binary attribute value.
    member binary_value : ::String, "BinaryValue"

    define_shape_methods
  end

  # SQS invocation parameters for subscribers. Values are forwarded to the
  # SQS SendMessageBatch API. All scalar values accept a literal or a
  # JSONata expression (e.g. "{% $events.Data.groupId %}").
  class SqsParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Message group ID for FIFO queues. Accepts JSONata expression.
    member message_group_id : ::String, "MessageGroupId"

    # Message deduplication ID for FIFO queues. Accepts JSONata expression.
    member message_deduplication_id : ::String, "MessageDeduplicationId"

    # Delay in seconds before the message becomes visible, standard queues
    # only. Accepts JSONata expression.
    member delay_seconds : ::String, "DelaySeconds"

    # Custom message attributes (name/type/value).
    member message_attributes : ::Hash(::String, AWS::EventBridgeV2::SqsMessageAttributeValue), "MessageAttributes"

    # System message attributes (e.g., AWSTraceHeader).
    member message_system_attributes : ::Hash(::String, AWS::EventBridgeV2::SqsMessageAttributeValue), "MessageSystemAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_group_id="
      io << "[REDACTED]"
      io << ", message_deduplication_id="
      io << "[REDACTED]"
      io << ", delay_seconds="
      io << "[REDACTED]"
      io << ", message_attributes="
      io << "[REDACTED]"
      io << ", message_system_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Starting position for a subscriber.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::StartingPosition, StartingPosition,
    {Latest, "LATEST", "Start from the latest events."},
    {PointInTime, "POINT_IN_TIME", "Start from a specific point in time."},
  )

  # Step Functions invocation parameters for subscribers. Values are
  # forwarded to the Step Functions StartExecution or StartSyncExecution
  # API. Every string member accepts a literal or a JSONata expression (e.g.
  # "{% $events.Data.executionName %}").
  class StepFunctionsParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Selects StartExecution (EVENT) or StartSyncExecution
    # (REQUEST_RESPONSE) at delivery.
    member invocation_type : (AWS::EventBridgeV2::InvocationType | ::String), "InvocationType", converter: AWS::EventBridgeV2::Converters::InvocationType

    # Name for the execution. Must be unique per account/region/state
    # machine. Accepts JSONata expression.
    member name : ::String, "Name"

    # X-Ray trace header for distributed tracing. Accepts JSONata
    # expression.
    member trace_header : ::String, "TraceHeader"

    # Timeout in seconds for each invocation of the target (1-30).
    # String-typed (not integer) so the value may be a JSONata expression.
    member invocation_timeout_seconds : ::String, "InvocationTimeoutSeconds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invocation_type="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", trace_header="
      io << "[REDACTED]"
      io << ", invocation_timeout_seconds="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Event storage configuration for an event bus.
  class StorageConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Number of days events are retained on the event bus.
    member retention_period_in_days : ::Int32, "RetentionPeriodInDays"

    define_shape_methods
  end

  # Event storage configuration of an event bus, as returned on reads.
  class StorageConfigurationOutput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Number of days events are retained on the event bus.
    member retention_period_in_days : ::Int32, "RetentionPeriodInDays"

    # The earliest point in time from which stored events are available.
    # Events older than this have expired from retention.
    member retention_window_start_time : ::Time, "RetentionWindowStartTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Values EventBridge manages for a subscriber that depend on its target
  # type. Only the member for the subscriber's target type is set. Returned
  # in responses only; the customer never supplies these values.
  class SubscriberDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Values EventBridge manages for a subscriber that targets an Amazon MSK
    # cluster.
    member msk_details : AWS::EventBridgeV2::MskDetails, "MskDetails"

    define_shape_methods
  end

  # Customer-controlled run state of a subscriber, set on create or update.
  # Distinct from the bus lifecycle vocabulary, where ACTIVE means
  # "provisioned and healthy". Delivery requires State RUNNING on a
  # subscriber that is not revoked.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::SubscriberState, SubscriberState,
    {Running, "RUNNING", ""},
    {Stopped, "STOPPED", ""},
  )

  # Summary of a subscriber, as returned by ListSubscribers.
  class SubscriberSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that uniquely identifies a subscriber.
    member subscriber_arn : ::String, "SubscriberArn"

    # Name of a subscriber. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # ARN of the target a subscriber invokes. The resource grammar is
    # service-neutral because target services use different separators and
    # the USI form omits region and account.
    member target_arn : ::String, "TargetArn"

    # Delivery ordering mode of a subscriber: FIFO delivers events in order
    # within an event group; UNORDERED delivers without an ordering
    # guarantee.
    member type_ : (AWS::EventBridgeV2::OrderingType | ::String), "Type", converter: AWS::EventBridgeV2::Converters::OrderingType

    # True when the bus owner has revoked this subscriber. Present only when
    # true, so a bus owner listing subscribers sees at a glance which ones
    # they revoked. See DescribeSubscriberResponse$Revoked.
    member revoked : ::Bool, "Revoked"

    # Customer-controlled run state of a subscriber, set on create or
    # update. Distinct from the bus lifecycle vocabulary, where ACTIVE means
    # "provisioned and healthy". Delivery requires State RUNNING on a
    # subscriber that is not revoked.
    member state : (AWS::EventBridgeV2::SubscriberState | ::String), "State", converter: AWS::EventBridgeV2::Converters::SubscriberState

    # The time the subscriber was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the subscriber was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # AWS Account Id.
    member subscriber_account_id : ::String, "SubscriberAccountId"

    define_shape_methods
  end

  # Indicates the outcome for a successfully processed publish entry.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::SuccessCode, SuccessCode,
    {Published, "PUBLISHED", "The event was published to the message store."},
    {Deduplicated, "DEDUPLICATED", "The event was identified as a duplicate and was not re-published."},
  )

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # ARN for an EventBridge resource that supports tagging: event buses,
    # subscribers, and event sources.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Tags attached to a resource, as key-value pairs.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was throttled because it exceeds a request rate limit. Retry
  # the request with backoff.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # Transformer configuration for a subscriber.
  class Transformer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Transform type.
    member type_ : (AWS::EventBridgeV2::TransformerType | ::String), "Type", converter: AWS::EventBridgeV2::Converters::TransformerType

    # JSONata expression configuration. Required when Type is JSONATA.
    member jsonata_configuration : AWS::EventBridgeV2::JsonataConfiguration, "JsonataConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", jsonata_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::TransformerType, TransformerType,
    {Raw, "RAW", "Deliver the raw event payload."},
    {WithMetadata, "WITH_METADATA", "Deliver the event with metadata envelope."},
    {Jsonata, "JSONATA", "Transform the event using a JSONata expression."},
  )

  # Parameters for USI (Universal Service Integration) targets. Used when
  # TargetArn is in the format
  # arn:aws:events:::aws-sdk:{service}:{apiAction}
  class UniversalTargetParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # JSON string or JSONata expression that produces the API request.
    # Supports {% ... %} JSONata expressions for dynamic values from the
    # event.
    member input : ::String, "Input", required: true

    # Timeout in seconds for each invocation of the target (1-30, default
    # 30). Must be a literal integer; JSONata expressions are not supported
    # for this field. String-typed to match the other targets' timeout
    # fields. Defaults to 30s when unset.
    member invocation_timeout_seconds : ::String, "InvocationTimeoutSeconds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input="
      io << "[REDACTED]"
      io << ", invocation_timeout_seconds="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # ARN for an EventBridge resource that supports tagging: event buses,
    # subscribers, and event sources.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # List of tag keys.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateEventBusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn", required: true, nonblank: true

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    # Encryption configuration for an event bus.
    member encryption_configuration : AWS::EventBridgeV2::EncryptionConfiguration, "EncryptionConfiguration"

    # Event storage configuration for an event bus.
    member storage_configuration : AWS::EventBridgeV2::StorageConfiguration, "StorageConfiguration"

    define_shape_methods

    def context_params : ::AWS::EventBridgeV2::Client::EndpointParams
      ::AWS::EventBridgeV2::Client::EndpointParams.new(
        event_bus_arn: @event_bus_arn,
      )
    end
  end

  class UpdateEventBusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Name of an event bus. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'. The grammar
    # matches the name segment of EventBusArn (event-busv2/<name>/<id>), so
    # every valid name can be represented in the bus's ARN. The same type is
    # used everywhere a bus name appears.
    member name : ::String, "Name"

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    # Encryption configuration for an event bus.
    member encryption_configuration : AWS::EventBridgeV2::EncryptionConfiguration, "EncryptionConfiguration"

    # Event storage configuration of an event bus, as returned on reads.
    member storage_configuration : AWS::EventBridgeV2::StorageConfigurationOutput, "StorageConfiguration"

    # Lifecycle state of an event bus.
    #
    # - CREATING: Bus creation is in progress.
    # - CREATE_FAILED: Bus creation failed; see StateReason. The bus cannot
    #   be recovered or recreated in place: delete it with DeleteEventBus,
    #   then create a new bus.
    # - ACTIVE: Bus is fully operational and can accept events.
    # - UPDATING: Bus update is in progress.
    # - UPDATE_FAILED: Bus update failed; the bus remains operational with
    #   its previous configuration.
    # - DELETING: Bus deletion is actively in progress.
    # - DELETE_FAILED: Bus deletion failed; see StateReason. Retry
    #   DeleteEventBus after removing subscribers and event sources.
    member state : (AWS::EventBridgeV2::BusState | ::String), "State", converter: AWS::EventBridgeV2::Converters::BusState

    # Human-readable explanation of why an event bus is in its current
    # State. Omitted when the bus is in a normal operational state (ACTIVE).
    # It stands in for the error response an asynchronous failure cannot
    # return, so it applies only to resources with an asynchronous
    # lifecycle: event buses. EventSources and subscribers are provisioned
    # synchronously and report failures directly on the request.
    member state_reason : ::String, "StateReason"

    # The time the event bus was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateEventSourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # EventSource ARN: event-sourcev2/<type>/<name>/<id>. The type segment
    # is set by the service (aws.service for AWS service events, aws.partner
    # for partner events, webhook for webhook events) and is not part of the
    # resource's name. The id segment is a 25-character identifier generated
    # by the service.
    member event_source_arn : ::String, "EventSourceArn", required: true

    # Discriminated EventSource configuration. Exactly one variant must be
    # set.
    member configuration : AWS::EventBridgeV2::EventSourceConfiguration::Type, "Configuration", converter: AWS::EventBridgeV2::EventSourceConfiguration

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_source_arn="
      @event_source_arn.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ">"
    end
  end

  class UpdateEventSourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # EventSource ARN: event-sourcev2/<type>/<name>/<id>. The type segment
    # is set by the service (aws.service for AWS service events, aws.partner
    # for partner events, webhook for webhook events) and is not part of the
    # resource's name. The id segment is a 25-character identifier generated
    # by the service.
    member event_source_arn : ::String, "EventSourceArn"

    # EventSource name. First character alphanumeric; the rest may add '.',
    # '-', '_'. Names may not begin with the reserved "aws." prefix. The
    # grammar matches the ARN local-name segment in EventSourceArn
    # (event-sourcev2/<type>/<name>/<id>), mirroring EventBusName, so a name
    # the ARN cannot represent cannot be created.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Lifecycle state of an EventSource. Revocation is reported by the
    # Revoked flag.
    member state : (AWS::EventBridgeV2::EventSourceState | ::String), "State", converter: AWS::EventBridgeV2::Converters::EventSourceState

    # The time the EventSource was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Update-able configuration for how the subscriber invokes its target.
  class UpdateInvokeConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # IAM role the service assumes to invoke the target. Must belong to the
    # calling account.
    member role_arn : ::String, "RoleArn", required: true

    # Lambda invocation parameters for subscribers. Values are forwarded to
    # the Lambda Invoke API. Every string member accepts a literal or a
    # JSONata expression (e.g. "{% $events.Data.qualifier %}").
    member lambda_parameters : AWS::EventBridgeV2::LambdaParameters, "LambdaParameters"

    # SQS invocation parameters for subscribers. Values are forwarded to the
    # SQS SendMessageBatch API. All scalar values accept a literal or a
    # JSONata expression (e.g. "{% $events.Data.groupId %}").
    member sqs_parameters : AWS::EventBridgeV2::SqsParameters, "SqsParameters"

    # SNS invocation parameters for subscribers. Values are forwarded to the
    # SNS PublishBatch API. All scalar values accept a literal or a JSONata
    # expression (e.g. "{% $events.Data.groupId %}").
    member sns_parameters : AWS::EventBridgeV2::SnsParameters, "SnsParameters"

    # Kinesis Data Streams invocation parameters for subscribers. Values are
    # forwarded to the Kinesis PutRecords API. All scalar values accept a
    # literal or a JSONata expression (e.g. "{% $events.Data.partitionKey
    # %}").
    member kinesis_parameters : AWS::EventBridgeV2::KinesisParameters, "KinesisParameters"

    # Step Functions invocation parameters for subscribers. Values are
    # forwarded to the Step Functions StartExecution or StartSyncExecution
    # API. Every string member accepts a literal or a JSONata expression
    # (e.g. "{% $events.Data.executionName %}").
    member step_functions_parameters : AWS::EventBridgeV2::StepFunctionsParameters, "StepFunctionsParameters"

    # HTTP invocation parameters for subscribers (API Gateway / API
    # Destination). Values are forwarded to the HTTP endpoint.
    member http_parameters : AWS::EventBridgeV2::HttpParameters, "HttpParameters"

    # Parameters for USI (Universal Service Integration) targets. Used when
    # TargetArn is in the format
    # arn:aws:events:::aws-sdk:{service}:{apiAction}
    member universal_target_parameters : AWS::EventBridgeV2::UniversalTargetParameters, "UniversalTargetParameters"

    # Parameters for forwarding events to another EventBridge event bus.
    member event_bus_v2_parameters : AWS::EventBridgeV2::EventBusV2Parameters, "EventBusV2Parameters"

    # MSK (Apache Kafka) invocation parameters for subscribers targeting an
    # Amazon MSK cluster.
    member msk_parameters : AWS::EventBridgeV2::MskParameters, "MskParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_arn="
      @role_arn.inspect(io)
      io << ", lambda_parameters="
      io << "[REDACTED]"
      io << ", sqs_parameters="
      io << "[REDACTED]"
      io << ", sns_parameters="
      io << "[REDACTED]"
      io << ", kinesis_parameters="
      io << "[REDACTED]"
      io << ", step_functions_parameters="
      io << "[REDACTED]"
      io << ", http_parameters="
      io << "[REDACTED]"
      io << ", universal_target_parameters="
      io << "[REDACTED]"
      io << ", event_bus_v2_parameters="
      io << "[REDACTED]"
      io << ", msk_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSubscriberRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies a subscriber.
    member subscriber_arn : ::String, "SubscriberArn", required: true

    # Free-text description. Used by every resource type that has one: event
    # buses, subscribers, and event sources.
    member description : ::String, "Description"

    # Customer-controlled run state of a subscriber, set on create or
    # update. Distinct from the bus lifecycle vocabulary, where ACTIVE means
    # "provisioned and healthy". Delivery requires State RUNNING on a
    # subscriber that is not revoked.
    member state : (AWS::EventBridgeV2::SubscriberState | ::String), "State", converter: AWS::EventBridgeV2::Converters::SubscriberState

    # Position from which delivery resumes when a subscriber is unpaused.
    # Honored only on an UpdateSubscriber call that transitions State from
    # STOPPED to RUNNING (unpause); ignored on any other call and not
    # accepted on Create. Defaults to LAST_PROCESSED when omitted.
    member resume_position : (AWS::EventBridgeV2::ResumePosition | ::String), "ResumePosition", converter: AWS::EventBridgeV2::Converters::ResumePosition

    # Update-able configuration for how the subscriber invokes its target.
    member invoke_configuration : AWS::EventBridgeV2::UpdateInvokeConfiguration, "InvokeConfiguration"

    # Configuration for filtering events delivered to a subscriber. On
    # CreateSubscriber, Filters is required and must contain at least one
    # Filter with a non-empty Pattern. On UpdateSubscriber, an empty
    # `FilterConfiguration:{}` clears the existing filter. Any non-empty
    # shape (including `{Language:X}` without Filters) must contain a valid
    # Filters list — same contract as CreateSubscriber. A non-empty
    # Filters list overwrites; an omitted FilterConfiguration preserves
    # existing state. All Filters are implicitly ANDed — an event must
    # match every Filter to be delivered.
    member filter_configuration : AWS::EventBridgeV2::FilterConfiguration, "FilterConfiguration"

    # Batching configuration for a subscriber.
    member batch_configuration : AWS::EventBridgeV2::BatchConfiguration, "BatchConfiguration"

    # Transformer configuration for a subscriber.
    member transformer : AWS::EventBridgeV2::Transformer, "Transformer"

    # Retry policy for a subscriber.
    member retry_policy : AWS::EventBridgeV2::RetryPolicy, "RetryPolicy"

    # On-failure configuration: where a failed delivery is sent. Shared by
    # the subscriber and the EventSource.
    member on_failure_configuration : AWS::EventBridgeV2::OnFailureConfiguration, "OnFailureConfiguration"

    # Log configuration for a subscriber.
    member log_configuration : AWS::EventBridgeV2::LogConfiguration, "LogConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " subscriber_arn="
      @subscriber_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", resume_position="
      @resume_position.inspect(io)
      io << ", invoke_configuration="
      io << "[REDACTED]"
      io << ", filter_configuration="
      io << "[REDACTED]"
      io << ", batch_configuration="
      @batch_configuration.inspect(io)
      io << ", transformer="
      io << "[REDACTED]"
      io << ", retry_policy="
      @retry_policy.inspect(io)
      io << ", on_failure_configuration="
      @on_failure_configuration.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateSubscriberResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that uniquely identifies a subscriber.
    member subscriber_arn : ::String, "SubscriberArn"

    # Name of a subscriber. The first character must be alphanumeric; the
    # remaining characters may also include '.', '-', and '_'.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) that uniquely identifies an event bus.
    member event_bus_arn : ::String, "EventBusArn"

    # Delivery ordering mode of a subscriber: FIFO delivers events in order
    # within an event group; UNORDERED delivers without an ordering
    # guarantee.
    member type_ : (AWS::EventBridgeV2::OrderingType | ::String), "Type", converter: AWS::EventBridgeV2::Converters::OrderingType

    # Starting position for a subscriber.
    member starting_position : (AWS::EventBridgeV2::StartingPosition | ::String), "StartingPosition", converter: AWS::EventBridgeV2::Converters::StartingPosition

    # Point-in-time configuration for a subscriber. Only applicable when
    # StartingPosition is POINT_IN_TIME.
    member point_in_time_configuration : AWS::EventBridgeV2::PointInTimeConfiguration, "PointInTimeConfiguration"

    # Customer-controlled run state of a subscriber, set on create or
    # update. Distinct from the bus lifecycle vocabulary, where ACTIVE means
    # "provisioned and healthy". Delivery requires State RUNNING on a
    # subscriber that is not revoked.
    member state : (AWS::EventBridgeV2::SubscriberState | ::String), "State", converter: AWS::EventBridgeV2::Converters::SubscriberState

    # The time the subscriber was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    member subscriber_details : AWS::EventBridgeV2::SubscriberDetails, "SubscriberDetails"

    define_shape_methods
  end

  # How the provider authenticates its webhook requests. Exactly one variant
  # must be set.
  module WebhookAuthConfiguration
    module Readers
      define_variant_readers(
        {as_static_token_auth_configuration, Variants::StaticTokenAuthConfiguration, AWS::EventBridgeV2::WebhookStaticTokenAuthConfiguration},
        {as_basic_http_auth_configuration, Variants::BasicHttpAuthConfiguration, AWS::EventBridgeV2::WebhookBasicHttpAuthConfiguration},
        {as_hmac_auth_configuration, Variants::HmacAuthConfiguration, AWS::EventBridgeV2::WebhookHmacAuthConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The provider sends a static token in an HTTP header.
      class StaticTokenAuthConfiguration
        getter value : AWS::EventBridgeV2::WebhookStaticTokenAuthConfiguration

        def initialize(@value : AWS::EventBridgeV2::WebhookStaticTokenAuthConfiguration)
        end

        include Readers
        override_variant_reader(as_static_token_auth_configuration, AWS::EventBridgeV2::WebhookStaticTokenAuthConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("StaticTokenAuthConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The provider uses HTTP Basic authentication.
      class BasicHttpAuthConfiguration
        getter value : AWS::EventBridgeV2::WebhookBasicHttpAuthConfiguration

        def initialize(@value : AWS::EventBridgeV2::WebhookBasicHttpAuthConfiguration)
        end

        include Readers
        override_variant_reader(as_basic_http_auth_configuration, AWS::EventBridgeV2::WebhookBasicHttpAuthConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("BasicHttpAuthConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The provider signs each request with an HMAC of the secret.
      class HmacAuthConfiguration
        getter value : AWS::EventBridgeV2::WebhookHmacAuthConfiguration

        def initialize(@value : AWS::EventBridgeV2::WebhookHmacAuthConfiguration)
        end

        include Readers
        override_variant_reader(as_hmac_auth_configuration, AWS::EventBridgeV2::WebhookHmacAuthConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("HmacAuthConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::StaticTokenAuthConfiguration | Variants::BasicHttpAuthConfiguration | Variants::HmacAuthConfiguration | Unknown

    define_variant_factories(
      {static_token_auth_configuration, StaticTokenAuthConfiguration, AWS::EventBridgeV2::WebhookStaticTokenAuthConfiguration},
      {basic_http_auth_configuration, BasicHttpAuthConfiguration, AWS::EventBridgeV2::WebhookBasicHttpAuthConfiguration},
      {hmac_auth_configuration, HmacAuthConfiguration, AWS::EventBridgeV2::WebhookHmacAuthConfiguration},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "StaticTokenAuthConfiguration" then Variants::StaticTokenAuthConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::EventBridgeV2::WebhookStaticTokenAuthConfiguration))
                 when "BasicHttpAuthConfiguration"   then Variants::BasicHttpAuthConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::EventBridgeV2::WebhookBasicHttpAuthConfiguration))
                 when "HmacAuthConfiguration"        then Variants::HmacAuthConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::EventBridgeV2::WebhookHmacAuthConfiguration))
                 else                                     (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("WebhookAuthConfiguration", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("WebhookAuthConfiguration", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The provider sends HTTP Basic authentication credentials: an
  # Authorization header with the value "Basic " followed by the Base64
  # encoding of username:password. Supply both Username and Password, or
  # omit both so that EventBridge generates the pair. Supplying only one
  # fails with InvalidInputException. EventBridge stores both only in AWS
  # Secrets Manager and never returns them, including from
  # DescribeEventSource.
  class WebhookBasicHttpAuthConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The username.
    member username : ::String, "Username"

    # The password.
    member password : ::String, "Password"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A new webhook credential. Exactly one variant must be set.
  module WebhookCredential
    module Readers
      define_variant_readers(
        {as_static_token_secret_value, Variants::StaticTokenSecretValue, ::String},
        {as_basic_http_password, Variants::BasicHttpPassword, ::String},
        {as_hmac_secret_value, Variants::HmacSecretValue, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The new token for static token authentication.
      class StaticTokenSecretValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_static_token_secret_value, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("StaticTokenSecretValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The new password for HTTP Basic authentication. The username does not
      # change.
      class BasicHttpPassword
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_basic_http_password, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("BasicHttpPassword")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The new HMAC secret, in the SecretEncoding of the EventSource. With
      # BASE64, EventBridge removes a leading "whsec_". The key must be 16 to
      # 512 bytes; with BASE64 SecretEncoding, this is measured after
      # decoding.
      class HmacSecretValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_hmac_secret_value, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("HmacSecretValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::StaticTokenSecretValue | Variants::BasicHttpPassword | Variants::HmacSecretValue | Unknown

    define_variant_factories(
      {static_token_secret_value, StaticTokenSecretValue, ::String},
      {basic_http_password, BasicHttpPassword, ::String},
      {hmac_secret_value, HmacSecretValue, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "StaticTokenSecretValue" then Variants::StaticTokenSecretValue.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "BasicHttpPassword"      then Variants::BasicHttpPassword.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "HmacSecretValue"        then Variants::HmacSecretValue.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                               (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("WebhookCredential", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("WebhookCredential", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Deduplication settings for a webhook EventSource's events.
  class WebhookDeduplicationConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # How duplicate events are detected.
    member deduplication_type : (AWS::EventBridgeV2::WebhookDeduplicationType | ::String), "DeduplicationType", converter: AWS::EventBridgeV2::Converters::WebhookDeduplicationType, required: true

    define_shape_methods
  end

  # How duplicate events are detected. Deduplicating by a caller-supplied ID
  # is not available for a webhook EventSource, because its sender calls an
  # HTTP endpoint and so cannot set an ID per event.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::WebhookDeduplicationType, WebhookDeduplicationType,
    {ContentBased, "CONTENT_BASED", "Duplicates are detected by a hash of the event content."},
  )

  # Values EventBridge generated for a webhook EventSource.
  class WebhookDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The HTTPS URL to configure in the provider. The URL doesn't change for
    # the life of the EventSource.
    member webhook_url : ::String, "WebhookUrl"

    # The ARN of the AWS Secrets Manager secret, in your account, that holds
    # the secret.
    member secret_arn : ::String, "SecretArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " webhook_url="
      io << "[REDACTED]"
      io << ", secret_arn="
      @secret_arn.inspect(io)
      io << ">"
    end
  end

  # Configuration for receiving events from an external provider, such as a
  # SaaS application, that sends them as HTTPS POST requests to a webhook
  # URL. The provider authenticates with an HTTP scheme instead of AWS
  # credentials.
  class WebhookEventsSourceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # How the provider authenticates its requests. Exactly one
    # authentication type must be set, and it can't be changed after the
    # EventSource is created.
    member auth_configuration : AWS::EventBridgeV2::WebhookAuthConfiguration::Type, "AuthConfiguration", converter: AWS::EventBridgeV2::WebhookAuthConfiguration, required: true

    # **Required.**
    # IAM role the service assumes to put the webhook's events on the event
    # bus. Must belong to the calling account.
    member role_arn : ::String, "RoleArn", required: true

    # Optional. The AWS KMS key that encrypts the EventSource's secret in
    # AWS Secrets Manager. Omit it to encrypt the secret with the AWS
    # managed key aws/secretsmanager. A key you supply must be an enabled
    # customer managed key in your account and Region. Changing it
    # re-encrypts the secret under the new key. The previous key can still
    # decrypt the stored versions until the credential is next rotated.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    # The HTTP request headers to add to each event's metadata, up to 20.
    # Header names are case-insensitive and can't repeat. Each header is
    # added under its lowercase name. Omit the list to add no headers.
    # Headers that carry credentials or that describe the network path, and
    # the header that carries the static token, can't be listed.
    member metadata_http_headers : ::Array(::String), "MetadataHttpHeaders"

    # Optional. Deduplicates this EventSource's events on the event bus.
    # Omit it to deduplicate nothing.
    member deduplication_configuration : AWS::EventBridgeV2::WebhookDeduplicationConfiguration, "DeduplicationConfiguration"

    # Optional. Controls the log records EventBridge delivers for this
    # EventSource's webhook requests. Omit it to deliver no logs. Logs are
    # delivered to the destinations you configure with Amazon CloudWatch
    # Logs vended log delivery.
    member log_configuration : AWS::EventBridgeV2::LogConfiguration, "LogConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " auth_configuration="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ", metadata_http_headers="
      @metadata_http_headers.inspect(io)
      io << ", deduplication_configuration="
      @deduplication_configuration.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ">"
    end
  end

  # Hash algorithms supported for hash-based message authentication code
  # (HMAC) signatures.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::WebhookHmacAlgorithm, WebhookHmacAlgorithm,
    {Sha256, "SHA256", ""},
    {Sha1, "SHA1", ""},
  )

  # The provider signs each request with a hash-based message authentication
  # code (HMAC) of the secret. Amazon EventBridge accepts the request if any
  # signature in SignatureHttpHeader matches.
  class WebhookHmacAuthConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The hash algorithm the provider uses to compute the signature.
    member algorithm : (AWS::EventBridgeV2::WebhookHmacAlgorithm | ::String), "Algorithm", converter: AWS::EventBridgeV2::Converters::WebhookHmacAlgorithm, required: true

    # **Required.**
    # How the provider encodes the signature in the header.
    member encoding : (AWS::EventBridgeV2::WebhookHmacEncoding | ::String), "Encoding", converter: AWS::EventBridgeV2::Converters::WebhookHmacEncoding, required: true

    # **Required.**
    # The name of the header that carries the signature, for example
    # X-Hub-Signature-256. When TimestampHttpHeader names the same header,
    # Delimiter, SignaturePrefix and TimestampPrefix are all required.
    # Reserved names are rejected, as described on
    # StaticTokenAuthConfiguration's TokenHttpHeader.
    member signature_http_header : ::String, "SignatureHttpHeader", required: true

    # **Required.**
    # How the provider assembles the message it signs from the request.
    #
    # - BODY - The request body alone. BODY provides no replay protection.
    # - TIMESTAMP_DOT_BODY - .. Requires TimestampHttpHeader.
    # - MESSAGE_ID_DOT_TIMESTAMP_DOT_BODY - .., as in the Standard Webhooks
    #   specification. Requires TimestampHttpHeader and MessageIdHttpHeader.
    member signed_message_composition : (AWS::EventBridgeV2::WebhookSignedMessageComposition | ::String), "SignedMessageComposition", converter: AWS::EventBridgeV2::Converters::WebhookSignedMessageComposition, required: true

    # The text that precedes the signature in the header value, for example
    # sha256=. Required when TimestampHttpHeader is the same header as
    # SignatureHttpHeader.
    member signature_prefix : ::String, "SignaturePrefix"

    # The separator between parts of the signature header value, for example
    # a comma for a header value of t=1727816400,v1=<signature>, or a space
    # when the header carries several signatures. Required when
    # TimestampHttpHeader is the same header as SignatureHttpHeader.
    member delimiter : ::String, "Delimiter"

    # The name of the header that carries the request timestamp. Required
    # when SignedMessageComposition is TIMESTAMP_DOT_BODY or
    # MESSAGE_ID_DOT_TIMESTAMP_DOT_BODY, or when TimestampToleranceInSeconds
    # is set. Not allowed when SignedMessageComposition is BODY, because
    # BODY does not sign the timestamp. Reserved names are rejected, as
    # described on StaticTokenAuthConfiguration's TokenHttpHeader.
    member timestamp_http_header : ::String, "TimestampHttpHeader"

    # The text that precedes the timestamp in the header value, for example
    # t=. Required when TimestampHttpHeader is the same header as
    # SignatureHttpHeader.
    member timestamp_prefix : ::String, "TimestampPrefix"

    # The maximum difference, in seconds, allowed between the request
    # timestamp and the time EventBridge receives the request. Requests
    # outside this window are rejected. The default is 300 seconds. Requires
    # TimestampHttpHeader. Not allowed when SignedMessageComposition is
    # BODY, because BODY does not sign the timestamp.
    member timestamp_tolerance_in_seconds : ::Int32, "TimestampToleranceInSeconds"

    # The name of the header that carries the message ID. Required when
    # SignedMessageComposition is MESSAGE_ID_DOT_TIMESTAMP_DOT_BODY.
    # Requests whose message ID contains a period (.) are rejected. Reserved
    # names are rejected, as described on StaticTokenAuthConfiguration's
    # TokenHttpHeader.
    member message_id_http_header : ::String, "MessageIdHttpHeader"

    # The signing key shared with the provider. If you omit it, EventBridge
    # generates one. EventBridge stores the key only in AWS Secrets Manager
    # and never returns it, including from DescribeEventSource. The key must
    # be 16 to 512 bytes; with BASE64 SecretEncoding, this is measured after
    # decoding.
    member secret_value : ::String, "SecretValue"

    # How the secret is encoded. RAW uses the secret's characters as the
    # signing key. BASE64 decodes the secret first, as providers that follow
    # the Standard Webhooks specification require. The default is RAW.
    member secret_encoding : (AWS::EventBridgeV2::WebhookSecretEncoding | ::String), "SecretEncoding", converter: AWS::EventBridgeV2::Converters::WebhookSecretEncoding

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " algorithm="
      @algorithm.inspect(io)
      io << ", encoding="
      @encoding.inspect(io)
      io << ", signature_http_header="
      @signature_http_header.inspect(io)
      io << ", signed_message_composition="
      @signed_message_composition.inspect(io)
      io << ", signature_prefix="
      @signature_prefix.inspect(io)
      io << ", delimiter="
      @delimiter.inspect(io)
      io << ", timestamp_http_header="
      @timestamp_http_header.inspect(io)
      io << ", timestamp_prefix="
      @timestamp_prefix.inspect(io)
      io << ", timestamp_tolerance_in_seconds="
      @timestamp_tolerance_in_seconds.inspect(io)
      io << ", message_id_http_header="
      @message_id_http_header.inspect(io)
      io << ", secret_value="
      io << "[REDACTED]"
      io << ", secret_encoding="
      @secret_encoding.inspect(io)
      io << ">"
    end
  end

  # Encodings supported for HMAC signatures.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::WebhookHmacEncoding, WebhookHmacEncoding,
    {Hex, "HEX", ""},
    {Base64, "BASE64", ""},
  )

  # Encodings supported for an HMAC secret.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::WebhookSecretEncoding, WebhookSecretEncoding,
    {Raw, "RAW", ""},
    {Base64, "BASE64", ""},
  )

  # How the provider assembles the message it signs from the request.
  #
  # - BODY - The request body alone. BODY provides no replay protection.
  # - TIMESTAMP_DOT_BODY - .. Requires TimestampHttpHeader.
  # - MESSAGE_ID_DOT_TIMESTAMP_DOT_BODY - .., as in the Standard Webhooks
  #   specification. Requires TimestampHttpHeader and MessageIdHttpHeader.
  ::AWS::Core.define_aws_enum(::AWS::EventBridgeV2::WebhookSignedMessageComposition, WebhookSignedMessageComposition,
    {Body, "BODY", ""},
    {TimestampDotBody, "TIMESTAMP_DOT_BODY", ""},
    {MessageIdDotTimestampDotBody, "MESSAGE_ID_DOT_TIMESTAMP_DOT_BODY", ""},
  )

  # The provider sends the secret as the value of an HTTP header.
  class WebhookStaticTokenAuthConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the header that carries the secret, for example
    # X-Webhook-Secret. Reserved names are rejected: the names EventBridge's
    # edge writes, such as Host and the X-Forwarded-* family, and the
    # hop-by-hop and framing names an HTTP intermediary may rewrite, such as
    # Connection and Content-Length. Authorization is allowed.
    member token_http_header : ::String, "TokenHttpHeader", required: true

    # The token the provider sends in the header. If you omit it,
    # EventBridge generates one. EventBridge stores the token only in AWS
    # Secrets Manager and never returns it, including from
    # DescribeEventSource. EventBridge compares it against the entire header
    # value, so a provider that sends Authorization: Bearer <token> needs
    # SecretValue to include the "Bearer " prefix.
    member secret_value : ::String, "SecretValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token_http_header="
      @token_http_header.inspect(io)
      io << ", secret_value="
      io << "[REDACTED]"
      io << ">"
    end
  end
end
