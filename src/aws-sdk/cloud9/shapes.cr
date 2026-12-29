require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Cloud9
  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member class_name : ::String, "className"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # The target request is invalid.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  struct ConcurrentAccessExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member class_name : ::String, "className"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # A concurrent access issue occurred.
  class ConcurrentAccessException < ServiceError
    json_error ConcurrentAccessExceptionPayload, message: message, message_key: "message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member class_name : ::String, "className"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # A conflict occurred.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Cloud9::ConnectionType, ConnectionType,
    {ConnectSsh, "CONNECT_SSH", ""},
    {ConnectSsm, "CONNECT_SSM", ""},
  )

  class CreateEnvironmentEC2Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment to create.
    #
    # This name is visible to other IAM users in the same Amazon Web
    # Services account.
    member name : ::String, "name", required: true

    # The description of the environment to create.
    member description : ::String, "description"

    # A unique, case-sensitive string that helps Cloud9 to ensure this
    # operation completes no more than one time.
    #
    # For more information, see [Client
    # Tokens](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # The type of instance to connect to the environment (for example,
    # `t2.micro`).
    member instance_type : ::String, "instanceType", required: true

    # The ID of the subnet in Amazon VPC that Cloud9 will use to communicate
    # with the Amazon EC2 instance.
    member subnet_id : ::String, "subnetId"

    # **Required.**
    # The identifier for the Amazon Machine Image (AMI) that's used to
    # create the EC2 instance. To choose an AMI for the instance, you must
    # specify a valid AMI alias or a valid Amazon EC2 Systems Manager (SSM)
    # path.
    #
    # We recommend using Amazon Linux 2023 as the AMI to create your
    # environment as it is fully supported.
    #
    # From December 16, 2024, Ubuntu 18.04 will be removed from the list of
    # available `imageIds` for Cloud9. This change is necessary as Ubuntu
    # 18.04 has ended standard support on May 31, 2023. This change will
    # only affect direct API consumers, and not Cloud9 console users.
    #
    # Since Ubuntu 18.04 has ended standard support as of May 31, 2023, we
    # recommend you choose Ubuntu 22.04.
    #
    # **AMI aliases**
    #
    # - Amazon Linux 2023 (recommended): `amazonlinux-2023-x86_64`
    # - Ubuntu 22.04: `ubuntu-22.04-x86_64`
    #
    # **SSM paths**
    #
    # - Amazon Linux 2023 (recommended):
    #   `resolve:ssm:/aws/service/cloud9/amis/amazonlinux-2023-x86_64`
    # - Ubuntu 22.04:
    #   `resolve:ssm:/aws/service/cloud9/amis/ubuntu-22.04-x86_64`
    member image_id : ::String, "imageId", required: true

    # The number of minutes until the running instance is shut down after
    # the environment has last been used.
    member automatic_stop_time_minutes : ::Int32, "automaticStopTimeMinutes"

    # The Amazon Resource Name (ARN) of the environment owner. This ARN can
    # be the ARN of any IAM principal. If this value is not specified, the
    # ARN defaults to this environment's creator.
    member owner_arn : ::String, "ownerArn"

    # An array of key-value pairs that will be associated with the new
    # Cloud9 development environment.
    member tags : ::Array(AWS::Cloud9::Tag), "tags"

    # The connection type used for connecting to an Amazon EC2 environment.
    # Valid values are `CONNECT_SSH` (default) and `CONNECT_SSM` (connected
    # through Amazon EC2 Systems Manager).
    #
    # For more information, see [Accessing no-ingress EC2 instances with
    # Amazon EC2 Systems
    # Manager](https://docs.aws.amazon.com/cloud9/latest/user-guide/ec2-ssm.html)
    # in the *Cloud9 User Guide*.
    member connection_type : (AWS::Cloud9::ConnectionType | ::String), "connectionType", converter: AWS::Cloud9::Converters::ConnectionType

    # Checks whether you have the required permissions for the action,
    # without actually making the request, and provides an error response.
    # If you have the required permissions, the error response is
    # `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", instance_type="
      @instance_type.inspect(io)
      io << ", subnet_id="
      @subnet_id.inspect(io)
      io << ", image_id="
      @image_id.inspect(io)
      io << ", automatic_stop_time_minutes="
      @automatic_stop_time_minutes.inspect(io)
      io << ", owner_arn="
      @owner_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", connection_type="
      @connection_type.inspect(io)
      io << ", dry_run="
      @dry_run.inspect(io)
      io << ">"
    end
  end

  class CreateEnvironmentEC2Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the environment that was created.
    member environment_id : ::String, "environmentId"

    define_shape_methods
  end

  class CreateEnvironmentMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment that contains the environment member you
    # want to add.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment member you want to
    # add.
    member user_arn : ::String, "userArn", required: true

    # **Required.**
    # The type of environment member permissions you want to associate with
    # this environment member. Available values include:
    #
    # - `read-only`: Has read-only access to the environment.
    # - `read-write`: Has read-write access to the environment.
    member permissions : (AWS::Cloud9::MemberPermissions | ::String), "permissions", converter: AWS::Cloud9::Converters::MemberPermissions, required: true

    define_shape_methods
  end

  class CreateEnvironmentMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the environment member that was added.
    member membership : AWS::Cloud9::EnvironmentMember, "membership", required: true

    define_shape_methods
  end

  class DeleteEnvironmentMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment to delete the environment member from.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment member to delete
    # from the environment.
    member user_arn : ::String, "userArn", required: true

    define_shape_methods
  end

  class DeleteEnvironmentMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment to delete.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  class DeleteEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeEnvironmentMembershipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of an individual environment member to
    # get information about. If no value is specified, information about all
    # environment members are returned.
    member user_arn : ::String, "userArn"

    # The ID of the environment to get environment member information about.
    member environment_id : ::String, "environmentId"

    # The type of environment member permissions to get information about.
    # Available values include:
    #
    # - `owner`: Owns the environment.
    # - `read-only`: Has read-only access to the environment.
    # - `read-write`: Has read-write access to the environment.
    #
    # If no value is specified, information about all environment members
    # are returned.
    member permissions : ::Array((AWS::Cloud9::Permissions | ::String)), "permissions", converter: ::JSON::ArrayConverter(AWS::Cloud9::Converters::Permissions)

    # During a previous call, if there are more than 25 items in the list,
    # only the first 25 items are returned, along with a unique string
    # called a *next token*. To get the next batch of items in the list,
    # call this operation again, adding the next token to the call. To get
    # all of the items in the list, keep calling this operation with each
    # subsequent next token that is returned, until no more next tokens are
    # returned.
    member next_token : ::String, "nextToken"

    # The maximum number of environment members to get information about.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeEnvironmentMembershipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the environment members for the environment.
    member memberships : ::Array(AWS::Cloud9::EnvironmentMember), "memberships"

    # If there are more than 25 items in the list, only the first 25 items
    # are returned, along with a unique string called a *next token*. To get
    # the next batch of items in the list, call this operation again, adding
    # the next token to the call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeEnvironmentStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment to get status information about.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  class DescribeEnvironmentStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the environment. Available values include:
    #
    # - `connecting`: The environment is connecting.
    # - `creating`: The environment is being created.
    # - `deleting`: The environment is being deleted.
    # - `error`: The environment is in an error state.
    # - `ready`: The environment is ready.
    # - `stopped`: The environment is stopped.
    # - `stopping`: The environment is stopping.
    member status : (AWS::Cloud9::EnvironmentStatus | ::String), "status", converter: AWS::Cloud9::Converters::EnvironmentStatus, required: true

    # **Required.**
    # Any informational message about the status of the environment.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class DescribeEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of individual environments to get information about.
    member environment_ids : ::Array(::String), "environmentIds", required: true

    define_shape_methods
  end

  class DescribeEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the environments that are returned.
    member environments : ::Array(AWS::Cloud9::Environment), "environments"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environments="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about an Cloud9 development environment.
  class Environment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of environment. Valid values include the following:
    #
    # - `ec2`: An Amazon Elastic Compute Cloud (Amazon EC2) instance
    #   connects to the environment.
    # - `ssh`: Your own server connects to the environment.
    member type_ : (AWS::Cloud9::EnvironmentType | ::String), "type", converter: AWS::Cloud9::Converters::EnvironmentType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment owner.
    member owner_arn : ::String, "ownerArn", required: true

    # The ID of the environment.
    member id : ::String, "id"

    # The name of the environment.
    member name : ::String, "name"

    # The description for the environment.
    member description : ::String, "description"

    # The connection type used for connecting to an Amazon EC2 environment.
    # `CONNECT_SSH` is selected by default.
    member connection_type : (AWS::Cloud9::ConnectionType | ::String), "connectionType", converter: AWS::Cloud9::Converters::ConnectionType

    # The state of the environment in its creation or deletion lifecycle.
    member lifecycle : AWS::Cloud9::EnvironmentLifecycle, "lifecycle"

    # Describes the status of Amazon Web Services managed temporary
    # credentials for the Cloud9 environment. Available values are:
    #
    # - `ENABLED_ON_CREATE`
    # - `ENABLED_BY_OWNER`
    # - `DISABLED_BY_DEFAULT`
    # - `DISABLED_BY_OWNER`
    # - `DISABLED_BY_COLLABORATOR`
    # - `PENDING_REMOVAL_BY_COLLABORATOR`
    # - `PENDING_REMOVAL_BY_OWNER`
    # - `FAILED_REMOVAL_BY_COLLABORATOR`
    # - `ENABLED_BY_OWNER`
    # - `DISABLED_BY_DEFAULT`
    member managed_credentials_status : (AWS::Cloud9::ManagedCredentialsStatus | ::String), "managedCredentialsStatus", converter: AWS::Cloud9::Converters::ManagedCredentialsStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", owner_arn="
      @owner_arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", connection_type="
      @connection_type.inspect(io)
      io << ", lifecycle="
      @lifecycle.inspect(io)
      io << ", managed_credentials_status="
      @managed_credentials_status.inspect(io)
      io << ">"
    end
  end

  # Information about the current creation or deletion lifecycle state of an
  # Cloud9 development environment.
  class EnvironmentLifecycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current creation or deletion lifecycle state of the environment.
    #
    # - `CREATING`: The environment is in the process of being created.
    # - `CREATED`: The environment was successfully created.
    # - `CREATE_FAILED`: The environment failed to be created.
    # - `DELETING`: The environment is in the process of being deleted.
    # - `DELETE_FAILED`: The environment failed to delete.
    member status : (AWS::Cloud9::EnvironmentLifecycleStatus | ::String), "status", converter: AWS::Cloud9::Converters::EnvironmentLifecycleStatus

    # Any informational message about the lifecycle state of the
    # environment.
    member reason : ::String, "reason"

    # If the environment failed to delete, the Amazon Resource Name (ARN) of
    # the related Amazon Web Services resource.
    member failure_resource : ::String, "failureResource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Cloud9::EnvironmentLifecycleStatus, EnvironmentLifecycleStatus,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Information about an environment member for an Cloud9 development
  # environment.
  class EnvironmentMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of environment member permissions associated with this
    # environment member. Available values include:
    #
    # - `owner`: Owns the environment.
    # - `read-only`: Has read-only access to the environment.
    # - `read-write`: Has read-write access to the environment.
    member permissions : (AWS::Cloud9::Permissions | ::String), "permissions", converter: AWS::Cloud9::Converters::Permissions, required: true

    # **Required.**
    # The user ID in Identity and Access Management (IAM) of the environment
    # member.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment member.
    member user_arn : ::String, "userArn", required: true

    # **Required.**
    # The ID of the environment for the environment member.
    member environment_id : ::String, "environmentId", required: true

    # The time, expressed in epoch time format, when the environment member
    # last opened the environment.
    member last_access : ::Time, "lastAccess", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Cloud9::EnvironmentStatus, EnvironmentStatus,
    {Error, "error", ""},
    {Creating, "creating", ""},
    {Connecting, "connecting", ""},
    {Ready, "ready", ""},
    {Stopping, "stopping", ""},
    {Stopped, "stopped", ""},
    {Deleting, "deleting", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Cloud9::EnvironmentType, EnvironmentType,
    {Ssh, "ssh", ""},
    {Ec2, "ec2", ""},
  )

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member class_name : ::String, "className"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # An access permissions issue occurred.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member class_name : ::String, "className"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # An internal server error occurred.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member class_name : ::String, "className"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # A service limit was exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # During a previous call, if there are more than 25 items in the list,
    # only the first 25 items are returned, along with a unique string
    # called a *next token*. To get the next batch of items in the list,
    # call this operation again, adding the next token to the call. To get
    # all of the items in the list, keep calling this operation with each
    # subsequent next token that is returned, until no more next tokens are
    # returned.
    member next_token : ::String, "nextToken"

    # The maximum number of environments to get identifiers for.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If there are more than 25 items in the list, only the first 25 items
    # are returned, along with a unique string called a *next token*. To get
    # the next batch of items in the list, call this operation again, adding
    # the next token to the call.
    member next_token : ::String, "nextToken"

    # The list of environment identifiers.
    member environment_ids : ::Array(::String), "environmentIds"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Cloud9 development environment
    # to get the tags for.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags associated with the Cloud9 development environment.
    member tags : ::Array(AWS::Cloud9::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Cloud9::ManagedCredentialsAction, ManagedCredentialsAction,
    {Enable, "ENABLE", ""},
    {Disable, "DISABLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Cloud9::ManagedCredentialsStatus, ManagedCredentialsStatus,
    {EnabledOnCreate, "ENABLED_ON_CREATE", ""},
    {EnabledByOwner, "ENABLED_BY_OWNER", ""},
    {DisabledByDefault, "DISABLED_BY_DEFAULT", ""},
    {DisabledByOwner, "DISABLED_BY_OWNER", ""},
    {DisabledByCollaborator, "DISABLED_BY_COLLABORATOR", ""},
    {PendingRemovalByCollaborator, "PENDING_REMOVAL_BY_COLLABORATOR", ""},
    {PendingStartRemovalByCollaborator, "PENDING_START_REMOVAL_BY_COLLABORATOR", ""},
    {PendingRemovalByOwner, "PENDING_REMOVAL_BY_OWNER", ""},
    {PendingStartRemovalByOwner, "PENDING_START_REMOVAL_BY_OWNER", ""},
    {FailedRemovalByCollaborator, "FAILED_REMOVAL_BY_COLLABORATOR", ""},
    {FailedRemovalByOwner, "FAILED_REMOVAL_BY_OWNER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Cloud9::MemberPermissions, MemberPermissions,
    {ReadWrite, "read-write", ""},
    {ReadOnly, "read-only", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member class_name : ::String, "className"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # The target resource cannot be found.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Cloud9::Permissions, Permissions,
    {Owner, "owner", ""},
    {ReadWrite, "read-write", ""},
    {ReadOnly, "read-only", ""},
  )

  # Metadata that is associated with Amazon Web Services resources. In
  # particular, a name-value pair that can be associated with an Cloud9
  # development environment. There are two types of tags: *user tags* and
  # *system tags*. A user tag is created by the user. A system tag is
  # automatically created by Amazon Web Services services. A system tag is
  # prefixed with `"aws:"` and cannot be modified by the user.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The **name** part of a tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The **value** part of a tag.
    member value : ::String, "Value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Cloud9 development environment
    # to add tags to.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The list of tags to add to the given Cloud9 development environment.
    member tags : ::Array(AWS::Cloud9::Tag), "Tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member class_name : ::String, "className"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # Too many service requests were made over the given time period.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Cloud9 development environment
    # to remove tags from.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tag names of the tags to remove from the given Cloud9 development
    # environment.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateEnvironmentMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment for the environment member whose settings
    # you want to change.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment member whose
    # settings you want to change.
    member user_arn : ::String, "userArn", required: true

    # **Required.**
    # The replacement type of environment member permissions you want to
    # associate with this environment member. Available values include:
    #
    # - `read-only`: Has read-only access to the environment.
    # - `read-write`: Has read-write access to the environment.
    member permissions : (AWS::Cloud9::MemberPermissions | ::String), "permissions", converter: AWS::Cloud9::Converters::MemberPermissions, required: true

    define_shape_methods
  end

  class UpdateEnvironmentMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the environment member whose settings were changed.
    member membership : AWS::Cloud9::EnvironmentMember, "membership"

    define_shape_methods
  end

  class UpdateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment to change settings.
    member environment_id : ::String, "environmentId", required: true

    # A replacement name for the environment.
    member name : ::String, "name"

    # Any new or replacement description for the environment.
    member description : ::String, "description"

    # Allows the environment owner to turn on or turn off the Amazon Web
    # Services managed temporary credentials for an Cloud9 environment by
    # using one of the following values:
    #
    # - `ENABLE`
    # - `DISABLE`
    #
    # **Note:**
    #
    # Only the environment owner can change the status of managed temporary
    # credentials. An `AccessDeniedException` is thrown if an attempt to
    # turn on or turn off managed temporary credentials is made by an
    # account that's not the environment owner.
    member managed_credentials_action : (AWS::Cloud9::ManagedCredentialsAction | ::String), "managedCredentialsAction", converter: AWS::Cloud9::Converters::ManagedCredentialsAction

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_id="
      @environment_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", managed_credentials_action="
      @managed_credentials_action.inspect(io)
      io << ">"
    end
  end

  class UpdateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end
end
