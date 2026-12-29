require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::KinesisVideoMedia
  struct ClientLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Kinesis Video Streams has throttled the request because you have
  # exceeded the limit of allowed client calls. Try making the call later.
  class ClientLimitExceededException < ServiceError
    json_error ClientLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ConnectionLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Kinesis Video Streams has throttled the request because you have
  # exceeded the limit of allowed client connections.
  class ConnectionLimitExceededException < ServiceError
    json_error ConnectionLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class GetMediaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Kinesis video stream name from where you want to get the media
    # content. If you don't specify the `streamName`, you must specify the
    # `streamARN`.
    member stream_name : ::String, "StreamName"

    # The ARN of the stream from where you want to get the media content. If
    # you don't specify the `streamARN`, you must specify the `streamName`.
    member stream_arn : ::String, "StreamARN"

    # **Required.**
    # Identifies the starting chunk to get from the specified stream.
    member start_selector : AWS::KinesisVideoMedia::StartSelector, "StartSelector", required: true

    define_shape_methods
  end

  class GetMediaResponse
    include ::JSON::Serializable

    # The content type of the requested media.
    @[::JSON::Field(key: "ContentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # The payload Kinesis Video Streams returns is a sequence of chunks from
    # the specified stream. For information about the chunks, see . The
    # chunks that Kinesis Video Streams returns in the `GetMedia` call also
    # include the following additional Matroska (MKV) tags:
    #
    # - AWS_KINESISVIDEO_CONTINUATION_TOKEN (UTF-8 string) - In the event
    #   your `GetMedia` call terminates, you can use this continuation token
    #   in your next request to get the next chunk where the last request
    #   terminated.
    # - AWS_KINESISVIDEO_MILLIS_BEHIND_NOW (UTF-8 string) - Client
    #   applications can use this tag value to determine how far behind the
    #   chunk returned in the response is from the latest chunk on the
    #   stream.
    # - AWS_KINESISVIDEO_FRAGMENT_NUMBER - Fragment number returned in the
    #   chunk.
    # - AWS_KINESISVIDEO_SERVER_TIMESTAMP - Server timestamp of the
    #   fragment.
    # - AWS_KINESISVIDEO_PRODUCER_TIMESTAMP - Producer timestamp of the
    #   fragment.
    #
    # The following tags will be present if an error occurs:
    #
    # - AWS_KINESISVIDEO_ERROR_CODE - String description of an error that
    #   caused GetMedia to stop.
    # - AWS_KINESISVIDEO_ERROR_ID: Integer code of the error.
    #
    # The error codes are as follows:
    #
    # - 3002 - Error writing to the stream
    # - 4000 - Requested fragment is not found
    # - 4500 - Access denied for the stream's KMS key
    # - 4501 - Stream's KMS key is disabled
    # - 4502 - Validation error on the stream's KMS key
    # - 4503 - KMS key specified in the stream is unavailable
    # - 4504 - Invalid usage of the KMS key specified in the stream
    # - 4505 - Invalid state of the KMS key specified in the stream
    # - 4506 - Unable to find the KMS key specified in the stream
    # - 5000 - Internal error
    @[::JSON::Field(key: "Payload", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @payload : ::IO? = nil
    define_field_accessors(payload, ::IO)

    def initialize(
      @content_type : ::String? = nil,
      @payload : ::IO? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.payload = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.payload = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result
    end
  end

  struct InvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The value for this input parameter is invalid.
  class InvalidArgumentException < ServiceError
    json_error InvalidArgumentExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidEndpointExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Status Code: 400, Caller used wrong endpoint to write data to a stream.
  # On receiving such an exception, the user must call `GetDataEndpoint`
  # with `AccessMode` set to "READ" and use the endpoint Kinesis Video
  # returns in the next `GetMedia` call.
  class InvalidEndpointException < ServiceError
    json_error InvalidEndpointExceptionPayload, message: message, message_key: "Message"
  end

  struct NotAuthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Status Code: 403, The caller is not authorized to perform an operation
  # on the given stream, or the token has expired.
  class NotAuthorizedException < ServiceError
    json_error NotAuthorizedExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Status Code: 404, The stream with the given name does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Identifies the chunk on the Kinesis video stream where you want the
  # `GetMedia` API to start returning media data. You have the following
  # options to identify the starting chunk:
  #
  # - Choose the latest (or oldest) chunk.
  # - Identify a specific chunk. You can identify a specific chunk either by
  #   providing a fragment number or timestamp (server or producer).
  # - Each chunk's metadata includes a continuation token as a Matroska
  #   (MKV) tag (`AWS_KINESISVIDEO_CONTINUATION_TOKEN`). If your previous
  #   `GetMedia` request terminated, you can use this tag value in your next
  #   `GetMedia` request. The API then starts returning chunks starting
  #   where the last API ended.
  class StartSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies the fragment on the Kinesis video stream where you want to
    # start getting the data from.
    #
    # - NOW - Start with the latest chunk on the stream.
    # - EARLIEST - Start with earliest available chunk on the stream.
    # - FRAGMENT_NUMBER - Start with the chunk after a specific fragment.
    #   You must also specify the `AfterFragmentNumber` parameter.
    # - PRODUCER_TIMESTAMP or SERVER_TIMESTAMP - Start with the chunk
    #   containing a fragment with the specified producer or server
    #   timestamp. You specify the timestamp by adding `StartTimestamp`.
    # - CONTINUATION_TOKEN - Read using the specified continuation token.
    #
    # **Note:**
    #
    # If you choose the NOW, EARLIEST, or CONTINUATION_TOKEN as the
    # `startSelectorType`, you don't provide any additional information in
    # the `startSelector`.
    member start_selector_type : (AWS::KinesisVideoMedia::StartSelectorType | ::String), "StartSelectorType", converter: AWS::KinesisVideoMedia::Converters::StartSelectorType, required: true

    # Specifies the fragment number from where you want the `GetMedia` API
    # to start returning the fragments.
    member after_fragment_number : ::String, "AfterFragmentNumber"

    # A timestamp value. This value is required if you choose the
    # PRODUCER_TIMESTAMP or the SERVER_TIMESTAMP as the `startSelectorType`.
    # The `GetMedia` API then starts with the chunk containing the fragment
    # that has the specified timestamp.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Continuation token that Kinesis Video Streams returned in the previous
    # `GetMedia` response. The `GetMedia` API then starts with the chunk
    # identified by the continuation token.
    member continuation_token : ::String, "ContinuationToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoMedia::StartSelectorType, StartSelectorType,
    {FragmentNumber, "FRAGMENT_NUMBER", ""},
    {ServerTimestamp, "SERVER_TIMESTAMP", ""},
    {ProducerTimestamp, "PRODUCER_TIMESTAMP", ""},
    {Now, "NOW", ""},
    {Earliest, "EARLIEST", ""},
    {ContinuationToken, "CONTINUATION_TOKEN", ""},
  )
end
