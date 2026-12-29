require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::GameLiftStreams
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have the required permissions to access this Amazon GameLift
  # Streams resource. Correct the permissions before you try again.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  class AddStreamGroupLocationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A stream group to add the specified locations to.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # A set of one or more locations and the streaming capacity for each
    # location.
    member location_configurations : ::Array(AWS::GameLiftStreams::LocationConfiguration), "LocationConfigurations", required: true

    define_shape_methods
  end

  class AddStreamGroupLocationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # This value is set of locations, including their name, current status,
    # and capacities.
    #
    # A location can be in one of the following states:
    #
    # - `ACTIVATING`: Amazon GameLift Streams is preparing the location. You
    #   cannot stream from, scale the capacity of, or remove this location
    #   yet.
    # - `ACTIVE`: The location is provisioned with initial capacity. You can
    #   now stream from, scale the capacity of, or remove this location.
    # - `ERROR`: Amazon GameLift Streams failed to set up this location. The
    #   `StatusReason` field describes the error. You can remove this
    #   location and try to add it again.
    # - `REMOVING`: Amazon GameLift Streams is working to remove this
    #   location. This will release all provisioned capacity for this
    #   location in this stream group.
    member locations : ::Array(AWS::GameLiftStreams::LocationState), "Locations", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::ApplicationStatus, ApplicationStatus,
    {Initialized, "INITIALIZED", ""},
    {Processing, "PROCESSING", ""},
    {Ready, "READY", ""},
    {Deleting, "DELETING", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::ApplicationStatusReason, ApplicationStatusReason,
    {InternalError, "internalError", ""},
    {AccessDenied, "accessDenied", ""},
    {SourceModified, "sourceModified", ""},
  )

  # Describes an application resource that represents a collection of
  # content for streaming with Amazon GameLift Streams. To retrieve
  # additional application details, call
  # [GetApplication](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetApplication.html).
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An Amazon Resource Name (ARN) that's assigned to an application
    # resource and uniquely identifies the application across all Amazon Web
    # Services Regions. Format is `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:application/[resource ID]`.
    member arn : ::String, "Arn", required: true

    # An ID that uniquely identifies the application resource. Example ID:
    # `a-9ZY8X7Wv6`.
    member id : ::String, "Id"

    # A human-readable label for the application. You can edit this value.
    member description : ::String, "Description"

    # The current status of the application resource. Possible statuses
    # include the following:
    #
    # - `INITIALIZED`: Amazon GameLift Streams has received the request and
    #   is initiating the work flow to create an application.
    # - `PROCESSING`: The create application work flow is in process. Amazon
    #   GameLift Streams is copying the content and caching for future
    #   deployment in a stream group.
    # - `READY`: The application is ready to deploy in a stream group.
    # - `ERROR`: An error occurred when setting up the application. For more
    #   information about the error, call `GetApplication` and refer to
    #   `StatusReason`.
    # - `DELETING`: Amazon GameLift Streams is in the process of deleting
    #   the application.
    member status : (AWS::GameLiftStreams::ApplicationStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::ApplicationStatus

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Configuration settings that identify the operating system for an
    # application resource. This can also include a compatibility layer and
    # other drivers.
    #
    # A runtime environment can be one of the following:
    #
    # - For Linux applications Ubuntu 22.04 LTS (`Type=UBUNTU,
    #   Version=22_04_LTS`)
    #
    # For Windows applications
    #
    # - Microsoft Windows Server 2022 Base (`Type=WINDOWS, Version=2022`)
    # - Proton 10.0-4 (`Type=PROTON, Version=20260204`)
    # - Proton 9.0-2 (`Type=PROTON, Version=20250516`)
    # - Proton 8.0-5 (`Type=PROTON, Version=20241007`)
    # - Proton 8.0-2c (`Type=PROTON, Version=20230704`)
    member runtime_environment : AWS::GameLiftStreams::RuntimeEnvironment, "RuntimeEnvironment"

    define_shape_methods
  end

  class AssociateApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A stream group to associate to the applications.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # A set of applications to associate with the stream group.
    #
    # This value is a set of either [Amazon Resource Names
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or IDs that uniquely identify application resources. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    # Example ID: `a-9ZY8X7Wv6`.
    member application_identifiers : ::Array(::String), "ApplicationIdentifiers", required: true

    define_shape_methods
  end

  class AssociateApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A stream group that is associated to the applications.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    member arn : ::String, "Arn"

    # A set of applications that are associated to the stream group.
    #
    # This value is a set of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identify application resources. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member application_arns : ::Array(::String), "ApplicationArns"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a service resource associated with the request. Resolve the conflict
  # before retrying this request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A human-readable label for the application. You can update this value
    # later.
    member description : ::String, "Description", required: true

    # **Required.**
    # Configuration settings that identify the operating system for an
    # application resource. This can also include a compatibility layer and
    # other drivers.
    #
    # A runtime environment can be one of the following:
    #
    # - For Linux applications Ubuntu 22.04 LTS (`Type=UBUNTU,
    #   Version=22_04_LTS`)
    #
    # For Windows applications
    #
    # - Microsoft Windows Server 2022 Base (`Type=WINDOWS, Version=2022`)
    # - Proton 10.0-4 (`Type=PROTON, Version=20260204`)
    # - Proton 9.0-2 (`Type=PROTON, Version=20250516`)
    # - Proton 8.0-5 (`Type=PROTON, Version=20241007`)
    # - Proton 8.0-2c (`Type=PROTON, Version=20230704`)
    member runtime_environment : AWS::GameLiftStreams::RuntimeEnvironment, "RuntimeEnvironment", required: true

    # **Required.**
    # The relative path and file name of the executable file that Amazon
    # GameLift Streams will stream. Specify a path relative to the location
    # set in `ApplicationSourceUri`. The file must be contained within the
    # application's root folder. For Windows applications, the file must be
    # a valid Windows executable or batch file with a filename ending in
    # .exe, .cmd, or .bat. For Linux applications, the file must be a valid
    # Linux binary executable or a script that contains an initial
    # interpreter line starting with a shebang ('`#!`').
    member executable_path : ::String, "ExecutablePath", required: true

    # **Required.**
    # The location of the content that you want to stream. Enter an Amazon
    # S3 URI to a bucket that contains your game or other application. The
    # location can have a multi-level prefix structure, but it must include
    # all the files needed to run the content. Amazon GameLift Streams
    # copies everything under the specified location.
    #
    # This value is immutable. To designate a different content location,
    # create a new application.
    #
    # **Note:**
    #
    # The Amazon S3 bucket and the Amazon GameLift Streams application must
    # be in the same Amazon Web Services Region.
    member application_source_uri : ::String, "ApplicationSourceUri", required: true

    # Locations of log files that your content generates during a stream
    # session. Enter path values that are relative to the
    # `ApplicationSourceUri` location, or relative to the user's home
    # directory when using a supported path variable. You can specify up to
    # 10 log paths. Each individual log file cannot exceed 50 MB in size.
    #
    # Each path can be a directory or an exact file path. When you specify a
    # directory, Amazon GameLift Streams collects only files with the
    # following extensions: `.txt`, `.log`, and `.utrace`. To collect files
    # with other extensions, specify the exact file path. The copy operation
    # is not performed recursively in subfolders.
    #
    # The following path variables are recognized when they appear as the
    # first component of a path: `%USERPROFILE%` (Windows and Proton),
    # `$HOME` or `~` (Linux). Use a path variable when your application
    # writes logs outside of the application directory.
    #
    # Amazon GameLift Streams uploads designated log files to the Amazon S3
    # bucket that you specify in `ApplicationLogOutputUri` at the end of a
    # stream session. To retrieve stored log files, call
    # [GetStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetStreamSession.html)
    # and get the `LogFileLocationUri`.
    member application_log_paths : ::Array(::String), "ApplicationLogPaths"

    # An Amazon S3 URI to a bucket where you would like Amazon GameLift
    # Streams to save application logs. Required if you specify one or more
    # `ApplicationLogPaths`.
    #
    # **Note:**
    #
    # The log bucket must have permissions that give Amazon GameLift Streams
    # access to write the log files. For more information, see [Application
    # log bucket permission
    # policy](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/applications.html#application-bucket-permission-template)
    # in the *Amazon GameLift Streams Developer Guide*.
    member application_log_output_uri : ::String, "ApplicationLogOutputUri"

    # A list of labels to assign to the new application resource. Tags are
    # developer-defined key-value pairs. Tagging Amazon Web Services
    # resources is useful for resource management, access management and
    # cost allocation. See [Tagging Amazon Web Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*. You can use
    # [TagResource](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_TagResource.html)
    # to add tags,
    # [UntagResource](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_UntagResource.html)
    # to remove tags, and
    # [ListTagsForResource](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_ListTagsForResource.html)
    # to view tags on existing resources.
    member tags : ::Hash(::String, ::String), "Tags"

    # A unique identifier that represents a client request. The request is
    # idempotent, which ensures that an API request completes only once.
    # When users send a request, Amazon GameLift Streams automatically
    # populates this field.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that's assigned to an application resource and uniquely identifies it
    # across all Amazon Web Services Regions. Format is
    # `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:application/[resource ID]`.
    member arn : ::String, "Arn", required: true

    # A human-readable label for the application. You can edit this value.
    member description : ::String, "Description"

    # Configuration settings that identify the operating system for an
    # application resource. This can also include a compatibility layer and
    # other drivers.
    #
    # A runtime environment can be one of the following:
    #
    # - For Linux applications Ubuntu 22.04 LTS (`Type=UBUNTU,
    #   Version=22_04_LTS`)
    #
    # For Windows applications
    #
    # - Microsoft Windows Server 2022 Base (`Type=WINDOWS, Version=2022`)
    # - Proton 10.0-4 (`Type=PROTON, Version=20260204`)
    # - Proton 9.0-2 (`Type=PROTON, Version=20250516`)
    # - Proton 8.0-5 (`Type=PROTON, Version=20241007`)
    # - Proton 8.0-2c (`Type=PROTON, Version=20230704`)
    member runtime_environment : AWS::GameLiftStreams::RuntimeEnvironment, "RuntimeEnvironment"

    # The relative path and file name of the executable file that launches
    # the content for streaming.
    member executable_path : ::String, "ExecutablePath"

    # Locations of log files that your content generates during a stream
    # session. Amazon GameLift Streams uploads log files to the Amazon S3
    # bucket that you specify in `ApplicationLogOutputUri` at the end of a
    # stream session. To retrieve stored log files, call
    # [GetStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetStreamSession.html)
    # and get the `LogFileLocationUri`.
    member application_log_paths : ::Array(::String), "ApplicationLogPaths"

    # An Amazon S3 URI to a bucket where you would like Amazon GameLift
    # Streams to save application logs. Required if you specify one or more
    # `ApplicationLogPaths`.
    member application_log_output_uri : ::String, "ApplicationLogOutputUri"

    # The original Amazon S3 location of uploaded stream content for the
    # application.
    member application_source_uri : ::String, "ApplicationSourceUri"

    # A unique ID value that is assigned to the resource when it's created.
    # Format example: `a-9ZY8X7Wv6`.
    member id : ::String, "Id"

    # The current status of the application resource. Possible statuses
    # include the following:
    #
    # - `INITIALIZED`: Amazon GameLift Streams has received the request and
    #   is initiating the work flow to create an application.
    # - `PROCESSING`: The create application work flow is in process. Amazon
    #   GameLift Streams is copying the content and caching for future
    #   deployment in a stream group.
    # - `READY`: The application is ready to deploy in a stream group.
    # - `ERROR`: An error occurred when setting up the application. See
    #   `StatusReason` for more information.
    # - `DELETING`: Amazon GameLift Streams is in the process of deleting
    #   the application.
    member status : (AWS::GameLiftStreams::ApplicationStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::ApplicationStatus

    # A short description of the status reason when the application is in
    # `ERROR` status.
    member status_reason : (AWS::GameLiftStreams::ApplicationStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::ApplicationStatusReason

    # A set of replication statuses for each location.
    member replication_statuses : ::Array(AWS::GameLiftStreams::ReplicationStatus), "ReplicationStatuses"

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A newly created application is not associated to any stream groups.
    # This value is empty.
    member associated_stream_groups : ::Array(::String), "AssociatedStreamGroups"

    define_shape_methods
  end

  class CreateStreamGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A descriptive label for the stream group.
    member description : ::String, "Description", required: true

    # **Required.**
    # The target stream quality for sessions that are hosted in this stream
    # group. Set a stream class that is appropriate to the type of content
    # that you're streaming. Stream class determines the type of computing
    # resources Amazon GameLift Streams uses and impacts the cost of
    # streaming. The following options are available:
    #
    # A stream class can be one of the following:
    #
    # - **`gen6n_pro_win2022` (NVIDIA, pro)** Supports applications with
    #   extremely high 3D scene complexity which require maximum resources.
    #   Runs applications on Microsoft Windows Server 2022 Base and supports
    #   DirectX 12. Compatible with Unreal Engine versions up through 5.6,
    #   32 and 64-bit applications, and anti-cheat technology. Powered by
    #   NVIDIA L4 Tensor Core GPUs. Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 64 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_pro` (NVIDIA, pro)** Supports applications with extremely
    # high 3D scene complexity which require maximum resources. Powered by
    # NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 64 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_ultra_win2022` (NVIDIA, ultra)** Supports applications with
    # high 3D scene complexity. Runs applications on Microsoft Windows
    # Server 2022 Base and supports DirectX 12. Compatible with Unreal
    # Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_ultra` (NVIDIA, ultra)** Supports applications with high 3D
    # scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 12 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen6n_medium` (NVIDIA, medium)** Supports applications with
    # moderate 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 2 vCPUs, 8 GB RAM, 6 GB VRAM
    # - Tenancy: Supports up to 4 concurrent stream sessions
    #
    # **`gen6n_small` (NVIDIA, small)** Supports applications with
    # lightweight 3D scene complexity and low CPU usage. Powered by NVIDIA
    # L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 1 vCPUs, 4 GB RAM, 2 GB VRAM
    # - Tenancy: Supports up to 12 concurrent stream sessions
    #
    # **`gen6n_medium_win2022` (NVIDIA, medium)** Supports applications with
    # low 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 6 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_small_win2022` (NVIDIA, small)** Supports applications with
    # low 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 2 vCPUs, 8 GB RAM, 3 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6e_pro_win2022` (NVIDIA, pro)** Supports applications with
    # extremely high 3D scene complexity which require maximum resources.
    # Runs applications on Microsoft Windows Server 2022 Base and supports
    # DirectX 12. Compatible with Unreal Engine versions up through 5.6, 32
    # and 64-bit applications, and anti-cheat technology. Powered by NVIDIA
    # L40S Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 128 GB RAM, 48 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6e_pro` (NVIDIA, pro)** Supports applications with extremely
    # high 3D scene complexity which require maximum resources. Powered by
    # NVIDIA L40S Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 128 GB RAM, 48 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen5n_win2022` (NVIDIA, ultra)** Supports applications with
    # extremely high 3D scene complexity. Runs applications on Microsoft
    # Windows Server 2022 Base and supports DirectX 12. Compatible with
    # Unreal Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen5n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 12 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen5n_ultra` (NVIDIA, ultra)** Supports applications with extremely
    # high 3D scene complexity. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen4n_win2022` (NVIDIA, ultra)** Supports applications with
    # extremely high 3D scene complexity. Runs applications on Microsoft
    # Windows Server 2022 Base and supports DirectX 12. Compatible with
    # Unreal Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 16 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen4n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 8 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen4n_ultra` (NVIDIA, ultra)** Supports applications with high 3D
    # scene complexity. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 16 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    member stream_class : (AWS::GameLiftStreams::StreamClass | ::String), "StreamClass", converter: AWS::GameLiftStreams::Converters::StreamClass, required: true

    # The unique identifier of the Amazon GameLift Streams application that
    # you want to set as the default application in a stream group. The
    # application that you specify must be in `READY` status. The default
    # application is pre-cached on always-on compute resources, reducing
    # stream startup times. Other applications are automatically cached as
    # needed.
    #
    # If you do not link an application when you create a stream group, you
    # will need to link one later, before you can start streaming, using
    # [AssociateApplications](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_AssociateApplications.html).
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    # Example ID: `a-9ZY8X7Wv6`.
    member default_application_identifier : ::String, "DefaultApplicationIdentifier"

    # A set of one or more locations and the streaming capacity for each
    # location.
    member location_configurations : ::Array(AWS::GameLiftStreams::LocationConfiguration), "LocationConfigurations"

    # A list of labels to assign to the new stream group resource. Tags are
    # developer-defined key-value pairs. Tagging Amazon Web Services
    # resources is useful for resource management, access management and
    # cost allocation. See [Tagging Amazon Web Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*. You can use
    # [TagResource](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_TagResource.html)
    # to add tags,
    # [UntagResource](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_UntagResource.html)
    # to remove tags, and
    # [ListTagsForResource](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_ListTagsForResource.html)
    # to view tags on existing resources.
    member tags : ::Hash(::String, ::String), "Tags"

    # A unique identifier that represents a client request. The request is
    # idempotent, which ensures that an API request completes only once.
    # When users send a request, Amazon GameLift Streams automatically
    # populates this field.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateStreamGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that is assigned to the stream group resource and that uniquely
    # identifies the group across all Amazon Web Services Regions. Format is
    # `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:streamgroup/[resource ID]`.
    member arn : ::String, "Arn", required: true

    # A descriptive label for the stream group.
    member description : ::String, "Description"

    # The default Amazon GameLift Streams application that is associated
    # with this stream group.
    member default_application : AWS::GameLiftStreams::DefaultApplication, "DefaultApplication"

    # This value is the set of locations, including their name, current
    # status, and capacities.
    #
    # A location can be in one of the following states:
    #
    # - `ACTIVATING`: Amazon GameLift Streams is preparing the location. You
    #   cannot stream from, scale the capacity of, or remove this location
    #   yet.
    # - `ACTIVE`: The location is provisioned with initial capacity. You can
    #   now stream from, scale the capacity of, or remove this location.
    # - `ERROR`: Amazon GameLift Streams failed to set up this location. The
    #   `StatusReason` field describes the error. You can remove this
    #   location and try to add it again.
    # - `REMOVING`: Amazon GameLift Streams is working to remove this
    #   location. This will release all provisioned capacity for this
    #   location in this stream group.
    member location_states : ::Array(AWS::GameLiftStreams::LocationState), "LocationStates"

    # The target stream quality for the stream group.
    #
    # A stream class can be one of the following:
    #
    # - **`gen6n_pro_win2022` (NVIDIA, pro)** Supports applications with
    #   extremely high 3D scene complexity which require maximum resources.
    #   Runs applications on Microsoft Windows Server 2022 Base and supports
    #   DirectX 12. Compatible with Unreal Engine versions up through 5.6,
    #   32 and 64-bit applications, and anti-cheat technology. Powered by
    #   NVIDIA L4 Tensor Core GPUs. Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 64 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_pro` (NVIDIA, pro)** Supports applications with extremely
    # high 3D scene complexity which require maximum resources. Powered by
    # NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 64 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_ultra_win2022` (NVIDIA, ultra)** Supports applications with
    # high 3D scene complexity. Runs applications on Microsoft Windows
    # Server 2022 Base and supports DirectX 12. Compatible with Unreal
    # Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_ultra` (NVIDIA, ultra)** Supports applications with high 3D
    # scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 12 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen6n_medium` (NVIDIA, medium)** Supports applications with
    # moderate 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 2 vCPUs, 8 GB RAM, 6 GB VRAM
    # - Tenancy: Supports up to 4 concurrent stream sessions
    #
    # **`gen6n_small` (NVIDIA, small)** Supports applications with
    # lightweight 3D scene complexity and low CPU usage. Powered by NVIDIA
    # L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 1 vCPUs, 4 GB RAM, 2 GB VRAM
    # - Tenancy: Supports up to 12 concurrent stream sessions
    #
    # **`gen6n_medium_win2022` (NVIDIA, medium)** Supports applications with
    # low 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 6 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_small_win2022` (NVIDIA, small)** Supports applications with
    # low 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 2 vCPUs, 8 GB RAM, 3 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6e_pro_win2022` (NVIDIA, pro)** Supports applications with
    # extremely high 3D scene complexity which require maximum resources.
    # Runs applications on Microsoft Windows Server 2022 Base and supports
    # DirectX 12. Compatible with Unreal Engine versions up through 5.6, 32
    # and 64-bit applications, and anti-cheat technology. Powered by NVIDIA
    # L40S Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 128 GB RAM, 48 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6e_pro` (NVIDIA, pro)** Supports applications with extremely
    # high 3D scene complexity which require maximum resources. Powered by
    # NVIDIA L40S Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 128 GB RAM, 48 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen5n_win2022` (NVIDIA, ultra)** Supports applications with
    # extremely high 3D scene complexity. Runs applications on Microsoft
    # Windows Server 2022 Base and supports DirectX 12. Compatible with
    # Unreal Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen5n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 12 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen5n_ultra` (NVIDIA, ultra)** Supports applications with extremely
    # high 3D scene complexity. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen4n_win2022` (NVIDIA, ultra)** Supports applications with
    # extremely high 3D scene complexity. Runs applications on Microsoft
    # Windows Server 2022 Base and supports DirectX 12. Compatible with
    # Unreal Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 16 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen4n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 8 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen4n_ultra` (NVIDIA, ultra)** Supports applications with high 3D
    # scene complexity. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 16 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    member stream_class : (AWS::GameLiftStreams::StreamClass | ::String), "StreamClass", converter: AWS::GameLiftStreams::Converters::StreamClass

    # A unique ID value that is assigned to the resource when it's created.
    # Format example: `sg-1AB2C3De4`.
    member id : ::String, "Id"

    # The current status of the stream group resource. Possible statuses
    # include the following:
    #
    # - `ACTIVATING`: The stream group is deploying and isn't ready to host
    #   streams.
    # - `ACTIVE`: The stream group is ready to host streams.
    # - `ACTIVE_WITH_ERRORS`: One or more locations in the stream group are
    #   in an error state. Verify the details of individual locations and
    #   remove any locations which are in error.
    # - `DELETING`: Amazon GameLift Streams is in the process of deleting
    #   the stream group.
    # - `ERROR`: An error occurred when the stream group deployed. See
    #   `StatusReason` (returned by `CreateStreamGroup`, `GetStreamGroup`,
    #   and `UpdateStreamGroup`) for more information.
    # - `EXPIRED`: The stream group is expired and can no longer host
    #   streams. This typically occurs when a stream group is 365 days old,
    #   as indicated by the value of `ExpiresAt`. Create a new stream group
    #   to resume streaming capabilities.
    # - `UPDATING_LOCATIONS`: One or more locations in the stream group are
    #   in the process of updating (either activating or deleting).
    member status : (AWS::GameLiftStreams::StreamGroupStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamGroupStatus

    # A short description of the reason that the stream group is in `ERROR`
    # status. The possible reasons can be one of the following:
    #
    # - `internalError`: The request can't process right now because of an
    #   issue with the server. Try again later.
    # - `noAvailableInstances`: Amazon GameLift Streams does not currently
    #   have enough available capacity to fulfill your request. Wait a few
    #   minutes and retry the request as capacity can shift frequently. You
    #   can also try to make the request using a different stream class or
    #   in another region.
    member status_reason : (AWS::GameLiftStreams::StreamGroupStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::StreamGroupStatusReason

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which this stream group expires. Timestamps are expressed
    # using in ISO8601 format, such as: `2022-12-27T22:29:40+00:00` (UTC).
    # After this time, you will no longer be able to update this stream
    # group or use it to start stream sessions. Only Get and Delete
    # operations will work on an expired stream group.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # A set of applications that this stream group is associated to. You can
    # stream any of these applications by using this stream group.
    #
    # This value is a set of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identify application resources. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member associated_applications : ::Array(::String), "AssociatedApplications"

    define_shape_methods
  end

  class CreateStreamSessionAdminShellRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The stream group that runs this stream session.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream session resource. Example
    # ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamsession/sg-1AB2C3De4/ABC123def4567`.
    # Example ID: `ABC123def4567`.
    member stream_session_identifier : ::String, "StreamSessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "StreamSessionIdentifier"}

    define_shape_methods
  end

  class CreateStreamSessionAdminShellResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Web Services Systems Manager session identifier that
    # uniquely identifies the requested terminal session. Use this value
    # with the Amazon Web Services Systems Manager Session Manager plugin.
    member session_id : ::String, "SessionId"

    # An Amazon Web Services Systems Manager WebSocket connection endpoint
    # for the requested terminal session.
    member stream_url : ::String, "StreamUrl"

    # An Amazon Web Services Systems Manager authentication token that
    # authenticates your access to the session ID and WebSocket URL. This
    # token must be treated with the same level of security as other user
    # credentials. The token value is only valid for establishing a new
    # connection within 60 seconds of generation.
    member token_value : ::String, "TokenValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", stream_url="
      @stream_url.inspect(io)
      io << ", token_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateStreamSessionConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier that represents a client request. The request is
    # idempotent, which ensures that an API request completes only once.
    # When users send a request, Amazon GameLift Streams automatically
    # populates this field.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    #
    # The stream group that you want to run this stream session with. The
    # stream group must be in `ACTIVE` status.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream session resource. Example
    # ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamsession/sg-1AB2C3De4/ABC123def4567`.
    # Example ID: `ABC123def4567`.
    #
    # The stream session must be in `PENDING_CLIENT_RECONNECTION` or
    # `ACTIVE` status.
    member stream_session_identifier : ::String, "StreamSessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "StreamSessionIdentifier"}

    # **Required.**
    # A WebRTC ICE offer string to use when initializing a WebRTC
    # connection. The offer is a very long JSON string. Provide the string
    # as a text value in quotes. The offer must be newly generated, not the
    # same offer provided to `StartStreamSession`.
    member signal_request : ::String, "SignalRequest", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", stream_session_identifier="
      @stream_session_identifier.inspect(io)
      io << ", signal_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateStreamSessionConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The WebRTC answer string that the stream server generates in response
    # to the `SignalRequest`.
    member signal_response : ::String, "SignalResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " signal_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateStreamUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    #
    # The stream session runs in this stream group.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    # Example ID: `a-9ZY8X7Wv6`.
    #
    # This application must be associated with the stream group.
    member application_identifier : ::String, "ApplicationIdentifier", required: true

    # **Required.**
    # The data transport protocol for the stream session. Amazon GameLift
    # Streams supports `WebRTC`.
    member protocol : (AWS::GameLiftStreams::Protocol | ::String), "Protocol", converter: AWS::GameLiftStreams::Converters::Protocol, required: true

    # **Required.**
    # The number of minutes after creation that the stream URL remains
    # valid. After this period, the status of the stream URL changes to
    # `EXPIRED` and it can no longer start stream sessions. The minimum is 1
    # minute. For the maximum, see [Regions, quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member url_expires_after_minutes : ::Int32, "UrlExpiresAfterMinutes", required: true

    # The maximum number of times the stream URL can start a stream session.
    # Each successful use reduces the remaining uses by one. The minimum is
    # 1, and the default is 1. For the maximum, see [Regions, quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member usage_limit : ::Int32, "UsageLimit"

    # A descriptive label for the stream URL.
    member description : ::String, "Description"

    # **Required.**
    # A list of locations, in order of preference, where Amazon GameLift
    # Streams can place the stream session. Specify each location by its
    # Amazon Web Services Region code, for example `us-east-1`. For a
    # complete list of locations that Amazon GameLift Streams supports,
    # refer to [Regions, quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member locations : ::Array(::String), "Locations", required: true

    # The maximum length of time, in seconds, that a stream session started
    # from this stream URL can run. Valid values are 1-86400 seconds (1
    # second to 24 hours). The default is 43200 seconds (12 hours).
    member session_length_seconds : ::Int32, "SessionLengthSeconds"

    # A list of CLI arguments that are sent to the streaming server when a
    # stream session launches. You can use this to configure the application
    # or stream session details. You can also provide custom arguments that
    # Amazon GameLift Streams passes to your game client.
    #
    # `AdditionalEnvironmentVariables` and `AdditionalLaunchArgs` have
    # similar purposes. `AdditionalEnvironmentVariables` passes data using
    # environment variables; while `AdditionalLaunchArgs` passes data using
    # command-line arguments.
    member additional_launch_args : ::Array(::String), "AdditionalLaunchArgs"

    # A set of options that you can use to control the stream session
    # runtime environment, expressed as a set of key-value pairs. You can
    # use this to configure the application or stream session details. You
    # can also provide custom environment variables that Amazon GameLift
    # Streams passes to your game client.
    #
    # **Note:**
    #
    # If you want to debug your application with environment variables, we
    # recommend that you do so in a local environment outside of Amazon
    # GameLift Streams. For more information, refer to the Compatibility
    # Guidance in the troubleshooting section of the Developer Guide.
    #
    # `AdditionalEnvironmentVariables` and `AdditionalLaunchArgs` have
    # similar purposes. `AdditionalEnvironmentVariables` passes data using
    # environment variables; while `AdditionalLaunchArgs` passes data using
    # command-line arguments.
    member additional_environment_variables : ::Hash(::String, ::String), "AdditionalEnvironmentVariables"

    # The Amazon Resource Name (ARN) of the IAM role that Amazon GameLift
    # Streams assumes during stream sessions started from this stream URL.
    # For more information, see [Provide AWS credentials to your streaming
    # application](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/session-credentials.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member role_arn : ::String, "RoleArn"

    # The display settings, such as resolution, for stream sessions started
    # from this stream URL.
    member display_configuration : AWS::GameLiftStreams::DisplayConfiguration, "DisplayConfiguration"

    # A unique, case-sensitive identifier that you provide to ensure this
    # request is idempotent. If you retry a request with the same
    # `ClientToken`, Amazon GameLift Streams returns the original response
    # without performing the operation again.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", application_identifier="
      @application_identifier.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", url_expires_after_minutes="
      @url_expires_after_minutes.inspect(io)
      io << ", usage_limit="
      @usage_limit.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", locations="
      @locations.inspect(io)
      io << ", session_length_seconds="
      @session_length_seconds.inspect(io)
      io << ", additional_launch_args="
      @additional_launch_args.inspect(io)
      io << ", additional_environment_variables="
      @additional_environment_variables.inspect(io)
      io << ", role_arn="
      io << "[REDACTED]"
      io << ", display_configuration="
      @display_configuration.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateStreamUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the stream URL across all Amazon Web Services
    # Regions. Format is `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:streamurl/[stream group resource ID]/[stream URL resource
    # ID]`.
    member arn : ::String, "Arn", required: true

    # The unique identifier for the stream URL resource, for example
    # `su-1AB2C3De4`.
    member stream_url_id : ::String, "StreamUrlId"

    # The shareable stream URL. Distribute this URL to end users so that
    # they can start and play a stream session in a hosted web player. Treat
    # the stream URL as a secret. Anyone who has it can start a stream
    # session until the stream URL expires, is revoked, or reaches its usage
    # limit.
    member stream_url : ::String, "StreamUrl"

    # The current status of the stream URL. Possible statuses include the
    # following:
    #
    # - `ACTIVE`: The stream URL is valid and can start stream sessions.
    # - `EXPIRED`: The stream URL has passed its expiration time and can no
    #   longer start stream sessions.
    # - `REVOKED`: The stream URL was revoked and can no longer start stream
    #   sessions.
    # - `LIMIT_REACHED`: The stream URL has been used the maximum number of
    #   times and can no longer start stream sessions.
    member status : (AWS::GameLiftStreams::StreamUrlStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamUrlStatus

    # Additional information about why the stream URL is in its current
    # status. Amazon GameLift Streams populates this value when the status
    # is `REVOKED`. Possible values include the following:
    #
    # - `userRevoked`: You revoked the stream URL.
    # - `revokedAndTerminatingSessions`: You revoked the stream URL and
    #   Amazon GameLift Streams is ending its running stream sessions.
    # - `revokedAndSessionsTerminated`: You revoked the stream URL and its
    #   running stream sessions have ended.
    # - `streamGroupDeleted`: The stream group was deleted, which revoked
    #   the stream URL.
    # - `applicationDeleted`: The application was deleted, which revoked the
    #   stream URL.
    member status_reason : (AWS::GameLiftStreams::StreamUrlStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::StreamUrlStatusReason

    # The date and time when the stream URL expires and stops accepting new
    # stream sessions. Timestamps are expressed using in ISO8601 format,
    # such as: `2022-12-27T22:29:40+00:00` (UTC).
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of times the stream URL can start a stream session.
    member usage_limit : ::Int32, "UsageLimit"

    # The number of times the stream URL can still be used to start a stream
    # session.
    member remaining_uses : ::Int32, "RemainingUses"

    # The stream group that runs the stream sessions.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    member stream_group_arn : ::String, "StreamGroupArn"

    # The application that runs in the stream sessions.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member application_arn : ::String, "ApplicationArn"

    # The data transport protocol used for stream sessions started from this
    # stream URL.
    member protocol : (AWS::GameLiftStreams::Protocol | ::String), "Protocol", converter: AWS::GameLiftStreams::Converters::Protocol

    # The list of locations, in order of preference, where Amazon GameLift
    # Streams places the stream session. For a complete list of locations
    # that Amazon GameLift Streams supports, refer to [Regions, quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member locations : ::Array(::String), "Locations"

    # The maximum length of time, in seconds, that a stream session started
    # from this stream URL can run.
    member session_length_seconds : ::Int32, "SessionLengthSeconds"

    # The descriptive label for the stream URL.
    member description : ::String, "Description"

    # The command-line arguments passed to the application when a stream
    # session starts.
    member additional_launch_args : ::Array(::String), "AdditionalLaunchArgs"

    # The environment variables made available to the application when a
    # stream session starts.
    member additional_environment_variables : ::Hash(::String, ::String), "AdditionalEnvironmentVariables"

    # The Amazon Resource Name (ARN) of the IAM role that Amazon GameLift
    # Streams assumes during stream sessions started from this stream URL.
    # For more information, see [Provide AWS credentials to your streaming
    # application](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/session-credentials.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member role_arn : ::String, "RoleArn"

    # The display settings, such as resolution, for stream sessions started
    # from this stream URL.
    member display_configuration : AWS::GameLiftStreams::DisplayConfiguration, "DisplayConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", stream_url_id="
      @stream_url_id.inspect(io)
      io << ", stream_url="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", usage_limit="
      @usage_limit.inspect(io)
      io << ", remaining_uses="
      @remaining_uses.inspect(io)
      io << ", stream_group_arn="
      @stream_group_arn.inspect(io)
      io << ", application_arn="
      @application_arn.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", locations="
      @locations.inspect(io)
      io << ", session_length_seconds="
      @session_length_seconds.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", additional_launch_args="
      @additional_launch_args.inspect(io)
      io << ", additional_environment_variables="
      @additional_environment_variables.inspect(io)
      io << ", role_arn="
      io << "[REDACTED]"
      io << ", display_configuration="
      @display_configuration.inspect(io)
      io << ">"
    end
  end

  # Represents the default Amazon GameLift Streams application that a stream
  # group hosts.
  class DefaultApplication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ID that uniquely identifies the application resource. Example ID:
    # `a-9ZY8X7Wv6`.
    member id : ::String, "Id"

    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    # Example ID: `a-9ZY8X7Wv6`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DeleteStreamGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DisassociateApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A stream group to disassociate these applications from.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # A set of applications that you want to disassociate from the stream
    # group.
    #
    # This value is a set of either [Amazon Resource Names
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or IDs that uniquely identify application resources. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    # Example ID: `a-9ZY8X7Wv6`.
    member application_identifiers : ::Array(::String), "ApplicationIdentifiers", required: true

    define_shape_methods
  end

  class DisassociateApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    member arn : ::String, "Arn"

    # A set of applications that are disassociated from this stream group.
    #
    # This value is a set of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identify application resources. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member application_arns : ::Array(::String), "ApplicationArns"

    define_shape_methods
  end

  # The virtual monitor settings for a stream session, including the
  # resolution. If not specified, the stream session uses the default
  # resolution of 1920 × 1080.
  class DisplayConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The resolution to apply to the stream session's virtual monitor. When
    # specified, this value overrides the default resolution of 1920 ×
    # 1080.
    member resolution : AWS::GameLiftStreams::Resolution, "Resolution"

    define_shape_methods
  end

  # Provides details about the stream session's exported files.
  class ExportFilesMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The result of the
    # [ExportStreamSessionFiles](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_ExportStreamSessionFiles.html)
    # operation.
    member status : (AWS::GameLiftStreams::ExportFilesStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::ExportFilesStatus

    # A short description of the reason the export is in `FAILED` status.
    member status_reason : ::String, "StatusReason"

    # The S3 bucket URI where Amazon GameLift Streams uploaded the set of
    # compressed exported files for a stream session. Amazon GameLift
    # Streams generates a ZIP file name based on the stream session
    # metadata. Alternatively, you can provide a custom file name with a
    # `.zip` file extension.
    #
    # Example 1: If you provide an S3 URI called
    # `s3://amzn-s3-demo-destination-bucket/MyGame_Session1.zip`, then
    # Amazon GameLift Streams will save the files at that location.
    #
    # Example 2: If you provide an S3 URI called
    # `s3://amzn-s3-demo-destination-bucket/MyGameSessions_ExportedFiles/`,
    # then Amazon GameLift Streams will save the files at
    # `s3://amzn-s3-demo-destination-bucket/MyGameSessions_ExportedFiles/YYYYMMDD-HHMMSS-appId-sg-Id-sessionId.zip`
    # or another similar name.
    member output_uri : ::String, "OutputUri"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::ExportFilesStatus, ExportFilesStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Pending, "PENDING", ""},
  )

  class ExportStreamSessionFilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream session resource. Example
    # ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamsession/sg-1AB2C3De4/ABC123def4567`.
    # Example ID: `ABC123def4567`.
    member stream_session_identifier : ::String, "StreamSessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "StreamSessionIdentifier"}

    # **Required.**
    # The S3 bucket URI where Amazon GameLift Streams uploads the set of
    # compressed exported files for this stream session. Amazon GameLift
    # Streams generates a ZIP file name based on the stream session
    # metadata. Alternatively, you can provide a custom file name with a
    # `.zip` file extension.
    #
    # Example 1: If you provide an S3 URI called
    # `s3://amzn-s3-demo-destination-bucket/MyGame_Session1.zip`, then
    # Amazon GameLift Streams will save the files at that location.
    #
    # Example 2: If you provide an S3 URI called
    # `s3://amzn-s3-demo-destination-bucket/MyGameSessions_ExportedFiles/`,
    # then Amazon GameLift Streams will save the files at
    # `s3://amzn-s3-demo-destination-bucket/MyGameSessions_ExportedFiles/YYYYMMDD-HHMMSS-appId-sg-Id-sessionId.zip`
    # or another similar name.
    member output_uri : ::String, "OutputUri", required: true

    define_shape_methods
  end

  class ExportStreamSessionFilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    # Example ID: `a-9ZY8X7Wv6`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that's assigned to an application resource and uniquely identifies it
    # across all Amazon Web Services Regions. Format is
    # `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:application/[resource ID]`.
    member arn : ::String, "Arn", required: true

    # A human-readable label for the application. You can edit this value.
    member description : ::String, "Description"

    # Configuration settings that identify the operating system for an
    # application resource. This can also include a compatibility layer and
    # other drivers.
    #
    # A runtime environment can be one of the following:
    #
    # - For Linux applications Ubuntu 22.04 LTS (`Type=UBUNTU,
    #   Version=22_04_LTS`)
    #
    # For Windows applications
    #
    # - Microsoft Windows Server 2022 Base (`Type=WINDOWS, Version=2022`)
    # - Proton 10.0-4 (`Type=PROTON, Version=20260204`)
    # - Proton 9.0-2 (`Type=PROTON, Version=20250516`)
    # - Proton 8.0-5 (`Type=PROTON, Version=20241007`)
    # - Proton 8.0-2c (`Type=PROTON, Version=20230704`)
    member runtime_environment : AWS::GameLiftStreams::RuntimeEnvironment, "RuntimeEnvironment"

    # The relative path and file name of the executable file that launches
    # the content for streaming.
    member executable_path : ::String, "ExecutablePath"

    # Locations of log files that your content generates during a stream
    # session. Amazon GameLift Streams uploads log files to the Amazon S3
    # bucket that you specify in `ApplicationLogOutputUri` at the end of a
    # stream session. To retrieve stored log files, call
    # [GetStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetStreamSession.html)
    # and get the `LogFileLocationUri`.
    member application_log_paths : ::Array(::String), "ApplicationLogPaths"

    # An Amazon S3 URI to a bucket where you would like Amazon GameLift
    # Streams to save application logs. Required if you specify one or more
    # `ApplicationLogPaths`.
    member application_log_output_uri : ::String, "ApplicationLogOutputUri"

    # The original Amazon S3 location of uploaded stream content for the
    # application.
    member application_source_uri : ::String, "ApplicationSourceUri"

    # A unique ID value that is assigned to the resource when it's created.
    # Format example: `a-9ZY8X7Wv6`.
    member id : ::String, "Id"

    # The current status of the application resource. Possible statuses
    # include the following:
    #
    # - `INITIALIZED`: Amazon GameLift Streams has received the request and
    #   is initiating the work flow to create an application.
    # - `PROCESSING`: The create application work flow is in process. Amazon
    #   GameLift Streams is copying the content and caching for future
    #   deployment in a stream group.
    # - `READY`: The application is ready to deploy in a stream group.
    # - `ERROR`: An error occurred when setting up the application. See
    #   `StatusReason` for more information.
    # - `DELETING`: Amazon GameLift Streams is in the process of deleting
    #   the application.
    member status : (AWS::GameLiftStreams::ApplicationStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::ApplicationStatus

    # A short description of the status reason when the application is in
    # `ERROR` status.
    member status_reason : (AWS::GameLiftStreams::ApplicationStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::ApplicationStatusReason

    # A set of replication statuses for each location.
    member replication_statuses : ::Array(AWS::GameLiftStreams::ReplicationStatus), "ReplicationStatuses"

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A set of stream groups that this application is associated with. You
    # can use any of these stream groups to stream your application.
    #
    # This value is a set of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identify stream group resources. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    member associated_stream_groups : ::Array(::String), "AssociatedStreamGroups"

    define_shape_methods
  end

  class GetStreamGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetStreamGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that is assigned to the stream group resource and that uniquely
    # identifies the group across all Amazon Web Services Regions. Format is
    # `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:streamgroup/[resource ID]`.
    member arn : ::String, "Arn", required: true

    # A descriptive label for the stream group.
    member description : ::String, "Description"

    # The default Amazon GameLift Streams application that is associated
    # with this stream group.
    member default_application : AWS::GameLiftStreams::DefaultApplication, "DefaultApplication"

    # This value is the set of locations, including their name, current
    # status, and capacities.
    #
    # A location can be in one of the following states:
    #
    # - `ACTIVATING`: Amazon GameLift Streams is preparing the location. You
    #   cannot stream from, scale the capacity of, or remove this location
    #   yet.
    # - `ACTIVE`: The location is provisioned with initial capacity. You can
    #   now stream from, scale the capacity of, or remove this location.
    # - `ERROR`: Amazon GameLift Streams failed to set up this location. The
    #   `StatusReason` field describes the error. You can remove this
    #   location and try to add it again.
    # - `REMOVING`: Amazon GameLift Streams is working to remove this
    #   location. This will release all provisioned capacity for this
    #   location in this stream group.
    member location_states : ::Array(AWS::GameLiftStreams::LocationState), "LocationStates"

    # The target stream quality for the stream group.
    #
    # A stream class can be one of the following:
    #
    # - **`gen6n_pro_win2022` (NVIDIA, pro)** Supports applications with
    #   extremely high 3D scene complexity which require maximum resources.
    #   Runs applications on Microsoft Windows Server 2022 Base and supports
    #   DirectX 12. Compatible with Unreal Engine versions up through 5.6,
    #   32 and 64-bit applications, and anti-cheat technology. Powered by
    #   NVIDIA L4 Tensor Core GPUs. Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 64 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_pro` (NVIDIA, pro)** Supports applications with extremely
    # high 3D scene complexity which require maximum resources. Powered by
    # NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 64 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_ultra_win2022` (NVIDIA, ultra)** Supports applications with
    # high 3D scene complexity. Runs applications on Microsoft Windows
    # Server 2022 Base and supports DirectX 12. Compatible with Unreal
    # Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_ultra` (NVIDIA, ultra)** Supports applications with high 3D
    # scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 12 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen6n_medium` (NVIDIA, medium)** Supports applications with
    # moderate 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 2 vCPUs, 8 GB RAM, 6 GB VRAM
    # - Tenancy: Supports up to 4 concurrent stream sessions
    #
    # **`gen6n_small` (NVIDIA, small)** Supports applications with
    # lightweight 3D scene complexity and low CPU usage. Powered by NVIDIA
    # L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 1 vCPUs, 4 GB RAM, 2 GB VRAM
    # - Tenancy: Supports up to 12 concurrent stream sessions
    #
    # **`gen6n_medium_win2022` (NVIDIA, medium)** Supports applications with
    # low 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 6 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_small_win2022` (NVIDIA, small)** Supports applications with
    # low 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 2 vCPUs, 8 GB RAM, 3 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6e_pro_win2022` (NVIDIA, pro)** Supports applications with
    # extremely high 3D scene complexity which require maximum resources.
    # Runs applications on Microsoft Windows Server 2022 Base and supports
    # DirectX 12. Compatible with Unreal Engine versions up through 5.6, 32
    # and 64-bit applications, and anti-cheat technology. Powered by NVIDIA
    # L40S Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 128 GB RAM, 48 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6e_pro` (NVIDIA, pro)** Supports applications with extremely
    # high 3D scene complexity which require maximum resources. Powered by
    # NVIDIA L40S Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 128 GB RAM, 48 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen5n_win2022` (NVIDIA, ultra)** Supports applications with
    # extremely high 3D scene complexity. Runs applications on Microsoft
    # Windows Server 2022 Base and supports DirectX 12. Compatible with
    # Unreal Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen5n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 12 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen5n_ultra` (NVIDIA, ultra)** Supports applications with extremely
    # high 3D scene complexity. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen4n_win2022` (NVIDIA, ultra)** Supports applications with
    # extremely high 3D scene complexity. Runs applications on Microsoft
    # Windows Server 2022 Base and supports DirectX 12. Compatible with
    # Unreal Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 16 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen4n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 8 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen4n_ultra` (NVIDIA, ultra)** Supports applications with high 3D
    # scene complexity. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 16 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    member stream_class : (AWS::GameLiftStreams::StreamClass | ::String), "StreamClass", converter: AWS::GameLiftStreams::Converters::StreamClass

    # A unique ID value that is assigned to the resource when it's created.
    # Format example: `sg-1AB2C3De4`.
    member id : ::String, "Id"

    # The current status of the stream group resource. Possible statuses
    # include the following:
    #
    # - `ACTIVATING`: The stream group is deploying and isn't ready to host
    #   streams.
    # - `ACTIVE`: The stream group is ready to host streams.
    # - `ACTIVE_WITH_ERRORS`: One or more locations in the stream group are
    #   in an error state. Verify the details of individual locations and
    #   remove any locations which are in error.
    # - `DELETING`: Amazon GameLift Streams is in the process of deleting
    #   the stream group.
    # - `ERROR`: An error occurred when the stream group deployed. See
    #   `StatusReason` (returned by `CreateStreamGroup`, `GetStreamGroup`,
    #   and `UpdateStreamGroup`) for more information.
    # - `EXPIRED`: The stream group is expired and can no longer host
    #   streams. This typically occurs when a stream group is 365 days old,
    #   as indicated by the value of `ExpiresAt`. Create a new stream group
    #   to resume streaming capabilities.
    # - `UPDATING_LOCATIONS`: One or more locations in the stream group are
    #   in the process of updating (either activating or deleting).
    member status : (AWS::GameLiftStreams::StreamGroupStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamGroupStatus

    # A short description of the reason that the stream group is in `ERROR`
    # status. The possible reasons can be one of the following:
    #
    # - `internalError`: The request can't process right now because of an
    #   issue with the server. Try again later.
    # - `noAvailableInstances`: Amazon GameLift Streams does not currently
    #   have enough available capacity to fulfill your request. Wait a few
    #   minutes and retry the request as capacity can shift frequently. You
    #   can also try to make the request using a different stream class or
    #   in another region.
    member status_reason : (AWS::GameLiftStreams::StreamGroupStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::StreamGroupStatusReason

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which this stream group expires. Timestamps are expressed
    # using in ISO8601 format, such as: `2022-12-27T22:29:40+00:00` (UTC).
    # After this time, you will no longer be able to update this stream
    # group or use it to start stream sessions. Only Get and Delete
    # operations will work on an expired stream group.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # A set of applications that this stream group is associated to. You can
    # stream any of these applications by using this stream group.
    #
    # This value is a set of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identify application resources. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member associated_applications : ::Array(::String), "AssociatedApplications"

    define_shape_methods
  end

  class GetStreamSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The stream group that runs this stream session.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream session resource. Example
    # ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamsession/sg-1AB2C3De4/ABC123def4567`.
    # Example ID: `ABC123def4567`.
    member stream_session_identifier : ::String, "StreamSessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "StreamSessionIdentifier"}

    define_shape_methods
  end

  class GetStreamSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that's assigned to a stream session resource. When combined with the
    # stream group resource ID, this value uniquely identifies the stream
    # session across all Amazon Web Services Regions. Format is
    # `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:streamsession/[stream group resource ID]/[stream session
    # resource ID]`.
    member arn : ::String, "Arn"

    # A human-readable label for the stream session. You can update this
    # value at any time.
    member description : ::String, "Description"

    # The unique identifier for the Amazon GameLift Streams stream group
    # that is hosting the stream session. Format example: `sg-1AB2C3De4`.
    member stream_group_id : ::String, "StreamGroupId"

    # An opaque, unique identifier for an end-user, defined by the
    # developer.
    member user_id : ::String, "UserId"

    # The current status of the stream session. A stream session is ready
    # for a client to connect when in `ACTIVE` status.
    #
    # - `ACTIVATING`: The stream session is starting and preparing to
    #   stream.
    # - `ACTIVE`: The stream session is ready and waiting for a client
    #   connection. A client has `ConnectionTimeoutSeconds` (specified in
    #   `StartStreamSession`) from when the session reaches `ACTIVE` state
    #   to establish a connection. If no client connects within this
    #   timeframe, the session automatically terminates.
    # - `CONNECTED`: The stream session has a connected client. A session
    #   will automatically terminate if there is no user input for 60
    #   minutes, or if the maximum length of a session specified by
    #   `SessionLengthSeconds` in `StartStreamSession` is exceeded.
    # - `ERROR`: The stream session failed to activate. See `StatusReason`
    #   (returned by `GetStreamSession` and `StartStreamSession`) for more
    #   information.
    # - `PENDING_CLIENT_RECONNECTION`: A client has recently disconnected
    #   and the stream session is waiting for the client to reconnect. A
    #   client has `ConnectionTimeoutSeconds` (specified in
    #   `StartStreamSession`) from when the session reaches
    #   `PENDING_CLIENT_RECONNECTION` state to re-establish a connection. If
    #   no client connects within this timeframe, the session automatically
    #   terminates.
    # - `RECONNECTING`: A client has initiated a reconnect to a session that
    #   was in `PENDING_CLIENT_RECONNECTION` state.
    # - `TERMINATING`: The stream session is ending.
    # - `TERMINATED`: The stream session has ended.
    member status : (AWS::GameLiftStreams::StreamSessionStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamSessionStatus

    # A short description of the reason the stream session is in `ERROR`
    # status or `TERMINATED` status.
    #
    # `ERROR` status reasons:
    #
    # - `applicationLogS3DestinationError`: Could not write the application
    #   log to the Amazon S3 bucket that is configured for the streaming
    #   application. Make sure the bucket still exists.
    # - `internalError`: An internal service error occurred. Start a new
    #   stream session to continue streaming.
    # - `invalidSignalRequest`: The WebRTC signal request that was sent is
    #   not valid. When starting or reconnecting to a stream session, use
    #   `generateSignalRequest` in the Amazon GameLift Streams Web SDK to
    #   generate a new signal request.
    # - `placementTimeout`: Amazon GameLift Streams could not find available
    #   stream capacity to start a stream session. Increase the stream
    #   capacity in the stream group or wait until capacity becomes
    #   available.
    #
    # `TERMINATED` status reasons:
    #
    # - `apiTerminated`: The stream session was terminated by an API call to
    #   [TerminateStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_TerminateStreamSession.html).
    # - `applicationExit`: The streaming application exited or crashed. The
    #   stream session was terminated because the application is no longer
    #   running.
    # - `connectionTimeout`: The stream session was terminated because the
    #   client failed to connect within the connection timeout period
    #   specified by `ConnectionTimeoutSeconds`.
    # - `maxSessionLengthTimeout`: The stream session was terminated because
    #   it exceeded the maximum session length timeout period specified by
    #   `SessionLengthSeconds`.
    # - `reconnectionTimeout`: The stream session was terminated because the
    #   client failed to reconnect within the reconnection timeout period
    #   specified by `ConnectionTimeoutSeconds` after losing connection.
    member status_reason : (AWS::GameLiftStreams::StreamSessionStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::StreamSessionStatusReason

    # The data transfer protocol in use with the stream session.
    member protocol : (AWS::GameLiftStreams::Protocol | ::String), "Protocol", converter: AWS::GameLiftStreams::Converters::Protocol

    # The location where Amazon GameLift Streams hosts and streams your
    # application. For example, `us-east-1`. For a complete list of
    # locations that Amazon GameLift Streams supports, refer to [Regions,
    # quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member location : ::String, "Location"

    # The WebRTC ICE offer string that a client generates to initiate a
    # connection to the stream session.
    member signal_request : ::String, "SignalRequest"

    # The WebRTC answer string that the stream server generates in response
    # to the `SignalRequest`.
    member signal_response : ::String, "SignalResponse"

    # The length of time that Amazon GameLift Streams should wait for a
    # client to connect or reconnect to the stream session. This time span
    # starts when the stream session reaches `ACTIVE` or
    # `PENDING_CLIENT_RECONNECTION` state. If no client connects (or
    # reconnects) before the timeout, Amazon GameLift Streams terminates the
    # stream session.
    member connection_timeout_seconds : ::Int32, "ConnectionTimeoutSeconds"

    # The maximum duration of a session. Amazon GameLift Streams will
    # automatically terminate a session after this amount of time has
    # elapsed, regardless of any existing client connections.
    member session_length_seconds : ::Int32, "SessionLengthSeconds"

    # A list of CLI arguments that are sent to the streaming server when a
    # stream session launches. You can use this to configure the application
    # or stream session details. You can also provide custom arguments that
    # Amazon GameLift Streams passes to your game client.
    #
    # `AdditionalEnvironmentVariables` and `AdditionalLaunchArgs` have
    # similar purposes. `AdditionalEnvironmentVariables` passes data using
    # environment variables; while `AdditionalLaunchArgs` passes data using
    # command-line arguments.
    member additional_launch_args : ::Array(::String), "AdditionalLaunchArgs"

    # A set of options that you can use to control the stream session
    # runtime environment, expressed as a set of key-value pairs. You can
    # use this to configure the application or stream session details. You
    # can also provide custom environment variables that Amazon GameLift
    # Streams passes to your game client.
    #
    # **Note:**
    #
    # If you want to debug your application with environment variables, we
    # recommend that you do so in a local environment outside of Amazon
    # GameLift Streams. For more information, refer to the Compatibility
    # Guidance in the troubleshooting section of the Developer Guide.
    #
    # `AdditionalEnvironmentVariables` and `AdditionalLaunchArgs` have
    # similar purposes. `AdditionalEnvironmentVariables` passes data using
    # environment variables; while `AdditionalLaunchArgs` passes data using
    # command-line arguments.
    member additional_environment_variables : ::Hash(::String, ::String), "AdditionalEnvironmentVariables"

    # The performance stats configuration for the stream session
    member performance_stats_configuration : AWS::GameLiftStreams::PerformanceStatsConfiguration, "PerformanceStatsConfiguration"

    # Access location for log files that your content generates during a
    # stream session. These log files are uploaded to cloud storage location
    # at the end of a stream session. The Amazon GameLift Streams
    # application resource defines which log files to upload.
    member log_file_location_uri : ::String, "LogFileLocationUri"

    # The URL of an S3 bucket that stores Amazon GameLift Streams WebSDK
    # files. The URL is used to establish connection with the client.
    member web_sdk_protocol_url : ::String, "WebSdkProtocolUrl"

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The application streaming in this session.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member application_arn : ::String, "ApplicationArn"

    # Provides details about the stream session's exported files.
    member export_files_metadata : AWS::GameLiftStreams::ExportFilesMetadata, "ExportFilesMetadata"

    # The ARN of the AWS Identity and Access Management (IAM) role that
    # Amazon GameLift Streams assumes on behalf of your application during
    # the stream session.
    member role_arn : ::String, "RoleArn"

    # The configuration for the stream session's virtual monitor.
    member display_configuration : AWS::GameLiftStreams::DisplayConfiguration, "DisplayConfiguration"

    # A timestamp that indicates when the application launched for this
    # stream session. Timestamps are expressed using in ISO8601 format, such
    # as: `2022-12-27T22:29:40+00:00` (UTC).
    member application_started_at : ::Time, "ApplicationStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when streaming started for this stream
    # session, which is when a client connected to the stream session.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member streaming_started_at : ::Time, "StreamingStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when streaming ended for this stream
    # session. Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member streaming_ended_at : ::Time, "StreamingEndedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", stream_group_id="
      @stream_group_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", signal_request="
      io << "[REDACTED]"
      io << ", signal_response="
      io << "[REDACTED]"
      io << ", connection_timeout_seconds="
      @connection_timeout_seconds.inspect(io)
      io << ", session_length_seconds="
      @session_length_seconds.inspect(io)
      io << ", additional_launch_args="
      @additional_launch_args.inspect(io)
      io << ", additional_environment_variables="
      @additional_environment_variables.inspect(io)
      io << ", performance_stats_configuration="
      @performance_stats_configuration.inspect(io)
      io << ", log_file_location_uri="
      @log_file_location_uri.inspect(io)
      io << ", web_sdk_protocol_url="
      @web_sdk_protocol_url.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", application_arn="
      @application_arn.inspect(io)
      io << ", export_files_metadata="
      @export_files_metadata.inspect(io)
      io << ", role_arn="
      io << "[REDACTED]"
      io << ", display_configuration="
      @display_configuration.inspect(io)
      io << ", application_started_at="
      @application_started_at.inspect(io)
      io << ", streaming_started_at="
      @streaming_started_at.inspect(io)
      io << ", streaming_ended_at="
      @streaming_ended_at.inspect(io)
      io << ">"
    end
  end

  class GetStreamUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    #
    # This is the stream group that owns the stream URL.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The unique identifier of the stream URL. Specify a stream URL ID or
    # Amazon Resource Name (ARN). Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamurl/sg-1AB2C3De4/su-1AB2C3De4`.
    # Example ID: `su-1AB2C3De4`.
    member stream_url_identifier : ::String, "StreamUrlIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "StreamUrlIdentifier"}

    define_shape_methods
  end

  class GetStreamUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the stream URL across all Amazon Web Services
    # Regions. Format is `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:streamurl/[stream group resource ID]/[stream URL resource
    # ID]`.
    member arn : ::String, "Arn", required: true

    # The unique identifier for the stream URL resource, for example
    # `su-1AB2C3De4`.
    member stream_url_id : ::String, "StreamUrlId"

    # The shareable stream URL. Distribute this URL to end users so that
    # they can start and play a stream session in a hosted web player. Treat
    # the stream URL as a secret. Anyone who has it can start a stream
    # session until the stream URL expires, is revoked, or reaches its usage
    # limit.
    member stream_url : ::String, "StreamUrl"

    # The current status of the stream URL. Possible statuses include the
    # following:
    #
    # - `ACTIVE`: The stream URL is valid and can start stream sessions.
    # - `EXPIRED`: The stream URL has passed its expiration time and can no
    #   longer start stream sessions.
    # - `REVOKED`: The stream URL was revoked and can no longer start stream
    #   sessions.
    # - `LIMIT_REACHED`: The stream URL has been used the maximum number of
    #   times and can no longer start stream sessions.
    member status : (AWS::GameLiftStreams::StreamUrlStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamUrlStatus

    # Additional information about why the stream URL is in its current
    # status. Amazon GameLift Streams populates this value when the status
    # is `REVOKED`. Possible values include the following:
    #
    # - `userRevoked`: You revoked the stream URL.
    # - `revokedAndTerminatingSessions`: You revoked the stream URL and
    #   Amazon GameLift Streams is ending its running stream sessions.
    # - `revokedAndSessionsTerminated`: You revoked the stream URL and its
    #   running stream sessions have ended.
    # - `streamGroupDeleted`: The stream group was deleted, which revoked
    #   the stream URL.
    # - `applicationDeleted`: The application was deleted, which revoked the
    #   stream URL.
    member status_reason : (AWS::GameLiftStreams::StreamUrlStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::StreamUrlStatusReason

    # The date and time when the stream URL expires and stops accepting new
    # stream sessions. Timestamps are expressed using in ISO8601 format,
    # such as: `2022-12-27T22:29:40+00:00` (UTC).
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of times the stream URL can start a stream session.
    member usage_limit : ::Int32, "UsageLimit"

    # The number of times the stream URL can still be used to start a stream
    # session.
    member remaining_uses : ::Int32, "RemainingUses"

    # The stream group that runs the stream sessions.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    member stream_group_arn : ::String, "StreamGroupArn"

    # The application that runs in the stream sessions.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member application_arn : ::String, "ApplicationArn"

    # The data transport protocol used for stream sessions started from this
    # stream URL.
    member protocol : (AWS::GameLiftStreams::Protocol | ::String), "Protocol", converter: AWS::GameLiftStreams::Converters::Protocol

    # The list of locations, in order of preference, where Amazon GameLift
    # Streams places the stream session. For a complete list of locations
    # that Amazon GameLift Streams supports, refer to [Regions, quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member locations : ::Array(::String), "Locations"

    # The maximum length of time, in seconds, that a stream session started
    # from this stream URL can run.
    member session_length_seconds : ::Int32, "SessionLengthSeconds"

    # The descriptive label for the stream URL.
    member description : ::String, "Description"

    # The command-line arguments passed to the application when a stream
    # session starts.
    member additional_launch_args : ::Array(::String), "AdditionalLaunchArgs"

    # The environment variables made available to the application when a
    # stream session starts.
    member additional_environment_variables : ::Hash(::String, ::String), "AdditionalEnvironmentVariables"

    # The Amazon Resource Name (ARN) of the IAM role that Amazon GameLift
    # Streams assumes during stream sessions started from this stream URL.
    # For more information, see [Provide AWS credentials to your streaming
    # application](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/session-credentials.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member role_arn : ::String, "RoleArn"

    # The display settings, such as resolution, for stream sessions started
    # from this stream URL.
    member display_configuration : AWS::GameLiftStreams::DisplayConfiguration, "DisplayConfiguration"

    # A list of the stream sessions that have been started through this
    # stream URL.
    member stream_sessions : ::Array(AWS::GameLiftStreams::StreamSessionSummary), "StreamSessions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", stream_url_id="
      @stream_url_id.inspect(io)
      io << ", stream_url="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", usage_limit="
      @usage_limit.inspect(io)
      io << ", remaining_uses="
      @remaining_uses.inspect(io)
      io << ", stream_group_arn="
      @stream_group_arn.inspect(io)
      io << ", application_arn="
      @application_arn.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", locations="
      @locations.inspect(io)
      io << ", session_length_seconds="
      @session_length_seconds.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", additional_launch_args="
      @additional_launch_args.inspect(io)
      io << ", additional_environment_variables="
      @additional_environment_variables.inspect(io)
      io << ", role_arn="
      io << "[REDACTED]"
      io << ", display_configuration="
      @display_configuration.inspect(io)
      io << ", stream_sessions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The service encountered an internal error and is unable to complete the
  # request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListApplicationShaderCachesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    # Example ID: `a-9ZY8X7Wv6`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class ListApplicationShaderCachesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of shader cache metadata for the specified Amazon
    # GameLift Streams application. Each item includes the shader cache
    # status, associated stream groups, and storage size.
    member items : ::Array(AWS::GameLiftStreams::ShaderCacheSummary), "Items"

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token that marks the start of the next set of results. Use this
    # token when you retrieve results as sequential pages. To get the first
    # page of results, omit a token value. To get the remaining pages,
    # provide the token returned with the previous result set.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to return. Use this parameter with `NextToken`
    # to return results in sequential pages. Default value is `25`.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of Amazon GameLift Streams applications that are
    # associated with the Amazon Web Services account in use. Each item
    # includes application metadata and status.
    member items : ::Array(AWS::GameLiftStreams::ApplicationSummary), "Items"

    # A token that marks the start of the next sequential page of results.
    # If an operation doesn't return a token, you've reached the end of the
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListStreamGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that marks the start of the next set of results. Use this
    # token when you retrieve results as sequential pages. To get the first
    # page of results, omit a token value. To get the remaining pages,
    # provide the token returned with the previous result set.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to return. Use this parameter with `NextToken`
    # to return results in sequential pages. Default value is `25`.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListStreamGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of Amazon GameLift Streams stream groups that are
    # associated with the Amazon Web Services account in use. Each item
    # includes stream group metadata and status, but doesn't include
    # capacity information.
    member items : ::Array(AWS::GameLiftStreams::StreamGroupSummary), "Items"

    # A token that marks the start of the next sequential page of results.
    # If an operation doesn't return a token, you've reached the end of the
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListStreamSessionsByAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter by the stream session status. You can specify one status in
    # each request to retrieve only sessions that are currently in that
    # status.
    member status : (AWS::GameLiftStreams::StreamSessionStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamSessionStatus, ignore_serialize: true, http: {location: :query, wire: "Status"}

    # Filter by the exported files status. You can specify one status in
    # each request to retrieve only sessions that currently have that
    # exported files status.
    member export_files_status : (AWS::GameLiftStreams::ExportFilesStatus | ::String), "ExportFilesStatus", converter: AWS::GameLiftStreams::Converters::ExportFilesStatus, ignore_serialize: true, http: {location: :query, wire: "ExportFilesStatus"}

    # The token that marks the start of the next set of results. Use this
    # token when you retrieve results as sequential pages. To get the first
    # page of results, omit a token value. To get the remaining pages,
    # provide the token returned with the previous result set.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to return. Use this parameter with `NextToken`
    # to return results in sequential pages. Default value is `25`.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListStreamSessionsByAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of Amazon GameLift Streams stream sessions that are
    # associated with a stream group and returned in response to a list
    # request. Each item includes stream session metadata and status.
    member items : ::Array(AWS::GameLiftStreams::StreamSessionSummary), "Items"

    # A token that marks the start of the next sequential page of results.
    # If an operation doesn't return a token, you've reached the end of the
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListStreamSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter by the stream session status. You can specify one status in
    # each request to retrieve only sessions that are currently in that
    # status.
    member status : (AWS::GameLiftStreams::StreamSessionStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamSessionStatus, ignore_serialize: true, http: {location: :query, wire: "Status"}

    # Filter by the exported files status. You can specify one status in
    # each request to retrieve only sessions that currently have that
    # exported files status.
    #
    # Exported files can be in one of the following states:
    #
    # - `SUCCEEDED`: The exported files are successfully stored in an S3
    #   bucket.
    # - `FAILED`: The session ended but Amazon GameLift Streams couldn't
    #   collect and upload the files to S3.
    # - `PENDING`: Either the stream session is still in progress, or
    #   uploading the exported files to the S3 bucket is in progress.
    member export_files_status : (AWS::GameLiftStreams::ExportFilesStatus | ::String), "ExportFilesStatus", converter: AWS::GameLiftStreams::Converters::ExportFilesStatus, ignore_serialize: true, http: {location: :query, wire: "ExportFilesStatus"}

    # The token that marks the start of the next set of results. Use this
    # token when you retrieve results as sequential pages. To get the first
    # page of results, omit a token value. To get the remaining pages,
    # provide the token returned with the previous result set.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to return. Use this parameter with `NextToken`
    # to return results in sequential pages. Default value is `25`.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # **Required.**
    # The unique identifier of a Amazon GameLift Streams stream group to
    # retrieve the stream session for. You can use either the stream group
    # ID or the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html).
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class ListStreamSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of Amazon GameLift Streams stream sessions that are
    # associated with a stream group and returned in response to a list
    # request. Each item includes stream session metadata and status.
    member items : ::Array(AWS::GameLiftStreams::StreamSessionSummary), "Items"

    # A token that marks the start of the next sequential page of results.
    # If an operation doesn't return a token, you've reached the end of the
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListStreamUrlsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the list to stream URLs with the specified status.
    #
    # - `ACTIVE`: The stream URL is valid and can start stream sessions.
    # - `EXPIRED`: The stream URL has passed its expiration time and can no
    #   longer start stream sessions.
    # - `REVOKED`: The stream URL was revoked and can no longer start stream
    #   sessions.
    # - `LIMIT_REACHED`: The stream URL has been used the maximum number of
    #   times and can no longer start stream sessions.
    member status : (AWS::GameLiftStreams::StreamUrlStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamUrlStatus, ignore_serialize: true, http: {location: :query, wire: "Status"}

    # Filters the list to stream URLs that belong to the specified stream
    # group.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member stream_group_identifier : ::String, "StreamGroupIdentifier", ignore_serialize: true, http: {location: :query, wire: "StreamGroupIdentifier"}

    # The token that marks the start of the next set of results. Use this
    # token when you retrieve results as sequential pages. To get the first
    # page of results, omit a token value. To get the remaining pages,
    # provide the token returned with the previous result set.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return per page. Valid values are
    # 1-100. The default is 25.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListStreamUrlsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of stream URL summaries. Each summary includes the
    # identity, status, and usage of the stream URL, but not its full
    # configuration.
    member items : ::Array(AWS::GameLiftStreams::StreamUrlSummary), "Items"

    # A token that marks the start of the next sequential page of results.
    # If an operation doesn't return a token, you've reached the end of the
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that you want to retrieve tags for. To get an Amazon GameLift Streams
    # resource ARN, call a List or Get operation for the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of tags that have been assigned to the specified
    # resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Configuration settings that define a stream group's stream capacity for
  # a location. When configuring a location for the first time, you must
  # specify a numeric value for at least one of the two capacity types. To
  # update the capacity for an existing stream group, call
  # [UpdateStreamGroup](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_UpdateStreamGroup.html).
  # To add a new location and specify its capacity, call
  # [AddStreamGroupLocations](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_AddStreamGroupLocations.html).
  #
  # When you modify capacity for an existing location, always specify
  # `AlwaysOnCapacity`, `MaximumCapacity`, and `TargetIdleCapacity` in the
  # same request. If you omit one or more of these values, the service
  # applies internal defaults for the missing values. These defaults might
  # not match what you intend.
  class LocationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A location's name. For example, `us-east-1`. For a complete list of
    # locations that Amazon GameLift Streams supports, refer to [Regions,
    # quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member location_name : ::String, "LocationName", required: true

    # This setting, if non-zero, indicates minimum streaming capacity which
    # is allocated to you and is never released back to the service. You pay
    # for this base level of capacity at all times, whether used or idle.
    member always_on_capacity : ::Int32, "AlwaysOnCapacity"

    # **Deprecated since 2025-12-17.** This input field is deprecated in
    # favor of explicit MaximumCapacity values.
    #
    # This field is deprecated. Use `MaximumCapacity` instead. This
    # parameter cannot be used with `MaximumCapacity` or
    # `TargetIdleCapacity` in the same location configuration.
    #
    # The streaming capacity that Amazon GameLift Streams can allocate in
    # response to stream requests, and then de-allocate when the session has
    # terminated. This offers a cost control measure at the expense of a
    # greater startup time (typically under 5 minutes). Default is 0 when
    # creating a stream group or adding a location.
    member on_demand_capacity : ::Int32, "OnDemandCapacity"

    # This indicates idle capacity which the service pre-allocates and holds
    # for you in anticipation of future activity. This helps to insulate
    # your users from capacity-allocation delays. You pay for capacity which
    # is held in this intentional idle state.
    member target_idle_capacity : ::Int32, "TargetIdleCapacity"

    # This indicates the maximum capacity that the service can allocate for
    # you. Newly created streams may take a few minutes to start. Capacity
    # is released back to the service when idle. You pay for capacity that
    # is allocated to you until it is released.
    member maximum_capacity : ::Int32, "MaximumCapacity"

    # Configuration for connecting the stream group to resources in your
    # Amazon VPC using AWS Transit Gateway. This setting is optional. If
    # specified, Amazon GameLift Streams creates a Transit Gateway to enable
    # private network connectivity between the service VPC and your VPC. The
    # VPC ID cannot be changed after the stream group is created, but you
    # can update the CIDR blocks by calling
    # [UpdateStreamGroup](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_UpdateStreamGroup.html).
    member vpc_transit_configuration : AWS::GameLiftStreams::VpcTransitConfiguration, "VpcTransitConfiguration"

    define_shape_methods
  end

  # Represents a location and its corresponding stream capacity and status.
  class LocationState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A location's name. For example, `us-east-1`. For a complete list of
    # locations that Amazon GameLift Streams supports, refer to [Regions,
    # quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member location_name : ::String, "LocationName"

    # This value is set of locations, including their name, current status,
    # and capacities.
    #
    # A location can be in one of the following states:
    #
    # - `ACTIVATING`: Amazon GameLift Streams is preparing the location. You
    #   cannot stream from, scale the capacity of, or remove this location
    #   yet.
    # - `ACTIVE`: The location is provisioned with initial capacity. You can
    #   now stream from, scale the capacity of, or remove this location.
    # - `ERROR`: Amazon GameLift Streams failed to set up this location. The
    #   `StatusReason` field describes the error. You can remove this
    #   location and try to add it again.
    # - `REMOVING`: Amazon GameLift Streams is working to remove this
    #   location. This will release all provisioned capacity for this
    #   location in this stream group.
    member status : (AWS::GameLiftStreams::StreamGroupLocationStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamGroupLocationStatus

    # This setting, if non-zero, indicates minimum streaming capacity which
    # is allocated to you and is never released back to the service. You pay
    # for this base level of capacity at all times, whether used or idle.
    member always_on_capacity : ::Int32, "AlwaysOnCapacity"

    # The streaming capacity that Amazon GameLift Streams can allocate in
    # response to stream requests, and then de-allocate when the session has
    # terminated. This offers a cost control measure at the expense of a
    # greater startup time (typically under 5 minutes). Default is 0 when
    # creating a stream group or adding a location.
    member on_demand_capacity : ::Int32, "OnDemandCapacity"

    # This indicates idle capacity which the service pre-allocates and holds
    # for you in anticipation of future activity. This helps to insulate
    # your users from capacity-allocation delays. You pay for capacity which
    # is held in this intentional idle state.
    member target_idle_capacity : ::Int32, "TargetIdleCapacity"

    # This indicates the maximum capacity that the service can allocate for
    # you. Newly created streams may take a few minutes to start. Capacity
    # is released back to the service when idle. You pay for capacity that
    # is allocated to you until it is released.
    member maximum_capacity : ::Int32, "MaximumCapacity"

    # This value is the always-on capacity that you most recently requested
    # for a stream group. You request capacity separately for each location
    # in a stream group. In response to an increase in requested capacity,
    # Amazon GameLift Streams attempts to provision compute resources to
    # make the stream group's allocated capacity meet requested capacity.
    # When always-on capacity is decreased, it can take a few minutes to
    # deprovision allocated capacity to match the requested capacity.
    member requested_capacity : ::Int32, "RequestedCapacity"

    # This value is the stream capacity that Amazon GameLift Streams has
    # provisioned in a stream group that can respond immediately to stream
    # requests. It includes resources that are currently streaming and
    # resources that are idle and ready to respond to stream requests. When
    # target-idle capacity is configured, the idle resources include the
    # capacity buffer maintained beyond ongoing sessions. You pay for this
    # capacity whether it's in use or not. After making changes to capacity,
    # it can take a few minutes for the allocated capacity count to reflect
    # the change while compute resources are allocated or deallocated.
    # Similarly, when allocated on-demand capacity is no longer needed, it
    # can take a few minutes for Amazon GameLift Streams to spin down the
    # allocated capacity.
    member allocated_capacity : ::Int32, "AllocatedCapacity"

    # This value is the amount of allocated capacity that is not currently
    # streaming. It represents the stream group's ability to respond
    # immediately to new stream requests with near-instant startup time.
    member idle_capacity : ::Int32, "IdleCapacity"

    # The CIDR block of the service VPC for this location. Add this CIDR
    # block to your VPC route table to enable traffic routing through the
    # Transit Gateway.
    member internal_vpc_ipv4_cidr_block : ::String, "InternalVpcIpv4CidrBlock"

    # The VPC transit configuration for this location, including the Transit
    # Gateway details needed to complete the VPC attachment setup.
    member vpc_transit_configuration : AWS::GameLiftStreams::VpcTransitConfigurationResponse, "VpcTransitConfiguration"

    define_shape_methods
  end

  # Configuration settings for sharing the stream session's performance
  # stats with the client
  class PerformanceStatsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Performance stats for the session are streamed to the client when set
    # to `true`. Defaults to `false`.
    member shared_with_client : ::Bool, "SharedWithClient"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::Protocol, Protocol,
    {Webrtc, "WebRTC", ""},
  )

  class RemoveStreamGroupLocationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A stream group to remove the specified locations from.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # A set of locations to remove this stream group. For example,
    # `us-east-1`.
    #
    # For a complete list of locations that Amazon GameLift Streams
    # supports, refer to [Regions, quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member locations : ::Array(::String), "Locations", ignore_serialize: true, required: true, http: {location: :query, wire: "locations", list: true}

    define_shape_methods
  end

  # Represents the status of the replication of an application to a
  # location. An application cannot be streamed from a location until it has
  # finished replicating there.
  class ReplicationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A location's name. For example, `us-east-1`. For a complete list of
    # locations that Amazon GameLift Streams supports, refer to [Regions,
    # quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member location : ::String, "Location"

    # The current status of the replication process.
    member status : (AWS::GameLiftStreams::ReplicationStatusType | ::String), "Status", converter: AWS::GameLiftStreams::Converters::ReplicationStatusType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::ReplicationStatusType, ReplicationStatusType,
    {Replicating, "REPLICATING", ""},
    {Completed, "COMPLETED", ""},
  )

  # Contains the width and height dimensions, in pixels, that define the
  # resolution of the stream session's virtual monitor. The total number of
  # pixels (width × height) must not exceed 2,073,600 (equivalent to 1920
  # × 1080).
  class Resolution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The width of the stream session's virtual monitor, in pixels. The
    # value must be an even number.
    member width : ::Int32, "Width", required: true

    # **Required.**
    # The height of the stream session's virtual monitor, in pixels. The
    # value must be an even number.
    member height : ::Int32, "Height", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource specified in the request was not found. Correct the request
  # before you try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::RevocationMode, RevocationMode,
    {RevokeUrl, "REVOKE_URL", ""},
    {RevokeAndTerminateSessions, "REVOKE_AND_TERMINATE_SESSIONS", ""},
  )

  class RevokeStreamUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    #
    # This is the stream group that owns the stream URL.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The unique identifier of the stream URL to revoke. Specify a stream
    # URL ID or Amazon Resource Name (ARN). Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamurl/sg-1AB2C3De4/su-1AB2C3De4`.
    # Example ID: `su-1AB2C3De4`.
    member stream_url_identifier : ::String, "StreamUrlIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "StreamUrlIdentifier"}

    # Controls what happens to running stream sessions when you revoke the
    # stream URL. If you do not specify a value, the default is
    # `REVOKE_URL`. Possible values include the following:
    #
    # - `REVOKE_URL`: Stops the stream URL from starting new stream
    #   sessions. Running sessions continue until they end.
    # - `REVOKE_AND_TERMINATE_SESSIONS`: Stops new stream sessions and ends
    #   any running stream sessions.
    member revocation_mode : (AWS::GameLiftStreams::RevocationMode | ::String), "RevocationMode", converter: AWS::GameLiftStreams::Converters::RevocationMode

    define_shape_methods
  end

  # Configuration settings that identify the operating system for an
  # application resource. This can also include a compatibility layer and
  # other drivers.
  #
  # A runtime environment can be one of the following:
  #
  # - For Linux applications Ubuntu 22.04 LTS (`Type=UBUNTU,
  #   Version=22_04_LTS`)
  #
  # For Windows applications
  #
  # - Microsoft Windows Server 2022 Base (`Type=WINDOWS, Version=2022`)
  # - Proton 10.0-4 (`Type=PROTON, Version=20260204`)
  # - Proton 9.0-2 (`Type=PROTON, Version=20250516`)
  # - Proton 8.0-5 (`Type=PROTON, Version=20241007`)
  # - Proton 8.0-2c (`Type=PROTON, Version=20230704`)
  class RuntimeEnvironment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operating system and other drivers. For Proton, this also includes
    # the Proton compatibility layer.
    member type_ : (AWS::GameLiftStreams::RuntimeEnvironmentType | ::String), "Type", converter: AWS::GameLiftStreams::Converters::RuntimeEnvironmentType, required: true

    # **Required.**
    # Versioned container environment for the application operating system.
    member version : ::String, "Version", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::RuntimeEnvironmentType, RuntimeEnvironmentType,
    {Proton, "PROTON", ""},
    {Windows, "WINDOWS", ""},
    {Ubuntu, "UBUNTU", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request would cause the resource to exceed an allowed service quota.
  # Resolve the issue before you try again.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::ShaderCacheStatus, ShaderCacheStatus,
    {Initialized, "INITIALIZED", ""},
    {Processing, "PROCESSING", ""},
    {Ready, "READY", ""},
    {Deleting, "DELETING", ""},
    {Error, "ERROR", ""},
  )

  # Describes a shader cache associated with an Amazon GameLift Streams
  # application.
  class ShaderCacheSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the shader cache, formatted as a 32-character
    # hexadecimal string. Format is `1271e693c50b940e228582f1ccdd4e27`.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member application_arn : ::String, "ApplicationArn", required: true

    # The current status of the shader cache. Possible statuses include the
    # following:
    #
    # - `INITIALIZED`: Amazon GameLift Streams received the request and is
    #   preparing the shader cache.
    # - `PROCESSING`: Amazon GameLift Streams is replicating the shader
    #   cache to the streaming locations in the associated stream groups.
    # - `READY`: The shader cache is replicated and available for use in
    #   stream sessions.
    # - `DELETING`: Amazon GameLift Streams is deleting the shader cache.
    # - `ERROR`: An error occurred during shader cache processing. Create a
    #   new shader cache to try again.
    member status : (AWS::GameLiftStreams::ShaderCacheStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::ShaderCacheStatus

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The total storage used by all compiled shader files in this shader
    # cache, in bytes.
    member storage_bytes : ::Int64, "StorageBytes"

    # The stream groups compatible with this shader cache. Compatibility is
    # based on GPU type and GPU driver version. For more information on
    # shader cache compatibility, see [Shader
    # caches](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/shader-caches.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    #
    # This value is a set of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identify stream group resources. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    member associated_stream_groups : ::Array(::String), "AssociatedStreamGroups"

    define_shape_methods
  end

  class StartStreamSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier that represents a client request. The request is
    # idempotent, which ensures that an API request completes only once.
    # When users send a request, Amazon GameLift Streams automatically
    # populates this field.
    member client_token : ::String, "ClientToken"

    # A human-readable label for the stream session. You can update this
    # value later.
    member description : ::String, "Description"

    # **Required.**
    # The stream group to run this stream session with.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The data transport protocol to use for the stream session.
    member protocol : (AWS::GameLiftStreams::Protocol | ::String), "Protocol", converter: AWS::GameLiftStreams::Converters::Protocol, required: true

    # **Required.**
    # A WebRTC ICE offer string to use when initializing a WebRTC
    # connection. Typically, the offer is a very long JSON string. Provide
    # the string as a text value in quotes.
    #
    # Amazon GameLift Streams also supports setting the field to
    # "NO_CLIENT_CONNECTION". This will create a session without needing any
    # browser request or Web SDK integration. The session starts up as usual
    # and waits for a reconnection from a browser, which is accomplished
    # using
    # [CreateStreamSessionConnection](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_CreateStreamSessionConnection.html).
    member signal_request : ::String, "SignalRequest", required: true

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    # Example ID: `a-9ZY8X7Wv6`.
    member application_identifier : ::String, "ApplicationIdentifier", required: true

    # An opaque, unique identifier for an end-user, defined by the
    # developer.
    member user_id : ::String, "UserId"

    # A list of locations, in order of priority, where you want Amazon
    # GameLift Streams to start a stream from. For example, `us-east-1`.
    # Amazon GameLift Streams selects the location with the next available
    # capacity to start a single stream session in. If this value is empty,
    # Amazon GameLift Streams attempts to start a stream session in the
    # primary location.
    #
    # For a complete list of locations that Amazon GameLift Streams
    # supports, refer to [Regions, quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member locations : ::Array(::String), "Locations"

    # Length of time (in seconds) that Amazon GameLift Streams should wait
    # for a client to connect or reconnect to the stream session. Applies to
    # both connection and reconnection scenarios. This time span starts when
    # the stream session reaches `ACTIVE` state. If no client connects
    # before the timeout, Amazon GameLift Streams terminates the stream
    # session. Default value is 120.
    member connection_timeout_seconds : ::Int32, "ConnectionTimeoutSeconds"

    # The maximum duration of a session. Amazon GameLift Streams will
    # automatically terminate a session after this amount of time has
    # elapsed, regardless of any existing client connections. Default value
    # is 43200 (12 hours).
    member session_length_seconds : ::Int32, "SessionLengthSeconds"

    # A list of CLI arguments that are sent to the streaming server when a
    # stream session launches. You can use this to configure the application
    # or stream session details. You can also provide custom arguments that
    # Amazon GameLift Streams passes to your game client.
    #
    # `AdditionalEnvironmentVariables` and `AdditionalLaunchArgs` have
    # similar purposes. `AdditionalEnvironmentVariables` passes data using
    # environment variables; while `AdditionalLaunchArgs` passes data using
    # command-line arguments.
    member additional_launch_args : ::Array(::String), "AdditionalLaunchArgs"

    # A set of options that you can use to control the stream session
    # runtime environment, expressed as a set of key-value pairs. You can
    # use this to configure the application or stream session details. You
    # can also provide custom environment variables that Amazon GameLift
    # Streams passes to your game client.
    #
    # **Note:**
    #
    # If you want to debug your application with environment variables, we
    # recommend that you do so in a local environment outside of Amazon
    # GameLift Streams. For more information, refer to the Compatibility
    # Guidance in the troubleshooting section of the Developer Guide.
    #
    # `AdditionalEnvironmentVariables` and `AdditionalLaunchArgs` have
    # similar purposes. `AdditionalEnvironmentVariables` passes data using
    # environment variables; while `AdditionalLaunchArgs` passes data using
    # command-line arguments.
    member additional_environment_variables : ::Hash(::String, ::String), "AdditionalEnvironmentVariables"

    # Configuration settings for sharing the stream session's performance
    # stats with the client
    member performance_stats_configuration : AWS::GameLiftStreams::PerformanceStatsConfiguration, "PerformanceStatsConfiguration"

    # The ARN of an AWS Identity and Access Management (IAM) role that
    # Amazon GameLift Streams assumes on your behalf during the stream
    # session. The role grants Amazon GameLift Streams permission to obtain
    # temporary credentials for your application. The role's trust policy
    # must allow the `gameliftstreams.amazonaws.com` service principal to
    # assume it. The role name must start with `GameLiftStreams-`.
    member role_arn : ::String, "RoleArn"

    # The configuration for the stream session's virtual monitor, including
    # the resolution settings.
    #
    # If not specified, Amazon GameLift Streams uses the default resolution
    # of 1920 × 1080.
    member display_configuration : AWS::GameLiftStreams::DisplayConfiguration, "DisplayConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", signal_request="
      io << "[REDACTED]"
      io << ", application_identifier="
      @application_identifier.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", locations="
      @locations.inspect(io)
      io << ", connection_timeout_seconds="
      @connection_timeout_seconds.inspect(io)
      io << ", session_length_seconds="
      @session_length_seconds.inspect(io)
      io << ", additional_launch_args="
      @additional_launch_args.inspect(io)
      io << ", additional_environment_variables="
      @additional_environment_variables.inspect(io)
      io << ", performance_stats_configuration="
      @performance_stats_configuration.inspect(io)
      io << ", role_arn="
      io << "[REDACTED]"
      io << ", display_configuration="
      @display_configuration.inspect(io)
      io << ">"
    end
  end

  class StartStreamSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that's assigned to a stream session resource. When combined with the
    # stream group resource ID, this value uniquely identifies the stream
    # session across all Amazon Web Services Regions. Format is
    # `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:streamsession/[stream group resource ID]/[stream session
    # resource ID]`.
    member arn : ::String, "Arn"

    # A human-readable label for the stream session. You can update this
    # value at any time.
    member description : ::String, "Description"

    # The unique identifier for the Amazon GameLift Streams stream group
    # that is hosting the stream session. Format example: `sg-1AB2C3De4`.
    member stream_group_id : ::String, "StreamGroupId"

    # An opaque, unique identifier for an end-user, defined by the
    # developer.
    member user_id : ::String, "UserId"

    # The current status of the stream session. A stream session is ready
    # for a client to connect when in `ACTIVE` status.
    #
    # - `ACTIVATING`: The stream session is starting and preparing to
    #   stream.
    # - `ACTIVE`: The stream session is ready and waiting for a client
    #   connection. A client has `ConnectionTimeoutSeconds` (specified in
    #   `StartStreamSession`) from when the session reaches `ACTIVE` state
    #   to establish a connection. If no client connects within this
    #   timeframe, the session automatically terminates.
    # - `CONNECTED`: The stream session has a connected client. A session
    #   will automatically terminate if there is no user input for 60
    #   minutes, or if the maximum length of a session specified by
    #   `SessionLengthSeconds` in `StartStreamSession` is exceeded.
    # - `ERROR`: The stream session failed to activate. See `StatusReason`
    #   (returned by `GetStreamSession` and `StartStreamSession`) for more
    #   information.
    # - `PENDING_CLIENT_RECONNECTION`: A client has recently disconnected
    #   and the stream session is waiting for the client to reconnect. A
    #   client has `ConnectionTimeoutSeconds` (specified in
    #   `StartStreamSession`) from when the session reaches
    #   `PENDING_CLIENT_RECONNECTION` state to re-establish a connection. If
    #   no client connects within this timeframe, the session automatically
    #   terminates.
    # - `RECONNECTING`: A client has initiated a reconnect to a session that
    #   was in `PENDING_CLIENT_RECONNECTION` state.
    # - `TERMINATING`: The stream session is ending.
    # - `TERMINATED`: The stream session has ended.
    member status : (AWS::GameLiftStreams::StreamSessionStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamSessionStatus

    # A short description of the reason the stream session is in `ERROR`
    # status or `TERMINATED` status.
    #
    # `ERROR` status reasons:
    #
    # - `applicationLogS3DestinationError`: Could not write the application
    #   log to the Amazon S3 bucket that is configured for the streaming
    #   application. Make sure the bucket still exists.
    # - `internalError`: An internal service error occurred. Start a new
    #   stream session to continue streaming.
    # - `invalidSignalRequest`: The WebRTC signal request that was sent is
    #   not valid. When starting or reconnecting to a stream session, use
    #   `generateSignalRequest` in the Amazon GameLift Streams Web SDK to
    #   generate a new signal request.
    # - `placementTimeout`: Amazon GameLift Streams could not find available
    #   stream capacity to start a stream session. Increase the stream
    #   capacity in the stream group or wait until capacity becomes
    #   available.
    #
    # `TERMINATED` status reasons:
    #
    # - `apiTerminated`: The stream session was terminated by an API call to
    #   [TerminateStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_TerminateStreamSession.html).
    # - `applicationExit`: The streaming application exited or crashed. The
    #   stream session was terminated because the application is no longer
    #   running.
    # - `connectionTimeout`: The stream session was terminated because the
    #   client failed to connect within the connection timeout period
    #   specified by `ConnectionTimeoutSeconds`.
    # - `maxSessionLengthTimeout`: The stream session was terminated because
    #   it exceeded the maximum session length timeout period specified by
    #   `SessionLengthSeconds`.
    # - `reconnectionTimeout`: The stream session was terminated because the
    #   client failed to reconnect within the reconnection timeout period
    #   specified by `ConnectionTimeoutSeconds` after losing connection.
    member status_reason : (AWS::GameLiftStreams::StreamSessionStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::StreamSessionStatusReason

    # The data transfer protocol in use with the stream session.
    member protocol : (AWS::GameLiftStreams::Protocol | ::String), "Protocol", converter: AWS::GameLiftStreams::Converters::Protocol

    # The location where Amazon GameLift Streams hosts and streams your
    # application. For example, `us-east-1`. For a complete list of
    # locations that Amazon GameLift Streams supports, refer to [Regions,
    # quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member location : ::String, "Location"

    # The WebRTC ICE offer string that a client generates to initiate a
    # connection to the stream session.
    member signal_request : ::String, "SignalRequest"

    # The WebRTC answer string that the stream server generates in response
    # to the `SignalRequest`.
    member signal_response : ::String, "SignalResponse"

    # The length of time that Amazon GameLift Streams should wait for a
    # client to connect or reconnect to the stream session. This time span
    # starts when the stream session reaches `ACTIVE` or
    # `PENDING_CLIENT_RECONNECTION` state. If no client connects (or
    # reconnects) before the timeout, Amazon GameLift Streams terminates the
    # stream session.
    member connection_timeout_seconds : ::Int32, "ConnectionTimeoutSeconds"

    # The maximum duration of a session. Amazon GameLift Streams will
    # automatically terminate a session after this amount of time has
    # elapsed, regardless of any existing client connections.
    member session_length_seconds : ::Int32, "SessionLengthSeconds"

    # A list of CLI arguments that are sent to the streaming server when a
    # stream session launches. You can use this to configure the application
    # or stream session details. You can also provide custom arguments that
    # Amazon GameLift Streams passes to your game client.
    #
    # `AdditionalEnvironmentVariables` and `AdditionalLaunchArgs` have
    # similar purposes. `AdditionalEnvironmentVariables` passes data using
    # environment variables; while `AdditionalLaunchArgs` passes data using
    # command-line arguments.
    member additional_launch_args : ::Array(::String), "AdditionalLaunchArgs"

    # A set of options that you can use to control the stream session
    # runtime environment, expressed as a set of key-value pairs. You can
    # use this to configure the application or stream session details. You
    # can also provide custom environment variables that Amazon GameLift
    # Streams passes to your game client.
    #
    # **Note:**
    #
    # If you want to debug your application with environment variables, we
    # recommend that you do so in a local environment outside of Amazon
    # GameLift Streams. For more information, refer to the Compatibility
    # Guidance in the troubleshooting section of the Developer Guide.
    #
    # `AdditionalEnvironmentVariables` and `AdditionalLaunchArgs` have
    # similar purposes. `AdditionalEnvironmentVariables` passes data using
    # environment variables; while `AdditionalLaunchArgs` passes data using
    # command-line arguments.
    member additional_environment_variables : ::Hash(::String, ::String), "AdditionalEnvironmentVariables"

    # The performance stats configuration for the stream session
    member performance_stats_configuration : AWS::GameLiftStreams::PerformanceStatsConfiguration, "PerformanceStatsConfiguration"

    # Access location for log files that your content generates during a
    # stream session. These log files are uploaded to cloud storage location
    # at the end of a stream session. The Amazon GameLift Streams
    # application resource defines which log files to upload.
    member log_file_location_uri : ::String, "LogFileLocationUri"

    # The URL of an S3 bucket that stores Amazon GameLift Streams WebSDK
    # files. The URL is used to establish connection with the client.
    member web_sdk_protocol_url : ::String, "WebSdkProtocolUrl"

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The application streaming in this session.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member application_arn : ::String, "ApplicationArn"

    # Provides details about the stream session's exported files.
    member export_files_metadata : AWS::GameLiftStreams::ExportFilesMetadata, "ExportFilesMetadata"

    # The ARN of the AWS Identity and Access Management (IAM) role that
    # Amazon GameLift Streams assumes on behalf of your application during
    # the stream session.
    member role_arn : ::String, "RoleArn"

    # The configuration for the stream session's virtual monitor.
    member display_configuration : AWS::GameLiftStreams::DisplayConfiguration, "DisplayConfiguration"

    # A timestamp that indicates when the application launched for this
    # stream session. Timestamps are expressed using in ISO8601 format, such
    # as: `2022-12-27T22:29:40+00:00` (UTC).
    member application_started_at : ::Time, "ApplicationStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when streaming started for this stream
    # session, which is when a client connected to the stream session.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member streaming_started_at : ::Time, "StreamingStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when streaming ended for this stream
    # session. Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member streaming_ended_at : ::Time, "StreamingEndedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", stream_group_id="
      @stream_group_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", signal_request="
      io << "[REDACTED]"
      io << ", signal_response="
      io << "[REDACTED]"
      io << ", connection_timeout_seconds="
      @connection_timeout_seconds.inspect(io)
      io << ", session_length_seconds="
      @session_length_seconds.inspect(io)
      io << ", additional_launch_args="
      @additional_launch_args.inspect(io)
      io << ", additional_environment_variables="
      @additional_environment_variables.inspect(io)
      io << ", performance_stats_configuration="
      @performance_stats_configuration.inspect(io)
      io << ", log_file_location_uri="
      @log_file_location_uri.inspect(io)
      io << ", web_sdk_protocol_url="
      @web_sdk_protocol_url.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", application_arn="
      @application_arn.inspect(io)
      io << ", export_files_metadata="
      @export_files_metadata.inspect(io)
      io << ", role_arn="
      io << "[REDACTED]"
      io << ", display_configuration="
      @display_configuration.inspect(io)
      io << ", application_started_at="
      @application_started_at.inspect(io)
      io << ", streaming_started_at="
      @streaming_started_at.inspect(io)
      io << ", streaming_ended_at="
      @streaming_ended_at.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::StreamClass, StreamClass,
    {Gen4nHigh, "gen4n_high", ""},
    {Gen4nUltra, "gen4n_ultra", ""},
    {Gen4nWin2022, "gen4n_win2022", ""},
    {Gen5nHigh, "gen5n_high", ""},
    {Gen5nUltra, "gen5n_ultra", ""},
    {Gen5nWin2022, "gen5n_win2022", ""},
    {Gen6nSmall, "gen6n_small", ""},
    {Gen6nMedium, "gen6n_medium", ""},
    {Gen6nHigh, "gen6n_high", ""},
    {Gen6nUltra, "gen6n_ultra", ""},
    {Gen6nUltraWin2022, "gen6n_ultra_win2022", ""},
    {Gen6nPro, "gen6n_pro", ""},
    {Gen6nProWin2022, "gen6n_pro_win2022", ""},
    {Gen6nSmallWin2022, "gen6n_small_win2022", ""},
    {Gen6nMediumWin2022, "gen6n_medium_win2022", ""},
    {Gen6ePro, "gen6e_pro", ""},
    {Gen6eProWin2022, "gen6e_pro_win2022", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::StreamGroupLocationStatus, StreamGroupLocationStatus,
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {Error, "ERROR", ""},
    {Removing, "REMOVING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::StreamGroupStatus, StreamGroupStatus,
    {Activating, "ACTIVATING", ""},
    {UpdatingLocations, "UPDATING_LOCATIONS", ""},
    {Active, "ACTIVE", ""},
    {ActiveWithErrors, "ACTIVE_WITH_ERRORS", ""},
    {Error, "ERROR", ""},
    {Deleting, "DELETING", ""},
    {Expired, "EXPIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::StreamGroupStatusReason, StreamGroupStatusReason,
    {InternalError, "internalError", ""},
    {NoAvailableInstances, "noAvailableInstances", ""},
  )

  # Describes a Amazon GameLift Streams stream group resource for hosting
  # content streams. To retrieve additional stream group details, call
  # [GetStreamGroup](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetStreamGroup.html).
  class StreamGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    member arn : ::String, "Arn", required: true

    # An ID that uniquely identifies the stream group resource. Example ID:
    # `sg-1AB2C3De4`.
    member id : ::String, "Id"

    # A descriptive label for the stream group.
    member description : ::String, "Description"

    # Object that identifies the Amazon GameLift Streams application to
    # stream with this stream group.
    member default_application : AWS::GameLiftStreams::DefaultApplication, "DefaultApplication"

    # The target stream quality for the stream group.
    #
    # A stream class can be one of the following:
    #
    # - **`gen6n_pro_win2022` (NVIDIA, pro)** Supports applications with
    #   extremely high 3D scene complexity which require maximum resources.
    #   Runs applications on Microsoft Windows Server 2022 Base and supports
    #   DirectX 12. Compatible with Unreal Engine versions up through 5.6,
    #   32 and 64-bit applications, and anti-cheat technology. Powered by
    #   NVIDIA L4 Tensor Core GPUs. Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 64 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_pro` (NVIDIA, pro)** Supports applications with extremely
    # high 3D scene complexity which require maximum resources. Powered by
    # NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 64 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_ultra_win2022` (NVIDIA, ultra)** Supports applications with
    # high 3D scene complexity. Runs applications on Microsoft Windows
    # Server 2022 Base and supports DirectX 12. Compatible with Unreal
    # Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_ultra` (NVIDIA, ultra)** Supports applications with high 3D
    # scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 12 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen6n_medium` (NVIDIA, medium)** Supports applications with
    # moderate 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 2 vCPUs, 8 GB RAM, 6 GB VRAM
    # - Tenancy: Supports up to 4 concurrent stream sessions
    #
    # **`gen6n_small` (NVIDIA, small)** Supports applications with
    # lightweight 3D scene complexity and low CPU usage. Powered by NVIDIA
    # L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 1 vCPUs, 4 GB RAM, 2 GB VRAM
    # - Tenancy: Supports up to 12 concurrent stream sessions
    #
    # **`gen6n_medium_win2022` (NVIDIA, medium)** Supports applications with
    # low 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 6 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_small_win2022` (NVIDIA, small)** Supports applications with
    # low 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 2 vCPUs, 8 GB RAM, 3 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6e_pro_win2022` (NVIDIA, pro)** Supports applications with
    # extremely high 3D scene complexity which require maximum resources.
    # Runs applications on Microsoft Windows Server 2022 Base and supports
    # DirectX 12. Compatible with Unreal Engine versions up through 5.6, 32
    # and 64-bit applications, and anti-cheat technology. Powered by NVIDIA
    # L40S Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 128 GB RAM, 48 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6e_pro` (NVIDIA, pro)** Supports applications with extremely
    # high 3D scene complexity which require maximum resources. Powered by
    # NVIDIA L40S Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 128 GB RAM, 48 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen5n_win2022` (NVIDIA, ultra)** Supports applications with
    # extremely high 3D scene complexity. Runs applications on Microsoft
    # Windows Server 2022 Base and supports DirectX 12. Compatible with
    # Unreal Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen5n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 12 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen5n_ultra` (NVIDIA, ultra)** Supports applications with extremely
    # high 3D scene complexity. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen4n_win2022` (NVIDIA, ultra)** Supports applications with
    # extremely high 3D scene complexity. Runs applications on Microsoft
    # Windows Server 2022 Base and supports DirectX 12. Compatible with
    # Unreal Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 16 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen4n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 8 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen4n_ultra` (NVIDIA, ultra)** Supports applications with high 3D
    # scene complexity. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 16 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    member stream_class : (AWS::GameLiftStreams::StreamClass | ::String), "StreamClass", converter: AWS::GameLiftStreams::Converters::StreamClass

    # The current status of the stream group resource. Possible statuses
    # include the following:
    #
    # - `ACTIVATING`: The stream group is deploying and isn't ready to host
    #   streams.
    # - `ACTIVE`: The stream group is ready to host streams.
    # - `ACTIVE_WITH_ERRORS`: One or more locations in the stream group are
    #   in an error state. Verify the details of individual locations and
    #   remove any locations which are in error.
    # - `DELETING`: Amazon GameLift Streams is in the process of deleting
    #   the stream group.
    # - `ERROR`: An error occurred when the stream group deployed. See
    #   `StatusReason` (returned by `CreateStreamGroup`, `GetStreamGroup`,
    #   and `UpdateStreamGroup`) for more information.
    # - `EXPIRED`: The stream group is expired and can no longer host
    #   streams. This typically occurs when a stream group is 365 days old,
    #   as indicated by the value of `ExpiresAt`. Create a new stream group
    #   to resume streaming capabilities.
    # - `UPDATING_LOCATIONS`: One or more locations in the stream group are
    #   in the process of updating (either activating or deleting).
    member status : (AWS::GameLiftStreams::StreamGroupStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamGroupStatus

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which this stream group expires. Timestamps are expressed
    # using in ISO8601 format, such as: `2022-12-27T22:29:40+00:00` (UTC).
    # After this time, you will no longer be able to update this stream
    # group or use it to start stream sessions. Only Get and Delete
    # operations will work on an expired stream group.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct StreamSessionAccessNotReadyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The terminal connection to the stream session is not yet available. Wait
  # before retrying the request.
  class StreamSessionAccessNotReadyException < ServiceError
    json_error StreamSessionAccessNotReadyExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::StreamSessionStatus, StreamSessionStatus,
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {Connected, "CONNECTED", ""},
    {PendingClientReconnection, "PENDING_CLIENT_RECONNECTION", ""},
    {Reconnecting, "RECONNECTING", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::StreamSessionStatusReason, StreamSessionStatusReason,
    {InternalError, "internalError", ""},
    {InvalidSignalRequest, "invalidSignalRequest", ""},
    {PlacementTimeout, "placementTimeout", ""},
    {AppLogS3DestinationError, "applicationLogS3DestinationError", ""},
    {AssumeRoleFailed, "assumeRoleFailed", ""},
    {ApplicationExit, "applicationExit", ""},
    {ConnectionTimeout, "connectionTimeout", ""},
    {ReconnectionTimeout, "reconnectionTimeout", ""},
    {MaxSessionLengthTimeout, "maxSessionLengthTimeout", ""},
    {IdleTimeout, "idleTimeout", ""},
    {ApiTerminated, "apiTerminated", ""},
  )

  # Describes an Amazon GameLift Streams stream session. To retrieve
  # additional details for the stream session, call
  # [GetStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetStreamSession.html).
  class StreamSessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the stream session resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamsession/sg-1AB2C3De4/ABC123def4567`.
    member arn : ::String, "Arn"

    # An opaque, unique identifier for an end-user, defined by the
    # developer.
    member user_id : ::String, "UserId"

    # The current status of the stream session resource.
    #
    # - `ACTIVATING`: The stream session is starting and preparing to
    #   stream.
    # - `ACTIVE`: The stream session is ready and waiting for a client
    #   connection. A client has `ConnectionTimeoutSeconds` (specified in
    #   `StartStreamSession`) from when the session reaches `ACTIVE` state
    #   to establish a connection. If no client connects within this
    #   timeframe, the session automatically terminates.
    # - `CONNECTED`: The stream session has a connected client. A session
    #   will automatically terminate if there is no user input for 60
    #   minutes, or if the maximum length of a session specified by
    #   `SessionLengthSeconds` in `StartStreamSession` is exceeded.
    # - `ERROR`: The stream session failed to activate. See `StatusReason`
    #   (returned by `GetStreamSession` and `StartStreamSession`) for more
    #   information.
    # - `PENDING_CLIENT_RECONNECTION`: A client has recently disconnected
    #   and the stream session is waiting for the client to reconnect. A
    #   client has `ConnectionTimeoutSeconds` (specified in
    #   `StartStreamSession`) from when the session reaches
    #   `PENDING_CLIENT_RECONNECTION` state to re-establish a connection. If
    #   no client connects within this timeframe, the session automatically
    #   terminates.
    # - `RECONNECTING`: A client has initiated a reconnect to a session that
    #   was in `PENDING_CLIENT_RECONNECTION` state.
    # - `TERMINATING`: The stream session is ending.
    # - `TERMINATED`: The stream session has ended.
    member status : (AWS::GameLiftStreams::StreamSessionStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamSessionStatus

    # A short description of the reason the stream session is in `ERROR`
    # status or `TERMINATED` status.
    #
    # `ERROR` status reasons:
    #
    # - `applicationLogS3DestinationError`: Could not write the application
    #   log to the Amazon S3 bucket that is configured for the streaming
    #   application. Make sure the bucket still exists.
    # - `internalError`: An internal service error occurred. Start a new
    #   stream session to continue streaming.
    # - `invalidSignalRequest`: The WebRTC signal request that was sent is
    #   not valid. When starting or reconnecting to a stream session, use
    #   `generateSignalRequest` in the Amazon GameLift Streams Web SDK to
    #   generate a new signal request.
    # - `placementTimeout`: Amazon GameLift Streams could not find available
    #   stream capacity to start a stream session. Increase the stream
    #   capacity in the stream group or wait until capacity becomes
    #   available.
    #
    # `TERMINATED` status reasons:
    #
    # - `apiTerminated`: The stream session was terminated by an API call to
    #   [TerminateStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_TerminateStreamSession.html).
    # - `applicationExit`: The streaming application exited or crashed. The
    #   stream session was terminated because the application is no longer
    #   running.
    # - `connectionTimeout`: The stream session was terminated because the
    #   client failed to connect within the connection timeout period
    #   specified by `ConnectionTimeoutSeconds`.
    # - `maxSessionLengthTimeout`: The stream session was terminated because
    #   it exceeded the maximum session length timeout period specified by
    #   `SessionLengthSeconds`.
    # - `reconnectionTimeout`: The stream session was terminated because the
    #   client failed to reconnect within the reconnection timeout period
    #   specified by `ConnectionTimeoutSeconds` after losing connection.
    member status_reason : (AWS::GameLiftStreams::StreamSessionStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::StreamSessionStatusReason

    # The data transfer protocol in use with the stream session.
    member protocol : (AWS::GameLiftStreams::Protocol | ::String), "Protocol", converter: AWS::GameLiftStreams::Converters::Protocol

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member application_arn : ::String, "ApplicationArn"

    # Provides details about the stream session's exported files.
    member export_files_metadata : AWS::GameLiftStreams::ExportFilesMetadata, "ExportFilesMetadata"

    # The location where Amazon GameLift Streams hosts and streams your
    # application. For example, `us-east-1`. For a complete list of
    # locations that Amazon GameLift Streams supports, refer to [Regions,
    # quotas, and
    # limitations](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/regions-quotas.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    member location : ::String, "Location"

    # The ARN of the AWS Identity and Access Management (IAM) role that
    # Amazon GameLift Streams assumes on behalf of your application during
    # the stream session.
    member role_arn : ::String, "RoleArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", application_arn="
      @application_arn.inspect(io)
      io << ", export_files_metadata="
      @export_files_metadata.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", role_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::StreamUrlStatus, StreamUrlStatus,
    {Active, "ACTIVE", ""},
    {Expired, "EXPIRED", ""},
    {Revoked, "REVOKED", ""},
    {LimitReached, "LIMIT_REACHED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLiftStreams::StreamUrlStatusReason, StreamUrlStatusReason,
    {UserRevoked, "userRevoked", ""},
    {RevokedAndTerminatingSessions, "revokedAndTerminatingSessions", ""},
    {RevokedAndSessionsTerminated, "revokedAndSessionsTerminated", ""},
    {StreamGroupDeleted, "streamGroupDeleted", ""},
    {ApplicationDeleted, "applicationDeleted", ""},
  )

  # Describes a stream URL. This is a summary view that omits the full
  # configuration, such as launch arguments and display settings. To
  # retrieve the complete configuration, call
  # [GetStreamUrl](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetStreamUrl.html).
  class StreamUrlSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the stream URL across all Amazon Web Services
    # Regions. Format is `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:streamurl/[stream group resource ID]/[stream URL resource
    # ID]`.
    member arn : ::String, "Arn", required: true

    # The unique identifier for the stream URL resource, for example
    # `su-1AB2C3De4`.
    member stream_url_id : ::String, "StreamUrlId"

    # The shareable stream URL. Distribute this URL to end users so that
    # they can start and play a stream session in a hosted web player. Treat
    # the stream URL as a secret. Anyone who has it can start a stream
    # session until the stream URL expires, is revoked, or reaches its usage
    # limit.
    member stream_url : ::String, "StreamUrl"

    # The current status of the stream URL. Possible statuses include the
    # following:
    #
    # - `ACTIVE`: The stream URL is valid and can start stream sessions.
    # - `EXPIRED`: The stream URL has passed its expiration time and can no
    #   longer start stream sessions.
    # - `REVOKED`: The stream URL was revoked and can no longer start stream
    #   sessions.
    # - `LIMIT_REACHED`: The stream URL has been used the maximum number of
    #   times and can no longer start stream sessions.
    member status : (AWS::GameLiftStreams::StreamUrlStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamUrlStatus

    # Additional information about why the stream URL is in its current
    # status. Amazon GameLift Streams populates this value when the status
    # is `REVOKED`. Possible values include the following:
    #
    # - `userRevoked`: You revoked the stream URL.
    # - `revokedAndTerminatingSessions`: You revoked the stream URL and
    #   Amazon GameLift Streams is ending its running stream sessions.
    # - `revokedAndSessionsTerminated`: You revoked the stream URL and its
    #   running stream sessions have ended.
    # - `streamGroupDeleted`: The stream group was deleted, which revoked
    #   the stream URL.
    # - `applicationDeleted`: The application was deleted, which revoked the
    #   stream URL.
    member status_reason : (AWS::GameLiftStreams::StreamUrlStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::StreamUrlStatusReason

    # The date and time when the stream URL expires and stops accepting new
    # stream sessions. Timestamps are expressed using in ISO8601 format,
    # such as: `2022-12-27T22:29:40+00:00` (UTC).
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of times the stream URL can start a stream session.
    member usage_limit : ::Int32, "UsageLimit"

    # The number of times the stream URL can still be used to start a stream
    # session.
    member remaining_uses : ::Int32, "RemainingUses"

    # The stream group that runs the stream sessions.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    member stream_group_arn : ::String, "StreamGroupArn"

    # The application that runs in the stream sessions.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member application_arn : ::String, "ApplicationArn"

    # The maximum length of time, in seconds, that a stream session started
    # from this stream URL can run.
    member session_length_seconds : ::Int32, "SessionLengthSeconds"

    # The descriptive label for the stream URL.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", stream_url_id="
      @stream_url_id.inspect(io)
      io << ", stream_url="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", usage_limit="
      @usage_limit.inspect(io)
      io << ", remaining_uses="
      @remaining_uses.inspect(io)
      io << ", stream_group_arn="
      @stream_group_arn.inspect(io)
      io << ", application_arn="
      @application_arn.inspect(io)
      io << ", session_length_seconds="
      @session_length_seconds.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # of the Amazon GameLift Streams resource that you want to apply tags
    # to.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # A list of tags, in the form of key-value pairs, to assign to the
    # specified Amazon GameLift Streams resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TerminateStreamSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    #
    # The stream group that runs this stream session.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream session resource. Example
    # ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamsession/sg-1AB2C3De4/ABC123def4567`.
    # Example ID: `ABC123def4567`.
    member stream_session_identifier : ::String, "StreamSessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "StreamSessionIdentifier"}

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling. Retry the request
  # after the suggested wait time.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # of the Amazon GameLift Streams resource that you want to remove tags
    # from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # A list of tag keys to remove from the specified Amazon GameLift
    # Streams resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    # Example ID: `a-9ZY8X7Wv6`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # A human-readable label for the application.
    member description : ::String, "Description"

    # Locations of log files that your content generates during a stream
    # session. Enter path values that are relative to the
    # `ApplicationSourceUri` location, or relative to the user's home
    # directory when using a supported path variable. You can specify up to
    # 10 log paths. Each individual log file cannot exceed 50 MB in size.
    #
    # Each path can be a directory or an exact file path. When you specify a
    # directory, Amazon GameLift Streams collects only files with the
    # following extensions: `.txt`, `.log`, and `.utrace`. To collect files
    # with other extensions, specify the exact file path. The copy operation
    # is not performed recursively in subfolders.
    #
    # The following path variables are recognized when they appear as the
    # first component of a path: `%USERPROFILE%` (Windows and Proton),
    # `$HOME` or `~` (Linux). Use a path variable when your application
    # writes logs outside of the application directory.
    #
    # Amazon GameLift Streams uploads designated log files to the Amazon S3
    # bucket that you specify in `ApplicationLogOutputUri` at the end of a
    # stream session. To retrieve stored log files, call
    # [GetStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetStreamSession.html)
    # and get the `LogFileLocationUri`.
    member application_log_paths : ::Array(::String), "ApplicationLogPaths"

    # An Amazon S3 URI to a bucket where you would like Amazon GameLift
    # Streams to save application logs. Required if you specify one or more
    # `ApplicationLogPaths`.
    #
    # **Note:**
    #
    # The log bucket must have permissions that give Amazon GameLift Streams
    # access to write the log files. For more information, see [Application
    # log bucket permission
    # policy](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/applications.html#application-bucket-permission-template)
    # in the *Amazon GameLift Streams Developer Guide*.
    member application_log_output_uri : ::String, "ApplicationLogOutputUri"

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that's assigned to an application resource and uniquely identifies it
    # across all Amazon Web Services Regions. Format is
    # `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:application/[resource ID]`.
    member arn : ::String, "Arn", required: true

    # A human-readable label for the application. You can edit this value.
    member description : ::String, "Description"

    # Configuration settings that identify the operating system for an
    # application resource. This can also include a compatibility layer and
    # other drivers.
    #
    # A runtime environment can be one of the following:
    #
    # - For Linux applications Ubuntu 22.04 LTS (`Type=UBUNTU,
    #   Version=22_04_LTS`)
    #
    # For Windows applications
    #
    # - Microsoft Windows Server 2022 Base (`Type=WINDOWS, Version=2022`)
    # - Proton 10.0-4 (`Type=PROTON, Version=20260204`)
    # - Proton 9.0-2 (`Type=PROTON, Version=20250516`)
    # - Proton 8.0-5 (`Type=PROTON, Version=20241007`)
    # - Proton 8.0-2c (`Type=PROTON, Version=20230704`)
    member runtime_environment : AWS::GameLiftStreams::RuntimeEnvironment, "RuntimeEnvironment"

    # The relative path and file name of the executable file that launches
    # the content for streaming.
    member executable_path : ::String, "ExecutablePath"

    # Locations of log files that your content generates during a stream
    # session. Amazon GameLift Streams uploads log files to the Amazon S3
    # bucket that you specify in `ApplicationLogOutputUri` at the end of a
    # stream session. To retrieve stored log files, call
    # [GetStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetStreamSession.html)
    # and get the `LogFileLocationUri`.
    member application_log_paths : ::Array(::String), "ApplicationLogPaths"

    # An Amazon S3 URI to a bucket where you would like Amazon GameLift
    # Streams to save application logs. Required if you specify one or more
    # `ApplicationLogPaths`.
    member application_log_output_uri : ::String, "ApplicationLogOutputUri"

    # The original Amazon S3 location of uploaded stream content for the
    # application.
    member application_source_uri : ::String, "ApplicationSourceUri"

    # A unique ID value that is assigned to the resource when it's created.
    # Format example: `a-9ZY8X7Wv6`.
    member id : ::String, "Id"

    # The current status of the application resource. Possible statuses
    # include the following:
    #
    # - `INITIALIZED`: Amazon GameLift Streams has received the request and
    #   is initiating the work flow to create an application.
    # - `PROCESSING`: The create application work flow is in process. Amazon
    #   GameLift Streams is copying the content and caching for future
    #   deployment in a stream group.
    # - `READY`: The application is ready to deploy in a stream group.
    # - `ERROR`: An error occurred when setting up the application. See
    #   `StatusReason` for more information.
    # - `DELETING`: Amazon GameLift Streams is in the process of deleting
    #   the application.
    member status : (AWS::GameLiftStreams::ApplicationStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::ApplicationStatus

    # A short description of the status reason when the application is in
    # `ERROR` status.
    member status_reason : (AWS::GameLiftStreams::ApplicationStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::ApplicationStatusReason

    # A set of replication statuses for each location.
    member replication_statuses : ::Array(AWS::GameLiftStreams::ReplicationStatus), "ReplicationStatuses"

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A set of stream groups that this application is associated with. You
    # can use any of these stream groups to stream your application.
    #
    # This value is a set of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identify stream group resources. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    member associated_stream_groups : ::Array(::String), "AssociatedStreamGroups"

    define_shape_methods
  end

  class UpdateStreamGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the stream group resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:streamgroup/sg-1AB2C3De4`.
    # Example ID: `sg-1AB2C3De4`.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # A set of one or more locations and the streaming capacity for each
    # location.
    member location_configurations : ::Array(AWS::GameLiftStreams::LocationConfiguration), "LocationConfigurations"

    # A descriptive label for the stream group.
    member description : ::String, "Description"

    # The unique identifier of the Amazon GameLift Streams application that
    # you want to set as the default application in a stream group. The
    # application that you specify must be in `READY` status. The default
    # application is pre-cached on always-on compute resources, reducing
    # stream startup times. Other applications are automatically cached as
    # needed.
    #
    # Note that this parameter only sets the default application in a stream
    # group. To associate a new application to an existing stream group, you
    # must use
    # [AssociateApplications](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_AssociateApplications.html).
    #
    # When you switch default applications in a stream group, it can take up
    # to a few hours for the new default application to be pre-cached.
    #
    # This value is an [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # or ID that uniquely identifies the application resource. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    # Example ID: `a-9ZY8X7Wv6`.
    member default_application_identifier : ::String, "DefaultApplicationIdentifier"

    define_shape_methods
  end

  class UpdateStreamGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that is assigned to the stream group resource and that uniquely
    # identifies the group across all Amazon Web Services Regions. Format is
    # `arn:aws:gameliftstreams:[AWS Region]:[AWS
    # account]:streamgroup/[resource ID]`.
    member arn : ::String, "Arn", required: true

    # A descriptive label for the stream group.
    member description : ::String, "Description"

    # The default Amazon GameLift Streams application that is associated
    # with this stream group.
    member default_application : AWS::GameLiftStreams::DefaultApplication, "DefaultApplication"

    # This value is set of locations, including their name, current status,
    # and capacities.
    #
    # A location can be in one of the following states:
    #
    # - `ACTIVATING`: Amazon GameLift Streams is preparing the location. You
    #   cannot stream from, scale the capacity of, or remove this location
    #   yet.
    # - `ACTIVE`: The location is provisioned with initial capacity. You can
    #   now stream from, scale the capacity of, or remove this location.
    # - `ERROR`: Amazon GameLift Streams failed to set up this location. The
    #   `StatusReason` field describes the error. You can remove this
    #   location and try to add it again.
    # - `REMOVING`: Amazon GameLift Streams is working to remove this
    #   location. This will release all provisioned capacity for this
    #   location in this stream group.
    member location_states : ::Array(AWS::GameLiftStreams::LocationState), "LocationStates"

    # The target stream quality for the stream group.
    #
    # A stream class can be one of the following:
    #
    # - **`gen6n_pro_win2022` (NVIDIA, pro)** Supports applications with
    #   extremely high 3D scene complexity which require maximum resources.
    #   Runs applications on Microsoft Windows Server 2022 Base and supports
    #   DirectX 12. Compatible with Unreal Engine versions up through 5.6,
    #   32 and 64-bit applications, and anti-cheat technology. Powered by
    #   NVIDIA L4 Tensor Core GPUs. Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 64 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_pro` (NVIDIA, pro)** Supports applications with extremely
    # high 3D scene complexity which require maximum resources. Powered by
    # NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 64 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_ultra_win2022` (NVIDIA, ultra)** Supports applications with
    # high 3D scene complexity. Runs applications on Microsoft Windows
    # Server 2022 Base and supports DirectX 12. Compatible with Unreal
    # Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_ultra` (NVIDIA, ultra)** Supports applications with high 3D
    # scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 12 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen6n_medium` (NVIDIA, medium)** Supports applications with
    # moderate 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 2 vCPUs, 8 GB RAM, 6 GB VRAM
    # - Tenancy: Supports up to 4 concurrent stream sessions
    #
    # **`gen6n_small` (NVIDIA, small)** Supports applications with
    # lightweight 3D scene complexity and low CPU usage. Powered by NVIDIA
    # L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 1 vCPUs, 4 GB RAM, 2 GB VRAM
    # - Tenancy: Supports up to 12 concurrent stream sessions
    #
    # **`gen6n_medium_win2022` (NVIDIA, medium)** Supports applications with
    # low 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 6 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6n_small_win2022` (NVIDIA, small)** Supports applications with
    # low 3D scene complexity. Powered by NVIDIA L4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 2 vCPUs, 8 GB RAM, 3 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6e_pro_win2022` (NVIDIA, pro)** Supports applications with
    # extremely high 3D scene complexity which require maximum resources.
    # Runs applications on Microsoft Windows Server 2022 Base and supports
    # DirectX 12. Compatible with Unreal Engine versions up through 5.6, 32
    # and 64-bit applications, and anti-cheat technology. Powered by NVIDIA
    # L40S Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 128 GB RAM, 48 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen6e_pro` (NVIDIA, pro)** Supports applications with extremely
    # high 3D scene complexity which require maximum resources. Powered by
    # NVIDIA L40S Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 16 vCPUs, 128 GB RAM, 48 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen5n_win2022` (NVIDIA, ultra)** Supports applications with
    # extremely high 3D scene complexity. Runs applications on Microsoft
    # Windows Server 2022 Base and supports DirectX 12. Compatible with
    # Unreal Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen5n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 12 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen5n_ultra` (NVIDIA, ultra)** Supports applications with extremely
    # high 3D scene complexity. Powered by NVIDIA A10G Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 24 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen4n_win2022` (NVIDIA, ultra)** Supports applications with
    # extremely high 3D scene complexity. Runs applications on Microsoft
    # Windows Server 2022 Base and supports DirectX 12. Compatible with
    # Unreal Engine versions up through 5.6, 32 and 64-bit applications, and
    # anti-cheat technology. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 16 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    #
    # **`gen4n_high` (NVIDIA, high)** Supports applications with moderate to
    # high 3D scene complexity. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 4 vCPUs, 16 GB RAM, 8 GB VRAM
    # - Tenancy: Supports up to 2 concurrent stream sessions
    #
    # **`gen4n_ultra` (NVIDIA, ultra)** Supports applications with high 3D
    # scene complexity. Powered by NVIDIA T4 Tensor Core GPUs.
    #
    # - Reference resolution: 1080p
    # - Reference frame rate: 60 fps
    # - Workload specifications: 8 vCPUs, 32 GB RAM, 16 GB VRAM
    # - Tenancy: Supports 1 concurrent stream session
    member stream_class : (AWS::GameLiftStreams::StreamClass | ::String), "StreamClass", converter: AWS::GameLiftStreams::Converters::StreamClass

    # A unique ID value that is assigned to the resource when it's created.
    # Format example: `sg-1AB2C3De4`.
    member id : ::String, "Id"

    # The current status of the stream group resource. Possible statuses
    # include the following:
    #
    # - `ACTIVATING`: The stream group is deploying and isn't ready to host
    #   streams.
    # - `ACTIVE`: The stream group is ready to host streams.
    # - `ACTIVE_WITH_ERRORS`: One or more locations in the stream group are
    #   in an error state. Verify the details of individual locations and
    #   remove any locations which are in error.
    # - `DELETING`: Amazon GameLift Streams is in the process of deleting
    #   the stream group.
    # - `ERROR`: An error occurred when the stream group deployed. See
    #   `StatusReason` (returned by `CreateStreamGroup`, `GetStreamGroup`,
    #   and `UpdateStreamGroup`) for more information.
    # - `EXPIRED`: The stream group is expired and can no longer host
    #   streams. This typically occurs when a stream group is 365 days old,
    #   as indicated by the value of `ExpiresAt`. Create a new stream group
    #   to resume streaming capabilities.
    # - `UPDATING_LOCATIONS`: One or more locations in the stream group are
    #   in the process of updating (either activating or deleting).
    member status : (AWS::GameLiftStreams::StreamGroupStatus | ::String), "Status", converter: AWS::GameLiftStreams::Converters::StreamGroupStatus

    # A short description of the reason that the stream group is in `ERROR`
    # status. The possible reasons can be one of the following:
    #
    # - `internalError`: The request can't process right now because of an
    #   issue with the server. Try again later.
    # - `noAvailableInstances`: Amazon GameLift Streams does not currently
    #   have enough available capacity to fulfill your request. Wait a few
    #   minutes and retry the request as capacity can shift frequently. You
    #   can also try to make the request using a different stream class or
    #   in another region.
    member status_reason : (AWS::GameLiftStreams::StreamGroupStatusReason | ::String), "StatusReason", converter: AWS::GameLiftStreams::Converters::StreamGroupStatusReason

    # A timestamp that indicates when this resource was last updated.
    # Timestamps are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this resource was created. Timestamps
    # are expressed using in ISO8601 format, such as:
    # `2022-12-27T22:29:40+00:00` (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which this stream group expires. Timestamps are expressed
    # using in ISO8601 format, such as: `2022-12-27T22:29:40+00:00` (UTC).
    # After this time, you will no longer be able to update this stream
    # group or use it to start stream sessions. Only Get and Delete
    # operations will work on an expired stream group.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # A set of applications that this stream group is associated with. You
    # can stream any of these applications with the stream group.
    #
    # This value is a set of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # that uniquely identify application resources. Example ARN:
    # `arn:aws:gameliftstreams:us-west-2:111122223333:application/a-9ZY8X7Wv6`.
    member associated_applications : ::Array(::String), "AssociatedApplications"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more parameter values in the request fail to satisfy the
  # specified constraints. Correct the invalid parameter values before
  # retrying the request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # Configuration for connecting a stream group location to resources in
  # your Amazon VPC using AWS Transit Gateway. When you specify a VPC
  # transit configuration, Amazon GameLift Streams creates a Transit Gateway
  # and shares it with your account using AWS Resource Access Manager. After
  # the stream group is active, you must complete the setup by accepting the
  # resource share, creating a VPC attachment, and configuring routing.
  class VpcTransitConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Amazon VPC that you want to connect to the stream group.
    # The VPC must be in the same Amazon Web Services account as the stream
    # group. This value cannot be changed after the stream group is created.
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    # A list of IPv4 CIDR blocks in your VPC that you want the stream group
    # to be able to access. You can specify up to 5 CIDR blocks. The CIDR
    # blocks must be valid subsets of the VPC's CIDR blocks and cannot
    # overlap with the service VPC CIDR block.
    member ipv4_cidr_blocks : ::Array(::String), "Ipv4CidrBlocks", required: true

    define_shape_methods
  end

  # The VPC transit configuration details for a stream group location,
  # including the Transit Gateway information needed to complete the VPC
  # attachment setup.
  class VpcTransitConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon VPC that is connected to the stream group.
    member vpc_id : ::String, "VpcId"

    # The IPv4 CIDR blocks in your VPC that the stream group can access.
    member ipv4_cidr_blocks : ::Array(::String), "Ipv4CidrBlocks"

    # The ID of the Transit Gateway that Amazon GameLift Streams created for
    # this VPC connection. Use this ID when creating your VPC attachment.
    member transit_gateway_id : ::String, "TransitGatewayId"

    # The ARN of the AWS Resource Access Manager resource share for the
    # Transit Gateway. You must accept this resource share before you can
    # create a VPC attachment.
    member transit_gateway_resource_share_arn : ::String, "TransitGatewayResourceShareArn"

    define_shape_methods
  end
end
