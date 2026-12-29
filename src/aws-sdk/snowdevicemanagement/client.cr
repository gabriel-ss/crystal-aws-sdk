require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SnowDeviceManagement
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "snow-device-management", sdk_id: "Snow Device Management")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DESCRIBEDEVICE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEDEVICE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEVICES                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDEVICES                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEDEVICEEC2INSTANCES  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEDEVICEEC2INSTANCES = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEVICERESOURCES         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDEVICERESOURCES        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETASK                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATETASK                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBETASK                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBETASK               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTASKS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTASKS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELTASK                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELTASK                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEEXECUTION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEEXECUTION          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEXECUTIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTEXECUTIONS             = ::Set(::String){"ThrottlingException"}
    # Returns a list of tags for a managed device or task.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SnowDeviceManagement::ListTagsForResourceRequest, ::AWS::SnowDeviceManagement::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Adds or replaces tags on a device or task.
    rest_operation tag_resource, "TagResource", ::AWS::SnowDeviceManagement::TagResourceRequest, nil, "POST", "/tags/{resourceArn}", return_type: Nil, path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes a tag from a device or task.
    rest_operation untag_resource, "UntagResource", ::AWS::SnowDeviceManagement::UntagResourceRequest, nil, "DELETE", "/tags/{resourceArn}", return_type: Nil, path_shape: "UntagResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Checks device-specific information, such as the device type, software
    # version, IP addresses, and lock status.
    rest_operation describe_device, "DescribeDevice", ::AWS::SnowDeviceManagement::DescribeDeviceRequest, ::AWS::SnowDeviceManagement::DescribeDeviceResponse, "POST", "/managed-device/{managedDeviceId}/describe", path_shape: "DescribeDeviceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEDEVICE, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEDEVICE}

    # Returns a list of all devices on your Amazon Web Services account that
    # have Amazon Web Services Snow Device Management enabled in the Amazon
    # Web Services Region where the command is run.
    rest_operation list_devices, "ListDevices", ::AWS::SnowDeviceManagement::ListDevicesRequest, ::AWS::SnowDeviceManagement::ListDevicesResponse, "GET", "/managed-devices",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDEVICES, throttling_error_codes: THROTTLING_ERRORS_LISTDEVICES}

    # Checks the current state of the Amazon EC2 instances. The output is
    # similar to `describeDevice`, but the results are sourced from the
    # device cache in the Amazon Web Services Cloud and include a subset of
    # the available fields.
    rest_operation describe_device_ec2_instances, "DescribeDeviceEc2Instances", ::AWS::SnowDeviceManagement::DescribeDeviceEc2Request, ::AWS::SnowDeviceManagement::DescribeDeviceEc2Response, "POST", "/managed-device/{managedDeviceId}/resources/ec2/describe", path_shape: "DescribeDeviceEc2Input",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEDEVICEEC2INSTANCES, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEDEVICEEC2INSTANCES}

    # Returns a list of the Amazon Web Services resources available for a
    # device. Currently, Amazon EC2 instances are the only supported
    # resource type.
    rest_operation list_device_resources, "ListDeviceResources", ::AWS::SnowDeviceManagement::ListDeviceResourcesRequest, ::AWS::SnowDeviceManagement::ListDeviceResourcesResponse, "GET", "/managed-device/{managedDeviceId}/resources", path_shape: "ListDeviceResourcesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDEVICERESOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTDEVICERESOURCES}

    # Instructs one or more devices to start a task, such as unlocking or
    # rebooting.
    rest_operation create_task, "CreateTask", ::AWS::SnowDeviceManagement::CreateTaskRequest, ::AWS::SnowDeviceManagement::CreateTaskResponse, "POST", "/task",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETASK, throttling_error_codes: THROTTLING_ERRORS_CREATETASK},
      idempotency_token: true

    # Checks the metadata for a given task on a device.
    rest_operation describe_task, "DescribeTask", ::AWS::SnowDeviceManagement::DescribeTaskRequest, ::AWS::SnowDeviceManagement::DescribeTaskResponse, "POST", "/task/{taskId}", path_shape: "DescribeTaskInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBETASK, throttling_error_codes: THROTTLING_ERRORS_DESCRIBETASK}

    # Returns a list of tasks that can be filtered by state.
    rest_operation list_tasks, "ListTasks", ::AWS::SnowDeviceManagement::ListTasksRequest, ::AWS::SnowDeviceManagement::ListTasksResponse, "GET", "/tasks",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTASKS, throttling_error_codes: THROTTLING_ERRORS_LISTTASKS}

    # Sends a cancel request for a specified task. You can cancel a task
    # only if it's still in a `QUEUED` state. Tasks that are already running
    # can't be cancelled.
    #
    # **Note:**
    #
    # A task might still run if it's processed from the queue before the
    # `CancelTask` operation changes the task's state.
    rest_operation cancel_task, "CancelTask", ::AWS::SnowDeviceManagement::CancelTaskRequest, ::AWS::SnowDeviceManagement::CancelTaskResponse, "POST", "/task/{taskId}/cancel", path_shape: "CancelTaskInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELTASK, throttling_error_codes: THROTTLING_ERRORS_CANCELTASK}

    # Checks the status of a remote task running on one or more target
    # devices.
    rest_operation describe_execution, "DescribeExecution", ::AWS::SnowDeviceManagement::DescribeExecutionRequest, ::AWS::SnowDeviceManagement::DescribeExecutionResponse, "POST", "/task/{taskId}/execution/{managedDeviceId}", path_shape: "DescribeExecutionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEEXECUTION, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEEXECUTION}

    # Returns the status of tasks for one or more target devices.
    rest_operation list_executions, "ListExecutions", ::AWS::SnowDeviceManagement::ListExecutionsRequest, ::AWS::SnowDeviceManagement::ListExecutionsResponse, "GET", "/executions",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEXECUTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTEXECUTIONS}

    def list_devices_pages(input : ListDevicesRequest) : ::Iterator(ListDevicesResponse)
      Paginators::ListDevices.new(self, input)
    end

    define_kwargs_overload(:list_devices_pages, ListDevicesRequest, ::Iterator(ListDevicesResponse))

    def list_devices_each_item(input : ListDevicesRequest) : ::Iterator(DeviceSummary)
      list_devices_pages(input).flat_map do |page|
        page.devices || ::Array(DeviceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_devices_each_item, ListDevicesRequest, ::Iterator(DeviceSummary))

    def list_device_resources_pages(input : ListDeviceResourcesRequest) : ::Iterator(ListDeviceResourcesResponse)
      Paginators::ListDeviceResources.new(self, input)
    end

    define_kwargs_overload(:list_device_resources_pages, ListDeviceResourcesRequest, ::Iterator(ListDeviceResourcesResponse))

    def list_device_resources_each_item(input : ListDeviceResourcesRequest) : ::Iterator(ResourceSummary)
      list_device_resources_pages(input).flat_map do |page|
        page.resources || ::Array(ResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_device_resources_each_item, ListDeviceResourcesRequest, ::Iterator(ResourceSummary))

    def list_tasks_pages(input : ListTasksRequest) : ::Iterator(ListTasksResponse)
      Paginators::ListTasks.new(self, input)
    end

    define_kwargs_overload(:list_tasks_pages, ListTasksRequest, ::Iterator(ListTasksResponse))

    def list_tasks_each_item(input : ListTasksRequest) : ::Iterator(TaskSummary)
      list_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(TaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tasks_each_item, ListTasksRequest, ::Iterator(TaskSummary))

    def list_executions_pages(input : ListExecutionsRequest) : ::Iterator(ListExecutionsResponse)
      Paginators::ListExecutions.new(self, input)
    end

    define_kwargs_overload(:list_executions_pages, ListExecutionsRequest, ::Iterator(ListExecutionsResponse))

    def list_executions_each_item(input : ListExecutionsRequest) : ::Iterator(ExecutionSummary)
      list_executions_pages(input).flat_map do |page|
        page.executions || ::Array(ExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_executions_each_item, ListExecutionsRequest, ::Iterator(ExecutionSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :describe_device, input: DescribeDeviceRequest, output: DescribeDeviceResponse, kind: :request},
      {name: :list_devices, input: ListDevicesRequest, output: ListDevicesResponse, kind: :request},
      {name: :describe_device_ec2_instances, input: DescribeDeviceEc2Request, output: DescribeDeviceEc2Response, kind: :request},
      {name: :list_device_resources, input: ListDeviceResourcesRequest, output: ListDeviceResourcesResponse, kind: :request},
      {name: :create_task, input: CreateTaskRequest, output: CreateTaskResponse, kind: :request},
      {name: :describe_task, input: DescribeTaskRequest, output: DescribeTaskResponse, kind: :request},
      {name: :list_tasks, input: ListTasksRequest, output: ListTasksResponse, kind: :request},
      {name: :cancel_task, input: CancelTaskRequest, output: CancelTaskResponse, kind: :request},
      {name: :describe_execution, input: DescribeExecutionRequest, output: DescribeExecutionResponse, kind: :request},
      {name: :list_executions, input: ListExecutionsRequest, output: ListExecutionsResponse, kind: :request},
    }
  end
end
