require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Braket
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "braket", sdk_id: "Braket")
    end

    # Shows the tags associated with this resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Braket::ListTagsForResourceRequest, ::AWS::Braket::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServiceException, ResourceNotFoundException, ValidationException]

    # Add a tag to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::Braket::TagResourceRequest, ::AWS::Braket::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, ResourceNotFoundException, ValidationException]

    # Remove tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Braket::UntagResourceRequest, ::AWS::Braket::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServiceException, ResourceNotFoundException, ValidationException]

    # Retrieves the devices available in Amazon Braket.
    #
    # **Note:**
    #
    # For backwards compatibility with older versions of BraketSchemas,
    # OpenQASM information is omitted from GetDevice API calls. To get this
    # information the user-agent needs to present a recent version of the
    # BraketSchemas (1.8.0 or later). The Braket SDK automatically reports
    # this for you. If you do not see OpenQASM results in the GetDevice
    # response when using a Braket SDK, you may need to set
    # AWS_EXECUTION_ENV environment variable to configure user-agent. See
    # the code examples provided below for how to do this for the AWS CLI,
    # Boto3, and the Go, Java, and JavaScript/TypeScript SDKs.
    rest_operation get_device, "GetDevice", ::AWS::Braket::GetDeviceRequest, ::AWS::Braket::GetDeviceResponse, "GET", "/device/{deviceArn}", path_shape: "GetDeviceRequest",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Searches for devices using the specified filters.
    rest_operation search_devices, "SearchDevices", ::AWS::Braket::SearchDevicesRequest, ::AWS::Braket::SearchDevicesResponse, "POST", "/devices",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ThrottlingException, ValidationException]

    # Creates an Amazon Braket hybrid job.
    rest_operation create_job, "CreateJob", ::AWS::Braket::CreateJobRequest, ::AWS::Braket::CreateJobResponse, "POST", "/job",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DeviceOfflineException, DeviceRetiredException, InternalServiceException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves the specified Amazon Braket hybrid job.
    rest_operation get_job, "GetJob", ::AWS::Braket::GetJobRequest, ::AWS::Braket::GetJobResponse, "GET", "/job/{jobArn}", path_shape: "GetJobRequest",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Cancels an Amazon Braket hybrid job.
    rest_operation cancel_job, "CancelJob", ::AWS::Braket::CancelJobRequest, ::AWS::Braket::CancelJobResponse, "PUT", "/job/{jobArn}/cancel", path_shape: "CancelJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Searches for Amazon Braket hybrid jobs that match the specified filter
    # values.
    rest_operation search_jobs, "SearchJobs", ::AWS::Braket::SearchJobsRequest, ::AWS::Braket::SearchJobsResponse, "POST", "/jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ThrottlingException, ValidationException]

    # Creates a quantum task.
    rest_operation create_quantum_task, "CreateQuantumTask", ::AWS::Braket::CreateQuantumTaskRequest, ::AWS::Braket::CreateQuantumTaskResponse, "POST", "/quantum-task",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DeviceOfflineException, DeviceRetiredException, InternalServiceException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves the specified quantum task.
    rest_operation get_quantum_task, "GetQuantumTask", ::AWS::Braket::GetQuantumTaskRequest, ::AWS::Braket::GetQuantumTaskResponse, "GET", "/quantum-task/{quantumTaskArn}", path_shape: "GetQuantumTaskRequest",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Cancels the specified task.
    rest_operation cancel_quantum_task, "CancelQuantumTask", ::AWS::Braket::CancelQuantumTaskRequest, ::AWS::Braket::CancelQuantumTaskResponse, "PUT", "/quantum-task/{quantumTaskArn}/cancel", path_shape: "CancelQuantumTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Searches for tasks that match the specified filter values.
    rest_operation search_quantum_tasks, "SearchQuantumTasks", ::AWS::Braket::SearchQuantumTasksRequest, ::AWS::Braket::SearchQuantumTasksResponse, "POST", "/quantum-tasks",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ThrottlingException, ValidationException]

    # Creates a spending limit for a specified quantum device. Spending
    # limits help you control costs by setting maximum amounts that can be
    # spent on quantum computing tasks within a specified time period.
    # Simulators do not support spending limits.
    rest_operation create_spending_limit, "CreateSpendingLimit", ::AWS::Braket::CreateSpendingLimitRequest, ::AWS::Braket::CreateSpendingLimitResponse, "POST", "/spending-limit",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DeviceRetiredException, InternalServiceException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates an existing spending limit. You can modify the spending amount
    # or time period. Changes take effect immediately.
    rest_operation update_spending_limit, "UpdateSpendingLimit", ::AWS::Braket::UpdateSpendingLimitRequest, ::AWS::Braket::UpdateSpendingLimitResponse, "PATCH", "/spending-limit/{spendingLimitArn}/update", path_shape: "UpdateSpendingLimitRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an existing spending limit. This operation permanently removes
    # the spending limit and cannot be undone. After deletion, the
    # associated device becomes unrestricted for spending.
    rest_operation delete_spending_limit, "DeleteSpendingLimit", ::AWS::Braket::DeleteSpendingLimitRequest, ::AWS::Braket::DeleteSpendingLimitResponse, "DELETE", "/spending-limit/{spendingLimitArn}/delete", path_shape: "DeleteSpendingLimitRequest",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Searches and lists spending limits based on specified filters. This
    # operation supports pagination and allows filtering by various criteria
    # to find specific spending limits. We recommend using pagination to
    # ensure that the operation returns quickly and successfully.
    rest_operation search_spending_limits, "SearchSpendingLimits", ::AWS::Braket::SearchSpendingLimitsRequest, ::AWS::Braket::SearchSpendingLimitsResponse, "POST", "/spending-limits",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ThrottlingException, ValidationException]

    def search_devices_pages(input : SearchDevicesRequest) : ::Iterator(SearchDevicesResponse)
      Paginators::SearchDevices.new(self, input)
    end

    define_kwargs_overload(:search_devices_pages, SearchDevicesRequest, ::Iterator(SearchDevicesResponse))

    def search_devices_each_item(input : SearchDevicesRequest) : ::Iterator(DeviceSummary)
      search_devices_pages(input).flat_map do |page|
        page.devices || ::Array(DeviceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_devices_each_item, SearchDevicesRequest, ::Iterator(DeviceSummary))

    def search_jobs_pages(input : SearchJobsRequest) : ::Iterator(SearchJobsResponse)
      Paginators::SearchJobs.new(self, input)
    end

    define_kwargs_overload(:search_jobs_pages, SearchJobsRequest, ::Iterator(SearchJobsResponse))

    def search_jobs_each_item(input : SearchJobsRequest) : ::Iterator(JobSummary)
      search_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(JobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_jobs_each_item, SearchJobsRequest, ::Iterator(JobSummary))

    def search_quantum_tasks_pages(input : SearchQuantumTasksRequest) : ::Iterator(SearchQuantumTasksResponse)
      Paginators::SearchQuantumTasks.new(self, input)
    end

    define_kwargs_overload(:search_quantum_tasks_pages, SearchQuantumTasksRequest, ::Iterator(SearchQuantumTasksResponse))

    def search_quantum_tasks_each_item(input : SearchQuantumTasksRequest) : ::Iterator(QuantumTaskSummary)
      search_quantum_tasks_pages(input).flat_map do |page|
        page.quantum_tasks || ::Array(QuantumTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_quantum_tasks_each_item, SearchQuantumTasksRequest, ::Iterator(QuantumTaskSummary))

    def search_spending_limits_pages(input : SearchSpendingLimitsRequest) : ::Iterator(SearchSpendingLimitsResponse)
      Paginators::SearchSpendingLimits.new(self, input)
    end

    define_kwargs_overload(:search_spending_limits_pages, SearchSpendingLimitsRequest, ::Iterator(SearchSpendingLimitsResponse))

    def search_spending_limits_each_item(input : SearchSpendingLimitsRequest) : ::Iterator(SpendingLimitSummary)
      search_spending_limits_pages(input).flat_map do |page|
        page.spending_limits || ::Array(SpendingLimitSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_spending_limits_each_item, SearchSpendingLimitsRequest, ::Iterator(SpendingLimitSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_device, input: GetDeviceRequest, output: GetDeviceResponse, kind: :request},
      {name: :search_devices, input: SearchDevicesRequest, output: SearchDevicesResponse, kind: :request},
      {name: :create_job, input: CreateJobRequest, output: CreateJobResponse, kind: :request},
      {name: :get_job, input: GetJobRequest, output: GetJobResponse, kind: :request},
      {name: :cancel_job, input: CancelJobRequest, output: CancelJobResponse, kind: :request},
      {name: :search_jobs, input: SearchJobsRequest, output: SearchJobsResponse, kind: :request},
      {name: :create_quantum_task, input: CreateQuantumTaskRequest, output: CreateQuantumTaskResponse, kind: :request},
      {name: :get_quantum_task, input: GetQuantumTaskRequest, output: GetQuantumTaskResponse, kind: :request},
      {name: :cancel_quantum_task, input: CancelQuantumTaskRequest, output: CancelQuantumTaskResponse, kind: :request},
      {name: :search_quantum_tasks, input: SearchQuantumTasksRequest, output: SearchQuantumTasksResponse, kind: :request},
      {name: :create_spending_limit, input: CreateSpendingLimitRequest, output: CreateSpendingLimitResponse, kind: :request},
      {name: :update_spending_limit, input: UpdateSpendingLimitRequest, output: UpdateSpendingLimitResponse, kind: :request},
      {name: :delete_spending_limit, input: DeleteSpendingLimitRequest, output: DeleteSpendingLimitResponse, kind: :request},
      {name: :search_spending_limits, input: SearchSpendingLimitsRequest, output: SearchSpendingLimitsResponse, kind: :request},
    }
  end
end
