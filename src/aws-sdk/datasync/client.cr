require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::DataSync
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("FmrsService", "datasync", config, sdk_id: "DataSync")
    end

    # Stops an DataSync task execution that's in progress. The transfer of
    # some files are abruptly interrupted. File contents that're transferred
    # to the destination might be incomplete or inconsistent with the source
    # files.
    #
    # However, if you start a new task execution using the same task and
    # allow it to finish, file content on the destination will be complete
    # and consistent. This applies to other unexpected failures that
    # interrupt a task execution. In all of these cases, DataSync
    # successfully completes the transfer when you start the next task
    # execution.
    cbor_operation cancel_task_execution, "CancelTaskExecution", ::AWS::DataSync::CancelTaskExecutionRequest, ::AWS::DataSync::CancelTaskExecutionResponse,
      errors: [InternalException, InvalidRequestException]

    # Activates an DataSync agent that you deploy in your storage
    # environment. The activation process associates the agent with your
    # Amazon Web Services account.
    #
    # If you haven't deployed an agent yet, see [Do I need a DataSync
    # agent?](https://docs.aws.amazon.com/datasync/latest/userguide/do-i-need-datasync-agent.html)
    cbor_operation create_agent, "CreateAgent", ::AWS::DataSync::CreateAgentRequest, ::AWS::DataSync::CreateAgentResponse,
      errors: [InternalException, InvalidRequestException]

    # Creates a transfer *location* for a Microsoft Azure Blob Storage
    # container. DataSync can use this location as a transfer source or
    # destination. You can make transfers with or without a [DataSync
    # agent](https://docs.aws.amazon.com/datasync/latest/userguide/creating-azure-blob-location.html#azure-blob-creating-agent)
    # that connects to your container.
    #
    # Before you begin, make sure you know [how DataSync accesses Azure Blob
    # Storage](https://docs.aws.amazon.com/datasync/latest/userguide/creating-azure-blob-location.html#azure-blob-access)
    # and works with [access
    # tiers](https://docs.aws.amazon.com/datasync/latest/userguide/creating-azure-blob-location.html#azure-blob-access-tiers)
    # and [blob
    # types](https://docs.aws.amazon.com/datasync/latest/userguide/creating-azure-blob-location.html#blob-types).
    cbor_operation create_location_azure_blob, "CreateLocationAzureBlob", ::AWS::DataSync::CreateLocationAzureBlobRequest, ::AWS::DataSync::CreateLocationAzureBlobResponse,
      errors: [InternalException, InvalidRequestException]

    # Creates a transfer *location* for an Amazon EFS file system. DataSync
    # can use this location as a source or destination for transferring
    # data.
    #
    # Before you begin, make sure that you understand how DataSync [accesses
    # Amazon EFS file
    # systems](https://docs.aws.amazon.com/datasync/latest/userguide/create-efs-location.html#create-efs-location-access).
    cbor_operation create_location_efs, "CreateLocationEfs", ::AWS::DataSync::CreateLocationEfsRequest, ::AWS::DataSync::CreateLocationEfsResponse,
      errors: [InternalException, InvalidRequestException]

    # Creates a transfer *location* for an Amazon FSx for Lustre file
    # system. DataSync can use this location as a source or destination for
    # transferring data.
    #
    # Before you begin, make sure that you understand how DataSync [accesses
    # FSx for Lustre file
    # systems](https://docs.aws.amazon.com/datasync/latest/userguide/create-lustre-location.html#create-lustre-location-access).
    cbor_operation create_location_fsx_lustre, "CreateLocationFsxLustre", ::AWS::DataSync::CreateLocationFsxLustreRequest, ::AWS::DataSync::CreateLocationFsxLustreResponse,
      errors: [InternalException, InvalidRequestException]

    # Creates a transfer *location* for an Amazon FSx for NetApp ONTAP file
    # system. DataSync can use this location as a source or destination for
    # transferring data.
    #
    # Before you begin, make sure that you understand how DataSync [accesses
    # FSx for ONTAP file
    # systems](https://docs.aws.amazon.com/datasync/latest/userguide/create-ontap-location.html#create-ontap-location-access).
    cbor_operation create_location_fsx_ontap, "CreateLocationFsxOntap", ::AWS::DataSync::CreateLocationFsxOntapRequest, ::AWS::DataSync::CreateLocationFsxOntapResponse,
      errors: [InternalException, InvalidRequestException]

    # Creates a transfer *location* for an Amazon FSx for OpenZFS file
    # system. DataSync can use this location as a source or destination for
    # transferring data.
    #
    # Before you begin, make sure that you understand how DataSync [accesses
    # FSx for OpenZFS file
    # systems](https://docs.aws.amazon.com/datasync/latest/userguide/create-openzfs-location.html#create-openzfs-access).
    #
    # **Note:**
    #
    # Request parameters related to `SMB` aren't supported with the
    # `CreateLocationFsxOpenZfs` operation.
    cbor_operation create_location_fsx_open_zfs, "CreateLocationFsxOpenZfs", ::AWS::DataSync::CreateLocationFsxOpenZfsRequest, ::AWS::DataSync::CreateLocationFsxOpenZfsResponse,
      errors: [InternalException, InvalidRequestException]

    # Creates a transfer *location* for an Amazon FSx for Windows File
    # Server file system. DataSync can use this location as a source or
    # destination for transferring data.
    #
    # Before you begin, make sure that you understand how DataSync [accesses
    # FSx for Windows File Server file
    # systems](https://docs.aws.amazon.com/datasync/latest/userguide/create-fsx-location.html#create-fsx-location-access).
    cbor_operation create_location_fsx_windows, "CreateLocationFsxWindows", ::AWS::DataSync::CreateLocationFsxWindowsRequest, ::AWS::DataSync::CreateLocationFsxWindowsResponse,
      errors: [InternalException, InvalidRequestException]

    # Creates a transfer *location* for a Hadoop Distributed File System
    # (HDFS). DataSync can use this location as a source or destination for
    # transferring data.
    #
    # Before you begin, make sure that you understand how DataSync [accesses
    # HDFS
    # clusters](https://docs.aws.amazon.com/datasync/latest/userguide/create-hdfs-location.html#accessing-hdfs).
    cbor_operation create_location_hdfs, "CreateLocationHdfs", ::AWS::DataSync::CreateLocationHdfsRequest, ::AWS::DataSync::CreateLocationHdfsResponse,
      errors: [InternalException, InvalidRequestException]

    # Creates a transfer *location* for a Network File System (NFS) file
    # server. DataSync can use this location as a source or destination for
    # transferring data.
    #
    # Before you begin, make sure that you understand how DataSync [accesses
    # NFS file
    # servers](https://docs.aws.amazon.com/datasync/latest/userguide/create-nfs-location.html#accessing-nfs).
    cbor_operation create_location_nfs, "CreateLocationNfs", ::AWS::DataSync::CreateLocationNfsRequest, ::AWS::DataSync::CreateLocationNfsResponse,
      errors: [InternalException, InvalidRequestException]

    # Creates a transfer *location* for an object storage system. DataSync
    # can use this location as a source or destination for transferring
    # data. You can make transfers with or without a [DataSync
    # agent](https://docs.aws.amazon.com/datasync/latest/userguide/do-i-need-datasync-agent.html#when-agent-required).
    #
    # Before you begin, make sure that you understand the
    # [prerequisites](https://docs.aws.amazon.com/datasync/latest/userguide/create-object-location.html#create-object-location-prerequisites)
    # for DataSync to work with object storage systems.
    cbor_operation create_location_object_storage, "CreateLocationObjectStorage", ::AWS::DataSync::CreateLocationObjectStorageRequest, ::AWS::DataSync::CreateLocationObjectStorageResponse,
      errors: [InternalException, InvalidRequestException]

    # Creates a transfer *location* for an Amazon S3 bucket. DataSync can
    # use this location as a source or destination for transferring data.
    #
    # **Important:**
    #
    # Before you begin, make sure that you read the following topics:
    #
    # - [Storage class considerations with Amazon S3
    #   locations](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#using-storage-classes)
    # - [Evaluating S3 request costs when using
    #   DataSync](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#create-s3-location-s3-requests)
    #
    # For more information, see [Configuring transfers with Amazon
    # S3](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html).
    cbor_operation create_location_s3, "CreateLocationS3", ::AWS::DataSync::CreateLocationS3Request, ::AWS::DataSync::CreateLocationS3Response,
      errors: [InternalException, InvalidRequestException]

    # Creates a transfer *location* for a Server Message Block (SMB) file
    # server. DataSync can use this location as a source or destination for
    # transferring data.
    #
    # Before you begin, make sure that you understand how DataSync accesses
    # SMB file servers. For more information, see [Providing DataSync access
    # to SMB file
    # servers](https://docs.aws.amazon.com/datasync/latest/userguide/create-smb-location.html#configuring-smb-permissions).
    cbor_operation create_location_smb, "CreateLocationSmb", ::AWS::DataSync::CreateLocationSmbRequest, ::AWS::DataSync::CreateLocationSmbResponse,
      errors: [InternalException, InvalidRequestException]

    # Configures a *task*, which defines where and how DataSync transfers
    # your data.
    #
    # A task includes a source location, destination location, and transfer
    # options (such as bandwidth limits, scheduling, and more).
    #
    # **Important:**
    #
    # If you're planning to transfer data to or from an Amazon S3 location,
    # review [how DataSync can affect your S3 request
    # charges](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#create-s3-location-s3-requests)
    # and the [DataSync pricing
    # page](http://aws.amazon.com/datasync/pricing/) before you begin.
    cbor_operation create_task, "CreateTask", ::AWS::DataSync::CreateTaskRequest, ::AWS::DataSync::CreateTaskResponse,
      errors: [InternalException, InvalidRequestException]

    # Removes an DataSync agent resource from your Amazon Web Services
    # account.
    #
    # Keep in mind that this operation (which can't be undone) doesn't
    # remove the agent's virtual machine (VM) or Amazon EC2 instance from
    # your storage environment. For next steps, you can delete the VM or
    # instance from your storage environment or reuse it to [activate a new
    # agent](https://docs.aws.amazon.com/datasync/latest/userguide/activate-agent.html).
    cbor_operation delete_agent, "DeleteAgent", ::AWS::DataSync::DeleteAgentRequest, ::AWS::DataSync::DeleteAgentResponse,
      errors: [InternalException, InvalidRequestException]

    # Deletes a transfer location resource from DataSync.
    cbor_operation delete_location, "DeleteLocation", ::AWS::DataSync::DeleteLocationRequest, ::AWS::DataSync::DeleteLocationResponse,
      errors: [InternalException, InvalidRequestException]

    # Deletes a transfer task resource from DataSync.
    cbor_operation delete_task, "DeleteTask", ::AWS::DataSync::DeleteTaskRequest, ::AWS::DataSync::DeleteTaskResponse,
      errors: [InternalException, InvalidRequestException]

    # Returns information about an DataSync agent, such as its name, service
    # endpoint type, and status.
    cbor_operation describe_agent, "DescribeAgent", ::AWS::DataSync::DescribeAgentRequest, ::AWS::DataSync::DescribeAgentResponse,
      errors: [InternalException, InvalidRequestException]

    # Provides details about how an DataSync transfer location for Microsoft
    # Azure Blob Storage is configured.
    cbor_operation describe_location_azure_blob, "DescribeLocationAzureBlob", ::AWS::DataSync::DescribeLocationAzureBlobRequest, ::AWS::DataSync::DescribeLocationAzureBlobResponse,
      errors: [InternalException, InvalidRequestException]

    # Provides details about how an DataSync transfer location for an Amazon
    # EFS file system is configured.
    cbor_operation describe_location_efs, "DescribeLocationEfs", ::AWS::DataSync::DescribeLocationEfsRequest, ::AWS::DataSync::DescribeLocationEfsResponse,
      errors: [InternalException, InvalidRequestException]

    # Provides details about how an DataSync transfer location for an Amazon
    # FSx for Lustre file system is configured.
    cbor_operation describe_location_fsx_lustre, "DescribeLocationFsxLustre", ::AWS::DataSync::DescribeLocationFsxLustreRequest, ::AWS::DataSync::DescribeLocationFsxLustreResponse,
      errors: [InternalException, InvalidRequestException]

    # Provides details about how an DataSync transfer location for an Amazon
    # FSx for NetApp ONTAP file system is configured.
    #
    # **Note:**
    #
    # If your location uses SMB, the `DescribeLocationFsxOntap` operation
    # doesn't actually return a `Password`.
    cbor_operation describe_location_fsx_ontap, "DescribeLocationFsxOntap", ::AWS::DataSync::DescribeLocationFsxOntapRequest, ::AWS::DataSync::DescribeLocationFsxOntapResponse,
      errors: [InternalException, InvalidRequestException],
      traits: {response_contains_sensitive: true}

    # Provides details about how an DataSync transfer location for an Amazon
    # FSx for OpenZFS file system is configured.
    #
    # **Note:**
    #
    # Response elements related to `SMB` aren't supported with the
    # `DescribeLocationFsxOpenZfs` operation.
    cbor_operation describe_location_fsx_open_zfs, "DescribeLocationFsxOpenZfs", ::AWS::DataSync::DescribeLocationFsxOpenZfsRequest, ::AWS::DataSync::DescribeLocationFsxOpenZfsResponse,
      errors: [InternalException, InvalidRequestException],
      traits: {response_contains_sensitive: true}

    # Provides details about how an DataSync transfer location for an Amazon
    # FSx for Windows File Server file system is configured.
    cbor_operation describe_location_fsx_windows, "DescribeLocationFsxWindows", ::AWS::DataSync::DescribeLocationFsxWindowsRequest, ::AWS::DataSync::DescribeLocationFsxWindowsResponse,
      errors: [InternalException, InvalidRequestException]

    # Provides details about how an DataSync transfer location for a Hadoop
    # Distributed File System (HDFS) is configured.
    cbor_operation describe_location_hdfs, "DescribeLocationHdfs", ::AWS::DataSync::DescribeLocationHdfsRequest, ::AWS::DataSync::DescribeLocationHdfsResponse,
      errors: [InternalException, InvalidRequestException]

    # Provides details about how an DataSync transfer location for a Network
    # File System (NFS) file server is configured.
    cbor_operation describe_location_nfs, "DescribeLocationNfs", ::AWS::DataSync::DescribeLocationNfsRequest, ::AWS::DataSync::DescribeLocationNfsResponse,
      errors: [InternalException, InvalidRequestException]

    # Provides details about how an DataSync transfer location for an object
    # storage system is configured.
    cbor_operation describe_location_object_storage, "DescribeLocationObjectStorage", ::AWS::DataSync::DescribeLocationObjectStorageRequest, ::AWS::DataSync::DescribeLocationObjectStorageResponse,
      errors: [InternalException, InvalidRequestException]

    # Provides details about how an DataSync transfer location for an S3
    # bucket is configured.
    cbor_operation describe_location_s3, "DescribeLocationS3", ::AWS::DataSync::DescribeLocationS3Request, ::AWS::DataSync::DescribeLocationS3Response,
      errors: [InternalException, InvalidRequestException]

    # Provides details about how an DataSync transfer location for a Server
    # Message Block (SMB) file server is configured.
    cbor_operation describe_location_smb, "DescribeLocationSmb", ::AWS::DataSync::DescribeLocationSmbRequest, ::AWS::DataSync::DescribeLocationSmbResponse,
      errors: [InternalException, InvalidRequestException]

    # Provides information about a *task*, which defines where and how
    # DataSync transfers your data.
    cbor_operation describe_task, "DescribeTask", ::AWS::DataSync::DescribeTaskRequest, ::AWS::DataSync::DescribeTaskResponse,
      errors: [InternalException, InvalidRequestException]

    # Provides information about an execution of your DataSync task. You can
    # use this operation to help monitor the progress of an ongoing data
    # transfer or check the results of the transfer.
    #
    # **Note:**
    #
    # Some `DescribeTaskExecution` response elements are only relevant to a
    # specific task mode. For information, see [Understanding task mode
    # differences](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html#task-mode-differences)
    # and [Understanding data transfer performance
    # counters](https://docs.aws.amazon.com/datasync/latest/userguide/transfer-performance-counters.html).
    cbor_operation describe_task_execution, "DescribeTaskExecution", ::AWS::DataSync::DescribeTaskExecutionRequest, ::AWS::DataSync::DescribeTaskExecutionResponse,
      errors: [InternalException, InvalidRequestException]

    # Returns a list of DataSync agents that belong to an Amazon Web
    # Services account in the Amazon Web Services Region specified in the
    # request.
    #
    # With pagination, you can reduce the number of agents returned in a
    # response. If you get a truncated list of agents in a response, the
    # response contains a marker that you can specify in your next request
    # to fetch the next page of agents.
    cbor_operation list_agents, "ListAgents", ::AWS::DataSync::ListAgentsRequest, ::AWS::DataSync::ListAgentsResponse,
      errors: [InternalException, InvalidRequestException]

    # Returns a list of source and destination locations.
    #
    # If you have more locations than are returned in a response (that is,
    # the response returns only a truncated list of your agents), the
    # response contains a token that you can specify in your next request to
    # fetch the next page of locations.
    cbor_operation list_locations, "ListLocations", ::AWS::DataSync::ListLocationsRequest, ::AWS::DataSync::ListLocationsResponse,
      errors: [InternalException, InvalidRequestException]

    # Returns all the tags associated with an Amazon Web Services resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DataSync::ListTagsForResourceRequest, ::AWS::DataSync::ListTagsForResourceResponse,
      errors: [InternalException, InvalidRequestException]

    # Returns a list of executions for an DataSync transfer task.
    cbor_operation list_task_executions, "ListTaskExecutions", ::AWS::DataSync::ListTaskExecutionsRequest, ::AWS::DataSync::ListTaskExecutionsResponse,
      errors: [InternalException, InvalidRequestException]

    # Returns a list of the DataSync tasks you created.
    cbor_operation list_tasks, "ListTasks", ::AWS::DataSync::ListTasksRequest, ::AWS::DataSync::ListTasksResponse,
      errors: [InternalException, InvalidRequestException]

    # Starts an DataSync transfer task. For each task, you can only run one
    # task execution at a time.
    #
    # There are several steps to a task execution. For more information, see
    # [Task execution
    # statuses](https://docs.aws.amazon.com/datasync/latest/userguide/working-with-task-executions.html#understand-task-execution-statuses).
    #
    # **Important:**
    #
    # If you're planning to transfer data to or from an Amazon S3 location,
    # review [how DataSync can affect your S3 request
    # charges](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#create-s3-location-s3-requests)
    # and the [DataSync pricing
    # page](http://aws.amazon.com/datasync/pricing/) before you begin.
    cbor_operation start_task_execution, "StartTaskExecution", ::AWS::DataSync::StartTaskExecutionRequest, ::AWS::DataSync::StartTaskExecutionResponse,
      errors: [InternalException, InvalidRequestException]

    # Applies a *tag* to an Amazon Web Services resource. Tags are key-value
    # pairs that can help you manage, filter, and search for your resources.
    #
    # These include DataSync resources, such as locations, tasks, and task
    # executions.
    cbor_operation tag_resource, "TagResource", ::AWS::DataSync::TagResourceRequest, ::AWS::DataSync::TagResourceResponse,
      errors: [InternalException, InvalidRequestException]

    # Removes tags from an Amazon Web Services resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::DataSync::UntagResourceRequest, ::AWS::DataSync::UntagResourceResponse,
      errors: [InternalException, InvalidRequestException]

    # Updates the name of an DataSync agent.
    cbor_operation update_agent, "UpdateAgent", ::AWS::DataSync::UpdateAgentRequest, ::AWS::DataSync::UpdateAgentResponse,
      errors: [InternalException, InvalidRequestException]

    # Modifies the following configurations of the Microsoft Azure Blob
    # Storage transfer location that you're using with DataSync.
    #
    # For more information, see [Configuring DataSync transfers with Azure
    # Blob
    # Storage](https://docs.aws.amazon.com/datasync/latest/userguide/creating-azure-blob-location.html).
    cbor_operation update_location_azure_blob, "UpdateLocationAzureBlob", ::AWS::DataSync::UpdateLocationAzureBlobRequest, ::AWS::DataSync::UpdateLocationAzureBlobResponse,
      errors: [InternalException, InvalidRequestException]

    # Modifies the following configuration parameters of the Amazon EFS
    # transfer location that you're using with DataSync.
    #
    # For more information, see [Configuring DataSync transfers with Amazon
    # EFS](https://docs.aws.amazon.com/datasync/latest/userguide/create-efs-location.html).
    cbor_operation update_location_efs, "UpdateLocationEfs", ::AWS::DataSync::UpdateLocationEfsRequest, ::AWS::DataSync::UpdateLocationEfsResponse,
      errors: [InternalException, InvalidRequestException]

    # Modifies the following configuration parameters of the Amazon FSx for
    # Lustre transfer location that you're using with DataSync.
    #
    # For more information, see [Configuring DataSync transfers with FSx for
    # Lustre](https://docs.aws.amazon.com/datasync/latest/userguide/create-lustre-location.html).
    cbor_operation update_location_fsx_lustre, "UpdateLocationFsxLustre", ::AWS::DataSync::UpdateLocationFsxLustreRequest, ::AWS::DataSync::UpdateLocationFsxLustreResponse,
      errors: [InternalException, InvalidRequestException]

    # Modifies the following configuration parameters of the Amazon FSx for
    # NetApp ONTAP transfer location that you're using with DataSync.
    #
    # For more information, see [Configuring DataSync transfers with FSx for
    # ONTAP](https://docs.aws.amazon.com/datasync/latest/userguide/create-ontap-location.html).
    cbor_operation update_location_fsx_ontap, "UpdateLocationFsxOntap", ::AWS::DataSync::UpdateLocationFsxOntapRequest, ::AWS::DataSync::UpdateLocationFsxOntapResponse,
      errors: [InternalException, InvalidRequestException]

    # Modifies the following configuration parameters of the Amazon FSx for
    # OpenZFS transfer location that you're using with DataSync.
    #
    # For more information, see [Configuring DataSync transfers with FSx for
    # OpenZFS](https://docs.aws.amazon.com/datasync/latest/userguide/create-openzfs-location.html).
    #
    # **Note:**
    #
    # Request parameters related to `SMB` aren't supported with the
    # `UpdateLocationFsxOpenZfs` operation.
    cbor_operation update_location_fsx_open_zfs, "UpdateLocationFsxOpenZfs", ::AWS::DataSync::UpdateLocationFsxOpenZfsRequest, ::AWS::DataSync::UpdateLocationFsxOpenZfsResponse,
      errors: [InternalException, InvalidRequestException]

    # Modifies the following configuration parameters of the Amazon FSx for
    # Windows File Server transfer location that you're using with DataSync.
    #
    # For more information, see [Configuring DataSync transfers with FSx for
    # Windows File
    # Server](https://docs.aws.amazon.com/datasync/latest/userguide/create-fsx-location.html).
    cbor_operation update_location_fsx_windows, "UpdateLocationFsxWindows", ::AWS::DataSync::UpdateLocationFsxWindowsRequest, ::AWS::DataSync::UpdateLocationFsxWindowsResponse,
      errors: [InternalException, InvalidRequestException]

    # Modifies the following configuration parameters of the Hadoop
    # Distributed File System (HDFS) transfer location that you're using
    # with DataSync.
    #
    # For more information, see [Configuring DataSync transfers with an HDFS
    # cluster](https://docs.aws.amazon.com/datasync/latest/userguide/create-hdfs-location.html).
    cbor_operation update_location_hdfs, "UpdateLocationHdfs", ::AWS::DataSync::UpdateLocationHdfsRequest, ::AWS::DataSync::UpdateLocationHdfsResponse,
      errors: [InternalException, InvalidRequestException]

    # Modifies the following configuration parameters of the Network File
    # System (NFS) transfer location that you're using with DataSync.
    #
    # For more information, see [Configuring transfers with an NFS file
    # server](https://docs.aws.amazon.com/datasync/latest/userguide/create-nfs-location.html).
    cbor_operation update_location_nfs, "UpdateLocationNfs", ::AWS::DataSync::UpdateLocationNfsRequest, ::AWS::DataSync::UpdateLocationNfsResponse,
      errors: [InternalException, InvalidRequestException]

    # Modifies the following configuration parameters of the object storage
    # transfer location that you're using with DataSync.
    #
    # For more information, see [Configuring DataSync transfers with an
    # object storage
    # system](https://docs.aws.amazon.com/datasync/latest/userguide/create-object-location.html).
    cbor_operation update_location_object_storage, "UpdateLocationObjectStorage", ::AWS::DataSync::UpdateLocationObjectStorageRequest, ::AWS::DataSync::UpdateLocationObjectStorageResponse,
      errors: [InternalException, InvalidRequestException]

    # Modifies the following configuration parameters of the Amazon S3
    # transfer location that you're using with DataSync.
    #
    # **Important:**
    #
    # Before you begin, make sure that you read the following topics:
    #
    # - [Storage class considerations with Amazon S3
    #   locations](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#using-storage-classes)
    # - [Evaluating S3 request costs when using
    #   DataSync](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#create-s3-location-s3-requests)
    cbor_operation update_location_s3, "UpdateLocationS3", ::AWS::DataSync::UpdateLocationS3Request, ::AWS::DataSync::UpdateLocationS3Response,
      errors: [InternalException, InvalidRequestException]

    # Modifies the following configuration parameters of the Server Message
    # Block (SMB) transfer location that you're using with DataSync.
    #
    # For more information, see [Configuring DataSync transfers with an SMB
    # file
    # server](https://docs.aws.amazon.com/datasync/latest/userguide/create-smb-location.html).
    cbor_operation update_location_smb, "UpdateLocationSmb", ::AWS::DataSync::UpdateLocationSmbRequest, ::AWS::DataSync::UpdateLocationSmbResponse,
      errors: [InternalException, InvalidRequestException]

    # Updates the configuration of a *task*, which defines where and how
    # DataSync transfers your data.
    cbor_operation update_task, "UpdateTask", ::AWS::DataSync::UpdateTaskRequest, ::AWS::DataSync::UpdateTaskResponse,
      errors: [InternalException, InvalidRequestException]

    # Updates the configuration of a running DataSync task execution.
    #
    # **Note:**
    #
    # Currently, the only `Option` that you can modify with
    # `UpdateTaskExecution` is `BytesPerSecond`, which throttles bandwidth
    # for a running or queued task execution.
    cbor_operation update_task_execution, "UpdateTaskExecution", ::AWS::DataSync::UpdateTaskExecutionRequest, ::AWS::DataSync::UpdateTaskExecutionResponse,
      errors: [InternalException, InvalidRequestException]

    def list_agents_pages(input : ListAgentsRequest) : ::Iterator(ListAgentsResponse)
      Paginators::ListAgents.new(self, input)
    end

    define_kwargs_overload(:list_agents_pages, ListAgentsRequest, ::Iterator(ListAgentsResponse))

    def list_agents_each_item(input : ListAgentsRequest) : ::Iterator(AgentListEntry)
      list_agents_pages(input).flat_map do |page|
        page.agents || ::Array(AgentListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agents_each_item, ListAgentsRequest, ::Iterator(AgentListEntry))

    def list_locations_pages(input : ListLocationsRequest) : ::Iterator(ListLocationsResponse)
      Paginators::ListLocations.new(self, input)
    end

    define_kwargs_overload(:list_locations_pages, ListLocationsRequest, ::Iterator(ListLocationsResponse))

    def list_locations_each_item(input : ListLocationsRequest) : ::Iterator(LocationListEntry)
      list_locations_pages(input).flat_map do |page|
        page.locations || ::Array(LocationListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_locations_each_item, ListLocationsRequest, ::Iterator(LocationListEntry))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(TagListEntry)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(TagListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(TagListEntry))

    def list_task_executions_pages(input : ListTaskExecutionsRequest) : ::Iterator(ListTaskExecutionsResponse)
      Paginators::ListTaskExecutions.new(self, input)
    end

    define_kwargs_overload(:list_task_executions_pages, ListTaskExecutionsRequest, ::Iterator(ListTaskExecutionsResponse))

    def list_task_executions_each_item(input : ListTaskExecutionsRequest) : ::Iterator(TaskExecutionListEntry)
      list_task_executions_pages(input).flat_map do |page|
        page.task_executions || ::Array(TaskExecutionListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_task_executions_each_item, ListTaskExecutionsRequest, ::Iterator(TaskExecutionListEntry))

    def list_tasks_pages(input : ListTasksRequest) : ::Iterator(ListTasksResponse)
      Paginators::ListTasks.new(self, input)
    end

    define_kwargs_overload(:list_tasks_pages, ListTasksRequest, ::Iterator(ListTasksResponse))

    def list_tasks_each_item(input : ListTasksRequest) : ::Iterator(TaskListEntry)
      list_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(TaskListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tasks_each_item, ListTasksRequest, ::Iterator(TaskListEntry))
    OPERATIONS = {
      {name: :cancel_task_execution, input: CancelTaskExecutionRequest, output: CancelTaskExecutionResponse, kind: :request},
      {name: :create_agent, input: CreateAgentRequest, output: CreateAgentResponse, kind: :request},
      {name: :create_location_azure_blob, input: CreateLocationAzureBlobRequest, output: CreateLocationAzureBlobResponse, kind: :request},
      {name: :create_location_efs, input: CreateLocationEfsRequest, output: CreateLocationEfsResponse, kind: :request},
      {name: :create_location_fsx_lustre, input: CreateLocationFsxLustreRequest, output: CreateLocationFsxLustreResponse, kind: :request},
      {name: :create_location_fsx_ontap, input: CreateLocationFsxOntapRequest, output: CreateLocationFsxOntapResponse, kind: :request},
      {name: :create_location_fsx_open_zfs, input: CreateLocationFsxOpenZfsRequest, output: CreateLocationFsxOpenZfsResponse, kind: :request},
      {name: :create_location_fsx_windows, input: CreateLocationFsxWindowsRequest, output: CreateLocationFsxWindowsResponse, kind: :request},
      {name: :create_location_hdfs, input: CreateLocationHdfsRequest, output: CreateLocationHdfsResponse, kind: :request},
      {name: :create_location_nfs, input: CreateLocationNfsRequest, output: CreateLocationNfsResponse, kind: :request},
      {name: :create_location_object_storage, input: CreateLocationObjectStorageRequest, output: CreateLocationObjectStorageResponse, kind: :request},
      {name: :create_location_s3, input: CreateLocationS3Request, output: CreateLocationS3Response, kind: :request},
      {name: :create_location_smb, input: CreateLocationSmbRequest, output: CreateLocationSmbResponse, kind: :request},
      {name: :create_task, input: CreateTaskRequest, output: CreateTaskResponse, kind: :request},
      {name: :delete_agent, input: DeleteAgentRequest, output: DeleteAgentResponse, kind: :request},
      {name: :delete_location, input: DeleteLocationRequest, output: DeleteLocationResponse, kind: :request},
      {name: :delete_task, input: DeleteTaskRequest, output: DeleteTaskResponse, kind: :request},
      {name: :describe_agent, input: DescribeAgentRequest, output: DescribeAgentResponse, kind: :request},
      {name: :describe_location_azure_blob, input: DescribeLocationAzureBlobRequest, output: DescribeLocationAzureBlobResponse, kind: :request},
      {name: :describe_location_efs, input: DescribeLocationEfsRequest, output: DescribeLocationEfsResponse, kind: :request},
      {name: :describe_location_fsx_lustre, input: DescribeLocationFsxLustreRequest, output: DescribeLocationFsxLustreResponse, kind: :request},
      {name: :describe_location_fsx_ontap, input: DescribeLocationFsxOntapRequest, output: DescribeLocationFsxOntapResponse, kind: :request},
      {name: :describe_location_fsx_open_zfs, input: DescribeLocationFsxOpenZfsRequest, output: DescribeLocationFsxOpenZfsResponse, kind: :request},
      {name: :describe_location_fsx_windows, input: DescribeLocationFsxWindowsRequest, output: DescribeLocationFsxWindowsResponse, kind: :request},
      {name: :describe_location_hdfs, input: DescribeLocationHdfsRequest, output: DescribeLocationHdfsResponse, kind: :request},
      {name: :describe_location_nfs, input: DescribeLocationNfsRequest, output: DescribeLocationNfsResponse, kind: :request},
      {name: :describe_location_object_storage, input: DescribeLocationObjectStorageRequest, output: DescribeLocationObjectStorageResponse, kind: :request},
      {name: :describe_location_s3, input: DescribeLocationS3Request, output: DescribeLocationS3Response, kind: :request},
      {name: :describe_location_smb, input: DescribeLocationSmbRequest, output: DescribeLocationSmbResponse, kind: :request},
      {name: :describe_task, input: DescribeTaskRequest, output: DescribeTaskResponse, kind: :request},
      {name: :describe_task_execution, input: DescribeTaskExecutionRequest, output: DescribeTaskExecutionResponse, kind: :request},
      {name: :list_agents, input: ListAgentsRequest, output: ListAgentsResponse, kind: :request},
      {name: :list_locations, input: ListLocationsRequest, output: ListLocationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_task_executions, input: ListTaskExecutionsRequest, output: ListTaskExecutionsResponse, kind: :request},
      {name: :list_tasks, input: ListTasksRequest, output: ListTasksResponse, kind: :request},
      {name: :start_task_execution, input: StartTaskExecutionRequest, output: StartTaskExecutionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_agent, input: UpdateAgentRequest, output: UpdateAgentResponse, kind: :request},
      {name: :update_location_azure_blob, input: UpdateLocationAzureBlobRequest, output: UpdateLocationAzureBlobResponse, kind: :request},
      {name: :update_location_efs, input: UpdateLocationEfsRequest, output: UpdateLocationEfsResponse, kind: :request},
      {name: :update_location_fsx_lustre, input: UpdateLocationFsxLustreRequest, output: UpdateLocationFsxLustreResponse, kind: :request},
      {name: :update_location_fsx_ontap, input: UpdateLocationFsxOntapRequest, output: UpdateLocationFsxOntapResponse, kind: :request},
      {name: :update_location_fsx_open_zfs, input: UpdateLocationFsxOpenZfsRequest, output: UpdateLocationFsxOpenZfsResponse, kind: :request},
      {name: :update_location_fsx_windows, input: UpdateLocationFsxWindowsRequest, output: UpdateLocationFsxWindowsResponse, kind: :request},
      {name: :update_location_hdfs, input: UpdateLocationHdfsRequest, output: UpdateLocationHdfsResponse, kind: :request},
      {name: :update_location_nfs, input: UpdateLocationNfsRequest, output: UpdateLocationNfsResponse, kind: :request},
      {name: :update_location_object_storage, input: UpdateLocationObjectStorageRequest, output: UpdateLocationObjectStorageResponse, kind: :request},
      {name: :update_location_s3, input: UpdateLocationS3Request, output: UpdateLocationS3Response, kind: :request},
      {name: :update_location_smb, input: UpdateLocationSmbRequest, output: UpdateLocationSmbResponse, kind: :request},
      {name: :update_task, input: UpdateTaskRequest, output: UpdateTaskResponse, kind: :request},
      {name: :update_task_execution, input: UpdateTaskExecutionRequest, output: UpdateTaskExecutionResponse, kind: :request},
    }
  end
end
