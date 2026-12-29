require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CodeCatalyst
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because you don't have sufficient access to
  # perform this action. Verify that you are a member of a role that allows
  # this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Information about a specified personal access token (PAT).
  class AccessTokenSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the personal access token.
    member id : ::String, "id", required: true

    # **Required.**
    # The friendly name of the personal access token.
    member name : ::String, "name", required: true

    # The date and time when the personal access token will expire, in
    # coordinated universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member expires_time : ::Time, "expiresTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCatalyst::ComparisonOperator, ComparisonOperator,
    {Equals, "EQ", ""},
    {GreaterThan, "GT", ""},
    {GreaterThanOrEquals, "GE", ""},
    {LessThan, "LT", ""},
    {LessThanOrEquals, "LE", ""},
    {BeginsWith, "BEGINS_WITH", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because the requested operation would cause a
  # conflict with the current state of a service resource associated with
  # the request. Another user might have updated the resource. Reload, make
  # sure you have the latest data, and then try again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateAccessTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The friendly name of the personal access token.
    member name : ::String, "name", required: true

    # The date and time the personal access token expires, in coordinated
    # universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member expires_time : ::Time, "expiresTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateAccessTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The secret value of the personal access token.
    member secret : ::String, "secret", required: true

    # **Required.**
    # The friendly name of the personal access token.
    member name : ::String, "name", required: true

    # **Required.**
    # The date and time the personal access token expires, in coordinated
    # universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6). If not
    # specified, the default is one year from creation.
    member expires_time : ::Time, "expiresTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The system-generated unique ID of the access token.
    member access_token_id : ::String, "accessTokenId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " secret="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", expires_time="
      @expires_time.inspect(io)
      io << ", access_token_id="
      @access_token_id.inspect(io)
      io << ">"
    end
  end

  class CreateDevEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # The source repository that contains the branch to clone into the Dev
    # Environment.
    member repositories : ::Array(AWS::CodeCatalyst::RepositoryInput), "repositories"

    # A user-specified idempotency token. Idempotency ensures that an API
    # request completes only once. With an idempotent request, if the
    # original request completes successfully, the subsequent retries return
    # the result from the original successful request and have no additional
    # effect.
    member client_token : ::String, "clientToken"

    # The user-defined alias for a Dev Environment.
    member alias_ : ::String, "alias"

    # Information about the integrated development environment (IDE)
    # configured for a Dev Environment.
    #
    # **Note:**
    #
    # An IDE is required to create a Dev Environment. For Dev Environment
    # creation, this field contains configuration information and must be
    # provided.
    member ides : ::Array(AWS::CodeCatalyst::IdeConfiguration), "ides"

    # **Required.**
    # The Amazon EC2 instace type to use for the Dev Environment.
    member instance_type : (AWS::CodeCatalyst::InstanceType | ::String), "instanceType", converter: AWS::CodeCatalyst::Converters::InstanceType, required: true

    # The amount of time the Dev Environment will run without any activity
    # detected before stopping, in minutes. Only whole integers are allowed.
    # Dev Environments consume compute minutes when running.
    member inactivity_timeout_minutes : ::Int32, "inactivityTimeoutMinutes"

    # **Required.**
    # Information about the amount of storage allocated to the Dev
    # Environment.
    #
    # **Note:**
    #
    # By default, a Dev Environment is configured to have 16GB of persistent
    # storage when created from the Amazon CodeCatalyst console, but there
    # is no default when programmatically creating a Dev Environment. Valid
    # values for persistent storage are based on memory sizes in 16GB
    # increments. Valid values are 16, 32, and 64.
    member persistent_storage : AWS::CodeCatalyst::PersistentStorageConfiguration, "persistentStorage", required: true

    # The name of the connection that will be used to connect to Amazon VPC,
    # if any.
    member vpc_connection_name : ::String, "vpcConnectionName"

    define_shape_methods
  end

  class CreateDevEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member id : ::String, "id", required: true

    # The name of the connection used to connect to Amazon VPC used when the
    # Dev Environment was created, if any.
    member vpc_connection_name : ::String, "vpcConnectionName"

    define_shape_methods
  end

  class CreateProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The friendly name of the project that will be displayed to users.
    member display_name : ::String, "displayName", required: true

    # The description of the project. This description will be displayed to
    # all users of the project. We recommend providing a brief description
    # of the project and its intended purpose.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the project in the space.
    member name : ::String, "name", required: true

    # The name of the space.
    member space_name : ::String, "spaceName"

    # The friendly name of the project.
    member display_name : ::String, "displayName"

    # The description of the project.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateSourceRepositoryBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The name of the repository where you want to create a branch.
    member source_repository_name : ::String, "sourceRepositoryName", ignore_serialize: true, required: true, http: {location: :label, wire: "sourceRepositoryName"}

    # **Required.**
    # The name for the branch you're creating.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The commit ID in an existing branch from which you want to create the
    # new branch.
    member head_commit_id : ::String, "headCommitId"

    define_shape_methods
  end

  class CreateSourceRepositoryBranchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Git reference name of the branch.
    member ref : ::String, "ref"

    # The name of the newly created branch.
    member name : ::String, "name"

    # The time the branch was last updated, in coordinated universal time
    # (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter

    # The commit ID of the tip of the newly created branch.
    member head_commit_id : ::String, "headCommitId"

    define_shape_methods
  end

  class CreateSourceRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The name of the source repository. For more information about name
    # requirements, see [Quotas for source
    # repositories](https://docs.aws.amazon.com/codecatalyst/latest/userguide/source-quotas.html).
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The description of the source repository.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateSourceRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The name of the source repository.
    member name : ::String, "name", required: true

    # The description of the source repository.
    member description : ::String, "description"

    define_shape_methods
  end

  class DeleteAccessTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the personal access token to delete. You can find the IDs of
    # all PATs associated with your Amazon Web Services Builder ID in a
    # space by calling ListAccessTokens.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteAccessTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDevEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The system-generated unique ID of the Dev Environment you want to
    # delete. To retrieve a list of Dev Environment IDs, use
    # ListDevEnvironments.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteDevEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The system-generated unique ID of the deleted Dev Environment.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeleteProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space. To retrieve a list of project
    # names, use ListProjects.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DeleteProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member name : ::String, "name", required: true

    # The friendly name displayed to users of the project in Amazon
    # CodeCatalyst.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  class DeleteSourceRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The name of the source repository.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DeleteSourceRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The name of the repository.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space. To retrieve a list of space names, use
    # ListSpaces.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DeleteSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member name : ::String, "name", required: true

    # The friendly name of the space displayed to users of the space in
    # Amazon CodeCatalyst.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  # Information about connection details for a Dev Environment.
  class DevEnvironmentAccessDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL used to send commands to and from the Dev Environment.
    member stream_url : ::String, "streamUrl", required: true

    # **Required.**
    # An encrypted token value that contains session and caller information
    # used to authenticate the connection.
    member token_value : ::String, "tokenValue", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream_url="
      io << "[REDACTED]"
      io << ", token_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about the source repsitory for a Dev Environment.
  class DevEnvironmentRepositorySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the source repository.
    member repository_name : ::String, "repositoryName", required: true

    # The name of the branch in a source repository cloned into the Dev
    # Environment.
    member branch_name : ::String, "branchName"

    define_shape_methods
  end

  # Information about the configuration of a Dev Environment session.
  class DevEnvironmentSessionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the session.
    member session_type : (AWS::CodeCatalyst::DevEnvironmentSessionType | ::String), "sessionType", converter: AWS::CodeCatalyst::Converters::DevEnvironmentSessionType, required: true

    # Information about optional commands that will be run on the Dev
    # Environment when the SSH session begins.
    member execute_command_session_configuration : AWS::CodeCatalyst::ExecuteCommandSessionConfiguration, "executeCommandSessionConfiguration"

    define_shape_methods
  end

  # Information about active sessions for a Dev Environment.
  class DevEnvironmentSessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member dev_environment_id : ::String, "devEnvironmentId", required: true

    # **Required.**
    # The date and time the session started, in coordinated universal time
    # (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6)
    member started_time : ::Time, "startedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The system-generated unique ID of the Dev Environment session.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCatalyst::DevEnvironmentSessionType, DevEnvironmentSessionType,
    {Ssm, "SSM", ""},
    {Ssh, "SSH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeCatalyst::DevEnvironmentStatus, DevEnvironmentStatus,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Starting, "STARTING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Information about a Dev Environment.
  class DevEnvironmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated unique ID for the Dev Environment.
    member id : ::String, "id", required: true

    # **Required.**
    # The time when the Dev Environment was last updated, in coordinated
    # universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The system-generated unique ID of the user who created the Dev
    # Environment.
    member creator_id : ::String, "creatorId", required: true

    # **Required.**
    # The status of the Dev Environment.
    member status : (AWS::CodeCatalyst::DevEnvironmentStatus | ::String), "status", converter: AWS::CodeCatalyst::Converters::DevEnvironmentStatus, required: true

    # **Required.**
    # Information about the repositories that will be cloned into the Dev
    # Environment. If no rvalue is specified, no repository is cloned.
    member repositories : ::Array(AWS::CodeCatalyst::DevEnvironmentRepositorySummary), "repositories", required: true

    # **Required.**
    # The Amazon EC2 instace type used for the Dev Environment.
    member instance_type : (AWS::CodeCatalyst::InstanceType | ::String), "instanceType", converter: AWS::CodeCatalyst::Converters::InstanceType, required: true

    # **Required.**
    # The amount of time the Dev Environment will run without any activity
    # detected before stopping, in minutes. Dev Environments consume compute
    # minutes when running.
    member inactivity_timeout_minutes : ::Int32, "inactivityTimeoutMinutes", default: 0, required: true

    # **Required.**
    # Information about the configuration of persistent storage for the Dev
    # Environment.
    member persistent_storage : AWS::CodeCatalyst::PersistentStorage, "persistentStorage", required: true

    # The name of the space.
    member space_name : ::String, "spaceName"

    # The name of the project in the space.
    member project_name : ::String, "projectName"

    # The reason for the status.
    member status_reason : ::String, "statusReason"

    # The user-specified alias for the Dev Environment.
    member alias_ : ::String, "alias"

    # Information about the integrated development environment (IDE)
    # configured for a Dev Environment.
    member ides : ::Array(AWS::CodeCatalyst::Ide), "ides"

    # The name of the connection used to connect to Amazon VPC used when the
    # Dev Environment was created, if any.
    member vpc_connection_name : ::String, "vpcConnectionName"

    define_shape_methods
  end

  # Information about an email address.
  class EmailAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email address.
    member email : ::String, "email"

    # Whether the email address has been verified.
    member verified : ::Bool, "verified"

    define_shape_methods
  end

  # Information about an entry in an event log of Amazon CodeCatalyst
  # activity.
  class EventLogEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated unique ID of the event.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the event.
    member event_name : ::String, "eventName", required: true

    # **Required.**
    # The type of the event.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # The category for the event.
    member event_category : ::String, "eventCategory", required: true

    # **Required.**
    # The source of the event.
    member event_source : ::String, "eventSource", required: true

    # **Required.**
    # The time the event took place, in coordinated universal time (UTC)
    # timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member event_time : ::Time, "eventTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The type of the event.
    member operation_type : (AWS::CodeCatalyst::OperationType | ::String), "operationType", converter: AWS::CodeCatalyst::Converters::OperationType, required: true

    # **Required.**
    # The system-generated unique ID of the user whose actions are recorded
    # in the event.
    member user_identity : AWS::CodeCatalyst::UserIdentity, "userIdentity", required: true

    # Information about the project where the event occurred.
    member project_information : AWS::CodeCatalyst::ProjectInformation, "projectInformation"

    # The system-generated unique ID of the request.
    member request_id : ::String, "requestId"

    # Information about the payload of the request.
    member request_payload : AWS::CodeCatalyst::EventPayload, "requestPayload"

    # Information about the payload of the response, if any.
    member response_payload : AWS::CodeCatalyst::EventPayload, "responsePayload"

    # The code of the error, if any.
    member error_code : ::String, "errorCode"

    # The IP address of the user whose actions are recorded in the event.
    member source_ip_address : ::String, "sourceIpAddress"

    # The user agent whose actions are recorded in the event.
    member user_agent : ::String, "userAgent"

    define_shape_methods
  end

  # Information about the payload of an event recording Amazon CodeCatalyst
  # activity.
  class EventPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of content in the event payload.
    member content_type : ::String, "contentType"

    # The data included in the event payload.
    member data : ::String, "data"

    define_shape_methods
  end

  # Information about the commands that will be run on a Dev Environment
  # when an SSH session begins.
  class ExecuteCommandSessionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The command used at the beginning of the SSH session to a Dev
    # Environment.
    member command : ::String, "command", required: true

    # An array of arguments containing arguments and members.
    member arguments : ::Array(::String), "arguments"

    define_shape_methods
  end

  # Information about a filter used to limit results of a query.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A key that can be used to sort results.
    member key : ::String, "key", required: true

    # **Required.**
    # The values of the key.
    member values : ::Array(::String), "values", required: true

    # The operator used to compare the fields.
    member comparison_operator : ::String, "comparisonOperator"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCatalyst::FilterKey, FilterKey,
    {HasAccessTo, "hasAccessTo", ""},
    {Name, "name", ""},
  )

  class GetDevEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The system-generated unique ID of the Dev Environment for which you
    # want to view information. To retrieve a list of Dev Environment IDs,
    # use ListDevEnvironments.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetDevEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member id : ::String, "id", required: true

    # **Required.**
    # The time when the Dev Environment was last updated, in coordinated
    # universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The system-generated unique ID of the user who created the Dev
    # Environment.
    member creator_id : ::String, "creatorId", required: true

    # **Required.**
    # The current status of the Dev Environment.
    member status : (AWS::CodeCatalyst::DevEnvironmentStatus | ::String), "status", converter: AWS::CodeCatalyst::Converters::DevEnvironmentStatus, required: true

    # **Required.**
    # The source repository that contains the branch cloned into the Dev
    # Environment.
    member repositories : ::Array(AWS::CodeCatalyst::DevEnvironmentRepositorySummary), "repositories", required: true

    # **Required.**
    # The Amazon EC2 instace type to use for the Dev Environment.
    member instance_type : (AWS::CodeCatalyst::InstanceType | ::String), "instanceType", converter: AWS::CodeCatalyst::Converters::InstanceType, required: true

    # **Required.**
    # The amount of time the Dev Environment will run without any activity
    # detected before stopping, in minutes.
    member inactivity_timeout_minutes : ::Int32, "inactivityTimeoutMinutes", default: 0, required: true

    # **Required.**
    # Information about the amount of storage allocated to the Dev
    # Environment. By default, a Dev Environment is configured to have 16GB
    # of persistent storage.
    member persistent_storage : AWS::CodeCatalyst::PersistentStorage, "persistentStorage", required: true

    # The reason for the status.
    member status_reason : ::String, "statusReason"

    # The user-specified alias for the Dev Environment.
    member alias_ : ::String, "alias"

    # Information about the integrated development environment (IDE)
    # configured for the Dev Environment.
    member ides : ::Array(AWS::CodeCatalyst::Ide), "ides"

    # The name of the connection used to connect to Amazon VPC used when the
    # Dev Environment was created, if any.
    member vpc_connection_name : ::String, "vpcConnectionName"

    define_shape_methods
  end

  class GetProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the project in the space.
    member name : ::String, "name", required: true

    # The name of the space.
    member space_name : ::String, "spaceName"

    # The friendly name of the project displayed to users in Amazon
    # CodeCatalyst.
    member display_name : ::String, "displayName"

    # The description of the project.
    member description : ::String, "description"

    define_shape_methods
  end

  class GetSourceRepositoryCloneUrlsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The name of the source repository.
    member source_repository_name : ::String, "sourceRepositoryName", ignore_serialize: true, required: true, http: {location: :label, wire: "sourceRepositoryName"}

    define_shape_methods
  end

  class GetSourceRepositoryCloneUrlsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTPS URL to use when cloning the source repository.
    member https : ::String, "https", required: true

    define_shape_methods
  end

  class GetSourceRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The name of the source repository.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetSourceRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The name of the source repository.
    member name : ::String, "name", required: true

    # **Required.**
    # The time the source repository was last updated, in coordinated
    # universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the source repository was created, in coordinated universal
    # time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the source repository.
    member description : ::String, "description"

    define_shape_methods
  end

  class GetSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Region where the space exists.
    member region_name : ::String, "regionName", required: true

    # The friendly name of the space displayed to users.
    member display_name : ::String, "displayName"

    # The description of the space.
    member description : ::String, "description"

    define_shape_methods
  end

  class GetSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    define_shape_methods
  end

  class GetSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the billing plan for the space.
    member subscription_type : ::String, "subscriptionType"

    # The display name of the Amazon Web Services account used for billing
    # for the space.
    member aws_account_name : ::String, "awsAccountName"

    # The type of the billing plan that the space will be changed to at the
    # start of the next billing cycle. This applies only to changes that
    # reduce the functionality available for the space. Billing plan changes
    # that increase functionality are applied immediately. For more
    # information, see [Pricing](https://codecatalyst.aws/explore/pricing).
    member pending_subscription_type : ::String, "pendingSubscriptionType"

    # The day and time the pending change will be applied to the space, in
    # coordinated universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member pending_subscription_start_time : ::Time, "pendingSubscriptionStartTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetUserDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The system-generated unique ID of the user.
    member id : ::String, "id", ignore_serialize: true, http: {location: :query, wire: "id"}

    # The name of the user as displayed in Amazon CodeCatalyst.
    member user_name : ::String, "userName", ignore_serialize: true, http: {location: :query, wire: "userName"}

    define_shape_methods
  end

  class GetUserDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated unique ID of the user.
    member user_id : ::String, "userId"

    # The name of the user as displayed in Amazon CodeCatalyst.
    member user_name : ::String, "userName"

    # The friendly name displayed for the user in Amazon CodeCatalyst.
    member display_name : ::String, "displayName"

    # The email address provided by the user when they signed up.
    member primary_email : AWS::CodeCatalyst::EmailAddress, "primaryEmail"

    member version : ::String, "version"

    define_shape_methods
  end

  class GetWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The ID of the workflow. To rerieve a list of workflow IDs, use
    # ListWorkflows.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    define_shape_methods
  end

  class GetWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The ID of the workflow.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the workflow.
    member name : ::String, "name", required: true

    # **Required.**
    # Information about the workflow definition file for the workflow.
    member definition : AWS::CodeCatalyst::WorkflowDefinition, "definition", required: true

    # **Required.**
    # The date and time the workflow was created, in coordinated universal
    # time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6)
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the workflow was last updated, in coordinated
    # universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6)
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The behavior to use when multiple workflows occur at the same time.
    # For more information, see
    # [https://docs.aws.amazon.com/codecatalyst/latest/userguide/workflows-configure-runs.html](https://docs.aws.amazon.com/codecatalyst/latest/userguide/workflows-configure-runs.html)
    # in the Amazon CodeCatalyst User Guide.
    member run_mode : (AWS::CodeCatalyst::WorkflowRunMode | ::String), "runMode", converter: AWS::CodeCatalyst::Converters::WorkflowRunMode, required: true

    # **Required.**
    # The status of the workflow.
    member status : (AWS::CodeCatalyst::WorkflowStatus | ::String), "status", converter: AWS::CodeCatalyst::Converters::WorkflowStatus, required: true

    # The name of the source repository where the workflow YAML is stored.
    member source_repository_name : ::String, "sourceRepositoryName"

    # The name of the branch that contains the workflow YAML.
    member source_branch_name : ::String, "sourceBranchName"

    define_shape_methods
  end

  class GetWorkflowRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The ID of the workflow run. To retrieve a list of workflow run IDs,
    # use ListWorkflowRuns.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    define_shape_methods
  end

  class GetWorkflowRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The ID of the workflow run.
    member id : ::String, "id", required: true

    # **Required.**
    # The ID of the workflow.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The status of the workflow run.
    member status : (AWS::CodeCatalyst::WorkflowRunStatus | ::String), "status", converter: AWS::CodeCatalyst::Converters::WorkflowRunStatus, required: true

    # **Required.**
    # The date and time the workflow run began, in coordinated universal
    # time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6)
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the workflow run status was last updated, in
    # coordinated universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6)
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Information about the reasons for the status of the workflow run.
    member status_reasons : ::Array(AWS::CodeCatalyst::WorkflowRunStatusReason), "statusReasons"

    # The date and time the workflow run ended, in coordinated universal
    # time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Information about an integrated development environment (IDE) used in a
  # Dev Environment.
  class Ide
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A link to the IDE runtime image.
    member runtime : ::String, "runtime"

    # The name of the IDE.
    member name : ::String, "name"

    define_shape_methods
  end

  # Information about the configuration of an integrated development
  # environment (IDE) for a Dev Environment.
  class IdeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A link to the IDE runtime image.
    #
    # **Note:**
    #
    # This parameter is not required for `VSCode`.
    member runtime : ::String, "runtime"

    # The name of the IDE. Valid values include `Cloud9`, `IntelliJ`,
    # `PyCharm`, `GoLand`, and `VSCode`.
    member name : ::String, "name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCatalyst::InstanceType, InstanceType,
    {DevStandard1Small, "dev.standard1.small", ""},
    {DevStandard1Medium, "dev.standard1.medium", ""},
    {DevStandard1Large, "dev.standard1.large", ""},
    {DevStandard1Xlarge, "dev.standard1.xlarge", ""},
  )

  class ListAccessTokensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to show in a single call to this API. If
    # the number of results is larger than the number you specified, the
    # response will include a `NextToken` element, which you can use to
    # obtain additional results.
    member max_results : ::Int32, "maxResults"

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAccessTokensResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of personal access tokens (PATs) associated with the calling
    # user identity.
    member items : ::Array(AWS::CodeCatalyst::AccessTokenSummary), "items", required: true

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDevEnvironmentSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member dev_environment_id : ::String, "devEnvironmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "devEnvironmentId"}

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    # The maximum number of results to show in a single call to this API. If
    # the number of results is larger than the number you specified, the
    # response will include a `NextToken` element, which you can use to
    # obtain additional results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDevEnvironmentSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about each session retrieved in the list.
    member items : ::Array(AWS::CodeCatalyst::DevEnvironmentSessionSummary), "items", required: true

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDevEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # The name of the project in the space.
    member project_name : ::String, "projectName"

    # Information about filters to apply to narrow the results returned in
    # the list.
    member filters : ::Array(AWS::CodeCatalyst::Filter), "filters"

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    # The maximum number of results to show in a single call to this API. If
    # the number of results is larger than the number you specified, the
    # response will include a `NextToken` element, which you can use to
    # obtain additional results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDevEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the Dev Environments in a project.
    member items : ::Array(AWS::CodeCatalyst::DevEnvironmentSummary), "items", required: true

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEventLogsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The date and time when you want to start retrieving events, in
    # coordinated universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time after which you do not want any events retrieved, in
    # coordinated universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the event.
    member event_name : ::String, "eventName"

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    # The maximum number of results to show in a single call to this API. If
    # the number of results is larger than the number you specified, the
    # response will include a `NextToken` element, which you can use to
    # obtain additional results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListEventLogsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about each event retrieved in the list.
    member items : ::Array(AWS::CodeCatalyst::EventLogEntry), "items", required: true

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProjectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    # The maximum number of results to show in a single call to this API. If
    # the number of results is larger than the number you specified, the
    # response will include a `NextToken` element, which you can use to
    # obtain additional results.
    member max_results : ::Int32, "maxResults"

    # Information about filters to apply to narrow the results returned in
    # the list.
    member filters : ::Array(AWS::CodeCatalyst::ProjectListFilter), "filters"

    define_shape_methods
  end

  class ListProjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    # Information about the projects.
    member items : ::Array(AWS::CodeCatalyst::ProjectSummary), "items"

    define_shape_methods
  end

  # Information about a source repository returned in a list of source
  # repositories.
  class ListSourceRepositoriesItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated unique ID of the source repository.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the source repository.
    member name : ::String, "name", required: true

    # **Required.**
    # The time the source repository was last updated, in coordinated
    # universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the source repository was created, in coordinated universal
    # time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the repository, if any.
    member description : ::String, "description"

    define_shape_methods
  end

  class ListSourceRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    # The maximum number of results to show in a single call to this API. If
    # the number of results is larger than the number you specified, the
    # response will include a `NextToken` element, which you can use to
    # obtain additional results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSourceRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the source repositories.
    member items : ::Array(AWS::CodeCatalyst::ListSourceRepositoriesItem), "items"

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Information about a branch of a source repository returned in a list of
  # branches.
  class ListSourceRepositoryBranchesItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Git reference name of the branch.
    member ref : ::String, "ref"

    # The name of the branch.
    member name : ::String, "name"

    # The time the branch was last updated, in coordinated universal time
    # (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter

    # The commit ID of the tip of the branch at the time of the request,
    # also known as the head commit.
    member head_commit_id : ::String, "headCommitId"

    define_shape_methods
  end

  class ListSourceRepositoryBranchesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The name of the source repository.
    member source_repository_name : ::String, "sourceRepositoryName", ignore_serialize: true, required: true, http: {location: :label, wire: "sourceRepositoryName"}

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    # The maximum number of results to show in a single call to this API. If
    # the number of results is larger than the number you specified, the
    # response will include a `NextToken` element, which you can use to
    # obtain additional results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSourceRepositoryBranchesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the source branches.
    member items : ::Array(AWS::CodeCatalyst::ListSourceRepositoryBranchesItem), "items", required: true

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSpacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSpacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    # Information about the spaces.
    member items : ::Array(AWS::CodeCatalyst::SpaceSummary), "items"

    define_shape_methods
  end

  class ListWorkflowRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # The ID of the workflow. To retrieve a list of workflow IDs, use
    # ListWorkflows.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, http: {location: :query, wire: "workflowId"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to show in a single call to this API. If
    # the number of results is larger than the number you specified, the
    # response will include a `NextToken` element, which you can use to
    # obtain additional results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Information used to sort the items in the returned list.
    member sort_by : ::Array(AWS::CodeCatalyst::WorkflowRunSortCriteria), "sortBy"

    define_shape_methods
  end

  class ListWorkflowRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    # Information about the runs of a workflow.
    member items : ::Array(AWS::CodeCatalyst::WorkflowRunSummary), "items"

    define_shape_methods
  end

  class ListWorkflowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to show in a single call to this API. If
    # the number of results is larger than the number you specified, the
    # response will include a `NextToken` element, which you can use to
    # obtain additional results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Information used to sort the items in the returned list.
    member sort_by : ::Array(AWS::CodeCatalyst::WorkflowSortCriteria), "sortBy"

    define_shape_methods
  end

  class ListWorkflowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token returned from a call to this API to indicate the next batch of
    # results to return, if any.
    member next_token : ::String, "nextToken"

    # Information about the workflows in a project.
    member items : ::Array(AWS::CodeCatalyst::WorkflowSummary), "items"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCatalyst::OperationType, OperationType,
    {Readonly, "READONLY", ""},
    {Mutation, "MUTATION", ""},
  )

  # Information about the persistent storage for a Dev Environment.
  class PersistentStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The size of the persistent storage in gigabytes (specifically GiB).
    #
    # **Note:**
    #
    # Valid values for storage are based on memory sizes in 16GB increments.
    # Valid values are 16, 32, and 64.
    member size_in_gi_b : ::Int32, "sizeInGiB", required: true

    define_shape_methods
  end

  # Information about the configuration of persistent storage for a Dev
  # Environment.
  class PersistentStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The size of the persistent storage in gigabytes (specifically GiB).
    #
    # **Note:**
    #
    # Valid values for storage are based on memory sizes in 16GB increments.
    # Valid values are 16, 32, and 64.
    member size_in_gi_b : ::Int32, "sizeInGiB", required: true

    define_shape_methods
  end

  # Information about a project in a space.
  class ProjectInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the project in the space.
    member name : ::String, "name"

    # The system-generated unique ID of the project.
    member project_id : ::String, "projectId"

    define_shape_methods
  end

  # nformation about the filter used to narrow the results returned in a
  # list of projects.
  class ProjectListFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A key that can be used to sort results.
    member key : (AWS::CodeCatalyst::FilterKey | ::String), "key", converter: AWS::CodeCatalyst::Converters::FilterKey, required: true

    # **Required.**
    # The values of the key.
    member values : ::Array(::String), "values", required: true

    # The operator used to compare the fields.
    member comparison_operator : (AWS::CodeCatalyst::ComparisonOperator | ::String), "comparisonOperator", converter: AWS::CodeCatalyst::Converters::ComparisonOperator

    define_shape_methods
  end

  # Information about a project.
  class ProjectSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the project in the space.
    member name : ::String, "name", required: true

    # The friendly name displayed to users of the project in Amazon
    # CodeCatalyst.
    member display_name : ::String, "displayName"

    # The description of the project.
    member description : ::String, "description"

    define_shape_methods
  end

  # Information about a repository that will be cloned to a Dev Environment.
  class RepositoryInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the source repository.
    member repository_name : ::String, "repositoryName", required: true

    # The name of the branch in a source repository.
    member branch_name : ::String, "branchName"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because the specified resource was not found.
  # Verify that the spelling is correct and that you have access to the
  # resource.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because one or more resources has reached its
  # limits for the tier the space belongs to. Either reduce the number of
  # resources, or change the tier if applicable.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Information about an space.
  class SpaceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Region where the space exists.
    member region_name : ::String, "regionName", required: true

    # The friendly name of the space displayed to users.
    member display_name : ::String, "displayName"

    # The description of the space.
    member description : ::String, "description"

    define_shape_methods
  end

  class StartDevEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # Information about the integrated development environment (IDE)
    # configured for a Dev Environment.
    member ides : ::Array(AWS::CodeCatalyst::IdeConfiguration), "ides"

    # The Amazon EC2 instace type to use for the Dev Environment.
    member instance_type : (AWS::CodeCatalyst::InstanceType | ::String), "instanceType", converter: AWS::CodeCatalyst::Converters::InstanceType

    # The amount of time the Dev Environment will run without any activity
    # detected before stopping, in minutes. Only whole integers are allowed.
    # Dev Environments consume compute minutes when running.
    member inactivity_timeout_minutes : ::Int32, "inactivityTimeoutMinutes"

    define_shape_methods
  end

  class StartDevEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of the Dev Environment.
    member status : (AWS::CodeCatalyst::DevEnvironmentStatus | ::String), "status", converter: AWS::CodeCatalyst::Converters::DevEnvironmentStatus, required: true

    define_shape_methods
  end

  class StartDevEnvironmentSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member session_configuration : AWS::CodeCatalyst::DevEnvironmentSessionConfiguration, "sessionConfiguration", required: true

    define_shape_methods
  end

  class StartDevEnvironmentSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member access_details : AWS::CodeCatalyst::DevEnvironmentAccessDetails, "accessDetails", required: true

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member id : ::String, "id", required: true

    # The system-generated unique ID of the Dev Environment session.
    member session_id : ::String, "sessionId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_details="
      io << "[REDACTED]"
      io << ", space_name="
      @space_name.inspect(io)
      io << ", project_name="
      @project_name.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ">"
    end
  end

  class StartWorkflowRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The system-generated unique ID of the workflow. To retrieve a list of
    # workflow IDs, use ListWorkflows.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :query, wire: "workflowId"}

    # A user-specified idempotency token. Idempotency ensures that an API
    # request completes only once. With an idempotent request, if the
    # original request completes successfully, the subsequent retries return
    # the result from the original successful request and have no additional
    # effect.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartWorkflowRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The system-generated unique ID of the workflow run.
    member id : ::String, "id", required: true

    # **Required.**
    # The system-generated unique ID of the workflow.
    member workflow_id : ::String, "workflowId", required: true

    define_shape_methods
  end

  class StopDevEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class StopDevEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of the Dev Environment.
    member status : (AWS::CodeCatalyst::DevEnvironmentStatus | ::String), "status", converter: AWS::CodeCatalyst::Converters::DevEnvironmentStatus, required: true

    define_shape_methods
  end

  class StopDevEnvironmentSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The system-generated unique ID of the Dev Environment. To obtain this
    # ID, use ListDevEnvironments.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The system-generated unique ID of the Dev Environment session. This ID
    # is returned by StartDevEnvironmentSession.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class StopDevEnvironmentSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member id : ::String, "id", required: true

    # **Required.**
    # The system-generated unique ID of the Dev Environment session.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UpdateDevEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", ignore_serialize: true, required: true, http: {location: :label, wire: "projectName"}

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The user-specified alias for the Dev Environment. Changing this value
    # will not cause a restart.
    member alias_ : ::String, "alias"

    # Information about the integrated development environment (IDE)
    # configured for a Dev Environment.
    member ides : ::Array(AWS::CodeCatalyst::IdeConfiguration), "ides"

    # The Amazon EC2 instace type to use for the Dev Environment.
    #
    # **Note:**
    #
    # Changing this value will cause a restart of the Dev Environment if it
    # is running.
    member instance_type : (AWS::CodeCatalyst::InstanceType | ::String), "instanceType", converter: AWS::CodeCatalyst::Converters::InstanceType

    # The amount of time the Dev Environment will run without any activity
    # detected before stopping, in minutes. Only whole integers are allowed.
    # Dev Environments consume compute minutes when running.
    #
    # **Note:**
    #
    # Changing this value will cause a restart of the Dev Environment if it
    # is running.
    member inactivity_timeout_minutes : ::Int32, "inactivityTimeoutMinutes"

    # A user-specified idempotency token. Idempotency ensures that an API
    # request completes only once. With an idempotent request, if the
    # original request completes successfully, the subsequent retries return
    # the result from the original successful request and have no additional
    # effect.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class UpdateDevEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated unique ID of the Dev Environment.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", required: true

    # **Required.**
    # The name of the project in the space.
    member project_name : ::String, "projectName", required: true

    # The user-specified alias for the Dev Environment.
    member alias_ : ::String, "alias"

    # Information about the integrated development environment (IDE)
    # configured for the Dev Environment.
    member ides : ::Array(AWS::CodeCatalyst::IdeConfiguration), "ides"

    # The Amazon EC2 instace type to use for the Dev Environment.
    member instance_type : (AWS::CodeCatalyst::InstanceType | ::String), "instanceType", converter: AWS::CodeCatalyst::Converters::InstanceType

    # The amount of time the Dev Environment will run without any activity
    # detected before stopping, in minutes.
    member inactivity_timeout_minutes : ::Int32, "inactivityTimeoutMinutes", default: 0

    # A user-specified idempotency token. Idempotency ensures that an API
    # request completes only once. With an idempotent request, if the
    # original request completes successfully, the subsequent retries return
    # the result from the original successful request and have no additional
    # effect.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class UpdateProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member space_name : ::String, "spaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceName"}

    # **Required.**
    # The name of the project.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The description of the project.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the space.
    member space_name : ::String, "spaceName"

    # The name of the project.
    member name : ::String, "name"

    # The friendly name of the project displayed to users in Amazon
    # CodeCatalyst.
    member display_name : ::String, "displayName"

    # The description of the project.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the space.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The description of the space.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the space.
    member name : ::String, "name"

    # The friendly name of the space displayed to users in Amazon
    # CodeCatalyst.
    member display_name : ::String, "displayName"

    # The description of the space.
    member description : ::String, "description"

    define_shape_methods
  end

  # Information about a user whose activity is recorded in an event for a
  # space.
  class UserIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The role assigned to the user in a Amazon CodeCatalyst space or
    # project when the event occurred.
    member user_type : (AWS::CodeCatalyst::UserType | ::String), "userType", converter: AWS::CodeCatalyst::Converters::UserType, required: true

    # **Required.**
    # The ID of the Amazon CodeCatalyst service principal.
    member principal_id : ::String, "principalId", required: true

    # The display name of the user in Amazon CodeCatalyst.
    member user_name : ::String, "userName"

    # The Amazon Web Services account number of the user in Amazon Web
    # Services, if any.
    member aws_account_id : ::String, "awsAccountId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCatalyst::UserType, UserType,
    {User, "USER", ""},
    {AwsAccount, "AWS_ACCOUNT", ""},
    {Unknown, "UNKNOWN", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because an input failed to satisfy the
  # constraints specified by the service. Check the spelling and input
  # requirements, and then try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  class VerifySessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated unique ID of the user in Amazon CodeCatalyst.
    member identity : ::String, "identity"

    define_shape_methods
  end

  # Information about a workflow definition file.
  class WorkflowDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to the workflow definition file stored in the source
    # repository for the project, including the file name.
    member path : ::String, "path", required: true

    define_shape_methods
  end

  # Information about a workflow definition.
  class WorkflowDefinitionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to the workflow definition file stored in the source
    # repository for the project, including the file name.
    member path : ::String, "path", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCatalyst::WorkflowRunMode, WorkflowRunMode,
    {Queued, "QUEUED", ""},
    {Parallel, "PARALLEL", ""},
    {Superseded, "SUPERSEDED", ""},
  )

  # Information used to sort workflow runs in the returned list.
  class WorkflowRunSortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCatalyst::WorkflowRunStatus, WorkflowRunStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
    {Superseded, "SUPERSEDED", ""},
    {Cancelled, "CANCELLED", ""},
    {NotRun, "NOT_RUN", ""},
    {Validating, "VALIDATING", ""},
    {Provisioning, "PROVISIONING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Stopping, "STOPPING", ""},
    {Abandoned, "ABANDONED", ""},
  )

  # Information about the status of a workflow run.
  class WorkflowRunStatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about a workflow run.
  class WorkflowRunSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated unique ID of the workflow run.
    member id : ::String, "id", required: true

    # **Required.**
    # The system-generated unique ID of the workflow.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", required: true

    # **Required.**
    # The status of the workflow run.
    member status : (AWS::CodeCatalyst::WorkflowRunStatus | ::String), "status", converter: AWS::CodeCatalyst::Converters::WorkflowRunStatus, required: true

    # **Required.**
    # The date and time the workflow run began, in coordinated universal
    # time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the workflow was last updated, in coordinated
    # universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6)
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The reasons for the workflow run status.
    member status_reasons : ::Array(AWS::CodeCatalyst::WorkflowRunStatusReason), "statusReasons"

    # The date and time the workflow run ended, in coordinated universal
    # time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6)
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Information used to sort workflows in the returned list.
  class WorkflowSortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCatalyst::WorkflowStatus, WorkflowStatus,
    {Invalid, "INVALID", ""},
    {Active, "ACTIVE", ""},
  )

  # Information about a workflow.
  class WorkflowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated unique ID of a workflow.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the workflow.
    member name : ::String, "name", required: true

    # **Required.**
    # The name of the source repository where the workflow definition file
    # is stored.
    member source_repository_name : ::String, "sourceRepositoryName", required: true

    # **Required.**
    # The name of the branch of the source repository where the workflow
    # definition file is stored.
    member source_branch_name : ::String, "sourceBranchName", required: true

    # **Required.**
    # Information about the workflow definition file.
    member definition : AWS::CodeCatalyst::WorkflowDefinitionSummary, "definition", required: true

    # **Required.**
    # The date and time the workflow was created, in coordinated universal
    # time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6)
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the workflow was last updated, in coordinated
    # universal time (UTC) timestamp format as specified in [RFC
    # 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6)
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The run mode of the workflow.
    member run_mode : (AWS::CodeCatalyst::WorkflowRunMode | ::String), "runMode", converter: AWS::CodeCatalyst::Converters::WorkflowRunMode, required: true

    # **Required.**
    # The status of the workflow.
    member status : (AWS::CodeCatalyst::WorkflowStatus | ::String), "status", converter: AWS::CodeCatalyst::Converters::WorkflowStatus, required: true

    define_shape_methods
  end
end
