require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::WorkMailMessageFlow
  class GetRawMessageContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the email message to retrieve.
    member message_id : ::String, "messageId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageId"}

    define_shape_methods
  end

  class GetRawMessageContentResponse
    include ::JSON::Serializable

    # **Required.**
    # The raw content of the email message, in MIME format.
    @[::JSON::Field(key: "messageContent", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @message_content : ::IO? = nil
    define_field_accessors(message_content, ::IO)

    def initialize(
      @message_content : ::IO? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.message_content = ::IO::Memory.new(response.body.to_slice.dup)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.message_content = __body_io
      result
    end
  end

  struct InvalidContentLocationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # WorkMail could not access the updated email content. Possible reasons:
  #
  # - You made the request in a region other than your S3 bucket region.
  # - The [S3 bucket
  #   owner](https://docs.aws.amazon.com/AmazonS3/latest/dev/bucket-owner-condition.html)
  #   is not the same as the calling AWS account.
  # - You have an incomplete or missing S3 bucket policy. For more
  #   information about policies, see [Updating message content with AWS
  #   Lambda](https://docs.aws.amazon.com/workmail/latest/adminguide/update-with-lambda.html)
  #   in the *WorkMail Administrator Guide*.
  class InvalidContentLocation < ServiceError
    json_error InvalidContentLocationPayload, message: message, message_key: "message"
  end

  struct MessageFrozenPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested email is not eligible for update. This is usually the case
  # for a redirected email.
  class MessageFrozen < ServiceError
    json_error MessageFrozenPayload, message: message, message_key: "message"
  end

  struct MessageRejectedPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested email could not be updated due to an error in the MIME
  # content. Check the error message for more information about what caused
  # the error.
  class MessageRejected < ServiceError
    json_error MessageRejectedPayload, message: message, message_key: "message"
  end

  class PutRawMessageContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the email message being updated.
    member message_id : ::String, "messageId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageId"}

    # **Required.**
    # Describes the raw message content of the updated email message.
    member content : AWS::WorkMailMessageFlow::RawMessageContent, "content", required: true

    define_shape_methods
  end

  class PutRawMessageContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Provides the MIME content of the updated email message as an S3 object.
  # All MIME content must meet the following criteria:
  #
  # - Each part of a multipart MIME message must be formatted properly.
  # - Attachments must be of a content type that Amazon SES supports. For
  #   more information, see [Unsupported Attachment
  #   Types](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/mime-types-appendix.html).
  # - If any of the MIME parts in a message contain content that is outside
  #   of the 7-bit ASCII character range, we recommend encoding that
  #   content.
  # - Per [RFC 5321](https://tools.ietf.org/html/rfc5321#section-4.5.3.1.6),
  #   the maximum length of each line of text, including the , must not
  #   exceed 1,000 characters.
  # - The message must contain all the required header fields. Check the
  #   returned error message for more information.
  # - The value of immutable headers must remain unchanged. Check the
  #   returned error message for more information.
  # - Certain unique headers can only appear once. Check the returned error
  #   message for more information.
  class RawMessageContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 reference of an email message.
    member s3_reference : AWS::WorkMailMessageFlow::S3Reference, "s3Reference", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested email message is not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Amazon S3 object representing the updated message content, in MIME
  # format.
  #
  # **Note:**
  #
  # The region for the S3 bucket containing the S3 object must match the
  # region used for WorkMail operations. Also, for WorkMail to process an S3
  # object, it must have permission to access that object. For more
  # information, see [Updating message content with AWS
  # Lambda](https://docs.aws.amazon.com/workmail/latest/adminguide/update-with-lambda.html).
  class S3Reference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 bucket name.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The S3 key object name.
    member key : ::String, "key", required: true

    # If you enable versioning for the bucket, you can specify the object
    # version.
    member object_version : ::String, "objectVersion"

    define_shape_methods
  end
end
