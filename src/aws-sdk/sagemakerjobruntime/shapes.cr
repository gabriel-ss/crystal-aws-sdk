require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SagemakerJobRuntime
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have permission to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  class CompleteRolloutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job ARN.
    member job_arn : ::String, "JobArn", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amzn-SageMaker-Job-Arn"}

    # **Required.**
    # The trajectory ID to mark as complete.
    member trajectory_id : ::String, "TrajectoryId", required: true

    # The target status for the trajectory. Defaults to READY if not
    # specified. Set to FAILED if the rollout encountered an error and the
    # trajectory should not be used for processing.
    member status : (AWS::SagemakerJobRuntime::CompletionStatus | ::String), "Status", converter: AWS::SagemakerJobRuntime::Converters::CompletionStatus

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CompleteRolloutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Allowed target statuses for the CompleteTrajectory operation.
  ::AWS::Core.define_aws_enum(::AWS::SagemakerJobRuntime::CompletionStatus, CompletionStatus,
    {Ready, "ready", "Trajectory completed successfully; sealed and eligible for reward\nsubmission."},
    {Failed, "failed", "Trajectory failed; terminal state, no further processing."},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalServiceErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal service error occurred. Retry the request.
  class InternalServiceError < ServiceError
    json_error InternalServiceErrorPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class SampleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job ARN that identifies which model session to route the inference
    # request to.
    member job_arn : ::String, "JobArn", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amzn-SageMaker-Job-Arn"}

    # **Required.**
    # The trajectory ID for grouping turns into a single rollout. Each turn
    # (prompt and response) is captured for later use.
    member trajectory_id : ::String, "TrajectoryId", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amzn-SageMaker-Trajectory-Id"}

    # **Required.**
    # The raw inference request body in OpenAI-compatible JSON format.
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_arn="
      @job_arn.inspect(io)
      io << ", trajectory_id="
      @trajectory_id.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SampleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The raw inference response body from the model.
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob, payload_required: true}

    # MIME type of the inference result.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ">"
    end
  end

  class SampleWithResponseStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job ARN that identifies which model session to route the inference
    # request to.
    member job_arn : ::String, "JobArn", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amzn-SageMaker-Job-Arn"}

    # **Required.**
    # The trajectory ID for grouping turns into a single rollout. Each turn
    # is captured for later use.
    member trajectory_id : ::String, "TrajectoryId", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amzn-SageMaker-Trajectory-Id"}

    # **Required.**
    # The raw inference request body in OpenAI-compatible JSON format.
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_arn="
      @job_arn.inspect(io)
      io << ", trajectory_id="
      @trajectory_id.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SampleWithResponseStreamResponse
    include ::JSON::Serializable

    # **Required.**
    # The streaming response body, delivered as a series of PayloadPart
    # events.
    @[::JSON::Field(key: "Body", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @body : ::IO? = nil
    define_field_accessors(body, ::IO)

    # MIME type of the streaming inference result.
    @[::JSON::Field(key: "ContentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    def initialize(
      @body : ::IO? = nil,
      @content_type : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.body = ::IO::Memory.new(response.body.to_slice.dup)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.body = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You have exceeded a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was throttled. Retry the request after a brief wait.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UpdateRewardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job ARN.
    member job_arn : ::String, "JobArn", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amzn-SageMaker-Job-Arn"}

    # **Required.**
    # The trajectory ID to update with reward values.
    member trajectory_id : ::String, "TrajectoryId", required: true

    # **Required.**
    # The list of reward values to assign to this trajectory. Provide one
    # reward value per turn in the trajectory.
    member rewards : ::Array(::Float64), "Rewards", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateRewardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request is not valid. Check the request syntax and parameters
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
