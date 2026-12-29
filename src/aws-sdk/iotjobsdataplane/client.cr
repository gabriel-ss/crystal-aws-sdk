require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IoTJobsDataPlane
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("data.jobs.iot", config, signing_name: "iot-jobs-data", sdk_id: "IoT Jobs Data Plane")
    end

    # Gets details of a job execution.
    #
    # Requires permission to access the
    # [DescribeJobExecution](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation describe_job_execution, "DescribeJobExecution", ::AWS::IoTJobsDataPlane::DescribeJobExecutionRequest, ::AWS::IoTJobsDataPlane::DescribeJobExecutionResponse, "GET", "/things/{thingName}/jobs/{jobId}", path_shape: "DescribeJobExecutionRequest",
      errors: [CertificateValidationException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, TerminalStateException, ThrottlingException]

    # Gets the list of all jobs for a thing that are not in a terminal
    # status.
    #
    # Requires permission to access the
    # [GetPendingJobExecutions](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation get_pending_job_executions, "GetPendingJobExecutions", ::AWS::IoTJobsDataPlane::GetPendingJobExecutionsRequest, ::AWS::IoTJobsDataPlane::GetPendingJobExecutionsResponse, "GET", "/things/{thingName}/jobs", path_shape: "GetPendingJobExecutionsRequest",
      errors: [CertificateValidationException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Using the command created with the `CreateCommand` API, start a
    # command execution on a specific device.
    rest_operation start_command_execution, "StartCommandExecution", ::AWS::IoTJobsDataPlane::StartCommandExecutionRequest, ::AWS::IoTJobsDataPlane::StartCommandExecutionResponse, "POST", "/command-executions",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets and starts the next pending (status IN_PROGRESS or QUEUED) job
    # execution for a thing.
    #
    # Requires permission to access the
    # [StartNextPendingJobExecution](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    rest_operation start_next_pending_job_execution, "StartNextPendingJobExecution", ::AWS::IoTJobsDataPlane::StartNextPendingJobExecutionRequest, ::AWS::IoTJobsDataPlane::StartNextPendingJobExecutionResponse, "PUT", "/things/{thingName}/jobs/$next", path_shape: "StartNextPendingJobExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [CertificateValidationException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Updates the status of a job execution.
    #
    # Requires permission to access the
    # [UpdateJobExecution](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiotjobsdataplane.html)
    # action.
    rest_operation update_job_execution, "UpdateJobExecution", ::AWS::IoTJobsDataPlane::UpdateJobExecutionRequest, ::AWS::IoTJobsDataPlane::UpdateJobExecutionResponse, "POST", "/things/{thingName}/jobs/{jobId}", path_shape: "UpdateJobExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [CertificateValidationException, InvalidRequestException, InvalidStateTransitionException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    OPERATIONS = {
      {name: :describe_job_execution, input: DescribeJobExecutionRequest, output: DescribeJobExecutionResponse, kind: :request},
      {name: :get_pending_job_executions, input: GetPendingJobExecutionsRequest, output: GetPendingJobExecutionsResponse, kind: :request},
      {name: :start_command_execution, input: StartCommandExecutionRequest, output: StartCommandExecutionResponse, kind: :request},
      {name: :start_next_pending_job_execution, input: StartNextPendingJobExecutionRequest, output: StartNextPendingJobExecutionResponse, kind: :request},
      {name: :update_job_execution, input: UpdateJobExecutionRequest, output: UpdateJobExecutionResponse, kind: :request},
    }
  end
end
