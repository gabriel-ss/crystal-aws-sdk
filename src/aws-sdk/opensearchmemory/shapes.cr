require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::OpenSearchMemory
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes which access the request is missing.
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this operation. To use this
  # operation, you must have AWS Identity and Access Management (IAM)
  # permissions for the operation, and on the resource it acts on. If the
  # space uses a customer managed AWS Key Management Service (AWS KMS) key,
  # you must also have permission to use the key.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # A requested event that the call didn't return, and the reason.
  class BatchGetEventError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the requested event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The reason that the call didn't return the event.
    member error_code : (AWS::OpenSearchMemory::BatchGetEventErrorCode | ::String), "errorCode", converter: AWS::OpenSearchMemory::Converters::BatchGetEventErrorCode, required: true

    # **Required.**
    # A human-readable description.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Why an event was not returned, named for the exception `GetEvent` would
  # return for it.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchMemory::BatchGetEventErrorCode, BatchGetEventErrorCode,
    {ResourceNotFound, "RESOURCE_NOT_FOUND", "No such event: it doesn't exist, was deleted, or belongs to another actor\nor session than the one you supplied. Corresponds to\n`ResourceNotFoundException`."},
    {Throttling, "THROTTLING", "AWS KMS throttled the use of the space's customer managed AWS KMS key to\ndecrypt the event. Retry the event with backoff. Corresponds to\n`ThrottlingException`."},
    {AccessDenied, "ACCESS_DENIED", "You don't have permission to use the space's customer managed AWS KMS key\nto decrypt the event. To fix it, give the caller `kms:Decrypt` permission\non the key, and then retry the event. Corresponds to\n`AccessDeniedException`."},
    {InternalServer, "INTERNAL_SERVER", "The service couldn't read the event. Retry it. Corresponds to\n`InternalServerException`."},
  )

  class BatchGetEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # The actor that every requested event must belong to. Omit it to skip
    # this check. The operation reports an event that doesn't match in
    # `errors` as `RESOURCE_NOT_FOUND`.
    member actor_id : ::String, "actorId"

    # The session that every requested event must belong to. Omit it to skip
    # this check. The operation reports an event that doesn't match in
    # `errors` as `RESOURCE_NOT_FOUND`.
    member session_id : ::String, "sessionId"

    # **Required.**
    # The IDs of the events to get: 1 to 10, without duplicates.
    member event_ids : ::Array(::String), "eventIds", required: true

    define_shape_methods

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end
  end

  class BatchGetEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The events found, in the order that you requested their IDs.
    member events : ::Array(AWS::OpenSearchMemory::Event), "events", required: true

    # **Required.**
    # An entry for each requested event that the call didn't return. Empty
    # when the call returned every event.
    member errors : ::Array(AWS::OpenSearchMemory::BatchGetEventError), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " events="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # The media type of a document submitted as a `blob`. Only PDF is
  # supported.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchMemory::BlobContentType, BlobContentType,
    {Pdf, "application/pdf", "A PDF document (`application/pdf`)."},
    {Png, "image/png", ""},
    {Jpeg, "image/jpeg", ""},
  )

  # A document stored in Amazon S3, such as a PDF, and its media type.
  class BlobPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The document's media type. Only `application/pdf` is supported. Any
    # other value fails with `ValidationException`.
    member content_type : (AWS::OpenSearchMemory::BlobContentType | ::String), "contentType", converter: AWS::OpenSearchMemory::Converters::BlobContentType, required: true

    # **Required.**
    # The location of the document.
    member source : AWS::OpenSearchMemory::BlobSource::Type, "source", converter: AWS::OpenSearchMemory::BlobSource, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_type="
      @content_type.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The source of a blob's content. Set exactly one member. Currently, the
  # only member is `s3Location`.
  module BlobSource
    module Readers
      define_variant_readers(
        {as_s3_location, Variants::S3Location, AWS::OpenSearchMemory::S3Location},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The S3 object holding the document.
      class S3Location
        getter value : AWS::OpenSearchMemory::S3Location

        def initialize(@value : AWS::OpenSearchMemory::S3Location)
        end

        include Readers
        override_variant_reader(as_s3_location, AWS::OpenSearchMemory::S3Location)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearchMemory::S3Location.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Location | Unknown

    define_variant_factories(
      {s3_location, S3Location, AWS::OpenSearchMemory::S3Location},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "s3Location" then Variants::S3Location.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BlobSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BlobSource",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::S3Location then "s3Location"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearchMemory::BlobSource::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::OpenSearchMemory::BlobSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearchMemory::BlobSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearchMemory::BlobSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearchMemory::BlobSource.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the conflict.
    member message : ::String, "message"

    # The ID of the resource that caused the conflict.
    member resource_id : ::String, "resourceId"

    # The type of the resource that caused the conflict.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. For
  # example, the space is being created, updated, or deleted, a space with
  # the same name already exists, or you reused a client token with
  # different parameters. Wait for the space to finish being created,
  # updated, or deleted, or use a different name or client token, and then
  # retry.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Conversational content. Exactly one member is set.
  module ConversationalPayload
    module Readers
      define_variant_readers(
        {as_unified, Variants::Unified, AWS::OpenSearchMemory::UnifiedConversational},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Conversation turns in the service's own format.
      class Unified
        getter value : AWS::OpenSearchMemory::UnifiedConversational

        def initialize(@value : AWS::OpenSearchMemory::UnifiedConversational)
        end

        include Readers
        override_variant_reader(as_unified, AWS::OpenSearchMemory::UnifiedConversational)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearchMemory::UnifiedConversational.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Unified | Unknown

    define_variant_factories(
      {unified, Unified, AWS::OpenSearchMemory::UnifiedConversational},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "unified" then Variants::Unified.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConversationalPayload",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConversationalPayload",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Unified then "unified"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearchMemory::ConversationalPayload::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::OpenSearchMemory::ConversationalPayload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearchMemory::ConversationalPayload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearchMemory::ConversationalPayload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearchMemory::ConversationalPayload.to_json(__v, json) } }
        end
      end
    end
  end

  class CreateEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space that owns the event, for example
    # `sp-02864597b164`.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # **Required.**
    # The ID of the actor (end user or agent) that the event belongs to.
    member actor_id : ::String, "actorId", required: true

    # The session the event belongs to. Send every event of one conversation
    # with the same session ID, so that `SUMMARY` strategies summarize the
    # conversation as one session. If you omit it, the service generates a
    # session ID and returns it.
    member session_id : ::String, "sessionId"

    # When the event occurred. The default is the time that the service
    # receives the request.
    member event_timestamp : ::Time, "eventTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # **Required.**
    # The event content. Set exactly one union member.
    member payload : AWS::OpenSearchMemory::EventPayload::Type, "payload", converter: AWS::OpenSearchMemory::EventPayload, required: true

    # Metadata tags to store with the event. Memories derived from the event
    # carry the same tags. Keys that begin with `x-amz-`, the keys
    # `documentS3Source` and `documentS3Url`, and other keys that the
    # service uses internally are reserved: a request that sets one fails
    # with `ValidationException`, and the message names the key.
    #
    # A space can use at most 50 distinct metadata keys across all of its
    # events and memories. A request that would add a key beyond that fails
    # with `ValidationException`. Reuse an existing key instead.
    member metadata : ::Hash(::String, ::String), "metadata"

    # A unique, case-sensitive identifier that makes the request idempotent.
    # Within 2 hours of the first request, a retry with the same token and
    # the same request, including the same `sessionId`, returns the same
    # event. If you omit `sessionId`, the service generates a new one on
    # each attempt, so a retry fails with `ConflictException`. Reusing the
    # token with different request content also fails with
    # `ConflictException`. `eventTimestamp` isn't compared. After 2 hours,
    # the token starts a new event.
    member client_token : ::String, "clientToken"

    # Specifies whether to extract memories from this event. The default is
    # `true`. Set it to `false` to store the event without extraction: the
    # service skips strategies that infer memories, and still indexes the
    # event's turns for `SearchEvents`. A document submitted as a `blob` is
    # still extracted.
    member infer : ::Bool, "infer"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", actor_id="
      @actor_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", event_timestamp="
      @event_timestamp.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", metadata="
      @metadata.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", infer="
      @infer.inspect(io)
      io << ">"
    end
  end

  class CreateEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The stored event's identifiers: its ID, session, and timestamp.
    member event : AWS::OpenSearchMemory::EventDetail, "event", required: true

    define_shape_methods
  end

  # The memory as `CreateMemory` acknowledges it: its identifiers. The
  # memory isn't searchable yet when the call returns.
  class CreateMemoryDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The final ID of the memory. Until the memory is indexed, `GetMemory`,
    # `UpdateMemory`, and `DeleteMemory` return `ResourceNotFoundException`
    # for it.
    member memory_id : ::String, "memoryId", required: true

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The name of the strategy the memory belongs to.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the actor the memory belongs to.
    member actor_id : ::String, "actorId", required: true

    # **Required.**
    # The ID of the session the memory belongs to, including one the service
    # generated.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  # The request for `CreateMemory`.
  class CreateMemoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space that owns the memory, for example
    # `sp-02864597b164`.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # **Required.**
    # The name of the strategy that the memory belongs to. The space must
    # already declare the strategy, and the memory's type comes from that
    # strategy. The name must be 1 to 64 characters: letters, digits,
    # periods, hyphens, and underscores, starting with a letter or digit.
    member name : ::String, "name", required: true

    # **Required.**
    # The memory text, stored and embedded as provided.
    member content : ::String, "content", required: true

    # **Required.**
    # The actor (end user or agent) that owns the memory.
    member actor_id : ::String, "actorId", required: true

    # The session that the memory belongs to. If you omit it, the service
    # generates a session ID and returns it.
    member session_id : ::String, "sessionId"

    # Metadata tags to store with the memory. Keys that begin with `x-amz-`,
    # the key `documentS3Source`, and other keys that the service uses
    # internally are reserved: a request that sets one fails with
    # `ValidationException`, and the message names the key.
    #
    # A space can use at most 50 distinct metadata keys across all of its
    # events and memories. A request that would add a key beyond that fails
    # with `ValidationException`. Reuse an existing key instead.
    member metadata : ::Hash(::String, ::String), "metadata"

    # A unique, case-sensitive identifier that makes the request idempotent.
    # Within 2 hours of the first request, a retry with the same token
    # returns the same `memoryId` instead of creating a second memory.
    # Reusing the token with a different `name`, `content`, `metadata`,
    # `actorId`, or `sessionId` fails with `ConflictException`. If you omit
    # `sessionId`, a retry with the same token gets the same session. If you
    # omit the token, each call creates a new memory.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", actor_id="
      @actor_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # The acknowledged memory. It isn't searchable yet when the call returns.
  class CreateMemoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The memory, identified but not yet indexed.
    member memory : AWS::OpenSearchMemory::CreateMemoryDetail, "memory", required: true

    define_shape_methods
  end

  class CreateSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the space, unique within your account in the Region. If
    # another space already has the name, the request fails with
    # `ConflictException`.
    member name : ::String, "name", required: true

    # The memory strategies that extract memories from the space's events:
    # up to 10 strategies, each with a name that is unique within the space.
    #
    # Optional. Omit it, or send an empty list, to create a space with no
    # memory strategies. Such a space stores the conversation events you
    # send it and returns them through `SearchEvents` and `ListEvents`, but
    # extracts no memories and has none to search. You can add strategies
    # later with `UpdateSpace`.
    #
    # The serialized list can be at most 384 KiB.
    member memory_strategies : ::Array(AWS::OpenSearchMemory::MemoryStrategy), "memoryStrategies"

    # How many days the space keeps each event, from 1 to 365. The default
    # is 90.
    member event_expiry_days : ::Int32, "eventExpiryDays"

    # How many days the space keeps each memory, from 0 to 3650, counted
    # from when the service writes the memory. Updating a memory with
    # `UpdateMemory` doesn't restart the count. 0 means memories never
    # expire. If you omit it, memories never expire.
    #
    # Searches and lists leave out a memory past its expiry, and reading,
    # updating, or deleting it returns `ResourceNotFoundException`.
    member memory_expiry_days : ::Int32, "memoryExpiryDays"

    # The model that extracts and consolidates memories for every strategy
    # in the space, as an Amazon Bedrock model ID without an
    # inference-profile prefix: `anthropic.claude-opus-5-5` or
    # `anthropic.claude-haiku-5-5`. Another value fails with
    # `ValidationException`, and the message lists the supported IDs. Omit
    # it to use the service default, which can change over time and isn't
    # returned by `GetSpace`. Setting a value pins the model.
    member extraction_model_id : ::String, "extractionModelId"

    # The AWS KMS key that encrypts the space's data. Omit it, or omit its
    # `kmsKeyArn`, to use an AWS owned key. You can't change the key after
    # you create the space.
    member encryption_configuration : AWS::OpenSearchMemory::EncryptionConfiguration, "encryptionConfiguration"

    # The tags to add to the space.
    member tags : ::Array(AWS::OpenSearchMemory::Tag), "tags"

    # A unique, case-sensitive identifier that makes the request idempotent.
    # A retry with the same token and the same parameters within 2 hours
    # returns the space that the first request created, instead of creating
    # another. Reusing the token with different parameters, or while the
    # first request is still in progress, fails with `ConflictException`.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", memory_strategies="
      io << "[REDACTED]"
      io << ", event_expiry_days="
      @event_expiry_days.inspect(io)
      io << ", memory_expiry_days="
      @memory_expiry_days.inspect(io)
      io << ", extraction_model_id="
      @extraction_model_id.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the space.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the space.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the space: `CREATING`.
    member status : (AWS::OpenSearchMemory::SpaceStatus | ::String), "status", converter: AWS::OpenSearchMemory::Converters::SpaceStatus, required: true

    # **Required.**
    # When the space was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DeleteEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # **Required.**
    # The ID of the event to delete.
    member event_id : ::String, "eventId", required: true

    # The actor that the event must belong to. Omit it to skip this check.
    # If it doesn't match the stored event, the call fails with
    # `ResourceNotFoundException`, as if the event did not exist.
    member actor_id : ::String, "actorId"

    # The session that the event must belong to. Omit it to skip this check.
    # If it doesn't match the stored event, the call fails with
    # `ResourceNotFoundException`, as if the event did not exist.
    member session_id : ::String, "sessionId"

    define_shape_methods

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end
  end

  class DeleteEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deleted event.
    member event_id : ::String, "eventId", required: true

    define_shape_methods
  end

  class DeleteMemoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space that owns the memory.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # **Required.**
    # The ID of the memory to delete.
    member memory_id : ::String, "memoryId", required: true

    # The ID of the actor that the memory must belong to. Omit it to skip
    # this check. If it doesn't match the stored memory, the call fails with
    # `ResourceNotFoundException`, as if the memory did not exist.
    member actor_id : ::String, "actorId"

    # The name of the strategy that the memory must belong to. Omit it to
    # skip this check. If it doesn't match the stored memory, the call fails
    # with `ResourceNotFoundException`, as if the memory did not exist.
    member strategy_name : ::String, "strategyName"

    define_shape_methods

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end
  end

  class DeleteMemoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deleted memory.
    member memory_id : ::String, "memoryId", required: true

    define_shape_methods
  end

  class DeleteSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space to delete.
    member space_id : ::String, "spaceId", required: true

    define_shape_methods
  end

  class DeleteSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The status of the space: `DELETING`.
    member status : (AWS::OpenSearchMemory::SpaceStatus | ::String), "status", converter: AWS::OpenSearchMemory::Converters::SpaceStatus, required: true

    define_shape_methods
  end

  # Encryption settings for a space.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of a customer managed AWS KMS key that encrypts the space's
    # data. The key must be an enabled symmetric encryption key in the
    # space's Region, and you need permission to create grants on it
    # (`kms:CreateGrant`). Otherwise, the request fails with
    # `ValidationException` or `AccessDeniedException`.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # An event, including its payload.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The event's ID.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The ID of the actor the event belongs to.
    member actor_id : ::String, "actorId", required: true

    # **Required.**
    # The ID of the session the event belongs to.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The event's content, as submitted to `CreateEvent`.
    member payload : AWS::OpenSearchMemory::EventPayload::Type, "payload", converter: AWS::OpenSearchMemory::EventPayload, required: true

    # **Required.**
    # The time the event occurred.
    member event_timestamp : ::Time, "eventTimestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The event's metadata tags, as supplied to `CreateEvent`. May be empty.
    member metadata : ::Hash(::String, ::String), "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_id="
      @event_id.inspect(io)
      io << ", space_id="
      @space_id.inspect(io)
      io << ", actor_id="
      @actor_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", event_timestamp="
      @event_timestamp.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ">"
    end
  end

  # The stored event's identifiers. Call `GetEvent` for the payload.
  class EventDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The event's ID, assigned by the service. Use it with `GetEvent` and
    # `DeleteEvent`.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The ID of the actor the event belongs to.
    member actor_id : ::String, "actorId", required: true

    # **Required.**
    # The ID of the session the event belongs to, including one the service
    # generated.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # When the event occurred: the value supplied, or the time the request
    # was received.
    member event_timestamp : ::Time, "eventTimestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The event content. Exactly one member must be set.
  module EventPayload
    module Readers
      define_variant_readers(
        {as_conversational, Variants::Conversational, AWS::OpenSearchMemory::ConversationalPayload::Type},
        {as_structured_data, Variants::StructuredData, AWS::OpenSearchMemory::StructuredDataPayload},
        {as_blob, Variants::Blob, AWS::OpenSearchMemory::BlobPayload},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Conversation turns.
      class Conversational
        getter value : AWS::OpenSearchMemory::ConversationalPayload::Type

        def initialize(@value : AWS::OpenSearchMemory::ConversationalPayload::Type)
        end

        include Readers
        override_variant_reader(as_conversational, AWS::OpenSearchMemory::ConversationalPayload::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearchMemory::ConversationalPayload.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::OpenSearchMemory::ConversationalPayload.to_json(value, json)
        end
      end

      # Structured (non-conversational) content, for example a deployment
      # result that an agent should remember.
      class StructuredData
        getter value : AWS::OpenSearchMemory::StructuredDataPayload

        def initialize(@value : AWS::OpenSearchMemory::StructuredDataPayload)
        end

        include Readers
        override_variant_reader(as_structured_data, AWS::OpenSearchMemory::StructuredDataPayload)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearchMemory::StructuredDataPayload.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A document stored in Amazon S3, such as a PDF.
      class Blob
        getter value : AWS::OpenSearchMemory::BlobPayload

        def initialize(@value : AWS::OpenSearchMemory::BlobPayload)
        end

        include Readers
        override_variant_reader(as_blob, AWS::OpenSearchMemory::BlobPayload)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearchMemory::BlobPayload.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Conversational | Variants::StructuredData | Variants::Blob | Unknown

    define_variant_factories(
      {conversational, Conversational, AWS::OpenSearchMemory::ConversationalPayload::Type},
      {structured_data, StructuredData, AWS::OpenSearchMemory::StructuredDataPayload},
      {blob, Blob, AWS::OpenSearchMemory::BlobPayload},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "conversational" then Variants::Conversational.new(pull)
                 when "structuredData" then Variants::StructuredData.new(pull)
                 when "blob"           then Variants::Blob.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EventPayload",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EventPayload",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Conversational then "conversational"
              in Variants::StructuredData then "structuredData"
              in Variants::Blob           then "blob"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearchMemory::EventPayload::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::OpenSearchMemory::EventPayload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearchMemory::EventPayload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearchMemory::EventPayload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearchMemory::EventPayload.to_json(__v, json) } }
        end
      end
    end
  end

  # A `SearchEvents` result: the matching chunk of an event and its
  # provenance. Unlike `EventSummary` from `ListEvents`, it has a relevance
  # score and the matched content, but not the full payload.
  class EventSearchSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the event that the chunk belongs to. Use it with `GetEvent`
    # or `DeleteEvent`.
    member event_id : ::String, "eventId", required: true

    # The relevance score of the result. A higher score is more relevant.
    # Scores aren't normalized to a fixed range and can be greater than 1,
    # so use them only to order results.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    # Provenance for the chunk: the owning actor and session, and when it
    # was created and last updated. It is the same block that `ListMemories`
    # and `SearchMemories` return. Event chunks are never modified, so
    # `updatedAt` always equals `createdAt`.
    #
    # Absent when the service has no provenance for the chunk.
    member system_metadata : AWS::OpenSearchMemory::SystemMetadata, "systemMetadata"

    # The event's metadata tags. All values are strings. In a query, filter
    # on a tag as `metadata.`.
    member metadata : ::Hash(::String, ::String), "metadata"

    # The text of the matching chunk.
    member matched_content : ::String, "matchedContent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_id="
      @event_id.inspect(io)
      io << ", score="
      @score.inspect(io)
      io << ", system_metadata="
      @system_metadata.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ", matched_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary of an event, as returned by `ListEvents`. It doesn't include
  # the payload.
  class EventSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The event's ID.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The time the event occurred.
    member event_timestamp : ::Time, "eventTimestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The event's metadata tags, as supplied to `CreateEvent`. May be empty.
    member metadata : ::Hash(::String, ::String), "metadata"

    define_shape_methods
  end

  class GetEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # **Required.**
    # The event's ID, as returned by `CreateEvent`, `ListEvents`, or
    # `SearchEvents`.
    member event_id : ::String, "eventId", required: true

    # The actor the event must belong to. Omit it to skip this check. If it
    # doesn't match the stored event, the call fails with
    # `ResourceNotFoundException`, as if the event did not exist.
    member actor_id : ::String, "actorId"

    # The session the event must belong to. Omit it to skip this check. If
    # it doesn't match the stored event, the call fails with
    # `ResourceNotFoundException`, as if the event did not exist.
    member session_id : ::String, "sessionId"

    define_shape_methods

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end
  end

  class GetEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The event, including its payload.
    member event : AWS::OpenSearchMemory::Event, "event", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMemoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space that holds the memory.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # **Required.**
    # The memory's ID, as returned by `SearchMemories` or `ListMemories`.
    member memory_id : ::String, "memoryId", required: true

    # The ID of the actor the memory must belong to. Omit it to skip this
    # check. If it doesn't match the stored memory, the call fails with
    # `ResourceNotFoundException`, as if the memory did not exist.
    member actor_id : ::String, "actorId"

    # The name of the strategy the memory must belong to. Omit it to skip
    # this check. If it doesn't match the stored memory, the call fails with
    # `ResourceNotFoundException`, as if the memory did not exist.
    member strategy_name : ::String, "strategyName"

    define_shape_methods

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end
  end

  class GetMemoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The memory. Always present: a memory that doesn't exist returns
    # `ResourceNotFoundException`.
    member memory : AWS::OpenSearchMemory::Memory, "memory", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true

    define_shape_methods
  end

  class GetSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the space.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the space.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the space.
    member status : (AWS::OpenSearchMemory::SpaceStatus | ::String), "status", converter: AWS::OpenSearchMemory::Converters::SpaceStatus, required: true

    # **Required.**
    # When the space was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Details about why the space is `FAILED`. Read it only when `status` is
    # `FAILED`: it can still hold the reason for an earlier failure.
    member status_reason : ::String, "statusReason"

    # The space's memory strategies, including the names the service
    # generated for strategies created without one. Empty for a space that
    # has no memory strategies.
    member memory_strategies : ::Array(AWS::OpenSearchMemory::MemoryStrategy), "memoryStrategies"

    # How many days the space keeps each event. Absent when it was never
    # set, in which case the default of 90 days applies.
    member event_expiry_days : ::Int32, "eventExpiryDays"

    # How many days the space keeps each memory. 0 means memories never
    # expire. Absent when it was never set, in which case memories never
    # expire.
    member memory_expiry_days : ::Int32, "memoryExpiryDays"

    # The model that extracts and consolidates memories for the space.
    # Absent when it was never set, in which case the service default
    # applies.
    member extraction_model_id : ::String, "extractionModelId"

    # The AWS KMS key the space was created with. Absent when the space uses
    # an AWS owned key.
    member encryption_configuration : AWS::OpenSearchMemory::EncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", memory_strategies="
      io << "[REDACTED]"
      io << ", event_expiry_days="
      @event_expiry_days.inspect(io)
      io << ", memory_expiry_days="
      @memory_expiry_days.inspect(io)
      io << ", extraction_model_id="
      @extraction_model_id.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the internal error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The service couldn't process the request because of an internal error.
  # Retry the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # **Required.**
    # The actor whose events to list.
    member actor_id : ::String, "actorId", required: true

    # **Required.**
    # The session whose events to list. To find events across sessions, use
    # `SearchEvents`.
    member session_id : ::String, "sessionId", required: true

    # Inclusive upper bound on `eventTimestamp`: only events at or before
    # this time are returned. Omit for no upper bound.
    member event_timestamp_before : ::Time, "eventTimestampBefore", converter: AWS::JSON::DateTimeStringConverter

    # Inclusive lower bound on `eventTimestamp`: only events at or after
    # this time are returned. Omit for no lower bound.
    #
    # If it's later than `eventTimestampBefore`, the request fails with
    # `ValidationException`.
    member event_timestamp_after : ::Time, "eventTimestampAfter", converter: AWS::JSON::DateTimeStringConverter

    # The order of the results by `eventTimestamp`: `ASC` or `DESC`. The
    # default is `DESC`, most recent first.
    member sort_order : (AWS::OpenSearchMemory::SortOrder | ::String), "sortOrder", converter: AWS::OpenSearchMemory::Converters::SortOrder

    # Returns only events whose metadata contains every one of these
    # key-value pairs. Omit, or leave empty, for no metadata filter. The
    # service applies the filter after it reads events, so a page can hold
    # fewer than `maxResults` events, or none, and still return a
    # `nextToken`. Keep paging until `nextToken` is absent.
    member metadata_filters : ::Hash(::String, ::String), "metadataFilters"

    # The maximum number of events to return, from 1 to 100. The default is
    # 20.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end
  end

  class ListEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The events, without their payloads. Call `GetEvent` for an event's
    # payload.
    member events : ::Array(AWS::OpenSearchMemory::EventSummary), "events", required: true

    # The token for the next set of results. Absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMemoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The space whose memories to list.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # The strategies to list, as selectors. A selector without
    # `memoryStrategyNames` lists every strategy of its type, and omitting
    # `memoryStrategies` lists every strategy in the space. A name that is
    # not a declared strategy of that type fails with `ValidationException`.
    member memory_strategies : ::Array(AWS::OpenSearchMemory::StrategySelector), "memoryStrategies"

    # Lists only memories owned by one of these actors. Combined with
    # `sessionIds` by AND: a memory must match both filters when both are
    # given. Omit for no actor filter. An empty list fails validation. A
    # memory stored without an actor never matches an actor filter.
    member actor_ids : ::Array(::String), "actorIds"

    # Lists only memories from one of these sessions. Combined with
    # `actorIds` by AND. Omit for no session filter. An empty list fails
    # validation. A memory stored without a session never matches a session
    # filter.
    member session_ids : ::Array(::String), "sessionIds"

    # The timestamp to sort by, as returned in `systemMetadata`:
    # `CREATED_AT` (the default) or `UPDATED_AT`.
    member sort_by : (AWS::OpenSearchMemory::MemorySortField | ::String), "sortBy", converter: AWS::OpenSearchMemory::Converters::MemorySortField

    # The sort order: `ASC` or `DESC`. The default is `DESC`, most recent
    # first.
    member sort_order : (AWS::OpenSearchMemory::SortOrder | ::String), "sortOrder", converter: AWS::OpenSearchMemory::Converters::SortOrder

    # The maximum number of memories to return, from 1 to 100. The default
    # is 20.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end
  end

  class ListMemoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The memories, in the requested order. Empty when there are none.
    member memories : ::Array(AWS::OpenSearchMemory::MemoryListSummary), "memories", required: true

    # The token for the next set of results. Absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSpacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of spaces to return, from 1 to 100. The default is
    # 100.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSpacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The spaces.
    member spaces : ::Array(AWS::OpenSearchMemory::SpaceSummary), "spaces", required: true

    # The token for the next set of results. Absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the space.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the space.
    member tags : ::Array(AWS::OpenSearchMemory::Tag), "tags"

    define_shape_methods
  end

  # A memory, as returned by `GetMemory` and `UpdateMemory`. Unlike
  # `MemoryListSummary` it includes `content`, and unlike
  # `MemorySearchSummary` it has no relevance score.
  class Memory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The memory's ID, assigned by the service.
    member memory_id : ::String, "memoryId", required: true

    # **Required.**
    # The memory type.
    member memory_type : (AWS::OpenSearchMemory::MemoryType | ::String), "memoryType", converter: AWS::OpenSearchMemory::Converters::MemoryType, required: true

    # **Required.**
    # The memory text.
    member content : ::String, "content", required: true

    # **Required.**
    # Provenance for the memory: the owning actor and session, and when it
    # was created and last updated. Always present. `updatedAt` equals
    # `createdAt` for a memory that has never been updated.
    member system_metadata : AWS::OpenSearchMemory::SystemMetadata, "systemMetadata", required: true

    # The name of the strategy the memory belongs to, for example
    # `user-facts`. A space can hold several strategies of the same type, so
    # this tells them apart. Absent when the memory's strategy is no longer
    # declared on the space, for example right after the strategy is
    # deleted.
    member strategy_name : ::String, "strategyName"

    # The memory's metadata tags. All values are strings. May be empty.
    member metadata : ::Hash(::String, ::String), "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_id="
      @memory_id.inspect(io)
      io << ", memory_type="
      @memory_type.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", system_metadata="
      @system_metadata.inspect(io)
      io << ", strategy_name="
      @strategy_name.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ">"
    end
  end

  # A summary of a memory, as returned by `ListMemories`: its ID, type,
  # provenance, and tags. It doesn't include `content`. Call `GetMemory` for
  # the full memory.
  class MemoryListSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The memory's ID, assigned by the service. IDs are opaque, can contain
    # hyphens and underscores, and can be up to 512 characters long.
    member memory_id : ::String, "memoryId", required: true

    # **Required.**
    # The memory type.
    member memory_type : (AWS::OpenSearchMemory::MemoryType | ::String), "memoryType", converter: AWS::OpenSearchMemory::Converters::MemoryType, required: true

    # **Required.**
    # Provenance for the memory: the owning actor and session, and when it
    # was created and last updated. Always present, with both timestamps.
    member system_metadata : AWS::OpenSearchMemory::SystemMetadata, "systemMetadata", required: true

    # The name of the strategy the memory belongs to, for example
    # `user-facts`: the strategy `memoryStrategies` selects on in
    # `ListMemories`. Absent when the memory's strategy is no longer
    # declared on the space, for example right after the strategy is
    # deleted.
    member strategy_name : ::String, "strategyName"

    # The memory's metadata tags. All values are strings.
    member metadata : ::Hash(::String, ::String), "metadata"

    define_shape_methods
  end

  # A `SearchMemories` result: a matching memory and its relevance score.
  class MemorySearchSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The memory's ID, assigned by the service. Always present.
    member memory_id : ::String, "memoryId", required: true

    # The memory type of the result.
    member memory_type : (AWS::OpenSearchMemory::MemoryType | ::String), "memoryType", converter: AWS::OpenSearchMemory::Converters::MemoryType

    # The name of the strategy the memory belongs to, for example
    # `user-facts`: the strategy `memoryStrategies` selects on in
    # `SearchMemories`. Absent when the memory's strategy is no longer
    # declared on the space, for example right after the strategy is
    # deleted.
    member strategy_name : ::String, "strategyName"

    # The memory text.
    member content : ::String, "content"

    # The relevance score of the result. A higher score is more relevant.
    # Scores aren't normalized to a fixed range and can be greater than 1,
    # so use them only to order results.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    # Provenance for the memory: the actor and session that own it, and when
    # it was created and last updated. It is the same block that
    # `ListMemories`, `GetMemory`, and `SearchEvents` return.
    #
    # In a query, filter or sort on the timestamps as
    # `system_metadata.created_at` and `system_metadata.updated_at`. Scope
    # by owner with the top-level `actorId`, not in the query. Searching
    # memories doesn't filter by session.
    #
    # Absent when the service has no provenance for the memory.
    member system_metadata : AWS::OpenSearchMemory::SystemMetadata, "systemMetadata"

    # The memory's metadata tags. All values are strings. In a query, filter
    # on a tag as `metadata.`.
    member metadata : ::Hash(::String, ::String), "metadata"

    # The IDs of the events the memory was derived from, without duplicates.
    # Use them with `GetEvent` or `BatchGetEvent`, or to search those
    # events' content with `SearchEvents` by filtering on `event_ids` in the
    # query. Absent for a memory created directly with `CreateMemory`. A
    # memory can be derived from several events. The service sets this
    # value.
    member source_event_ids : ::Array(::String), "sourceEventIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_id="
      @memory_id.inspect(io)
      io << ", memory_type="
      @memory_type.inspect(io)
      io << ", strategy_name="
      @strategy_name.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", score="
      @score.inspect(io)
      io << ", system_metadata="
      @system_metadata.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ", source_event_ids="
      @source_event_ids.inspect(io)
      io << ">"
    end
  end

  # The timestamp that `ListMemories` sorts by.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchMemory::MemorySortField, MemorySortField,
    {CreatedAt, "CREATED_AT", "Sort by `systemMetadata.createdAt`."},
    {UpdatedAt, "UPDATED_AT", "Sort by `systemMetadata.updatedAt`."},
  )

  # A memory strategy: how a space extracts one kind of memory from its
  # events.
  class MemoryStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of memory the strategy extracts.
    member type_ : (AWS::OpenSearchMemory::MemoryStrategyType | ::String), "type", converter: AWS::OpenSearchMemory::Converters::MemoryStrategyType, required: true

    # A name for the strategy, unique within the space. Omit it to have the
    # service generate one from the type, for example `semantic_1`. The name
    # must be 1 to 64 characters: letters, digits, periods, hyphens, and
    # underscores, starting with a letter or digit. A strategy's name can't
    # be changed, and the strategy's memories are stored under it: a
    # strategy added under a new name starts with no memories.
    member name : ::String, "name"

    # A description of the strategy.
    member description : ::String, "description"

    # Settings for the strategy. When you create a strategy, omit it to use
    # the defaults for the strategy's type.
    #
    # A `CUSTOM` strategy must set `extractionPrompt`.
    member configuration : AWS::OpenSearchMemory::MemoryStrategyConfiguration, "configuration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Settings for a memory strategy. The defaults described here apply when
  # you create a strategy. In `UpdateSpace`, a member you omit for a kept
  # strategy keeps its current value.
  class MemoryStrategyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Instructions that define what a `CUSTOM` strategy extracts, up to
    # 30,720 characters. Required for a `CUSTOM` strategy: `CreateSpace` and
    # `UpdateSpace` fail with `ValidationException` if a `CUSTOM` strategy
    # has none.
    #
    # Only `CUSTOM` strategies use it. `SEMANTIC` and `SUMMARY` strategies
    # always extract with the service's built-in instructions: the service
    # accepts and stores a prompt on them, and `GetSpace` returns it, but
    # extraction doesn't use it.
    member extraction_prompt : ::String, "extractionPrompt"

    # Extract once this many messages have accumulated, from 1 to 1000.
    # Lower values extract more often, in smaller batches. The default is
    # 12.
    #
    # Messages accumulate until the first of `extractEveryNMessages`,
    # `extractEveryNTokens`, and `idleTimeoutSeconds` is reached. The
    # service then extracts them together in one pass.
    member extract_every_n_messages : ::Int32, "extractEveryNMessages"

    # Extract once this many tokens of conversation have accumulated, from 1
    # to 80,000, however few messages that takes. Use it to bound how much
    # text one extraction call carries when message sizes vary widely. Omit
    # it to bound a batch only by `extractEveryNMessages`,
    # `idleTimeoutSeconds`, and the service's maximum batch size.
    member extract_every_n_tokens : ::Int32, "extractEveryNTokens"

    # Extract what has accumulated once the conversation has been idle for
    # this many seconds, from 1 to 86,400. The default is 60. This is what
    # extracts the end of a conversation that stops. Raise it when the
    # pauses in your conversations are longer than that, so that one
    # exchange isn't split across several extraction passes.
    member idle_timeout_seconds : ::Int32, "idleTimeoutSeconds"

    # How many of the strategy's stored memories that are most relevant to
    # the conversation to include in the extraction prompt, from 0 to 20, to
    # improve extraction and reduce duplicates. If you omit this or set it
    # to 0, the service uses its default (see `extractionSeedRecentN`). When
    # this and `extractionSeedRecentN` are both set, the two sets of
    # memories are combined without duplicates.
    member extraction_seed_top_k : ::Int32, "extractionSeedTopK"

    # How many of the strategy's most recent stored memories to include in
    # the extraction prompt, from 0 to 20. If you omit this or set it to 0,
    # the service uses its default: no seeding for most strategy types, and
    # the 10 most recent memories for a `SUMMARY` strategy when neither seed
    # setting is given. When this and `extractionSeedTopK` are both set, the
    # two sets of memories are combined without duplicates.
    member extraction_seed_recent_n : ::Int32, "extractionSeedRecentN"

    # Specifies whether the strategy consolidates memories. With
    # consolidation, each new memory is compared with similar stored
    # memories, and the service adds it, updates a stored memory, or skips
    # it, so duplicate or contradicting facts don't accumulate. Without it,
    # every extracted memory is stored as a new memory, which costs less and
    # keeps a full history.
    #
    # When omitted, the default depends on the strategy's type: on for
    # `SEMANTIC` and `SUMMARY`, off for `CUSTOM`.
    member consolidation_enabled : ::Bool, "consolidationEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " extraction_prompt="
      io << "[REDACTED]"
      io << ", extract_every_n_messages="
      @extract_every_n_messages.inspect(io)
      io << ", extract_every_n_tokens="
      @extract_every_n_tokens.inspect(io)
      io << ", idle_timeout_seconds="
      @idle_timeout_seconds.inspect(io)
      io << ", extraction_seed_top_k="
      @extraction_seed_top_k.inspect(io)
      io << ", extraction_seed_recent_n="
      @extraction_seed_recent_n.inspect(io)
      io << ", consolidation_enabled="
      @consolidation_enabled.inspect(io)
      io << ">"
    end
  end

  # The type of memory a strategy extracts.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchMemory::MemoryStrategyType, MemoryStrategyType,
    {Semantic, "SEMANTIC", "Facts extracted from conversations."},
    {Summary, "SUMMARY", "Summaries of conversations."},
    {Custom, "CUSTOM", "Memories extracted with the instructions in the strategy's\n`extractionPrompt`.\n\nRequires `extractionPrompt`."},
  )

  # The type of a memory. Matches the type of the memory strategy that
  # produced it.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchMemory::MemoryType, MemoryType,
    {Semantic, "SEMANTIC", "Facts extracted from conversations."},
    {Summary, "SUMMARY", "Summaries of conversations."},
    {Custom, "CUSTOM", "Memories extracted with a custom strategy's instructions."},
  )

  # A conversation turn.
  class Message
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The author of the turn.
    member role : (AWS::OpenSearchMemory::MessageRole | ::String), "role", converter: AWS::OpenSearchMemory::Converters::MessageRole, required: true

    # **Required.**
    # The content of the turn.
    member content : AWS::OpenSearchMemory::MessageContent, "content", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role="
      @role.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The content of a conversation turn.
  class MessageContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The text of the turn.
    member text : ::String, "text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The author of a turn.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchMemory::MessageRole, MessageRole,
    {User, "USER", "The end user."},
    {Assistant, "ASSISTANT", "The agent or model."},
    {System, "SYSTEM", "System instructions."},
  )

  # How an `UpdateMemory` request's `metadata` combines with the stored
  # metadata. The default is `REPLACE`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchMemory::MetadataMode, MetadataMode,
    {Replace, "REPLACE", "Replace the stored metadata with exactly the entries supplied, removing\nany key not present. The default."},
    {Merge, "MERGE", "Merges the supplied entries into the stored metadata. Keys that you don't\nsupply keep their values. An entry whose value is the empty string removes\nthat key."},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes which resource wasn't found.
    member message : ::String, "message"

    # The ID of the resource that wasn't found.
    member resource_id : ::String, "resourceId"

    # The type of the resource that wasn't found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The specified resource doesn't exist. Check the IDs in the request.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An object in Amazon S3.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The object's S3 URI, for example `s3://bucket/key`. The bucket must be
    # in the space's Region. You need `s3:GetObject` on the object, and
    # `kms:Decrypt` on its key if the object uses SSE-KMS. The event doesn't
    # store the object itself.
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  class SearchEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The space whose events to search. Use `actorId` and `sessionIds` to
    # narrow the search within it.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # **Required.**
    # The actor whose events to search (exact match). Required: every search
    # covers exactly one actor, and an event stored without an actor is
    # never returned. Narrow the search further with `sessionIds`, combined
    # by AND. This is the only way to filter by actor: a query that
    # references `system_metadata.actor_id` fails with `ValidationException`
    # (reason `nonFilterableField`).
    member actor_id : ::String, "actorId", required: true

    # Returns only events from one of these sessions (exact match). Combined
    # with `actorId` by AND. Omit for no session filter. An empty list fails
    # validation. An event stored without a session never matches a session
    # filter. This is the only way to filter by session: a query that
    # references `system_metadata.session_id` fails with
    # `ValidationException` (reason `nonFilterableField`).
    member session_ids : ::Array(::String), "sessionIds"

    # **Required.**
    # The query: a subset of the OpenSearch Query DSL (see `SearchQuery`),
    # validated by the same rules as on `SearchMemories`. Query event text
    # as `text` and embeddings as `vector`. A search covers both
    # conversation turns and chunks of documents submitted as a `blob`. You
    # can't use actor and session fields here. Use the top-level `actorId`
    # and `sessionIds`.
    #
    # To search only the content of particular events, filter on `event_ids`
    # with `term` or `terms`, for example with the `sourceEventIds` that a
    # `SearchMemories` result returns. A `terms` clause on `event_ids` can
    # list up to 10 event IDs. More IDs fail with `ValidationException`
    # (reason `queryBodyTooLarge`). You can use `event_ids` only in `term`,
    # `terms`, and `exists` queries.
    member query : ::AWS::Document, "query", required: true

    # The sort order (see `SearchSort`). Omit to return the most relevant
    # events first.
    member sort : ::AWS::Document, "sort"

    # The maximum number of events to return, from 1 to 100. The default is
    # 20.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", actor_id="
      @actor_id.inspect(io)
      io << ", session_ids="
      @session_ids.inspect(io)
      io << ", query="
      io << "[REDACTED]"
      io << ", sort="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class SearchEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The matching event chunks, in the order `sort` requests, or most
    # relevant first when it has none. Empty when nothing matches. Each
    # result is the matching chunk of an event. Call `GetEvent` for the
    # whole event.
    member events : ::Array(AWS::OpenSearchMemory::EventSearchSummary), "events", required: true

    # The token for the next set of results. Absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " events="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class SearchMemoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The space to search. Use `actorId` to narrow the search within it.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # The strategies to search, as a list of selectors. Each selector names
    # a memory type and, optionally, specific strategy names of that type. A
    # space can hold several strategies of the same type. A selector without
    # `memoryStrategyNames` searches every strategy of its type, and
    # omitting `memoryStrategies` searches every strategy in the space. A
    # name that is not a declared strategy of that type fails with
    # `ValidationException`.
    member memory_strategies : ::Array(AWS::OpenSearchMemory::StrategySelector), "memoryStrategies"

    # **Required.**
    # The actor whose memories to search (exact match). Required: every
    # search covers exactly one actor, and a memory stored without an actor
    # is never returned. This is the only way to filter by actor: a query
    # that references `system_metadata.actor_id` fails with
    # `ValidationException` (reason `nonFilterableField`).
    member actor_id : ::String, "actorId", required: true

    # **Required.**
    # The query: a subset of the OpenSearch Query DSL (see `SearchQuery`).
    # You can't use the actor and session fields `system_metadata.actor_id`
    # and `system_metadata.session_id` here. Use the top-level `actorId` to
    # filter by actor. Searching memories doesn't filter by session.
    member query : ::AWS::Document, "query", required: true

    # The sort order (see `SearchSort`). Omit to return the most relevant
    # memories first.
    member sort : ::AWS::Document, "sort"

    # The maximum number of memories to return, from 1 to 100. The default
    # is 20.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", memory_strategies="
      @memory_strategies.inspect(io)
      io << ", actor_id="
      @actor_id.inspect(io)
      io << ", query="
      io << "[REDACTED]"
      io << ", sort="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class SearchMemoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The matching memories, in the order `sort` requests, or most relevant
    # first when it has none. Empty when nothing matches.
    member memories : ::Array(AWS::OpenSearchMemory::MemorySearchSummary), "memories", required: true

    # The token for the next set of results. Absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memories="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes which quota the request would exceed.
    member message : ::String, "message"

    # The Service Quotas code of the quota that the request would exceed.
    # Not currently returned.
    member quota_code : ::String, "quotaCode"

    # The Service Quotas code of the service. Not currently returned.
    member service_code : ::String, "serviceCode"

    define_shape_methods
  end

  # The request would exceed a quota, such as the number of spaces in your
  # account or the number of strategies in a space.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Sort direction for time-ordered listings.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchMemory::SortOrder, SortOrder,
    {Asc, "ASC", "Oldest first."},
    {Desc, "DESC", "Most recent first."},
  )

  # The status of a space.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchMemory::SpaceStatus, SpaceStatus,
    {Creating, "CREATING", "The space is being created."},
    {Active, "ACTIVE", "The space is ready to use."},
    {Updating, "UPDATING", "A change to the space is being applied."},
    {Deleting, "DELETING", "The space is being deleted."},
    {Deleted, "DELETED", "Not returned: after a space is deleted, `GetSpace` returns\n`ResourceNotFoundException`."},
    {Failed, "FAILED", "Creating, updating, or deleting the space failed. `statusReason` says why.\nIf creating or updating the space failed, you can delete it. If an update\nfailed, you can also update it again. If deleting it failed, contact AWS\nSupport."},
  )

  # A summary of a space, as returned by `ListSpaces`.
  class SpaceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the space.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the space.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the space.
    member status : (AWS::OpenSearchMemory::SpaceStatus | ::String), "status", converter: AWS::OpenSearchMemory::Converters::SpaceStatus, required: true

    # **Required.**
    # When the space was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A memory type and, optionally, specific strategy names of that type. A
  # space can hold several strategies of the same type, so the type and its
  # names are given together.
  class StrategySelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The memory type to search or list.
    member memory_type : (AWS::OpenSearchMemory::MemoryType | ::String), "memoryType", converter: AWS::OpenSearchMemory::Converters::MemoryType, required: true

    # Specific strategy names of `memoryType`. Omit it to include every
    # strategy of that type.
    member memory_strategy_names : ::Array(::String), "memoryStrategyNames"

    define_shape_methods
  end

  # Structured content, as a JSON object.
  class StructuredDataPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The structured content.
    member source : AWS::OpenSearchMemory::StructuredDataSource::Type, "source", converter: AWS::OpenSearchMemory::StructuredDataSource, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The source of structured content. Set exactly one member. Currently, the
  # only member is `json`.
  module StructuredDataSource
    module Readers
      define_variant_readers(
        {as_json, Variants::Json, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The structured content, as a JSON object of at most 1 MiB when
      # serialized as UTF-8, nested at most 10 levels deep.
      class Json
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_json, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Json | Unknown

    define_variant_factories(
      {json, Json, ::AWS::Document},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "json" then Variants::Json.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StructuredDataSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StructuredDataSource",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Json then "json"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearchMemory::StructuredDataSource::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::OpenSearchMemory::StructuredDataSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearchMemory::StructuredDataSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearchMemory::StructuredDataSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearchMemory::StructuredDataSource.to_json(__v, json) } }
        end
      end
    end
  end

  # System-generated provenance for a memory or event: the owning actor and
  # session, and the creation and last-update timestamps. `SearchMemories`,
  # `SearchEvents`, `ListMemories`, and `GetMemory` return the same block.
  #
  # `ListMemories` and `GetMemory` always return `createdAt` and
  # `updatedAt`. The search operations return what is recorded and omit the
  # block when nothing is.
  #
  # In a query, the timestamps are `system_metadata.created_at` and
  # `system_metadata.updated_at`. Scope by owner with the top-level
  # parameters (`actorId` on the search operations, `actorIds` on
  # `ListMemories`) and `sessionIds` (`SearchEvents` and `ListMemories`).
  # The search operations reject actor and session fields inside the query
  # or sort.
  class SystemMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The owning actor. Absent when none was recorded.
    member actor_id : ::String, "actorId"

    # The owning session. Absent when none was recorded.
    member session_id : ::String, "sessionId"

    # When the record was created. Always present on `ListMemories` and
    # `GetMemory`. It can be absent from search results.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # When the record was last updated. Equals `createdAt` for a record that
    # has never been updated, and always for a `SearchEvents` result.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A tag: a key-value pair that you attach to a space.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the tag.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the space.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to add to the space.
    member tags : ::Array(AWS::OpenSearchMemory::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the throttling.
    member message : ::String, "message"

    # The number of seconds to wait before you retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The service throttled the request. Retry the request with exponential
  # backoff.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Conversation turns in the service's own format.
  class UnifiedConversational
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The conversation.
    member source : AWS::OpenSearchMemory::UnifiedConversationalSource::Type, "source", converter: AWS::OpenSearchMemory::UnifiedConversationalSource, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Conversation turns.
  class UnifiedConversationalObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The conversation turns, in order. The order matters for extraction.
    member messages : ::Array(AWS::OpenSearchMemory::Message), "messages", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The source of a conversation. Set exactly one member. Currently, the only
  # member is `object`.
  module UnifiedConversationalSource
    module Readers
      define_variant_readers(
        {as_object, Variants::Object_, AWS::OpenSearchMemory::UnifiedConversationalObject},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The conversation turns.
      class Object_
        getter value : AWS::OpenSearchMemory::UnifiedConversationalObject

        def initialize(@value : AWS::OpenSearchMemory::UnifiedConversationalObject)
        end

        include Readers
        override_variant_reader(as_object, AWS::OpenSearchMemory::UnifiedConversationalObject)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearchMemory::UnifiedConversationalObject.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Object_ | Unknown

    define_variant_factories(
      {object, Object_, AWS::OpenSearchMemory::UnifiedConversationalObject},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "object" then Variants::Object_.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UnifiedConversationalSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UnifiedConversationalSource",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Object_ then "object"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearchMemory::UnifiedConversationalSource::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::OpenSearchMemory::UnifiedConversationalSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearchMemory::UnifiedConversationalSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearchMemory::UnifiedConversationalSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearchMemory::UnifiedConversationalSource.to_json(__v, json) } }
        end
      end
    end
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the space.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The keys of the tags to remove from the space.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMemoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space that owns the memory, for example
    # `sp-02864597b164`.
    member space_id : ::String, "spaceId", required: true, nonblank: true

    # **Required.**
    # The ID of the memory to update.
    member memory_id : ::String, "memoryId", required: true

    # Replacement memory text. Supplying it re-embeds the memory. Omit to
    # leave the text unchanged.
    member content : ::String, "content"

    # The metadata tags to apply. By default this map replaces the stored
    # metadata, and any key not present is removed. Set `metadataMode` to
    # `MERGE` to keep the keys you don't supply. Limits apply to the
    # resulting metadata, not to the request. Keys that begin with `x-amz-`
    # and the key `documentS3Source` are reserved: a request that sets one
    # fails with `ValidationException`.
    #
    # A space can use at most 50 distinct metadata keys across all of its
    # events and memories. A request that would add a key beyond that fails
    # with `ValidationException`. Reuse an existing key instead.
    member metadata : ::Hash(::String, ::String), "metadata"

    # How `metadata` combines with what is stored. The default is `REPLACE`.
    member metadata_mode : (AWS::OpenSearchMemory::MetadataMode | ::String), "metadataMode", converter: AWS::OpenSearchMemory::Converters::MetadataMode

    # The ID of the actor that the memory must belong to. Omit it to skip
    # this check. If it doesn't match the stored memory, the call fails with
    # `ResourceNotFoundException`, as if the memory did not exist.
    member actor_id : ::String, "actorId"

    # The name of the strategy that the memory must belong to. Omit it to
    # skip this check. If it doesn't match the stored memory, the call fails
    # with `ResourceNotFoundException`, as if the memory did not exist.
    member strategy_name : ::String, "strategyName"

    define_shape_methods

    def context_params : ::AWS::OpenSearchMemory::Client::EndpointParams
      ::AWS::OpenSearchMemory::Client::EndpointParams.new(
        space_id: @space_id,
      )
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", memory_id="
      @memory_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", metadata="
      @metadata.inspect(io)
      io << ", metadata_mode="
      @metadata_mode.inspect(io)
      io << ", actor_id="
      @actor_id.inspect(io)
      io << ", strategy_name="
      @strategy_name.inspect(io)
      io << ">"
    end
  end

  class UpdateMemoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated memory, in the same shape that `GetMemory` returns.
    member memory : AWS::OpenSearchMemory::Memory, "memory", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space to update.
    member space_id : ::String, "spaceId", required: true

    # The complete new list of memory strategies. The service removes
    # strategies that aren't in the list from the space. Removing a strategy
    # stops extraction for it but doesn't delete its memories: they're kept,
    # until they expire if the space sets `memoryExpiryDays`, and they're
    # available again if you later add a strategy with the same `type` and
    # `name`. To delete them, use `DeleteMemory` before you remove the
    # strategy, or delete the space.
    #
    # To keep a strategy, include it with the same `type` and `name` that
    # `GetSpace` returns. For a kept strategy, any `configuration` member
    # you omit keeps its current value. It doesn't return to the default,
    # and you can't clear a member once it's set. Omit this field to leave
    # the strategies unchanged. The list must name at least one strategy.
    # You can't remove every strategy from a space with `UpdateSpace`.
    #
    # The serialized list can be at most 384 KiB.
    member memory_strategies : ::Array(AWS::OpenSearchMemory::MemoryStrategy), "memoryStrategies"

    # How many days the space keeps each event, from 1 to 365. Omit it to
    # leave the current value unchanged. Events already stored keep the
    # expiry they were written with.
    member event_expiry_days : ::Int32, "eventExpiryDays"

    # How many days the space keeps each memory, from 0 to 3650. 0 means
    # memories never expire. Omit it to leave the current value unchanged.
    # You can't clear the setting. To make memories written from then on
    # never expire, send 0. `GetSpace` then returns 0.
    #
    # A change applies to memories written after it. Memories already stored
    # keep the expiry they were written with. A memory the service rewrites
    # later, such as a summary it keeps up to date, takes the setting in
    # force at that rewrite. A change moves the space to `UPDATING`. Sending
    # the value that the space has stored doesn't.
    member memory_expiry_days : ::Int32, "memoryExpiryDays"

    # The model that extracts and consolidates memories for every strategy
    # in the space: `anthropic.claude-opus-5-5` or
    # `anthropic.claude-haiku-5-5`. Omit it to leave the current value
    # unchanged. Once set, it can't be cleared back to the service default.
    member extraction_model_id : ::String, "extractionModelId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", memory_strategies="
      io << "[REDACTED]"
      io << ", event_expiry_days="
      @event_expiry_days.inspect(io)
      io << ", memory_expiry_days="
      @memory_expiry_days.inspect(io)
      io << ", extraction_model_id="
      @extraction_model_id.inspect(io)
      io << ">"
    end
  end

  class UpdateSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The status of the space: `UPDATING` when the change has to be applied
    # to the space's strategies, retention, or extraction model. Otherwise,
    # the space's current status.
    member status : (AWS::OpenSearchMemory::SpaceStatus | ::String), "status", converter: AWS::OpenSearchMemory::Converters::SpaceStatus, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes why the request failed validation, such as
    # the field, key, or limit involved.
    member message : ::String, "message"

    # The reason that the request failed validation.
    member reason : (AWS::OpenSearchMemory::ValidationExceptionReason | ::String), "reason", converter: AWS::OpenSearchMemory::Converters::ValidationExceptionReason

    # The fields that failed validation, if any.
    member field_list : ::Array(AWS::OpenSearchMemory::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request isn't valid. The `reason`, `message`, and `fieldList`
  # members describe the problem. Fix the request, and then try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Information about a request field that failed validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name.
    member name : ::String, "name", required: true

    # **Required.**
    # A message that describes why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Possible reasons a request failed validation. New values can be added,
  # so treat an unknown value as a general validation failure.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchMemory::ValidationExceptionReason, ValidationExceptionReason,
    {DisallowedQueryType, "disallowedQueryType", "The query uses a query type that isn't supported."},
    {NonFilterableField, "nonFilterableField", "The query or sort uses a field that can't be used there, such as an actor\nor session field."},
    {UnknownField, "unknownField", "The query uses a field that doesn't exist."},
    {FieldIndexMismatch, "fieldIndexMismatch", "The field can't be used with this query type."},
    {QueryNestingTooDeep, "queryNestingTooDeep", "A `bool` query nests more than 5 levels deep, or OpenSearch rejects the\nquery for having too many clauses."},
    {UnboundedPattern, "unboundedPattern", "Reserved. The service doesn't currently return this reason."},
    {QueryBodyTooLarge, "queryBodyTooLarge", "The query exceeds a size or count limit: `query` and `sort` together are\nlarger than 64 KB, the query has more than 32 clauses, a value list has\nmore than 100 values, `function_score` has more than 3 decay functions,\nthe query uses more than one distinct neural `query_text`, or the response\nis too large."},
    {MalformedQueryBody, "malformedQueryBody", "The query or sort can't be parsed."},
    {InvalidNextToken, "invalidNextToken", "The pagination token is invalid or past the paging limit."},
    {FieldValidationFailed, "fieldValidationFailed", "A field failed validation."},
    {UnsupportedParameter, "unsupportedParameter", "The request uses a parameter that isn't supported."},
    {UnsupportedField, "unsupportedField", "Reserved. The service doesn't currently return this reason."},
    {Other, "other", "Another validation failure, such as an unusable customer managed AWS KMS\nkey."},
  )
end
