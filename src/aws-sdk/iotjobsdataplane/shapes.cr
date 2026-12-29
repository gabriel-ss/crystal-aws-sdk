require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IoTJobsDataPlane
  struct CertificateValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional information about the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The certificate is invalid.
  class CertificateValidationException < ServiceError
    json_error CertificateValidationExceptionPayload, message: message, message_key: "message"
  end

  # The list of values used to describe a specific command parameter.
  class CommandParameterValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An attribute of type String. For example:
    #
    # `"S": "Hello"`
    member s : ::String, "S"

    # An attribute of type Boolean. For example:
    #
    # `"BOOL": true`
    member b : ::Bool, "B"

    # An attribute of type Integer (Thirty-Two Bits).
    member i : ::Int32, "I"

    # An attribute of type Long.
    member l : ::Int64, "L"

    # An attribute of type Double (Sixty-Four Bits).
    member d : ::Float64, "D", converter: AWS::JSON::Float64Converter

    # An attribute of type Binary.
    member bin : ::Bytes, "BIN", converter: AWS::JSON::Base64Converter

    # An attribute of type Unsigned Long.
    member ul : ::String, "UL"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # A conflict occurred while performing the API request on the resource
    # ID.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # A conflict has occurred when performing the API request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class DescribeJobExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier assigned to this job when it was created.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The thing name associated with the device the job execution is running
    # on.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # Optional. Unless set to false, the response contains the job document.
    # The default is true.
    member include_job_document : ::Bool, "includeJobDocument", ignore_serialize: true, http: {location: :query, wire: "includeJobDocument"}

    # Optional. A number that identifies a particular job execution on a
    # particular device. If not specified, the latest job execution is
    # returned.
    member execution_number : ::Int64, "executionNumber", ignore_serialize: true, http: {location: :query, wire: "executionNumber"}

    define_shape_methods
  end

  class DescribeJobExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains data about a job execution.
    member execution : AWS::IoTJobsDataPlane::JobExecution, "execution"

    define_shape_methods
  end

  class GetPendingJobExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing that is executing the job.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    define_shape_methods
  end

  class GetPendingJobExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of JobExecutionSummary objects with status IN_PROGRESS.
    member in_progress_jobs : ::Array(AWS::IoTJobsDataPlane::JobExecutionSummary), "inProgressJobs"

    # A list of JobExecutionSummary objects with status QUEUED.
    member queued_jobs : ::Array(AWS::IoTJobsDataPlane::JobExecutionSummary), "queuedJobs"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred when performing the API request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The contents of the request were invalid.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidStateTransitionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An update attempted to change the job execution to a state that is
  # invalid because of the job execution's current state (for example, an
  # attempt to change a request in state SUCCESS to state IN_PROGRESS). In
  # this case, the body of the error message also contains the
  # executionState field.
  class InvalidStateTransitionException < ServiceError
    json_error InvalidStateTransitionExceptionPayload, message: message, message_key: "message"
  end

  # Contains data about a job execution.
  class JobExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId"

    # The name of the thing that is executing the job.
    member thing_name : ::String, "thingName"

    # The status of the job execution. Can be one of: "QUEUED",
    # "IN_PROGRESS", "FAILED", "SUCCESS", "CANCELED", "TIMED_OUT",
    # "REJECTED", or "REMOVED".
    member status : (AWS::IoTJobsDataPlane::JobExecutionStatus | ::String), "status", converter: AWS::IoTJobsDataPlane::Converters::JobExecutionStatus

    # A collection of name/value pairs that describe the status of the job
    # execution.
    #
    # The maximum length of the value in the name/value pair is 1,024
    # characters.
    member status_details : ::Hash(::String, ::String), "statusDetails"

    # The time, in seconds since the epoch, when the job execution was
    # enqueued.
    member queued_at : ::Int64, "queuedAt", default: 0_i64

    # The time, in seconds since the epoch, when the job execution was
    # started.
    member started_at : ::Int64, "startedAt"

    # The time, in seconds since the epoch, when the job execution was last
    # updated.
    member last_updated_at : ::Int64, "lastUpdatedAt", default: 0_i64

    # The estimated number of seconds that remain before the job execution
    # status will be changed to `TIMED_OUT`. The actual job execution
    # timeout can occur up to 60 seconds later than the estimated duration.
    member approximate_seconds_before_timed_out : ::Int64, "approximateSecondsBeforeTimedOut"

    # The version of the job execution. Job execution versions are
    # incremented each time they are updated by a device.
    member version_number : ::Int64, "versionNumber", default: 0_i64

    # A number that identifies a particular job execution on a particular
    # device. It can be used later in commands that return or update job
    # execution information.
    member execution_number : ::Int64, "executionNumber"

    # The content of the job document.
    member job_document : ::String, "jobDocument"

    define_shape_methods
  end

  # Contains data about the state of a job execution.
  class JobExecutionState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the job execution. Can be one of: "QUEUED",
    # "IN_PROGRESS", "FAILED", "SUCCESS", "CANCELED", "TIMED_OUT",
    # "REJECTED", or "REMOVED".
    member status : (AWS::IoTJobsDataPlane::JobExecutionStatus | ::String), "status", converter: AWS::IoTJobsDataPlane::Converters::JobExecutionStatus

    # A collection of name/value pairs that describe the status of the job
    # execution.
    #
    # The maximum length of the value in the name/value pair is 1,024
    # characters.
    member status_details : ::Hash(::String, ::String), "statusDetails"

    # The version of the job execution. Job execution versions are
    # incremented each time they are updated by a device.
    member version_number : ::Int64, "versionNumber", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTJobsDataPlane::JobExecutionStatus, JobExecutionStatus,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Rejected, "REJECTED", ""},
    {Removed, "REMOVED", ""},
    {Canceled, "CANCELED", ""},
  )

  # Contains a subset of information about a job execution.
  class JobExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId"

    # The time, in seconds since the epoch, when the job execution was
    # enqueued.
    member queued_at : ::Int64, "queuedAt", default: 0_i64

    # The time, in seconds since the epoch, when the job execution started.
    member started_at : ::Int64, "startedAt"

    # The time, in seconds since the epoch, when the job execution was last
    # updated.
    member last_updated_at : ::Int64, "lastUpdatedAt", default: 0_i64

    # The version of the job execution. Job execution versions are
    # incremented each time IoT Jobs receives an update from a device.
    member version_number : ::Int64, "versionNumber", default: 0_i64

    # A number that identifies a particular job execution on a particular
    # device.
    member execution_number : ::Int64, "executionNumber"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The service quota has been exceeded for this request.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The service is temporarily unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  class StartCommandExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Number (ARN) of the device where the command
    # execution is occurring.
    member target_arn : ::String, "targetArn", required: true

    # **Required.**
    # The Amazon Resource Number (ARN) of the command. For example,
    # `arn:aws:iot:::command/`
    member command_arn : ::String, "commandArn", required: true

    # A list of parameters that are required by the `StartCommandExecution`
    # API when performing the command on a device.
    member parameters : ::Hash(::String, AWS::IoTJobsDataPlane::CommandParameterValue), "parameters"

    # Specifies the amount of time in second the device has to finish the
    # command execution. A timer is started as soon as the command execution
    # is created. If the command execution status is not set to another
    # terminal state before the timer expires, it will automatically update
    # to `TIMED_OUT`.
    member execution_timeout_seconds : ::Int64, "executionTimeoutSeconds"

    # The client token is used to implement idempotency. It ensures that the
    # request completes no more than one time. If you retry a request with
    # the same token and the same parameters, the request will complete
    # successfully. However, if you retry the request using the same token
    # but different parameters, an HTTP 409 conflict occurs. If you omit
    # this value, Amazon Web Services SDKs will automatically generate a
    # unique client request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartCommandExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the command execution.
    member execution_id : ::String, "executionId"

    define_shape_methods
  end

  class StartNextPendingJobExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing associated with the device.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # A collection of name/value pairs that describe the status of the job
    # execution. If not specified, the statusDetails are unchanged.
    #
    # The maximum length of the value in the name/value pair is 1,024
    # characters.
    member status_details : ::Hash(::String, ::String), "statusDetails"

    # Specifies the amount of time this device has to finish execution of
    # this job. If the job execution status is not set to a terminal state
    # before this timer expires, or before the timer is reset (by calling
    # `UpdateJobExecution`, setting the status to `IN_PROGRESS`, and
    # specifying a new timeout value in field `stepTimeoutInMinutes`) the
    # job execution status will be automatically set to `TIMED_OUT`. Note
    # that setting the step timeout has no effect on the in progress timeout
    # that may have been specified when the job was created (`CreateJob`
    # using field `timeoutConfig`).
    #
    # Valid values for this parameter range from 1 to 10080 (1 minute to 7
    # days).
    member step_timeout_in_minutes : ::Int64, "stepTimeoutInMinutes"

    define_shape_methods
  end

  class StartNextPendingJobExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A JobExecution object.
    member execution : AWS::IoTJobsDataPlane::JobExecution, "execution"

    define_shape_methods
  end

  struct TerminalStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The job is in a terminal state.
  class TerminalStateException < ServiceError
    json_error TerminalStateExceptionPayload, message: message, message_key: "message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message associated with the exception.
    member message : ::String, "message"

    # The payload associated with the exception.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  # The rate exceeds the limit.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UpdateJobExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier assigned to this job when it was created.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The name of the thing associated with the device.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # **Required.**
    # The new status for the job execution (IN_PROGRESS, FAILED, SUCCESS, or
    # REJECTED). This must be specified on every update.
    member status : (AWS::IoTJobsDataPlane::JobExecutionStatus | ::String), "status", converter: AWS::IoTJobsDataPlane::Converters::JobExecutionStatus, required: true

    # Optional. A collection of name/value pairs that describe the status of
    # the job execution. If not specified, the statusDetails are unchanged.
    #
    # The maximum length of the value in the name/value pair is 1,024
    # characters.
    member status_details : ::Hash(::String, ::String), "statusDetails"

    # Specifies the amount of time this device has to finish execution of
    # this job. If the job execution status is not set to a terminal state
    # before this timer expires, or before the timer is reset (by again
    # calling `UpdateJobExecution`, setting the status to `IN_PROGRESS`, and
    # specifying a new timeout value in this field) the job execution status
    # will be automatically set to `TIMED_OUT`. Note that setting or
    # resetting the step timeout has no effect on the in progress timeout
    # that may have been specified when the job was created (`CreateJob`
    # using field `timeoutConfig`).
    #
    # Valid values for this parameter range from 1 to 10080 (1 minute to 7
    # days). A value of -1 is also valid and will cancel the current step
    # timer (created by an earlier use of `UpdateJobExecutionRequest`).
    member step_timeout_in_minutes : ::Int64, "stepTimeoutInMinutes"

    # Optional. The expected current version of the job execution. Each time
    # you update the job execution, its version is incremented. If the
    # version of the job execution stored in Jobs does not match, the update
    # is rejected with a VersionMismatch error, and an ErrorResponse that
    # contains the current job execution status data is returned. (This
    # makes it unnecessary to perform a separate DescribeJobExecution
    # request in order to obtain the job execution status data.)
    member expected_version : ::Int64, "expectedVersion"

    # Optional. When included and set to true, the response contains the
    # JobExecutionState data. The default is false.
    member include_job_execution_state : ::Bool, "includeJobExecutionState"

    # Optional. When set to true, the response contains the job document.
    # The default is false.
    member include_job_document : ::Bool, "includeJobDocument"

    # Optional. A number that identifies a particular job execution on a
    # particular device.
    member execution_number : ::Int64, "executionNumber"

    define_shape_methods
  end

  class UpdateJobExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A JobExecutionState object.
    member execution_state : AWS::IoTJobsDataPlane::JobExecutionState, "executionState"

    # The contents of the Job Documents.
    member job_document : ::String, "jobDocument"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A validation error occurred when performing the API request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
