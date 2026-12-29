require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::GameLift
  class AcceptMatchRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for a matchmaking ticket. The ticket must be in
    # status `REQUIRES_ACCEPTANCE`; otherwise this request will fail.
    member ticket_id : ::String, "TicketId", required: true

    # **Required.**
    # A unique identifier for a player delivering the response. This
    # parameter can include one or multiple player IDs.
    member player_ids : ::Array(::String), "PlayerIds", required: true

    # **Required.**
    # Player response to the proposed match.
    member acceptance_type : (AWS::GameLift::AcceptanceType | ::String), "AcceptanceType", converter: AWS::GameLift::Converters::AcceptanceType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ticket_id="
      @ticket_id.inspect(io)
      io << ", player_ids="
      io << "[REDACTED]"
      io << ", acceptance_type="
      @acceptance_type.inspect(io)
      io << ">"
    end
  end

  class AcceptMatchResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::AcceptanceType, AcceptanceType,
    {Accept, "ACCEPT", ""},
    {Reject, "REJECT", ""},
  )

  # Properties that describe an alias resource.
  #
  # **Related actions**
  #
  # [All APIs by
  # task](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-awssdk.html#reference-awssdk-resources-fleets)
  class Alias
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the alias. Alias IDs are unique within a
    # Region.
    member alias_id : ::String, "AliasId"

    # A descriptive label that is associated with an alias. Alias names do
    # not need to be unique.
    member name : ::String, "Name"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers alias resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::alias/alias-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    # In a GameLift alias ARN, the resource ID matches the alias ID value.
    member alias_arn : ::String, "AliasArn"

    # A human-readable description of an alias.
    member description : ::String, "Description"

    # The routing configuration, including routing type and fleet target,
    # for the alias.
    member routing_strategy : AWS::GameLift::RoutingStrategy, "RoutingStrategy"

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that this data object was last modified. Format is a number
    # expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Amazon GameLift Servers configuration options for your Anywhere fleets.
  class AnywhereConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The cost to run your fleet per hour. Amazon GameLift Servers uses the
    # provided cost of your fleet to balance usage in queues. For more
    # information about queues, see [Setting up
    # queues](https://docs.aws.amazon.com/gamelift/latest/developerguide/queues-intro.html)
    # in the *Amazon GameLift Servers Developer Guide*.
    member cost : ::String, "Cost", required: true

    define_shape_methods
  end

  # Values for use in player attribute key-value pairs. This object lets you
  # specify an attribute value using any of the valid data types: string,
  # number, string array, or data map. Each `AttributeValue` object can use
  # only one of the available properties.
  class AttributeValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # For single string values. Maximum string length is 100 characters.
    member s : ::String, "S"

    # For number values, expressed as double.
    member n : ::Float64, "N", converter: AWS::JSON::Float64Converter

    # For a list of up to 100 strings. Maximum length for each string is 100
    # characters. Duplicate values are not recognized; all occurrences of
    # the repeated value after the first of a repeated value are ignored.
    member sl : ::Array(::String), "SL"

    # For a map of up to 10 data type:value pairs. Maximum length for each
    # string value is 100 characters.
    member sdm : ::Hash(::String, ::Float64), "SDM", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    define_shape_methods
  end

  # Amazon Web Services account security credentials that allow interactions
  # with Amazon GameLift Servers resources. The credentials are temporary
  # and valid for a limited time span. You can request fresh credentials at
  # any time.
  #
  # Amazon Web Services security credentials consist of three parts: an
  # access key ID, a secret access key, and a session token. You must use
  # all three parts together to authenticate your access requests.
  #
  # You need Amazon Web Services credentials for the following tasks:
  #
  # - To upload a game server build directly to Amazon GameLift Servers S3
  #   storage using `CreateBuild`. To get access for this task, call
  #   [https://docs.aws.amazon.com/gamelift/latest/apireference/API_RequestUploadCredentials.html](https://docs.aws.amazon.com/gamelift/latest/apireference/API_RequestUploadCredentials.html).
  # - To remotely connect to an active Amazon GameLift Servers fleet
  #   instance. To get remote access, call
  #   [https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetComputeAccess.html](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetComputeAccess.html).
  class AwsCredentials
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The access key ID that identifies the temporary security credentials.
    member access_key_id : ::String, "AccessKeyId"

    # The secret access key that can be used to sign requests.
    member secret_access_key : ::String, "SecretAccessKey"

    # The token that users must pass to the service API to use the temporary
    # credentials.
    member session_token : ::String, "SessionToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      io << "[REDACTED]"
      io << ", secret_access_key="
      io << "[REDACTED]"
      io << ", session_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::BackfillMode, BackfillMode,
    {Automatic, "AUTOMATIC", ""},
    {Manual, "MANUAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::BalancingStrategy, BalancingStrategy,
    {SpotOnly, "SPOT_ONLY", ""},
    {SpotPreferred, "SPOT_PREFERRED", ""},
    {OnDemandOnly, "ON_DEMAND_ONLY", ""},
  )

  # Properties describing a custom game build.
  #
  # [All APIs by
  # task](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-awssdk.html#reference-awssdk-resources-fleets)
  class Build
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the build.
    member build_id : ::String, "BuildId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers build resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::build/build-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    # In a GameLift build ARN, the resource ID matches the *BuildId* value.
    member build_arn : ::String, "BuildArn"

    # A descriptive label that is associated with a build. Build names do
    # not need to be unique. It can be set using
    # [CreateBuild](https://docs.aws.amazon.com/gamelift/latest/apireference/API_CreateBuild.html)
    # or
    # [UpdateBuild](https://docs.aws.amazon.com/gamelift/latest/apireference/UpdateBuild).
    member name : ::String, "Name"

    # Version information that is associated with a build or script. Version
    # strings do not need to be unique.
    member version : ::String, "Version"

    # Current status of the build.
    #
    # Possible build statuses include the following:
    #
    # - **INITIALIZED** -- A new build has been defined, but no files have
    #   been uploaded. You cannot create fleets for builds that are in this
    #   status. When a build is successfully created, the build status is
    #   set to this value.
    # - **READY** -- The game build has been successfully uploaded. You can
    #   now create new fleets for this build.
    # - **FAILED** -- The game build upload failed. You cannot create new
    #   fleets for this build.
    member status : (AWS::GameLift::BuildStatus | ::String), "Status", converter: AWS::GameLift::Converters::BuildStatus

    # File size of the uploaded game build, expressed in bytes. When the
    # build status is `INITIALIZED` or when using a custom Amazon S3 storage
    # location, this value is 0.
    member size_on_disk : ::Int64, "SizeOnDisk"

    # Operating system that the game server binaries are built to run on.
    # This value determines the type of fleet resources that you can use for
    # this build.
    #
    # **Note:**
    #
    # Amazon Linux 2 (AL2) will reach end of support on 6/30/2026. See more
    # details in the [Amazon Linux 2
    # FAQs](http://aws.amazon.com/amazon-linux-2/faqs/). For game servers
    # that are hosted on AL2 and use server SDK version 4.x for Amazon
    # GameLift Servers, first update the game server build to server SDK
    # 5.x, and then deploy to AL2023 instances. See [Migrate to server SDK
    # version
    # 5.](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-serversdk5-migration.html)
    member operating_system : (AWS::GameLift::OperatingSystem | ::String), "OperatingSystem", converter: AWS::GameLift::Converters::OperatingSystem

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon GameLift Servers Server SDK version used to develop your
    # game server.
    member server_sdk_version : ::String, "ServerSdkVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::BuildStatus, BuildStatus,
    {Initialized, "INITIALIZED", ""},
    {Ready, "READY", ""},
    {Failed, "FAILED", ""},
  )

  # Determines whether a TLS/SSL certificate is generated for a fleet. This
  # feature must be enabled when creating the fleet. All instances in a
  # fleet share the same certificate. The certificate can be retrieved by
  # calling the [Amazon GameLift Servers Server
  # SDK](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-serversdk.html)
  # operation `GetInstanceCertificate`.
  class CertificateConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Indicates whether a TLS/SSL certificate is generated for a fleet.
    #
    # Valid values include:
    #
    # - **GENERATED** - Generate a TLS/SSL certificate for this fleet.
    # - **DISABLED** - (default) Do not generate a TLS/SSL certificate for
    #   this fleet.
    member certificate_type : (AWS::GameLift::CertificateType | ::String), "CertificateType", converter: AWS::GameLift::Converters::CertificateType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::CertificateType, CertificateType,
    {Disabled, "DISABLED", ""},
    {Generated, "GENERATED", ""},
  )

  # Filters which game servers may be claimed when calling
  # `ClaimGameServer`.
  class ClaimFilterOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of instance statuses that game servers may be claimed on. If
    # provided, the list must contain the `ACTIVE` status.
    member instance_statuses : ::Array((AWS::GameLift::FilterInstanceStatus | ::String)), "InstanceStatuses", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::FilterInstanceStatus)

    define_shape_methods
  end

  class ClaimGameServerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the game server group where the game server is
    # running. If you are not specifying a game server to claim, this value
    # identifies where you want Amazon GameLift Servers FleetIQ to look for
    # an available game server to claim.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # A custom string that uniquely identifies the game server to claim. If
    # this parameter is left empty, Amazon GameLift Servers FleetIQ searches
    # for an available game server in the specified game server group.
    member game_server_id : ::String, "GameServerId"

    # A set of custom game server properties, formatted as a single string
    # value. This data is passed to a game client or service when it
    # requests information on game servers.
    member game_server_data : ::String, "GameServerData"

    # Object that restricts how a claimed game server is chosen.
    member filter_option : AWS::GameLift::ClaimFilterOption, "FilterOption"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_server_group_name="
      @game_server_group_name.inspect(io)
      io << ", game_server_id="
      @game_server_id.inspect(io)
      io << ", game_server_data="
      io << "[REDACTED]"
      io << ", filter_option="
      @filter_option.inspect(io)
      io << ">"
    end
  end

  class ClaimGameServerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Object that describes the newly claimed game server.
    member game_server : AWS::GameLift::GameServer, "GameServer"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_server="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ComparisonOperatorType, ComparisonOperatorType,
    {GreaterThanOrEqualToThreshold, "GreaterThanOrEqualToThreshold", ""},
    {GreaterThanThreshold, "GreaterThanThreshold", ""},
    {LessThanThreshold, "LessThanThreshold", ""},
    {LessThanOrEqualToThreshold, "LessThanOrEqualToThreshold", ""},
  )

  # An Amazon GameLift Servers compute resource for hosting your game
  # servers. Computes in an Amazon GameLift Servers fleet differ depending
  # on the fleet's compute type property as follows:
  #
  # - For managed EC2 fleets, a compute is an EC2 instance.
  # - For Anywhere fleets, a compute is a computing resource that you
  #   provide and is registered to the fleet.
  # - For managed container fleets, a compute is a container group in the
  #   fleet.
  class Compute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet that the compute belongs to.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name (ARN) of the fleet that the compute belongs
    # to.
    member fleet_arn : ::String, "FleetArn"

    # A descriptive label for the compute resource. For instances in a
    # managed EC2 fleet, the compute name is the same value as the
    # `InstanceId` ID.
    member compute_name : ::String, "ComputeName"

    # The ARN that is assigned to a compute resource and uniquely identifies
    # it. ARNs are unique across locations. Instances in managed EC2 fleets
    # are not assigned a Compute ARN.
    member compute_arn : ::String, "ComputeArn"

    # The IP address of a compute resource. Amazon GameLift Servers requires
    # a DNS name or IP address for a compute.
    member ip_address : ::String, "IpAddress"

    # The DNS name of a compute resource. Amazon GameLift Servers requires a
    # DNS name or IP address for a compute.
    member dns_name : ::String, "DnsName"

    # Current status of the compute. A compute must have an `ACTIVE` status
    # to host game sessions. Valid values include `PENDING`, `ACTIVE`,
    # `TERMINATING`, and `IMPAIRED`.
    #
    # **Note:**
    #
    # While the ComputeStatus enum type is valid for Container based
    # servers, the result may also include other non-enumerated string
    # values such as "Active" for fleets which are not Container-based.
    member compute_status : (AWS::GameLift::ComputeStatus | ::String), "ComputeStatus", converter: AWS::GameLift::Converters::ComputeStatus

    # The name of the custom location you added to the fleet that this
    # compute resource resides in.
    member location : ::String, "Location"

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of operating system on the compute resource.
    #
    # **Note:**
    #
    # Amazon Linux 2 (AL2) will reach end of support on 6/30/2026. See more
    # details in the [Amazon Linux 2
    # FAQs](http://aws.amazon.com/aws.amazon.com/amazon-linux-2/faqs/). For
    # game servers that are hosted on AL2 and use server SDK version 4.x for
    # Amazon GameLift Servers, first update the game server build to server
    # SDK 5.x, and then deploy to AL2023 instances. See [Migrate to server
    # SDK version
    # 5.](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-serversdk5-migration.html)
    member operating_system : (AWS::GameLift::OperatingSystem | ::String), "OperatingSystem", converter: AWS::GameLift::Converters::OperatingSystem

    # The Amazon EC2 instance type that the fleet uses. For registered
    # computes in an Amazon GameLift Servers Anywhere fleet, this property
    # is empty.
    member type_ : (AWS::GameLift::EC2InstanceType | ::String), "Type", converter: AWS::GameLift::Converters::EC2InstanceType

    # The Amazon GameLift Servers SDK endpoint connection for a registered
    # compute resource in an Anywhere fleet. The game servers on the compute
    # use this endpoint to connect to the Amazon GameLift Servers service.
    member game_lift_service_sdk_endpoint : ::String, "GameLiftServiceSdkEndpoint"

    # The endpoint of the Amazon GameLift Servers Agent.
    member game_lift_agent_endpoint : ::String, "GameLiftAgentEndpoint"

    # The `InstanceID` of the EC2 instance that is hosting the compute.
    member instance_id : ::String, "InstanceId"

    # A set of attributes for each container in the compute.
    member container_attributes : ::Array(AWS::GameLift::ContainerAttribute), "ContainerAttributes"

    # The game server container group definition for the compute.
    member game_server_container_group_definition_arn : ::String, "GameServerContainerGroupDefinitionArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", fleet_arn="
      @fleet_arn.inspect(io)
      io << ", compute_name="
      @compute_name.inspect(io)
      io << ", compute_arn="
      @compute_arn.inspect(io)
      io << ", ip_address="
      io << "[REDACTED]"
      io << ", dns_name="
      @dns_name.inspect(io)
      io << ", compute_status="
      @compute_status.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", game_lift_service_sdk_endpoint="
      @game_lift_service_sdk_endpoint.inspect(io)
      io << ", game_lift_agent_endpoint="
      @game_lift_agent_endpoint.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", container_attributes="
      @container_attributes.inspect(io)
      io << ", game_server_container_group_definition_arn="
      @game_server_container_group_definition_arn.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ComputeStatus, ComputeStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Terminating, "TERMINATING", ""},
    {Impaired, "IMPAIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ComputeType, ComputeType,
    {Ec2, "EC2", ""},
    {Anywhere, "ANYWHERE", ""},
  )

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a service resource associated with the request. Resolve the conflict
  # before retrying this request.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # The set of port numbers to open on each instance in a container fleet.
  # Connection ports are used by inbound traffic to connect with processes
  # that are running in containers on the fleet.
  #
  # The port range must not overlap with the Amazon GameLift Servers
  # reserved port range `4092-4191`. This range is reserved for internal
  # Amazon GameLift Servers services.
  class ConnectionPortRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Starting value for the port range.
    member from_port : ::Int32, "FromPort", required: true

    # **Required.**
    # Ending value for the port. Port numbers are end-inclusive. This value
    # must be equal to or greater than `FromPort`.
    member to_port : ::Int32, "ToPort", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " from_port="
      io << "[REDACTED]"
      io << ", to_port="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A unique identifier for a container in a container fleet compute.
  #
  # **Returned by:**
  # [DescribeCompute](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeCompute.html)
  class ContainerAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier for a container that's running in a compute.
    member container_name : ::String, "ContainerName"

    # The runtime ID for the container that's running in a compute. This
    # value is unique within the compute.
    member container_runtime_id : ::String, "ContainerRuntimeId"

    define_shape_methods
  end

  # A container's dependency on another container in the same container
  # group. The dependency impacts how the dependent container is able to
  # start or shut down based on the status of the other container.
  #
  # For example, *ContainerA* is configured with the following dependency: a
  # `START` dependency on *ContainerB*. This means that *ContainerA* can't
  # start until *ContainerB* has started. It also means that *ContainerA*
  # must shut down before *ContainerB*.
  #
  # **Part of:**
  # [GameServerContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinition.html),
  # [GameServerContainerDefinitionInput](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinitionInput.html),
  # [SupportContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinition.html),
  # [SupportContainerDefinitionInput](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinitionInput.html)
  class ContainerDependency
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A descriptive label for the container definition that this container
    # depends on.
    member container_name : ::String, "ContainerName", required: true

    # **Required.**
    # The condition that the dependency container must reach before the
    # dependent container can start. Valid conditions include:
    #
    # - START - The dependency container must have started.
    # - COMPLETE - The dependency container has run to completion (exits).
    #   Use this condition with nonessential containers, such as those that
    #   run a script and then exit. The dependency container can't be an
    #   essential container.
    # - SUCCESS - The dependency container has run to completion and exited
    #   with a zero status. The dependency container can't be an essential
    #   container.
    # - HEALTHY - The dependency container has passed its Docker health
    #   check. Use this condition with dependency containers that have
    #   health checks configured. This condition is confirmed at container
    #   group startup only.
    member condition : (AWS::GameLift::ContainerDependencyCondition | ::String), "Condition", converter: AWS::GameLift::Converters::ContainerDependencyCondition, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ContainerDependencyCondition, ContainerDependencyCondition,
    {Start, "START", ""},
    {Complete, "COMPLETE", ""},
    {Success, "SUCCESS", ""},
    {Healthy, "HEALTHY", ""},
  )

  # An environment variable to set inside a container, in the form of a
  # key-value pair.
  #
  # **Part of:**
  # [GameServerContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinition.html),
  # [GameServerContainerDefinitionInput](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinitionInput.html),
  # [SupportContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinition.html),
  # [SupportContainerDefinitionInput](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinitionInput.html)
  class ContainerEnvironment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The environment variable name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The environment variable value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Describes an Amazon GameLift Servers managed container fleet.
  class ContainerFleet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the container fleet to retrieve.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    # In a GameLift fleet ARN, the resource ID matches the `FleetId` value.
    member fleet_arn : ::String, "FleetArn"

    # The unique identifier for an Identity and Access Management (IAM) role
    # with permissions to run your containers on resources that are managed
    # by Amazon GameLift Servers. See [Set up an IAM service
    # role](https://docs.aws.amazon.com/gamelift/latest/developerguide/setting-up-role.html).
    # This fleet property can't be changed.
    member fleet_role_arn : ::String, "FleetRoleArn"

    # The name of the fleet's game server container group definition, which
    # describes how to deploy containers with your game server build and
    # support software onto each fleet instance.
    member game_server_container_group_definition_name : ::String, "GameServerContainerGroupDefinitionName"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to the fleet's game server container group. The ARN
    # value also identifies the specific container group definition version
    # in use.
    member game_server_container_group_definition_arn : ::String, "GameServerContainerGroupDefinitionArn"

    # The name of the fleet's per-instance container group definition.
    member per_instance_container_group_definition_name : ::String, "PerInstanceContainerGroupDefinitionName"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to the fleet's per-instance container group. The ARN
    # value also identifies the specific container group definition version
    # in use.
    member per_instance_container_group_definition_arn : ::String, "PerInstanceContainerGroupDefinitionArn"

    member instance_connection_port_range : AWS::GameLift::ConnectionPortRange, "InstanceConnectionPortRange"

    # The IP address ranges and port settings that allow inbound traffic to
    # access game server processes and other processes on this fleet.
    member instance_inbound_permissions : ::Array(AWS::GameLift::IpPermission), "InstanceInboundPermissions"

    # The number of times to replicate the game server container group on
    # each fleet instance.
    member game_server_container_groups_per_instance : ::Int32, "GameServerContainerGroupsPerInstance"

    # The calculated maximum number of game server container groups that can
    # be deployed on each fleet instance. The calculation depends on the
    # resource needs of the container group and the CPU and memory resources
    # of the fleet's instance type.
    member maximum_game_server_container_groups_per_instance : ::Int32, "MaximumGameServerContainerGroupsPerInstance"

    # The Amazon EC2 instance type to use for all instances in the fleet.
    # Instance type determines the computing resources and processing power
    # that's available to host your game servers. This includes CPU, memory,
    # storage, and networking capacity. You can't update this fleet
    # property.
    member instance_type : ::String, "InstanceType"

    # Indicates whether the fleet uses On-Demand or Spot instances for this
    # fleet. Learn more about when to use [On-Demand versus Spot
    # Instances](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-ec2-instances.html#gamelift-ec2-instances-spot).
    # You can't update this fleet property.
    #
    # By default, this property is set to `ON_DEMAND`.
    member billing_type : (AWS::GameLift::ContainerFleetBillingType | ::String), "BillingType", converter: AWS::GameLift::Converters::ContainerFleetBillingType

    # A meaningful description of the container fleet.
    member description : ::String, "Description"

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of an Amazon Web Services CloudWatch metric group to add this
    # fleet to. Metric groups aggregate metrics for multiple fleets.
    member metric_groups : ::Array(::String), "MetricGroups"

    # Determines whether Amazon GameLift Servers can shut down game sessions
    # on the fleet that are actively running and hosting players. Amazon
    # GameLift Servers might prompt an instance shutdown when scaling down
    # fleet capacity or when retiring unhealthy instances. You can also set
    # game session protection for individual game sessions using
    # [UpdateGameSession](gamelift/latest/apireference/API_UpdateGameSession.html).
    #
    # - **NoProtection** -- Game sessions can be shut down during active
    #   gameplay.
    # - **FullProtection** -- Game sessions in `ACTIVE` status can't be shut
    #   down.
    member new_game_session_protection_policy : (AWS::GameLift::ProtectionPolicy | ::String), "NewGameSessionProtectionPolicy", converter: AWS::GameLift::Converters::ProtectionPolicy

    # A policy that limits the number of game sessions that each individual
    # player can create on instances in this fleet. The limit applies for a
    # specified span of time.
    member game_session_creation_limit_policy : AWS::GameLift::GameSessionCreationLimitPolicy, "GameSessionCreationLimitPolicy"

    # The current status of the container fleet.
    #
    # - `PENDING` -- A new container fleet has been requested.
    # - `CREATING` -- A new container fleet resource is being created.
    # - `CREATED` -- A new container fleet resource has been created. No
    #   fleet instances have been deployed.
    # - `ACTIVATING` -- New container fleet instances are being deployed.
    # - `ACTIVE` -- The container fleet has been deployed and is ready to
    #   host game sessions.
    # - `UPDATING` -- The container fleet is being updated. A deployment is
    #   in progress.
    # - `EXPIRED` -- The container fleet has been expired. The fleet is
    #   scaled down to zero instances and cannot host new game sessions.
    member status : (AWS::GameLift::ContainerFleetStatus | ::String), "Status", converter: AWS::GameLift::Converters::ContainerFleetStatus

    # Information about the most recent deployment for the container fleet.
    member deployment_details : AWS::GameLift::DeploymentDetails, "DeploymentDetails"

    # The method that is used to collect container logs for the fleet.
    # Amazon GameLift Servers saves all standard output for each container
    # in logs, including game session logs.
    #
    # - `CLOUDWATCH` -- Send logs to an Amazon CloudWatch log group that you
    #   define. Each container emits a log stream, which is organized in the
    #   log group.
    # - `S3` -- Store logs in an Amazon S3 bucket that you define.
    # - `NONE` -- Don't collect container logs.
    member log_configuration : AWS::GameLift::LogConfiguration, "LogConfiguration"

    # Information about the container fleet's remote locations where fleet
    # instances are deployed.
    member location_attributes : ::Array(AWS::GameLift::ContainerFleetLocationAttributes), "LocationAttributes"

    # Indicates whether player gateway is enabled for this container fleet.
    # Player gateway provides benefits such as DDoS protection with
    # negligible impact to latency.
    #
    # If `ENABLED` or `REQUIRED`, game clients can use player gateway to
    # connect with the game server. If `DISABLED`, game clients cannot use
    # player gateway. Instead, they have to directly connect to the game
    # server.
    member player_gateway_mode : (AWS::GameLift::PlayerGatewayMode | ::String), "PlayerGatewayMode", converter: AWS::GameLift::Converters::PlayerGatewayMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", fleet_arn="
      @fleet_arn.inspect(io)
      io << ", fleet_role_arn="
      @fleet_role_arn.inspect(io)
      io << ", game_server_container_group_definition_name="
      @game_server_container_group_definition_name.inspect(io)
      io << ", game_server_container_group_definition_arn="
      @game_server_container_group_definition_arn.inspect(io)
      io << ", per_instance_container_group_definition_name="
      @per_instance_container_group_definition_name.inspect(io)
      io << ", per_instance_container_group_definition_arn="
      @per_instance_container_group_definition_arn.inspect(io)
      io << ", instance_connection_port_range="
      io << "[REDACTED]"
      io << ", instance_inbound_permissions="
      io << "[REDACTED]"
      io << ", game_server_container_groups_per_instance="
      @game_server_container_groups_per_instance.inspect(io)
      io << ", maximum_game_server_container_groups_per_instance="
      @maximum_game_server_container_groups_per_instance.inspect(io)
      io << ", instance_type="
      @instance_type.inspect(io)
      io << ", billing_type="
      @billing_type.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", metric_groups="
      @metric_groups.inspect(io)
      io << ", new_game_session_protection_policy="
      @new_game_session_protection_policy.inspect(io)
      io << ", game_session_creation_limit_policy="
      @game_session_creation_limit_policy.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", deployment_details="
      @deployment_details.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ", location_attributes="
      @location_attributes.inspect(io)
      io << ", player_gateway_mode="
      @player_gateway_mode.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ContainerFleetBillingType, ContainerFleetBillingType,
    {OnDemand, "ON_DEMAND", ""},
    {Spot, "SPOT", ""},
  )

  # Details about a location in a multi-location container fleet.
  class ContainerFleetLocationAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A location identifier.
    member location : ::String, "Location"

    # The status of fleet activity in the location.
    #
    # - `PENDING` -- A new container fleet has been requested.
    # - `CREATING` -- A new container fleet resource is being created.
    # - `CREATED` -- A new container fleet resource has been created. No
    #   fleet instances have been deployed.
    # - `ACTIVATING` -- New container fleet instances are being deployed.
    # - `ACTIVE` -- The container fleet has been deployed and is ready to
    #   host game sessions.
    # - `UPDATING` -- The container fleet is being updated. A deployment is
    #   in progress.
    # - `EXPIRED` -- The container fleet has been expired. The fleet is
    #   scaled down to zero instances and cannot host new game sessions.
    member status : (AWS::GameLift::ContainerFleetLocationStatus | ::String), "Status", converter: AWS::GameLift::Converters::ContainerFleetLocationStatus

    # The current status of player gateway in this location for this
    # container fleet. Note, even if a container fleet has PlayerGatewayMode
    # configured as `ENABLED`, player gateway might not be available in a
    # specific location. For more information about locations where player
    # gateway is supported, see [Amazon GameLift Servers service
    # locations](https://docs.aws.amazon.com/gameliftservers/latest/developerguide/gamelift-regions.html).
    #
    # Possible values include:
    #
    # - `ENABLED` -- Player gateway is available for this container fleet
    #   location.
    # - `DISABLED` -- Player gateway is not available for this container
    #   fleet location.
    member player_gateway_status : (AWS::GameLift::PlayerGatewayStatus | ::String), "PlayerGatewayStatus", converter: AWS::GameLift::Converters::PlayerGatewayStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ContainerFleetLocationStatus, ContainerFleetLocationStatus,
    {Pending, "PENDING", ""},
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Expired, "EXPIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ContainerFleetRemoveAttribute, ContainerFleetRemoveAttribute,
    {PerInstanceContainerGroupDefinition, "PER_INSTANCE_CONTAINER_GROUP_DEFINITION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ContainerFleetStatus, ContainerFleetStatus,
    {Pending, "PENDING", ""},
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Expired, "EXPIRED", ""},
  )

  # The properties that describe a container group resource. You can update
  # all properties of a container group definition. Updates to a container
  # group definition are saved as new versions.
  #
  # **Used with:**
  # [CreateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_CreateContainerGroupDefinition.html)
  #
  # **Returned by:**
  # [DescribeContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeContainerGroupDefinition.html),
  # [ListContainerGroupDefinitions](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ListContainerGroupDefinitions.html),
  # [UpdateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateContainerGroupDefinition.html)
  class ContainerGroupDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to an Amazon GameLift Servers
    # `ContainerGroupDefinition` resource. It uniquely identifies the
    # resource across all Amazon Web Services Regions. Format is
    # `arn:aws:gamelift:[region]::containergroupdefinition/[container group
    # definition name]:[version]`.
    member container_group_definition_arn : ::String, "ContainerGroupDefinitionArn"

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The platform that all containers in the container group definition run
    # on.
    #
    # **Note:**
    #
    # Amazon Linux 2 (AL2) will reach end of support on 6/30/2026. See more
    # details in the [Amazon Linux 2
    # FAQs](http://aws.amazon.com/amazon-linux-2/faqs/). For game servers
    # that are hosted on AL2 and use server SDK version 4.x for Amazon
    # GameLift Servers, first update the game server build to server SDK
    # 5.x, and then deploy to AL2023 instances. See [Migrate to server SDK
    # version
    # 5.](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-serversdk5-migration.html)
    member operating_system : (AWS::GameLift::ContainerOperatingSystem | ::String), "OperatingSystem", converter: AWS::GameLift::Converters::ContainerOperatingSystem

    # **Required.**
    # A descriptive identifier for the container group definition. The name
    # value is unique in an Amazon Web Services Region.
    member name : ::String, "Name", required: true

    # The type of container group. Container group type determines how
    # Amazon GameLift Servers deploys the container group on each fleet
    # instance.
    member container_group_type : (AWS::GameLift::ContainerGroupType | ::String), "ContainerGroupType", converter: AWS::GameLift::Converters::ContainerGroupType

    # The amount of memory (in MiB) on a fleet instance to allocate for the
    # container group. All containers in the group share these resources.
    #
    # You can set a limit for each container definition in the group. If
    # individual containers have limits, this total value must be greater
    # than any individual container's memory limit.
    member total_memory_limit_mebibytes : ::Int32, "TotalMemoryLimitMebibytes"

    # The amount of vCPU units on a fleet instance to allocate for the
    # container group (1 vCPU is equal to 1024 CPU units). All containers in
    # the group share these resources. You can set a vCPU reservation for
    # each container definition in the group. If individual containers have
    # reservations, this total value must be equal to or greater than the
    # sum of the reservations for each container in the group.
    #
    # For a game server container group, if this property is set, Amazon
    # GameLift Servers uses this value to calculate how many game server
    # container groups fit on an instance. If this property isn't set, the
    # group's containers can use up to the instance's available vCPU, and
    # Amazon GameLift Servers uses the sum of the containers' `Vcpu` values
    # to calculate how many game server container groups fit on an instance.
    member total_vcpu_limit : ::Float64, "TotalVcpuLimit", converter: AWS::JSON::Float64Converter

    # The definition for the game server container in this group. This
    # property is used only when the container group type is `GAME_SERVER`.
    # This container definition specifies a container image with the game
    # server build.
    member game_server_container_definition : AWS::GameLift::GameServerContainerDefinition, "GameServerContainerDefinition"

    # The set of definitions for support containers in this group. A
    # container group definition might have zero support container
    # definitions. Support containers can be used in any type of container
    # group.
    member support_container_definitions : ::Array(AWS::GameLift::SupportContainerDefinition), "SupportContainerDefinitions"

    # Indicates the version of a particular container group definition. This
    # number is incremented automatically when you update a container group
    # definition. You can view, update, or delete individual versions or the
    # entire container group definition.
    member version_number : ::Int32, "VersionNumber"

    # An optional description that was provided for a container group
    # definition update. Each version can have a unique description.
    member version_description : ::String, "VersionDescription"

    # Current status of the container group definition resource. Values
    # include:
    #
    # - `COPYING` -- Amazon GameLift Servers is in the process of making
    #   copies of all container images that are defined in the group. While
    #   in this state, the resource can't be used to create a container
    #   fleet.
    # - `READY` -- Amazon GameLift Servers has copied the registry images
    #   for all containers that are defined in the group. You can use a
    #   container group definition in this status to create a container
    #   fleet.
    # - `FAILED` -- Amazon GameLift Servers failed to create a valid
    #   container group definition resource. For more details on the cause
    #   of the failure, see `StatusReason`. A container group definition
    #   resource in failed status will be deleted within a few minutes.
    member status : (AWS::GameLift::ContainerGroupDefinitionStatus | ::String), "Status", converter: AWS::GameLift::Converters::ContainerGroupDefinitionStatus

    # Additional information about a container group definition that's in
    # `FAILED` status. Possible reasons include:
    #
    # - An internal issue prevented Amazon GameLift Servers from creating
    #   the container group definition resource. Delete the failed resource
    #   and call
    #   [CreateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_CreateContainerGroupDefinition.html)
    #   again.
    # - An access-denied message means that you don't have permissions to
    #   access the container image on ECR. See [IAM permission
    #   examples](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-iam-policy-examples.html)
    #   for help setting up required IAM permissions for Amazon GameLift
    #   Servers.
    # - The `ImageUri` value for at least one of the containers in the
    #   container group definition was invalid or not found in the current
    #   Amazon Web Services account.
    # - At least one of the container images referenced in the container
    #   group definition exceeds the allowed size. For size limits, see
    #   [Amazon GameLift Servers endpoints and
    #   quotas](https://docs.aws.amazon.com/general/latest/gr/gamelift.html).
    # - At least one of the container images referenced in the container
    #   group definition uses a different operating system than the one
    #   defined for the container group.
    member status_reason : ::String, "StatusReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_group_definition_arn="
      @container_group_definition_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", container_group_type="
      @container_group_type.inspect(io)
      io << ", total_memory_limit_mebibytes="
      @total_memory_limit_mebibytes.inspect(io)
      io << ", total_vcpu_limit="
      @total_vcpu_limit.inspect(io)
      io << ", game_server_container_definition="
      io << "[REDACTED]"
      io << ", support_container_definitions="
      io << "[REDACTED]"
      io << ", version_number="
      @version_number.inspect(io)
      io << ", version_description="
      @version_description.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ContainerGroupDefinitionRemoveAttribute, ContainerGroupDefinitionRemoveAttribute,
    {TotalVcpuLimit, "TOTAL_VCPU_LIMIT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ContainerGroupDefinitionStatus, ContainerGroupDefinitionStatus,
    {Ready, "READY", ""},
    {Copying, "COPYING", ""},
    {Failed, "FAILED", ""},
  )

  # Describes the port mappings for a single container in a container group.
  # Each mapping shows how a container port maps to a connection port on the
  # fleet instance.
  #
  # **Returned by:**
  # [DescribeContainerGroupPortMappings](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeContainerGroupPortMappings.html)
  class ContainerGroupPortMapping
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the container, as defined in the container group
    # definition.
    member container_name : ::String, "ContainerName"

    # The runtime ID for the container that's running in a compute. This
    # value is unique within the compute.
    member container_runtime_id : ::String, "ContainerRuntimeId"

    # A list of `ContainerPortMapping` objects that describe the port
    # mappings for this container.
    member container_port_mappings : ::Array(AWS::GameLift::ContainerPortMapping), "ContainerPortMappings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_name="
      @container_name.inspect(io)
      io << ", container_runtime_id="
      @container_runtime_id.inspect(io)
      io << ", container_port_mappings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ContainerGroupType, ContainerGroupType,
    {GameServer, "GAME_SERVER", ""},
    {PerInstance, "PER_INSTANCE", ""},
  )

  # Instructions on when and how to check the health of a support container
  # in a container fleet. These properties override any Docker health checks
  # that are set in the container image. For more information on container
  # health checks, see [HealthCheck
  # command](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_HealthCheck.html#ECS-Type-HealthCheck-command)
  # in the *Amazon Elastic Container Service API*. Game server containers
  # don't have a health check parameter; Amazon GameLift Servers
  # automatically handles health checks for these containers.
  #
  # The following example instructs the container to initiate a health check
  # command every 60 seconds and wait 10 seconds for it to succeed. If it
  # fails, retry the command 3 times before flagging the container as
  # unhealthy. It also tells the container to wait 100 seconds after launch
  # before counting failed health checks.
  #
  # `{"Command": [ "CMD-SHELL", "ps cax | grep "processmanager" || exit 1"
  # ], "Interval": 60, "Timeout": 10, "Retries": 3, "StartPeriod": 100 }`
  #
  # **Part of:**
  # [SupportContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinition.html),
  # [SupportContainerDefinitionInput](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinitionInput.html)
  class ContainerHealthCheck
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A string array that specifies the command that the container runs to
    # determine if it's healthy.
    member command : ::Array(::String), "Command", required: true

    # The time period (in seconds) between each health check.
    member interval : ::Int32, "Interval"

    # The number of times to retry a failed health check before flagging the
    # container unhealthy. The first run of the command does not count as a
    # retry.
    member retries : ::Int32, "Retries"

    # The optional grace period (in seconds) to give a container time to
    # bootstrap before the first failed health check counts toward the
    # number of retries.
    member start_period : ::Int32, "StartPeriod"

    # The time period (in seconds) to wait for a health check to succeed
    # before counting a failed health check.
    member timeout : ::Int32, "Timeout"

    define_shape_methods
  end

  # A unique identifier for a container in a compute on a managed container
  # fleet instance. This information makes it possible to remotely connect
  # to a specific container on a fleet instance.
  #
  # **Related to:**
  # [ContainerAttribute](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerAttribute.html)
  #
  # **Use with:**
  # [GetComputeAccess](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetComputeAccess.html)
  class ContainerIdentifier
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier for a container that's running in a compute.
    member container_name : ::String, "ContainerName"

    # The runtime ID for the container that's running in a compute. This
    # value is unique within the compute. It is returned as a
    # `ContainerAttribute` value in a `Compute` object.
    member container_runtime_id : ::String, "ContainerRuntimeId"

    define_shape_methods
  end

  # A mount point that binds a container to a file or directory on the host
  # system.
  #
  # **Part of:**
  # [GameServerContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinition.html),
  # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinitionInput.html](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinitionInput.html),
  # [SupportContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinition.html),
  # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinitionInput.html](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinitionInput.html)
  class ContainerMountPoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The path to the source file or directory.
    member instance_path : ::String, "InstancePath", required: true

    # The mount path on the container. If this property isn't set, the
    # instance path is used.
    member container_path : ::String, "ContainerPath"

    # The type of access for the container.
    member access_level : (AWS::GameLift::ContainerMountPointAccessLevel | ::String), "AccessLevel", converter: AWS::GameLift::Converters::ContainerMountPointAccessLevel

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ContainerMountPointAccessLevel, ContainerMountPointAccessLevel,
    {ReadOnly, "READ_ONLY", ""},
    {ReadAndWrite, "READ_AND_WRITE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ContainerOperatingSystem, ContainerOperatingSystem,
    {AmazonLinux2023, "AMAZON_LINUX_2023", ""},
  )

  # A set of port ranges that can be opened on the container. A process
  # that's running in the container can bind to a port number, making it
  # accessible to inbound traffic when it's mapped to a container fleet's
  # connection port.
  #
  # Each container port range specifies a network protocol. When the
  # configuration supports more than one protocol, we recommend that you use
  # a different range for each protocol. If your ranges have overlapping
  # port numbers, Amazon GameLift Servers maps a duplicated container port
  # number to different connection ports. For example, if you include 1935
  # in port ranges for both TCP and UDP, it might result in the following
  # mappings:
  #
  # - container port 1935 (tcp) => connection port 2001
  # - container port 1935 (udp) => connection port 2002
  #
  # **Part of:**
  # [GameServerContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinition.html),
  # [GameServerContainerDefinitionInput](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinitionInput.html),
  # [SupportContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinition.html),
  # [SupportContainerDefinitionInput](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinitionInput.html)
  class ContainerPortConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A set of one or more container port number ranges. The ranges can't
    # overlap if the ranges' network protocols are the same. Overlapping
    # ranges with different protocols is allowed but not recommended.
    member container_port_ranges : ::Array(AWS::GameLift::ContainerPortRange), "ContainerPortRanges", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_port_ranges="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes a mapping between a container port and a connection port on a
  # fleet instance. You define container ports in a container group
  # definition. Amazon GameLift Servers assigns connection ports when it
  # deploys the container group to an instance.
  #
  # **Part of:**
  # [ContainerGroupPortMapping](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupPortMapping.html)
  class ContainerPortMapping
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The port number on the container. This port is defined in the
    # container group definition. Container port numbers must be unique
    # within a container group definition.
    member container_port : ::Int32, "ContainerPort"

    # The port number on the fleet instance that maps to the container port.
    # Connection ports are assigned by Amazon GameLift Servers when the
    # container group is deployed to an instance.
    member connection_port : ::Int32, "ConnectionPort"

    # The network protocol for the port mapping. Valid values are `TCP` or
    # `UDP`.
    member protocol : (AWS::GameLift::IpProtocol | ::String), "Protocol", converter: AWS::GameLift::Converters::IpProtocol

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_port="
      io << "[REDACTED]"
      io << ", connection_port="
      io << "[REDACTED]"
      io << ", protocol="
      @protocol.inspect(io)
      io << ">"
    end
  end

  # A set of one or more port numbers that can be opened on the container,
  # and the supported network protocol.
  #
  # **Part of:**
  # [ContainerPortConfiguration](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerPortConfiguration.html)
  class ContainerPortRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A starting value for the range of allowed port numbers.
    member from_port : ::Int32, "FromPort", required: true

    # **Required.**
    # An ending value for the range of allowed port numbers. Port numbers
    # are end-inclusive. This value must be equal to or greater than
    # `FromPort`.
    member to_port : ::Int32, "ToPort", required: true

    # **Required.**
    # The network protocol that these ports support.
    member protocol : (AWS::GameLift::IpProtocol | ::String), "Protocol", converter: AWS::GameLift::Converters::IpProtocol, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " from_port="
      io << "[REDACTED]"
      io << ", to_port="
      io << "[REDACTED]"
      io << ", protocol="
      @protocol.inspect(io)
      io << ">"
    end
  end

  class CreateAliasRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A descriptive label that is associated with an alias. Alias names do
    # not need to be unique.
    member name : ::String, "Name", required: true

    # A human-readable description of the alias.
    member description : ::String, "Description"

    # **Required.**
    # The routing configuration, including routing type and fleet target,
    # for the alias.
    member routing_strategy : AWS::GameLift::RoutingStrategy, "RoutingStrategy", required: true

    # A list of labels to assign to the new alias resource. Tags are
    # developer-defined key-value pairs. Tagging Amazon Web Services
    # resources is useful for resource management, access management and
    # cost allocation. For more information, see [Tagging Amazon Web
    # Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    define_shape_methods
  end

  class CreateAliasResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The newly created alias resource.
    member alias_ : AWS::GameLift::Alias, "Alias"

    define_shape_methods
  end

  class CreateBuildRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A descriptive label that is associated with a build. Build names do
    # not need to be unique. You can change this value later.
    member name : ::String, "Name"

    # Version information that is associated with a build or script. Version
    # strings do not need to be unique. You can change this value later.
    member version : ::String, "Version"

    # Information indicating where your game build files are stored. Use
    # this parameter only when creating a build with files stored in an
    # Amazon S3 bucket that you own. The storage location must specify an
    # Amazon S3 bucket name and key. The location must also specify a role
    # ARN that you set up to allow Amazon GameLift Servers to access your
    # Amazon S3 bucket. The S3 bucket and your new build must be in the same
    # Region.
    #
    # If a `StorageLocation` is specified, the size of your file can be
    # found in your Amazon S3 bucket. Amazon GameLift Servers will report a
    # `SizeOnDisk` of 0.
    member storage_location : AWS::GameLift::S3Location, "StorageLocation"

    # The operating system that your game server binaries run on. This value
    # determines the type of fleet resources that you use for this build. If
    # your game build contains multiple executables, they all must run on
    # the same operating system. You must specify a valid operating system
    # in this request. There is no default value. You can't change a build's
    # operating system later.
    #
    # **Note:**
    #
    # Amazon Linux 2 (AL2) will reach end of support on 6/30/2026. See more
    # details in the [Amazon Linux 2
    # FAQs](http://aws.amazon.com/amazon-linux-2/faqs/). For game servers
    # that are hosted on AL2 and use server SDK version 4.x for Amazon
    # GameLift Servers, first update the game server build to server SDK
    # 5.x, and then deploy to AL2023 instances. See [Migrate to server SDK
    # version
    # 5.](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-serversdk5-migration.html)
    #
    # **Note:**
    #
    # Windows Server 2016 will reach end of support on 1/12/2027. For game
    # servers that are hosted on Windows Server 2016 and use server SDK
    # version 4.x for Amazon GameLift Servers, first update the game server
    # build to server SDK 5.x, and then deploy to Windows Server 2022
    # instances. See [Migrate to server SDK version
    # 5.](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-serversdk5-migration.html)
    member operating_system : (AWS::GameLift::OperatingSystem | ::String), "OperatingSystem", converter: AWS::GameLift::Converters::OperatingSystem

    # A list of labels to assign to the new build resource. Tags are
    # developer defined key-value pairs. Tagging Amazon Web Services
    # resources is useful for resource management, access management and
    # cost allocation. For more information, see [Tagging Amazon Web
    # Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*. Once the resource is
    # created, you can use
    # [TagResource](https://docs.aws.amazon.com/gamelift/latest/apireference/API_TagResource.html),
    # [UntagResource](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UntagResource.html),
    # and
    # [ListTagsForResource](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ListTagsForResource.html)
    # to add, remove, and view tags. The maximum tag limit may be lower than
    # stated. See the Amazon Web Services General Reference for actual
    # tagging limits.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    # A server SDK version you used when integrating your game server build
    # with Amazon GameLift Servers. For more information see [Integrate
    # games with custom game
    # servers](https://docs.aws.amazon.com/gamelift/latest/developerguide/integration-custom-intro.html).
    # By default Amazon GameLift Servers sets this value to `4.0.2`.
    member server_sdk_version : ::String, "ServerSdkVersion"

    define_shape_methods
  end

  class CreateBuildResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The newly created build resource, including a unique build ID and
    # status.
    member build : AWS::GameLift::Build, "Build"

    # This element is returned only when the operation is called without a
    # storage location. It contains credentials to use when you are
    # uploading a build file to an Amazon S3 bucket that is owned by Amazon
    # GameLift Servers. Credentials have a limited life span. To refresh
    # these credentials, call
    # [RequestUploadCredentials](https://docs.aws.amazon.com/gamelift/latest/apireference/API_RequestUploadCredentials.html).
    member upload_credentials : AWS::GameLift::AwsCredentials, "UploadCredentials"

    # Amazon S3 location for your game build file, including bucket name and
    # key.
    member storage_location : AWS::GameLift::S3Location, "StorageLocation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " build="
      @build.inspect(io)
      io << ", upload_credentials="
      io << "[REDACTED]"
      io << ", storage_location="
      @storage_location.inspect(io)
      io << ">"
    end
  end

  class CreateContainerFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for an Identity and Access Management (IAM) role
    # with permissions to run your containers on resources that are managed
    # by Amazon GameLift Servers. Use an IAM service role with the
    # `GameLiftContainerFleetPolicy` managed policy attached. For more
    # information, see [Set up an IAM service
    # role](https://docs.aws.amazon.com/gamelift/latest/developerguide/setting-up-role.html).
    # You can't change this fleet property after the fleet is created.
    #
    # IAM role ARN values use the following pattern: `arn:aws:iam::[Amazon
    # Web Services account]:role/[role name]`.
    member fleet_role_arn : ::String, "FleetRoleArn", required: true

    # A meaningful description of the container fleet.
    member description : ::String, "Description"

    # A container group definition resource that describes how to deploy
    # containers with your game server build and support software onto each
    # fleet instance. You can specify the container group definition's name
    # to use the latest version. Alternatively, provide an ARN value with a
    # specific version number.
    #
    # Create a container group definition by calling
    # [CreateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_CreateContainerGroupDefinition.html).
    # This operation creates a
    # [ContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
    # resource.
    member game_server_container_group_definition_name : ::String, "GameServerContainerGroupDefinitionName"

    # The name of a container group definition resource that describes a set
    # of auxiliary software. A fleet instance has one process for
    # executables in this container group. A per-instance container group is
    # optional. You can update the fleet to add or remove a per-instance
    # container group at any time. You can specify the container group
    # definition's name to use the latest version. Alternatively, provide an
    # ARN value with a specific version number.
    #
    # Create a container group definition by calling
    # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_CreateContainerGroupDefinition.html](https://docs.aws.amazon.com/gamelift/latest/apireference/API_CreateContainerGroupDefinition.html).
    # This operation creates a
    # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
    # resource.
    member per_instance_container_group_definition_name : ::String, "PerInstanceContainerGroupDefinitionName"

    # The set of port numbers to open on each fleet instance. A fleet's
    # connection ports map to container ports that are configured in the
    # fleet's container group definitions.
    #
    # By default, Amazon GameLift Servers calculates an optimal port range
    # based on your fleet configuration. To use the calculated range, don't
    # set this parameter. The values are:
    #
    # - Port range: 4192 to a number calculated based on your fleet
    #   configuration. Amazon GameLift Servers uses the following formula:
    #   `4192 + [# of game server container groups per fleet instance] * [#
    #   of container ports in the game server container group definition] +
    #   [# of container ports in the per instance container group
    #   definition]`
    #
    # You can also choose to manually set this parameter. When manually
    # setting this parameter, you must use port numbers that match the
    # fleet's inbound permissions port range.
    #
    # **Note:**
    #
    # If you set values manually, Amazon GameLift Servers no longer
    # calculates a port range for you, even if you later remove the manual
    # settings.
    #
    # The port range must not overlap with the Amazon GameLift Servers
    # reserved port range `4092-4191`. This range is reserved for internal
    # Amazon GameLift Servers services.
    member instance_connection_port_range : AWS::GameLift::ConnectionPortRange, "InstanceConnectionPortRange"

    # The IP address ranges and port settings that allow inbound traffic to
    # access game server processes and other processes on this fleet. As a
    # best practice, when remotely accessing a fleet instance, we recommend
    # opening ports only when you need them and closing them when you're
    # finished.
    #
    # By default, Amazon GameLift Servers calculates an optimal port range
    # based on your fleet configuration. To use the calculated range, don't
    # set this parameter. The values are:
    #
    # - Protocol: UDP
    # - Port range: 4192 to a number calculated based on your fleet
    #   configuration. Amazon GameLift Servers uses the following formula:
    #   `4192 + [# of game server container groups per fleet instance] * [#
    #   of container ports in the game server container group definition] +
    #   [# of container ports in the per instance container group
    #   definition]`
    #
    # You can also choose to manually set this parameter. When manually
    # setting this parameter, you must use port numbers that match the
    # fleet's connection port range.
    #
    # **Note:**
    #
    # If you set values manually, Amazon GameLift Servers no longer
    # calculates a port range for you, even if you later remove the manual
    # settings.
    #
    # The port range must not overlap with the Amazon GameLift Servers
    # reserved port range `4092-4191`. This range is reserved for internal
    # Amazon GameLift Servers services.
    member instance_inbound_permissions : ::Array(AWS::GameLift::IpPermission), "InstanceInboundPermissions"

    # The number of times to replicate the game server container group on
    # each fleet instance.
    #
    # By default, Amazon GameLift Servers calculates the maximum number of
    # game server container groups that can fit on each instance. This
    # calculation is based on the CPU and memory resources of the fleet's
    # instance type. To use the calculated maximum, don't set this
    # parameter. If you set this number manually, Amazon GameLift Servers
    # uses your value as long as it's less than the calculated maximum.
    member game_server_container_groups_per_instance : ::Int32, "GameServerContainerGroupsPerInstance"

    # The Amazon EC2 instance type to use for all instances in the fleet.
    # For multi-location fleets, the instance type must be available in the
    # home region and all remote locations. Instance type determines the
    # computing resources and processing power that's available to host your
    # game servers. This includes CPU, memory, storage, and networking
    # capacity.
    #
    # By default, Amazon GameLift Servers uses the `c5.large` instance type.
    # If this instance type does not have sufficient resources for your
    # container groups, you can choose a different instance type that better
    # fits your needs. See [Amazon Elastic Compute Cloud Instance
    # Types](http://aws.amazon.com/ec2/instance-types/) for detailed
    # descriptions of Amazon EC2 instance types.
    #
    # You can't update this fleet property later.
    member instance_type : ::String, "InstanceType"

    # Indicates whether to use On-Demand or Spot instances for this fleet.
    # Learn more about when to use [On-Demand versus Spot
    # Instances](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-ec2-instances.html#gamelift-ec2-instances-spot).
    # This fleet property can't be changed after the fleet is created.
    #
    # By default, this property is set to `ON_DEMAND`.
    #
    # You can't update this fleet property later.
    member billing_type : (AWS::GameLift::ContainerFleetBillingType | ::String), "BillingType", converter: AWS::GameLift::Converters::ContainerFleetBillingType

    # A set of locations to deploy container fleet instances to. You can add
    # any Amazon Web Services Region or Local Zone that's supported by
    # Amazon GameLift Servers. Provide a list of one or more Amazon Web
    # Services Region codes, such as `us-west-2`, or Local Zone names. Also
    # include the fleet's home Region, which is the Amazon Web Services
    # Region where the fleet is created. For a list of supported Regions and
    # Local Zones, see [Amazon GameLift Servers service
    # locations](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-regions.html)
    # for managed hosting.
    member locations : ::Array(AWS::GameLift::LocationConfiguration), "Locations"

    # The name of an Amazon Web Services CloudWatch metric group to add this
    # fleet to. You can use a metric group to aggregate metrics for multiple
    # fleets. You can specify an existing metric group name or use a new
    # name to create a new metric group. Each fleet can have only one metric
    # group, but you can change this value at any time.
    member metric_groups : ::Array(::String), "MetricGroups"

    # Determines whether Amazon GameLift Servers can shut down game sessions
    # on the fleet that are actively running and hosting players. Amazon
    # GameLift Servers might prompt an instance shutdown when scaling down
    # fleet capacity or when retiring unhealthy instances. You can also set
    # game session protection for individual game sessions using
    # [UpdateGameSession](gamelift/latest/apireference/API_UpdateGameSession.html).
    #
    # - **NoProtection** -- Game sessions can be shut down during active
    #   gameplay.
    # - **FullProtection** -- Game sessions in `ACTIVE` status can't be shut
    #   down.
    #
    # By default, this property is set to `NoProtection`.
    member new_game_session_protection_policy : (AWS::GameLift::ProtectionPolicy | ::String), "NewGameSessionProtectionPolicy", converter: AWS::GameLift::Converters::ProtectionPolicy

    # A policy that limits the number of game sessions that each individual
    # player can create on instances in this fleet. The limit applies for a
    # specified span of time.
    member game_session_creation_limit_policy : AWS::GameLift::GameSessionCreationLimitPolicy, "GameSessionCreationLimitPolicy"

    # A method for collecting container logs for the fleet. Amazon GameLift
    # Servers saves all standard output for each container in logs,
    # including game session logs. You can select from the following
    # methods:
    #
    # - `CLOUDWATCH` -- Send logs to an Amazon CloudWatch log group that you
    #   define. Each container emits a log stream, which is organized in the
    #   log group.
    # - `S3` -- Store logs in an Amazon S3 bucket that you define.
    # - `NONE` -- Don't collect container logs.
    #
    # By default, this property is set to `CLOUDWATCH`.
    #
    # Amazon GameLift Servers requires permissions to send logs to other
    # Amazon Web Services services in your account. These permissions are
    # included in the IAM fleet role for this container fleet (see
    # `FleetRoleArn`).
    member log_configuration : AWS::GameLift::LogConfiguration, "LogConfiguration"

    # A list of labels to assign to the new fleet resource. Tags are
    # developer-defined key-value pairs. Tagging Amazon Web Services
    # resources is useful for resource management, access management and
    # cost allocation. For more information, see [Tagging Amazon Web
    # Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    # Configures player gateway for your fleet. Player gateway provides
    # benefits such as DDoS protection by rate limiting and validating
    # traffic before it reaches game servers, hiding game server IP
    # addresses from players, and providing updated endpoints when relay
    # endpoints become unhealthy.
    #
    # **How it works:** When enabled, game clients connect to relay
    # endpoints instead of to your game servers. Player gateway validates
    # player gateway tokens and routes traffic to the appropriate game
    # server. Your game backend calls
    # [GetPlayerConnectionDetails](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetPlayerConnectionDetails.html)
    # to retrieve relay endpoints and player gateway tokens for your game
    # clients. To learn more about this topic, see [DDoS protection with
    # Amazon GameLift Servers player
    # gateway](https://docs.aws.amazon.com/gameliftservers/latest/developerguide/ddos-protection-intro.html).
    #
    # Possible values include:
    #
    # - `DISABLED` (default) -- Game clients connect to the game server
    #   endpoint. Use this when you do not intend to integrate your game
    #   with player gateway.
    # - `ENABLED` -- Player gateway is available in fleet locations where it
    #   is supported. Your game backend can call
    #   [GetPlayerConnectionDetails](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetPlayerConnectionDetails.html)
    #   to obtain a player gateway token and endpoints for game clients.
    # - `REQUIRED` -- Player gateway is available in fleet locations where
    #   it is supported, and the fleet can only use locations that support
    #   this feature. Attempting to add a remote location to your fleet
    #   which does not support player gateway will result in an
    #   `InvalidRequestException`.
    member player_gateway_mode : (AWS::GameLift::PlayerGatewayMode | ::String), "PlayerGatewayMode", converter: AWS::GameLift::Converters::PlayerGatewayMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_role_arn="
      @fleet_role_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", game_server_container_group_definition_name="
      @game_server_container_group_definition_name.inspect(io)
      io << ", per_instance_container_group_definition_name="
      @per_instance_container_group_definition_name.inspect(io)
      io << ", instance_connection_port_range="
      io << "[REDACTED]"
      io << ", instance_inbound_permissions="
      io << "[REDACTED]"
      io << ", game_server_container_groups_per_instance="
      @game_server_container_groups_per_instance.inspect(io)
      io << ", instance_type="
      @instance_type.inspect(io)
      io << ", billing_type="
      @billing_type.inspect(io)
      io << ", locations="
      @locations.inspect(io)
      io << ", metric_groups="
      @metric_groups.inspect(io)
      io << ", new_game_session_protection_policy="
      @new_game_session_protection_policy.inspect(io)
      io << ", game_session_creation_limit_policy="
      @game_session_creation_limit_policy.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", player_gateway_mode="
      @player_gateway_mode.inspect(io)
      io << ">"
    end
  end

  class CreateContainerFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The properties for the new container fleet, including current status.
    # All fleets are initially placed in `PENDING` status.
    member container_fleet : AWS::GameLift::ContainerFleet, "ContainerFleet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_fleet="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateContainerGroupDefinitionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A descriptive identifier for the container group definition. The name
    # value must be unique in an Amazon Web Services Region.
    member name : ::String, "Name", required: true

    # The type of container group being defined. Container group type
    # determines how Amazon GameLift Servers deploys the container group on
    # each fleet instance.
    #
    # Default value: `GAME_SERVER`
    member container_group_type : (AWS::GameLift::ContainerGroupType | ::String), "ContainerGroupType", converter: AWS::GameLift::Converters::ContainerGroupType

    # **Required.**
    # The maximum amount of memory (in MiB) to allocate to the container
    # group. All containers in the group share this memory. If you specify
    # memory limits for an individual container, the total value must be
    # greater than any individual container's memory limit.
    #
    # Default value: 1024
    member total_memory_limit_mebibytes : ::Int32, "TotalMemoryLimitMebibytes", required: true

    # The maximum amount of vCPU units to allocate to the container group (1
    # vCPU is equal to 1024 CPU units). All containers in the group share
    # these resources. If you set vCPU reservations for individual
    # containers, the total value must be equal to or greater than the sum
    # of the `Vcpu` values for all containers in the group.
    #
    # This property is required for a per-instance container group.
    #
    # For a game server container group, Amazon GameLift Servers requires
    # either a total vCPU limit or a `Vcpu` value for the game server
    # container. If you set a total vCPU limit for a game server container
    # group, Amazon GameLift Servers uses this value to calculate how many
    # game server container groups fit on an instance. If you don't set a
    # total vCPU limit, the group's containers can use up to the instance's
    # available vCPU, and Amazon GameLift Servers uses the sum of the
    # containers' `Vcpu` values to calculate how many game server container
    # groups fit on an instance.
    member total_vcpu_limit : ::Float64, "TotalVcpuLimit", converter: AWS::JSON::Float64Converter

    # The definition for the game server container in this group. Define a
    # game server container only when the container group type is
    # `GAME_SERVER`. Game server containers specify a container image with
    # your game server build. You can pass in your container definitions as
    # a JSON file.
    member game_server_container_definition : AWS::GameLift::GameServerContainerDefinitionInput, "GameServerContainerDefinition"

    # One or more definition for support containers in this group. You can
    # define a support container in any type of container group. You can
    # pass in your container definitions as a JSON file.
    member support_container_definitions : ::Array(AWS::GameLift::SupportContainerDefinitionInput), "SupportContainerDefinitions"

    # **Required.**
    # The platform that all containers in the group use. Containers in a
    # group must run on the same operating system.
    #
    # Default value: `AMAZON_LINUX_2023`
    #
    # **Note:**
    #
    # Amazon Linux 2 (AL2) will reach end of support on 6/30/2026. See more
    # details in the [Amazon Linux 2
    # FAQs](http://aws.amazon.com/amazon-linux-2/faqs/). For game servers
    # that are hosted on AL2 and use server SDK version 4.x for Amazon
    # GameLift Servers, first update the game server build to server SDK
    # 5.x, and then deploy to AL2023 instances. See [Migrate to server SDK
    # version
    # 5.](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-serversdk5-migration.html)
    member operating_system : (AWS::GameLift::ContainerOperatingSystem | ::String), "OperatingSystem", converter: AWS::GameLift::Converters::ContainerOperatingSystem, required: true

    # A description for the initial version of this container group
    # definition.
    member version_description : ::String, "VersionDescription"

    # A list of labels to assign to the container group definition resource.
    # Tags are developer-defined key-value pairs. Tagging Amazon Web
    # Services resources is useful for resource management, access
    # management and cost allocation. For more information, see [Tagging
    # Amazon Web Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", container_group_type="
      @container_group_type.inspect(io)
      io << ", total_memory_limit_mebibytes="
      @total_memory_limit_mebibytes.inspect(io)
      io << ", total_vcpu_limit="
      @total_vcpu_limit.inspect(io)
      io << ", game_server_container_definition="
      io << "[REDACTED]"
      io << ", support_container_definitions="
      io << "[REDACTED]"
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", version_description="
      @version_description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateContainerGroupDefinitionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The properties of the new container group definition resource. You can
    # use this resource to create a container fleet.
    member container_group_definition : AWS::GameLift::ContainerGroupDefinition, "ContainerGroupDefinition"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_group_definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A descriptive label that is associated with a fleet. Fleet names do
    # not need to be unique.
    member name : ::String, "Name", required: true

    # A description for the fleet.
    member description : ::String, "Description"

    # The unique identifier for a custom game server build to be deployed to
    # a fleet with compute type `EC2`. You can use either the build ID or
    # ARN. The build must be uploaded to Amazon GameLift Servers and in
    # `READY` status. This fleet property can't be changed after the fleet
    # is created.
    member build_id : ::String, "BuildId"

    # The unique identifier for a Realtime configuration script to be
    # deployed to a fleet with compute type `EC2`. You can use either the
    # script ID or ARN. Scripts must be uploaded to Amazon GameLift Servers
    # prior to creating the fleet. This fleet property can't be changed
    # after the fleet is created.
    member script_id : ::String, "ScriptId"

    # **This parameter is no longer used.** Specify a server launch path
    # using the `RuntimeConfiguration` parameter. Requests that use this
    # parameter instead continue to be valid.
    member server_launch_path : ::String, "ServerLaunchPath"

    # **This parameter is no longer used.** Specify server launch parameters
    # using the `RuntimeConfiguration` parameter. Requests that use this
    # parameter instead continue to be valid.
    member server_launch_parameters : ::String, "ServerLaunchParameters"

    # **This parameter is no longer used.** To specify where Amazon GameLift
    # Servers should store log files once a server process shuts down, use
    # the Amazon GameLift Servers server API `ProcessReady()` and specify
    # one or more directory paths in `logParameters`. For more information,
    # see [Initialize the server
    # process](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-api.html#gamelift-sdk-server-initialize)
    # in the *Amazon GameLift Servers Developer Guide*.
    member log_paths : ::Array(::String), "LogPaths"

    # The Amazon GameLift Servers-supported Amazon EC2 instance type to use
    # with managed EC2 fleets. Instance type determines the computing
    # resources that will be used to host your game servers, including CPU,
    # memory, storage, and networking capacity. See [Amazon Elastic Compute
    # Cloud Instance Types](http://aws.amazon.com/ec2/instance-types/) for
    # detailed descriptions of Amazon EC2 instance types.
    member ec2_instance_type : (AWS::GameLift::EC2InstanceType | ::String), "EC2InstanceType", converter: AWS::GameLift::Converters::EC2InstanceType

    # The IP address ranges and port settings that allow inbound traffic to
    # access game server processes and other processes on this fleet. Set
    # this parameter for managed EC2 fleets. You can leave this parameter
    # empty when creating the fleet, but you must call
    # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateFleetPortSettings](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateFleetPortSettings)
    # to set it before players can connect to game sessions. As a best
    # practice, we recommend opening ports for remote access only when you
    # need them and closing them when you're finished. For Amazon GameLift
    # Servers Realtime fleets, Amazon GameLift Servers automatically sets
    # TCP and UDP ranges.
    member ec2_inbound_permissions : ::Array(AWS::GameLift::IpPermission), "EC2InboundPermissions"

    # The status of termination protection for active game sessions on the
    # fleet. By default, this property is set to `NoProtection`. You can
    # also set game session protection for an individual game session by
    # calling
    # [UpdateGameSession](gamelift/latest/apireference/API_UpdateGameSession.html).
    #
    # - **NoProtection** - Game sessions can be terminated during active
    #   gameplay as a result of a scale-down event.
    # - **FullProtection** - Game sessions in `ACTIVE` status cannot be
    #   terminated during a scale-down event.
    member new_game_session_protection_policy : (AWS::GameLift::ProtectionPolicy | ::String), "NewGameSessionProtectionPolicy", converter: AWS::GameLift::Converters::ProtectionPolicy

    # Instructions for how to launch and run server processes on the fleet.
    # Set runtime configuration for managed EC2 fleets. For an Anywhere
    # fleet, set this parameter only if the fleet is running the Amazon
    # GameLift Servers Agent. The runtime configuration defines one or more
    # server process configurations. Each server process identifies a game
    # executable or Realtime script file and the number of processes to run
    # concurrently.
    #
    # **Note:**
    #
    # This parameter replaces the parameters `ServerLaunchPath` and
    # `ServerLaunchParameters`, which are still supported for backward
    # compatibility.
    member runtime_configuration : AWS::GameLift::RuntimeConfiguration, "RuntimeConfiguration"

    # A policy that limits the number of game sessions that an individual
    # player can create on instances in this fleet within a specified span
    # of time.
    member resource_creation_limit_policy : AWS::GameLift::ResourceCreationLimitPolicy, "ResourceCreationLimitPolicy"

    # The name of an Amazon Web Services CloudWatch metric group to add this
    # fleet to. A metric group is used to aggregate the metrics for multiple
    # fleets. You can specify an existing metric group name or set a new
    # name to create a new metric group. A fleet can be included in only one
    # metric group at a time.
    member metric_groups : ::Array(::String), "MetricGroups"

    # Used when peering your Amazon GameLift Servers fleet with a VPC, the
    # unique identifier for the Amazon Web Services account that owns the
    # VPC. You can find your account ID in the Amazon Web Services
    # Management Console under account settings.
    member peer_vpc_aws_account_id : ::String, "PeerVpcAwsAccountId"

    # A unique identifier for a VPC with resources to be accessed by your
    # Amazon GameLift Servers fleet. The VPC must be in the same Region as
    # your fleet. To look up a VPC ID, use the [VPC
    # Dashboard](https://console.aws.amazon.com/vpc/) in the Amazon Web
    # Services Management Console. Learn more about VPC peering in [VPC
    # Peering with Amazon GameLift Servers
    # Fleets](https://docs.aws.amazon.com/gamelift/latest/developerguide/vpc-peering.html).
    member peer_vpc_id : ::String, "PeerVpcId"

    # Indicates whether to use On-Demand or Spot instances for this fleet.
    # By default, this property is set to `ON_DEMAND`. Learn more about when
    # to use [On-Demand versus Spot
    # Instances](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-ec2-instances.html#gamelift-ec2-instances-spot).
    # This fleet property can't be changed after the fleet is created.
    member fleet_type : (AWS::GameLift::FleetType | ::String), "FleetType", converter: AWS::GameLift::Converters::FleetType

    # A unique identifier for an IAM role that manages access to your Amazon
    # Web Services services. With an instance role ARN set, any application
    # that runs on an instance in this fleet can assume the role, including
    # install scripts, server processes, and daemons (background processes).
    # Create a role or look up a role's ARN by using the [IAM
    # dashboard](https://console.aws.amazon.com/iam/) in the Amazon Web
    # Services Management Console. Learn more about using on-box credentials
    # for your game servers at [Access external resources from a game
    # server](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-resources.html).
    # This fleet property can't be changed after the fleet is created.
    member instance_role_arn : ::String, "InstanceRoleArn"

    # Prompts Amazon GameLift Servers to generate a TLS/SSL certificate for
    # the fleet. Amazon GameLift Servers uses the certificates to encrypt
    # traffic between game clients and the game servers running on Amazon
    # GameLift Servers. By default, the `CertificateConfiguration` is
    # `DISABLED`. You can't change this property after you create the fleet.
    #
    # Certificate Manager (ACM) certificates expire after 13 months.
    # Certificate expiration can cause fleets to fail, preventing players
    # from connecting to instances in the fleet. We recommend you replace
    # fleets before 13 months, consider using fleet aliases for a smooth
    # transition.
    #
    # **Note:**
    #
    # ACM isn't available in all Amazon Web Services regions. A fleet
    # creation request with certificate generation enabled in an unsupported
    # Region, fails with a 4xx error. For more information about the
    # supported Regions, see [Supported
    # Regions](https://docs.aws.amazon.com/acm/latest/userguide/acm-regions.html)
    # in the *Certificate Manager User Guide*.
    member certificate_configuration : AWS::GameLift::CertificateConfiguration, "CertificateConfiguration"

    # A set of remote locations to deploy additional instances to and manage
    # as a multi-location fleet. Use this parameter when creating a fleet in
    # Amazon Web Services Regions that support multiple locations. You can
    # add any Amazon Web Services Region or Local Zone that's supported by
    # Amazon GameLift Servers. Provide a list of one or more Amazon Web
    # Services Region codes, such as `us-west-2`, or Local Zone names. When
    # using this parameter, Amazon GameLift Servers requires you to include
    # your home location in the request. For a list of supported Regions and
    # Local Zones, see [Amazon GameLift Servers service
    # locations](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-regions.html)
    # for managed hosting.
    member locations : ::Array(AWS::GameLift::LocationConfiguration), "Locations"

    # A list of labels to assign to the new fleet resource. Tags are
    # developer-defined key-value pairs. Tagging Amazon Web Services
    # resources is useful for resource management, access management and
    # cost allocation. For more information, see [Tagging Amazon Web
    # Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    # The type of compute resource used to host your game servers.
    #
    # - `EC2` – The game server build is deployed to Amazon EC2 instances
    #   for cloud hosting. This is the default setting.
    # - `ANYWHERE` – Game servers and supporting software are deployed to
    #   compute resources that you provide and manage. With this compute
    #   type, you can also set the `AnywhereConfiguration` parameter.
    member compute_type : (AWS::GameLift::ComputeType | ::String), "ComputeType", converter: AWS::GameLift::Converters::ComputeType

    # Amazon GameLift Servers Anywhere configuration options.
    member anywhere_configuration : AWS::GameLift::AnywhereConfiguration, "AnywhereConfiguration"

    # Prompts Amazon GameLift Servers to generate a shared credentials file
    # for the IAM role that's defined in `InstanceRoleArn`. The shared
    # credentials file is stored on each fleet instance and refreshed as
    # needed. Use shared credentials for applications that are deployed
    # along with the game server executable, if the game server is
    # integrated with server SDK version 5.x. For more information about
    # using shared credentials, see [Communicate with other Amazon Web
    # Services resources from your
    # fleets](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-resources.html).
    member instance_role_credentials_provider : (AWS::GameLift::InstanceRoleCredentialsProvider | ::String), "InstanceRoleCredentialsProvider", converter: AWS::GameLift::Converters::InstanceRoleCredentialsProvider

    # Configures player gateway for your fleet. Player gateway provides
    # benefits such as DDoS protection by rate limiting and validating
    # traffic before it reaches game servers, hiding game server IP
    # addresses from players, and providing updated endpoints when relay
    # endpoints become unhealthy. Note, player gateway is only available for
    # fleets using server SDK 5.x or later game server builds.
    #
    # **How it works:** When enabled, game clients connect to relay
    # endpoints instead of to your game servers. Player gateway validates
    # player gateway tokens and routes traffic to the appropriate game
    # server. Your game backend calls
    # [GetPlayerConnectionDetails](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetPlayerConnectionDetails.html)
    # to retrieve relay endpoints and player gateway tokens for your game
    # clients. To learn more about this topic, see [DDoS protection with
    # Amazon GameLift Servers player
    # gateway](https://docs.aws.amazon.com/gameliftservers/latest/developerguide/ddos-protection-intro.html).
    #
    # Possible values include:
    #
    # - `DISABLED` (default) -- Game clients connect to the game server
    #   endpoint. Use this when you do not intend to integrate your game
    #   with player gateway.
    # - `ENABLED` -- Player gateway is available in fleet locations where it
    #   is supported. Your game backend can call
    #   [GetPlayerConnectionDetails](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetPlayerConnectionDetails.html)
    #   to obtain a player gateway token and endpoints for game clients.
    # - `REQUIRED` -- Player gateway is available in fleet locations where
    #   it is supported, and the fleet can only use locations that support
    #   this feature. Attempting to add a remote location to your fleet
    #   which does not support player gateway will result in an
    #   `InvalidRequestException`.
    member player_gateway_mode : (AWS::GameLift::PlayerGatewayMode | ::String), "PlayerGatewayMode", converter: AWS::GameLift::Converters::PlayerGatewayMode

    # Configuration settings for player gateway. Use this to specify
    # advanced options for how player gateway handles connections.
    member player_gateway_configuration : AWS::GameLift::PlayerGatewayConfiguration, "PlayerGatewayConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", build_id="
      @build_id.inspect(io)
      io << ", script_id="
      @script_id.inspect(io)
      io << ", server_launch_path="
      @server_launch_path.inspect(io)
      io << ", server_launch_parameters="
      @server_launch_parameters.inspect(io)
      io << ", log_paths="
      @log_paths.inspect(io)
      io << ", ec2_instance_type="
      @ec2_instance_type.inspect(io)
      io << ", ec2_inbound_permissions="
      io << "[REDACTED]"
      io << ", new_game_session_protection_policy="
      @new_game_session_protection_policy.inspect(io)
      io << ", runtime_configuration="
      @runtime_configuration.inspect(io)
      io << ", resource_creation_limit_policy="
      @resource_creation_limit_policy.inspect(io)
      io << ", metric_groups="
      @metric_groups.inspect(io)
      io << ", peer_vpc_aws_account_id="
      @peer_vpc_aws_account_id.inspect(io)
      io << ", peer_vpc_id="
      @peer_vpc_id.inspect(io)
      io << ", fleet_type="
      @fleet_type.inspect(io)
      io << ", instance_role_arn="
      @instance_role_arn.inspect(io)
      io << ", certificate_configuration="
      @certificate_configuration.inspect(io)
      io << ", locations="
      @locations.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", compute_type="
      @compute_type.inspect(io)
      io << ", anywhere_configuration="
      @anywhere_configuration.inspect(io)
      io << ", instance_role_credentials_provider="
      @instance_role_credentials_provider.inspect(io)
      io << ", player_gateway_mode="
      @player_gateway_mode.inspect(io)
      io << ", player_gateway_configuration="
      @player_gateway_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateFleetLocationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to add locations to. You can use
    # either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # A list of locations to deploy additional instances to and manage as
    # part of the fleet. You can add any Amazon GameLift Servers-supported
    # Amazon Web Services Region as a remote location, in the form of an
    # Amazon Web Services Region code such as `us-west-2`.
    member locations : ::Array(AWS::GameLift::LocationConfiguration), "Locations", required: true

    define_shape_methods
  end

  class CreateFleetLocationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet that was updated with new locations.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    # The remote locations that are being added to the fleet, and the
    # life-cycle status of each location. For new locations, the status is
    # set to `NEW`. During location creation, Amazon GameLift Servers
    # updates each location's status as instances are deployed there and
    # prepared for game hosting. This list does not include the fleet home
    # Region or any remote locations that were already added to the fleet.
    member location_states : ::Array(AWS::GameLift::LocationState), "LocationStates"

    define_shape_methods
  end

  class CreateFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The properties for the new fleet, including the current status. All
    # fleets are placed in `NEW` status on creation.
    member fleet_attributes : AWS::GameLift::FleetAttributes, "FleetAttributes"

    # The fleet's locations and life-cycle status of each location. For new
    # fleets, the status of all locations is set to `NEW`. During fleet
    # creation, Amazon GameLift Servers updates each location status as
    # instances are deployed there and prepared for game hosting. This list
    # includes an entry for the fleet's home Region. For fleets with no
    # remote locations, only one entry, representing the home Region, is
    # returned.
    member location_states : ::Array(AWS::GameLift::LocationState), "LocationStates"

    define_shape_methods
  end

  class CreateGameServerGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An identifier for the new game server group. This value is used to
    # generate unique ARN identifiers for the Amazon EC2 Auto Scaling group
    # and the Amazon GameLift Servers FleetIQ game server group. The name
    # must be unique per Region per Amazon Web Services account.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # **Required.**
    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # for an IAM role that allows Amazon GameLift Servers to access your
    # Amazon EC2 Auto Scaling groups.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The minimum number of instances allowed in the Amazon EC2 Auto Scaling
    # group. During automatic scaling events, Amazon GameLift Servers
    # FleetIQ and Amazon EC2 do not scale down the group below this minimum.
    # In production, this value should be set to at least 1. After the Auto
    # Scaling group is created, update this value directly in the Auto
    # Scaling group using the Amazon Web Services console or APIs.
    member min_size : ::Int32, "MinSize", required: true

    # **Required.**
    # The maximum number of instances allowed in the Amazon EC2 Auto Scaling
    # group. During automatic scaling events, Amazon GameLift Servers
    # FleetIQ and EC2 do not scale up the group above this maximum. After
    # the Auto Scaling group is created, update this value directly in the
    # Auto Scaling group using the Amazon Web Services console or APIs.
    member max_size : ::Int32, "MaxSize", required: true

    # **Required.**
    # The Amazon EC2 launch template that contains configuration settings
    # and game server code to be deployed to all instances in the game
    # server group. You can specify the template using either the template
    # name or ID. For help with creating a launch template, see [Creating a
    # Launch Template for an Auto Scaling
    # Group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/create-launch-template.html)
    # in the *Amazon Elastic Compute Cloud Auto Scaling User Guide*. After
    # the Auto Scaling group is created, update this value directly in the
    # Auto Scaling group using the Amazon Web Services console or APIs.
    #
    # **Note:**
    #
    # If you specify network interfaces in your launch template, you must
    # explicitly set the property `AssociatePublicIpAddress` to "true". If
    # no network interface is specified in the launch template, Amazon
    # GameLift Servers FleetIQ uses your account's default VPC.
    member launch_template : AWS::GameLift::LaunchTemplateSpecification, "LaunchTemplate", required: true

    # **Required.**
    # The Amazon EC2 instance types and sizes to use in the Auto Scaling
    # group. The instance definitions must specify at least two different
    # instance types that are supported by Amazon GameLift Servers FleetIQ.
    # For more information on instance types, see [EC2 Instance
    # Types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html)
    # in the *Amazon Elastic Compute Cloud User Guide*. You can optionally
    # specify capacity weighting for each instance type. If no weight value
    # is specified for an instance type, it is set to the default value "1".
    # For more information about capacity weighting, see [Instance Weighting
    # for Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-instance-weighting.html)
    # in the Amazon EC2 Auto Scaling User Guide.
    member instance_definitions : ::Array(AWS::GameLift::InstanceDefinition), "InstanceDefinitions", required: true

    # Configuration settings to define a scaling policy for the Auto Scaling
    # group that is optimized for game hosting. The scaling policy uses the
    # metric `"PercentUtilizedGameServers"` to maintain a buffer of idle
    # game servers that can immediately accommodate new games and players.
    # After the Auto Scaling group is created, update this value directly in
    # the Auto Scaling group using the Amazon Web Services console or APIs.
    member auto_scaling_policy : AWS::GameLift::GameServerGroupAutoScalingPolicy, "AutoScalingPolicy"

    # Indicates how Amazon GameLift Servers FleetIQ balances the use of Spot
    # Instances and On-Demand Instances in the game server group. Method
    # options include the following:
    #
    # - `SPOT_ONLY` - Only Spot Instances are used in the game server group.
    #   If Spot Instances are unavailable or not viable for game hosting,
    #   the game server group provides no hosting capacity until Spot
    #   Instances can again be used. Until then, no new instances are
    #   started, and the existing nonviable Spot Instances are terminated
    #   (after current gameplay ends) and are not replaced.
    # - `SPOT_PREFERRED` - (default value) Spot Instances are used whenever
    #   available in the game server group. If Spot Instances are
    #   unavailable, the game server group continues to provide hosting
    #   capacity by falling back to On-Demand Instances. Existing nonviable
    #   Spot Instances are terminated (after current gameplay ends) and are
    #   replaced with new On-Demand Instances.
    # - `ON_DEMAND_ONLY` - Only On-Demand Instances are used in the game
    #   server group. No Spot Instances are used, even when available, while
    #   this balancing strategy is in force.
    member balancing_strategy : (AWS::GameLift::BalancingStrategy | ::String), "BalancingStrategy", converter: AWS::GameLift::Converters::BalancingStrategy

    # A flag that indicates whether instances in the game server group are
    # protected from early termination. Unprotected instances that have
    # active game servers running might be terminated during a scale-down
    # event, causing players to be dropped from the game. Protected
    # instances cannot be terminated while there are active game servers
    # running except in the event of a forced game server group deletion. An
    # exception to this is with Spot Instances, which can be terminated by
    # Amazon Web Services regardless of protection status. This property is
    # set to `NO_PROTECTION` by default.
    member game_server_protection_policy : (AWS::GameLift::GameServerProtectionPolicy | ::String), "GameServerProtectionPolicy", converter: AWS::GameLift::Converters::GameServerProtectionPolicy

    # A list of virtual private cloud (VPC) subnets to use with instances in
    # the game server group. By default, all Amazon GameLift Servers
    # FleetIQ-supported Availability Zones are used. You can use this
    # parameter to specify VPCs that you've set up. This property cannot be
    # updated after the game server group is created, and the corresponding
    # Auto Scaling group will always use the property value that is set with
    # this request, even if the Auto Scaling group is updated directly.
    member vpc_subnets : ::Array(::String), "VpcSubnets"

    # A list of labels to assign to the new game server group resource. Tags
    # are developer-defined key-value pairs. Tagging Amazon Web Services
    # resources is useful for resource management, access management, and
    # cost allocation. For more information, see [Tagging Amazon Web
    # Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    define_shape_methods
  end

  class CreateGameServerGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The newly created game server group object, including the new ARN
    # value for the Amazon GameLift Servers FleetIQ game server group and
    # the object's status. The Amazon EC2 Auto Scaling group ARN is
    # initially null, since the group has not yet been created. This value
    # is added once the game server group status reaches `ACTIVE`.
    member game_server_group : AWS::GameLift::GameServerGroup, "GameServerGroup"

    define_shape_methods
  end

  class CreateGameSessionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet to create a game session in. You can
    # use either the fleet ID or ARN value. Each request must reference
    # either a fleet ID or alias ID, but not both.
    member fleet_id : ::String, "FleetId"

    # A unique identifier for the alias associated with the fleet to create
    # a game session in. You can use either the alias ID or ARN value. Each
    # request must reference either a fleet ID or alias ID, but not both.
    member alias_id : ::String, "AliasId"

    # **Required.**
    # The maximum number of players that can be connected simultaneously to
    # the game session.
    member maximum_player_session_count : ::Int32, "MaximumPlayerSessionCount", required: true

    # A descriptive label that is associated with a game session. Session
    # names do not need to be unique.
    member name : ::String, "Name"

    # A set of key-value pairs that can store custom data in a game session.
    # For example: `{"Key": "difficulty", "Value": "novice"}`. For an
    # example, see [Create a game session with custom
    # properties](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-client-api.html#game-properties-create).
    #
    # **Note:**
    #
    # - Avoid using periods (".") in property keys if you plan to search for
    #   game sessions by properties. Property keys containing periods cannot
    #   be searched and will be filtered out from search results due to
    #   search index limitations.
    # - If you use SearchGameSessions API, there is a limit of 500 game
    #   property keys across all game sessions and all fleets per region. If
    #   the limit is exceeded, there will potentially be game session
    #   entries missing from SearchGameSessions API results.
    member game_properties : ::Array(AWS::GameLift::GameProperty), "GameProperties"

    # A unique identifier for a player or entity creating the game session.
    #
    # If you add a resource creation limit policy to a fleet, the
    # `CreateGameSession` operation requires a `CreatorId`. Amazon GameLift
    # Servers limits the number of game session creation requests with the
    # same `CreatorId` in a specified time period.
    #
    # If your fleet doesn't have a resource creation limit policy and you
    # provide a `CreatorId` in your `CreateGameSession` requests, Amazon
    # GameLift Servers limits requests to one request per `CreatorId` per
    # second.
    #
    # To not limit `CreateGameSession` requests with the same `CreatorId`,
    # don't provide a `CreatorId` in your `CreateGameSession` request.
    member creator_id : ::String, "CreatorId"

    # *This parameter is deprecated. Use `IdempotencyToken` instead.*
    #
    # Custom string that uniquely identifies a request for a new game
    # session. Maximum token length is 48 characters. If provided, this
    # string is included in the new game session's ID.
    member game_session_id : ::String, "GameSessionId"

    # Custom string that uniquely identifies the new game session request.
    # This is useful for ensuring that game session requests with the same
    # idempotency token are processed only once. Subsequent requests with
    # the same string return the original `GameSession` object, with an
    # updated status. Maximum token length is 48 characters. If provided,
    # this string is included in the new game session's ID. The value is
    # always a full ARN in the following format: For Home Region game
    # session - `arn:aws:gamelift:::gamesession//`. For Remote Location game
    # session - `arn:aws:gamelift:::gamesession///`. Idempotency tokens
    # remain in use for 30 days after a game session has ended; game session
    # objects are retained for this time period and then deleted.
    member idempotency_token : ::String, "IdempotencyToken"

    # A set of custom game session properties, formatted as a single string
    # value. This data is passed to a game server process with a request to
    # start a new game session. For more information, see [Start a game
    # session](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-api.html#gamelift-sdk-server-startsession).
    member game_session_data : ::String, "GameSessionData"

    # A fleet's remote location to place the new game session in. If this
    # parameter is not set, the new game session is placed in the fleet's
    # home Region. Specify a remote location with an Amazon Web Services
    # Region code such as `us-west-2`. When using an Anywhere fleet, this
    # parameter is required and must be set to the Anywhere fleet's custom
    # location.
    member location : ::String, "Location"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", alias_id="
      @alias_id.inspect(io)
      io << ", maximum_player_session_count="
      @maximum_player_session_count.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", game_properties="
      io << "[REDACTED]"
      io << ", creator_id="
      @creator_id.inspect(io)
      io << ", game_session_id="
      @game_session_id.inspect(io)
      io << ", idempotency_token="
      @idempotency_token.inspect(io)
      io << ", game_session_data="
      io << "[REDACTED]"
      io << ", location="
      @location.inspect(io)
      io << ">"
    end
  end

  class CreateGameSessionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Object that describes the newly created game session record.
    member game_session : AWS::GameLift::GameSession, "GameSession"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateGameSessionQueueRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A descriptive label that is associated with game session queue. Queue
    # names must be unique within each Region.
    member name : ::String, "Name", required: true

    # The maximum time, in seconds, that a new game session placement
    # request remains in the queue. When a request exceeds this time, the
    # game session placement changes to a `TIMED_OUT` status. If you don't
    # specify a request timeout, the queue uses a default value.
    #
    # **Note:**
    #
    # The minimum value is 10 and the maximum value is 600.
    member timeout_in_seconds : ::Int32, "TimeoutInSeconds"

    # A set of policies that enforce a sliding cap on player latency when
    # processing game sessions placement requests. 	Use multiple policies to
    # gradually relax the cap over time if Amazon GameLift Servers can't
    # make a placement. 	 Policies are evaluated in order starting with the
    # lowest maximum latency value.
    member player_latency_policies : ::Array(AWS::GameLift::PlayerLatencyPolicy), "PlayerLatencyPolicies"

    # A list of fleets and/or fleet aliases that can be used to fulfill game
    # session placement requests in the queue. Destinations are identified
    # by either a fleet ARN or a fleet alias ARN, and are listed in order of
    # placement preference.
    member destinations : ::Array(AWS::GameLift::GameSessionQueueDestination), "Destinations"

    # A list of locations where a queue is allowed to place new game
    # sessions. Locations are specified in the form of Amazon Web Services
    # Region codes, such as `us-west-2`. If this parameter is not set, game
    # sessions can be placed in any queue location.
    member filter_configuration : AWS::GameLift::FilterConfiguration, "FilterConfiguration"

    # Custom settings to use when prioritizing destinations and locations
    # for game session placements. This configuration replaces the default
    # prioritization process. Priority types that are not explicitly named
    # will be automatically applied at the end of the prioritization
    # process.
    member priority_configuration : AWS::GameLift::PriorityConfiguration, "PriorityConfiguration"

    # Information to be added to all events that are related to this game
    # session queue.
    member custom_event_data : ::String, "CustomEventData"

    # An SNS topic ARN that is set up to receive game session placement
    # notifications. See [Setting up notifications for game session
    # placement](https://docs.aws.amazon.com/gamelift/latest/developerguide/queue-notification.html).
    member notification_target : ::String, "NotificationTarget"

    # A list of labels to assign to the new game session queue resource.
    # Tags are developer-defined key-value pairs. Tagging Amazon Web
    # Services resources is useful for resource management, access
    # management and cost allocation. For more information, see [Tagging
    # Amazon Web Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    # An optional configuration that delivers game session placement insight
    # logs to one or more destinations of your choice. Use these logs to
    # diagnose why a game session placement is `FULFILLED`, `CANCELLED`,
    # `TIMED_OUT`, or `FAILED`, which locations were evaluated, and the
    # latency and cost factors that influenced each decision.
    member log_configuration : AWS::GameLift::GameSessionQueueLogConfiguration, "LogConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", timeout_in_seconds="
      @timeout_in_seconds.inspect(io)
      io << ", player_latency_policies="
      @player_latency_policies.inspect(io)
      io << ", destinations="
      @destinations.inspect(io)
      io << ", filter_configuration="
      @filter_configuration.inspect(io)
      io << ", priority_configuration="
      @priority_configuration.inspect(io)
      io << ", custom_event_data="
      io << "[REDACTED]"
      io << ", notification_target="
      @notification_target.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateGameSessionQueueResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that describes the newly created game session queue.
    member game_session_queue : AWS::GameLift::GameSessionQueue, "GameSessionQueue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_queue="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateLocationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A descriptive name for the custom location.
    member location_name : ::String, "LocationName", required: true

    # A list of labels to assign to the new resource. Tags are
    # developer-defined key-value pairs. Tagging Amazon Web Services
    # resources is useful for resource management, access management, and
    # cost allocation. For more information, see [Tagging Amazon Web
    # Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    define_shape_methods
  end

  class CreateLocationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the custom location you created.
    member location : AWS::GameLift::LocationModel, "Location"

    define_shape_methods
  end

  class CreateMatchmakingConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the matchmaking configuration. This name is
    # used to identify the configuration associated with a matchmaking
    # request or ticket.
    member name : ::String, "Name", required: true

    # A human-readable description of the matchmaking configuration.
    member description : ::String, "Description"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers game session queue
    # resource and uniquely identifies it. ARNs are unique across all
    # Regions. Format is `arn:aws:gamelift:::gamesessionqueue/`. Queues can
    # be located in any Region. Queues are used to start new Amazon GameLift
    # Servers-hosted game sessions for matches that are created with this
    # matchmaking configuration. A matchmaking configuration supports only
    # one queue; if you specify more than one ARN, the request fails with an
    # `InvalidRequestException`. If `FlexMatchMode` is set to `STANDALONE`,
    # do not set this parameter.
    member game_session_queue_arns : ::Array(::String), "GameSessionQueueArns"

    # **Required.**
    # The maximum duration, in seconds, that a matchmaking ticket can remain
    # in process before timing out. Requests that fail due to timing out can
    # be resubmitted as needed.
    member request_timeout_seconds : ::Int32, "RequestTimeoutSeconds", required: true

    # The length of time (in seconds) to wait for players to accept a
    # proposed match, if acceptance is required.
    member acceptance_timeout_seconds : ::Int32, "AcceptanceTimeoutSeconds"

    # **Required.**
    # A flag that determines whether a match that was created with this
    # configuration must be accepted by the matched players. To require
    # acceptance, set to `TRUE`. With this option enabled, matchmaking
    # tickets use the status `REQUIRES_ACCEPTANCE` to indicate when a
    # completed potential match is waiting for player acceptance.
    member acceptance_required : ::Bool, "AcceptanceRequired", required: true

    # **Required.**
    # A unique identifier for the matchmaking rule set to use with this
    # configuration. You can use either the rule set name or ARN value. A
    # matchmaking configuration can only use rule sets that are defined in
    # the same Region.
    member rule_set_name : ::String, "RuleSetName", required: true

    # An SNS topic ARN that is set up to receive matchmaking notifications.
    # See [Setting up notifications for
    # matchmaking](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-notification.html)
    # for more information.
    member notification_target : ::String, "NotificationTarget"

    # The number of player slots in a match to keep open for future players.
    # For example, if the configuration's rule set specifies a match for a
    # single 12-person team, and the additional player count is set to 2,
    # only 10 players are selected for the match. This parameter is not used
    # if `FlexMatchMode` is set to `STANDALONE`.
    member additional_player_count : ::Int32, "AdditionalPlayerCount"

    # Information to be added to all events related to this matchmaking
    # configuration.
    member custom_event_data : ::String, "CustomEventData"

    # A set of key-value pairs that can store custom data in a game session.
    # For example: `{"Key": "difficulty", "Value": "novice"}`. This
    # information is added to the new `GameSession` object that is created
    # for a successful match. This parameter is not used if `FlexMatchMode`
    # is set to `STANDALONE`.
    #
    # **Note:**
    #
    # - Avoid using periods (".") in property keys if you plan to search for
    #   game sessions by properties. Property keys containing periods cannot
    #   be searched and will be filtered out from search results due to
    #   search index limitations.
    # - If you use SearchGameSessions API, there is a limit of 500 game
    #   property keys across all game sessions and all fleets per region. If
    #   the limit is exceeded, there will potentially be game session
    #   entries missing from SearchGameSessions API results.
    member game_properties : ::Array(AWS::GameLift::GameProperty), "GameProperties"

    # A set of custom game session properties, formatted as a single string
    # value. This data is passed to a game server process with a request to
    # start a new game session. For more information, see [Start a game
    # session](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-api.html#gamelift-sdk-server-startsession).
    # This information is added to the new `GameSession` object that is
    # created for a successful match. This parameter is not used if
    # `FlexMatchMode` is set to `STANDALONE`.
    member game_session_data : ::String, "GameSessionData"

    # The method used to backfill game sessions that are created with this
    # matchmaking configuration. Specify `MANUAL` when your game manages
    # backfill requests manually or does not use the match backfill feature.
    # Specify `AUTOMATIC` to have Amazon GameLift Servers create a backfill
    # request whenever a game session has one or more open slots. Learn more
    # about manual and automatic backfill in [Backfill Existing Games with
    # FlexMatch](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-backfill.html).
    # Automatic backfill is not available when `FlexMatchMode` is set to
    # `STANDALONE`.
    member backfill_mode : (AWS::GameLift::BackfillMode | ::String), "BackfillMode", converter: AWS::GameLift::Converters::BackfillMode

    # Indicates whether this matchmaking configuration is being used with
    # Amazon GameLift Servers hosting or as a standalone matchmaking
    # solution.
    #
    # - **STANDALONE** - FlexMatch forms matches and returns match
    #   information, including players and team assignments, in a
    #   [MatchmakingSucceeded](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-events.html#match-events-matchmakingsucceeded)
    #   event.
    # - **WITH_QUEUE** - FlexMatch forms matches and uses the specified
    #   Amazon GameLift Servers queue to start a game session for the match.
    member flex_match_mode : (AWS::GameLift::FlexMatchMode | ::String), "FlexMatchMode", converter: AWS::GameLift::Converters::FlexMatchMode

    # A list of labels to assign to the new matchmaking configuration
    # resource. Tags are developer-defined key-value pairs. Tagging Amazon
    # Web Services resources is useful for resource management, access
    # management and cost allocation. For more information, see [Tagging
    # Amazon Web Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", game_session_queue_arns="
      @game_session_queue_arns.inspect(io)
      io << ", request_timeout_seconds="
      @request_timeout_seconds.inspect(io)
      io << ", acceptance_timeout_seconds="
      @acceptance_timeout_seconds.inspect(io)
      io << ", acceptance_required="
      @acceptance_required.inspect(io)
      io << ", rule_set_name="
      @rule_set_name.inspect(io)
      io << ", notification_target="
      @notification_target.inspect(io)
      io << ", additional_player_count="
      @additional_player_count.inspect(io)
      io << ", custom_event_data="
      io << "[REDACTED]"
      io << ", game_properties="
      io << "[REDACTED]"
      io << ", game_session_data="
      io << "[REDACTED]"
      io << ", backfill_mode="
      @backfill_mode.inspect(io)
      io << ", flex_match_mode="
      @flex_match_mode.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateMatchmakingConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Object that describes the newly created matchmaking configuration.
    member configuration : AWS::GameLift::MatchmakingConfiguration, "Configuration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMatchmakingRuleSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the matchmaking rule set. A matchmaking
    # configuration identifies the rule set it uses by this name value. Note
    # that the rule set name is different from the optional `name` field in
    # the rule set body.
    member name : ::String, "Name", required: true

    # **Required.**
    # A collection of matchmaking rules, formatted as a JSON string.
    # Comments are not allowed in JSON, but most elements support a
    # description field.
    member rule_set_body : ::String, "RuleSetBody", required: true

    # A list of labels to assign to the new matchmaking rule set resource.
    # Tags are developer-defined key-value pairs. Tagging Amazon Web
    # Services resources is useful for resource management, access
    # management and cost allocation. For more information, see [Tagging
    # Amazon Web Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    define_shape_methods
  end

  class CreateMatchmakingRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The newly created matchmaking rule set.
    member rule_set : AWS::GameLift::MatchmakingRuleSet, "RuleSet", required: true

    define_shape_methods
  end

  class CreatePlayerSessionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An identifier for the game session that is unique across all regions
    # to add a player to. The value is always a full ARN in the following
    # format: For Home Region game session -
    # `arn:aws:gamelift:::gamesession//`. For Remote Location game session -
    # `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId", required: true

    # **Required.**
    # A unique identifier for a player. Player IDs are developer-defined.
    member player_id : ::String, "PlayerId", required: true

    # Developer-defined information related to a player. Amazon GameLift
    # Servers does not use this data, so it can be formatted as needed for
    # use in the game.
    member player_data : ::String, "PlayerData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_id="
      @game_session_id.inspect(io)
      io << ", player_id="
      io << "[REDACTED]"
      io << ", player_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreatePlayerSessionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Object that describes the newly created player session record.
    member player_session : AWS::GameLift::PlayerSession, "PlayerSession"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " player_session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreatePlayerSessionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An identifier for the game session that is unique across all regions
    # to add players to. The value is always a full ARN in the following
    # format: For Home Region game session -
    # `arn:aws:gamelift:::gamesession//`. For Remote Location game session -
    # `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId", required: true

    # **Required.**
    # List of unique identifiers for the players to be added.
    member player_ids : ::Array(::String), "PlayerIds", required: true

    # Map of string pairs, each specifying a player ID and a set of
    # developer-defined information related to the player. Amazon GameLift
    # Servers does not use this data, so it can be formatted as needed for
    # use in the game. Any player data strings for player IDs that are not
    # included in the `PlayerIds` parameter are ignored.
    member player_data_map : ::Hash(::String, ::String), "PlayerDataMap"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_id="
      @game_session_id.inspect(io)
      io << ", player_ids="
      io << "[REDACTED]"
      io << ", player_data_map="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreatePlayerSessionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of player session objects created for the added players.
    member player_sessions : ::Array(AWS::GameLift::PlayerSession), "PlayerSessions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " player_sessions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateScriptRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A descriptive label that is associated with a script. Script names do
    # not need to be unique. You can use
    # [UpdateScript](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateScript.html)
    # to change this value later.
    member name : ::String, "Name"

    # Version information that is associated with a build or script. Version
    # strings do not need to be unique. You can use
    # [UpdateScript](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateScript.html)
    # to change this value later.
    member version : ::String, "Version"

    # The location of the Amazon S3 bucket where a zipped file containing
    # your Realtime scripts is stored. The storage location must specify the
    # Amazon S3 bucket name, the zip file name (the "key"), and a role ARN
    # that allows Amazon GameLift Servers to access the Amazon S3 storage
    # location. The S3 bucket must be in the same Region where you want to
    # create a new script. By default, Amazon GameLift Servers uploads the
    # latest version of the zip file; if you have S3 object versioning
    # turned on, you can use the `ObjectVersion` parameter to specify an
    # earlier version.
    member storage_location : AWS::GameLift::S3Location, "StorageLocation"

    # A data object containing your Realtime scripts and dependencies as a
    # zip file. The zip file can have one or multiple files. Maximum size of
    # a zip file is 5 MB.
    #
    # When using the Amazon Web Services CLI tool to create a script, this
    # parameter is set to the zip file name. It must be prepended with the
    # string "fileb://" to indicate that the file data is a binary object.
    # For example: `--zip-file fileb://myRealtimeScript.zip`.
    member zip_file : ::Bytes, "ZipFile", converter: AWS::JSON::Base64Converter

    # A list of labels to assign to the new script resource. Tags are
    # developer-defined key-value pairs. Tagging Amazon Web Services
    # resources is useful for resource management, access management and
    # cost allocation. For more information, see [Tagging Amazon Web
    # Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*. Once the resource is
    # created, you can use
    # [TagResource](https://docs.aws.amazon.com/gamelift/latest/apireference/API_TagResource.html),
    # [UntagResource](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UntagResource.html),
    # and
    # [ListTagsForResource](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ListTagsForResource.html)
    # to add, remove, and view tags. The maximum tag limit may be lower than
    # stated. See the Amazon Web Services General Reference for actual
    # tagging limits.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    # The Node.js version used for execution of your Realtime script. The
    # valid values are `10.x | 24.x`. By default, `NodeJsVersion` is `10.x`.
    # This value cannot be updated later.
    #
    # **Note:**
    #
    # Node.js 10 will reach end of support on September 30, 2026. See more
    # details in the [Node.js 10
    # FAQs](http://aws.amazon.com/gamelift/faq/nodejs10/). For migration
    # guidance, see [Migrating from Node.js 10 to
    # 24](https://docs.aws.amazon.com/gamelift/latest/realtimeguide/realtime-script.html#realtime-script-nodejs-migration).
    member node_js_version : ::String, "NodeJsVersion"

    define_shape_methods
  end

  class CreateScriptResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The newly created script record with a unique script ID and ARN. The
    # new script's storage location reflects an Amazon S3 location: (1) If
    # the script was uploaded from an S3 bucket under your account, the
    # storage location reflects the information that was provided in the
    # *CreateScript* request; (2) If the script file was uploaded from a
    # local zip file, the storage location reflects an S3 location
    # controlled by the Amazon GameLift Servers service.
    member script : AWS::GameLift::Script, "Script"

    define_shape_methods
  end

  class CreateVpcPeeringAuthorizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the Amazon Web Services account that you use
    # to manage your Amazon GameLift Servers fleet. You can find your
    # Account ID in the Amazon Web Services Management Console under account
    # settings.
    member game_lift_aws_account_id : ::String, "GameLiftAwsAccountId", required: true

    # **Required.**
    # A unique identifier for a VPC with resources to be accessed by your
    # Amazon GameLift Servers fleet. The VPC must be in the same Region as
    # your fleet. To look up a VPC ID, use the [VPC
    # Dashboard](https://console.aws.amazon.com/vpc/) in the Amazon Web
    # Services Management Console. Learn more about VPC peering in [VPC
    # Peering with Amazon GameLift Servers
    # Fleets](https://docs.aws.amazon.com/gamelift/latest/developerguide/vpc-peering.html).
    member peer_vpc_id : ::String, "PeerVpcId", required: true

    define_shape_methods
  end

  class CreateVpcPeeringAuthorizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Details on the requested VPC peering authorization, including
    # expiration.
    member vpc_peering_authorization : AWS::GameLift::VpcPeeringAuthorization, "VpcPeeringAuthorization"

    define_shape_methods
  end

  class CreateVpcPeeringConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet. You can use either the fleet ID or
    # ARN value. This tells Amazon GameLift Servers which GameLift VPC to
    # peer with.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # A unique identifier for the Amazon Web Services account with the VPC
    # that you want to peer your Amazon GameLift Servers fleet with. You can
    # find your Account ID in the Amazon Web Services Management Console
    # under account settings.
    member peer_vpc_aws_account_id : ::String, "PeerVpcAwsAccountId", required: true

    # **Required.**
    # A unique identifier for a VPC with resources to be accessed by your
    # Amazon GameLift Servers fleet. The VPC must be in the same Region as
    # your fleet. To look up a VPC ID, use the [VPC
    # Dashboard](https://console.aws.amazon.com/vpc/) in the Amazon Web
    # Services Management Console. Learn more about VPC peering in [VPC
    # Peering with Amazon GameLift Servers
    # Fleets](https://docs.aws.amazon.com/gamelift/latest/developerguide/vpc-peering.html).
    member peer_vpc_id : ::String, "PeerVpcId", required: true

    define_shape_methods
  end

  class CreateVpcPeeringConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteAliasRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier of the alias that you want to delete. You can use
    # either the alias ID or ARN value.
    member alias_id : ::String, "AliasId", required: true

    define_shape_methods
  end

  class DeleteBuildRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the build to delete. You can use either the
    # build ID or ARN value.
    member build_id : ::String, "BuildId", required: true

    define_shape_methods
  end

  class DeleteContainerFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the container fleet to delete. You can use
    # either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    define_shape_methods
  end

  class DeleteContainerFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteContainerGroupDefinitionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the container group definition to delete.
    # You can use either the `Name` or `ARN` value.
    member name : ::String, "Name", required: true

    # The specific version to delete.
    member version_number : ::Int32, "VersionNumber"

    # The number of most recent versions to keep while deleting all older
    # versions.
    member version_count_to_retain : ::Int32, "VersionCountToRetain"

    define_shape_methods
  end

  class DeleteContainerGroupDefinitionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to be deleted. You can use either
    # the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    define_shape_methods
  end

  class DeleteFleetLocationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to delete locations for. You can use
    # either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # The list of fleet locations to delete. Specify locations in the form
    # of an Amazon Web Services Region code, such as `us-west-2`.
    member locations : ::Array(::String), "Locations", required: true

    define_shape_methods
  end

  class DeleteFleetLocationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet that location attributes are being
    # deleted for.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    # The remote locations that are being deleted, with each location status
    # set to `DELETING`.
    member location_states : ::Array(AWS::GameLift::LocationState), "LocationStates"

    define_shape_methods
  end

  class DeleteGameServerGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the game server group. Use either the name or
    # ARN value.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # The type of delete to perform. Options include the following:
    #
    # - `SAFE_DELETE` – (default) Terminates the game server group and
    #   Amazon EC2 Auto Scaling group only when it has no game servers that
    #   are in `UTILIZED` status.
    # - `FORCE_DELETE` – Terminates the game server group, including all
    #   active game servers regardless of their utilization status, and the
    #   Amazon EC2 Auto Scaling group.
    # - `RETAIN` – Does a safe delete of the game server group but retains
    #   the Amazon EC2 Auto Scaling group as is.
    member delete_option : (AWS::GameLift::GameServerGroupDeleteOption | ::String), "DeleteOption", converter: AWS::GameLift::Converters::GameServerGroupDeleteOption

    define_shape_methods
  end

  class DeleteGameServerGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that describes the deleted game server group resource, with
    # status updated to `DELETE_SCHEDULED`.
    member game_server_group : AWS::GameLift::GameServerGroup, "GameServerGroup"

    define_shape_methods
  end

  class DeleteGameSessionQueueRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A descriptive label that is associated with game session queue. Queue
    # names must be unique within each Region. You can use either the queue
    # ID or ARN value.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteGameSessionQueueResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteLocationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The location name of the custom location to be deleted.
    member location_name : ::String, "LocationName", required: true

    define_shape_methods
  end

  class DeleteLocationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteMatchmakingConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the matchmaking configuration. You can use
    # either the configuration name or ARN value.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteMatchmakingConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteMatchmakingRuleSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the matchmaking rule set to be deleted. (Note:
    # The rule set name is different from the optional "name" field in the
    # rule set body.) You can use either the rule set name or ARN value.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteMatchmakingRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteScalingPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A descriptive label that is associated with a fleet's scaling policy.
    # Policy names do not need to be unique.
    member name : ::String, "Name", required: true

    # **Required.**
    # A unique identifier for the fleet to be deleted. You can use either
    # the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    define_shape_methods
  end

  class DeleteScriptRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the Realtime script to delete. You can use
    # either the script ID or ARN value.
    member script_id : ::String, "ScriptId", required: true

    define_shape_methods
  end

  class DeleteVpcPeeringAuthorizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the Amazon Web Services account that you use
    # to manage your Amazon GameLift Servers fleet. You can find your
    # Account ID in the Amazon Web Services Management Console under account
    # settings.
    member game_lift_aws_account_id : ::String, "GameLiftAwsAccountId", required: true

    # **Required.**
    # A unique identifier for a VPC with resources to be accessed by your
    # Amazon GameLift Servers fleet. The VPC must be in the same Region as
    # your fleet. To look up a VPC ID, use the [VPC
    # Dashboard](https://console.aws.amazon.com/vpc/) in the Amazon Web
    # Services Management Console. Learn more about VPC peering in [VPC
    # Peering with Amazon GameLift Servers
    # Fleets](https://docs.aws.amazon.com/gamelift/latest/developerguide/vpc-peering.html).
    member peer_vpc_id : ::String, "PeerVpcId", required: true

    define_shape_methods
  end

  class DeleteVpcPeeringAuthorizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteVpcPeeringConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet. This fleet specified must match the
    # fleet referenced in the VPC peering connection record. You can use
    # either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # A unique identifier for a VPC peering connection.
    member vpc_peering_connection_id : ::String, "VpcPeeringConnectionId", required: true

    define_shape_methods
  end

  class DeleteVpcPeeringConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Set of rules for processing a deployment for a container fleet update.
  # For how Amazon GameLift Servers validates and rolls out a deployment,
  # see [Container fleet
  # deployments](https://docs.aws.amazon.com/gameliftservers/latest/developerguide/containers-deployment-validation.html).
  class DeploymentConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Determines how fleet deployment activity affects active game sessions
    # on the fleet. A protected game session can't be terminated while it's
    # active; a fleet sets the default protection for its new game sessions
    # with `NewGameSessionProtectionPolicy`.
    #
    # - `WITH_PROTECTION` -- The deployment honors game session protection,
    #   and delays actions that would interrupt a protected active game
    #   session until the game session ends.
    # - `IGNORE_PROTECTION` -- The deployment replaces containers regardless
    #   of game session activity, including active game sessions. This
    #   option is useful during development and testing.
    #
    # This setting also affects how long deployment validation can take.
    # When the fleet's `NewGameSessionProtectionPolicy` is `FullProtection`
    # and the deployment uses `WITH_PROTECTION`, validation waits for
    # protected game sessions to end.
    #
    # Default value: `WITH_PROTECTION`
    member protection_strategy : (AWS::GameLift::DeploymentProtectionStrategy | ::String), "ProtectionStrategy", converter: AWS::GameLift::Converters::DeploymentProtectionStrategy

    # Sets the minimum percentage of the fleet's game server container
    # groups to keep healthy during deployment activity. A low value favors
    # deployment speed; a high value favors game server availability. For
    # example, if the fleet runs 20 game server container groups and this
    # value is 75, Amazon GameLift Servers keeps at least 15 of them
    # healthy, so it replaces no more than 5 at a time.
    #
    # Default value: 75
    member minimum_healthy_percentage : ::Int32, "MinimumHealthyPercentage"

    # Determines what actions to take if a deployment fails validation. If
    # the fleet is multi-location, this strategy applies across all fleet
    # locations.
    #
    # - `ROLLBACK` -- Returns all of the fleet's containers to the last
    #   successful deployment.
    # - `MAINTAIN` -- Keeps the containers that failed validation in place
    #   so that you can inspect them, and returns all other containers to
    #   the last successful deployment. Use this option when you're
    #   deploying a container image that you want to be able to debug on
    #   failure.
    #
    # Default value: `MAINTAIN`
    member impairment_strategy : (AWS::GameLift::DeploymentImpairmentStrategy | ::String), "ImpairmentStrategy", converter: AWS::GameLift::Converters::DeploymentImpairmentStrategy

    define_shape_methods
  end

  # Information about the most recent deployment for the container fleet.
  class DeploymentDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a fleet deployment.
    member latest_deployment_id : ::String, "LatestDeploymentId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::DeploymentImpairmentStrategy, DeploymentImpairmentStrategy,
    {Maintain, "MAINTAIN", ""},
    {Rollback, "ROLLBACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::DeploymentProtectionStrategy, DeploymentProtectionStrategy,
    {WithProtection, "WITH_PROTECTION", ""},
    {IgnoreProtection, "IGNORE_PROTECTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::DeploymentStatus, DeploymentStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Impaired, "IMPAIRED", ""},
    {Complete, "COMPLETE", ""},
    {RollbackInProgress, "ROLLBACK_IN_PROGRESS", ""},
    {RollbackComplete, "ROLLBACK_COMPLETE", ""},
    {Cancelled, "CANCELLED", ""},
    {Pending, "PENDING", ""},
  )

  class DeregisterComputeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet the compute resource is currently
    # registered to.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # The unique identifier of the compute resource to deregister. For an
    # Anywhere fleet compute, use the registered compute name.
    member compute_name : ::String, "ComputeName", required: true

    define_shape_methods
  end

  class DeregisterComputeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeregisterGameServerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the game server group where the game server is
    # running.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # **Required.**
    # A custom string that uniquely identifies the game server to
    # deregister.
    member game_server_id : ::String, "GameServerId", required: true

    define_shape_methods
  end

  class DescribeAliasRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the fleet alias that you want to retrieve.
    # You can use either the alias ID or ARN value.
    member alias_id : ::String, "AliasId", required: true

    define_shape_methods
  end

  class DescribeAliasResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The requested alias resource.
    member alias_ : AWS::GameLift::Alias, "Alias"

    define_shape_methods
  end

  class DescribeBuildRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the build to retrieve properties for. You can
    # use either the build ID or ARN value.
    member build_id : ::String, "BuildId", required: true

    define_shape_methods
  end

  class DescribeBuildResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Set of properties describing the requested build.
    member build : AWS::GameLift::Build, "Build"

    define_shape_methods
  end

  class DescribeComputeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet that the compute belongs to. You can
    # use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # The unique identifier of the compute resource to retrieve properties
    # for. For a managed container fleet or Anywhere fleet, use a compute
    # name. For an EC2 fleet, use an instance ID. To retrieve a fleet's
    # compute identifiers, call
    # [ListCompute](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ListCompute.html).
    member compute_name : ::String, "ComputeName", required: true

    define_shape_methods
  end

  class DescribeComputeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The set of properties for the requested compute resource.
    member compute : AWS::GameLift::Compute, "Compute"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " compute="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeContainerFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the container fleet to retrieve. You can use
    # either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    define_shape_methods
  end

  class DescribeContainerFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The properties for the requested container fleet, including current
    # status.
    member container_fleet : AWS::GameLift::ContainerFleet, "ContainerFleet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_fleet="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeContainerGroupDefinitionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the container group definition to retrieve
    # properties for. You can use either the `Name` or `ARN` value.
    member name : ::String, "Name", required: true

    # The specific version to retrieve.
    member version_number : ::Int32, "VersionNumber"

    define_shape_methods
  end

  class DescribeContainerGroupDefinitionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The properties of the requested container group definition resource.
    member container_group_definition : AWS::GameLift::ContainerGroupDefinition, "ContainerGroupDefinition"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_group_definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeContainerGroupPortMappingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the container fleet. You can use either the
    # fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # The type of container group to retrieve port mappings for.
    #
    # - `GAME_SERVER` -- Get port mappings for a game server container
    #   group.
    # - `PER_INSTANCE` -- Get port mappings for a per-instance container
    #   group.
    member container_group_type : (AWS::GameLift::ContainerGroupType | ::String), "ContainerGroupType", converter: AWS::GameLift::Converters::ContainerGroupType, required: true

    # A unique identifier for the compute resource for which to retrieve
    # port mappings. For a container fleet, a compute represents a game
    # server container group running on a fleet instance. You can use either
    # the compute name or ARN value.
    #
    # When `ContainerGroupType` is `GAME_SERVER`, this parameter is
    # required.
    #
    # When `ContainerGroupType` is `PER_INSTANCE`, do not provide this
    # parameter. If you provide a compute name with `PER_INSTANCE`, the
    # request fails with an `InvalidRequestException`.
    member compute_name : ::String, "ComputeName"

    # A unique identifier for the fleet instance to retrieve port mappings
    # for.
    #
    # When `ContainerGroupType` is `PER_INSTANCE`, this parameter is
    # required.
    #
    # When `ContainerGroupType` is `GAME_SERVER`, this parameter is
    # optional. If you provide an instance ID, it must match the instance
    # that's running the specified compute. If the instance ID doesn't
    # match, the request fails with an `InvalidRequestException`.
    member instance_id : ::String, "InstanceId"

    # A container name to filter the results. When provided, the operation
    # returns port mappings for the specified container only. If no
    # container with the specified name exists in the container group, the
    # request fails with a `NotFoundException`.
    #
    # If not provided, the operation returns port mappings for all
    # containers in the container group.
    member container_name : ::String, "ContainerName"

    define_shape_methods
  end

  class DescribeContainerGroupPortMappingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the container fleet.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    # In a GameLift fleet ARN, the resource ID matches the `FleetId` value.
    member fleet_arn : ::String, "FleetArn"

    # The location of the fleet instance, expressed as an Amazon Web
    # Services Region code, such as `us-west-2`.
    member location : ::String, "Location"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to the container group definition. The ARN value also
    # identifies the specific container group definition version in use.
    member container_group_definition_arn : ::String, "ContainerGroupDefinitionArn"

    # The type of container group that was specified in the request. Valid
    # values are `GAME_SERVER` or `PER_INSTANCE`.
    member container_group_type : (AWS::GameLift::ContainerGroupType | ::String), "ContainerGroupType", converter: AWS::GameLift::Converters::ContainerGroupType

    # A unique identifier for the compute resource running the game server
    # container group. Returned when `ContainerGroupType` is `GAME_SERVER`.
    member compute_name : ::String, "ComputeName"

    # A unique identifier for the fleet instance. For `GAME_SERVER`
    # requests, this is the instance running the specified compute. For
    # `PER_INSTANCE` requests, this is the instance specified in the
    # request.
    member instance_id : ::String, "InstanceId"

    # A list of `ContainerGroupPortMapping` objects that describe the port
    # mappings for each container in the container group.
    member container_group_port_mappings : ::Array(AWS::GameLift::ContainerGroupPortMapping), "ContainerGroupPortMappings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", fleet_arn="
      @fleet_arn.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", container_group_definition_arn="
      @container_group_definition_arn.inspect(io)
      io << ", container_group_type="
      @container_group_type.inspect(io)
      io << ", compute_name="
      @compute_name.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", container_group_port_mappings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeEC2InstanceLimitsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Name of an Amazon EC2 instance type that is supported in Amazon
    # GameLift Servers. A fleet instance type determines the computing
    # resources of each instance in the fleet, including CPU, memory,
    # storage, and networking capacity. Do not specify a value for this
    # parameter to retrieve limits for all instance types.
    member ec2_instance_type : (AWS::GameLift::EC2InstanceType | ::String), "EC2InstanceType", converter: AWS::GameLift::Converters::EC2InstanceType

    # The name of a remote location to request instance limits for, in the
    # form of an Amazon Web Services Region code such as `us-west-2`.
    member location : ::String, "Location"

    define_shape_methods
  end

  class DescribeEC2InstanceLimitsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of instances for the specified instance type.
    member ec2_instance_limits : ::Array(AWS::GameLift::EC2InstanceLimit), "EC2InstanceLimits"

    define_shape_methods
  end

  class DescribeFleetAttributesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of unique fleet identifiers to retrieve attributes for. You can
    # use either the fleet ID or ARN value. To retrieve attributes for all
    # current fleets, do not include this parameter.
    member fleet_ids : ::Array(::String), "FleetIds"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages. This
    # parameter is ignored when the request specifies one or a list of fleet
    # IDs.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value. This parameter is ignored when the request specifies one or a
    # list of fleet IDs.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of objects containing attribute metadata for each
    # requested fleet ID. Attribute objects are returned only for fleets
    # that currently exist.
    member fleet_attributes : ::Array(AWS::GameLift::FleetAttributes), "FleetAttributes"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetCapacityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet to retrieve capacity information
    # for. You can use either the fleet ID or ARN value. Leave this
    # parameter empty to retrieve capacity information for all fleets.
    member fleet_ids : ::Array(::String), "FleetIds"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages. This
    # parameter is ignored when the request specifies one or a list of fleet
    # IDs.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value. This parameter is ignored when the request specifies one or a
    # list of fleet IDs.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetCapacityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of objects that contains capacity information for each
    # requested fleet ID. Capacity objects are returned only for fleets that
    # currently exist. Changes in desired instance value can take up to 1
    # minute to be reflected.
    member fleet_capacity : ::Array(AWS::GameLift::FleetCapacity), "FleetCapacity"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetDeploymentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the container fleet. You can use either the
    # fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # A unique identifier for the deployment to return information for.
    member deployment_id : ::String, "DeploymentId"

    define_shape_methods
  end

  class DescribeFleetDeploymentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The requested deployment information.
    member fleet_deployment : AWS::GameLift::FleetDeployment, "FleetDeployment"

    # If the deployment is for a multi-location fleet, the requests returns
    # the deployment status in each fleet location.
    member locational_deployments : ::Hash(::String, AWS::GameLift::LocationalDeployment), "LocationalDeployments"

    define_shape_methods
  end

  class DescribeFleetEventsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to get event logs for. You can use
    # either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # The earliest date to retrieve event logs for. If no start time is
    # specified, this call returns entries starting from when the fleet was
    # created to the specified end time. Format is a number expressed in
    # Unix time as milliseconds (ex: "1469498468.057").
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The most recent date to retrieve event logs for. If no end time is
    # specified, this call returns entries from the specified start time up
    # to the present. Format is a number expressed in Unix time as
    # milliseconds (ex: "1469498468.057").
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetEventsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of objects containing event log entries for the specified
    # fleet.
    member events : ::Array(AWS::GameLift::Event), "Events"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " events="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeFleetLocationAttributesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to retrieve remote locations for.
    # You can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # A list of fleet locations to retrieve information for. Specify
    # locations in the form of an Amazon Web Services Region code, such as
    # `us-west-2`.
    member locations : ::Array(::String), "Locations"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages. This limit is
    # not currently enforced.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetLocationAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet that location attributes were
    # requested for.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    # Location-specific information on the requested fleet's remote
    # locations.
    member location_attributes : ::Array(AWS::GameLift::LocationAttributes), "LocationAttributes"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetLocationCapacityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to request location capacity for.
    # You can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # The fleet location to retrieve capacity information for. Specify a
    # location in the form of an Amazon Web Services Region code, such as
    # `us-west-2`.
    member location : ::String, "Location", required: true

    define_shape_methods
  end

  class DescribeFleetLocationCapacityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Resource capacity information for the requested fleet location.
    # Capacity objects are returned only for fleets and locations that
    # currently exist. Changes in desired instance value can take up to 1
    # minute to be reflected.
    member fleet_capacity : AWS::GameLift::FleetCapacity, "FleetCapacity"

    define_shape_methods
  end

  class DescribeFleetLocationUtilizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to request location utilization for.
    # You can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # The fleet location to retrieve utilization information for. Specify a
    # location in the form of an Amazon Web Services Region code, such as
    # `us-west-2`.
    member location : ::String, "Location", required: true

    define_shape_methods
  end

  class DescribeFleetLocationUtilizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Utilization information for the requested fleet location. Utilization
    # objects are returned only for fleets and locations that currently
    # exist.
    member fleet_utilization : AWS::GameLift::FleetUtilization, "FleetUtilization"

    define_shape_methods
  end

  class DescribeFleetPortSettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to retrieve port settings for. You
    # can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # A remote location to check for status of port setting updates. Use the
    # Amazon Web Services Region code format, such as `us-west-2`.
    member location : ::String, "Location"

    define_shape_methods
  end

  class DescribeFleetPortSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet that was requested.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    # The port settings for the requested fleet ID.
    member inbound_permissions : ::Array(AWS::GameLift::IpPermission), "InboundPermissions"

    # The current status of updates to the fleet's port settings in the
    # requested fleet location. A status of `PENDING_UPDATE` indicates that
    # an update was requested for the fleet but has not yet been completed
    # for the location.
    member update_status : (AWS::GameLift::LocationUpdateStatus | ::String), "UpdateStatus", converter: AWS::GameLift::Converters::LocationUpdateStatus

    # The requested fleet location, expressed as an Amazon Web Services
    # Region code, such as `us-west-2`.
    member location : ::String, "Location"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", fleet_arn="
      @fleet_arn.inspect(io)
      io << ", inbound_permissions="
      io << "[REDACTED]"
      io << ", update_status="
      @update_status.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ">"
    end
  end

  class DescribeFleetUtilizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet to retrieve utilization data for.
    # You can use either the fleet ID or ARN value. To retrieve attributes
    # for all current fleets, do not include this parameter.
    member fleet_ids : ::Array(::String), "FleetIds"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages. This
    # parameter is ignored when the request specifies one or a list of fleet
    # IDs.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value. This parameter is ignored when the request specifies one or a
    # list of fleet IDs.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetUtilizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of objects containing utilization information for each
    # requested fleet ID. Utilization objects are returned only for fleets
    # that currently exist.
    member fleet_utilization : ::Array(AWS::GameLift::FleetUtilization), "FleetUtilization"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeGameServerGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the game server group. Use either the name or
    # ARN value.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    define_shape_methods
  end

  class DescribeGameServerGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object with the property settings for the requested game server
    # group resource.
    member game_server_group : AWS::GameLift::GameServerGroup, "GameServerGroup"

    define_shape_methods
  end

  class DescribeGameServerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the game server group where the game server is
    # running.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # **Required.**
    # A custom string that uniquely identifies the game server information
    # to be retrieved.
    member game_server_id : ::String, "GameServerId", required: true

    define_shape_methods
  end

  class DescribeGameServerInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the game server group. Use either the name or
    # ARN value.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # The Amazon EC2 instance IDs that you want to retrieve status on.
    # Amazon EC2 instance IDs use a 17-character format, for example:
    # `i-1234567890abcdef0`. To retrieve all instances in the game server
    # group, leave this parameter empty.
    member instance_ids : ::Array(::String), "InstanceIds"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeGameServerInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The collection of requested game server instances.
    member game_server_instances : ::Array(AWS::GameLift::GameServerInstance), "GameServerInstances"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeGameServerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Object that describes the requested game server.
    member game_server : AWS::GameLift::GameServer, "GameServer"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_server="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeGameSessionDetailsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet to retrieve all game sessions active
    # on the fleet. You can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId"

    # An identifier for the game session that is unique across all regions
    # to retrieve. The value is always a full ARN in the following format:
    # For Home Region game session - `arn:aws:gamelift:::gamesession//`. For
    # Remote Location game session - `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId"

    # A unique identifier for the alias associated with the fleet to
    # retrieve all game sessions for. You can use either the alias ID or ARN
    # value.
    member alias_id : ::String, "AliasId"

    # A fleet location to get game session details for. You can specify a
    # fleet's home Region or a remote location. Use the Amazon Web Services
    # Region code format, such as `us-west-2`.
    member location : ::String, "Location"

    # Game session status to filter results on. Possible game session
    # statuses include `ACTIVE`, `TERMINATED`, `ACTIVATING` and
    # `TERMINATING` (the last two are transitory).
    member status_filter : ::String, "StatusFilter"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeGameSessionDetailsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of properties for each game session that matches the
    # request.
    member game_session_details : ::Array(AWS::GameLift::GameSessionDetail), "GameSessionDetails"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_details="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeGameSessionPlacementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for a game session placement to retrieve.
    member placement_id : ::String, "PlacementId", required: true

    define_shape_methods
  end

  class DescribeGameSessionPlacementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Object that describes the requested game session placement.
    member game_session_placement : AWS::GameLift::GameSessionPlacement, "GameSessionPlacement"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_placement="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeGameSessionQueuesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of queue names to retrieve information for. You can use either
    # the queue ID or ARN value. To request settings for all queues, leave
    # this parameter empty.
    member names : ::Array(::String), "Names"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages. You can
    # request up to 50 results.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeGameSessionQueuesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of objects that describe the requested game session
    # queues.
    member game_session_queues : ::Array(AWS::GameLift::GameSessionQueue), "GameSessionQueues"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_queues="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeGameSessionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet to retrieve game sessions for. You
    # can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId"

    # An identifier for the game session that is unique across all regions
    # to retrieve. The value is always a full ARN in the following format:
    # For Home Region game session - `arn:aws:gamelift:::gamesession//`. For
    # Remote Location game session - `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId"

    # A unique identifier for the alias associated with the fleet to
    # retrieve game sessions for. You can use either the alias ID or ARN
    # value.
    member alias_id : ::String, "AliasId"

    # A fleet location to get game sessions for. You can specify a fleet's
    # home Region or a remote location. Use the Amazon Web Services Region
    # code format, such as `us-west-2`.
    member location : ::String, "Location"

    # Game session status to filter results on. You can filter on the
    # following states: `ACTIVE`, `TERMINATED`, `ACTIVATING`, and
    # `TERMINATING`. The last two are transitory and used for only very
    # brief periods of time.
    member status_filter : ::String, "StatusFilter"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeGameSessionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of properties for each game session that matches the
    # request.
    member game_sessions : ::Array(AWS::GameLift::GameSession), "GameSessions"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_sessions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to retrieve instance information
    # for. You can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # A unique identifier for an instance to retrieve. Specify an instance
    # ID or leave blank to retrieve all instances in the fleet.
    member instance_id : ::String, "InstanceId"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    # The name of a location to retrieve instance information for, in the
    # form of an Amazon Web Services Region code such as `us-west-2`.
    member location : ::String, "Location"

    define_shape_methods
  end

  class DescribeInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of objects containing properties for each instance
    # returned.
    member instances : ::Array(AWS::GameLift::Instance), "Instances"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instances="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeMatchmakingConfigurationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the matchmaking configuration(s) to retrieve.
    # You can use either the configuration name or ARN value. To request all
    # existing configurations, leave this parameter empty.
    member names : ::Array(::String), "Names"

    # A unique identifier for the matchmaking rule set. You can use either
    # the rule set name or ARN value. Use this parameter to retrieve all
    # matchmaking configurations that use this rule set.
    member rule_set_name : ::String, "RuleSetName"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages. This
    # parameter is limited to 10.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMatchmakingConfigurationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of requested matchmaking configurations.
    member configurations : ::Array(AWS::GameLift::MatchmakingConfiguration), "Configurations"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " configurations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeMatchmakingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for a matchmaking ticket. You can include up to 10
    # ID values.
    member ticket_ids : ::Array(::String), "TicketIds", required: true

    define_shape_methods
  end

  class DescribeMatchmakingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of existing matchmaking ticket objects matching the
    # request.
    member ticket_list : ::Array(AWS::GameLift::MatchmakingTicket), "TicketList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ticket_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeMatchmakingRuleSetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of one or more matchmaking rule set names to retrieve details
    # for. (Note: The rule set name is different from the optional "name"
    # field in the rule set body.) You can use either the rule set name or
    # ARN value.
    member names : ::Array(::String), "Names"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMatchmakingRuleSetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A collection of requested matchmaking rule set objects.
    member rule_sets : ::Array(AWS::GameLift::MatchmakingRuleSet), "RuleSets", required: true

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribePlayerSessionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An identifier for the game session that is unique across all regions
    # to retrieve player sessions for. The value is always a full ARN in the
    # following format: For Home Region game session -
    # `arn:aws:gamelift:::gamesession//`. For Remote Location game session -
    # `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId"

    # A unique identifier for a player to retrieve player sessions for.
    member player_id : ::String, "PlayerId"

    # A unique identifier for a player session to retrieve.
    member player_session_id : ::String, "PlayerSessionId"

    # Player session status to filter results on. Note that when a
    # PlayerSessionId or PlayerId is provided in a DescribePlayerSessions
    # request, then the PlayerSessionStatusFilter has no effect on the
    # response.
    #
    # Possible player session statuses include the following:
    #
    # - **RESERVED** -- The player session request has been received, but
    #   the player has not yet connected to the server process and/or been
    #   validated.
    # - **ACTIVE** -- The player has been validated by the server process
    #   and is currently connected.
    # - **COMPLETED** -- The player connection has been dropped.
    # - **TIMEDOUT** -- A player session request was received, but the
    #   player did not connect and/or was not validated within the timeout
    #   limit (60 seconds).
    member player_session_status_filter : ::String, "PlayerSessionStatusFilter"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages. If a player
    # session ID is specified, this parameter is ignored.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value. If a player session ID is specified, this parameter is
    # ignored.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_id="
      @game_session_id.inspect(io)
      io << ", player_id="
      io << "[REDACTED]"
      io << ", player_session_id="
      @player_session_id.inspect(io)
      io << ", player_session_status_filter="
      @player_session_status_filter.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribePlayerSessionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of objects containing properties for each player session
    # that matches the request.
    member player_sessions : ::Array(AWS::GameLift::PlayerSession), "PlayerSessions"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " player_sessions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeRuntimeConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to get the runtime configuration
    # for. You can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    define_shape_methods
  end

  class DescribeRuntimeConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Instructions that describe how server processes are launched and
    # maintained on computes in the fleet.
    member runtime_configuration : AWS::GameLift::RuntimeConfiguration, "RuntimeConfiguration"

    define_shape_methods
  end

  class DescribeScalingPoliciesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet for which to retrieve scaling
    # policies. You can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # Scaling policy status to filter results on. A scaling policy is only
    # in force when in an `ACTIVE` status.
    #
    # - **ACTIVE** -- The scaling policy is currently in force.
    # - **UPDATEREQUESTED** -- A request to update the scaling policy has
    #   been received.
    # - **UPDATING** -- A change is being made to the scaling policy.
    # - **DELETEREQUESTED** -- A request to delete the scaling policy has
    #   been received.
    # - **DELETING** -- The scaling policy is being deleted.
    # - **DELETED** -- The scaling policy has been deleted.
    # - **ERROR** -- An error occurred in creating the policy. It should be
    #   removed and recreated.
    member status_filter : (AWS::GameLift::ScalingStatusType | ::String), "StatusFilter", converter: AWS::GameLift::Converters::ScalingStatusType

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    # The fleet location. If you don't specify this value, the response
    # contains the scaling policies of every location in the fleet.
    member location : ::String, "Location"

    define_shape_methods
  end

  class DescribeScalingPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of objects containing the scaling policies matching the
    # request.
    member scaling_policies : ::Array(AWS::GameLift::ScalingPolicy), "ScalingPolicies"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeScriptRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the Realtime script to retrieve properties
    # for. You can use either the script ID or ARN value.
    member script_id : ::String, "ScriptId", required: true

    define_shape_methods
  end

  class DescribeScriptResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A set of properties describing the requested script.
    member script : AWS::GameLift::Script, "Script"

    define_shape_methods
  end

  class DescribeVpcPeeringAuthorizationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeVpcPeeringAuthorizationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of objects that describe all valid VPC peering operations
    # for the current Amazon Web Services account.
    member vpc_peering_authorizations : ::Array(AWS::GameLift::VpcPeeringAuthorization), "VpcPeeringAuthorizations"

    define_shape_methods
  end

  class DescribeVpcPeeringConnectionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet. You can use either the fleet ID or
    # ARN value.
    member fleet_id : ::String, "FleetId"

    define_shape_methods
  end

  class DescribeVpcPeeringConnectionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of VPC peering connection records that match the request.
    member vpc_peering_connections : ::Array(AWS::GameLift::VpcPeeringConnection), "VpcPeeringConnections"

    define_shape_methods
  end

  # Player information for use when creating player sessions using a game
  # session placement request.
  class DesiredPlayerSession
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a player to associate with the player session.
    member player_id : ::String, "PlayerId"

    # Developer-defined information related to a player. Amazon GameLift
    # Servers does not use this data, so it can be formatted as needed for
    # use in the game.
    member player_data : ::String, "PlayerData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " player_id="
      io << "[REDACTED]"
      io << ", player_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Resource capacity settings. Fleet capacity is measured in Amazon EC2
  # instances. Pending and terminating counts are non-zero when the fleet
  # capacity is adjusting to a scaling event or if access to resources is
  # temporarily affected.
  class EC2InstanceCounts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Requested number of active instances. Amazon GameLift Servers takes
    # action as needed to maintain the desired number of instances. Capacity
    # is scaled up or down by changing the desired instances. A change in
    # the desired instances value can take up to 1 minute to be reflected
    # when viewing a fleet's capacity settings.
    member desired : ::Int32, "DESIRED"

    # The minimum instance count value allowed.
    member minimum : ::Int32, "MINIMUM"

    # The maximum instance count value allowed.
    member maximum : ::Int32, "MAXIMUM"

    # Number of instances that are starting but not yet active.
    member pending : ::Int32, "PENDING"

    # Actual number of instances that are ready to host game sessions.
    member active : ::Int32, "ACTIVE"

    # Number of active instances that are not currently hosting a game
    # session.
    member idle : ::Int32, "IDLE"

    # Number of instances that are no longer active but haven't yet been
    # terminated.
    member terminating : ::Int32, "TERMINATING"

    define_shape_methods
  end

  # The Amazon GameLift Servers service limits for an Amazon EC2 instance
  # type and current utilization. Amazon GameLift Servers allows Amazon Web
  # Services accounts a maximum number of instances, per instance type, per
  # Amazon Web Services Region or location, for use with Amazon GameLift
  # Servers. You can request a limit increase for your account by using the
  # **Service limits** page in the Amazon GameLift Servers console.
  class EC2InstanceLimit
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of an Amazon EC2 instance type. See [Amazon Elastic Compute
    # Cloud Instance Types](http://aws.amazon.com/ec2/instance-types/) for
    # detailed descriptions.
    member ec2_instance_type : (AWS::GameLift::EC2InstanceType | ::String), "EC2InstanceType", converter: AWS::GameLift::Converters::EC2InstanceType

    # The number of instances for the specified type and location that are
    # currently being used by the Amazon Web Services account.
    member current_instances : ::Int32, "CurrentInstances"

    # The number of instances that is allowed for the specified instance
    # type and location.
    member instance_limit : ::Int32, "InstanceLimit"

    # An Amazon Web Services Region code, such as `us-west-2`.
    member location : ::String, "Location"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::EC2InstanceType, EC2InstanceType,
    {T2Micro, "t2.micro", ""},
    {T2Small, "t2.small", ""},
    {T2Medium, "t2.medium", ""},
    {T2Large, "t2.large", ""},
    {C3Large, "c3.large", ""},
    {C3Xlarge, "c3.xlarge", ""},
    {C32xlarge, "c3.2xlarge", ""},
    {C34xlarge, "c3.4xlarge", ""},
    {C38xlarge, "c3.8xlarge", ""},
    {C4Large, "c4.large", ""},
    {C4Xlarge, "c4.xlarge", ""},
    {C42xlarge, "c4.2xlarge", ""},
    {C44xlarge, "c4.4xlarge", ""},
    {C48xlarge, "c4.8xlarge", ""},
    {C5Large, "c5.large", ""},
    {C5Xlarge, "c5.xlarge", ""},
    {C52xlarge, "c5.2xlarge", ""},
    {C54xlarge, "c5.4xlarge", ""},
    {C59xlarge, "c5.9xlarge", ""},
    {C512xlarge, "c5.12xlarge", ""},
    {C518xlarge, "c5.18xlarge", ""},
    {C524xlarge, "c5.24xlarge", ""},
    {C5aLarge, "c5a.large", ""},
    {C5aXlarge, "c5a.xlarge", ""},
    {C5a2xlarge, "c5a.2xlarge", ""},
    {C5a4xlarge, "c5a.4xlarge", ""},
    {C5a8xlarge, "c5a.8xlarge", ""},
    {C5a12xlarge, "c5a.12xlarge", ""},
    {C5a16xlarge, "c5a.16xlarge", ""},
    {C5a24xlarge, "c5a.24xlarge", ""},
    {R3Large, "r3.large", ""},
    {R3Xlarge, "r3.xlarge", ""},
    {R32xlarge, "r3.2xlarge", ""},
    {R34xlarge, "r3.4xlarge", ""},
    {R38xlarge, "r3.8xlarge", ""},
    {R4Large, "r4.large", ""},
    {R4Xlarge, "r4.xlarge", ""},
    {R42xlarge, "r4.2xlarge", ""},
    {R44xlarge, "r4.4xlarge", ""},
    {R48xlarge, "r4.8xlarge", ""},
    {R416xlarge, "r4.16xlarge", ""},
    {R5Large, "r5.large", ""},
    {R5Xlarge, "r5.xlarge", ""},
    {R52xlarge, "r5.2xlarge", ""},
    {R54xlarge, "r5.4xlarge", ""},
    {R58xlarge, "r5.8xlarge", ""},
    {R512xlarge, "r5.12xlarge", ""},
    {R516xlarge, "r5.16xlarge", ""},
    {R524xlarge, "r5.24xlarge", ""},
    {R5aLarge, "r5a.large", ""},
    {R5aXlarge, "r5a.xlarge", ""},
    {R5a2xlarge, "r5a.2xlarge", ""},
    {R5a4xlarge, "r5a.4xlarge", ""},
    {R5a8xlarge, "r5a.8xlarge", ""},
    {R5a12xlarge, "r5a.12xlarge", ""},
    {R5a16xlarge, "r5a.16xlarge", ""},
    {R5a24xlarge, "r5a.24xlarge", ""},
    {M3Medium, "m3.medium", ""},
    {M3Large, "m3.large", ""},
    {M3Xlarge, "m3.xlarge", ""},
    {M32xlarge, "m3.2xlarge", ""},
    {M4Large, "m4.large", ""},
    {M4Xlarge, "m4.xlarge", ""},
    {M42xlarge, "m4.2xlarge", ""},
    {M44xlarge, "m4.4xlarge", ""},
    {M410xlarge, "m4.10xlarge", ""},
    {M5Large, "m5.large", ""},
    {M5Xlarge, "m5.xlarge", ""},
    {M52xlarge, "m5.2xlarge", ""},
    {M54xlarge, "m5.4xlarge", ""},
    {M58xlarge, "m5.8xlarge", ""},
    {M512xlarge, "m5.12xlarge", ""},
    {M516xlarge, "m5.16xlarge", ""},
    {M524xlarge, "m5.24xlarge", ""},
    {M5aLarge, "m5a.large", ""},
    {M5aXlarge, "m5a.xlarge", ""},
    {M5a2xlarge, "m5a.2xlarge", ""},
    {M5a4xlarge, "m5a.4xlarge", ""},
    {M5a8xlarge, "m5a.8xlarge", ""},
    {M5a12xlarge, "m5a.12xlarge", ""},
    {M5a16xlarge, "m5a.16xlarge", ""},
    {M5a24xlarge, "m5a.24xlarge", ""},
    {C5dLarge, "c5d.large", ""},
    {C5dXlarge, "c5d.xlarge", ""},
    {C5d2xlarge, "c5d.2xlarge", ""},
    {C5d4xlarge, "c5d.4xlarge", ""},
    {C5d9xlarge, "c5d.9xlarge", ""},
    {C5d12xlarge, "c5d.12xlarge", ""},
    {C5d18xlarge, "c5d.18xlarge", ""},
    {C5d24xlarge, "c5d.24xlarge", ""},
    {C6aLarge, "c6a.large", ""},
    {C6aXlarge, "c6a.xlarge", ""},
    {C6a2xlarge, "c6a.2xlarge", ""},
    {C6a4xlarge, "c6a.4xlarge", ""},
    {C6a8xlarge, "c6a.8xlarge", ""},
    {C6a12xlarge, "c6a.12xlarge", ""},
    {C6a16xlarge, "c6a.16xlarge", ""},
    {C6a24xlarge, "c6a.24xlarge", ""},
    {C6iLarge, "c6i.large", ""},
    {C6iXlarge, "c6i.xlarge", ""},
    {C6i2xlarge, "c6i.2xlarge", ""},
    {C6i4xlarge, "c6i.4xlarge", ""},
    {C6i8xlarge, "c6i.8xlarge", ""},
    {C6i12xlarge, "c6i.12xlarge", ""},
    {C6i16xlarge, "c6i.16xlarge", ""},
    {C6i24xlarge, "c6i.24xlarge", ""},
    {R5dLarge, "r5d.large", ""},
    {R5dXlarge, "r5d.xlarge", ""},
    {R5d2xlarge, "r5d.2xlarge", ""},
    {R5d4xlarge, "r5d.4xlarge", ""},
    {R5d8xlarge, "r5d.8xlarge", ""},
    {R5d12xlarge, "r5d.12xlarge", ""},
    {R5d16xlarge, "r5d.16xlarge", ""},
    {R5d24xlarge, "r5d.24xlarge", ""},
    {M6gMedium, "m6g.medium", ""},
    {M6gLarge, "m6g.large", ""},
    {M6gXlarge, "m6g.xlarge", ""},
    {M6g2xlarge, "m6g.2xlarge", ""},
    {M6g4xlarge, "m6g.4xlarge", ""},
    {M6g8xlarge, "m6g.8xlarge", ""},
    {M6g12xlarge, "m6g.12xlarge", ""},
    {M6g16xlarge, "m6g.16xlarge", ""},
    {C6gMedium, "c6g.medium", ""},
    {C6gLarge, "c6g.large", ""},
    {C6gXlarge, "c6g.xlarge", ""},
    {C6g2xlarge, "c6g.2xlarge", ""},
    {C6g4xlarge, "c6g.4xlarge", ""},
    {C6g8xlarge, "c6g.8xlarge", ""},
    {C6g12xlarge, "c6g.12xlarge", ""},
    {C6g16xlarge, "c6g.16xlarge", ""},
    {R6gMedium, "r6g.medium", ""},
    {R6gLarge, "r6g.large", ""},
    {R6gXlarge, "r6g.xlarge", ""},
    {R6g2xlarge, "r6g.2xlarge", ""},
    {R6g4xlarge, "r6g.4xlarge", ""},
    {R6g8xlarge, "r6g.8xlarge", ""},
    {R6g12xlarge, "r6g.12xlarge", ""},
    {R6g16xlarge, "r6g.16xlarge", ""},
    {C6gnMedium, "c6gn.medium", ""},
    {C6gnLarge, "c6gn.large", ""},
    {C6gnXlarge, "c6gn.xlarge", ""},
    {C6gn2xlarge, "c6gn.2xlarge", ""},
    {C6gn4xlarge, "c6gn.4xlarge", ""},
    {C6gn8xlarge, "c6gn.8xlarge", ""},
    {C6gn12xlarge, "c6gn.12xlarge", ""},
    {C6gn16xlarge, "c6gn.16xlarge", ""},
    {C7gMedium, "c7g.medium", ""},
    {C7gLarge, "c7g.large", ""},
    {C7gXlarge, "c7g.xlarge", ""},
    {C7g2xlarge, "c7g.2xlarge", ""},
    {C7g4xlarge, "c7g.4xlarge", ""},
    {C7g8xlarge, "c7g.8xlarge", ""},
    {C7g12xlarge, "c7g.12xlarge", ""},
    {C7g16xlarge, "c7g.16xlarge", ""},
    {R7gMedium, "r7g.medium", ""},
    {R7gLarge, "r7g.large", ""},
    {R7gXlarge, "r7g.xlarge", ""},
    {R7g2xlarge, "r7g.2xlarge", ""},
    {R7g4xlarge, "r7g.4xlarge", ""},
    {R7g8xlarge, "r7g.8xlarge", ""},
    {R7g12xlarge, "r7g.12xlarge", ""},
    {R7g16xlarge, "r7g.16xlarge", ""},
    {M7gMedium, "m7g.medium", ""},
    {M7gLarge, "m7g.large", ""},
    {M7gXlarge, "m7g.xlarge", ""},
    {M7g2xlarge, "m7g.2xlarge", ""},
    {M7g4xlarge, "m7g.4xlarge", ""},
    {M7g8xlarge, "m7g.8xlarge", ""},
    {M7g12xlarge, "m7g.12xlarge", ""},
    {M7g16xlarge, "m7g.16xlarge", ""},
    {G5gXlarge, "g5g.xlarge", ""},
    {G5g2xlarge, "g5g.2xlarge", ""},
    {G5g4xlarge, "g5g.4xlarge", ""},
    {G5g8xlarge, "g5g.8xlarge", ""},
    {G5g16xlarge, "g5g.16xlarge", ""},
    {R6iLarge, "r6i.large", ""},
    {R6iXlarge, "r6i.xlarge", ""},
    {R6i2xlarge, "r6i.2xlarge", ""},
    {R6i4xlarge, "r6i.4xlarge", ""},
    {R6i8xlarge, "r6i.8xlarge", ""},
    {R6i12xlarge, "r6i.12xlarge", ""},
    {R6i16xlarge, "r6i.16xlarge", ""},
    {C6gdMedium, "c6gd.medium", ""},
    {C6gdLarge, "c6gd.large", ""},
    {C6gdXlarge, "c6gd.xlarge", ""},
    {C6gd2xlarge, "c6gd.2xlarge", ""},
    {C6gd4xlarge, "c6gd.4xlarge", ""},
    {C6gd8xlarge, "c6gd.8xlarge", ""},
    {C6gd12xlarge, "c6gd.12xlarge", ""},
    {C6gd16xlarge, "c6gd.16xlarge", ""},
    {C6inLarge, "c6in.large", ""},
    {C6inXlarge, "c6in.xlarge", ""},
    {C6in2xlarge, "c6in.2xlarge", ""},
    {C6in4xlarge, "c6in.4xlarge", ""},
    {C6in8xlarge, "c6in.8xlarge", ""},
    {C6in12xlarge, "c6in.12xlarge", ""},
    {C6in16xlarge, "c6in.16xlarge", ""},
    {C7aMedium, "c7a.medium", ""},
    {C7aLarge, "c7a.large", ""},
    {C7aXlarge, "c7a.xlarge", ""},
    {C7a2xlarge, "c7a.2xlarge", ""},
    {C7a4xlarge, "c7a.4xlarge", ""},
    {C7a8xlarge, "c7a.8xlarge", ""},
    {C7a12xlarge, "c7a.12xlarge", ""},
    {C7a16xlarge, "c7a.16xlarge", ""},
    {C7gdMedium, "c7gd.medium", ""},
    {C7gdLarge, "c7gd.large", ""},
    {C7gdXlarge, "c7gd.xlarge", ""},
    {C7gd2xlarge, "c7gd.2xlarge", ""},
    {C7gd4xlarge, "c7gd.4xlarge", ""},
    {C7gd8xlarge, "c7gd.8xlarge", ""},
    {C7gd12xlarge, "c7gd.12xlarge", ""},
    {C7gd16xlarge, "c7gd.16xlarge", ""},
    {C7gnMedium, "c7gn.medium", ""},
    {C7gnLarge, "c7gn.large", ""},
    {C7gnXlarge, "c7gn.xlarge", ""},
    {C7gn2xlarge, "c7gn.2xlarge", ""},
    {C7gn4xlarge, "c7gn.4xlarge", ""},
    {C7gn8xlarge, "c7gn.8xlarge", ""},
    {C7gn12xlarge, "c7gn.12xlarge", ""},
    {C7gn16xlarge, "c7gn.16xlarge", ""},
    {C7iLarge, "c7i.large", ""},
    {C7iXlarge, "c7i.xlarge", ""},
    {C7i2xlarge, "c7i.2xlarge", ""},
    {C7i4xlarge, "c7i.4xlarge", ""},
    {C7i8xlarge, "c7i.8xlarge", ""},
    {C7i12xlarge, "c7i.12xlarge", ""},
    {C7i16xlarge, "c7i.16xlarge", ""},
    {M6aLarge, "m6a.large", ""},
    {M6aXlarge, "m6a.xlarge", ""},
    {M6a2xlarge, "m6a.2xlarge", ""},
    {M6a4xlarge, "m6a.4xlarge", ""},
    {M6a8xlarge, "m6a.8xlarge", ""},
    {M6a12xlarge, "m6a.12xlarge", ""},
    {M6a16xlarge, "m6a.16xlarge", ""},
    {M6gdMedium, "m6gd.medium", ""},
    {M6gdLarge, "m6gd.large", ""},
    {M6gdXlarge, "m6gd.xlarge", ""},
    {M6gd2xlarge, "m6gd.2xlarge", ""},
    {M6gd4xlarge, "m6gd.4xlarge", ""},
    {M6gd8xlarge, "m6gd.8xlarge", ""},
    {M6gd12xlarge, "m6gd.12xlarge", ""},
    {M6gd16xlarge, "m6gd.16xlarge", ""},
    {M6iLarge, "m6i.large", ""},
    {M6iXlarge, "m6i.xlarge", ""},
    {M6i2xlarge, "m6i.2xlarge", ""},
    {M6i4xlarge, "m6i.4xlarge", ""},
    {M6i8xlarge, "m6i.8xlarge", ""},
    {M6i12xlarge, "m6i.12xlarge", ""},
    {M6i16xlarge, "m6i.16xlarge", ""},
    {M7aMedium, "m7a.medium", ""},
    {M7aLarge, "m7a.large", ""},
    {M7aXlarge, "m7a.xlarge", ""},
    {M7a2xlarge, "m7a.2xlarge", ""},
    {M7a4xlarge, "m7a.4xlarge", ""},
    {M7a8xlarge, "m7a.8xlarge", ""},
    {M7a12xlarge, "m7a.12xlarge", ""},
    {M7a16xlarge, "m7a.16xlarge", ""},
    {M7gdMedium, "m7gd.medium", ""},
    {M7gdLarge, "m7gd.large", ""},
    {M7gdXlarge, "m7gd.xlarge", ""},
    {M7gd2xlarge, "m7gd.2xlarge", ""},
    {M7gd4xlarge, "m7gd.4xlarge", ""},
    {M7gd8xlarge, "m7gd.8xlarge", ""},
    {M7gd12xlarge, "m7gd.12xlarge", ""},
    {M7gd16xlarge, "m7gd.16xlarge", ""},
    {M7iLarge, "m7i.large", ""},
    {M7iXlarge, "m7i.xlarge", ""},
    {M7i2xlarge, "m7i.2xlarge", ""},
    {M7i4xlarge, "m7i.4xlarge", ""},
    {M7i8xlarge, "m7i.8xlarge", ""},
    {M7i12xlarge, "m7i.12xlarge", ""},
    {M7i16xlarge, "m7i.16xlarge", ""},
    {R6gdMedium, "r6gd.medium", ""},
    {R6gdLarge, "r6gd.large", ""},
    {R6gdXlarge, "r6gd.xlarge", ""},
    {R6gd2xlarge, "r6gd.2xlarge", ""},
    {R6gd4xlarge, "r6gd.4xlarge", ""},
    {R6gd8xlarge, "r6gd.8xlarge", ""},
    {R6gd12xlarge, "r6gd.12xlarge", ""},
    {R6gd16xlarge, "r6gd.16xlarge", ""},
    {R7aMedium, "r7a.medium", ""},
    {R7aLarge, "r7a.large", ""},
    {R7aXlarge, "r7a.xlarge", ""},
    {R7a2xlarge, "r7a.2xlarge", ""},
    {R7a4xlarge, "r7a.4xlarge", ""},
    {R7a8xlarge, "r7a.8xlarge", ""},
    {R7a12xlarge, "r7a.12xlarge", ""},
    {R7a16xlarge, "r7a.16xlarge", ""},
    {R7gdMedium, "r7gd.medium", ""},
    {R7gdLarge, "r7gd.large", ""},
    {R7gdXlarge, "r7gd.xlarge", ""},
    {R7gd2xlarge, "r7gd.2xlarge", ""},
    {R7gd4xlarge, "r7gd.4xlarge", ""},
    {R7gd8xlarge, "r7gd.8xlarge", ""},
    {R7gd12xlarge, "r7gd.12xlarge", ""},
    {R7gd16xlarge, "r7gd.16xlarge", ""},
    {R7iLarge, "r7i.large", ""},
    {R7iXlarge, "r7i.xlarge", ""},
    {R7i2xlarge, "r7i.2xlarge", ""},
    {R7i4xlarge, "r7i.4xlarge", ""},
    {R7i8xlarge, "r7i.8xlarge", ""},
    {R7i12xlarge, "r7i.12xlarge", ""},
    {R7i16xlarge, "r7i.16xlarge", ""},
    {R7i24xlarge, "r7i.24xlarge", ""},
    {R7i48xlarge, "r7i.48xlarge", ""},
    {C5adLarge, "c5ad.large", ""},
    {C5adXlarge, "c5ad.xlarge", ""},
    {C5ad2xlarge, "c5ad.2xlarge", ""},
    {C5ad4xlarge, "c5ad.4xlarge", ""},
    {C5ad8xlarge, "c5ad.8xlarge", ""},
    {C5ad12xlarge, "c5ad.12xlarge", ""},
    {C5ad16xlarge, "c5ad.16xlarge", ""},
    {C5ad24xlarge, "c5ad.24xlarge", ""},
    {C5nLarge, "c5n.large", ""},
    {C5nXlarge, "c5n.xlarge", ""},
    {C5n2xlarge, "c5n.2xlarge", ""},
    {C5n4xlarge, "c5n.4xlarge", ""},
    {C5n9xlarge, "c5n.9xlarge", ""},
    {C5n18xlarge, "c5n.18xlarge", ""},
    {R5adLarge, "r5ad.large", ""},
    {R5adXlarge, "r5ad.xlarge", ""},
    {R5ad2xlarge, "r5ad.2xlarge", ""},
    {R5ad4xlarge, "r5ad.4xlarge", ""},
    {R5ad8xlarge, "r5ad.8xlarge", ""},
    {R5ad12xlarge, "r5ad.12xlarge", ""},
    {R5ad16xlarge, "r5ad.16xlarge", ""},
    {R5ad24xlarge, "r5ad.24xlarge", ""},
    {C6idLarge, "c6id.large", ""},
    {C6idXlarge, "c6id.xlarge", ""},
    {C6id2xlarge, "c6id.2xlarge", ""},
    {C6id4xlarge, "c6id.4xlarge", ""},
    {C6id8xlarge, "c6id.8xlarge", ""},
    {C6id12xlarge, "c6id.12xlarge", ""},
    {C6id16xlarge, "c6id.16xlarge", ""},
    {C6id24xlarge, "c6id.24xlarge", ""},
    {C6id32xlarge, "c6id.32xlarge", ""},
    {C8gMedium, "c8g.medium", ""},
    {C8gLarge, "c8g.large", ""},
    {C8gXlarge, "c8g.xlarge", ""},
    {C8g2xlarge, "c8g.2xlarge", ""},
    {C8g4xlarge, "c8g.4xlarge", ""},
    {C8g8xlarge, "c8g.8xlarge", ""},
    {C8g12xlarge, "c8g.12xlarge", ""},
    {C8g16xlarge, "c8g.16xlarge", ""},
    {C8g24xlarge, "c8g.24xlarge", ""},
    {C8g48xlarge, "c8g.48xlarge", ""},
    {M5adLarge, "m5ad.large", ""},
    {M5adXlarge, "m5ad.xlarge", ""},
    {M5ad2xlarge, "m5ad.2xlarge", ""},
    {M5ad4xlarge, "m5ad.4xlarge", ""},
    {M5ad8xlarge, "m5ad.8xlarge", ""},
    {M5ad12xlarge, "m5ad.12xlarge", ""},
    {M5ad16xlarge, "m5ad.16xlarge", ""},
    {M5ad24xlarge, "m5ad.24xlarge", ""},
    {M5dLarge, "m5d.large", ""},
    {M5dXlarge, "m5d.xlarge", ""},
    {M5d2xlarge, "m5d.2xlarge", ""},
    {M5d4xlarge, "m5d.4xlarge", ""},
    {M5d8xlarge, "m5d.8xlarge", ""},
    {M5d12xlarge, "m5d.12xlarge", ""},
    {M5d16xlarge, "m5d.16xlarge", ""},
    {M5d24xlarge, "m5d.24xlarge", ""},
    {M5dnLarge, "m5dn.large", ""},
    {M5dnXlarge, "m5dn.xlarge", ""},
    {M5dn2xlarge, "m5dn.2xlarge", ""},
    {M5dn4xlarge, "m5dn.4xlarge", ""},
    {M5dn8xlarge, "m5dn.8xlarge", ""},
    {M5dn12xlarge, "m5dn.12xlarge", ""},
    {M5dn16xlarge, "m5dn.16xlarge", ""},
    {M5dn24xlarge, "m5dn.24xlarge", ""},
    {M5nLarge, "m5n.large", ""},
    {M5nXlarge, "m5n.xlarge", ""},
    {M5n2xlarge, "m5n.2xlarge", ""},
    {M5n4xlarge, "m5n.4xlarge", ""},
    {M5n8xlarge, "m5n.8xlarge", ""},
    {M5n12xlarge, "m5n.12xlarge", ""},
    {M5n16xlarge, "m5n.16xlarge", ""},
    {M5n24xlarge, "m5n.24xlarge", ""},
    {M6idLarge, "m6id.large", ""},
    {M6idXlarge, "m6id.xlarge", ""},
    {M6id2xlarge, "m6id.2xlarge", ""},
    {M6id4xlarge, "m6id.4xlarge", ""},
    {M6id8xlarge, "m6id.8xlarge", ""},
    {M6id12xlarge, "m6id.12xlarge", ""},
    {M6id16xlarge, "m6id.16xlarge", ""},
    {M6id24xlarge, "m6id.24xlarge", ""},
    {M6id32xlarge, "m6id.32xlarge", ""},
    {M6idnLarge, "m6idn.large", ""},
    {M6idnXlarge, "m6idn.xlarge", ""},
    {M6idn2xlarge, "m6idn.2xlarge", ""},
    {M6idn4xlarge, "m6idn.4xlarge", ""},
    {M6idn8xlarge, "m6idn.8xlarge", ""},
    {M6idn12xlarge, "m6idn.12xlarge", ""},
    {M6idn16xlarge, "m6idn.16xlarge", ""},
    {M6idn24xlarge, "m6idn.24xlarge", ""},
    {M6idn32xlarge, "m6idn.32xlarge", ""},
    {M6inLarge, "m6in.large", ""},
    {M6inXlarge, "m6in.xlarge", ""},
    {M6in2xlarge, "m6in.2xlarge", ""},
    {M6in4xlarge, "m6in.4xlarge", ""},
    {M6in8xlarge, "m6in.8xlarge", ""},
    {M6in12xlarge, "m6in.12xlarge", ""},
    {M6in16xlarge, "m6in.16xlarge", ""},
    {M6in24xlarge, "m6in.24xlarge", ""},
    {M6in32xlarge, "m6in.32xlarge", ""},
    {M8gMedium, "m8g.medium", ""},
    {M8gLarge, "m8g.large", ""},
    {M8gXlarge, "m8g.xlarge", ""},
    {M8g2xlarge, "m8g.2xlarge", ""},
    {M8g4xlarge, "m8g.4xlarge", ""},
    {M8g8xlarge, "m8g.8xlarge", ""},
    {M8g12xlarge, "m8g.12xlarge", ""},
    {M8g16xlarge, "m8g.16xlarge", ""},
    {M8g24xlarge, "m8g.24xlarge", ""},
    {M8g48xlarge, "m8g.48xlarge", ""},
    {R5dnLarge, "r5dn.large", ""},
    {R5dnXlarge, "r5dn.xlarge", ""},
    {R5dn2xlarge, "r5dn.2xlarge", ""},
    {R5dn4xlarge, "r5dn.4xlarge", ""},
    {R5dn8xlarge, "r5dn.8xlarge", ""},
    {R5dn12xlarge, "r5dn.12xlarge", ""},
    {R5dn16xlarge, "r5dn.16xlarge", ""},
    {R5dn24xlarge, "r5dn.24xlarge", ""},
    {R5nLarge, "r5n.large", ""},
    {R5nXlarge, "r5n.xlarge", ""},
    {R5n2xlarge, "r5n.2xlarge", ""},
    {R5n4xlarge, "r5n.4xlarge", ""},
    {R5n8xlarge, "r5n.8xlarge", ""},
    {R5n12xlarge, "r5n.12xlarge", ""},
    {R5n16xlarge, "r5n.16xlarge", ""},
    {R5n24xlarge, "r5n.24xlarge", ""},
    {R6aLarge, "r6a.large", ""},
    {R6aXlarge, "r6a.xlarge", ""},
    {R6a2xlarge, "r6a.2xlarge", ""},
    {R6a4xlarge, "r6a.4xlarge", ""},
    {R6a8xlarge, "r6a.8xlarge", ""},
    {R6a12xlarge, "r6a.12xlarge", ""},
    {R6a16xlarge, "r6a.16xlarge", ""},
    {R6a24xlarge, "r6a.24xlarge", ""},
    {R6a32xlarge, "r6a.32xlarge", ""},
    {R6a48xlarge, "r6a.48xlarge", ""},
    {R6idLarge, "r6id.large", ""},
    {R6idXlarge, "r6id.xlarge", ""},
    {R6id2xlarge, "r6id.2xlarge", ""},
    {R6id4xlarge, "r6id.4xlarge", ""},
    {R6id8xlarge, "r6id.8xlarge", ""},
    {R6id12xlarge, "r6id.12xlarge", ""},
    {R6id16xlarge, "r6id.16xlarge", ""},
    {R6id24xlarge, "r6id.24xlarge", ""},
    {R6id32xlarge, "r6id.32xlarge", ""},
    {R6idnLarge, "r6idn.large", ""},
    {R6idnXlarge, "r6idn.xlarge", ""},
    {R6idn2xlarge, "r6idn.2xlarge", ""},
    {R6idn4xlarge, "r6idn.4xlarge", ""},
    {R6idn8xlarge, "r6idn.8xlarge", ""},
    {R6idn12xlarge, "r6idn.12xlarge", ""},
    {R6idn16xlarge, "r6idn.16xlarge", ""},
    {R6idn24xlarge, "r6idn.24xlarge", ""},
    {R6idn32xlarge, "r6idn.32xlarge", ""},
    {R6inLarge, "r6in.large", ""},
    {R6inXlarge, "r6in.xlarge", ""},
    {R6in2xlarge, "r6in.2xlarge", ""},
    {R6in4xlarge, "r6in.4xlarge", ""},
    {R6in8xlarge, "r6in.8xlarge", ""},
    {R6in12xlarge, "r6in.12xlarge", ""},
    {R6in16xlarge, "r6in.16xlarge", ""},
    {R6in24xlarge, "r6in.24xlarge", ""},
    {R6in32xlarge, "r6in.32xlarge", ""},
    {R8gMedium, "r8g.medium", ""},
    {R8gLarge, "r8g.large", ""},
    {R8gXlarge, "r8g.xlarge", ""},
    {R8g2xlarge, "r8g.2xlarge", ""},
    {R8g4xlarge, "r8g.4xlarge", ""},
    {R8g8xlarge, "r8g.8xlarge", ""},
    {R8g12xlarge, "r8g.12xlarge", ""},
    {R8g16xlarge, "r8g.16xlarge", ""},
    {R8g24xlarge, "r8g.24xlarge", ""},
    {R8g48xlarge, "r8g.48xlarge", ""},
    {M416xlarge, "m4.16xlarge", ""},
    {C6a32xlarge, "c6a.32xlarge", ""},
    {C6a48xlarge, "c6a.48xlarge", ""},
    {C6i32xlarge, "c6i.32xlarge", ""},
    {R6i24xlarge, "r6i.24xlarge", ""},
    {R6i32xlarge, "r6i.32xlarge", ""},
    {C6in24xlarge, "c6in.24xlarge", ""},
    {C6in32xlarge, "c6in.32xlarge", ""},
    {C7a24xlarge, "c7a.24xlarge", ""},
    {C7a32xlarge, "c7a.32xlarge", ""},
    {C7a48xlarge, "c7a.48xlarge", ""},
    {C7i24xlarge, "c7i.24xlarge", ""},
    {C7i48xlarge, "c7i.48xlarge", ""},
    {M6a24xlarge, "m6a.24xlarge", ""},
    {M6a32xlarge, "m6a.32xlarge", ""},
    {M6a48xlarge, "m6a.48xlarge", ""},
    {M6i24xlarge, "m6i.24xlarge", ""},
    {M6i32xlarge, "m6i.32xlarge", ""},
    {M7a24xlarge, "m7a.24xlarge", ""},
    {M7a32xlarge, "m7a.32xlarge", ""},
    {M7a48xlarge, "m7a.48xlarge", ""},
    {M7i24xlarge, "m7i.24xlarge", ""},
    {M7i48xlarge, "m7i.48xlarge", ""},
    {R7a24xlarge, "r7a.24xlarge", ""},
    {R7a32xlarge, "r7a.32xlarge", ""},
    {R7a48xlarge, "r7a.48xlarge", ""},
    {C8aMedium, "c8a.medium", ""},
    {C8aLarge, "c8a.large", ""},
    {C8aXlarge, "c8a.xlarge", ""},
    {C8a2xlarge, "c8a.2xlarge", ""},
    {C8a4xlarge, "c8a.4xlarge", ""},
    {C8a8xlarge, "c8a.8xlarge", ""},
    {C8iLarge, "c8i.large", ""},
    {C8iXlarge, "c8i.xlarge", ""},
    {C8i2xlarge, "c8i.2xlarge", ""},
    {C8i4xlarge, "c8i.4xlarge", ""},
    {C8i8xlarge, "c8i.8xlarge", ""},
    {C9gMedium, "c9g.medium", ""},
    {C9gLarge, "c9g.large", ""},
    {C9gXlarge, "c9g.xlarge", ""},
    {C9g2xlarge, "c9g.2xlarge", ""},
    {C9g4xlarge, "c9g.4xlarge", ""},
    {C9g8xlarge, "c9g.8xlarge", ""},
    {M8aMedium, "m8a.medium", ""},
    {M8aLarge, "m8a.large", ""},
    {M8aXlarge, "m8a.xlarge", ""},
    {M8a2xlarge, "m8a.2xlarge", ""},
    {M8a4xlarge, "m8a.4xlarge", ""},
    {M8a8xlarge, "m8a.8xlarge", ""},
    {M8iLarge, "m8i.large", ""},
    {M8iXlarge, "m8i.xlarge", ""},
    {M8i2xlarge, "m8i.2xlarge", ""},
    {M8i4xlarge, "m8i.4xlarge", ""},
    {M8i8xlarge, "m8i.8xlarge", ""},
    {M9gMedium, "m9g.medium", ""},
    {M9gLarge, "m9g.large", ""},
    {M9gXlarge, "m9g.xlarge", ""},
    {M9g2xlarge, "m9g.2xlarge", ""},
    {M9g4xlarge, "m9g.4xlarge", ""},
    {M9g8xlarge, "m9g.8xlarge", ""},
  )

  # Log entry describing an event that involves Amazon GameLift Servers
  # resources (such as a fleet). In addition to tracking activity, event
  # codes and messages can provide additional information for
  # troubleshooting and debugging problems.
  class Event
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a fleet event.
    member event_id : ::String, "EventId"

    # A unique identifier for an event resource, such as a fleet ID.
    member resource_id : ::String, "ResourceId"

    # The type of event being logged.
    #
    # **Fleet state transition events:**
    #
    # - FLEET_CREATED -- A fleet resource was successfully created with a
    #   status of `NEW`. Event messaging includes the fleet ID.
    # - FLEET_STATE_DOWNLOADING -- Fleet status changed from `NEW` to
    #   `DOWNLOADING`. Amazon GameLift Servers is downloading the compressed
    #   build and running install scripts.
    # - FLEET_STATE_VALIDATING -- Fleet status changed from `DOWNLOADING` to
    #   `VALIDATING`. Amazon GameLift Servers has successfully installed
    #   build and is now validating the build files.
    # - FLEET_STATE_BUILDING -- Fleet status changed from `VALIDATING` to
    #   `BUILDING`. Amazon GameLift Servers has successfully verified the
    #   build files and is now launching a fleet instance.
    # - FLEET_STATE_ACTIVATING -- Fleet status changed from `BUILDING` to
    #   `ACTIVATING`. Amazon GameLift Servers is launching a game server
    #   process on the fleet instance and is testing its connectivity with
    #   the Amazon GameLift Servers service.
    # - FLEET_STATE_ACTIVE -- The fleet's status changed from `ACTIVATING`
    #   to `ACTIVE`. The fleet is now ready to host game sessions.
    # - FLEET_STATE_ERROR -- The Fleet's status changed to `ERROR`. Describe
    #   the fleet event message for more details.
    #
    # **Fleet creation events (ordered by fleet creation activity):**
    #
    # - FLEET_BINARY_DOWNLOAD_FAILED -- The build failed to download to the
    #   fleet instance.
    # - FLEET_CREATION_EXTRACTING_BUILD -- The game server build was
    #   successfully downloaded to an instance, and Amazon GameLift Servers
    #   is now extracting the build files from the uploaded build. Failure
    #   at this stage prevents a fleet from moving to ACTIVE status. Logs
    #   for this stage display a list of the files that are extracted and
    #   saved on the instance. Access the logs by using the URL in
    #   *PreSignedLogUrl*.
    # - FLEET_CREATION_RUNNING_INSTALLER -- The game server build files were
    #   successfully extracted, and Amazon GameLift Servers is now running
    #   the build's install script (if one is included). Failure in this
    #   stage prevents a fleet from moving to ACTIVE status. Logs for this
    #   stage list the installation steps and whether or not the install
    #   completed successfully. Access the logs by using the URL in
    #   *PreSignedLogUrl*.
    # - FLEET_CREATION_COMPLETED_INSTALLER -- The game server build files
    #   were successfully installed and validation of the installation will
    #   begin soon.
    # - FLEET_CREATION_FAILED_INSTALLER -- The installer failed while
    #   attempting to install the build files. This event indicates that the
    #   failure occurred before Amazon GameLift Servers could start
    #   validation.
    # - FLEET_CREATION_VALIDATING_RUNTIME_CONFIG -- The build process was
    #   successful, and GameLift is now verifying that the game server
    #   launch paths, which are specified in the fleet's runtime
    #   configuration, exist. If any listed launch path exists, Amazon
    #   GameLift Servers tries to launch a game server process and waits for
    #   the process to report ready. Failures in this stage prevent a fleet
    #   from moving to `ACTIVE` status. Logs for this stage list the launch
    #   paths in the runtime configuration and indicate whether each is
    #   found. Access the logs by using the URL in *PreSignedLogUrl*.
    # - FLEET_VALIDATION_LAUNCH_PATH_NOT_FOUND -- Validation of the runtime
    #   configuration failed because the executable specified in a launch
    #   path does not exist on the instance.
    # - FLEET_VALIDATION_EXECUTABLE_RUNTIME_FAILURE -- Validation of the
    #   runtime configuration failed because the executable specified in a
    #   launch path failed to run on the fleet instance.
    # - FLEET_VALIDATION_TIMED_OUT -- Validation of the fleet at the end of
    #   creation timed out. Try fleet creation again.
    # - FLEET_ACTIVATION_FAILED -- The fleet failed to successfully complete
    #   one of the steps in the fleet activation process. This event code
    #   indicates that the game build was successfully downloaded to a fleet
    #   instance, built, and validated, but was not able to start a server
    #   process. For more information, see [Debug Fleet Creation
    #   Issues](https://docs.aws.amazon.com/gamelift/latest/developerguide/fleets-creating-debug.html#fleets-creating-debug-creation).
    # - FLEET_ACTIVATION_FAILED_NO_INSTANCES -- Fleet creation was not able
    #   to obtain any instances based on the input fleet attributes. Try
    #   again at a different time or choose a different combination of fleet
    #   attributes such as fleet type, instance type, etc.
    # - FLEET_INITIALIZATION_FAILED -- A generic exception occurred during
    #   fleet creation. Describe the fleet event message for more details.
    #
    # **VPC peering events:**
    #
    # - FLEET_VPC_PEERING_SUCCEEDED -- A VPC peering connection has been
    #   established between the VPC for an Amazon GameLift Servers fleet and
    #   a VPC in your Amazon Web Services account.
    # - FLEET_VPC_PEERING_FAILED -- A requested VPC peering connection has
    #   failed. Event details and status information provide additional
    #   detail. A common reason for peering failure is that the two VPCs
    #   have overlapping CIDR blocks of IPv4 addresses. To resolve this,
    #   change the CIDR block for the VPC in your Amazon Web Services
    #   account. For more information on VPC peering failures, see
    #   [https://docs.aws.amazon.com/AmazonVPC/latest/PeeringGuide/invalid-peering-configurations.html](https://docs.aws.amazon.com/AmazonVPC/latest/PeeringGuide/invalid-peering-configurations.html)
    # - FLEET_VPC_PEERING_DELETED -- A VPC peering connection has been
    #   successfully deleted.
    #
    # **Spot instance events:**
    #
    # - INSTANCE_INTERRUPTED -- A spot instance was interrupted by EC2 with
    #   a two-minute notification.
    # - INSTANCE_RECYCLED -- A spot instance was determined to have a high
    #   risk of interruption and is scheduled to be recycled once it has no
    #   active game sessions.
    #
    # **Server process events:**
    #
    # - SERVER_PROCESS_INVALID_PATH -- The game server executable or script
    #   could not be found based on the Fleet runtime configuration. Check
    #   that the launch path is correct based on the operating system of the
    #   Fleet.
    # - SERVER_PROCESS_SDK_INITIALIZATION_TIMEOUT -- The server process did
    #   not call `InitSDK()` within the time expected (5 minutes). Check
    #   your game session log to see why `InitSDK()` was not called in time.
    #   This event is not emitted for managed container fleets and Anywhere
    #   fleets unless they're deployed with the Amazon GameLift Servers
    #   Agent.
    # - SERVER_PROCESS_PROCESS_READY_TIMEOUT -- The server process did not
    #   call `ProcessReady()` within the time expected (5 minutes) after
    #   calling `InitSDK()`. Check your game session log to see why
    #   `ProcessReady()` was not called in time.
    # - SERVER_PROCESS_CRASHED -- The server process exited without calling
    #   `ProcessEnding()`. Check your game session log to see why
    #   `ProcessEnding()` was not called.
    # - SERVER_PROCESS_TERMINATED_UNHEALTHY -- The server process did not
    #   report a valid health check for too long and was therefore
    #   terminated by GameLift. Check your game session log to see if the
    #   thread became stuck processing a synchronous task for too long.
    # - SERVER_PROCESS_FORCE_TERMINATED -- The server process did not exit
    #   cleanly within the time expected after `OnProcessTerminate()` was
    #   sent. Check your game session log to see why termination took longer
    #   than expected.
    # - SERVER_PROCESS_PROCESS_EXIT_TIMEOUT -- The server process did not
    #   exit cleanly within the time expected (30 seconds) after calling
    #   `ProcessEnding()`. Check your game session log to see why
    #   termination took longer than expected.
    #
    # **Game session events:**
    #
    # - GAME_SESSION_ACTIVATION_TIMEOUT -- GameSession failed to activate
    #   within the expected time. Check your game session log to see why
    #   `ActivateGameSession()` took longer to complete than expected.
    #
    # **Other fleet events:**
    #
    # - FLEET_SCALING_EVENT -- A change was made to the fleet's capacity
    #   settings (desired instances, minimum/maximum scaling limits). Event
    #   messaging includes the new capacity settings.
    # - FLEET_NEW_GAME_SESSION_PROTECTION_POLICY_UPDATED -- A change was
    #   made to the fleet's game session protection policy setting. Event
    #   messaging includes both the old and new policy setting.
    # - FLEET_DELETED -- A request to delete a fleet was initiated.
    # - FLEET_EXPIRED -- The fleet has been expired. The fleet is scaled
    #   down to zero instances and can no longer host game sessions.
    # - GENERIC_EVENT -- An unspecified event has occurred.
    member event_code : (AWS::GameLift::EventCode | ::String), "EventCode", converter: AWS::GameLift::Converters::EventCode

    # Additional information related to the event.
    member message : ::String, "Message"

    # Time stamp indicating when this event occurred. Format is a number
    # expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member event_time : ::Time, "EventTime", converter: AWS::JSON::EpochSecondsConverter

    # Location of stored logs with additional detail that is related to the
    # event. This is useful for debugging issues. The URL is valid for 15
    # minutes. You can also access fleet creation logs through the Amazon
    # GameLift Servers console.
    member pre_signed_log_url : ::String, "PreSignedLogUrl"

    # The number of times that this event occurred.
    member count : ::Int64, "Count"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_id="
      io << "[REDACTED]"
      io << ", resource_id="
      io << "[REDACTED]"
      io << ", event_code="
      io << "[REDACTED]"
      io << ", message="
      io << "[REDACTED]"
      io << ", event_time="
      io << "[REDACTED]"
      io << ", pre_signed_log_url="
      io << "[REDACTED]"
      io << ", count="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::EventCode, EventCode,
    {GenericEvent, "GENERIC_EVENT", ""},
    {FleetCreated, "FLEET_CREATED", ""},
    {FleetDeleted, "FLEET_DELETED", ""},
    {FleetExpired, "FLEET_EXPIRED", ""},
    {FleetScalingEvent, "FLEET_SCALING_EVENT", ""},
    {FleetStateDownloading, "FLEET_STATE_DOWNLOADING", ""},
    {FleetStateValidating, "FLEET_STATE_VALIDATING", ""},
    {FleetStateBuilding, "FLEET_STATE_BUILDING", ""},
    {FleetStateActivating, "FLEET_STATE_ACTIVATING", ""},
    {FleetStateActive, "FLEET_STATE_ACTIVE", ""},
    {FleetStateError, "FLEET_STATE_ERROR", ""},
    {FleetStatePending, "FLEET_STATE_PENDING", ""},
    {FleetStateCreating, "FLEET_STATE_CREATING", ""},
    {FleetStateCreated, "FLEET_STATE_CREATED", ""},
    {FleetStateUpdating, "FLEET_STATE_UPDATING", ""},
    {FleetInitializationFailed, "FLEET_INITIALIZATION_FAILED", ""},
    {FleetBinaryDownloadFailed, "FLEET_BINARY_DOWNLOAD_FAILED", ""},
    {FleetValidationLaunchPathNotFound, "FLEET_VALIDATION_LAUNCH_PATH_NOT_FOUND", ""},
    {FleetValidationExecutableRuntimeFailure, "FLEET_VALIDATION_EXECUTABLE_RUNTIME_FAILURE", ""},
    {FleetValidationTimedOut, "FLEET_VALIDATION_TIMED_OUT", ""},
    {FleetActivationFailed, "FLEET_ACTIVATION_FAILED", ""},
    {FleetActivationFailedNoInstances, "FLEET_ACTIVATION_FAILED_NO_INSTANCES", ""},
    {FleetNewGameSessionProtectionPolicyUpdated, "FLEET_NEW_GAME_SESSION_PROTECTION_POLICY_UPDATED", ""},
    {ServerProcessInvalidPath, "SERVER_PROCESS_INVALID_PATH", ""},
    {ServerProcessSdkInitializationTimeout, "SERVER_PROCESS_SDK_INITIALIZATION_TIMEOUT", ""},
    {ServerProcessProcessReadyTimeout, "SERVER_PROCESS_PROCESS_READY_TIMEOUT", ""},
    {ServerProcessCrashed, "SERVER_PROCESS_CRASHED", ""},
    {ServerProcessTerminatedUnhealthy, "SERVER_PROCESS_TERMINATED_UNHEALTHY", ""},
    {ServerProcessForceTerminated, "SERVER_PROCESS_FORCE_TERMINATED", ""},
    {ServerProcessProcessExitTimeout, "SERVER_PROCESS_PROCESS_EXIT_TIMEOUT", ""},
    {ServerProcessSdkInitializationFailed, "SERVER_PROCESS_SDK_INITIALIZATION_FAILED", ""},
    {ServerProcessMisconfiguredContainerPort, "SERVER_PROCESS_MISCONFIGURED_CONTAINER_PORT", ""},
    {GameSessionActivationTimeout, "GAME_SESSION_ACTIVATION_TIMEOUT", ""},
    {FleetCreationExtractingBuild, "FLEET_CREATION_EXTRACTING_BUILD", ""},
    {FleetCreationRunningInstaller, "FLEET_CREATION_RUNNING_INSTALLER", ""},
    {FleetCreationValidatingRuntimeConfig, "FLEET_CREATION_VALIDATING_RUNTIME_CONFIG", ""},
    {FleetVpcPeeringSucceeded, "FLEET_VPC_PEERING_SUCCEEDED", ""},
    {FleetVpcPeeringFailed, "FLEET_VPC_PEERING_FAILED", ""},
    {FleetVpcPeeringDeleted, "FLEET_VPC_PEERING_DELETED", ""},
    {InstanceInterrupted, "INSTANCE_INTERRUPTED", ""},
    {InstanceRecycled, "INSTANCE_RECYCLED", ""},
    {InstanceReplacedUnhealthy, "INSTANCE_REPLACED_UNHEALTHY", ""},
    {FleetCreationCompletedInstaller, "FLEET_CREATION_COMPLETED_INSTALLER", ""},
    {FleetCreationFailedInstaller, "FLEET_CREATION_FAILED_INSTALLER", ""},
    {ComputeLogUploadFailed, "COMPUTE_LOG_UPLOAD_FAILED", ""},
    {GameServerContainerGroupCrashed, "GAME_SERVER_CONTAINER_GROUP_CRASHED", ""},
    {PerInstanceContainerGroupCrashed, "PER_INSTANCE_CONTAINER_GROUP_CRASHED", ""},
    {GameServerContainerGroupReplacedUnhealthy, "GAME_SERVER_CONTAINER_GROUP_REPLACED_UNHEALTHY", ""},
    {LocationStatePending, "LOCATION_STATE_PENDING", ""},
    {LocationStateCreating, "LOCATION_STATE_CREATING", ""},
    {LocationStateCreated, "LOCATION_STATE_CREATED", ""},
    {LocationStateActivating, "LOCATION_STATE_ACTIVATING", ""},
    {LocationStateActive, "LOCATION_STATE_ACTIVE", ""},
    {LocationStateUpdating, "LOCATION_STATE_UPDATING", ""},
    {LocationStateError, "LOCATION_STATE_ERROR", ""},
    {LocationStateDeleting, "LOCATION_STATE_DELETING", ""},
    {LocationStateDeleted, "LOCATION_STATE_DELETED", ""},
  )

  # A list of fleet locations where a game session queue can place new game
  # sessions. You can use a filter to temporarily exclude specific locations
  # from receiving placements. For queues that have multi-location fleets,
  # you can use a filter configuration to allow placement with some, but not
  # all, of a fleet's locations.
  class FilterConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of locations to allow game session placement in, in the form of
    # Amazon Web Services Region codes such as `us-west-2`.
    member allowed_locations : ::Array(::String), "AllowedLocations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::FilterInstanceStatus, FilterInstanceStatus,
    {Active, "ACTIVE", ""},
    {Draining, "DRAINING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::FleetAction, FleetAction,
    {AutoScaling, "AUTO_SCALING", ""},
  )

  # Describes an Amazon GameLift Servers fleet of game hosting resources.
  # Attributes differ based on the fleet's compute type, as follows:
  #
  # - EC2 fleet attributes identify a `Build` resource (for fleets with
  #   customer game server builds) or a `Script` resource (for Amazon
  #   GameLift Servers Realtime fleets).
  # - Amazon GameLift Servers Anywhere fleets have an abbreviated set of
  #   attributes, because most fleet configurations are set directly on the
  #   fleet's computes. Attributes include fleet identifiers and descriptive
  #   properties, creation/termination time, and fleet status.
  #
  # **Returned by:**
  # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeFleetAttributes](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeFleetAttributes)
  class FleetAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    # In a GameLift fleet ARN, the resource ID matches the `FleetId` value.
    member fleet_arn : ::String, "FleetArn"

    # Indicates whether the fleet uses On-Demand or Spot instances. For more
    # information, see [On-Demand versus Spot
    # Instances](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-ec2-instances.html#gamelift-ec2-instances-spot).
    # This fleet property can't be changed after the fleet is created.
    member fleet_type : (AWS::GameLift::FleetType | ::String), "FleetType", converter: AWS::GameLift::Converters::FleetType

    # The Amazon EC2 instance type that the fleet uses. Instance type
    # determines the computing resources of each instance in the fleet,
    # including CPU, memory, storage, and networking capacity. See [Amazon
    # Elastic Compute Cloud Instance
    # Types](http://aws.amazon.com/ec2/instance-types/) for detailed
    # descriptions. This attribute is used with fleets where `ComputeType`
    # is `EC2`.
    member instance_type : (AWS::GameLift::EC2InstanceType | ::String), "InstanceType", converter: AWS::GameLift::Converters::EC2InstanceType

    # A human-readable description of the fleet.
    member description : ::String, "Description"

    # A descriptive label that is associated with a fleet. Fleet names do
    # not need to be unique.
    member name : ::String, "Name"

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp indicating when this data object was terminated. Format
    # is a number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member termination_time : ::Time, "TerminationTime", converter: AWS::JSON::EpochSecondsConverter

    # Current status of the fleet. Possible fleet statuses include the
    # following:
    #
    # - NEW -- A new fleet resource has been defined and Amazon GameLift
    #   Servers has started creating the fleet. Desired instances is set to
    #   1.
    # - DOWNLOADING/VALIDATING/BUILDING -- Amazon GameLift Servers is
    #   downloading the game server build, running install scripts, and then
    #   validating the build files. When complete, Amazon GameLift Servers
    #   launches a fleet instance.
    # - ACTIVATING -- Amazon GameLift Servers is launching a game server
    #   process and testing its connectivity with the Amazon GameLift
    #   Servers service.
    # - ACTIVE -- The fleet is now ready to host game sessions.
    # - ERROR -- An error occurred when downloading, validating, building,
    #   or activating the fleet.
    # - EXPIRED -- The fleet has been expired. The fleet is scaled down to
    #   zero instances and cannot host new game sessions.
    # - DELETING -- Hosts are responding to a delete fleet request.
    # - TERMINATED -- The fleet no longer exists.
    member status : (AWS::GameLift::FleetStatus | ::String), "Status", converter: AWS::GameLift::Converters::FleetStatus

    # A unique identifier for the build resource that is deployed on
    # instances in this fleet. This attribute is used with fleets where
    # `ComputeType` is "EC2".
    member build_id : ::String, "BuildId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # associated with the Amazon GameLift Servers build resource that is
    # deployed on instances in this fleet. In a GameLift build ARN, the
    # resource ID matches the `BuildId` value. This attribute is used with
    # fleets where `ComputeType` is "EC2".
    member build_arn : ::String, "BuildArn"

    # A unique identifier for the Realtime script resource that is deployed
    # on instances in this fleet. This attribute is used with fleets where
    # `ComputeType` is "EC2".
    member script_id : ::String, "ScriptId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # associated with the GameLift script resource that is deployed on
    # instances in this fleet. In a GameLift script ARN, the resource ID
    # matches the `ScriptId` value.
    member script_arn : ::String, "ScriptArn"

    # **This parameter is no longer used.** Server launch paths are now
    # defined using the fleet's
    # [RuntimeConfiguration](https://docs.aws.amazon.com/gamelift/latest/apireference/RuntimeConfiguration.html).
    # Requests that use this parameter continue to be valid.
    member server_launch_path : ::String, "ServerLaunchPath"

    # **This parameter is no longer used.** Server launch parameters are now
    # defined using the fleet's runtime configuration. Requests that use
    # this parameter continue to be valid.
    member server_launch_parameters : ::String, "ServerLaunchParameters"

    # **This parameter is no longer used.** Game session log paths are now
    # defined using the Amazon GameLift Servers server API `ProcessReady()`
    # `logParameters`. See more information in the [Server API
    # Reference](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-api-ref.html#gamelift-sdk-server-api-ref-dataypes-process).
    member log_paths : ::Array(::String), "LogPaths"

    # The type of game session protection to set on all new instances that
    # are started in the fleet. This attribute is used with fleets where
    # `ComputeType` is `EC2`.
    #
    # - **NoProtection** -- The game session can be terminated during a
    #   scale-down event.
    # - **FullProtection** -- If the game session is in an `ACTIVE` status,
    #   it cannot be terminated during a scale-down event.
    member new_game_session_protection_policy : (AWS::GameLift::ProtectionPolicy | ::String), "NewGameSessionProtectionPolicy", converter: AWS::GameLift::Converters::ProtectionPolicy

    # The operating system of the fleet's computing resources. A fleet's
    # operating system is determined by the OS of the build or script that
    # is deployed on this fleet. This attribute is used with fleets where
    # `ComputeType` is `EC2`.
    #
    # **Note:**
    #
    # Amazon Linux 2 (AL2) will reach end of support on 6/30/2026. See more
    # details in the [Amazon Linux 2
    # FAQs](http://aws.amazon.com/aws.amazon.com/amazon-linux-2/faqs/). For
    # game servers that are hosted on AL2 and use server SDK version 4.x for
    # Amazon GameLift Servers, first update the game server build to server
    # SDK 5.x, and then deploy to AL2023 instances. See [Migrate to server
    # SDK version
    # 5.](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-serversdk5-migration.html)
    member operating_system : (AWS::GameLift::OperatingSystem | ::String), "OperatingSystem", converter: AWS::GameLift::Converters::OperatingSystem

    member resource_creation_limit_policy : AWS::GameLift::ResourceCreationLimitPolicy, "ResourceCreationLimitPolicy"

    # Name of a metric group that metrics for this fleet are added to. In
    # Amazon CloudWatch, you can view aggregated metrics for fleets that are
    # in a metric group. A fleet can be included in only one metric group at
    # a time. This attribute is used with fleets where `ComputeType` is
    # `EC2`.
    member metric_groups : ::Array(::String), "MetricGroups"

    # A list of fleet activity that has been suspended using
    # [StopFleetActions](https://docs.aws.amazon.com/gamelift/latest/apireference/API_StopFleetActions.html).
    # This includes fleet auto-scaling. This attribute is used with fleets
    # where `ComputeType` is `EC2`.
    member stopped_actions : ::Array((AWS::GameLift::FleetAction | ::String)), "StoppedActions", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::FleetAction)

    # A unique identifier for an IAM role that manages access to your Amazon
    # Web Services services. With an instance role ARN set, any application
    # that runs on an instance in this fleet can assume the role, including
    # install scripts, server processes, and daemons (background processes).
    # Create a role or look up a role's ARN by using the [IAM
    # dashboard](https://console.aws.amazon.com/iam/) in the Amazon Web
    # Services Management Console. Learn more about using on-box credentials
    # for your game servers at [Access external resources from a game
    # server](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-resources.html).
    # This attribute is used with fleets where `ComputeType` is `EC2`.
    member instance_role_arn : ::String, "InstanceRoleArn"

    # Determines whether a TLS/SSL certificate is generated for a fleet.
    # This feature must be enabled when creating the fleet. All instances in
    # a fleet share the same certificate.
    member certificate_configuration : AWS::GameLift::CertificateConfiguration, "CertificateConfiguration"

    # The type of compute resource used to host your game servers. You can
    # use your own compute resources with Amazon GameLift Servers Anywhere
    # or use Amazon EC2 instances with managed Amazon GameLift Servers.
    member compute_type : (AWS::GameLift::ComputeType | ::String), "ComputeType", converter: AWS::GameLift::Converters::ComputeType

    # A set of attributes that are specific to an Anywhere fleet.
    member anywhere_configuration : AWS::GameLift::AnywhereConfiguration, "AnywhereConfiguration"

    # Indicates that fleet instances maintain a shared credentials file for
    # the IAM role defined in `InstanceRoleArn`. Shared credentials allow
    # applications that are deployed with the game server executable to
    # communicate with other Amazon Web Services resources. This property is
    # used only when the game server is integrated with the server SDK
    # version 5.x. For more information about using shared credentials, see
    # [Communicate with other Amazon Web Services resources from your
    # fleets](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-resources.html).
    # This attribute is used with fleets where `ComputeType` is `EC2`.
    member instance_role_credentials_provider : (AWS::GameLift::InstanceRoleCredentialsProvider | ::String), "InstanceRoleCredentialsProvider", converter: AWS::GameLift::Converters::InstanceRoleCredentialsProvider

    # Indicates whether player gateway is enabled for this fleet. Player
    # gateway provides benefits such as DDoS protection with negligible
    # impact to latency.
    #
    # If `ENABLED` or `REQUIRED`, game clients can use player gateway to
    # connect with the game server. If `DISABLED`, game clients cannot use
    # player gateway. Instead, they have to directly connect to the game
    # server.
    member player_gateway_mode : (AWS::GameLift::PlayerGatewayMode | ::String), "PlayerGatewayMode", converter: AWS::GameLift::Converters::PlayerGatewayMode

    # Configuration settings for player gateway on this fleet.
    member player_gateway_configuration : AWS::GameLift::PlayerGatewayConfiguration, "PlayerGatewayConfiguration"

    define_shape_methods
  end

  # Current resource capacity settings for managed EC2 fleets and managed
  # container fleets. For multi-location fleets, location values might refer
  # to a fleet's remote location or its home Region.
  #
  # **Returned by:**
  # [DescribeFleetCapacity](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeFleetCapacity.html),
  # [DescribeFleetLocationCapacity](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeFleetLocationCapacity.html),
  # [UpdateFleetCapacity](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateFleetCapacity.html)
  class FleetCapacity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet associated with the location.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    # The Amazon EC2 instance type that is used for instances in a fleet.
    # Instance type determines the computing resources in use, including
    # CPU, memory, storage, and networking capacity. See [Amazon Elastic
    # Compute Cloud Instance
    # Types](http://aws.amazon.com/ec2/instance-types/) for detailed
    # descriptions.
    member instance_type : (AWS::GameLift::EC2InstanceType | ::String), "InstanceType", converter: AWS::GameLift::Converters::EC2InstanceType

    # The current number of instances in the fleet, listed by instance
    # status. Counts for pending and terminating instances might be non-zero
    # if the fleet is adjusting to a scaling event or if access to resources
    # is temporarily affected.
    member instance_counts : AWS::GameLift::EC2InstanceCounts, "InstanceCounts"

    # The fleet location for the instance count information, expressed as an
    # Amazon Web Services Region code, such as `us-west-2`.
    member location : ::String, "Location"

    # The number and status of game server container groups deployed in a
    # container fleet.
    member game_server_container_group_counts : AWS::GameLift::GameServerContainerGroupCounts, "GameServerContainerGroupCounts"

    # Configuration settings for managed capacity scaling.
    member managed_capacity_configuration : AWS::GameLift::ManagedCapacityConfiguration, "ManagedCapacityConfiguration"

    define_shape_methods
  end

  struct FleetCapacityExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified fleet has no available instances to fulfill a
  # `CreateGameSession` request. Clients can retry such requests immediately
  # or after a waiting period.
  class FleetCapacityExceededException < ServiceError
    cbor_error FleetCapacityExceededExceptionPayload, message: message
  end

  # Describes a container fleet deployment with updates to the fleet.
  class FleetDeployment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the deployment.
    member deployment_id : ::String, "DeploymentId"

    # A unique identifier for the container fleet.
    member fleet_id : ::String, "FleetId"

    # The unique identifier for the version of the game server container
    # group definition that is being deployed.
    member game_server_binary_arn : ::String, "GameServerBinaryArn"

    # The unique identifier for the version of the game server container
    # group definition to roll back to if deployment fails. Amazon GameLift
    # Servers sets this property to the container group definition version
    # that the fleet used when it was last active.
    member rollback_game_server_binary_arn : ::String, "RollbackGameServerBinaryArn"

    # The unique identifier for the version of the per-instance container
    # group definition that is being deployed.
    member per_instance_binary_arn : ::String, "PerInstanceBinaryArn"

    # The unique identifier for the version of the per-instance container
    # group definition to roll back to if deployment fails. Amazon GameLift
    # Servers sets this property to the container group definition version
    # that the fleet used when it was last active.
    member rollback_per_instance_binary_arn : ::String, "RollbackPerInstanceBinaryArn"

    # The status of the fleet deployment. For per-location status, see
    # `LocationalDeployment`.
    #
    # - `PENDING` -- Amazon GameLift Servers has accepted the deployment and
    #   hasn't started it yet.
    # - `IN_PROGRESS` -- The deployment is in progress. This status covers
    #   validation as well as the replacement of the fleet's containers.
    # - `IMPAIRED` -- The deployment failed validation, and the fleet kept
    #   the containers that failed validation so that you can inspect them.
    #   A deployment reaches this status when its impairment strategy is
    #   `MAINTAIN`.
    # - `COMPLETE` -- The deployment has completed successfully in every
    #   fleet location.
    # - `ROLLBACK_IN_PROGRESS` -- The deployment failed and rollback has
    #   been initiated. A deployment reaches this status when its impairment
    #   strategy is `ROLLBACK`.
    # - `ROLLBACK_COMPLETE` -- The deployment failed and rollback has been
    #   completed. The fleet is running the configuration from the last
    #   successful deployment.
    # - `CANCELLED` -- The deployment was cancelled because a new deployment
    #   started for the same fleet.
    #
    # For how to debug an impaired deployment or cancel one, see [Container
    # fleet
    # deployments](https://docs.aws.amazon.com/gameliftservers/latest/developerguide/containers-deployment-validation.html).
    member deployment_status : (AWS::GameLift::DeploymentStatus | ::String), "DeploymentStatus", converter: AWS::GameLift::Converters::DeploymentStatus

    # Instructions for how to deploy updates to a container fleet and what
    # actions to take if the deployment fails.
    member deployment_configuration : AWS::GameLift::DeploymentConfiguration, "DeploymentConfiguration"

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::FleetStatus, FleetStatus,
    {New, "NEW", ""},
    {Downloading, "DOWNLOADING", ""},
    {Validating, "VALIDATING", ""},
    {Building, "BUILDING", ""},
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Error, "ERROR", ""},
    {Terminated, "TERMINATED", ""},
    {NotFound, "NOT_FOUND", ""},
    {Expired, "EXPIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::FleetType, FleetType,
    {OnDemand, "ON_DEMAND", ""},
    {Spot, "SPOT", ""},
  )

  # Current resource utilization statistics in a specified fleet or
  # location. The location value might refer to a fleet's remote location or
  # its home region.
  class FleetUtilization
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet associated with the location.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    # The number of server processes in `ACTIVE` status that are currently
    # running across all instances in the fleet location.
    member active_server_process_count : ::Int32, "ActiveServerProcessCount"

    # The number of active game sessions that are currently being hosted
    # across all instances in the fleet location.
    member active_game_session_count : ::Int32, "ActiveGameSessionCount"

    # The number of active player sessions that are currently being hosted
    # across all instances in the fleet location.
    member current_player_session_count : ::Int32, "CurrentPlayerSessionCount"

    # The maximum number of players allowed across all game sessions that
    # are currently being hosted across all instances in the fleet location.
    member maximum_player_session_count : ::Int32, "MaximumPlayerSessionCount"

    # The fleet location for the fleet utilization information, expressed as
    # an Amazon Web Services Region code, such as `us-west-2`.
    member location : ::String, "Location"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::FlexMatchMode, FlexMatchMode,
    {Standalone, "STANDALONE", ""},
    {WithQueue, "WITH_QUEUE", ""},
  )

  # This key-value pair can store custom data about a game session. For
  # example, you might use a `GameProperty` to track a game session's map,
  # level of difficulty, or remaining time. The difficulty level could be
  # specified like this: `{"Key": "difficulty", "Value":"Novice"}`.
  #
  # You can set game properties when creating a game session. You can also
  # modify game properties of an active game session. When searching for
  # game sessions, you can filter on game property keys and values. You
  # can't delete game properties from a game session.
  #
  # For examples of working with game properties, see [Create a game session
  # with
  # properties](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-client-api.html#game-properties).
  class GameProperty
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The game property identifier.
    #
    # **Note:**
    #
    # - Avoid using periods (".") in property keys if you plan to search for
    #   game sessions by properties. Property keys containing periods cannot
    #   be searched and will be filtered out from search results due to
    #   search index limitations.
    # - If you use SearchGameSessions API, there is a limit of 500 game
    #   property keys across all game sessions and all fleets per region. If
    #   the limit is exceeded, there will potentially be game session
    #   entries missing from SearchGameSessions API results.
    member key : ::String, "Key", required: true

    # **Required.**
    # The game property value.
    member value : ::String, "Value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Properties describing a game server that is running on an instance in a
  # game server group.
  #
  # A game server is created by a successful call to `RegisterGameServer`
  # and deleted by calling `DeregisterGameServer`. A game server is claimed
  # to host a game session by calling `ClaimGameServer`.
  class GameServer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the game server group where the game server is
    # running.
    member game_server_group_name : ::String, "GameServerGroupName"

    # The ARN identifier for the game server group where the game server is
    # located.
    member game_server_group_arn : ::String, "GameServerGroupArn"

    # A custom string that uniquely identifies the game server. Game server
    # IDs are developer-defined and are unique across all game server groups
    # in an Amazon Web Services account.
    member game_server_id : ::String, "GameServerId"

    # The unique identifier for the instance where the game server is
    # running. This ID is available in the instance metadata. EC2 instance
    # IDs use a 17-character format, for example: `i-1234567890abcdef0`.
    member instance_id : ::String, "InstanceId"

    # The port and IP address that must be used to establish a client
    # connection to the game server.
    member connection_info : ::String, "ConnectionInfo"

    # A set of custom game server properties, formatted as a single string
    # value. This data is passed to a game client or service when it
    # requests information on game servers.
    member game_server_data : ::String, "GameServerData"

    # Indicates when an available game server has been reserved for gameplay
    # but has not yet started hosting a game. Once it is claimed, the game
    # server remains in `CLAIMED` status for a maximum of one minute. During
    # this time, game clients connect to the game server to start the game
    # and trigger the game server to update its utilization status. After
    # one minute, the game server claim status reverts to null.
    member claim_status : (AWS::GameLift::GameServerClaimStatus | ::String), "ClaimStatus", converter: AWS::GameLift::Converters::GameServerClaimStatus

    # Indicates whether the game server is currently available for new games
    # or is busy. Possible statuses include:
    #
    # - `AVAILABLE` - The game server is available to be claimed. A game
    #   server that has been claimed remains in this status until it reports
    #   game hosting activity.
    # - `UTILIZED` - The game server is currently hosting a game session
    #   with players.
    member utilization_status : (AWS::GameLift::GameServerUtilizationStatus | ::String), "UtilizationStatus", converter: AWS::GameLift::Converters::GameServerUtilizationStatus

    # Timestamp that indicates when the game server registered. The format
    # is a number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member registration_time : ::Time, "RegistrationTime", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp that indicates the last time the game server was claimed.
    # The format is a number expressed in Unix time as milliseconds (for
    # example `"1469498468.057"`). This value is used to calculate when a
    # claimed game server's status should revert to null.
    member last_claim_time : ::Time, "LastClaimTime", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp that indicates the last time the game server was updated
    # with health status. The format is a number expressed in Unix time as
    # milliseconds (for example `"1469498468.057"`). After game server
    # registration, this property is only changed when a game server update
    # specifies a health check value.
    member last_health_check_time : ::Time, "LastHealthCheckTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_server_group_name="
      @game_server_group_name.inspect(io)
      io << ", game_server_group_arn="
      @game_server_group_arn.inspect(io)
      io << ", game_server_id="
      @game_server_id.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", connection_info="
      @connection_info.inspect(io)
      io << ", game_server_data="
      io << "[REDACTED]"
      io << ", claim_status="
      @claim_status.inspect(io)
      io << ", utilization_status="
      @utilization_status.inspect(io)
      io << ", registration_time="
      @registration_time.inspect(io)
      io << ", last_claim_time="
      @last_claim_time.inspect(io)
      io << ", last_health_check_time="
      @last_health_check_time.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameServerClaimStatus, GameServerClaimStatus,
    {Claimed, "CLAIMED", ""},
  )

  # Describes the game server container in an existing game server container
  # group. A game server container identifies a container image with your
  # game server build. A game server container is automatically considered
  # essential; if an essential container fails, the entire container group
  # restarts.
  #
  # You can update a container definition and deploy the updates to an
  # existing fleet. When creating or updating a game server container group
  # definition, use the property
  # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinitionInput](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinitionInput).
  #
  # **Part of:**
  # [ContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
  #
  # **Returned by:**
  # [CreateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_CreateContainerGroupDefinition.html),
  # [DescribeContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeContainerGroupDefinition.html),
  # [ListContainerGroupDefinitions](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ListContainerGroupDefinitions.html),
  # [ListContainerGroupDefinitionVersions](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ListContainerGroupDefinitionVersions.html),
  # [UpdateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateContainerGroupDefinition.html)
  class GameServerContainerDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The container definition identifier. Container names are unique within
    # a container group definition.
    member container_name : ::String, "ContainerName"

    # Indicates that the container relies on the status of other containers
    # in the same container group during startup and shutdown sequences. A
    # container might have dependencies on multiple containers.
    member depends_on : ::Array(AWS::GameLift::ContainerDependency), "DependsOn"

    # A mount point that binds a path inside the container to a file or
    # directory on the host system and lets it access the file or directory.
    member mount_points : ::Array(AWS::GameLift::ContainerMountPoint), "MountPoints"

    # A set of environment variables that's passed to the container on
    # startup. See the
    # [ContainerDefinition::environment](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ContainerDefinition.html#ECS-Type-ContainerDefinition-environment)
    # parameter in the *Amazon Elastic Container Service API Reference*.
    member environment_override : ::Array(AWS::GameLift::ContainerEnvironment), "EnvironmentOverride"

    # The URI to the image that Amazon GameLift Servers uses when deploying
    # this container to a container fleet. For a more specific identifier,
    # see `ResolvedImageDigest`.
    member image_uri : ::String, "ImageUri"

    # The set of ports that are available to bind to processes in the
    # container. For example, a game server process requires a container
    # port to allow game clients to connect to it. Container ports aren't
    # directly accessed by inbound traffic. Amazon GameLift Servers maps
    # these container ports to externally accessible connection ports, which
    # are assigned as needed from the container fleet's
    # `ConnectionPortRange`.
    member port_configuration : AWS::GameLift::ContainerPortConfiguration, "PortConfiguration"

    # A unique and immutable identifier for the container image. The digest
    # is a SHA 256 hash of the container image manifest.
    member resolved_image_digest : ::String, "ResolvedImageDigest"

    # The Amazon GameLift Servers server SDK version that the game server is
    # integrated with. Only game servers using 5.2.0 or higher are
    # compatible with container fleets.
    member server_sdk_version : ::String, "ServerSdkVersion"

    # Linux-specific modifications that are applied to the default Docker
    # container configuration, such as Linux capabilities. For more
    # information see
    # [LinuxCapabilities](https://docs.aws.amazon.com/gamelift/latest/apireference/API_LinuxCapabilities.html).
    member linux_capabilities : AWS::GameLift::LinuxCapabilities, "LinuxCapabilities"

    # The number of vCPU units reserved for the game server container. The
    # container can use more vCPU when it's available, up to the container
    # group's total vCPU limit if one is set. If the container group has a
    # total vCPU limit and the request doesn't set this value, Amazon
    # GameLift Servers calculates the game server container's vCPU as the
    # total vCPU limit minus the sum of the vCPU units reserved for the
    # group's support containers.
    #
    # A game server container group needs either a total vCPU limit or this
    # value. If the container group doesn't have a total vCPU limit, the
    # group's containers can use up to the instance's available vCPU, and
    # Amazon GameLift Servers uses the sum of the group's container `Vcpu`
    # values to calculate how many game server container groups fit on an
    # instance.
    #
    # **Related data type:**
    # [ContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
    # `TotalVcpuLimit`
    member vcpu : ::Float64, "Vcpu", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_name="
      @container_name.inspect(io)
      io << ", depends_on="
      @depends_on.inspect(io)
      io << ", mount_points="
      @mount_points.inspect(io)
      io << ", environment_override="
      @environment_override.inspect(io)
      io << ", image_uri="
      @image_uri.inspect(io)
      io << ", port_configuration="
      io << "[REDACTED]"
      io << ", resolved_image_digest="
      @resolved_image_digest.inspect(io)
      io << ", server_sdk_version="
      @server_sdk_version.inspect(io)
      io << ", linux_capabilities="
      @linux_capabilities.inspect(io)
      io << ", vcpu="
      @vcpu.inspect(io)
      io << ">"
    end
  end

  # Describes the configuration for a container that runs your game server
  # executable. This definition includes container configuration, resources,
  # and start instructions. Use this data type when creating or updating a
  # game server container group definition. For properties of a deployed
  # container, see
  # [GameServerContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinition.html).
  # A game server container is automatically considered essential; if an
  # essential container fails, the entire container group restarts.
  #
  # **Use with:**
  # [CreateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_CreateContainerGroupDefinition.html),
  # [UpdateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateContainerGroupDefinition.html)
  class GameServerContainerDefinitionInput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A string that uniquely identifies the container definition within a
    # container group.
    member container_name : ::String, "ContainerName", required: true

    # Establishes dependencies between this container and the status of
    # other containers in the same container group. A container can have
    # dependencies on multiple different containers.
    #
    # You can use dependencies to establish a startup/shutdown sequence
    # across the container group. For example, you might specify that
    # *ContainerB* has a `START` dependency on *ContainerA*. This dependency
    # means that *ContainerB* can't start until after *ContainerA* has
    # started. This dependency is reversed on shutdown, which means that
    # *ContainerB* must shut down before *ContainerA* can shut down.
    member depends_on : ::Array(AWS::GameLift::ContainerDependency), "DependsOn"

    # A mount point that binds a path inside the container to a file or
    # directory on the host system and lets it access the file or directory.
    member mount_points : ::Array(AWS::GameLift::ContainerMountPoint), "MountPoints"

    # A set of environment variables to pass to the container on startup.
    # See the
    # [ContainerDefinition::environment](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ContainerDefinition.html#ECS-Type-ContainerDefinition-environment)
    # parameter in the *Amazon Elastic Container Service API Reference*.
    member environment_override : ::Array(AWS::GameLift::ContainerEnvironment), "EnvironmentOverride"

    # **Required.**
    # The location of the container image to deploy to a container fleet.
    # Provide an image in an Amazon Elastic Container Registry public or
    # private repository. The repository must be in the same Amazon Web
    # Services account and Amazon Web Services Region where you're creating
    # the container group definition. For limits on image size, see [Amazon
    # GameLift Servers endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/gamelift.html).
    # You can use any of the following image URI formats:
    #
    # - Image ID only: `[AWS account].dkr.ecr.[AWS
    #   region].amazonaws.com/[repository ID]`
    # - Image ID and digest: `[AWS account].dkr.ecr.[AWS
    #   region].amazonaws.com/[repository ID]@[digest]`
    # - Image ID and tag: `[AWS account].dkr.ecr.[AWS
    #   region].amazonaws.com/[repository ID]:[tag]`
    member image_uri : ::String, "ImageUri", required: true

    # **Required.**
    # A set of ports that Amazon GameLift Servers can assign to processes in
    # a container. The container port configuration must have enough ports
    # for each container process that accepts inbound traffic connections.
    # For example, a game server process requires a container port to allow
    # game clients to connect to it. A container port configuration can have
    # one or more container port ranges. Each range specifies starting and
    # ending values as well as the supported network protocol.
    #
    # Container ports aren't directly accessed by inbound traffic. Amazon
    # GameLift Servers maps each container port to an externally accessible
    # connection port (see the container fleet property
    # `ConnectionPortRange`).
    member port_configuration : AWS::GameLift::ContainerPortConfiguration, "PortConfiguration", required: true

    # **Required.**
    # The Amazon GameLift Servers server SDK version that the game server is
    # integrated with. Only game servers using 5.2.0 or higher are
    # compatible with container fleets.
    member server_sdk_version : ::String, "ServerSdkVersion", required: true

    # Linux-specific modifications that are applied to the default Docker
    # container configuration, such as Linux capabilities. For more
    # information see
    # [LinuxCapabilities](https://docs.aws.amazon.com/gamelift/latest/apireference/API_LinuxCapabilities.html).
    member linux_capabilities : AWS::GameLift::LinuxCapabilities, "LinuxCapabilities"

    # The number of vCPU units reserved for the game server container. The
    # container can use more vCPU when it's available, up to the container
    # group's total vCPU limit if one is set. If the container group has a
    # total vCPU limit and the request doesn't set this value, Amazon
    # GameLift Servers calculates the game server container's vCPU as the
    # total vCPU limit minus the sum of the vCPU units reserved for the
    # group's support containers.
    #
    # A game server container group needs either a total vCPU limit or this
    # value. If the container group doesn't have a total vCPU limit, the
    # group's containers can use up to the instance's available vCPU, and
    # Amazon GameLift Servers uses the sum of the group's container `Vcpu`
    # values to calculate how many game server container groups fit on an
    # instance.
    #
    # **Related data type:**
    # [ContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
    # `TotalVcpuLimit`
    member vcpu : ::Float64, "Vcpu", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_name="
      @container_name.inspect(io)
      io << ", depends_on="
      @depends_on.inspect(io)
      io << ", mount_points="
      @mount_points.inspect(io)
      io << ", environment_override="
      @environment_override.inspect(io)
      io << ", image_uri="
      @image_uri.inspect(io)
      io << ", port_configuration="
      io << "[REDACTED]"
      io << ", server_sdk_version="
      @server_sdk_version.inspect(io)
      io << ", linux_capabilities="
      @linux_capabilities.inspect(io)
      io << ", vcpu="
      @vcpu.inspect(io)
      io << ">"
    end
  end

  # The number and status of game server container groups that are deployed
  # across a container fleet. Combine this count with the number of server
  # processes that each game server container group runs to learn how many
  # game sessions the fleet is capable of hosting concurrently. For example,
  # if a fleet has 50 game server container groups, and the game server
  # container in each group runs 1 game server process, then the fleet has
  # the capacity to host 50 game sessions at a time.
  #
  # **Returned by:**
  # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeFleetCapacity.html](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeFleetCapacity.html),
  # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeFleetLocationCapacity.html](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeFleetLocationCapacity.html)
  class GameServerContainerGroupCounts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of container groups that are starting up but haven't yet
    # registered.
    member pending : ::Int32, "PENDING"

    # The number of container groups that have active game sessions.
    member active : ::Int32, "ACTIVE"

    # The number of container groups that have no active game sessions.
    member idle : ::Int32, "IDLE"

    # The number of container groups that are in the process of shutting
    # down.
    member terminating : ::Int32, "TERMINATING"

    define_shape_methods
  end

  # Properties that describe a game server group resource. A game server
  # group manages certain properties related to a corresponding Amazon EC2
  # Auto Scaling group.
  #
  # A game server group is created by a successful call to
  # `CreateGameServerGroup` and deleted by calling `DeleteGameServerGroup`.
  # Game server group activity can be temporarily suspended and resumed by
  # calling `SuspendGameServerGroup` and `ResumeGameServerGroup`,
  # respectively.
  class GameServerGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A developer-defined identifier for the game server group. The name is
    # unique for each Region in each Amazon Web Services account.
    member game_server_group_name : ::String, "GameServerGroupName"

    # A generated unique ID for the game server group.
    member game_server_group_arn : ::String, "GameServerGroupArn"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # for an IAM role that allows Amazon GameLift Servers to access your
    # Amazon EC2 Auto Scaling groups.
    member role_arn : ::String, "RoleArn"

    # The set of Amazon EC2 instance types that Amazon GameLift Servers
    # FleetIQ can use when balancing and automatically scaling instances in
    # the corresponding Auto Scaling group.
    member instance_definitions : ::Array(AWS::GameLift::InstanceDefinition), "InstanceDefinitions"

    # Indicates how Amazon GameLift Servers FleetIQ balances the use of Spot
    # Instances and On-Demand Instances in the game server group. Method
    # options include the following:
    #
    # - `SPOT_ONLY` - Only Spot Instances are used in the game server group.
    #   If Spot Instances are unavailable or not viable for game hosting,
    #   the game server group provides no hosting capacity until Spot
    #   Instances can again be used. Until then, no new instances are
    #   started, and the existing nonviable Spot Instances are terminated
    #   (after current gameplay ends) and are not replaced.
    # - `SPOT_PREFERRED` - (default value) Spot Instances are used whenever
    #   available in the game server group. If Spot Instances are
    #   unavailable, the game server group continues to provide hosting
    #   capacity by falling back to On-Demand Instances. Existing nonviable
    #   Spot Instances are terminated (after current gameplay ends) and are
    #   replaced with new On-Demand Instances.
    # - `ON_DEMAND_ONLY` - Only On-Demand Instances are used in the game
    #   server group. No Spot Instances are used, even when available, while
    #   this balancing strategy is in force.
    member balancing_strategy : (AWS::GameLift::BalancingStrategy | ::String), "BalancingStrategy", converter: AWS::GameLift::Converters::BalancingStrategy

    # A flag that indicates whether instances in the game server group are
    # protected from early termination. Unprotected instances that have
    # active game servers running might be terminated during a scale-down
    # event, causing players to be dropped from the game. Protected
    # instances cannot be terminated while there are active game servers
    # running except in the event of a forced game server group deletion. An
    # exception to this is with Spot Instances, which can be terminated by
    # Amazon Web Services regardless of protection status.
    member game_server_protection_policy : (AWS::GameLift::GameServerProtectionPolicy | ::String), "GameServerProtectionPolicy", converter: AWS::GameLift::Converters::GameServerProtectionPolicy

    # A generated unique ID for the Amazon EC2 Auto Scaling group that is
    # associated with this game server group.
    member auto_scaling_group_arn : ::String, "AutoScalingGroupArn"

    # The current status of the game server group. Possible statuses
    # include:
    #
    # - `NEW` - Amazon GameLift Servers FleetIQ has validated the
    #   `CreateGameServerGroup()` request.
    # - `ACTIVATING` - Amazon GameLift Servers FleetIQ is setting up a game
    #   server group, which includes creating an Auto Scaling group in your
    #   Amazon Web Services account.
    # - `ACTIVE` - The game server group has been successfully created.
    # - `DELETE_SCHEDULED` - A request to delete the game server group has
    #   been received.
    # - `DELETING` - Amazon GameLift Servers FleetIQ has received a valid
    #   `DeleteGameServerGroup()` request and is processing it. Amazon
    #   GameLift Servers FleetIQ must first complete and release hosts
    #   before it deletes the Auto Scaling group and the game server group.
    # - `DELETED` - The game server group has been successfully deleted.
    # - `ERROR` - The asynchronous processes of activating or deleting a
    #   game server group has failed, resulting in an error state.
    member status : (AWS::GameLift::GameServerGroupStatus | ::String), "Status", converter: AWS::GameLift::Converters::GameServerGroupStatus

    # Additional information about the current game server group status.
    # This information might provide additional insight on groups that are
    # in `ERROR` status.
    member status_reason : ::String, "StatusReason"

    # A list of activities that are currently suspended for this game server
    # group. If this property is empty, all activities are occurring.
    member suspended_actions : ::Array((AWS::GameLift::GameServerGroupAction | ::String)), "SuspendedActions", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::GameServerGroupAction)

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when this game server group was last
    # updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameServerGroupAction, GameServerGroupAction,
    {ReplaceInstanceTypes, "REPLACE_INSTANCE_TYPES", ""},
  )

  # Configuration settings for intelligent automatic scaling that uses
  # target tracking. These settings are used to add an Auto Scaling policy
  # when creating the corresponding Auto Scaling group. After the Auto
  # Scaling group is created, all updates to Auto Scaling policies,
  # including changing this policy and adding or removing other policies, is
  # done directly on the Auto Scaling group.
  class GameServerGroupAutoScalingPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Length of time, in seconds, it takes for a new instance to start new
    # game server processes and register with Amazon GameLift Servers
    # FleetIQ. Specifying a warm-up time can be useful, particularly with
    # game servers that take a long time to start up, because it avoids
    # prematurely starting new instances.
    member estimated_instance_warmup : ::Int32, "EstimatedInstanceWarmup"

    # **Required.**
    # Settings for a target-based scaling policy applied to Auto Scaling
    # group. These settings are used to create a target-based policy that
    # tracks the Amazon GameLift Servers FleetIQ metric
    # `"PercentUtilizedGameServers"` and specifies a target value for the
    # metric. As player usage changes, the policy triggers to adjust the
    # game server group capacity so that the metric returns to the target
    # value.
    member target_tracking_configuration : AWS::GameLift::TargetTrackingConfiguration, "TargetTrackingConfiguration", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameServerGroupDeleteOption, GameServerGroupDeleteOption,
    {SafeDelete, "SAFE_DELETE", ""},
    {ForceDelete, "FORCE_DELETE", ""},
    {Retain, "RETAIN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameServerGroupInstanceType, GameServerGroupInstanceType,
    {C4Large, "c4.large", ""},
    {C4Xlarge, "c4.xlarge", ""},
    {C42xlarge, "c4.2xlarge", ""},
    {C44xlarge, "c4.4xlarge", ""},
    {C48xlarge, "c4.8xlarge", ""},
    {C5Large, "c5.large", ""},
    {C5Xlarge, "c5.xlarge", ""},
    {C52xlarge, "c5.2xlarge", ""},
    {C54xlarge, "c5.4xlarge", ""},
    {C59xlarge, "c5.9xlarge", ""},
    {C512xlarge, "c5.12xlarge", ""},
    {C518xlarge, "c5.18xlarge", ""},
    {C524xlarge, "c5.24xlarge", ""},
    {C5aLarge, "c5a.large", ""},
    {C5aXlarge, "c5a.xlarge", ""},
    {C5a2xlarge, "c5a.2xlarge", ""},
    {C5a4xlarge, "c5a.4xlarge", ""},
    {C5a8xlarge, "c5a.8xlarge", ""},
    {C5a12xlarge, "c5a.12xlarge", ""},
    {C5a16xlarge, "c5a.16xlarge", ""},
    {C5a24xlarge, "c5a.24xlarge", ""},
    {C6gMedium, "c6g.medium", ""},
    {C6gLarge, "c6g.large", ""},
    {C6gXlarge, "c6g.xlarge", ""},
    {C6g2xlarge, "c6g.2xlarge", ""},
    {C6g4xlarge, "c6g.4xlarge", ""},
    {C6g8xlarge, "c6g.8xlarge", ""},
    {C6g12xlarge, "c6g.12xlarge", ""},
    {C6g16xlarge, "c6g.16xlarge", ""},
    {R4Large, "r4.large", ""},
    {R4Xlarge, "r4.xlarge", ""},
    {R42xlarge, "r4.2xlarge", ""},
    {R44xlarge, "r4.4xlarge", ""},
    {R48xlarge, "r4.8xlarge", ""},
    {R416xlarge, "r4.16xlarge", ""},
    {R5Large, "r5.large", ""},
    {R5Xlarge, "r5.xlarge", ""},
    {R52xlarge, "r5.2xlarge", ""},
    {R54xlarge, "r5.4xlarge", ""},
    {R58xlarge, "r5.8xlarge", ""},
    {R512xlarge, "r5.12xlarge", ""},
    {R516xlarge, "r5.16xlarge", ""},
    {R524xlarge, "r5.24xlarge", ""},
    {R5aLarge, "r5a.large", ""},
    {R5aXlarge, "r5a.xlarge", ""},
    {R5a2xlarge, "r5a.2xlarge", ""},
    {R5a4xlarge, "r5a.4xlarge", ""},
    {R5a8xlarge, "r5a.8xlarge", ""},
    {R5a12xlarge, "r5a.12xlarge", ""},
    {R5a16xlarge, "r5a.16xlarge", ""},
    {R5a24xlarge, "r5a.24xlarge", ""},
    {R6gMedium, "r6g.medium", ""},
    {R6gLarge, "r6g.large", ""},
    {R6gXlarge, "r6g.xlarge", ""},
    {R6g2xlarge, "r6g.2xlarge", ""},
    {R6g4xlarge, "r6g.4xlarge", ""},
    {R6g8xlarge, "r6g.8xlarge", ""},
    {R6g12xlarge, "r6g.12xlarge", ""},
    {R6g16xlarge, "r6g.16xlarge", ""},
    {M4Large, "m4.large", ""},
    {M4Xlarge, "m4.xlarge", ""},
    {M42xlarge, "m4.2xlarge", ""},
    {M44xlarge, "m4.4xlarge", ""},
    {M410xlarge, "m4.10xlarge", ""},
    {M5Large, "m5.large", ""},
    {M5Xlarge, "m5.xlarge", ""},
    {M52xlarge, "m5.2xlarge", ""},
    {M54xlarge, "m5.4xlarge", ""},
    {M58xlarge, "m5.8xlarge", ""},
    {M512xlarge, "m5.12xlarge", ""},
    {M516xlarge, "m5.16xlarge", ""},
    {M524xlarge, "m5.24xlarge", ""},
    {M5aLarge, "m5a.large", ""},
    {M5aXlarge, "m5a.xlarge", ""},
    {M5a2xlarge, "m5a.2xlarge", ""},
    {M5a4xlarge, "m5a.4xlarge", ""},
    {M5a8xlarge, "m5a.8xlarge", ""},
    {M5a12xlarge, "m5a.12xlarge", ""},
    {M5a16xlarge, "m5a.16xlarge", ""},
    {M5a24xlarge, "m5a.24xlarge", ""},
    {M6gMedium, "m6g.medium", ""},
    {M6gLarge, "m6g.large", ""},
    {M6gXlarge, "m6g.xlarge", ""},
    {M6g2xlarge, "m6g.2xlarge", ""},
    {M6g4xlarge, "m6g.4xlarge", ""},
    {M6g8xlarge, "m6g.8xlarge", ""},
    {M6g12xlarge, "m6g.12xlarge", ""},
    {M6g16xlarge, "m6g.16xlarge", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameServerGroupStatus, GameServerGroupStatus,
    {New, "NEW", ""},
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {DeleteScheduled, "DELETE_SCHEDULED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameServerHealthCheck, GameServerHealthCheck,
    {Healthy, "HEALTHY", ""},
  )

  # Additional properties, including status, that describe an EC2 instance
  # in a game server group. Instance configurations are set with game server
  # group properties (see `DescribeGameServerGroup`) and with the EC2 launch
  # template that was used when creating the game server group.
  #
  # Retrieve game server instances for a game server group by calling
  # `DescribeGameServerInstances`.
  class GameServerInstance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A developer-defined identifier for the game server group that includes
    # the game server instance. The name is unique for each Region in each
    # Amazon Web Services account.
    member game_server_group_name : ::String, "GameServerGroupName"

    # A generated unique identifier for the game server group that includes
    # the game server instance.
    member game_server_group_arn : ::String, "GameServerGroupArn"

    # The unique identifier for the instance where the game server is
    # running. This ID is available in the instance metadata. EC2 instance
    # IDs use a 17-character format, for example: `i-1234567890abcdef0`.
    member instance_id : ::String, "InstanceId"

    # Current status of the game server instance
    member instance_status : (AWS::GameLift::GameServerInstanceStatus | ::String), "InstanceStatus", converter: AWS::GameLift::Converters::GameServerInstanceStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameServerInstanceStatus, GameServerInstanceStatus,
    {Active, "ACTIVE", ""},
    {Draining, "DRAINING", ""},
    {SpotTerminating, "SPOT_TERMINATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameServerIpProtocolSupported, GameServerIpProtocolSupported,
    {IPv4, "IPv4", ""},
    {DualStack, "DUAL_STACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameServerProtectionPolicy, GameServerProtectionPolicy,
    {NoProtection, "NO_PROTECTION", ""},
    {FullProtection, "FULL_PROTECTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameServerUtilizationStatus, GameServerUtilizationStatus,
    {Available, "AVAILABLE", ""},
    {Utilized, "UTILIZED", ""},
  )

  # Properties describing a game session.
  #
  # A game session in ACTIVE status can host players. When a game session
  # ends, its status is set to `TERMINATED`.
  #
  # Amazon GameLift Servers retains a game session resource for 30 days
  # after the game session ends. You can reuse idempotency token values
  # after this time. Game session logs are retained for 14 days.
  #
  # [All APIs by
  # task](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-awssdk.html#reference-awssdk-resources-fleets)
  class GameSession
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An identifier for the game session that is unique across all regions.
    # The value is always a full ARN in the following format: For Home
    # Region game session - `arn:aws:gamelift:::gamesession//`. For Remote
    # Location game session - `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId"

    # A descriptive label that is associated with a game session. Session
    # names do not need to be unique.
    member name : ::String, "Name"

    # A unique identifier for the fleet that the game session is running on.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # associated with the GameLift fleet that this game session is running
    # on.
    member fleet_arn : ::String, "FleetArn"

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp indicating when this data object was terminated. Format
    # is a number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member termination_time : ::Time, "TerminationTime", converter: AWS::JSON::EpochSecondsConverter

    # Number of players currently in the game session.
    member current_player_session_count : ::Int32, "CurrentPlayerSessionCount"

    # The maximum number of players that can be connected simultaneously to
    # the game session.
    member maximum_player_session_count : ::Int32, "MaximumPlayerSessionCount"

    # Current status of the game session. A game session must have an
    # `ACTIVE` status to have player sessions.
    member status : (AWS::GameLift::GameSessionStatus | ::String), "Status", converter: AWS::GameLift::Converters::GameSessionStatus

    # Provides additional information about game session status.
    #
    # - `INTERRUPTED` -- The game session was hosted on an EC2 Spot instance
    #   that was reclaimed, causing the active game session to be stopped.
    # - `TRIGGERED_ON_PROCESS_TERMINATE` – The game session was stopped by
    #   calling `TerminateGameSession` with the termination mode
    #   `TRIGGER_ON_PROCESS_TERMINATE`.
    # - `FORCE_TERMINATED` – The game session was stopped by calling
    #   `TerminateGameSession` with the termination mode `FORCE_TERMINATE`.
    member status_reason : (AWS::GameLift::GameSessionStatusReason | ::String), "StatusReason", converter: AWS::GameLift::Converters::GameSessionStatusReason

    # A set of key-value pairs that can store custom data in a game session.
    # For example: `{"Key": "difficulty", "Value": "novice"}`.
    #
    # **Note:**
    #
    # - Avoid using periods (".") in property keys if you plan to search for
    #   game sessions by properties. Property keys containing periods cannot
    #   be searched and will be filtered out from search results due to
    #   search index limitations.
    # - If you use SearchGameSessions API, there is a limit of 500 game
    #   property keys across all game sessions and all fleets per region. If
    #   the limit is exceeded, there will potentially be game session
    #   entries missing from SearchGameSessions API results.
    member game_properties : ::Array(AWS::GameLift::GameProperty), "GameProperties"

    # The IP address of the game session. To connect to a Amazon GameLift
    # Servers game server, an app needs both the IP address and port number.
    member ip_address : ::String, "IpAddress"

    # The DNS identifier assigned to the instance that is running the game
    # session. Values have the following format:
    #
    # - TLS-enabled fleets: `..amazongamelift.com`.
    # - Non-TLS-enabled fleets: `ec2-.compute.amazonaws.com`. (See [Amazon
    #   EC2 Instance IP
    #   Addressing](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-instance-addressing.html#concepts-public-addresses).)
    #
    # When connecting to a game session that is running on a TLS-enabled
    # fleet, you must use the DNS name, not the IP address.
    member dns_name : ::String, "DnsName"

    # The port number for the game session. To connect to a Amazon GameLift
    # Servers game server, an app needs both the IP address and port number.
    member port : ::Int32, "Port"

    # Indicates whether the game session is accepting new players.
    member player_session_creation_policy : (AWS::GameLift::PlayerSessionCreationPolicy | ::String), "PlayerSessionCreationPolicy", converter: AWS::GameLift::Converters::PlayerSessionCreationPolicy

    # A unique identifier for a player. This ID is used to enforce a
    # resource protection policy (if one exists), that limits the number of
    # game sessions a player can create.
    member creator_id : ::String, "CreatorId"

    # A set of custom game session properties, formatted as a single string
    # value. This data is passed to a game server process with a request to
    # start a new game session. For more information, see [Start a game
    # session](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-api.html#gamelift-sdk-server-startsession).
    member game_session_data : ::String, "GameSessionData"

    # Information about the matchmaking process that resulted in the game
    # session, if matchmaking was used. Data is in JSON syntax, formatted as
    # a string. Information includes the matchmaker ID as well as player
    # attributes and team assignments. For more details on matchmaker data,
    # see [Match
    # Data](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-server.html#match-server-data).
    # Matchmaker data is updated whenever new players are added during a
    # successful backfill (see
    # [StartMatchBackfill](https://docs.aws.amazon.com/gamelift/latest/apireference/API_StartMatchBackfill.html)).
    member matchmaker_data : ::String, "MatchmakerData"

    # The fleet location where the game session is running. This value might
    # specify the fleet's home Region or a remote location. Location is
    # expressed as an Amazon Web Services Region code such as `us-west-2`.
    member location : ::String, "Location"

    # A descriptive label for the compute resource. The compute resource
    # that is hosting the game session. For EC2 fleets, this is the EC2
    # instance ID. For Container fleets, each game server container group on
    # a fleet instance is assigned a compute name. For Anywhere fleets, this
    # is the custom compute name.
    member compute_name : ::String, "ComputeName"

    # Indicates whether player gateway is available for use for this game
    # session. Note, even if a fleet has PlayerGatewayMode configured as
    # `ENABLED`, player gateway might not be available in a specific
    # location. For more information about locations where player gateway is
    # supported, see [Amazon GameLift Servers service
    # locations](https://docs.aws.amazon.com/gameliftservers/latest/developerguide/gamelift-regions.html).
    #
    # Possible values include:
    #
    # - `ENABLED` -- Player gateway is available for routing player
    #   connections for this game session.
    # - `DISABLED` -- Player gateway is not available for this game session.
    member player_gateway_status : (AWS::GameLift::PlayerGatewayStatus | ::String), "PlayerGatewayStatus", converter: AWS::GameLift::Converters::PlayerGatewayStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_id="
      @game_session_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", fleet_id="
      @fleet_id.inspect(io)
      io << ", fleet_arn="
      @fleet_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", termination_time="
      @termination_time.inspect(io)
      io << ", current_player_session_count="
      @current_player_session_count.inspect(io)
      io << ", maximum_player_session_count="
      @maximum_player_session_count.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", game_properties="
      io << "[REDACTED]"
      io << ", ip_address="
      io << "[REDACTED]"
      io << ", dns_name="
      @dns_name.inspect(io)
      io << ", port="
      io << "[REDACTED]"
      io << ", player_session_creation_policy="
      @player_session_creation_policy.inspect(io)
      io << ", creator_id="
      @creator_id.inspect(io)
      io << ", game_session_data="
      io << "[REDACTED]"
      io << ", matchmaker_data="
      io << "[REDACTED]"
      io << ", location="
      @location.inspect(io)
      io << ", compute_name="
      @compute_name.inspect(io)
      io << ", player_gateway_status="
      @player_gateway_status.inspect(io)
      io << ">"
    end
  end

  # Connection information for a new game session that is created in
  # response to a start matchmaking request. Once a match is made, the
  # FlexMatch engine creates a new game session for it. This information,
  # including the game session endpoint and player sessions for each player
  # in the original matchmaking request, is added to the matchmaking ticket.
  class GameSessionConnectionInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An identifier for the game session that is unique across all regions.
    # The value is always a full ARN in the following format: For Home
    # Region game session - `arn:aws:gamelift:::gamesession//`. For Remote
    # Location game session - `arn:aws:gamelift:::gamesession///`.
    member game_session_arn : ::String, "GameSessionArn"

    # The IP address of the game session. To connect to a Amazon GameLift
    # Servers game server, an app needs both the IP address and port number.
    member ip_address : ::String, "IpAddress"

    # The DNS identifier assigned to the instance that is running the game
    # session. Values have the following format:
    #
    # - TLS-enabled fleets: `..amazongamelift.com`.
    # - Non-TLS-enabled fleets: `ec2-.compute.amazonaws.com`. (See [Amazon
    #   EC2 Instance IP
    #   Addressing](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-instance-addressing.html#concepts-public-addresses).)
    #
    # When connecting to a game session that is running on a TLS-enabled
    # fleet, you must use the DNS name, not the IP address.
    member dns_name : ::String, "DnsName"

    # The port number for the game session. To connect to a Amazon GameLift
    # Servers game server, an app needs both the IP address and port number.
    member port : ::Int32, "Port"

    # A collection of player session IDs, one for each player ID that was
    # included in the original matchmaking request.
    member matched_player_sessions : ::Array(AWS::GameLift::MatchedPlayerSession), "MatchedPlayerSessions"

    # The current status of player gateway for the game session. Note, even
    # if a fleet has PlayerGatewayMode configured as `ENABLED`, player
    # gateway might not be available in a specific location. For more
    # information about locations where player gateway is supported, see
    # [supported
    # locations](https://docs.aws.amazon.com/gameliftservers/latest/developerguide/gamelift-regions.html).
    #
    # Possible values include:
    #
    # - `ENABLED` -- Player gateway is available for this game session.
    # - `DISABLED` -- Player gateway is not available for this game session.
    member player_gateway_status : (AWS::GameLift::PlayerGatewayStatus | ::String), "PlayerGatewayStatus", converter: AWS::GameLift::Converters::PlayerGatewayStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_arn="
      @game_session_arn.inspect(io)
      io << ", ip_address="
      io << "[REDACTED]"
      io << ", dns_name="
      @dns_name.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", matched_player_sessions="
      io << "[REDACTED]"
      io << ", player_gateway_status="
      @player_gateway_status.inspect(io)
      io << ">"
    end
  end

  # A policy that puts limits on the number of game sessions that a player
  # can create within a specified span of time. With this policy, you can
  # control players' ability to consume available resources.
  #
  # The policy is evaluated when a player tries to create a new game
  # session. On receiving a `CreateGameSession` request, Amazon GameLift
  # Servers checks that the player (identified by `CreatorId`) has created
  # fewer than the game session limit in the specified time period.
  class GameSessionCreationLimitPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A policy that puts limits on the number of game sessions that a player
    # can create within a specified span of time. With this policy, you can
    # control players' ability to consume available resources.
    #
    # The policy evaluates when a player tries to create a new game session.
    # On receiving a `CreateGameSession` request, Amazon GameLift Servers
    # checks that the player (identified by `CreatorId`) has created fewer
    # than the game session limit in the specified time period.
    member new_game_sessions_per_creator : ::Int32, "NewGameSessionsPerCreator"

    # The time span used in evaluating the resource creation limit policy.
    member policy_period_in_minutes : ::Int32, "PolicyPeriodInMinutes"

    define_shape_methods
  end

  # A game session's properties plus the protection policy currently in
  # force.
  class GameSessionDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Object that describes a game session.
    member game_session : AWS::GameLift::GameSession, "GameSession"

    # Current status of protection for the game session.
    #
    # - **NoProtection** -- The game session can be terminated during a
    #   scale-down event.
    # - **FullProtection** -- If the game session is in an `ACTIVE` status,
    #   it cannot be terminated during a scale-down event.
    member protection_policy : (AWS::GameLift::ProtectionPolicy | ::String), "ProtectionPolicy", converter: AWS::GameLift::Converters::ProtectionPolicy

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session="
      io << "[REDACTED]"
      io << ", protection_policy="
      @protection_policy.inspect(io)
      io << ">"
    end
  end

  struct GameSessionFullExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The game instance is currently full and cannot allow the requested
  # player(s) to join. Clients can retry such requests immediately or after
  # a waiting period.
  class GameSessionFullException < ServiceError
    cbor_error GameSessionFullExceptionPayload, message: message
  end

  # Represents a potential game session placement, including the full
  # details of the original placement request and the current status.
  #
  # **Note:**
  #
  # If the game session placement status is `PENDING`, the properties for
  # game session ID/ARN, region, IP address/DNS, and port aren't final. A
  # game session is not active and ready to accept players until placement
  # status reaches `FULFILLED`. When the placement is in `PENDING` status,
  # Amazon GameLift Servers may attempt to place a game session multiple
  # times before succeeding. With each attempt it creates a
  # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameSession](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameSession)
  # object and updates this placement object with the new game session
  # properties.
  class GameSessionPlacement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a game session placement.
    member placement_id : ::String, "PlacementId"

    # A descriptive label that is associated with game session queue. Queue
    # names must be unique within each Region.
    member game_session_queue_name : ::String, "GameSessionQueueName"

    # Current status of the game session placement request.
    #
    # - **PENDING** -- The placement request is in the queue waiting to be
    #   processed. Game session properties are not yet final.
    # - **FULFILLED** -- A new game session has been successfully placed.
    #   Game session properties are now final.
    # - **CANCELLED** -- The placement request was canceled.
    # - **TIMED_OUT** -- A new game session was not successfully created
    #   before the time limit expired. You can resubmit the placement
    #   request as needed.
    # - **FAILED** -- Amazon GameLift Servers is not able to complete the
    #   process of placing the game session. Common reasons are the game
    #   session terminated before the placement process was completed, or an
    #   unexpected internal error.
    member status : (AWS::GameLift::GameSessionPlacementState | ::String), "Status", converter: AWS::GameLift::Converters::GameSessionPlacementState

    # A set of key-value pairs that can store custom data in a game session.
    # For example: `{"Key": "difficulty", "Value": "novice"}`.
    #
    # **Note:**
    #
    # - Avoid using periods (".") in property keys if you plan to search for
    #   game sessions by properties. Property keys containing periods cannot
    #   be searched and will be filtered out from search results due to
    #   search index limitations.
    # - If you use SearchGameSessions API, there is a limit of 500 game
    #   property keys across all game sessions and all fleets per region. If
    #   the limit is exceeded, there will potentially be game session
    #   entries missing from SearchGameSessions API results.
    member game_properties : ::Array(AWS::GameLift::GameProperty), "GameProperties"

    # The maximum number of players that can be connected simultaneously to
    # the game session.
    member maximum_player_session_count : ::Int32, "MaximumPlayerSessionCount"

    # A descriptive label that is associated with a game session. Session
    # names do not need to be unique.
    member game_session_name : ::String, "GameSessionName"

    # An identifier for the game session that is unique across all regions.
    # The value is always a full ARN in the following format: For Home
    # Region game session - `arn:aws:gamelift:::gamesession//`. For Remote
    # Location game session - `arn:aws:gamelift:::gamesession///`. This
    # value is the same as `GameSessionArn`. This value isn't final until
    # placement status is `FULFILLED`.
    member game_session_id : ::String, "GameSessionId"

    # An identifier for the game session that is unique across all regions.
    # The value is always a full ARN in the following format: For Home
    # Region game session - `arn:aws:gamelift:::gamesession//`. For Remote
    # Location game session - `arn:aws:gamelift:::gamesession///`. This
    # value is the same as `GameSessionId`. This value isn't final until
    # placement status is `FULFILLED`.
    member game_session_arn : ::String, "GameSessionArn"

    # Name of the Region where the game session created by this placement
    # request is running. This value isn't final until placement status is
    # `FULFILLED`.
    member game_session_region : ::String, "GameSessionRegion"

    # A set of values, expressed in milliseconds, that indicates the amount
    # of latency that a player experiences when connected to a fleet
    # location (Amazon Web Services Regions or custom locations for Amazon
    # GameLift Servers Anywhere fleets).
    member player_latencies : ::Array(AWS::GameLift::PlayerLatency), "PlayerLatencies"

    # Time stamp indicating when this request was placed in the queue.
    # Format is a number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # Time stamp indicating when this request was completed, canceled, or
    # timed out.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The IP address of the game session. To connect to a Amazon GameLift
    # Servers game server, an app needs both the IP address and port number.
    # This value isn't final until placement status is `FULFILLED`.
    member ip_address : ::String, "IpAddress"

    # The DNS identifier assigned to the instance that is running the game
    # session. Values have the following format:
    #
    # - TLS-enabled fleets: `..amazongamelift.com`.
    # - Non-TLS-enabled fleets: `ec2-.compute.amazonaws.com`. (See [Amazon
    #   EC2 Instance IP
    #   Addressing](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-instance-addressing.html#concepts-public-addresses).)
    #
    # When connecting to a game session that is running on a TLS-enabled
    # fleet, you must use the DNS name, not the IP address.
    member dns_name : ::String, "DnsName"

    # The port number for the game session. To connect to a Amazon GameLift
    # Servers game server, an app needs both the IP address and port number.
    # This value isn't final until placement status is `FULFILLED`.
    member port : ::Int32, "Port"

    # A collection of information on player sessions created in response to
    # the game session placement request. These player sessions are created
    # only after a new game session is successfully placed (placement status
    # is `FULFILLED`). This information includes the player ID, provided in
    # the placement request, and a corresponding player session ID.
    member placed_player_sessions : ::Array(AWS::GameLift::PlacedPlayerSession), "PlacedPlayerSessions"

    # A set of custom game session properties, formatted as a single string
    # value. This data is passed to a game server process with a request to
    # start a new game session. For more information, see [Start a game
    # session](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-api.html#gamelift-sdk-server-startsession).
    member game_session_data : ::String, "GameSessionData"

    # Information on the matchmaking process for this game. Data is in JSON
    # syntax, formatted as a string. It identifies the matchmaking
    # configuration used to create the match, and contains data on all
    # players assigned to the match, including player attributes and team
    # assignments. For more details on matchmaker data, see [Match
    # Data](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-server.html#match-server-data).
    member matchmaker_data : ::String, "MatchmakerData"

    # An alternative priority list of locations that's included with a game
    # session placement request. When provided, the list overrides a queue's
    # location order list for this game session placement request only. The
    # list might include Amazon Web Services Regions, local zones, and
    # custom locations (for Anywhere fleets). The fallback strategy tells
    # Amazon GameLift Servers what action to take (if any) in the event that
    # it failed to place a new game session.
    member priority_configuration_override : AWS::GameLift::PriorityConfigurationOverride, "PriorityConfigurationOverride"

    # The current status of player gateway for the game session placement.
    # Note, even if a fleet has PlayerGatewayMode configured as `ENABLED`,
    # player gateway might not be available in a specific location. For more
    # information about locations where player gateway is supported, see
    # [Amazon GameLift Servers service
    # locations](https://docs.aws.amazon.com/gameliftservers/latest/developerguide/gamelift-regions.html).
    #
    # Possible values include:
    #
    # - `ENABLED` -- Player gateway is available for this game session
    #   placement.
    # - `DISABLED` -- Player gateway is not available for this game session
    #   placement.
    member player_gateway_status : (AWS::GameLift::PlayerGatewayStatus | ::String), "PlayerGatewayStatus", converter: AWS::GameLift::Converters::PlayerGatewayStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " placement_id="
      @placement_id.inspect(io)
      io << ", game_session_queue_name="
      @game_session_queue_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", game_properties="
      io << "[REDACTED]"
      io << ", maximum_player_session_count="
      @maximum_player_session_count.inspect(io)
      io << ", game_session_name="
      @game_session_name.inspect(io)
      io << ", game_session_id="
      @game_session_id.inspect(io)
      io << ", game_session_arn="
      @game_session_arn.inspect(io)
      io << ", game_session_region="
      @game_session_region.inspect(io)
      io << ", player_latencies="
      io << "[REDACTED]"
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", ip_address="
      io << "[REDACTED]"
      io << ", dns_name="
      @dns_name.inspect(io)
      io << ", port="
      io << "[REDACTED]"
      io << ", placed_player_sessions="
      io << "[REDACTED]"
      io << ", game_session_data="
      io << "[REDACTED]"
      io << ", matchmaker_data="
      io << "[REDACTED]"
      io << ", priority_configuration_override="
      @priority_configuration_override.inspect(io)
      io << ", player_gateway_status="
      @player_gateway_status.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameSessionPlacementState, GameSessionPlacementState,
    {Pending, "PENDING", ""},
    {Fulfilled, "FULFILLED", ""},
    {Cancelled, "CANCELLED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Failed, "FAILED", ""},
  )

  # Configuration for a game session placement mechanism that processes
  # requests for new game sessions. A queue can be used on its own or as
  # part of a matchmaking solution.
  class GameSessionQueue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A descriptive label that is associated with game session queue. Queue
    # names must be unique within each Region.
    member name : ::String, "Name"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers game session queue
    # resource and uniquely identifies it. ARNs are unique across all
    # Regions. Format is `arn:aws:gamelift:::gamesessionqueue/`. In a Amazon
    # GameLift Servers game session queue ARN, the resource ID matches the
    # *Name* value.
    member game_session_queue_arn : ::String, "GameSessionQueueArn"

    # The maximum time, in seconds, that a new game session placement
    # request remains in the queue. When a request exceeds this time, the
    # game session placement changes to a `TIMED_OUT` status.
    #
    # **Note:**
    #
    # The minimum value is 10 and the maximum value is 600.
    member timeout_in_seconds : ::Int32, "TimeoutInSeconds"

    # A set of policies that enforce a sliding cap on player latency when
    # processing game sessions placement requests. 	Use multiple policies to
    # gradually relax the cap over time if Amazon GameLift Servers can't
    # make a placement. 	 Policies are evaluated in order starting with the
    # lowest maximum latency value.
    member player_latency_policies : ::Array(AWS::GameLift::PlayerLatencyPolicy), "PlayerLatencyPolicies"

    # A list of fleets and/or fleet aliases that can be used to fulfill game
    # session placement requests in the queue. Destinations are identified
    # by either a fleet ARN or a fleet alias ARN, and are listed in order of
    # placement preference.
    member destinations : ::Array(AWS::GameLift::GameSessionQueueDestination), "Destinations"

    # A list of locations where a queue is allowed to place new game
    # sessions. Locations are specified in the form of Amazon Web Services
    # Region codes, such as `us-west-2`. If this parameter is not set, game
    # sessions can be placed in any queue location.
    member filter_configuration : AWS::GameLift::FilterConfiguration, "FilterConfiguration"

    # Custom settings to use when prioritizing destinations and locations
    # for game session placements. This configuration replaces the default
    # prioritization process. Priority types that are not explicitly named
    # will be automatically applied at the end of the prioritization
    # process.
    member priority_configuration : AWS::GameLift::PriorityConfiguration, "PriorityConfiguration"

    # Information that is added to all events that are related to this game
    # session queue.
    member custom_event_data : ::String, "CustomEventData"

    # An SNS topic ARN that is set up to receive game session placement
    # notifications. See [Setting up notifications for game session
    # placement](https://docs.aws.amazon.com/gamelift/latest/developerguide/queue-notification.html).
    member notification_target : ::String, "NotificationTarget"

    # An optional configuration that delivers game session placement insight
    # logs to one or more destinations of your choice. Use these logs to
    # diagnose why a game session placement is `FULFILLED`, `CANCELLED`,
    # `TIMED_OUT`, or `FAILED`, which locations were evaluated, and the
    # latency and cost factors that influenced each decision.
    member log_configuration : AWS::GameLift::GameSessionQueueLogConfiguration, "LogConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", game_session_queue_arn="
      @game_session_queue_arn.inspect(io)
      io << ", timeout_in_seconds="
      @timeout_in_seconds.inspect(io)
      io << ", player_latency_policies="
      @player_latency_policies.inspect(io)
      io << ", destinations="
      @destinations.inspect(io)
      io << ", filter_configuration="
      @filter_configuration.inspect(io)
      io << ", priority_configuration="
      @priority_configuration.inspect(io)
      io << ", custom_event_data="
      io << "[REDACTED]"
      io << ", notification_target="
      @notification_target.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ">"
    end
  end

  # A fleet or alias designated in a game session queue. Queues fulfill
  # requests for new game sessions by placing a new game session on any of
  # the queue's destinations.
  class GameSessionQueueDestination
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that is assigned to fleet or fleet
    # alias. ARNs, which include a fleet ID or alias ID and a Region name,
    # provide a unique identifier across all Regions.
    member destination_arn : ::String, "DestinationArn"

    define_shape_methods
  end

  # A configuration that delivers game session placement insight logs to one
  # or more destinations of your choice.
  class GameSessionQueueLogConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The destinations that receive game session placement insight logs for
    # the queue. You can specify up to 3 destinations. Each destination must
    # have a unique ARN.
    member delivery_destinations : ::Array(AWS::GameLift::LogDeliveryDestination), "DeliveryDestinations", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameSessionStatus, GameSessionStatus,
    {Active, "ACTIVE", ""},
    {Activating, "ACTIVATING", ""},
    {Terminated, "TERMINATED", ""},
    {Terminating, "TERMINATING", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::GameSessionStatusReason, GameSessionStatusReason,
    {Interrupted, "INTERRUPTED", ""},
    {TriggeredOnProcessTerminate, "TRIGGERED_ON_PROCESS_TERMINATE", ""},
    {ForceTerminated, "FORCE_TERMINATED", ""},
  )

  class GetComputeAccessRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet that holds the compute resource that
    # you want to connect to. You can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # A unique identifier for the compute resource that you want to connect
    # to. For an EC2 fleet, use an instance ID. For a managed container
    # fleet, use a compute name. You can retrieve a fleet's compute names by
    # calling
    # [ListCompute](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ListCompute.html).
    member compute_name : ::String, "ComputeName", required: true

    define_shape_methods
  end

  class GetComputeAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the fleet that holds the compute resource to be accessed.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    # The identifier of the compute resource to be accessed. This value
    # might be either a compute name or an instance ID.
    member compute_name : ::String, "ComputeName"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to an Amazon GameLift Servers compute resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::compute/compute-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member compute_arn : ::String, "ComputeArn"

    # A set of temporary Amazon Web Services credentials for use when
    # connecting to the compute resource with Amazon EC2 Systems Manager
    # (SSM).
    member credentials : AWS::GameLift::AwsCredentials, "Credentials"

    # The instance ID where the compute resource is running.
    member target : ::String, "Target"

    # For a managed container fleet, a list of containers on the compute.
    # Use the container runtime ID with Docker commands to connect to a
    # specific container.
    member container_identifiers : ::Array(AWS::GameLift::ContainerIdentifier), "ContainerIdentifiers"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", fleet_arn="
      @fleet_arn.inspect(io)
      io << ", compute_name="
      @compute_name.inspect(io)
      io << ", compute_arn="
      @compute_arn.inspect(io)
      io << ", credentials="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ", container_identifiers="
      @container_identifiers.inspect(io)
      io << ">"
    end
  end

  class GetComputeAuthTokenRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet that the compute is registered to.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # The name of the compute resource you are requesting the authentication
    # token for. For an Anywhere fleet compute, use the registered compute
    # name. For an EC2 fleet instance, use the instance ID.
    member compute_name : ::String, "ComputeName", required: true

    define_shape_methods
  end

  class GetComputeAuthTokenResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet that the compute is registered to.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    # The name of the compute resource that the authentication token is
    # issued to.
    member compute_name : ::String, "ComputeName"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to an Amazon GameLift Servers compute resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::compute/compute-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member compute_arn : ::String, "ComputeArn"

    # A valid temporary authentication token.
    member auth_token : ::String, "AuthToken"

    # The amount of time until the authentication token is no longer valid.
    member expiration_timestamp : ::Time, "ExpirationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetGameSessionLogUrlRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An identifier for the game session that is unique across all regions
    # to get logs for. The value is always a full ARN in the following
    # format: For Home Region game session -
    # `arn:aws:gamelift:::gamesession//`. For Remote Location game session -
    # `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId", required: true

    define_shape_methods
  end

  class GetGameSessionLogUrlResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Location of the requested game session logs, available for download.
    # This URL is valid for 15 minutes, after which S3 will reject any
    # download request using this URL. You can request a new URL any time
    # within the 14-day period that the logs are retained.
    member pre_signed_url : ::String, "PreSignedUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pre_signed_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetInstanceAccessRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet that contains the instance you want
    # to access. You can request access to instances in EC2 fleets with the
    # following statuses: `ACTIVATING`, `ACTIVE`, or `ERROR`. Use either a
    # fleet ID or an ARN value.
    #
    # **Note:**
    #
    # You can access fleets in `ERROR` status for a short period of time
    # before Amazon GameLift Servers deletes them.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # A unique identifier for the instance you want to access. You can
    # access an instance in any status.
    member instance_id : ::String, "InstanceId", required: true

    define_shape_methods
  end

  class GetInstanceAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The connection information for a fleet instance, including IP address
    # and access credentials.
    member instance_access : AWS::GameLift::InstanceAccess, "InstanceAccess"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_access="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPlayerConnectionDetailsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An identifier for the game session that is unique across all regions
    # for which to retrieve player connection details. The value is always a
    # full ARN in the following format: For Home Region game session -
    # `arn:aws:gamelift:::gamesession//`. For Remote Location game session -
    # `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId", required: true

    # **Required.**
    # List of unique identifiers for players. Connection details are
    # returned for each player in this list.
    member player_ids : ::Array(::String), "PlayerIds", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_id="
      @game_session_id.inspect(io)
      io << ", player_ids="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPlayerConnectionDetailsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An identifier for the game session that is unique across all regions
    # for which the player connection details were retrieved. The value is
    # always a full ARN in the following format: For Home Region game
    # session - `arn:aws:gamelift:::gamesession//`. For Remote Location game
    # session - `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId"

    # A collection of player connection detail objects, one for each
    # requested player.
    member player_connection_details : ::Array(AWS::GameLift::PlayerConnectionDetail), "PlayerConnectionDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_id="
      @game_session_id.inspect(io)
      io << ", player_connection_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct IdempotentParameterMismatchExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # A game session with this custom ID string already exists in this fleet.
  # Resolve this conflict before retrying this request.
  class IdempotentParameterMismatchException < ServiceError
    cbor_error IdempotentParameterMismatchExceptionPayload, message: message
  end

  # Represents a virtual computing instance that runs game server processes
  # and hosts game sessions. In Amazon GameLift Servers, one or more
  # instances make up a managed EC2 fleet.
  class Instance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet that the instance belongs to.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    # A unique identifier for the instance.
    member instance_id : ::String, "InstanceId"

    # IP address that is assigned to the instance.
    member ip_address : ::String, "IpAddress"

    # The DNS identifier assigned to the instance that is running the game
    # session. Values have the following format:
    #
    # - TLS-enabled fleets: `..amazongamelift.com`.
    # - Non-TLS-enabled fleets: `ec2-.compute.amazonaws.com`. (See [Amazon
    #   EC2 Instance IP
    #   Addressing](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-instance-addressing.html#concepts-public-addresses).)
    #
    # When connecting to a game session that is running on a TLS-enabled
    # fleet, you must use the DNS name, not the IP address.
    member dns_name : ::String, "DnsName"

    # Operating system that is running on this EC2 instance.
    #
    # **Note:**
    #
    # Amazon Linux 2 (AL2) will reach end of support on 6/30/2026. See more
    # details in the [Amazon Linux 2
    # FAQs](http://aws.amazon.com/aws.amazon.com/amazon-linux-2/faqs/). For
    # game servers that are hosted on AL2 and use server SDK version 4.x for
    # Amazon GameLift Servers, first update the game server build to server
    # SDK 5.x, and then deploy to AL2023 instances. See [Migrate to server
    # SDK version
    # 5.](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-serversdk5-migration.html)
    member operating_system : (AWS::GameLift::OperatingSystem | ::String), "OperatingSystem", converter: AWS::GameLift::Converters::OperatingSystem

    # EC2 instance type that defines the computing resources of this
    # instance.
    member type_ : (AWS::GameLift::EC2InstanceType | ::String), "Type", converter: AWS::GameLift::Converters::EC2InstanceType

    # Current status of the instance. Possible statuses include the
    # following:
    #
    # - **PENDING** -- The instance is in the process of being created and
    #   launching server processes as defined in the fleet's run-time
    #   configuration.
    # - **ACTIVE** -- The instance has been successfully created and at
    #   least one server process has successfully launched and reported back
    #   to Amazon GameLift Servers that it is ready to host a game session.
    #   The instance is now considered ready to host game sessions.
    # - **TERMINATING** -- The instance is in the process of shutting down.
    #   This may happen to reduce capacity during a scaling down event or to
    #   recycle resources in the event of a problem.
    member status : (AWS::GameLift::InstanceStatus | ::String), "Status", converter: AWS::GameLift::Converters::InstanceStatus

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The fleet location of the instance, expressed as an Amazon Web
    # Services Region code, such as `us-west-2`.
    member location : ::String, "Location"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", fleet_arn="
      @fleet_arn.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", ip_address="
      io << "[REDACTED]"
      io << ", dns_name="
      @dns_name.inspect(io)
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ">"
    end
  end

  # Information and credentials that you can use to remotely connect to an
  # instance in an EC2 managed fleet. This data type is returned in response
  # to a call to
  # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetInstanceAccess](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetInstanceAccess).
  class InstanceAccess
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet containing the instance to be
    # accessed.
    member fleet_id : ::String, "FleetId"

    # A unique identifier for the instance to be accessed.
    member instance_id : ::String, "InstanceId"

    # IP address assigned to the instance.
    member ip_address : ::String, "IpAddress"

    # Operating system that is running on the instance.
    member operating_system : (AWS::GameLift::OperatingSystem | ::String), "OperatingSystem", converter: AWS::GameLift::Converters::OperatingSystem

    # Security credentials that are required to access the instance.
    member credentials : AWS::GameLift::InstanceCredentials, "Credentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", ip_address="
      io << "[REDACTED]"
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A set of credentials that allow remote access to an instance in an EC2
  # managed fleet. These credentials are returned in response to a call to
  # [https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetInstanceAccess](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetInstanceAccess),
  # which requests access for instances that are running game servers with
  # the Amazon GameLift Servers server SDK version 4.x or earlier.
  class InstanceCredentials
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A user name for logging in.
    member user_name : ::String, "UserName"

    # Secret string. For Windows instances, the secret is a password for use
    # with Windows Remote Desktop. For Linux instances, it's a private key
    # for use with SSH.
    member secret : ::String, "Secret"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_name="
      io << "[REDACTED]"
      io << ", secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An allowed instance type for a game server group. All game server groups
  # must have at least two instance types defined for it. Amazon GameLift
  # Servers FleetIQ periodically evaluates each defined instance type for
  # viability. It then updates the Auto Scaling group with the list of
  # viable instance types.
  class InstanceDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An Amazon EC2 instance type designation.
    member instance_type : (AWS::GameLift::GameServerGroupInstanceType | ::String), "InstanceType", converter: AWS::GameLift::Converters::GameServerGroupInstanceType, required: true

    # Instance weighting that indicates how much this instance type
    # contributes to the total capacity of a game server group. Instance
    # weights are used by Amazon GameLift Servers FleetIQ to calculate the
    # instance type's cost per unit hour and better identify the most
    # cost-effective options. For detailed information on weighting instance
    # capacity, see [Instance
    # Weighting](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-instance-weighting.html)
    # in the *Amazon Elastic Compute Cloud Auto Scaling User Guide*. Default
    # value is "1".
    member weighted_capacity : ::String, "WeightedCapacity"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::InstanceRoleCredentialsProvider, InstanceRoleCredentialsProvider,
    {SharedCredentialFile, "SHARED_CREDENTIAL_FILE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::InstanceStatus, InstanceStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Terminating, "TERMINATING", ""},
  )

  struct InternalServiceExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service encountered an unrecoverable internal failure while
  # processing the request. Clients can retry such requests immediately or
  # after a waiting period.
  class InternalServiceException < ServiceError
    cbor_error InternalServiceExceptionPayload, message: message
  end

  struct InvalidFleetStatusExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a resource associated with the request and/or the fleet. Resolve the
  # conflict before retrying.
  class InvalidFleetStatusException < ServiceError
    cbor_error InvalidFleetStatusExceptionPayload, message: message
  end

  struct InvalidGameSessionStatusExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a resource associated with the request and/or the game instance. Resolve
  # the conflict before retrying.
  class InvalidGameSessionStatusException < ServiceError
    cbor_error InvalidGameSessionStatusExceptionPayload, message: message
  end

  struct InvalidRequestExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more parameter values in the request are invalid. Correct the
  # invalid parameter values before retrying.
  class InvalidRequestException < ServiceError
    cbor_error InvalidRequestExceptionPayload, message: message
  end

  # A range of IP addresses and port settings that allow inbound traffic to
  # connect to processes on an instance in a fleet. Processes are assigned
  # an IP address/port number combination, which must fall into the fleet's
  # allowed ranges.
  #
  # For Amazon GameLift Servers Realtime fleets, Amazon GameLift Servers
  # automatically opens two port ranges, one for TCP messaging and one for
  # UDP.
  class IpPermission
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A starting value for a range of allowed port numbers.
    #
    # For fleets using Linux builds, only ports `22` and `1026-60000` are
    # valid.
    #
    # For fleets using Windows builds, only ports `1026-60000` are valid.
    member from_port : ::Int32, "FromPort", required: true

    # **Required.**
    # An ending value for a range of allowed port numbers. Port numbers are
    # end-inclusive. This value must be equal to or greater than `FromPort`.
    #
    # For fleets using Linux builds, only ports `22` and `1026-60000` are
    # valid.
    #
    # For fleets using Windows builds, only ports `1026-60000` are valid.
    member to_port : ::Int32, "ToPort", required: true

    # **Required.**
    # A range of allowed IP addresses. This value must be expressed in CIDR
    # notation. Example: "`000.000.000.000/[subnet mask]`" or optionally the
    # shortened version "`0.0.0.0/[subnet mask]`".
    member ip_range : ::String, "IpRange", required: true

    # **Required.**
    # The network communication protocol used by the fleet.
    member protocol : (AWS::GameLift::IpProtocol | ::String), "Protocol", converter: AWS::GameLift::Converters::IpProtocol, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " from_port="
      io << "[REDACTED]"
      io << ", to_port="
      io << "[REDACTED]"
      io << ", ip_range="
      io << "[REDACTED]"
      io << ", protocol="
      @protocol.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::IpProtocol, IpProtocol,
    {Tcp, "TCP", ""},
    {Udp, "UDP", ""},
  )

  # An Amazon Elastic Compute Cloud launch template that contains
  # configuration settings and game server code to be deployed to all
  # instances in a game server group. The launch template is specified when
  # creating a new game server group.
  class LaunchTemplateSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for an existing Amazon EC2 launch template.
    member launch_template_id : ::String, "LaunchTemplateId"

    # A readable identifier for an existing Amazon EC2 launch template.
    member launch_template_name : ::String, "LaunchTemplateName"

    # The version of the Amazon EC2 launch template to use. If no version is
    # specified, the default version will be used. With Amazon EC2, you can
    # specify a default version for a launch template. If none is set, the
    # default is the first version created.
    member version : ::String, "Version"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation would cause the resource to exceed the allowed
  # service limit. Resolve the issue before retrying.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  # A set of Linux capabilities that are added to a container's default
  # Docker configuration for a container defined in the
  # [ContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html).
  # For more detailed information about these Linux capabilities, see the
  # [capabilities(7)](https://man7.org/linux/man-pages/man7/capabilities.7.html)
  # Linux manual page.
  #
  # **Modifying capabilities on an existing container:** To remove a
  # capability, update the `Include` list with only the needed capabilities.
  # To revert back to default capabilities, omit `LinuxCapabilities` within
  # the ContainerDefinition.
  #
  # **Part of:**
  # [GameServerContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinition.html),
  # [GameServerContainerDefinitionInput](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinitionInput.html),
  # [SupportContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinition.html),
  # [SupportContainerDefinitionInput](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinitionInput.html)
  #
  # **Returned by:**
  # [CreateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_CreateContainerGroupDefinition.html),
  # [DescribeContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeContainerGroupDefinition.html),
  # [ListContainerGroupDefinitions](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ListContainerGroupDefinitions.html),
  # [ListContainerGroupDefinitionVersions](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ListContainerGroupDefinitionVersions.html),
  # [UpdateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateContainerGroupDefinition.html)
  class LinuxCapabilities
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of Linux capabilities to add to the container's default
    # configuration. Specify each capability as a string from the set of
    # supported capability names (for example, `NET_BIND_SERVICE` or
    # `SYS_PTRACE`).
    member include_ : ::Array((AWS::GameLift::LinuxCapability | ::String)), "Include", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::LinuxCapability)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::LinuxCapability, LinuxCapability,
    {AuditControl, "AUDIT_CONTROL", ""},
    {AuditWrite, "AUDIT_WRITE", ""},
    {BlockSuspend, "BLOCK_SUSPEND", ""},
    {Chown, "CHOWN", ""},
    {DacOverride, "DAC_OVERRIDE", ""},
    {DacReadSearch, "DAC_READ_SEARCH", ""},
    {Fowner, "FOWNER", ""},
    {Fsetid, "FSETID", ""},
    {IpcLock, "IPC_LOCK", ""},
    {IpcOwner, "IPC_OWNER", ""},
    {Kill, "KILL", ""},
    {Lease, "LEASE", ""},
    {LinuxImmutable, "LINUX_IMMUTABLE", ""},
    {MacAdmin, "MAC_ADMIN", ""},
    {MacOverride, "MAC_OVERRIDE", ""},
    {Mknod, "MKNOD", ""},
    {NetAdmin, "NET_ADMIN", ""},
    {NetBindService, "NET_BIND_SERVICE", ""},
    {NetBroadcast, "NET_BROADCAST", ""},
    {NetRaw, "NET_RAW", ""},
    {Setfcap, "SETFCAP", ""},
    {Setgid, "SETGID", ""},
    {Setpcap, "SETPCAP", ""},
    {Setuid, "SETUID", ""},
    {SysAdmin, "SYS_ADMIN", ""},
    {SysBoot, "SYS_BOOT", ""},
    {SysChroot, "SYS_CHROOT", ""},
    {SysModule, "SYS_MODULE", ""},
    {SysNice, "SYS_NICE", ""},
    {SysPacct, "SYS_PACCT", ""},
    {SysPtrace, "SYS_PTRACE", ""},
    {SysRawio, "SYS_RAWIO", ""},
    {SysResource, "SYS_RESOURCE", ""},
    {SysTime, "SYS_TIME", ""},
    {SysTtyConfig, "SYS_TTY_CONFIG", ""},
    {Syslog, "SYSLOG", ""},
    {WakeAlarm, "WAKE_ALARM", ""},
  )

  class ListAliasesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The routing type to filter results on. Use this parameter to retrieve
    # only aliases with a certain routing type. To retrieve all aliases,
    # leave this parameter empty.
    #
    # Possible routing types include the following:
    #
    # - **SIMPLE** -- The alias resolves to one specific fleet. Use this
    #   type when routing to active fleets.
    # - **TERMINAL** -- The alias does not resolve to a fleet but instead
    #   can be used to display a message to the user. A terminal alias
    #   throws a TerminalRoutingStrategyException with the
    #   [RoutingStrategy](https://docs.aws.amazon.com/gamelift/latest/apireference/API_RoutingStrategy.html)
    #   message embedded.
    member routing_strategy_type : (AWS::GameLift::RoutingStrategyType | ::String), "RoutingStrategyType", converter: AWS::GameLift::Converters::RoutingStrategyType

    # A descriptive label that is associated with an alias. Alias names do
    # not need to be unique.
    member name : ::String, "Name"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAliasesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of alias resources that match the request parameters.
    member aliases : ::Array(AWS::GameLift::Alias), "Aliases"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBuildsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Build status to filter results by. To retrieve all builds, leave this
    # parameter empty.
    #
    # Possible build statuses include the following:
    #
    # - **INITIALIZED** -- A new build has been defined, but no files have
    #   been uploaded. You cannot create fleets for builds that are in this
    #   status. When a build is successfully created, the build status is
    #   set to this value.
    # - **READY** -- The game build has been successfully uploaded. You can
    #   now create new fleets for this build.
    # - **FAILED** -- The game build upload failed. You cannot create new
    #   fleets for this build.
    member status : (AWS::GameLift::BuildStatus | ::String), "Status", converter: AWS::GameLift::Converters::BuildStatus

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBuildsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of build resources that match the request.
    member builds : ::Array(AWS::GameLift::Build), "Builds"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListComputeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to retrieve compute resources for.
    member fleet_id : ::String, "FleetId", required: true

    # The name of a location to retrieve compute resources for. For an
    # Amazon GameLift Servers Anywhere fleet, use a custom location. For a
    # managed fleet, provide a Amazon Web Services Region or Local Zone code
    # (for example: `us-west-2` or `us-west-2-lax-1`).
    member location : ::String, "Location"

    # For computes in a managed container fleet, the name of the deployed
    # container group definition.
    member container_group_definition_name : ::String, "ContainerGroupDefinitionName"

    # The status of computes in a managed container fleet, based on the
    # success of the latest update deployment.
    #
    # - `ACTIVE` -- The compute is deployed with the correct container
    #   definitions. It is ready to process game servers and host game
    #   sessions.
    # - `IMPAIRED` -- An update deployment to the compute failed, and the
    #   compute is deployed with incorrect container definitions.
    member compute_status : (AWS::GameLift::ListComputeInputStatus | ::String), "ComputeStatus", converter: AWS::GameLift::Converters::ListComputeInputStatus

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ListComputeInputStatus, ListComputeInputStatus,
    {Active, "ACTIVE", ""},
    {Impaired, "IMPAIRED", ""},
  )

  class ListComputeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of compute resources in the specified fleet.
    member compute_list : ::Array(AWS::GameLift::Compute), "ComputeList"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " compute_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListContainerFleetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The container group definition to filter the list on. Use this
    # parameter to retrieve only those fleets that use the specified
    # container group definition. You can specify the container group
    # definition's name to get fleets with the latest versions.
    # Alternatively, provide an ARN value to get fleets with a specific
    # version number.
    member container_group_definition_name : ::String, "ContainerGroupDefinitionName"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContainerFleetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of container fleet objects for all fleets that match the
    # request criteria.
    member container_fleets : ::Array(AWS::GameLift::ContainerFleet), "ContainerFleets"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_fleets="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListContainerGroupDefinitionVersionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the container group definition to retrieve
    # properties for. You can use either the `Name` or `ARN` value.
    member name : ::String, "Name", required: true

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContainerGroupDefinitionVersionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A result set of container group definitions that match the request.
    member container_group_definitions : ::Array(AWS::GameLift::ContainerGroupDefinition), "ContainerGroupDefinitions"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_group_definitions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListContainerGroupDefinitionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of container group to retrieve. Container group type
    # determines how Amazon GameLift Servers deploys the container group on
    # each fleet instance.
    member container_group_type : (AWS::GameLift::ContainerGroupType | ::String), "ContainerGroupType", converter: AWS::GameLift::Converters::ContainerGroupType

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContainerGroupDefinitionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A result set of container group definitions that match the request.
    member container_group_definitions : ::Array(AWS::GameLift::ContainerGroupDefinition), "ContainerGroupDefinitions"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_group_definitions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListFleetDeploymentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the container fleet. You can use either the
    # fleet ID or ARN value.
    member fleet_id : ::String, "FleetId"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFleetDeploymentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The requested deployment information.
    member fleet_deployments : ::Array(AWS::GameLift::FleetDeployment), "FleetDeployments"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFleetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the build to request fleets for. Use this
    # parameter to return only fleets using a specified build. Use either
    # the build ID or ARN value.
    member build_id : ::String, "BuildId"

    # A unique identifier for the Realtime script to request fleets for. Use
    # this parameter to return only fleets using a specified script. Use
    # either the script ID or ARN value.
    member script_id : ::String, "ScriptId"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFleetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A set of fleet IDs that match the list request.
    member fleet_ids : ::Array(::String), "FleetIds"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGameServerGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The game server groups' limit.
    member limit : ::Int32, "Limit"

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGameServerGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The game server groups' game server groups.
    member game_server_groups : ::Array(AWS::GameLift::GameServerGroup), "GameServerGroups"

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGameServersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An identifier for the game server group to retrieve a list of game
    # servers from. Use either the name or ARN value.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # Indicates how to sort the returned data based on game server
    # registration timestamp. Use `ASCENDING` to retrieve oldest game
    # servers first, or use `DESCENDING` to retrieve newest game servers
    # first. If this parameter is left empty, game servers are returned in
    # no particular order.
    member sort_order : (AWS::GameLift::SortOrder | ::String), "SortOrder", converter: AWS::GameLift::Converters::SortOrder

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGameServersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of game server objects that match the request.
    member game_servers : ::Array(AWS::GameLift::GameServer), "GameServers"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_servers="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListLocationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the list for `AWS` or `CUSTOM` locations. Use this parameter
    # to narrow down results to only Amazon Web Services-managed locations
    # (Amazon EC2 or container) or only your custom locations (such as an
    # Amazon GameLift Servers Anywhere fleet).
    member filters : ::Array((AWS::GameLift::LocationFilter | ::String)), "Filters", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::LocationFilter)

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLocationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of locations, including both Amazon Web Services and
    # custom locations. Each location includes a name and ping beacon
    # information that can be used to measure network latency between player
    # devices and the location.
    member locations : ::Array(AWS::GameLift::LocationModel), "Locations"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListScriptsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListScriptsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A set of properties describing the requested script.
    member scripts : ::Array(AWS::GameLift::Script), "Scripts"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that uniquely identifies the Amazon GameLift Servers resource that you
    # want to retrieve tags for. Amazon GameLift Servers includes resource
    # ARNs in the data object for the resource. You can retrieve the ARN by
    # calling a `List` or `Describe` operation for the resource type.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The collection of tags assigned to the resource.
    member tags : ::Array(AWS::GameLift::Tag), "Tags"

    define_shape_methods
  end

  # Details about a location in a multi-location fleet.
  class LocationAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A fleet location and its current life-cycle state.
    member location_state : AWS::GameLift::LocationState, "LocationState"

    # A list of fleet actions that have been suspended in the fleet
    # location.
    member stopped_actions : ::Array((AWS::GameLift::FleetAction | ::String)), "StoppedActions", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::FleetAction)

    # The status of fleet activity updates to the location. The status
    # `PENDING_UPDATE` indicates that `StopFleetActions` or
    # `StartFleetActions` has been requested but the update has not yet been
    # completed for the location.
    member update_status : (AWS::GameLift::LocationUpdateStatus | ::String), "UpdateStatus", converter: AWS::GameLift::Converters::LocationUpdateStatus

    define_shape_methods
  end

  # A remote location where a multi-location fleet can deploy game servers
  # for game hosting.
  class LocationConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An Amazon Web Services Region code, such as `us-west-2`. For a list of
    # supported Regions and Local Zones, see [Amazon GameLift Servers
    # service
    # locations](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-regions.html)
    # for managed hosting.
    member location : ::String, "Location", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::LocationFilter, LocationFilter,
    {Aws, "AWS", ""},
    {Custom, "CUSTOM", ""},
  )

  # Properties of a location, which can include its name, ARN (for custom
  # locations), and ping beacon information.
  class LocationModel
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The location's name.
    member location_name : ::String, "LocationName"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a custom location resource and uniquely identifies
    # it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::location/location-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member location_arn : ::String, "LocationArn"

    # Information about the UDP ping beacon for this location. Ping beacons
    # are fixed endpoints that you can use to measure network latency
    # between a player device and an Amazon GameLift Servers hosting
    # location.
    member ping_beacon : AWS::GameLift::PingBeacon, "PingBeacon"

    define_shape_methods
  end

  # A fleet location and its life-cycle state. A location state object might
  # be used to describe a fleet's remote location or home Region. Life-cycle
  # state tracks the progress of launching the first instance in a new
  # location and preparing it for game hosting, and then removing all
  # instances and deleting the location from the fleet.
  #
  # - **NEW** -- A new fleet location has been defined and desired instances
  #   is set to 1.
  # - **DOWNLOADING/VALIDATING/BUILDING/ACTIVATING** -- Amazon GameLift
  #   Servers is setting up the new fleet location, creating new instances
  #   with the game build or Realtime script and starting server processes.
  # - **ACTIVE** -- Hosts can now accept game sessions.
  # - **ERROR** -- An error occurred when downloading, validating, building,
  #   or activating the fleet location.
  # - **DELETING** -- Hosts are responding to a delete fleet location
  #   request.
  # - **TERMINATED** -- The fleet location no longer exists.
  # - **NOT_FOUND** -- The fleet location was not found. This could be
  #   because the custom location was removed or not created.
  class LocationState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The fleet location, expressed as an Amazon Web Services Region code
    # such as `us-west-2`.
    member location : ::String, "Location"

    # The life-cycle status of a fleet location.
    member status : (AWS::GameLift::FleetStatus | ::String), "Status", converter: AWS::GameLift::Converters::FleetStatus

    # The current status of player gateway in this location for this fleet.
    # Note, even if a fleet has PlayerGatewayMode configured as `ENABLED`,
    # player gateway might not be available in a specific location. For more
    # information about locations where player gateway is supported, see
    # [Amazon GameLift Servers service
    # locations](https://docs.aws.amazon.com/gameliftservers/latest/developerguide/gamelift-regions.html).
    #
    # Possible values include:
    #
    # - `ENABLED` -- Player gateway is available for this fleet location.
    # - `DISABLED` -- Player gateway is not available for this fleet
    #   location.
    member player_gateway_status : (AWS::GameLift::PlayerGatewayStatus | ::String), "PlayerGatewayStatus", converter: AWS::GameLift::Converters::PlayerGatewayStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::LocationUpdateStatus, LocationUpdateStatus,
    {PendingUpdate, "PENDING_UPDATE", ""},
  )

  # For a multi-location container fleet, describes the progress of a
  # deployment across all fleet locations.
  class LocationalDeployment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of fleet deployment activity in the location.
    #
    # - `IN_PROGRESS` -- The deployment is in progress in the location. This
    #   status covers validation as well as the replacement of the
    #   location's containers.
    # - `IMPAIRED` -- The deployment failed validation in the location, and
    #   the location kept the containers that failed validation so that you
    #   can inspect them. A location reaches this status when the
    #   deployment's impairment strategy is `MAINTAIN`.
    # - `COMPLETE` -- The deployment has completed successfully in the
    #   location.
    # - `ROLLBACK_IN_PROGRESS` -- The deployment failed and rollback has
    #   been initiated in the location. A location reaches this status when
    #   the deployment's impairment strategy is `ROLLBACK`.
    # - `ROLLBACK_COMPLETE` -- The deployment failed and rollback has been
    #   completed in the location. The location is running the configuration
    #   from the last successful deployment.
    # - `CANCELLED` -- The deployment was cancelled because a new deployment
    #   started for the same fleet.
    member deployment_status : (AWS::GameLift::DeploymentStatus | ::String), "DeploymentStatus", converter: AWS::GameLift::Converters::DeploymentStatus

    define_shape_methods
  end

  # A method for collecting container logs for the fleet. Amazon GameLift
  # Servers saves all standard output for each container in logs, including
  # game session logs. You can select from the following methods:
  class LogConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of log collection to use for a fleet.
    #
    # - `CLOUDWATCH` -- (default value) Send logs to an Amazon CloudWatch
    #   log group that you define. Each container emits a log stream, which
    #   is organized in the log group.
    # - `S3` -- Store logs in an Amazon S3 bucket that you define. This
    #   bucket must reside in the fleet's home Amazon Web Services Region.
    # - `NONE` -- Don't collect container logs.
    member log_destination : (AWS::GameLift::LogDestination | ::String), "LogDestination", converter: AWS::GameLift::Converters::LogDestination

    # If log destination is `S3`, logs are sent to the specified Amazon S3
    # bucket name.
    member s3_bucket_name : ::String, "S3BucketName"

    # If log destination is `CLOUDWATCH`, logs are sent to the specified log
    # group in Amazon CloudWatch.
    member log_group_arn : ::String, "LogGroupArn"

    define_shape_methods
  end

  # A single destination that receives game session placement insight logs
  # for a game session queue.
  #
  # **Note:**
  #
  # Amazon CloudWatch Logs vended log charges apply to each destination.
  # Amazon S3 and Amazon Data Firehose destinations also incur their own
  # service charges. For more information, see [Amazon CloudWatch
  # Pricing](http://aws.amazon.com/cloudwatch/pricing/).
  class LogDeliveryDestination
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of Amazon Web Services resource that receives the game
    # session placement insight logs. This value is required. Valid values
    # are:
    #
    # - `CLOUDWATCH` -- an Amazon CloudWatch Logs log group.
    # - `S3` -- an Amazon S3 bucket.
    # - `FIREHOSE` -- an Amazon Data Firehose delivery stream.
    member log_destination : (AWS::GameLift::LogDeliveryDestinationType | ::String), "LogDestination", converter: AWS::GameLift::Converters::LogDeliveryDestinationType, required: true

    # The Amazon Resource Name (ARN) of the resource that receives the game
    # session placement insight logs. This resource must match the type that
    # you specify in `LogDestination`. This value is required for `FIREHOSE`
    # destinations. For `CLOUDWATCH` and `S3`, you can omit this value;
    # Amazon GameLift Servers then creates a destination resource of the
    # specified type on your behalf.
    member destination_arn : ::String, "DestinationArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::LogDeliveryDestinationType, LogDeliveryDestinationType,
    {Cloudwatch, "CLOUDWATCH", ""},
    {S3, "S3", ""},
    {Firehose, "FIREHOSE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::LogDestination, LogDestination,
    {None, "NONE", ""},
    {Cloudwatch, "CLOUDWATCH", ""},
    {S3, "S3", ""},
  )

  # Use ManagedCapacityConfiguration with the "SCALE_TO_AND_FROM_ZERO"
  # ZeroCapacityStrategy to enable Amazon GameLift Servers to fully manage
  # the MinSize value, switching between 0 and 1 based on game session
  # activity. This is ideal for eliminating compute costs during periods of
  # no game activity. It is particularly beneficial during development when
  # you're away from your desk, iterating on builds for extended periods, in
  # production environments serving low-traffic locations, or for games with
  # long, predictable downtime windows. By automatically managing capacity
  # between 0 and 1 instances, you avoid paying for idle instances while
  # maintaining the ability to serve game sessions when demand arrives. Note
  # that while scale-out is triggered immediately upon receiving a game
  # session request, actual game session availability depends on your server
  # process startup time, so this approach works best with multi-location
  # Fleets where cold-start latency is tolerable. With a "MANUAL"
  # ZeroCapacityStrategy Amazon GameLift Servers will not modify Fleet
  # MinSize values automatically and will not scale out from zero instances
  # in response to game sessions.
  class ManagedCapacityConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The strategy Amazon GameLift Servers will use to automatically scale
    # your capacity to and from zero instances in response to game session
    # activity. Game session activity refers to any active running sessions
    # or game session requests.
    #
    # Possible ZeroCapacityStrategy types include:
    #
    # - **MANUAL** -- (default value) Amazon GameLift Servers will not
    #   update capacity to and from zero on your behalf.
    # - **SCALE_TO_AND_FROM_ZERO** -- Amazon GameLift Servers will
    #   automatically scale out MinSize and DesiredInstances from 0 to 1 in
    #   response to a game session request, and will scale in MinSize and
    #   DesiredInstances to 0 after a period with no game session activity.
    #   The duration of this scale in period can be configured using
    #   ScaleInAfterInactivityMinutes.
    member zero_capacity_strategy : (AWS::GameLift::ZeroCapacityStrategy | ::String), "ZeroCapacityStrategy", converter: AWS::GameLift::Converters::ZeroCapacityStrategy

    # Length of time, in minutes, that Amazon GameLift Servers will wait
    # before scaling in your MinSize and DesiredInstances to 0 after a
    # period with no game session activity. Default: 30 minutes.
    member scale_in_after_inactivity_minutes : ::Int32, "ScaleInAfterInactivityMinutes"

    define_shape_methods
  end

  # Represents a new player session that is created as a result of a
  # successful FlexMatch match. A successful match automatically creates new
  # player sessions for every player ID in the original matchmaking request.
  #
  # When players connect to the match's game session, they must include both
  # player ID and player session ID in order to claim their assigned player
  # slot.
  class MatchedPlayerSession
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a player
    member player_id : ::String, "PlayerId"

    # A unique identifier for a player session. PlayerSessionId will only be
    # populated for player sessions that are in ACTIVE or RESERVED status
    # when the ticket is completed.
    member player_session_id : ::String, "PlayerSessionId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " player_id="
      io << "[REDACTED]"
      io << ", player_session_id="
      @player_session_id.inspect(io)
      io << ">"
    end
  end

  # Guidelines for use with FlexMatch to match players into games. All
  # matchmaking requests must specify a matchmaking configuration.
  class MatchmakingConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the matchmaking configuration. This name is
    # used to identify the configuration associated with a matchmaking
    # request or ticket.
    member name : ::String, "Name"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers matchmaking
    # configuration resource and uniquely identifies it. ARNs are unique
    # across all Regions. Format is
    # `arn:aws:gamelift:::matchmakingconfiguration/`. In a Amazon GameLift
    # Servers configuration ARN, the resource ID matches the *Name* value.
    member configuration_arn : ::String, "ConfigurationArn"

    # A descriptive label that is associated with matchmaking configuration.
    member description : ::String, "Description"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers game session queue
    # resource and uniquely identifies it. ARNs are unique across all
    # Regions. Format is `arn:aws:gamelift:::gamesessionqueue/`. Queues can
    # be located in any Region. Queues are used to start new Amazon GameLift
    # Servers-hosted game sessions for matches that are created with this
    # matchmaking configuration. This property is not set when
    # `FlexMatchMode` is set to `STANDALONE`.
    member game_session_queue_arns : ::Array(::String), "GameSessionQueueArns"

    # The maximum duration, in seconds, that a matchmaking ticket can remain
    # in process before timing out. Requests that fail due to timing out can
    # be resubmitted as needed.
    member request_timeout_seconds : ::Int32, "RequestTimeoutSeconds"

    # The length of time (in seconds) to wait for players to accept a
    # proposed match, if acceptance is required. If any player rejects the
    # match or fails to accept before the timeout, the ticket continues to
    # look for an acceptable match.
    member acceptance_timeout_seconds : ::Int32, "AcceptanceTimeoutSeconds"

    # A flag that indicates whether a match that was created with this
    # configuration must be accepted by the matched players. To require
    # acceptance, set to TRUE. When this option is enabled, matchmaking
    # tickets use the status `REQUIRES_ACCEPTANCE` to indicate when a
    # completed potential match is waiting for player acceptance.
    member acceptance_required : ::Bool, "AcceptanceRequired"

    # A unique identifier for the matchmaking rule set to use with this
    # configuration. A matchmaking configuration can only use rule sets that
    # are defined in the same Region.
    member rule_set_name : ::String, "RuleSetName"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # associated with the GameLift matchmaking rule set resource that this
    # configuration uses.
    member rule_set_arn : ::String, "RuleSetArn"

    # An SNS topic ARN that is set up to receive matchmaking notifications.
    member notification_target : ::String, "NotificationTarget"

    # The number of player slots in a match to keep open for future players.
    # For example, if the configuration's rule set specifies a match for a
    # single 12-person team, and the additional player count is set to 2,
    # only 10 players are selected for the match. This parameter is not used
    # when `FlexMatchMode` is set to `STANDALONE`.
    member additional_player_count : ::Int32, "AdditionalPlayerCount"

    # Information to attach to all events related to the matchmaking
    # configuration.
    member custom_event_data : ::String, "CustomEventData"

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A set of key-value pairs that can store custom data in a game session.
    # For example: `{"Key": "difficulty", "Value": "novice"}`. This
    # information is added to the new `GameSession` object that is created
    # for a successful match. This parameter is not used when
    # `FlexMatchMode` is set to `STANDALONE`.
    #
    # **Note:**
    #
    # - Avoid using periods (".") in property keys if you plan to search for
    #   game sessions by properties. Property keys containing periods cannot
    #   be searched and will be filtered out from search results due to
    #   search index limitations.
    # - If you use SearchGameSessions API, there is a limit of 500 game
    #   property keys across all game sessions and all fleets per region. If
    #   the limit is exceeded, there will potentially be game session
    #   entries missing from SearchGameSessions API results.
    member game_properties : ::Array(AWS::GameLift::GameProperty), "GameProperties"

    # A set of custom game session properties, formatted as a single string
    # value. This data is passed to a game server process with a request to
    # start a new game session. For more information, see [Start a game
    # session](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-api.html#gamelift-sdk-server-startsession).
    # This information is added to the new `GameSession` object that is
    # created for a successful match. This parameter is not used when
    # `FlexMatchMode` is set to `STANDALONE`.
    member game_session_data : ::String, "GameSessionData"

    # The method used to backfill game sessions created with this
    # matchmaking configuration. MANUAL indicates that the game makes
    # backfill requests or does not use the match backfill feature.
    # AUTOMATIC indicates that GameLift creates backfill requests whenever a
    # game session has one or more open slots. Learn more about manual and
    # automatic backfill in [Backfill existing games with
    # FlexMatch](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-backfill.html).
    # Automatic backfill is not available when `FlexMatchMode` is set to
    # `STANDALONE`.
    member backfill_mode : (AWS::GameLift::BackfillMode | ::String), "BackfillMode", converter: AWS::GameLift::Converters::BackfillMode

    # Indicates whether this matchmaking configuration is being used with
    # Amazon GameLift Servers hosting or as a standalone matchmaking
    # solution.
    #
    # - **STANDALONE** - FlexMatch forms matches and returns match
    #   information, including players and team assignments, in a
    #   [MatchmakingSucceeded](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-events.html#match-events-matchmakingsucceeded)
    #   event.
    # - **WITH_QUEUE** - FlexMatch forms matches and uses the specified
    #   Amazon GameLift Servers queue to start a game session for the match.
    member flex_match_mode : (AWS::GameLift::FlexMatchMode | ::String), "FlexMatchMode", converter: AWS::GameLift::Converters::FlexMatchMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", configuration_arn="
      @configuration_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", game_session_queue_arns="
      @game_session_queue_arns.inspect(io)
      io << ", request_timeout_seconds="
      @request_timeout_seconds.inspect(io)
      io << ", acceptance_timeout_seconds="
      @acceptance_timeout_seconds.inspect(io)
      io << ", acceptance_required="
      @acceptance_required.inspect(io)
      io << ", rule_set_name="
      @rule_set_name.inspect(io)
      io << ", rule_set_arn="
      @rule_set_arn.inspect(io)
      io << ", notification_target="
      @notification_target.inspect(io)
      io << ", additional_player_count="
      @additional_player_count.inspect(io)
      io << ", custom_event_data="
      io << "[REDACTED]"
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", game_properties="
      io << "[REDACTED]"
      io << ", game_session_data="
      io << "[REDACTED]"
      io << ", backfill_mode="
      @backfill_mode.inspect(io)
      io << ", flex_match_mode="
      @flex_match_mode.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::MatchmakingConfigurationStatus, MatchmakingConfigurationStatus,
    {Cancelled, "CANCELLED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Placing, "PLACING", ""},
    {Queued, "QUEUED", ""},
    {RequiresAcceptance, "REQUIRES_ACCEPTANCE", ""},
    {Searching, "SEARCHING", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # Set of rule statements, used with FlexMatch, that determine how to build
  # your player matches. Each rule set describes a type of group to be
  # created and defines the parameters for acceptable player matches.
  #
  # A rule set may define the following elements for a match. For detailed
  # information and examples showing how to construct a rule set, see [Build
  # a FlexMatch rule
  # set](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-rulesets.html).
  #
  # - Teams -- Required. A rule set must define one or multiple teams for
  #   the match and set minimum and maximum team sizes. For example, a rule
  #   set might describe a 4x4 match that requires all eight slots to be
  #   filled.
  # - Player attributes -- Optional. These attributes specify a set of
  #   player characteristics to evaluate when looking for a match.
  #   Matchmaking requests that use a rule set with player attributes must
  #   provide the corresponding attribute values. For example, an attribute
  #   might specify a player's skill or level.
  # - Rules -- Optional. Rules define how to evaluate potential players for
  #   a match based on player attributes. A rule might specify minimum
  #   requirements for individual players, teams, or entire matches. For
  #   example, a rule might require each player to meet a certain skill
  #   level, each team to have at least one player in a certain role, or the
  #   match to have a minimum average skill level, or may describe an entire
  #   group--such as all teams must be evenly matched or have at least one
  #   player in a certain role.
  # - Expansions -- Optional. Expansions allow you to relax the rules after
  #   a period of time when no acceptable matches are found. This feature
  #   lets you balance getting players into games in a reasonable amount of
  #   time instead of making them wait indefinitely for the best possible
  #   match. For example, you might use an expansion to increase the maximum
  #   skill variance between players after 30 seconds.
  class MatchmakingRuleSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the matchmaking rule set
    member rule_set_name : ::String, "RuleSetName"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers matchmaking rule set
    # resource and uniquely identifies it. ARNs are unique across all
    # Regions. Format is `arn:aws:gamelift:::matchmakingruleset/`. In a
    # GameLift rule set ARN, the resource ID matches the *RuleSetName*
    # value.
    member rule_set_arn : ::String, "RuleSetArn"

    # **Required.**
    # A collection of matchmaking rules, formatted as a JSON string.
    # Comments are not allowed in JSON, but most elements support a
    # description field.
    member rule_set_body : ::String, "RuleSetBody", required: true

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Ticket generated to track the progress of a matchmaking request. Each
  # ticket is uniquely identified by a ticket ID, supplied by the requester,
  # when creating a matchmaking request.
  class MatchmakingTicket
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a matchmaking ticket.
    member ticket_id : ::String, "TicketId"

    # Name of the matchmaking configuration that is used with this ticket.
    # Matchmaking configurations determine how players are grouped into a
    # match and how a new game session is created for the match.
    member configuration_name : ::String, "ConfigurationName"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # associated with the GameLift matchmaking configuration resource that
    # is used with this ticket.
    member configuration_arn : ::String, "ConfigurationArn"

    # Current status of the matchmaking request.
    #
    # - **QUEUED** -- The matchmaking request has been received and is
    #   currently waiting to be processed.
    # - **SEARCHING** -- The matchmaking request is currently being
    #   processed.
    # - **REQUIRES_ACCEPTANCE** -- A match has been proposed and the players
    #   must accept the match. This status is used only with requests that
    #   use a matchmaking configuration with a player acceptance
    #   requirement.
    # - **PLACING** -- The FlexMatch engine has matched players and is in
    #   the process of placing a new game session for the match.
    # - **COMPLETED** -- Players have been matched and a game session is
    #   ready to host the players. A ticket in this state contains the
    #   necessary connection information for players.
    # - **FAILED** -- The matchmaking request was not completed.
    # - **CANCELLED** -- The matchmaking request was canceled. This may be
    #   the result of a `StopMatchmaking` operation or a proposed match that
    #   one or more players failed to accept.
    # - **TIMED_OUT** -- The matchmaking request was not successful within
    #   the duration specified in the matchmaking configuration.
    #
    # **Note:**
    #
    # Matchmaking requests that fail to successfully complete (statuses
    # FAILED, CANCELLED, TIMED_OUT) can be resubmitted as new requests with
    # new ticket IDs.
    member status : (AWS::GameLift::MatchmakingConfigurationStatus | ::String), "Status", converter: AWS::GameLift::Converters::MatchmakingConfigurationStatus

    # Code to explain the current status. For example, a status reason may
    # indicate when a ticket has returned to `SEARCHING` status after a
    # proposed match fails to receive player acceptances.
    member status_reason : ::String, "StatusReason"

    # Additional information about the current status.
    member status_message : ::String, "StatusMessage"

    # Time stamp indicating when this matchmaking request was received.
    # Format is a number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # Time stamp indicating when the matchmaking request stopped being
    # processed due to successful completion, timeout, or cancellation.
    # Format is a number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # A set of `Player` objects, each representing a player to find matches
    # for. Players are identified by a unique player ID and may include
    # latency data for use during matchmaking. If the ticket is in status
    # `COMPLETED`, the `Player` objects include the team the players were
    # assigned to in the resulting match.
    member players : ::Array(AWS::GameLift::Player), "Players"

    # Connection information for a new game session. Once a match is made,
    # the FlexMatch engine creates a new game session for it. This
    # information is added to the matchmaking ticket, which you can retrieve
    # by calling
    # [DescribeMatchmaking](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeMatchmaking.html)
    # .
    member game_session_connection_info : AWS::GameLift::GameSessionConnectionInfo, "GameSessionConnectionInfo"

    # Average amount of time (in seconds) that players are currently waiting
    # for a match. If there is not enough recent data, this property may be
    # empty.
    member estimated_wait_time : ::Int32, "EstimatedWaitTime"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ticket_id="
      @ticket_id.inspect(io)
      io << ", configuration_name="
      @configuration_name.inspect(io)
      io << ", configuration_arn="
      @configuration_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", players="
      io << "[REDACTED]"
      io << ", game_session_connection_info="
      io << "[REDACTED]"
      io << ", estimated_wait_time="
      @estimated_wait_time.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::MetricName, MetricName,
    {ActivatingGameSessions, "ActivatingGameSessions", ""},
    {ActiveGameSessions, "ActiveGameSessions", ""},
    {ActiveInstances, "ActiveInstances", ""},
    {AvailableGameSessions, "AvailableGameSessions", ""},
    {AvailablePlayerSessions, "AvailablePlayerSessions", ""},
    {CurrentPlayerSessions, "CurrentPlayerSessions", ""},
    {IdleInstances, "IdleInstances", ""},
    {PercentAvailableGameSessions, "PercentAvailableGameSessions", ""},
    {PercentIdleInstances, "PercentIdleInstances", ""},
    {QueueDepth, "QueueDepth", ""},
    {WaitTime, "WaitTime", ""},
    {ConcurrentActivatableGameSessions, "ConcurrentActivatableGameSessions", ""},
  )

  struct NotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested resource was not found. The resource was either not
  # created yet or deleted.
  class NotFoundException < ServiceError
    cbor_error NotFoundExceptionPayload, message: message
  end

  struct NotReadyExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation failed because Amazon GameLift Servers has not yet
  # finished validating this compute. We recommend attempting 8 to 10
  # retries over 3 to 5 minutes with [exponential backoffs and
  # jitter](http://aws.amazon.com/blogs/https:/aws.amazon.com/blogs/architecture/exponential-backoff-and-jitter/).
  class NotReadyException < ServiceError
    cbor_error NotReadyExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::OperatingSystem, OperatingSystem,
    {Windows2012, "WINDOWS_2012", ""},
    {AmazonLinux, "AMAZON_LINUX", ""},
    {AmazonLinux2, "AMAZON_LINUX_2", ""},
    {Windows2016, "WINDOWS_2016", ""},
    {AmazonLinux2023, "AMAZON_LINUX_2023", ""},
    {Windows2022, "WINDOWS_2022", ""},
  )

  struct OutOfCapacityExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified game server group has no available game servers to fulfill
  # a `ClaimGameServer` request. Clients can retry such requests immediately
  # or after a waiting period.
  class OutOfCapacityException < ServiceError
    cbor_error OutOfCapacityExceptionPayload, message: message
  end

  # Information about a UDP ping beacon that can be used to measure network
  # latency between a player device and an Amazon GameLift Servers hosting
  # location.
  class PingBeacon
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The domain name and port of the UDP ping beacon. Your game client can
    # send UDP messages to this endpoint and receive responses to measure
    # network latency.
    member udp_endpoint : AWS::GameLift::UDPEndpoint, "UDPEndpoint"

    define_shape_methods
  end

  # Information about a player session. This object contains only the player
  # ID and player session ID. To retrieve full details on a player session,
  # call
  # [DescribePlayerSessions](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribePlayerSessions.html)
  # with the player session ID.
  class PlacedPlayerSession
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a player that is associated with this player
    # session.
    member player_id : ::String, "PlayerId"

    # A unique identifier for a player session.
    member player_session_id : ::String, "PlayerSessionId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " player_id="
      io << "[REDACTED]"
      io << ", player_session_id="
      @player_session_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::PlacementFallbackStrategy, PlacementFallbackStrategy,
    {DefaultAfterSinglePass, "DEFAULT_AFTER_SINGLE_PASS", ""},
    {None, "NONE", ""},
  )

  # Represents a player in matchmaking. When starting a matchmaking request,
  # a player has a player ID, attributes, and may have latency data. Team
  # information is added after a match has been successfully completed.
  class Player
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a player
    member player_id : ::String, "PlayerId"

    # A collection of key:value pairs containing player information for use
    # in matchmaking. Player attribute keys must match the
    # *playerAttributes* used in a matchmaking rule set. Example:
    # `"PlayerAttributes": {"skill": {"N": "23"}, "gameMode": {"S":
    # "deathmatch"}}`.
    #
    # You can provide up to 10 `PlayerAttributes`.
    member player_attributes : ::Hash(::String, AWS::GameLift::AttributeValue), "PlayerAttributes"

    # Name of the team that the player is assigned to in a match. Team names
    # are defined in a matchmaking rule set.
    member team : ::String, "Team"

    # A set of values, expressed in milliseconds, that indicates the amount
    # of latency that a player experiences when connected to a fleet
    # location (Amazon Web Services Regions or custom locations for Amazon
    # GameLift Servers Anywhere fleets). If this property is present,
    # FlexMatch considers placing the match only in Regions for which
    # latency is reported.
    #
    # If a matchmaker has a rule that evaluates player latency, players must
    # report latency in order to be matched. If no latency is reported in
    # this scenario, FlexMatch assumes that no Regions are available to the
    # player and the ticket is not matchable.
    member latency_in_ms : ::Hash(::String, ::Int32), "LatencyInMs"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " player_id="
      io << "[REDACTED]"
      io << ", player_attributes="
      @player_attributes.inspect(io)
      io << ", team="
      @team.inspect(io)
      io << ", latency_in_ms="
      @latency_in_ms.inspect(io)
      io << ">"
    end
  end

  # Connection information for a game client to connect to a game session.
  # This object contains the IP address(es), port(s), and authentication
  # details your game client needs to establish a connection.
  #
  # **With player gateway enabled:** Contains relay endpoints and a player
  # gateway token. Your game client must prepend player gateway token to
  # each payload for validation and connection through relay endpoints.
  #
  # **With player gateway disabled:** Contains game server endpoint. Player
  # gateway token and expiration fields are empty.
  class PlayerConnectionDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a player associated with this connection.
    member player_id : ::String, "PlayerId"

    # List of connection endpoints for the game client. Your game client
    # uses these IP address(es) and port(s) to connect to the game session.
    #
    # When player gateway is enabled, these are relay endpoints with
    # benefits such as DDoS protection. When disabled, this is the game
    # server endpoint.
    member endpoints : ::Array(AWS::GameLift::PlayerConnectionEndpoint), "Endpoints"

    # Access token that your game client must prepend to all traffic sent
    # through player gateway. Player gateway verifies identity and
    # authorizes connection based on this token.
    #
    # This value is empty when player gateway is disabled.
    member player_gateway_token : ::String, "PlayerGatewayToken"

    # When player gateway is enabled, this is the timestamp indicating when
    # player gateway token expires. Your game backend should call
    # [GetPlayerConnectionDetails](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GetPlayerConnectionDetails.html)
    # to retrieve fresh connection information for your game clients before
    # this time. Format is a number expressed in Unix time as milliseconds
    # (for example `"1469498468.057"`).
    #
    # This value is empty when player gateway is disabled.
    member expiration : ::Time, "Expiration", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " player_id="
      io << "[REDACTED]"
      io << ", endpoints="
      io << "[REDACTED]"
      io << ", player_gateway_token="
      @player_gateway_token.inspect(io)
      io << ", expiration="
      @expiration.inspect(io)
      io << ">"
    end
  end

  # Network address(es) and port(s) for connecting to a game session.
  class PlayerConnectionEndpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # IP address for connecting to the game session. When player gateway is
    # enabled, this is a player gateway IP address. When player gateway is
    # disabled, this is the game server IP address.
    member ip_address : ::String, "IpAddress"

    # Port number for connecting to the game session. When player gateway is
    # enabled, this is a player gateway port. When player gateway is
    # disabled, this is the game server port.
    member port : ::Int32, "Port"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_address="
      io << "[REDACTED]"
      io << ", port="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration settings for player gateway. Use these settings to specify
  # advanced options for how player gateway handles connections.
  class PlayerGatewayConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IP protocol that your game servers support for player connections
    # through player gateway. If the value is set to `IPv4`, GameLift will
    # install and execute a lightweight IP translation software on fleet
    # instances to receive and transform incoming IPv6 traffic to IPv4. If
    # the value is set to `DUAL_STACK`, the lightweight IP translation
    # software will not be installed on fleet instances. `DUAL_STACK`
    # provides slightly better performance than `IPv4`.
    member game_server_ip_protocol_supported : (AWS::GameLift::GameServerIpProtocolSupported | ::String), "GameServerIpProtocolSupported", converter: AWS::GameLift::Converters::GameServerIpProtocolSupported

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::PlayerGatewayMode, PlayerGatewayMode,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
    {Required, "REQUIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::PlayerGatewayStatus, PlayerGatewayStatus,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Regional latency information for a player, used when requesting a new
  # game session. This value indicates the amount of time lag that exists
  # when the player is connected to a fleet in the specified location (an
  # Amazon Web Services Region or a custom location for Amazon GameLift
  # Servers Anywhere fleets). The relative difference between a player's
  # latency values for multiple locations are used to determine which fleets
  # are best suited to place a new game session for the player.
  class PlayerLatency
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a player associated with the latency data.
    member player_id : ::String, "PlayerId"

    # Name of the Region or custom location that is associated with the
    # latency value. For Amazon GameLift Servers Anywhere fleets, use the
    # custom location name.
    member region_identifier : ::String, "RegionIdentifier"

    # Amount of time that represents the time lag experienced by the player
    # when connected to the specified Region.
    member latency_in_milliseconds : ::Float32, "LatencyInMilliseconds", converter: AWS::JSON::Float32Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " player_id="
      io << "[REDACTED]"
      io << ", region_identifier="
      @region_identifier.inspect(io)
      io << ", latency_in_milliseconds="
      @latency_in_milliseconds.inspect(io)
      io << ">"
    end
  end

  # Sets a latency cap for individual players when placing a game session.
  # With a latency policy in force, a game session cannot be placed in a
  # fleet location where a player reports latency higher than the cap.
  # Latency policies are used only with placement requests that provide
  # player latency information. Player latency policies can be stacked to
  # gradually relax latency requirements over time.
  class PlayerLatencyPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum latency value that is allowed for any player, in
    # milliseconds. All policies must have a value set for this property.
    member maximum_individual_player_latency_milliseconds : ::Int32, "MaximumIndividualPlayerLatencyMilliseconds"

    # The length of time, in seconds, that the policy is enforced while
    # placing a new game session. A null value for this property means that
    # the policy is enforced until the queue times out.
    member policy_duration_seconds : ::Int32, "PolicyDurationSeconds"

    define_shape_methods
  end

  # Represents a player session. Player sessions are created either for a
  # specific game session, or as part of a game session placement or
  # matchmaking request. A player session can represent a reserved player
  # slot in a game session (when status is `RESERVED`) or actual player
  # activity in a game session (when status is `ACTIVE`). A player session
  # object, including player data, is automatically passed to a game session
  # when the player connects to the game session and is validated. After the
  # game session ends, player session information is retained for 30 days
  # and then removed.
  #
  # **Related actions**
  #
  # [All APIs by
  # task](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-awssdk.html#reference-awssdk-resources-fleets)
  class PlayerSession
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a player session.
    member player_session_id : ::String, "PlayerSessionId"

    # A unique identifier for a player that is associated with this player
    # session.
    member player_id : ::String, "PlayerId"

    # An identifier for the game session that is unique across all regions
    # that the player session is connected to. The value is always a full
    # ARN in the following format: For Home Region game session -
    # `arn:aws:gamelift:::gamesession//`. For Remote Location game session -
    # `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId"

    # A unique identifier for the fleet that the player's game session is
    # running on.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # associated with the GameLift fleet that the player's game session is
    # running on.
    member fleet_arn : ::String, "FleetArn"

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp indicating when this data object was terminated. Format
    # is a number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member termination_time : ::Time, "TerminationTime", converter: AWS::JSON::EpochSecondsConverter

    # Current status of the player session.
    #
    # Possible player session statuses include the following:
    #
    # - **RESERVED** -- The player session request has been received, but
    #   the player has not yet connected to the server process and/or been
    #   validated.
    # - **ACTIVE** -- The player has been validated by the server process
    #   and is currently connected.
    # - **COMPLETED** -- The player connection has been dropped.
    # - **TIMEDOUT** -- A player session request was received, but the
    #   player did not connect and/or was not validated within the timeout
    #   limit (60 seconds).
    member status : (AWS::GameLift::PlayerSessionStatus | ::String), "Status", converter: AWS::GameLift::Converters::PlayerSessionStatus

    # The IP address of the game session. To connect to a Amazon GameLift
    # Servers game server, an app needs both the IP address and port number.
    member ip_address : ::String, "IpAddress"

    # The DNS identifier assigned to the instance that is running the game
    # session. Values have the following format:
    #
    # - TLS-enabled fleets: `..amazongamelift.com`.
    # - Non-TLS-enabled fleets: `ec2-.compute.amazonaws.com`. (See [Amazon
    #   EC2 Instance IP
    #   Addressing](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-instance-addressing.html#concepts-public-addresses).)
    #
    # When connecting to a game session that is running on a TLS-enabled
    # fleet, you must use the DNS name, not the IP address.
    member dns_name : ::String, "DnsName"

    # Port number for the game session. To connect to a Amazon GameLift
    # Servers server process, an app needs both the IP address and port
    # number.
    member port : ::Int32, "Port"

    # Developer-defined information related to a player. Amazon GameLift
    # Servers does not use this data, so it can be formatted as needed for
    # use in the game.
    member player_data : ::String, "PlayerData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " player_session_id="
      @player_session_id.inspect(io)
      io << ", player_id="
      io << "[REDACTED]"
      io << ", game_session_id="
      @game_session_id.inspect(io)
      io << ", fleet_id="
      @fleet_id.inspect(io)
      io << ", fleet_arn="
      @fleet_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", termination_time="
      @termination_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", ip_address="
      io << "[REDACTED]"
      io << ", dns_name="
      @dns_name.inspect(io)
      io << ", port="
      io << "[REDACTED]"
      io << ", player_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::PlayerSessionCreationPolicy, PlayerSessionCreationPolicy,
    {AcceptAll, "ACCEPT_ALL", ""},
    {DenyAll, "DENY_ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::PlayerSessionStatus, PlayerSessionStatus,
    {Reserved, "RESERVED", ""},
    {Active, "ACTIVE", ""},
    {Completed, "COMPLETED", ""},
    {Timedout, "TIMEDOUT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::PolicyType, PolicyType,
    {RuleBased, "RuleBased", ""},
    {TargetBased, "TargetBased", ""},
  )

  # Custom prioritization settings to use with a game session queue.
  # Prioritization settings determine how the queue selects a game hosting
  # resource to start a new game session. This configuration replaces the
  # default prioritization process for queues.
  #
  # By default, a queue makes game session placements based on the following
  # criteria:
  #
  # - When a game session request does not include player latency data,
  #   Amazon GameLift Servers places game sessions based on the following
  #   priorities: (1) the queue's default destination order, and (2) for
  #   multi-location fleets, an alphabetic list of locations.
  # - When a game session request includes player latency data, Amazon
  #   GameLift Servers re-orders the queue's destinations to make placements
  #   where the average player latency is lowest. It reorders based on the
  #   following priorities: (1) the lowest average latency across all
  #   players, (2) the lowest hosting cost, (3) the queue's default
  #   destination order, and (4) for multi-location fleets, an alphabetic
  #   list of locations.
  class PriorityConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A custom sequence to use when prioritizing where to place new game
    # sessions. Each priority type is listed once.
    #
    # - `LATENCY` -- Amazon GameLift Servers prioritizes locations where the
    #   average player latency is lowest. Player latency data is provided in
    #   each game session placement request.
    # - `COST` -- Amazon GameLift Servers prioritizes queue destinations
    #   with the lowest current hosting costs. Cost is evaluated based on
    #   the destination's location, instance type, and fleet type (Spot or
    #   On-Demand).
    # - `DESTINATION` -- Amazon GameLift Servers prioritizes based on the
    #   list order of destinations in the queue configuration.
    # - `LOCATION` -- Amazon GameLift Servers prioritizes based on the
    #   provided order of locations, as defined in `LocationOrder`.
    member priority_order : ::Array((AWS::GameLift::PriorityType | ::String)), "PriorityOrder", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::PriorityType)

    # The prioritization order to use for fleet locations, when the
    # `PriorityOrder` property includes `LOCATION`. Locations can include
    # Amazon Web Services Region codes (such as `us-west-2`), local zones,
    # and custom locations (for Anywhere fleets). Each location must be
    # listed only once. For details, see [Amazon GameLift Servers service
    # locations.](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-regions.html)
    member location_order : ::Array(::String), "LocationOrder"

    define_shape_methods
  end

  # An alternate list of prioritized locations for use with a game session
  # queue. When this property is included in a
  # [StartGameSessionPlacement](https://docs.aws.amazon.com/gamelift/latest/apireference/API_StartGameSessionPlacement.html)
  # request, the alternate list overrides the queue's default location
  # priorities, as defined in the queue's
  # [PriorityConfiguration](gamelift/latest/apireference/API_PriorityConfiguration.html)
  # setting (*LocationOrder*). The override is valid for an individual
  # placement request only. Use this property only with queues that have a
  # `PriorityConfiguration` setting that prioritizes `LOCATION` first.
  #
  # **Note:**
  #
  # A priority configuration override list does not override a queue's
  # FilterConfiguration setting, if the queue has one. Filter configurations
  # are used to limit placements to a subset of the locations in a queue's
  # destinations. If the override list includes a location that's not in the
  # `FilterConfiguration` allowed list, Amazon GameLift Servers won't
  # attempt to place a game session there.
  class PriorityConfigurationOverride
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Instructions for how to proceed if placement fails in every location
    # on the priority override list. Valid strategies include:
    #
    # - `DEFAULT_AFTER_SINGLE_PASS` -- After attempting to place a new game
    #   session in every location on the priority override list, try to
    #   place a game session in queue's other locations. This is the default
    #   behavior.
    # - `NONE` -- Limit placements to locations on the priority override
    #   list only.
    member placement_fallback_strategy : (AWS::GameLift::PlacementFallbackStrategy | ::String), "PlacementFallbackStrategy", converter: AWS::GameLift::Converters::PlacementFallbackStrategy

    # **Required.**
    # A prioritized list of hosting locations. The list can include Amazon
    # Web Services Regions (such as `us-west-2`), local zones, and custom
    # locations (for Anywhere fleets). Each location must be listed only
    # once. For details, see [Amazon GameLift Servers service
    # locations.](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-regions.html)
    member location_order : ::Array(::String), "LocationOrder", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::PriorityType, PriorityType,
    {Latency, "LATENCY", ""},
    {Cost, "COST", ""},
    {Destination, "DESTINATION", ""},
    {Location, "LOCATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ProtectionPolicy, ProtectionPolicy,
    {NoProtection, "NoProtection", ""},
    {FullProtection, "FullProtection", ""},
  )

  class PutScalingPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A descriptive label that is associated with a fleet's scaling policy.
    # Policy names do not need to be unique. A fleet can have only one
    # scaling policy with the same name.
    member name : ::String, "Name", required: true

    # **Required.**
    # A unique identifier for the fleet to apply this policy to. You can use
    # either the fleet ID or ARN value. The fleet cannot be in any of the
    # following statuses: ERROR or DELETING.
    member fleet_id : ::String, "FleetId", required: true

    # Amount of adjustment to make, based on the scaling adjustment type.
    member scaling_adjustment : ::Int32, "ScalingAdjustment"

    # The type of adjustment to make to a fleet's instance count:
    #
    # - **ChangeInCapacity** -- add (or subtract) the scaling adjustment
    #   value from the current instance count. Positive values scale up
    #   while negative values scale down.
    # - **ExactCapacity** -- set the instance count to the scaling
    #   adjustment value.
    # - **PercentChangeInCapacity** -- increase or reduce the current
    #   instance count by the scaling adjustment, read as a percentage.
    #   Positive values scale up while negative values scale down; for
    #   example, a value of "-10" scales the fleet down by 10%.
    member scaling_adjustment_type : (AWS::GameLift::ScalingAdjustmentType | ::String), "ScalingAdjustmentType", converter: AWS::GameLift::Converters::ScalingAdjustmentType

    # Metric value used to trigger a scaling event.
    member threshold : ::Float64, "Threshold", converter: AWS::JSON::Float64Converter

    # Comparison operator to use when measuring the metric against the
    # threshold value.
    member comparison_operator : (AWS::GameLift::ComparisonOperatorType | ::String), "ComparisonOperator", converter: AWS::GameLift::Converters::ComparisonOperatorType

    # Length of time (in minutes) the metric must be at or beyond the
    # threshold before a scaling event is triggered.
    member evaluation_periods : ::Int32, "EvaluationPeriods"

    # **Required.**
    # Name of the Amazon GameLift Servers-defined metric that is used to
    # trigger a scaling adjustment. For detailed descriptions of fleet
    # metrics, see [Monitor Amazon GameLift Servers with Amazon
    # CloudWatch](https://docs.aws.amazon.com/gamelift/latest/developerguide/monitoring-cloudwatch.html).
    #
    # - **ActivatingGameSessions** -- Game sessions in the process of being
    #   created.
    # - **ActiveGameSessions** -- Game sessions that are currently running.
    # - **ActiveInstances** -- Fleet instances that are currently running at
    #   least one game session.
    # - **AvailableGameSessions** -- Additional game sessions that a fleet
    #   could host simultaneously, given current capacity.
    # - **AvailablePlayerSessions** -- Empty player slots in currently
    #   active game sessions. This includes game sessions that are not
    #   currently accepting players. Reserved player slots are not included.
    # - **CurrentPlayerSessions** -- Player slots in active game sessions
    #   that are being used by a player or are reserved for a player.
    # - **IdleInstances** -- Active instances that are currently hosting
    #   zero game sessions.
    # - **PercentAvailableGameSessions** -- Unused percentage of the total
    #   number of game sessions that a fleet could host simultaneously,
    #   given current capacity. Use this metric for a target-based scaling
    #   policy.
    # - **PercentIdleInstances** -- Percentage of the total number of active
    #   instances that are hosting zero game sessions.
    # - **QueueDepth** -- Pending game session placement requests, in any
    #   queue, where the current fleet is the top-priority destination.
    # - **WaitTime** -- Current wait time for pending game session placement
    #   requests, in any queue, where the current fleet is the top-priority
    #   destination.
    member metric_name : (AWS::GameLift::MetricName | ::String), "MetricName", converter: AWS::GameLift::Converters::MetricName, required: true

    # The type of scaling policy to create. For a target-based policy, set
    # the parameter *MetricName* to 'PercentAvailableGameSessions' and
    # specify a *TargetConfiguration*. For a rule-based policy set the
    # following parameters: *MetricName*, *ComparisonOperator*, *Threshold*,
    # *EvaluationPeriods*, *ScalingAdjustmentType*, and *ScalingAdjustment*.
    member policy_type : (AWS::GameLift::PolicyType | ::String), "PolicyType", converter: AWS::GameLift::Converters::PolicyType

    # An object that contains settings for a target-based scaling policy.
    member target_configuration : AWS::GameLift::TargetConfiguration, "TargetConfiguration"

    define_shape_methods
  end

  class PutScalingPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A descriptive label that is associated with a fleet's scaling policy.
    # Policy names do not need to be unique.
    member name : ::String, "Name"

    define_shape_methods
  end

  class RegisterComputeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to register the compute to. You can
    # use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # A descriptive label for the compute resource.
    member compute_name : ::String, "ComputeName", required: true

    # The path to a TLS certificate on your compute resource. Amazon
    # GameLift Servers doesn't validate the path and certificate.
    member certificate_path : ::String, "CertificatePath"

    # The DNS name of the compute resource. Amazon GameLift Servers requires
    # either a DNS name or IP address.
    member dns_name : ::String, "DnsName"

    # The IP address of the compute resource. Amazon GameLift Servers
    # requires either a DNS name or IP address. When registering an Anywhere
    # fleet, an IP address is required.
    member ip_address : ::String, "IpAddress"

    # The name of a custom location to associate with the compute resource
    # being registered. This parameter is required when registering a
    # compute for an Anywhere fleet.
    member location : ::String, "Location"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", compute_name="
      @compute_name.inspect(io)
      io << ", certificate_path="
      @certificate_path.inspect(io)
      io << ", dns_name="
      @dns_name.inspect(io)
      io << ", ip_address="
      io << "[REDACTED]"
      io << ", location="
      @location.inspect(io)
      io << ">"
    end
  end

  class RegisterComputeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the compute resource you registered.
    member compute : AWS::GameLift::Compute, "Compute"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " compute="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RegisterGameServerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the game server group where the game server is
    # running.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # **Required.**
    # A custom string that uniquely identifies the game server to register.
    # Game server IDs are developer-defined and must be unique across all
    # game server groups in your Amazon Web Services account.
    member game_server_id : ::String, "GameServerId", required: true

    # **Required.**
    # The unique identifier for the instance where the game server is
    # running. This ID is available in the instance metadata. EC2 instance
    # IDs use a 17-character format, for example: `i-1234567890abcdef0`.
    member instance_id : ::String, "InstanceId", required: true

    # Information that is needed to make inbound client connections to the
    # game server. This might include the IP address and port, DNS name, and
    # other information.
    member connection_info : ::String, "ConnectionInfo"

    # A set of custom game server properties, formatted as a single string
    # value. This data is passed to a game client or service when it
    # requests information on game servers.
    member game_server_data : ::String, "GameServerData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_server_group_name="
      @game_server_group_name.inspect(io)
      io << ", game_server_id="
      @game_server_id.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", connection_info="
      @connection_info.inspect(io)
      io << ", game_server_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RegisterGameServerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Object that describes the newly registered game server.
    member game_server : AWS::GameLift::GameServer, "GameServer"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_server="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RequestUploadCredentialsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the build to get credentials for. You can use
    # either the build ID or ARN value.
    member build_id : ::String, "BuildId", required: true

    define_shape_methods
  end

  class RequestUploadCredentialsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Amazon Web Services credentials required when uploading a game build
    # to the storage location. These credentials have a limited lifespan and
    # are valid only for the build they were issued for.
    member upload_credentials : AWS::GameLift::AwsCredentials, "UploadCredentials"

    # Amazon S3 path and key, identifying where the game build files are
    # stored.
    member storage_location : AWS::GameLift::S3Location, "StorageLocation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " upload_credentials="
      io << "[REDACTED]"
      io << ", storage_location="
      @storage_location.inspect(io)
      io << ">"
    end
  end

  class ResolveAliasRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the alias that you want to retrieve a fleet
    # ID for. You can use either the alias ID or ARN value.
    member alias_id : ::String, "AliasId", required: true

    define_shape_methods
  end

  class ResolveAliasResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The fleet identifier that the alias is pointing to.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # associated with the GameLift fleet resource that this alias points to.
    member fleet_arn : ::String, "FleetArn"

    define_shape_methods
  end

  # A policy that puts limits on the number of game sessions that a player
  # can create within a specified span of time. With this policy, you can
  # control players' ability to consume available resources.
  #
  # The policy is evaluated when a player tries to create a new game
  # session. On receiving a `CreateGameSession` request, Amazon GameLift
  # Servers checks that the player (identified by `CreatorId`) has created
  # fewer than the game session limit in the specified time period.
  #
  # The purpose of this policy is to prevent a single player from consuming
  # a large share of available hosting resources. For example, setting
  # `NewGameSessionsPerCreator` to `4` and `PolicyPeriodInMinutes` to `10`
  # limits each player to creating 4 game sessions every 10 minutes. Setting
  # these values too high (for example, 200 game sessions every 1000
  # minutes) still allows a single player to rapidly consume resources. We
  # recommend keeping these values small.
  class ResourceCreationLimitPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A policy that puts limits on the number of game sessions that a player
    # can create within a specified span of time. With this policy, you can
    # control players' ability to consume available resources.
    #
    # The policy is evaluated when a player tries to create a new game
    # session. On receiving a `CreateGameSession` request, Amazon GameLift
    # Servers checks that the player (identified by `CreatorId`) has created
    # fewer than the game session limit in the specified time period.
    member new_game_sessions_per_creator : ::Int32, "NewGameSessionsPerCreator"

    # The time span used in evaluating the resource creation limit policy.
    member policy_period_in_minutes : ::Int32, "PolicyPeriodInMinutes"

    define_shape_methods
  end

  class ResumeGameServerGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the game server group. Use either the name or
    # ARN value.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # **Required.**
    # The activity to resume for this game server group.
    member resume_actions : ::Array((AWS::GameLift::GameServerGroupAction | ::String)), "ResumeActions", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::GameServerGroupAction), required: true

    define_shape_methods
  end

  class ResumeGameServerGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that describes the game server group resource, with the
    # `SuspendedActions` property updated to reflect the resumed activity.
    member game_server_group : AWS::GameLift::GameServerGroup, "GameServerGroup"

    define_shape_methods
  end

  # The routing configuration for a fleet alias.
  #
  # **Related actions**
  #
  # [All APIs by
  # task](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-awssdk.html#reference-awssdk-resources-fleets)
  class RoutingStrategy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of routing strategy for the alias.
    #
    # Possible routing types include the following:
    #
    # - **SIMPLE** - The alias resolves to one specific fleet. Use this type
    #   when routing to active fleets.
    # - **TERMINAL** - The alias does not resolve to a fleet but instead can
    #   be used to display a message to the user. A terminal alias throws a
    #   TerminalRoutingStrategyException with the message embedded.
    member type_ : (AWS::GameLift::RoutingStrategyType | ::String), "Type", converter: AWS::GameLift::Converters::RoutingStrategyType

    # A unique identifier for the fleet that the alias points to. This value
    # is the fleet ID, not the fleet ARN.
    member fleet_id : ::String, "FleetId"

    # The message text to be used with a terminal routing strategy.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::RoutingStrategyType, RoutingStrategyType,
    {Simple, "SIMPLE", ""},
    {Terminal, "TERMINAL", ""},
  )

  # A set of instructions that define the set of server processes to run on
  # computes in a fleet. Server processes run either an executable in a
  # custom game build or a Amazon GameLift Servers Realtime script. Amazon
  # GameLift Servers launches the processes, manages their life cycle, and
  # replaces them as needed. Computes check regularly for an updated runtime
  # configuration.
  #
  # An Amazon GameLift Servers instance is limited to 50 processes running
  # concurrently. To calculate the total number of processes defined in a
  # runtime configuration, add the values of the `ConcurrentExecutions`
  # parameter for each server process. Learn more about [Running Multiple
  # Processes on a
  # Fleet](https://docs.aws.amazon.com/gamelift/latest/developerguide/fleets-multiprocess.html).
  class RuntimeConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of server process configurations that identify what
    # server processes to run on fleet computes.
    member server_processes : ::Array(AWS::GameLift::ServerProcess), "ServerProcesses"

    # The number of game sessions in status `ACTIVATING` to allow on an
    # instance or compute. This setting limits the instance resources that
    # can be used for new game activations at any one time.
    member max_concurrent_game_session_activations : ::Int32, "MaxConcurrentGameSessionActivations"

    # The maximum amount of time (in seconds) allowed to launch a new game
    # session and have it report ready to host players. During this time,
    # the game session is in status `ACTIVATING`. If the game session does
    # not become active before the timeout, it is ended and the game session
    # status is changed to `TERMINATED`.
    member game_session_activation_timeout_seconds : ::Int32, "GameSessionActivationTimeoutSeconds"

    define_shape_methods
  end

  # The location in Amazon S3 where build or script files are stored for
  # access by Amazon GameLift Servers.
  class S3Location
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An Amazon S3 bucket identifier. The name of the S3 bucket.
    #
    # **Note:**
    #
    # Amazon GameLift Servers doesn't support uploading from Amazon S3
    # buckets with names that contain a dot (.).
    member bucket : ::String, "Bucket"

    # The name of the zip file that contains the build files or script
    # files.
    member key : ::String, "Key"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # for an IAM role that allows Amazon GameLift Servers to access the S3
    # bucket.
    member role_arn : ::String, "RoleArn"

    # The version of the file, if object versioning is turned on for the
    # bucket. Amazon GameLift Servers uses this information when retrieving
    # files from an S3 bucket that you own. Use this parameter to specify a
    # specific version of the file. If not set, the latest version of the
    # file is retrieved.
    member object_version : ::String, "ObjectVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ScalingAdjustmentType, ScalingAdjustmentType,
    {ChangeInCapacity, "ChangeInCapacity", ""},
    {ExactCapacity, "ExactCapacity", ""},
    {PercentChangeInCapacity, "PercentChangeInCapacity", ""},
  )

  # Rule that controls how a fleet is scaled. Scaling policies are uniquely
  # identified by the combination of name and fleet ID.
  class ScalingPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet that is associated with this scaling
    # policy.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    # A descriptive label that is associated with a fleet's scaling policy.
    # Policy names do not need to be unique.
    member name : ::String, "Name"

    # Current status of the scaling policy. The scaling policy can be in
    # force only when in an `ACTIVE` status. Scaling policies can be
    # suspended for individual fleets. If the policy is suspended for a
    # fleet, the policy status does not change.
    #
    # - **ACTIVE** -- The scaling policy can be used for auto-scaling a
    #   fleet.
    # - **UPDATE_REQUESTED** -- A request to update the scaling policy has
    #   been received.
    # - **UPDATING** -- A change is being made to the scaling policy.
    # - **DELETE_REQUESTED** -- A request to delete the scaling policy has
    #   been received.
    # - **DELETING** -- The scaling policy is being deleted.
    # - **DELETED** -- The scaling policy has been deleted.
    # - **ERROR** -- An error occurred in creating the policy. It should be
    #   removed and recreated.
    member status : (AWS::GameLift::ScalingStatusType | ::String), "Status", converter: AWS::GameLift::Converters::ScalingStatusType

    # Amount of adjustment to make, based on the scaling adjustment type.
    member scaling_adjustment : ::Int32, "ScalingAdjustment"

    # The type of adjustment to make to a fleet's instance count.
    #
    # - **ChangeInCapacity** -- add (or subtract) the scaling adjustment
    #   value from the current instance count. Positive values scale up
    #   while negative values scale down.
    # - **ExactCapacity** -- set the instance count to the scaling
    #   adjustment value.
    # - **PercentChangeInCapacity** -- increase or reduce the current
    #   instance count by the scaling adjustment, read as a percentage.
    #   Positive values scale up while negative values scale down.
    member scaling_adjustment_type : (AWS::GameLift::ScalingAdjustmentType | ::String), "ScalingAdjustmentType", converter: AWS::GameLift::Converters::ScalingAdjustmentType

    # Comparison operator to use when measuring a metric against the
    # threshold value.
    member comparison_operator : (AWS::GameLift::ComparisonOperatorType | ::String), "ComparisonOperator", converter: AWS::GameLift::Converters::ComparisonOperatorType

    # Metric value used to trigger a scaling event.
    member threshold : ::Float64, "Threshold", converter: AWS::JSON::Float64Converter

    # Length of time (in minutes) the metric must be at or beyond the
    # threshold before a scaling event is triggered.
    member evaluation_periods : ::Int32, "EvaluationPeriods"

    # Name of the Amazon GameLift Servers-defined metric that is used to
    # trigger a scaling adjustment. For detailed descriptions of fleet
    # metrics, see [Monitor Amazon GameLift Servers with Amazon
    # CloudWatch](https://docs.aws.amazon.com/gamelift/latest/developerguide/monitoring-cloudwatch.html).
    #
    # - **ActivatingGameSessions** -- Game sessions in the process of being
    #   created.
    # - **ActiveGameSessions** -- Game sessions that are currently running.
    # - **ActiveInstances** -- Fleet instances that are currently running at
    #   least one game session.
    # - **AvailableGameSessions** -- Additional game sessions that a fleet
    #   could host simultaneously, given current capacity.
    # - **AvailablePlayerSessions** -- Empty player slots in currently
    #   active game sessions. This includes game sessions that are not
    #   currently accepting players. Reserved player slots are not included.
    # - **CurrentPlayerSessions** -- Player slots in active game sessions
    #   that are being used by a player or are reserved for a player.
    # - **IdleInstances** -- Active instances that are currently hosting
    #   zero game sessions.
    # - **PercentAvailableGameSessions** -- Unused percentage of the total
    #   number of game sessions that a fleet could host simultaneously,
    #   given current capacity. Use this metric for a target-based scaling
    #   policy.
    # - **PercentIdleInstances** -- Percentage of the total number of active
    #   instances that are hosting zero game sessions.
    # - **QueueDepth** -- Pending game session placement requests, in any
    #   queue, where the current fleet is the top-priority destination.
    # - **WaitTime** -- Current wait time for pending game session placement
    #   requests, in any queue, where the current fleet is the top-priority
    #   destination.
    member metric_name : (AWS::GameLift::MetricName | ::String), "MetricName", converter: AWS::GameLift::Converters::MetricName

    # The type of scaling policy to create. For a target-based policy, set
    # the parameter *MetricName* to 'PercentAvailableGameSessions' and
    # specify a *TargetConfiguration*. For a rule-based policy set the
    # following parameters: *MetricName*, *ComparisonOperator*, *Threshold*,
    # *EvaluationPeriods*, *ScalingAdjustmentType*, and *ScalingAdjustment*.
    member policy_type : (AWS::GameLift::PolicyType | ::String), "PolicyType", converter: AWS::GameLift::Converters::PolicyType

    # An object that contains settings for a target-based scaling policy.
    member target_configuration : AWS::GameLift::TargetConfiguration, "TargetConfiguration"

    # The current status of the fleet's scaling policies in a requested
    # fleet location. The status `PENDING_UPDATE` indicates that an update
    # was requested for the fleet but has not yet been completed for the
    # location.
    member update_status : (AWS::GameLift::LocationUpdateStatus | ::String), "UpdateStatus", converter: AWS::GameLift::Converters::LocationUpdateStatus

    # The fleet location.
    member location : ::String, "Location"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ScalingStatusType, ScalingStatusType,
    {Active, "ACTIVE", ""},
    {UpdateRequested, "UPDATE_REQUESTED", ""},
    {Updating, "UPDATING", ""},
    {DeleteRequested, "DELETE_REQUESTED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Error, "ERROR", ""},
  )

  # Properties describing a Realtime script.
  #
  # **Related actions**
  #
  # [All APIs by
  # task](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-awssdk.html#reference-awssdk-resources-fleets)
  class Script
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the Realtime script
    member script_id : ::String, "ScriptId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers script resource and
    # uniquely identifies it. ARNs are unique across all Regions. In a
    # GameLift script ARN, the resource ID matches the *ScriptId* value.
    member script_arn : ::String, "ScriptArn"

    # A descriptive label that is associated with a script. Script names do
    # not need to be unique.
    member name : ::String, "Name"

    # Version information that is associated with a build or script. Version
    # strings do not need to be unique.
    member version : ::String, "Version"

    # The file size of the uploaded Realtime script, expressed in bytes.
    # When files are uploaded from an S3 location, this value remains at
    # "0".
    member size_on_disk : ::Int64, "SizeOnDisk"

    # A time stamp indicating when this data object was created. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The location of the Amazon S3 bucket where a zipped file containing
    # your Realtime scripts is stored. The storage location must specify the
    # Amazon S3 bucket name, the zip file name (the "key"), and a role ARN
    # that allows Amazon GameLift Servers to access the Amazon S3 storage
    # location. The S3 bucket must be in the same Region where you want to
    # create a new script. By default, Amazon GameLift Servers uploads the
    # latest version of the zip file; if you have S3 object versioning
    # turned on, you can use the `ObjectVersion` parameter to specify an
    # earlier version.
    member storage_location : AWS::GameLift::S3Location, "StorageLocation"

    # The Node.js version used for execution of your Realtime script. The
    # valid values are `10.x | 24.x`. By default, `NodeJsVersion` is `10.x`.
    # This value cannot be updated later.
    #
    # **Note:**
    #
    # Node.js 10 will reach end of support on September 30, 2026. See more
    # details in the [Node.js 10
    # FAQs](http://aws.amazon.com/gamelift/faq/nodejs10/). For migration
    # guidance, see [Migrating from Node.js 10 to
    # 24](https://docs.aws.amazon.com/gamelift/latest/realtimeguide/realtime-script.html#realtime-script-nodejs-migration).
    member node_js_version : ::String, "NodeJsVersion"

    define_shape_methods
  end

  class SearchGameSessionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet to search for active game sessions.
    # You can use either the fleet ID or ARN value. Each request must
    # reference either a fleet ID or alias ID, but not both.
    member fleet_id : ::String, "FleetId"

    # A unique identifier for the alias associated with the fleet to search
    # for active game sessions. You can use either the alias ID or ARN
    # value. Each request must reference either a fleet ID or alias ID, but
    # not both.
    member alias_id : ::String, "AliasId"

    # A fleet location to search for game sessions. You can specify a
    # fleet's home Region or a remote location. Use the Amazon Web Services
    # Region code format, such as `us-west-2`.
    member location : ::String, "Location"

    # String containing the search criteria for the session search. If no
    # filter expression is included, the request returns results for all
    # game sessions in the fleet that are in `ACTIVE` status.
    #
    # A filter expression can contain one or multiple conditions. Each
    # condition consists of the following:
    #
    # - **Operand** -- Name of a game session attribute. Valid values are
    #   `gameSessionName`, `gameSessionId`, `gameSessionProperties`,
    #   `maximumSessions`, `creationTimeMillis`, `playerSessionCount`,
    #   `hasAvailablePlayerSessions`.
    # - **Comparator** -- Valid comparators are: `=`, `<>`, ``, `=`.
    # - **Value** -- Value to be searched for. Values may be numbers,
    #   boolean values (true/false) or strings depending on the operand.
    #   String values are case sensitive and must be enclosed in single
    #   quotes. Special characters must be escaped. Boolean and string
    #   values can only be used with the comparators `=` and `<>`. For
    #   example, the following filter expression searches on
    #   `gameSessionName`: "`FilterExpression": "gameSessionName = 'Matt\\'s
    #   Awesome Game 1'"`.
    #
    # To chain multiple conditions in a single expression, use the logical
    # keywords `AND`, `OR`, and `NOT` and parentheses as needed. For
    # example: `x AND y AND NOT z`, `NOT (x OR y)`.
    #
    # Session search evaluates conditions from left to right using the
    # following precedence rules:
    #
    # - `=`, `<>`, ``, `=`
    # - Parentheses
    # - NOT
    # - AND
    # - OR
    #
    # For example, this filter expression retrieves game sessions hosting at
    # least ten players that have an open player slot: `"maximumSessions>=10
    # AND hasAvailablePlayerSessions=true"`.
    member filter_expression : ::String, "FilterExpression"

    # Instructions on how to sort the search results. If no sort expression
    # is included, the request returns results in random order. A sort
    # expression consists of the following elements:
    #
    # - **Operand** -- Name of a game session attribute. Valid values are
    #   `gameSessionName`, `gameSessionId`, `gameSessionProperties`,
    #   `maximumSessions`, `creationTimeMillis`, `playerSessionCount`,
    #   `hasAvailablePlayerSessions`.
    # - **Order** -- Valid sort orders are `ASC` (ascending) and `DESC`
    #   (descending).
    #
    # For example, this sort expression returns the oldest active sessions
    # first: `"SortExpression": "creationTimeMillis ASC"`. Results with a
    # null value for the sort operand are returned at the end of the list.
    member sort_expression : ::String, "SortExpression"

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages. The maximum
    # number of results returned is 20, even if this value is not set or is
    # set higher than 20.
    member limit : ::Int32, "Limit"

    # A token that indicates the start of the next sequential page of
    # results. Use the token that is returned with a previous call to this
    # operation. To start at the beginning of the result set, do not specify
    # a value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class SearchGameSessionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of objects containing game session properties for each
    # session that matches the request.
    member game_sessions : ::Array(AWS::GameLift::GameSession), "GameSessions"

    # A token that indicates where to resume retrieving results on the next
    # call to this operation. If no token is returned, these results
    # represent the end of the list.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_sessions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A set of instructions for launching server processes on fleet computes.
  # Server processes run either an executable in a custom game build or a
  # Amazon GameLift Servers Realtime script. Server process configurations
  # are part of a fleet's runtime configuration.
  class ServerProcess
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The location of a game build executable or Realtime script. Game
    # builds and Realtime scripts are installed on instances at the root:
    #
    # - Windows (custom game builds only): `C:\game`. Example:
    #   "`C:\game\MyGame\server.exe`"
    # - Linux: `/local/game`. Examples: "`/local/game/MyGame/server.exe`" or
    #   "`/local/game/MyRealtimeScript.js`"
    #
    # **Note:**
    #
    # Amazon GameLift Servers doesn't support the use of setup scripts that
    # launch the game executable. For custom game builds, this parameter
    # must indicate the executable that calls the server SDK operations
    # `initSDK()` and `ProcessReady()`.
    member launch_path : ::String, "LaunchPath", required: true

    # An optional list of parameters to pass to the server executable or
    # Realtime script on launch.
    member parameters : ::String, "Parameters"

    # **Required.**
    # The number of server processes using this configuration that run
    # concurrently on each instance or compute.
    member concurrent_executions : ::Int32, "ConcurrentExecutions", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  class StartFleetActionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to restart actions on. You can use
    # either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # List of actions to restart on the fleet.
    member actions : ::Array((AWS::GameLift::FleetAction | ::String)), "Actions", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::FleetAction), required: true

    # The fleet location to restart fleet actions for. Specify a location in
    # the form of an Amazon Web Services Region code, such as `us-west-2`.
    member location : ::String, "Location"

    define_shape_methods
  end

  class StartFleetActionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet to restart actions on.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    define_shape_methods
  end

  class StartGameSessionPlacementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier to assign to the new game session placement. This
    # value is developer-defined. The value must be unique across all
    # Regions and cannot be reused.
    member placement_id : ::String, "PlacementId", required: true

    # **Required.**
    # Name of the queue to use to place the new game session. You can use
    # either the queue name or ARN value.
    member game_session_queue_name : ::String, "GameSessionQueueName", required: true

    # A set of key-value pairs that can store custom data in a game session.
    # For example: `{"Key": "difficulty", "Value": "novice"}`.
    #
    # **Note:**
    #
    # - Avoid using periods (".") in property keys if you plan to search for
    #   game sessions by properties. Property keys containing periods cannot
    #   be searched and will be filtered out from search results due to
    #   search index limitations.
    # - If you use SearchGameSessions API, there is a limit of 500 game
    #   property keys across all game sessions and all fleets per region. If
    #   the limit is exceeded, there will potentially be game session
    #   entries missing from SearchGameSessions API results.
    member game_properties : ::Array(AWS::GameLift::GameProperty), "GameProperties"

    # **Required.**
    # The maximum number of players that can be connected simultaneously to
    # the game session.
    member maximum_player_session_count : ::Int32, "MaximumPlayerSessionCount", required: true

    # A descriptive label that is associated with a game session. Session
    # names do not need to be unique.
    member game_session_name : ::String, "GameSessionName"

    # A set of values, expressed in milliseconds, that indicates the amount
    # of latency that a player experiences when connected to a fleet
    # location (Amazon Web Services Regions or custom locations for Amazon
    # GameLift Servers Anywhere fleets). This information is used to try to
    # place the new game session where it can offer the best possible
    # gameplay experience for the players.
    member player_latencies : ::Array(AWS::GameLift::PlayerLatency), "PlayerLatencies"

    # Set of information on each player to create a player session for.
    member desired_player_sessions : ::Array(AWS::GameLift::DesiredPlayerSession), "DesiredPlayerSessions"

    # A set of custom game session properties, formatted as a single string
    # value. This data is passed to a game server process with a request to
    # start a new game session. For more information, see [Start a game
    # session](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-api.html#gamelift-sdk-server-startsession).
    member game_session_data : ::String, "GameSessionData"

    # A prioritized list of locations to use for the game session placement
    # and instructions on how to use it. This list overrides a queue's
    # prioritized location list for this game session placement request
    # only. You can include Amazon Web Services Regions, local zones, and
    # custom locations (for Anywhere fleets). You can choose to limit
    # placements to locations on the override list only, or you can
    # prioritize locations on the override list first and then fall back to
    # the queue's other locations if needed. Choose a fallback strategy to
    # use in the event that Amazon GameLift Servers fails to place a game
    # session in any of the locations on the priority override list.
    member priority_configuration_override : AWS::GameLift::PriorityConfigurationOverride, "PriorityConfigurationOverride"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " placement_id="
      @placement_id.inspect(io)
      io << ", game_session_queue_name="
      @game_session_queue_name.inspect(io)
      io << ", game_properties="
      io << "[REDACTED]"
      io << ", maximum_player_session_count="
      @maximum_player_session_count.inspect(io)
      io << ", game_session_name="
      @game_session_name.inspect(io)
      io << ", player_latencies="
      io << "[REDACTED]"
      io << ", desired_player_sessions="
      io << "[REDACTED]"
      io << ", game_session_data="
      io << "[REDACTED]"
      io << ", priority_configuration_override="
      @priority_configuration_override.inspect(io)
      io << ">"
    end
  end

  class StartGameSessionPlacementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Object that describes the newly created game session placement. This
    # object includes all the information provided in the request, as well
    # as start/end time stamps and placement status.
    member game_session_placement : AWS::GameLift::GameSessionPlacement, "GameSessionPlacement"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_placement="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartMatchBackfillRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a matchmaking ticket. If no ticket ID is
    # specified here, Amazon GameLift Servers will generate one in the form
    # of a UUID. Use this identifier to track the match backfill ticket
    # status and retrieve match results.
    member ticket_id : ::String, "TicketId"

    # **Required.**
    # Name of the matchmaker to use for this request. You can use either the
    # configuration name or ARN value. The ARN of the matchmaker that was
    # used with the original game session is listed in the `GameSession`
    # object, `MatchmakerData` property.
    member configuration_name : ::String, "ConfigurationName", required: true

    # An identifier for the game session that is unique across all regions.
    # The value is always a full ARN in the following format: For Home
    # Region game session - `arn:aws:gamelift:::gamesession//`. For Remote
    # Location game session - `arn:aws:gamelift:::gamesession///`. When
    # using FlexMatch as a standalone matchmaking solution, this parameter
    # is not needed.
    member game_session_arn : ::String, "GameSessionArn"

    # **Required.**
    # Match information on all players that are currently assigned to the
    # game session. This information is used by the matchmaker to find new
    # players and add them to the existing game.
    #
    # You can include up to 199 `Players` in a `StartMatchBackfill` request.
    #
    # - PlayerID, PlayerAttributes, Team -- This information is maintained
    #   in the `GameSession` object, `MatchmakerData` property, for all
    #   players who are currently assigned to the game session. The
    #   matchmaker data is in JSON syntax, formatted as a string. For more
    #   details, see [Match
    #   Data](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-server.html#match-server-data).
    #   The backfill request must specify the team membership for every
    #   player. Do not specify team if you are not using backfill.
    # - LatencyInMs -- If the matchmaker uses player latency, include a
    #   latency value, in milliseconds, for the Region that the game session
    #   is currently in. Do not include latency values for any other Region.
    member players : ::Array(AWS::GameLift::Player), "Players", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ticket_id="
      @ticket_id.inspect(io)
      io << ", configuration_name="
      @configuration_name.inspect(io)
      io << ", game_session_arn="
      @game_session_arn.inspect(io)
      io << ", players="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartMatchBackfillResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Ticket representing the backfill matchmaking request. This object
    # includes the information in the request, ticket status, and match
    # results as generated during the matchmaking process.
    member matchmaking_ticket : AWS::GameLift::MatchmakingTicket, "MatchmakingTicket"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " matchmaking_ticket="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartMatchmakingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a matchmaking ticket. If no ticket ID is
    # specified here, Amazon GameLift Servers will generate one in the form
    # of a UUID. Use this identifier to track the matchmaking ticket status
    # and retrieve match results.
    member ticket_id : ::String, "TicketId"

    # **Required.**
    # Name of the matchmaking configuration to use for this request.
    # Matchmaking configurations must exist in the same Region as this
    # request. You can use either the configuration name or ARN value.
    member configuration_name : ::String, "ConfigurationName", required: true

    # **Required.**
    # Information on each player to be matched. This information must
    # include a player ID, and may contain player attributes and latency
    # data to be used in the matchmaking process. After a successful match,
    # `Player` objects contain the name of the team the player is assigned
    # to.
    #
    # You can include up to 10 `Players` in a `StartMatchmaking` request.
    member players : ::Array(AWS::GameLift::Player), "Players", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ticket_id="
      @ticket_id.inspect(io)
      io << ", configuration_name="
      @configuration_name.inspect(io)
      io << ", players="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartMatchmakingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Ticket representing the matchmaking request. This object includes the
    # information included in the request, ticket status, and match results
    # as generated during the matchmaking process.
    member matchmaking_ticket : AWS::GameLift::MatchmakingTicket, "MatchmakingTicket"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " matchmaking_ticket="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopFleetActionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to stop actions on. You can use
    # either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # List of actions to suspend on the fleet.
    member actions : ::Array((AWS::GameLift::FleetAction | ::String)), "Actions", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::FleetAction), required: true

    # The fleet location to stop fleet actions for. Specify a location in
    # the form of an Amazon Web Services Region code, such as `us-west-2`.
    member location : ::String, "Location"

    define_shape_methods
  end

  class StopFleetActionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet to stop actions on.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    define_shape_methods
  end

  class StopGameSessionPlacementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for a game session placement to stop.
    member placement_id : ::String, "PlacementId", required: true

    define_shape_methods
  end

  class StopGameSessionPlacementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Object that describes the canceled game session placement, with
    # `CANCELLED` status and an end time stamp.
    member game_session_placement : AWS::GameLift::GameSessionPlacement, "GameSessionPlacement"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_placement="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopMatchmakingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for a matchmaking ticket.
    member ticket_id : ::String, "TicketId", required: true

    define_shape_methods
  end

  class StopMatchmakingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Describes a support container in a container group. A support container
  # might be in a game server container group or a per-instance container
  # group. Support containers don't run game server processes.
  #
  # You can update a support container definition and deploy the updates to
  # an existing fleet. When creating or updating a game server container
  # group definition, use the property
  # [GameServerContainerDefinitionInput](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerContainerDefinitionInput.html).
  #
  # **Part of:**
  # [ContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
  #
  # **Returned by:**
  # [CreateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_CreateContainerGroupDefinition.html),
  # [DescribeContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_DescribeContainerGroupDefinition.html),
  # [ListContainerGroupDefinitions](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ListContainerGroupDefinitions.html),
  # [ListContainerGroupDefinitionVersions](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ListContainerGroupDefinitionVersions.html),
  # [UpdateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateContainerGroupDefinition.html)
  class SupportContainerDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The container definition identifier. Container names are unique within
    # a container group definition.
    member container_name : ::String, "ContainerName"

    # Indicates that the container relies on the status of other containers
    # in the same container group during its startup and shutdown sequences.
    # A container might have dependencies on multiple containers.
    member depends_on : ::Array(AWS::GameLift::ContainerDependency), "DependsOn"

    # A mount point that binds a path inside the container to a file or
    # directory on the host system and lets it access the file or directory.
    member mount_points : ::Array(AWS::GameLift::ContainerMountPoint), "MountPoints"

    # A set of environment variables that's passed to the container on
    # startup. See the
    # [ContainerDefinition::environment](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ContainerDefinition.html#ECS-Type-ContainerDefinition-environment)
    # parameter in the *Amazon Elastic Container Service API Reference*.
    member environment_override : ::Array(AWS::GameLift::ContainerEnvironment), "EnvironmentOverride"

    # Indicates whether the container is vital to the container group. If an
    # essential container fails, the entire container group restarts.
    member essential : ::Bool, "Essential"

    # A configuration for a non-terminal health check. A support container
    # automatically restarts if it stops functioning or if it fails this
    # health check.
    member health_check : AWS::GameLift::ContainerHealthCheck, "HealthCheck"

    # The URI to the image that Amazon GameLift Servers deploys to a
    # container fleet. For a more specific identifier, see
    # `ResolvedImageDigest`.
    member image_uri : ::String, "ImageUri"

    # The amount of memory that Amazon GameLift Servers makes available to
    # the container. If memory limits aren't set for an individual
    # container, the container shares the container group's total memory
    # allocation.
    #
    # **Related data type:** [ContainerGroupDefinition
    # TotalMemoryLimitMebibytes](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
    member memory_hard_limit_mebibytes : ::Int32, "MemoryHardLimitMebibytes"

    # A set of ports that allow access to the container from external users.
    # Processes running in the container can bind to one of these ports.
    # Container ports aren't directly accessed by inbound traffic. Amazon
    # GameLift Servers maps these container ports to externally accessible
    # connection ports, which are assigned as needed from the container
    # fleet's `ConnectionPortRange`.
    member port_configuration : AWS::GameLift::ContainerPortConfiguration, "PortConfiguration"

    # A unique and immutable identifier for the container image. The digest
    # is a SHA 256 hash of the container image manifest.
    member resolved_image_digest : ::String, "ResolvedImageDigest"

    # The number of vCPU units that are reserved for the container. If no
    # resources are reserved, the container shares the total vCPU limit for
    # the container group.
    #
    # **Related data type:** [ContainerGroupDefinition
    # TotalVcpuLimit](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
    member vcpu : ::Float64, "Vcpu", converter: AWS::JSON::Float64Converter

    # Linux-specific modifications that are applied to the default Docker
    # container configuration, such as Linux capabilities. For more
    # information see
    # [LinuxCapabilities](https://docs.aws.amazon.com/gamelift/latest/apireference/API_LinuxCapabilities.html).
    member linux_capabilities : AWS::GameLift::LinuxCapabilities, "LinuxCapabilities"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_name="
      @container_name.inspect(io)
      io << ", depends_on="
      @depends_on.inspect(io)
      io << ", mount_points="
      @mount_points.inspect(io)
      io << ", environment_override="
      @environment_override.inspect(io)
      io << ", essential="
      @essential.inspect(io)
      io << ", health_check="
      @health_check.inspect(io)
      io << ", image_uri="
      @image_uri.inspect(io)
      io << ", memory_hard_limit_mebibytes="
      @memory_hard_limit_mebibytes.inspect(io)
      io << ", port_configuration="
      io << "[REDACTED]"
      io << ", resolved_image_digest="
      @resolved_image_digest.inspect(io)
      io << ", vcpu="
      @vcpu.inspect(io)
      io << ", linux_capabilities="
      @linux_capabilities.inspect(io)
      io << ">"
    end
  end

  # Describes a support container in a container group. You can define a
  # support container in either a game server container group or a
  # per-instance container group. Support containers don't run game server
  # processes.
  #
  # This definition includes container configuration, resources, and start
  # instructions. Use this data type when creating or updating a container
  # group definition. For properties of a deployed support container, see
  # [SupportContainerDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_SupportContainerDefinition.html).
  #
  # **Use with:**
  # [CreateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_CreateContainerGroupDefinition.html),
  # [UpdateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateContainerGroupDefinition.html)
  class SupportContainerDefinitionInput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A string that uniquely identifies the container definition within a
    # container group.
    member container_name : ::String, "ContainerName", required: true

    # Establishes dependencies between this container and the status of
    # other containers in the same container group. A container can have
    # dependencies on multiple different containers.
    #
    # You can use dependencies to establish a startup/shutdown sequence
    # across the container group. For example, you might specify that
    # *ContainerB* has a `START` dependency on *ContainerA*. This dependency
    # means that *ContainerB* can't start until after *ContainerA* has
    # started. This dependency is reversed on shutdown, which means that
    # *ContainerB* must shut down before *ContainerA* can shut down.
    member depends_on : ::Array(AWS::GameLift::ContainerDependency), "DependsOn"

    # A mount point that binds a path inside the container to a file or
    # directory on the host system and lets it access the file or directory.
    member mount_points : ::Array(AWS::GameLift::ContainerMountPoint), "MountPoints"

    # A set of environment variables to pass to the container on startup.
    # See the
    # [ContainerDefinition::environment](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ContainerDefinition.html#ECS-Type-ContainerDefinition-environment)
    # parameter in the *Amazon Elastic Container Service API Reference*.
    member environment_override : ::Array(AWS::GameLift::ContainerEnvironment), "EnvironmentOverride"

    # Flags the container as vital for the container group to function
    # properly. If an essential container fails, the entire container group
    # restarts. At least one support container in a per-instance container
    # group must be essential. When flagging a container as essential, also
    # configure a health check so that the container can signal that it's
    # healthy.
    member essential : ::Bool, "Essential"

    # Configuration for a non-terminal health check. A container
    # automatically restarts if it stops functioning. With a health check,
    # you can define additional reasons to flag a container as unhealthy and
    # restart it. If an essential container fails a health check, the entire
    # container group restarts.
    member health_check : AWS::GameLift::ContainerHealthCheck, "HealthCheck"

    # **Required.**
    # The location of the container image to deploy to a container fleet.
    # Provide an image in an Amazon Elastic Container Registry public or
    # private repository. The repository must be in the same Amazon Web
    # Services account and Amazon Web Services Region where you're creating
    # the container group definition. For limits on image size, see [Amazon
    # GameLift Servers endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/gamelift.html).
    # You can use any of the following image URI formats:
    #
    # - Image ID only: `[AWS account].dkr.ecr.[AWS
    #   region].amazonaws.com/[repository ID]`
    # - Image ID and digest: `[AWS account].dkr.ecr.[AWS
    #   region].amazonaws.com/[repository ID]@[digest]`
    # - Image ID and tag: `[AWS account].dkr.ecr.[AWS
    #   region].amazonaws.com/[repository ID]:[tag]`
    member image_uri : ::String, "ImageUri", required: true

    # A specified amount of memory (in MiB) to reserve for this container.
    # If you don't specify a container-specific memory limit, the container
    # shares the container group's total memory allocation.
    #
    # **Related data type:**
    # [ContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
    # `TotalMemoryLimitMebibytes`
    member memory_hard_limit_mebibytes : ::Int32, "MemoryHardLimitMebibytes"

    # A set of ports that Amazon GameLift Servers can assign to processes in
    # a container. The container port configuration must have enough ports
    # for each container process that accepts inbound traffic connections. A
    # container port configuration can have one or more container port
    # ranges. Each range specifies starting and ending values as well as the
    # supported network protocol.
    #
    # Container ports aren't directly accessed by inbound traffic. Amazon
    # GameLift Servers maps each container port to an externally accessible
    # connection port (see the container fleet property
    # `ConnectionPortRange`).
    member port_configuration : AWS::GameLift::ContainerPortConfiguration, "PortConfiguration"

    # The number of vCPU units to reserve for this container. The container
    # can use more resources when needed, if available. If you don't reserve
    # vCPU units for this container, it shares the container group's total
    # vCPU limit.
    #
    # **Related data type:**
    # [ContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
    # TotalVcpuLimit
    member vcpu : ::Float64, "Vcpu", converter: AWS::JSON::Float64Converter

    # Linux-specific modifications that are applied to the default Docker
    # container configuration, such as Linux capabilities. For more
    # information see
    # [LinuxCapabilities](https://docs.aws.amazon.com/gamelift/latest/apireference/API_LinuxCapabilities.html).
    member linux_capabilities : AWS::GameLift::LinuxCapabilities, "LinuxCapabilities"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_name="
      @container_name.inspect(io)
      io << ", depends_on="
      @depends_on.inspect(io)
      io << ", mount_points="
      @mount_points.inspect(io)
      io << ", environment_override="
      @environment_override.inspect(io)
      io << ", essential="
      @essential.inspect(io)
      io << ", health_check="
      @health_check.inspect(io)
      io << ", image_uri="
      @image_uri.inspect(io)
      io << ", memory_hard_limit_mebibytes="
      @memory_hard_limit_mebibytes.inspect(io)
      io << ", port_configuration="
      io << "[REDACTED]"
      io << ", vcpu="
      @vcpu.inspect(io)
      io << ", linux_capabilities="
      @linux_capabilities.inspect(io)
      io << ">"
    end
  end

  class SuspendGameServerGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the game server group. Use either the name or
    # ARN value.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # **Required.**
    # The activity to suspend for this game server group.
    member suspend_actions : ::Array((AWS::GameLift::GameServerGroupAction | ::String)), "SuspendActions", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::GameServerGroupAction), required: true

    define_shape_methods
  end

  class SuspendGameServerGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that describes the game server group resource, with the
    # `SuspendedActions` property updated to reflect the suspended activity.
    member game_server_group : AWS::GameLift::GameServerGroup, "GameServerGroup"

    define_shape_methods
  end

  # A label that you can assign to a Amazon GameLift Servers resource.
  #
  # **Learn more**
  #
  # [Tagging Amazon Web Services
  # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
  # in the *Amazon Web Services General Reference*
  #
  # [Amazon Web Services Tagging
  # Strategies](http://aws.amazon.com/answers/account-management/aws-tagging-strategies/)
  #
  # **Related actions**
  #
  # [All APIs by
  # task](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-awssdk.html#reference-awssdk-resources-fleets)
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key for a developer-defined key value pair for tagging an Amazon
    # Web Services resource.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value for a developer-defined key value pair for tagging an Amazon
    # Web Services resource.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that uniquely identifies the Amazon GameLift Servers resource that you
    # want to assign tags to. Amazon GameLift Servers includes resource ARNs
    # in the data object for the resource. You can retrieve the ARN by
    # calling a `List` or `Describe` operation for the resource type.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of one or more tags to assign to the specified Amazon GameLift
    # Servers resource. Tags are developer-defined and structured as
    # key-value pairs. The maximum tag limit may be lower than stated. See
    # [Tagging Amazon Web Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # for tagging limits.
    member tags : ::Array(AWS::GameLift::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct TaggingFailedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested tagging operation did not succeed. This may be due to
  # invalid tag format or the maximum tag limit may have been exceeded.
  # Resolve the issue before retrying.
  class TaggingFailedException < ServiceError
    cbor_error TaggingFailedExceptionPayload, message: message
  end

  # Settings for a target-based scaling policy. A target-based policy tracks
  # a particular fleet metric and specifies a target value for the metric.
  # As player usage changes, the policy triggers Amazon GameLift Servers to
  # adjust capacity so that the metric returns to the target value. The
  # target configuration specifies settings as needed for the target based
  # policy, including the target value.
  class TargetConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Desired value to use with a target-based scaling policy. The value
    # must be relevant for whatever metric the scaling policy is using. For
    # example, in a policy using the metric PercentAvailableGameSessions,
    # the target value should be the preferred size of the fleet's buffer
    # (the percent of capacity that should be idle and ready for new game
    # sessions).
    member target_value : ::Float64, "TargetValue", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Settings for a target-based scaling policy as part of a
  # [GameServerGroupAutoScalingPolicy](https://docs.aws.amazon.com/gamelift/latest/apireference/API_GameServerGroupAutoScalingPolicy.html)
  # . These settings are used to create a target-based policy that tracks
  # the Amazon GameLift Servers FleetIQ metric
  # `"PercentUtilizedGameServers"` and specifies a target value for the
  # metric. As player usage changes, the policy triggers to adjust the game
  # server group capacity so that the metric returns to the target value.
  class TargetTrackingConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Desired value to use with a game server group target-based scaling
    # policy.
    member target_value : ::Float64, "TargetValue", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  struct TerminalRoutingStrategyExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is unable to resolve the routing for a particular alias
  # because it has a terminal `RoutingStrategy` associated with it. The
  # message returned in this exception is the message defined in the routing
  # strategy itself. Such requests should only be retried if the routing
  # strategy for the specified alias is modified.
  class TerminalRoutingStrategyException < ServiceError
    cbor_error TerminalRoutingStrategyExceptionPayload, message: message
  end

  class TerminateGameSessionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An identifier for the game session that is unique across all regions
    # to be terminated. The value is always a full ARN in the following
    # format: For Home Region game session -
    # `arn:aws:gamelift:::gamesession//`. For Remote Location game session -
    # `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId", required: true

    # **Required.**
    # The method to use to terminate the game session. Available methods
    # include:
    #
    # - `TRIGGER_ON_PROCESS_TERMINATE` – Prompts the Amazon GameLift
    #   Servers service to send an `OnProcessTerminate()` callback to the
    #   server process and initiate the normal game session shutdown
    #   sequence. The `OnProcessTerminate` method, which is implemented in
    #   the game server code, must include a call to the server SDK action
    #   `ProcessEnding()`, which is how the server process signals to Amazon
    #   GameLift Servers that a game session is ending. If the server
    #   process doesn't call `ProcessEnding()`, the game session termination
    #   won't conclude successfully.
    # - `FORCE_TERMINATE` – Prompts the Amazon GameLift Servers service to
    #   stop the server process immediately. Amazon GameLift Servers takes
    #   action (depending on the type of fleet) to shut down the server
    #   process without the normal game session shutdown sequence. This
    #   method is not available for game sessions that are running on
    #   Anywhere fleets unless the fleet is deployed with the Amazon
    #   GameLift Servers Agent. In this scenario, a force terminate request
    #   results in an invalid or bad request exception.
    member termination_mode : (AWS::GameLift::TerminationMode | ::String), "TerminationMode", converter: AWS::GameLift::Converters::TerminationMode, required: true

    define_shape_methods
  end

  class TerminateGameSessionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member game_session : AWS::GameLift::GameSession, "GameSession"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::TerminationMode, TerminationMode,
    {TriggerOnProcessTerminate, "TRIGGER_ON_PROCESS_TERMINATE", ""},
    {ForceTerminate, "FORCE_TERMINATE", ""},
  )

  # The domain name and port information for a UDP endpoint.
  class UDPEndpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The domain name of the UDP endpoint.
    member domain : ::String, "Domain"

    # The port number of the UDP endpoint. For Amazon GameLift Servers ping
    # beacons, this is typically port 7770.
    member port : ::Int32, "Port"

    define_shape_methods
  end

  struct UnauthorizedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The client failed authentication. Clients should not retry such
  # requests.
  class UnauthorizedException < ServiceError
    cbor_error UnauthorizedExceptionPayload, message: message
  end

  struct UnsupportedRegionExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation is not supported in the Region specified.
  class UnsupportedRegionException < ServiceError
    cbor_error UnsupportedRegionExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that uniquely identifies the Amazon GameLift Servers resource that you
    # want to remove tags from. Amazon GameLift Servers includes resource
    # ARNs in the data object for the resource. You can retrieve the ARN by
    # calling a `List` or `Describe` operation for the resource type.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of one or more tag keys to remove from the specified Amazon
    # GameLift Servers resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateAliasRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the alias that you want to update. You can use
    # either the alias ID or ARN value.
    member alias_id : ::String, "AliasId", required: true

    # A descriptive label that is associated with an alias. Alias names do
    # not need to be unique.
    member name : ::String, "Name"

    # A human-readable description of the alias.
    member description : ::String, "Description"

    # The routing configuration, including routing type and fleet target,
    # for the alias.
    member routing_strategy : AWS::GameLift::RoutingStrategy, "RoutingStrategy"

    define_shape_methods
  end

  class UpdateAliasResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The updated alias resource.
    member alias_ : AWS::GameLift::Alias, "Alias"

    define_shape_methods
  end

  class UpdateBuildRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the build to update. You can use either the
    # build ID or ARN value.
    member build_id : ::String, "BuildId", required: true

    # A descriptive label that is associated with a build. Build names do
    # not need to be unique.
    member name : ::String, "Name"

    # Version information that is associated with a build or script. Version
    # strings do not need to be unique.
    member version : ::String, "Version"

    define_shape_methods
  end

  class UpdateBuildResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The updated build resource.
    member build : AWS::GameLift::Build, "Build"

    define_shape_methods
  end

  class UpdateContainerFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the container fleet to update. You can use
    # either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # The name or ARN value of a new game server container group definition
    # to deploy on the fleet. If you're updating the fleet to a specific
    # version of a container group definition, use the ARN value and include
    # the version number. If you're updating the fleet to the latest version
    # of a container group definition, you can use the name value. You can't
    # remove a fleet's game server container group definition, you can only
    # update or replace it with another definition.
    #
    # Update a container group definition by calling
    # [UpdateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateContainerGroupDefinition.html).
    # This operation creates a
    # [ContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
    # resource with an incremented version.
    member game_server_container_group_definition_name : ::String, "GameServerContainerGroupDefinitionName"

    # The name or ARN value of a new per-instance container group definition
    # to deploy on the fleet. If you're updating the fleet to a specific
    # version of a container group definition, use the ARN value and include
    # the version number. If you're updating the fleet to the latest version
    # of a container group definition, you can use the name value.
    #
    # Update a container group definition by calling
    # [UpdateContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateContainerGroupDefinition.html).
    # This operation creates a
    # [ContainerGroupDefinition](https://docs.aws.amazon.com/gamelift/latest/apireference/API_ContainerGroupDefinition.html)
    # resource with an incremented version.
    #
    # To remove a fleet's per-instance container group definition, leave
    # this parameter empty and use the parameter `RemoveAttributes`.
    member per_instance_container_group_definition_name : ::String, "PerInstanceContainerGroupDefinitionName"

    # The number of times to replicate the game server container group on
    # each fleet instance. By default, Amazon GameLift Servers calculates
    # the maximum number of game server container groups that can fit on
    # each instance. You can remove this property value to use the
    # calculated value, or set it manually. If you set this number manually,
    # Amazon GameLift Servers uses your value as long as it's less than the
    # calculated maximum.
    member game_server_container_groups_per_instance : ::Int32, "GameServerContainerGroupsPerInstance"

    # A revised set of port numbers to open on each fleet instance. By
    # default, Amazon GameLift Servers calculates an optimal port range
    # based on your fleet configuration. If you previously set this
    # parameter manually, you can't reset this to use the calculated
    # settings.
    #
    # The port range must not overlap with the Amazon GameLift Servers
    # reserved port range `4092-4191`. This range is reserved for internal
    # Amazon GameLift Servers services.
    member instance_connection_port_range : AWS::GameLift::ConnectionPortRange, "InstanceConnectionPortRange"

    # A set of ports to add to the container fleet's inbound permissions.
    #
    # The port range must not overlap with the Amazon GameLift Servers
    # reserved port range `4092-4191`. This range is reserved for internal
    # Amazon GameLift Servers services.
    member instance_inbound_permission_authorizations : ::Array(AWS::GameLift::IpPermission), "InstanceInboundPermissionAuthorizations"

    # A set of ports to remove from the container fleet's inbound
    # permissions.
    member instance_inbound_permission_revocations : ::Array(AWS::GameLift::IpPermission), "InstanceInboundPermissionRevocations"

    # Instructions for how to deploy updates to a container fleet, if the
    # fleet update initiates a deployment. The deployment configuration lets
    # you determine how to replace fleet instances and what actions to take
    # if the deployment fails.
    member deployment_configuration : AWS::GameLift::DeploymentConfiguration, "DeploymentConfiguration"

    # A meaningful description of the container fleet.
    member description : ::String, "Description"

    # The name of an Amazon Web Services CloudWatch metric group to add this
    # fleet to.
    member metric_groups : ::Array(::String), "MetricGroups"

    # The game session protection policy to apply to all new game sessions
    # that are started in this fleet. Game sessions that already exist are
    # not affected.
    member new_game_session_protection_policy : (AWS::GameLift::ProtectionPolicy | ::String), "NewGameSessionProtectionPolicy", converter: AWS::GameLift::Converters::ProtectionPolicy

    # A policy that limits the number of game sessions that each individual
    # player can create on instances in this fleet. The limit applies for a
    # specified span of time.
    member game_session_creation_limit_policy : AWS::GameLift::GameSessionCreationLimitPolicy, "GameSessionCreationLimitPolicy"

    # The method for collecting container logs for the fleet.
    member log_configuration : AWS::GameLift::LogConfiguration, "LogConfiguration"

    # If set, this update removes a fleet's per-instance container group
    # definition. You can't remove a fleet's game server container group
    # definition.
    member remove_attributes : ::Array((AWS::GameLift::ContainerFleetRemoveAttribute | ::String)), "RemoveAttributes", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::ContainerFleetRemoveAttribute)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", game_server_container_group_definition_name="
      @game_server_container_group_definition_name.inspect(io)
      io << ", per_instance_container_group_definition_name="
      @per_instance_container_group_definition_name.inspect(io)
      io << ", game_server_container_groups_per_instance="
      @game_server_container_groups_per_instance.inspect(io)
      io << ", instance_connection_port_range="
      io << "[REDACTED]"
      io << ", instance_inbound_permission_authorizations="
      io << "[REDACTED]"
      io << ", instance_inbound_permission_revocations="
      io << "[REDACTED]"
      io << ", deployment_configuration="
      @deployment_configuration.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", metric_groups="
      @metric_groups.inspect(io)
      io << ", new_game_session_protection_policy="
      @new_game_session_protection_policy.inspect(io)
      io << ", game_session_creation_limit_policy="
      @game_session_creation_limit_policy.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ", remove_attributes="
      @remove_attributes.inspect(io)
      io << ">"
    end
  end

  class UpdateContainerFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of container fleet objects for all fleets that match the
    # request criteria.
    member container_fleet : AWS::GameLift::ContainerFleet, "ContainerFleet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_fleet="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateContainerGroupDefinitionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A descriptive identifier for the container group definition. The name
    # value must be unique in an Amazon Web Services Region.
    member name : ::String, "Name", required: true

    # An updated definition for the game server container in this group.
    # Define a game server container only when the container group type is
    # `GAME_SERVER`. You can pass in your container definitions as a JSON
    # file.
    member game_server_container_definition : AWS::GameLift::GameServerContainerDefinitionInput, "GameServerContainerDefinition"

    # One or more definitions for support containers in this group. You can
    # define a support container in any type of container group. You can
    # pass in your container definitions as a JSON file.
    member support_container_definitions : ::Array(AWS::GameLift::SupportContainerDefinitionInput), "SupportContainerDefinitions"

    # The maximum amount of memory (in MiB) to allocate to the container
    # group. All containers in the group share this memory. If you specify
    # memory limits for an individual container, the total value must be
    # greater than any individual container's memory limit.
    member total_memory_limit_mebibytes : ::Int32, "TotalMemoryLimitMebibytes"

    # The maximum amount of vCPU units to allocate to the container group (1
    # vCPU is equal to 1024 CPU units). All containers in the group share
    # these resources. If you set vCPU reservations for individual
    # containers, the total value must be equal to or greater than the sum
    # of the `Vcpu` values for all containers in the group.
    #
    # For a game server container group, Amazon GameLift Servers requires
    # either a total vCPU limit or a `Vcpu` value for the game server
    # container. If the container group has a total vCPU limit, Amazon
    # GameLift Servers uses this value to calculate how many game server
    # container groups fit on an instance. If the container group doesn't
    # have a total vCPU limit, its containers can use up to the instance's
    # available vCPU, and Amazon GameLift Servers uses the sum of the
    # containers' `Vcpu` values to calculate how many game server container
    # groups fit on an instance. To remove the total vCPU limit, omit this
    # parameter and set `RemoveAttributes` to `TOTAL_VCPU_LIMIT`.
    member total_vcpu_limit : ::Float64, "TotalVcpuLimit", converter: AWS::JSON::Float64Converter

    # A description for this update to the container group definition.
    member version_description : ::String, "VersionDescription"

    # The container group definition version to update. The new version
    # starts with values from the source version, and then updates values
    # included in this request.
    member source_version_number : ::Int32, "SourceVersionNumber"

    # The platform that all containers in the group use. Containers in a
    # group must run on the same operating system.
    #
    # **Note:**
    #
    # Amazon Linux 2 (AL2) will reach end of support on 6/30/2026. See more
    # details in the [Amazon Linux 2
    # FAQs](http://aws.amazon.com/amazon-linux-2/faqs/). For game servers
    # that are hosted on AL2 and use server SDK version 4.x for Amazon
    # GameLift Servers, first update the game server build to server SDK
    # 5.x, and then deploy to AL2023 instances. See [Migrate to server SDK
    # version
    # 5.](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-serversdk5-migration.html)
    member operating_system : (AWS::GameLift::ContainerOperatingSystem | ::String), "OperatingSystem", converter: AWS::GameLift::Converters::ContainerOperatingSystem

    # If set, this update removes the container group's total vCPU limit,
    # and the group's containers can use up to the instance's available
    # vCPU. You can't remove the total vCPU limit from a per-instance
    # container group. A game server container group needs either a total
    # vCPU limit or a `Vcpu` value for the game server container. You can't
    # set `TotalVcpuLimit` in the same request.
    member remove_attributes : ::Array((AWS::GameLift::ContainerGroupDefinitionRemoveAttribute | ::String)), "RemoveAttributes", converter: ::JSON::ArrayConverter(AWS::GameLift::Converters::ContainerGroupDefinitionRemoveAttribute)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", game_server_container_definition="
      io << "[REDACTED]"
      io << ", support_container_definitions="
      io << "[REDACTED]"
      io << ", total_memory_limit_mebibytes="
      @total_memory_limit_mebibytes.inspect(io)
      io << ", total_vcpu_limit="
      @total_vcpu_limit.inspect(io)
      io << ", version_description="
      @version_description.inspect(io)
      io << ", source_version_number="
      @source_version_number.inspect(io)
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", remove_attributes="
      @remove_attributes.inspect(io)
      io << ">"
    end
  end

  class UpdateContainerGroupDefinitionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The properties of the updated container group definition version.
    member container_group_definition : AWS::GameLift::ContainerGroupDefinition, "ContainerGroupDefinition"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_group_definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateFleetAttributesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to update attribute metadata for.
    # You can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # A descriptive label that is associated with a fleet. Fleet names do
    # not need to be unique.
    member name : ::String, "Name"

    # A human-readable description of a fleet.
    member description : ::String, "Description"

    # The game session protection policy to apply to all new game sessions
    # created in this fleet. Game sessions that already exist are not
    # affected. You can set protection for individual game sessions using
    # [UpdateGameSession](https://docs.aws.amazon.com/gamelift/latest/apireference/API_UpdateGameSession.html)
    # .
    #
    # - **NoProtection** -- The game session can be terminated during a
    #   scale-down event.
    # - **FullProtection** -- If the game session is in an `ACTIVE` status,
    #   it cannot be terminated during a scale-down event.
    member new_game_session_protection_policy : (AWS::GameLift::ProtectionPolicy | ::String), "NewGameSessionProtectionPolicy", converter: AWS::GameLift::Converters::ProtectionPolicy

    # Policy settings that limit the number of game sessions an individual
    # player can create over a span of time.
    member resource_creation_limit_policy : AWS::GameLift::ResourceCreationLimitPolicy, "ResourceCreationLimitPolicy"

    # The name of a metric group to add this fleet to. Use a metric group in
    # Amazon CloudWatch to aggregate the metrics from multiple fleets.
    # Provide an existing metric group name, or create a new metric group by
    # providing a new name. A fleet can only be in one metric group at a
    # time.
    member metric_groups : ::Array(::String), "MetricGroups"

    # Amazon GameLift Servers Anywhere configuration options.
    member anywhere_configuration : AWS::GameLift::AnywhereConfiguration, "AnywhereConfiguration"

    define_shape_methods
  end

  class UpdateFleetAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet that was updated.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    define_shape_methods
  end

  class UpdateFleetCapacityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to update capacity settings for. You
    # can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # The number of Amazon EC2 instances you want to maintain in the
    # specified fleet location. This value must fall between the minimum and
    # maximum size limits. Changes in desired instance value can take up to
    # 1 minute to be reflected when viewing the fleet's capacity settings.
    member desired_instances : ::Int32, "DesiredInstances"

    # The minimum number of instances that are allowed in the specified
    # fleet location. If this parameter is not set, the default is 0. This
    # parameter cannot be set when using a ManagedCapacityConfiguration
    # where ZeroCapacityStrategy has a value of SCALE_TO_AND_FROM_ZERO.
    member min_size : ::Int32, "MinSize"

    # The maximum number of instances that are allowed in the specified
    # fleet location. If this parameter is not set, the default is 1.
    member max_size : ::Int32, "MaxSize"

    # The name of a remote location to update fleet capacity settings for,
    # in the form of an Amazon Web Services Region code such as `us-west-2`.
    member location : ::String, "Location"

    # Configuration for Amazon GameLift Servers-managed capacity scaling
    # options.
    member managed_capacity_configuration : AWS::GameLift::ManagedCapacityConfiguration, "ManagedCapacityConfiguration"

    define_shape_methods
  end

  class UpdateFleetCapacityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet that was updated.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    # The remote location being updated, expressed as an Amazon Web Services
    # Region code, such as `us-west-2`.
    member location : ::String, "Location"

    # Configuration for Amazon GameLift Servers-managed capacity scaling
    # options.
    member managed_capacity_configuration : AWS::GameLift::ManagedCapacityConfiguration, "ManagedCapacityConfiguration"

    define_shape_methods
  end

  class UpdateFleetPortSettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to update port settings for. You can
    # use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # A collection of port settings to be added to the fleet resource.
    member inbound_permission_authorizations : ::Array(AWS::GameLift::IpPermission), "InboundPermissionAuthorizations"

    # A collection of port settings to be removed from the fleet resource.
    member inbound_permission_revocations : ::Array(AWS::GameLift::IpPermission), "InboundPermissionRevocations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", inbound_permission_authorizations="
      io << "[REDACTED]"
      io << ", inbound_permission_revocations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateFleetPortSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet that was updated.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers fleet resource and
    # uniquely identifies it. ARNs are unique across all Regions. Format is
    # `arn:aws:gamelift:::fleet/fleet-a1234567-b8c9-0d1e-2fa3-b45c6d7e8912`.
    member fleet_arn : ::String, "FleetArn"

    define_shape_methods
  end

  class UpdateGameServerGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the game server group. Use either the name or
    # ARN value.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # for an IAM role that allows Amazon GameLift Servers to access your
    # Amazon EC2 Auto Scaling groups.
    member role_arn : ::String, "RoleArn"

    # An updated list of Amazon EC2 instance types to use in the Auto
    # Scaling group. The instance definitions must specify at least two
    # different instance types that are supported by Amazon GameLift Servers
    # FleetIQ. This updated list replaces the entire current list of
    # instance definitions for the game server group. For more information
    # on instance types, see [EC2 Instance
    # Types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html)
    # in the *Amazon EC2 User Guide*. You can optionally specify capacity
    # weighting for each instance type. If no weight value is specified for
    # an instance type, it is set to the default value "1". For more
    # information about capacity weighting, see [Instance Weighting for
    # Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-instance-weighting.html)
    # in the Amazon EC2 Auto Scaling User Guide.
    member instance_definitions : ::Array(AWS::GameLift::InstanceDefinition), "InstanceDefinitions"

    # A flag that indicates whether instances in the game server group are
    # protected from early termination. Unprotected instances that have
    # active game servers running might be terminated during a scale-down
    # event, causing players to be dropped from the game. Protected
    # instances cannot be terminated while there are active game servers
    # running except in the event of a forced game server group deletion. An
    # exception to this is with Spot Instances, which can be terminated by
    # Amazon Web Services regardless of protection status. This property is
    # set to `NO_PROTECTION` by default.
    member game_server_protection_policy : (AWS::GameLift::GameServerProtectionPolicy | ::String), "GameServerProtectionPolicy", converter: AWS::GameLift::Converters::GameServerProtectionPolicy

    # Indicates how Amazon GameLift Servers FleetIQ balances the use of Spot
    # Instances and On-Demand Instances in the game server group. Method
    # options include the following:
    #
    # - `SPOT_ONLY` - Only Spot Instances are used in the game server group.
    #   If Spot Instances are unavailable or not viable for game hosting,
    #   the game server group provides no hosting capacity until Spot
    #   Instances can again be used. Until then, no new instances are
    #   started, and the existing nonviable Spot Instances are terminated
    #   (after current gameplay ends) and are not replaced.
    # - `SPOT_PREFERRED` - (default value) Spot Instances are used whenever
    #   available in the game server group. If Spot Instances are
    #   unavailable, the game server group continues to provide hosting
    #   capacity by falling back to On-Demand Instances. Existing nonviable
    #   Spot Instances are terminated (after current gameplay ends) and are
    #   replaced with new On-Demand Instances.
    # - `ON_DEMAND_ONLY` - Only On-Demand Instances are used in the game
    #   server group. No Spot Instances are used, even when available, while
    #   this balancing strategy is in force.
    member balancing_strategy : (AWS::GameLift::BalancingStrategy | ::String), "BalancingStrategy", converter: AWS::GameLift::Converters::BalancingStrategy

    define_shape_methods
  end

  class UpdateGameServerGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that describes the game server group resource with updated
    # properties.
    member game_server_group : AWS::GameLift::GameServerGroup, "GameServerGroup"

    define_shape_methods
  end

  class UpdateGameServerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the game server group where the game server is
    # running.
    member game_server_group_name : ::String, "GameServerGroupName", required: true

    # **Required.**
    # A custom string that uniquely identifies the game server to update.
    member game_server_id : ::String, "GameServerId", required: true

    # A set of custom game server properties, formatted as a single string
    # value. This data is passed to a game client or service when it
    # requests information on game servers.
    member game_server_data : ::String, "GameServerData"

    # Indicates if the game server is available or is currently hosting
    # gameplay. You can update a game server status from `AVAILABLE` to
    # `UTILIZED`, but you can't change the status from `UTILIZED` to
    # `AVAILABLE`.
    member utilization_status : (AWS::GameLift::GameServerUtilizationStatus | ::String), "UtilizationStatus", converter: AWS::GameLift::Converters::GameServerUtilizationStatus

    # Indicates health status of the game server. A request that includes
    # this parameter updates the game server's *LastHealthCheckTime*
    # timestamp.
    member health_check : (AWS::GameLift::GameServerHealthCheck | ::String), "HealthCheck", converter: AWS::GameLift::Converters::GameServerHealthCheck

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_server_group_name="
      @game_server_group_name.inspect(io)
      io << ", game_server_id="
      @game_server_id.inspect(io)
      io << ", game_server_data="
      io << "[REDACTED]"
      io << ", utilization_status="
      @utilization_status.inspect(io)
      io << ", health_check="
      @health_check.inspect(io)
      io << ">"
    end
  end

  class UpdateGameServerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Object that describes the newly updated game server.
    member game_server : AWS::GameLift::GameServer, "GameServer"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_server="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateGameSessionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An identifier for the game session that is unique across all regions
    # to update. The value is always a full ARN in the following format: For
    # Home Region game session - `arn:aws:gamelift:::gamesession//`. For
    # Remote Location game session - `arn:aws:gamelift:::gamesession///`.
    member game_session_id : ::String, "GameSessionId", required: true

    # The maximum number of players that can be connected simultaneously to
    # the game session.
    member maximum_player_session_count : ::Int32, "MaximumPlayerSessionCount"

    # A descriptive label that is associated with a game session. Session
    # names do not need to be unique.
    member name : ::String, "Name"

    # A policy that determines whether the game session is accepting new
    # players.
    member player_session_creation_policy : (AWS::GameLift::PlayerSessionCreationPolicy | ::String), "PlayerSessionCreationPolicy", converter: AWS::GameLift::Converters::PlayerSessionCreationPolicy

    # Game session protection policy to apply to this game session only.
    #
    # - `NoProtection` -- The game session can be terminated during a
    #   scale-down event.
    # - `FullProtection` -- If the game session is in an `ACTIVE` status, it
    #   cannot be terminated during a scale-down event.
    member protection_policy : (AWS::GameLift::ProtectionPolicy | ::String), "ProtectionPolicy", converter: AWS::GameLift::Converters::ProtectionPolicy

    # A set of key-value pairs that can store custom data in a game session.
    # For example: `{"Key": "difficulty", "Value": "novice"}`. You can use
    # this parameter to modify game properties in an active game session.
    # This action adds new properties and modifies existing properties.
    # There is no way to delete properties. For an example, see [Update the
    # value of a game
    # property](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-client-api.html#game-properties-update).
    #
    # **Note:**
    #
    # - Avoid using periods (".") in property keys if you plan to search for
    #   game sessions by properties. Property keys containing periods cannot
    #   be searched and will be filtered out from search results due to
    #   search index limitations.
    # - If you use SearchGameSessions API, there is a limit of 500 game
    #   property keys across all game sessions and all fleets per region. If
    #   the limit is exceeded, there will potentially be game session
    #   entries missing from SearchGameSessions API results.
    member game_properties : ::Array(AWS::GameLift::GameProperty), "GameProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_id="
      @game_session_id.inspect(io)
      io << ", maximum_player_session_count="
      @maximum_player_session_count.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", player_session_creation_policy="
      @player_session_creation_policy.inspect(io)
      io << ", protection_policy="
      @protection_policy.inspect(io)
      io << ", game_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateGameSessionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The updated game session properties.
    member game_session : AWS::GameLift::GameSession, "GameSession"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateGameSessionQueueRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A descriptive label that is associated with game session queue. Queue
    # names must be unique within each Region. You can use either the queue
    # ID or ARN value.
    member name : ::String, "Name", required: true

    # The maximum time, in seconds, that a new game session placement
    # request remains in the queue. When a request exceeds this time, the
    # game session placement changes to a `TIMED_OUT` status.
    #
    # **Note:**
    #
    # The minimum value is 10 and the maximum value is 600.
    member timeout_in_seconds : ::Int32, "TimeoutInSeconds"

    # A set of policies that enforce a sliding cap on player latency when
    # processing game sessions placement requests. 	Use multiple policies to
    # gradually relax the cap over time if Amazon GameLift Servers can't
    # make a placement. 	 Policies are evaluated in order starting with the
    # lowest maximum latency value. When updating policies, provide a
    # complete collection of policies.
    member player_latency_policies : ::Array(AWS::GameLift::PlayerLatencyPolicy), "PlayerLatencyPolicies"

    # A list of fleets and/or fleet aliases that can be used to fulfill game
    # session placement requests in the queue. Destinations are identified
    # by either a fleet ARN or a fleet alias ARN, and are listed in order of
    # placement preference. When updating this list, provide a complete list
    # of destinations.
    member destinations : ::Array(AWS::GameLift::GameSessionQueueDestination), "Destinations"

    # A list of locations where a queue is allowed to place new game
    # sessions. Locations are specified in the form of Amazon Web Services
    # Region codes, such as `us-west-2`. If this parameter is not set, game
    # sessions can be placed in any queue location. To remove an existing
    # filter configuration, pass in an empty set.
    member filter_configuration : AWS::GameLift::FilterConfiguration, "FilterConfiguration"

    # Custom settings to use when prioritizing destinations and locations
    # for game session placements. This configuration replaces the default
    # prioritization process. Priority types that are not explicitly named
    # will be automatically applied at the end of the prioritization
    # process. To remove an existing priority configuration, pass in an
    # empty set.
    member priority_configuration : AWS::GameLift::PriorityConfiguration, "PriorityConfiguration"

    # Information to be added to all events that are related to this game
    # session queue.
    member custom_event_data : ::String, "CustomEventData"

    # An SNS topic ARN that is set up to receive game session placement
    # notifications. See [Setting up notifications for game session
    # placement](https://docs.aws.amazon.com/gamelift/latest/developerguide/queue-notification.html).
    member notification_target : ::String, "NotificationTarget"

    # Log delivery destinations to add to the queue's log configuration
    # (`LogConfiguration`).
    member add_log_delivery_destinations : ::Array(AWS::GameLift::LogDeliveryDestination), "AddLogDeliveryDestinations"

    # Log delivery destinations to remove from the queue's log configuration
    # (`LogConfiguration`).
    member remove_log_delivery_destinations : ::Array(AWS::GameLift::LogDeliveryDestination), "RemoveLogDeliveryDestinations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", timeout_in_seconds="
      @timeout_in_seconds.inspect(io)
      io << ", player_latency_policies="
      @player_latency_policies.inspect(io)
      io << ", destinations="
      @destinations.inspect(io)
      io << ", filter_configuration="
      @filter_configuration.inspect(io)
      io << ", priority_configuration="
      @priority_configuration.inspect(io)
      io << ", custom_event_data="
      io << "[REDACTED]"
      io << ", notification_target="
      @notification_target.inspect(io)
      io << ", add_log_delivery_destinations="
      @add_log_delivery_destinations.inspect(io)
      io << ", remove_log_delivery_destinations="
      @remove_log_delivery_destinations.inspect(io)
      io << ">"
    end
  end

  class UpdateGameSessionQueueResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that describes the newly updated game session queue.
    member game_session_queue : AWS::GameLift::GameSessionQueue, "GameSessionQueue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " game_session_queue="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMatchmakingConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the matchmaking configuration to update. You
    # can use either the configuration name or ARN value.
    member name : ::String, "Name", required: true

    # A description for the matchmaking configuration.
    member description : ::String, "Description"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # that is assigned to a Amazon GameLift Servers game session queue
    # resource and uniquely identifies it. ARNs are unique across all
    # Regions. Format is `arn:aws:gamelift:::gamesessionqueue/`. Queues can
    # be located in any Region. Queues are used to start new Amazon GameLift
    # Servers-hosted game sessions for matches that are created with this
    # matchmaking configuration. A matchmaking configuration supports only
    # one queue; if you specify more than one ARN, the request fails with an
    # `InvalidRequestException`. If `FlexMatchMode` is set to `STANDALONE`,
    # do not set this parameter.
    member game_session_queue_arns : ::Array(::String), "GameSessionQueueArns"

    # The maximum duration, in seconds, that a matchmaking ticket can remain
    # in process before timing out. Requests that fail due to timing out can
    # be resubmitted as needed.
    member request_timeout_seconds : ::Int32, "RequestTimeoutSeconds"

    # The length of time (in seconds) to wait for players to accept a
    # proposed match, if acceptance is required.
    member acceptance_timeout_seconds : ::Int32, "AcceptanceTimeoutSeconds"

    # A flag that indicates whether a match that was created with this
    # configuration must be accepted by the matched players. To require
    # acceptance, set to TRUE. With this option enabled, matchmaking tickets
    # use the status `REQUIRES_ACCEPTANCE` to indicate when a completed
    # potential match is waiting for player acceptance.
    member acceptance_required : ::Bool, "AcceptanceRequired"

    # A unique identifier for the matchmaking rule set to use with this
    # configuration. You can use either the rule set name or ARN value. A
    # matchmaking configuration can only use rule sets that are defined in
    # the same Region.
    member rule_set_name : ::String, "RuleSetName"

    # An SNS topic ARN that is set up to receive matchmaking notifications.
    # See [Setting up notifications for
    # matchmaking](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-notification.html)
    # for more information.
    member notification_target : ::String, "NotificationTarget"

    # The number of player slots in a match to keep open for future players.
    # For example, if the configuration's rule set specifies a match for a
    # single 12-person team, and the additional player count is set to 2,
    # only 10 players are selected for the match. This parameter is not used
    # if `FlexMatchMode` is set to `STANDALONE`.
    member additional_player_count : ::Int32, "AdditionalPlayerCount"

    # Information to add to all events related to the matchmaking
    # configuration.
    member custom_event_data : ::String, "CustomEventData"

    # A set of key-value pairs that can store custom data in a game session.
    # For example: `{"Key": "difficulty", "Value": "novice"}`. This
    # information is added to the new `GameSession` object that is created
    # for a successful match. This parameter is not used if `FlexMatchMode`
    # is set to `STANDALONE`.
    #
    # **Note:**
    #
    # - Avoid using periods (".") in property keys if you plan to search for
    #   game sessions by properties. Property keys containing periods cannot
    #   be searched and will be filtered out from search results due to
    #   search index limitations.
    # - If you use SearchGameSessions API, there is a limit of 500 game
    #   property keys across all game sessions and all fleets per region. If
    #   the limit is exceeded, there will potentially be game session
    #   entries missing from SearchGameSessions API results.
    member game_properties : ::Array(AWS::GameLift::GameProperty), "GameProperties"

    # A set of custom game session properties, formatted as a single string
    # value. This data is passed to a game server process with a request to
    # start a new game session. For more information, see [Start a game
    # session](https://docs.aws.amazon.com/gamelift/latest/developerguide/gamelift-sdk-server-api.html#gamelift-sdk-server-startsession).
    # This information is added to the game session that is created for a
    # successful match. This parameter is not used if `FlexMatchMode` is set
    # to `STANDALONE`.
    member game_session_data : ::String, "GameSessionData"

    # The method that is used to backfill game sessions created with this
    # matchmaking configuration. Specify MANUAL when your game manages
    # backfill requests manually or does not use the match backfill feature.
    # Specify AUTOMATIC to have GameLift create a match backfill request
    # whenever a game session has one or more open slots. Learn more about
    # manual and automatic backfill in [Backfill Existing Games with
    # FlexMatch](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-backfill.html).
    # Automatic backfill is not available when `FlexMatchMode` is set to
    # `STANDALONE`.
    member backfill_mode : (AWS::GameLift::BackfillMode | ::String), "BackfillMode", converter: AWS::GameLift::Converters::BackfillMode

    # Indicates whether this matchmaking configuration is being used with
    # Amazon GameLift Servers hosting or as a standalone matchmaking
    # solution.
    #
    # - **STANDALONE** - FlexMatch forms matches and returns match
    #   information, including players and team assignments, in a
    #   [MatchmakingSucceeded](https://docs.aws.amazon.com/gamelift/latest/flexmatchguide/match-events.html#match-events-matchmakingsucceeded)
    #   event.
    # - **WITH_QUEUE** - FlexMatch forms matches and uses the specified
    #   Amazon GameLift Servers queue to start a game session for the match.
    member flex_match_mode : (AWS::GameLift::FlexMatchMode | ::String), "FlexMatchMode", converter: AWS::GameLift::Converters::FlexMatchMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", game_session_queue_arns="
      @game_session_queue_arns.inspect(io)
      io << ", request_timeout_seconds="
      @request_timeout_seconds.inspect(io)
      io << ", acceptance_timeout_seconds="
      @acceptance_timeout_seconds.inspect(io)
      io << ", acceptance_required="
      @acceptance_required.inspect(io)
      io << ", rule_set_name="
      @rule_set_name.inspect(io)
      io << ", notification_target="
      @notification_target.inspect(io)
      io << ", additional_player_count="
      @additional_player_count.inspect(io)
      io << ", custom_event_data="
      io << "[REDACTED]"
      io << ", game_properties="
      io << "[REDACTED]"
      io << ", game_session_data="
      io << "[REDACTED]"
      io << ", backfill_mode="
      @backfill_mode.inspect(io)
      io << ", flex_match_mode="
      @flex_match_mode.inspect(io)
      io << ">"
    end
  end

  class UpdateMatchmakingConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The updated matchmaking configuration.
    member configuration : AWS::GameLift::MatchmakingConfiguration, "Configuration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRuntimeConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the fleet to update runtime configuration for.
    # You can use either the fleet ID or ARN value.
    member fleet_id : ::String, "FleetId", required: true

    # **Required.**
    # Instructions for launching server processes on fleet computes. Server
    # processes run either a custom game build executable or a Amazon
    # GameLift Servers Realtime script. The runtime configuration lists the
    # types of server processes to run, how to launch them, and the number
    # of processes to run concurrently.
    member runtime_configuration : AWS::GameLift::RuntimeConfiguration, "RuntimeConfiguration", required: true

    define_shape_methods
  end

  class UpdateRuntimeConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The runtime configuration currently in use by computes in the fleet.
    # If the update is successful, all property changes are shown.
    member runtime_configuration : AWS::GameLift::RuntimeConfiguration, "RuntimeConfiguration"

    define_shape_methods
  end

  class UpdateScriptRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the Realtime script to update. You can use
    # either the script ID or ARN value.
    member script_id : ::String, "ScriptId", required: true

    # A descriptive label that is associated with a script. Script names do
    # not need to be unique.
    member name : ::String, "Name"

    # Version information that is associated with a build or script. Version
    # strings do not need to be unique.
    member version : ::String, "Version"

    # The location of the Amazon S3 bucket where a zipped file containing
    # your Realtime scripts is stored. The storage location must specify the
    # Amazon S3 bucket name, the zip file name (the "key"), and a role ARN
    # that allows Amazon GameLift Servers to access the Amazon S3 storage
    # location. The S3 bucket must be in the same Region where you want to
    # create a new script. By default, Amazon GameLift Servers uploads the
    # latest version of the zip file; if you have S3 object versioning
    # turned on, you can use the `ObjectVersion` parameter to specify an
    # earlier version.
    member storage_location : AWS::GameLift::S3Location, "StorageLocation"

    # A data object containing your Realtime scripts and dependencies as a
    # zip file. The zip file can have one or multiple files. Maximum size of
    # a zip file is 5 MB.
    #
    # When using the Amazon Web Services CLI tool to create a script, this
    # parameter is set to the zip file name. It must be prepended with the
    # string "fileb://" to indicate that the file data is a binary object.
    # For example: `--zip-file fileb://myRealtimeScript.zip`.
    member zip_file : ::Bytes, "ZipFile", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  class UpdateScriptResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The newly created script record with a unique script ID. The new
    # script's storage location reflects an Amazon S3 location: (1) If the
    # script was uploaded from an S3 bucket under your account, the storage
    # location reflects the information that was provided in the
    # *CreateScript* request; (2) If the script file was uploaded from a
    # local zip file, the storage location reflects an S3 location
    # controlled by the Amazon GameLift Servers service.
    member script : AWS::GameLift::Script, "Script"

    define_shape_methods
  end

  class ValidateMatchmakingRuleSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A collection of matchmaking rules to validate, formatted as a JSON
    # string.
    member rule_set_body : ::String, "RuleSetBody", required: true

    define_shape_methods
  end

  class ValidateMatchmakingRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A response indicating whether the rule set is valid.
    member valid : ::Bool, "Valid"

    define_shape_methods
  end

  # Represents an authorization for a VPC peering connection between the VPC
  # for an Amazon GameLift Servers fleet and another VPC on an account you
  # have access to. This authorization must exist and be valid for the
  # peering connection to be established. Authorizations are valid for 24
  # hours after they are issued.
  #
  # **Related actions**
  #
  # [All APIs by
  # task](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-awssdk.html#reference-awssdk-resources-fleets)
  class VpcPeeringAuthorization
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the Amazon Web Services account that you use
    # to manage your Amazon GameLift Servers fleet. You can find your
    # Account ID in the Amazon Web Services Management Console under account
    # settings.
    member game_lift_aws_account_id : ::String, "GameLiftAwsAccountId"

    # The authorization's peer VPC Amazon Web Services account ID.
    member peer_vpc_aws_account_id : ::String, "PeerVpcAwsAccountId"

    # A unique identifier for a VPC with resources to be accessed by your
    # Amazon GameLift Servers fleet. The VPC must be in the same Region as
    # your fleet. To look up a VPC ID, use the [VPC
    # Dashboard](https://console.aws.amazon.com/vpc/) in the Amazon Web
    # Services Management Console. Learn more about VPC peering in [VPC
    # Peering with Amazon GameLift Servers
    # Fleets](https://docs.aws.amazon.com/gamelift/latest/developerguide/vpc-peering.html).
    member peer_vpc_id : ::String, "PeerVpcId"

    # Time stamp indicating when this authorization was issued. Format is a
    # number expressed in Unix time as milliseconds (for example
    # `"1469498468.057"`).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Time stamp indicating when this authorization expires (24 hours after
    # issuance). Format is a number expressed in Unix time as milliseconds
    # (for example `"1469498468.057"`).
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents a peering connection between a VPC on one of your Amazon Web
  # Services accounts and the VPC for your Amazon GameLift Servers fleets.
  # This record may be for an active peering connection or a pending
  # connection that has not yet been established.
  #
  # **Related actions**
  #
  # [All APIs by
  # task](https://docs.aws.amazon.com/gamelift/latest/developerguide/reference-awssdk.html#reference-awssdk-resources-fleets)
  class VpcPeeringConnection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the fleet. This ID determines the ID of the
    # Amazon GameLift Servers VPC for your fleet.
    member fleet_id : ::String, "FleetId"

    # The Amazon Resource Name
    # ([ARN](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-arn-format.html))
    # associated with the GameLift fleet resource for this connection.
    member fleet_arn : ::String, "FleetArn"

    # CIDR block of IPv4 addresses assigned to the VPC peering connection
    # for the GameLift VPC. The peered VPC also has an IPv4 CIDR block
    # associated with it; these blocks cannot overlap or the peering
    # connection cannot be created.
    member ip_v4_cidr_block : ::String, "IpV4CidrBlock"

    # A unique identifier that is automatically assigned to the connection
    # record. This ID is referenced in VPC peering connection events, and is
    # used when deleting a connection.
    member vpc_peering_connection_id : ::String, "VpcPeeringConnectionId"

    # The status information about the connection. Status indicates if a
    # connection is pending, successful, or failed.
    member status : AWS::GameLift::VpcPeeringConnectionStatus, "Status"

    # A unique identifier for a VPC with resources to be accessed by your
    # Amazon GameLift Servers fleet. The VPC must be in the same Region as
    # your fleet. To look up a VPC ID, use the [VPC
    # Dashboard](https://console.aws.amazon.com/vpc/) in the Amazon Web
    # Services Management Console. Learn more about VPC peering in [VPC
    # Peering with Amazon GameLift Servers
    # Fleets](https://docs.aws.amazon.com/gamelift/latest/developerguide/vpc-peering.html).
    member peer_vpc_id : ::String, "PeerVpcId"

    # A unique identifier for the VPC that contains the Amazon GameLift
    # Servers fleet for this connection. This VPC is managed by Amazon
    # GameLift Servers and does not appear in your Amazon Web Services
    # account.
    member game_lift_vpc_id : ::String, "GameLiftVpcId"

    define_shape_methods
  end

  # Represents status information for a VPC peering connection. Status codes
  # and messages are provided from EC2 (see
  # [VpcPeeringConnectionStateReason](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_VpcPeeringConnectionStateReason.html)).
  # Connection status information is also communicated as a fleet event.
  class VpcPeeringConnectionStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Code indicating the status of a VPC peering connection.
    member code : ::String, "Code"

    # Additional messaging associated with the connection status.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GameLift::ZeroCapacityStrategy, ZeroCapacityStrategy,
    {Manual, "MANUAL", ""},
    {ScaleToAndFromZero, "SCALE_TO_AND_FROM_ZERO", ""},
  )
end
