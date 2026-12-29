require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudTrailData
  # An event from a source outside of Amazon Web Services that you want
  # CloudTrail to log.
  class AuditEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The original event ID from the source event.
    member id : ::String, "id", required: true

    # **Required.**
    # The content of an audit event that comes from the event, such as
    # `userIdentity`, `userAgent`, and `eventSource`.
    member event_data : ::String, "eventData", required: true

    # A checksum is a base64-SHA256 algorithm that helps you verify that
    # CloudTrail receives the event that matches with the checksum.
    # Calculate the checksum by running a command like the following:
    #
    # `printf %s $eventdata | openssl dgst -binary -sha256 | base64`
    member event_data_checksum : ::String, "eventDataChecksum"

    define_shape_methods
  end

  # A response that includes successful and failed event results.
  class AuditEventResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The original event ID from the source event.
    member id : ::String, "id", required: true

    # **Required.**
    # The event ID assigned by CloudTrail.
    member event_id : ::String, "eventID", required: true

    define_shape_methods
  end

  struct ChannelInsufficientPermissionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The caller's account ID must be the same as the channel owner's account
  # ID.
  class ChannelInsufficientPermission < ServiceError
    json_error ChannelInsufficientPermissionPayload, message: message, message_key: "message"
  end

  struct ChannelNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The channel could not be found.
  class ChannelNotFound < ServiceError
    json_error ChannelNotFoundPayload, message: message, message_key: "message"
  end

  struct ChannelUnsupportedSchemaPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The schema type of the event is not supported.
  class ChannelUnsupportedSchema < ServiceError
    json_error ChannelUnsupportedSchemaPayload, message: message, message_key: "message"
  end

  struct DuplicatedAuditEventIdPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Two or more entries in the request have the same event ID.
  class DuplicatedAuditEventId < ServiceError
    json_error DuplicatedAuditEventIdPayload, message: message, message_key: "message"
  end

  struct InvalidChannelARNPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified channel ARN is not a valid channel ARN.
  class InvalidChannelARN < ServiceError
    json_error InvalidChannelARNPayload, message: message, message_key: "message"
  end

  class PutAuditEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The JSON payload of events that you want to ingest. You can also point
    # to the JSON event payload in a file.
    member audit_events : ::Array(AWS::CloudTrailData::AuditEvent), "auditEvents", required: true

    # **Required.**
    # The ARN or ID (the ARN suffix) of a channel.
    member channel_arn : ::String, "channelArn", ignore_serialize: true, required: true, http: {location: :query, wire: "channelArn"}

    # A unique identifier that is conditionally required when the channel's
    # resource policy includes an external ID. This value can be any string,
    # such as a passphrase or account number.
    member external_id : ::String, "externalId", ignore_serialize: true, http: {location: :query, wire: "externalId"}

    define_shape_methods
  end

  class PutAuditEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists events in the provided event payload that were successfully
    # ingested into CloudTrail.
    member successful : ::Array(AWS::CloudTrailData::AuditEventResultEntry), "successful", required: true

    # **Required.**
    # Lists events in the provided event payload that could not be ingested
    # into CloudTrail, and includes the error code and error message
    # returned for events that could not be ingested.
    member failed : ::Array(AWS::CloudTrailData::ResultErrorEntry), "failed", required: true

    define_shape_methods
  end

  # Includes the error code and error message for events that could not be
  # ingested by CloudTrail.
  class ResultErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The original event ID from the source event that could not be ingested
    # by CloudTrail.
    member id : ::String, "id", required: true

    # **Required.**
    # The error code for events that could not be ingested by CloudTrail.
    # Possible error codes include: `FieldTooLong`, `FieldNotFound`,
    # `InvalidChecksum`, `InvalidData`, `InvalidRecipient`,
    # `InvalidEventSource`, `AccountNotSubscribed`, `Throttling`, and
    # `InternalFailure`.
    member error_code : ::String, "errorCode", required: true

    # **Required.**
    # The message that describes the error for events that could not be
    # ingested by CloudTrail.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  struct UnsupportedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation requested is not supported in this region or account.
  class UnsupportedOperationException < ServiceError
    json_error UnsupportedOperationExceptionPayload, message: message, message_key: "message"
  end
end
