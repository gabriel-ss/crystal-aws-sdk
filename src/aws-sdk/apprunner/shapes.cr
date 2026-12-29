require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AppRunner
  class AssociateCustomDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service that you want
    # to associate a custom domain name with.
    member service_arn : ::String, "ServiceArn", required: true

    # **Required.**
    # A custom domain endpoint to associate. Specify a root domain (for
    # example, `example.com`), a subdomain (for example, `login.example.com`
    # or `admin.login.example.com`), or a wildcard (for example,
    # `*.example.com`).
    member domain_name : ::String, "DomainName", required: true

    # Set to `true` to associate the subdomain `www.DomainName` with the App
    # Runner service in addition to the base domain.
    #
    # Default: `true`
    member enable_www_subdomain : ::Bool, "EnableWWWSubdomain"

    define_shape_methods
  end

  class AssociateCustomDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The App Runner subdomain of the App Runner service. The custom domain
    # name is mapped to this target name.
    member dns_target : ::String, "DNSTarget", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service with which a
    # custom domain name is associated.
    member service_arn : ::String, "ServiceArn", required: true

    # **Required.**
    # A description of the domain name that's being associated.
    member custom_domain : AWS::AppRunner::CustomDomain, "CustomDomain", required: true

    # **Required.**
    # DNS Target records for the custom domains of this Amazon VPC.
    member vpc_dns_targets : ::Array(AWS::AppRunner::VpcDNSTarget), "VpcDNSTargets", required: true

    define_shape_methods
  end

  # Describes resources needed to authenticate access to some source
  # repositories. The specific resource depends on the repository provider.
  class AuthenticationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the App Runner connection that
    # enables the App Runner service to connect to a source repository. It's
    # required for GitHub code repositories.
    member connection_arn : ::String, "ConnectionArn"

    # The Amazon Resource Name (ARN) of the IAM role that grants the App
    # Runner service access to a source repository. It's required for ECR
    # image repositories (but not for ECR Public repositories).
    member access_role_arn : ::String, "AccessRoleArn"

    define_shape_methods
  end

  # Describes an App Runner automatic scaling configuration resource.
  #
  # A higher `MinSize` increases the spread of your App Runner service over
  # more Availability Zones in the Amazon Web Services Region. The tradeoff
  # is a higher minimal cost.
  #
  # A lower `MaxSize` controls your cost. The tradeoff is lower
  # responsiveness during peak demand.
  #
  # Multiple revisions of a configuration might have the same
  # `AutoScalingConfigurationName` and different
  # `AutoScalingConfigurationRevision` values.
  class AutoScalingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of this auto scaling configuration.
    member auto_scaling_configuration_arn : ::String, "AutoScalingConfigurationArn"

    # The customer-provided auto scaling configuration name. It can be used
    # in multiple revisions of a configuration.
    member auto_scaling_configuration_name : ::String, "AutoScalingConfigurationName"

    # The revision of this auto scaling configuration. It's unique among all
    # the active configurations (`"Status": "ACTIVE"`) that share the same
    # `AutoScalingConfigurationName`.
    member auto_scaling_configuration_revision : ::Int32, "AutoScalingConfigurationRevision"

    # It's set to `true` for the configuration with the highest `Revision`
    # among all configurations that share the same
    # `AutoScalingConfigurationName`. It's set to `false` otherwise.
    member latest : ::Bool, "Latest"

    # The current state of the auto scaling configuration. If the status of
    # a configuration revision is `INACTIVE`, it was deleted and can't be
    # used. Inactive configuration revisions are permanently removed some
    # time after they are deleted.
    member status : (AWS::AppRunner::AutoScalingConfigurationStatus | ::String), "Status", converter: AWS::AppRunner::Converters::AutoScalingConfigurationStatus

    # The maximum number of concurrent requests that an instance processes.
    # If the number of concurrent requests exceeds this limit, App Runner
    # scales the service up.
    member max_concurrency : ::Int32, "MaxConcurrency"

    # The minimum number of instances that App Runner provisions for a
    # service. The service always has at least `MinSize` provisioned
    # instances. Some of them actively serve traffic. The rest of them
    # (provisioned and inactive instances) are a cost-effective compute
    # capacity reserve and are ready to be quickly activated. You pay for
    # memory usage of all the provisioned instances. You pay for CPU usage
    # of only the active subset.
    #
    # App Runner temporarily doubles the number of provisioned instances
    # during deployments, to maintain the same capacity for both old and new
    # code.
    member min_size : ::Int32, "MinSize"

    # The maximum number of instances that a service scales up to. At most
    # `MaxSize` instances actively serve traffic for your service.
    member max_size : ::Int32, "MaxSize"

    # The time when the auto scaling configuration was created. It's in Unix
    # time stamp format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the auto scaling configuration was deleted. It's in Unix
    # time stamp format.
    member deleted_at : ::Time, "DeletedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates if this auto scaling configuration has an App Runner service
    # associated with it. A value of `true` indicates one or more services
    # are associated. A value of `false` indicates no services are
    # associated.
    member has_associated_service : ::Bool, "HasAssociatedService"

    # Indicates if this auto scaling configuration should be used as the
    # default for a new App Runner service that does not have an auto
    # scaling configuration ARN specified during creation. Each account can
    # have only one default `AutoScalingConfiguration` per region. The
    # default `AutoScalingConfiguration` can be any revision under the same
    # `AutoScalingConfigurationName`.
    member is_default : ::Bool, "IsDefault"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::AutoScalingConfigurationStatus, AutoScalingConfigurationStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Provides summary information about an App Runner automatic scaling
  # configuration resource.
  #
  # This type contains limited information about an auto scaling
  # configuration. It includes only identification information, without
  # configuration details. It's returned by the
  # ListAutoScalingConfigurations action. Complete configuration information
  # is returned by the CreateAutoScalingConfiguration,
  # DescribeAutoScalingConfiguration, and DeleteAutoScalingConfiguration
  # actions using the AutoScalingConfiguration type.
  class AutoScalingConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of this auto scaling configuration.
    member auto_scaling_configuration_arn : ::String, "AutoScalingConfigurationArn"

    # The customer-provided auto scaling configuration name. It can be used
    # in multiple revisions of a configuration.
    member auto_scaling_configuration_name : ::String, "AutoScalingConfigurationName"

    # The revision of this auto scaling configuration. It's unique among all
    # the active configurations (`"Status": "ACTIVE"`) with the same
    # `AutoScalingConfigurationName`.
    member auto_scaling_configuration_revision : ::Int32, "AutoScalingConfigurationRevision", default: 0

    # The current state of the auto scaling configuration. If the status of
    # a configuration revision is `INACTIVE`, it was deleted and can't be
    # used. Inactive configuration revisions are permanently removed some
    # time after they are deleted.
    member status : (AWS::AppRunner::AutoScalingConfigurationStatus | ::String), "Status", converter: AWS::AppRunner::Converters::AutoScalingConfigurationStatus

    # The time when the auto scaling configuration was created. It's in Unix
    # time stamp format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates if this auto scaling configuration has an App Runner service
    # associated with it. A value of `true` indicates one or more services
    # are associated. A value of `false` indicates no services are
    # associated.
    member has_associated_service : ::Bool, "HasAssociatedService"

    # Indicates if this auto scaling configuration should be used as the
    # default for a new App Runner service that does not have an auto
    # scaling configuration ARN specified during creation. Each account can
    # have only one default `AutoScalingConfiguration` per region. The
    # default `AutoScalingConfiguration` can be any revision under the same
    # `AutoScalingConfigurationName`.
    member is_default : ::Bool, "IsDefault"

    define_shape_methods
  end

  # Describes a certificate CNAME record to add to your DNS. For more
  # information, see
  # [AssociateCustomDomain](https://docs.aws.amazon.com/apprunner/latest/api/API_AssociateCustomDomain.html).
  class CertificateValidationRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The certificate CNAME record name.
    member name : ::String, "Name"

    # The record type, always `CNAME`.
    member type_ : ::String, "Type"

    # The certificate CNAME record value.
    member value : ::String, "Value"

    # The current state of the certificate CNAME record validation. It
    # should change to `SUCCESS` after App Runner completes validation with
    # your DNS.
    member status : (AWS::AppRunner::CertificateValidationRecordStatus | ::String), "Status", converter: AWS::AppRunner::Converters::CertificateValidationRecordStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::CertificateValidationRecordStatus, CertificateValidationRecordStatus,
    {PendingValidation, "PENDING_VALIDATION", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # Describes the configuration that App Runner uses to build and run an App
  # Runner service from a source code repository.
  class CodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source of the App Runner configuration. Values are interpreted as
    # follows:
    #
    # - `REPOSITORY` – App Runner reads configuration values from the
    #   `apprunner.yaml` file in the source code repository and ignores
    #   `CodeConfigurationValues`.
    # - `API` – App Runner uses configuration values provided in
    #   `CodeConfigurationValues` and ignores the `apprunner.yaml` file in
    #   the source code repository.
    member configuration_source : (AWS::AppRunner::ConfigurationSource | ::String), "ConfigurationSource", converter: AWS::AppRunner::Converters::ConfigurationSource, required: true

    # The basic configuration for building and running the App Runner
    # service. Use it to quickly launch an App Runner service without
    # providing a `apprunner.yaml` file in the source code repository (or
    # ignoring the file if it exists).
    member code_configuration_values : AWS::AppRunner::CodeConfigurationValues, "CodeConfigurationValues"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " configuration_source="
      @configuration_source.inspect(io)
      io << ", code_configuration_values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the basic configuration needed for building and running an App
  # Runner service. This type doesn't support the full set of possible
  # configuration options. Fur full configuration capabilities, use a
  # `apprunner.yaml` file in the source code repository.
  class CodeConfigurationValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A runtime environment type for building and running an App Runner
    # service. It represents a programming language runtime.
    member runtime : (AWS::AppRunner::Runtime | ::String), "Runtime", converter: AWS::AppRunner::Converters::Runtime, required: true

    # The command App Runner runs to build your application.
    member build_command : ::String, "BuildCommand"

    # The command App Runner runs to start your application.
    member start_command : ::String, "StartCommand"

    # The port that your application listens to in the container.
    #
    # Default: `8080`
    member port : ::String, "Port"

    # The environment variables that are available to your running App
    # Runner service. An array of key-value pairs.
    member runtime_environment_variables : ::Hash(::String, ::String), "RuntimeEnvironmentVariables"

    # An array of key-value pairs representing the secrets and parameters
    # that get referenced to your service as an environment variable. The
    # supported values are either the full Amazon Resource Name (ARN) of the
    # Secrets Manager secret or the full ARN of the parameter in the Amazon
    # Web Services Systems Manager Parameter Store.
    #
    # **Note:**
    #
    # - If the Amazon Web Services Systems Manager Parameter Store parameter
    #   exists in the same Amazon Web Services Region as the service that
    #   you're launching, you can use either the full ARN or name of the
    #   secret. If the parameter exists in a different Region, then the full
    #   ARN must be specified.
    # - Currently, cross account referencing of Amazon Web Services Systems
    #   Manager Parameter Store parameter is not supported.
    member runtime_environment_secrets : ::Hash(::String, ::String), "RuntimeEnvironmentSecrets"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " runtime="
      @runtime.inspect(io)
      io << ", build_command="
      io << "[REDACTED]"
      io << ", start_command="
      io << "[REDACTED]"
      io << ", port="
      @port.inspect(io)
      io << ", runtime_environment_variables="
      io << "[REDACTED]"
      io << ", runtime_environment_secrets="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes a source code repository.
  class CodeRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The location of the repository that contains the source code.
    member repository_url : ::String, "RepositoryUrl", required: true

    # **Required.**
    # The version that should be used within the source code repository.
    member source_code_version : AWS::AppRunner::SourceCodeVersion, "SourceCodeVersion", required: true

    # Configuration for building and running the service from a source code
    # repository.
    #
    # **Note:**
    #
    # `CodeConfiguration` is required only for `CreateService` request.
    member code_configuration : AWS::AppRunner::CodeConfiguration, "CodeConfiguration"

    # The path of the directory that stores source code and configuration
    # files. The build and start commands also execute from here. The path
    # is absolute from root and, if not specified, defaults to the
    # repository root.
    member source_directory : ::String, "SourceDirectory"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " repository_url="
      @repository_url.inspect(io)
      io << ", source_code_version="
      @source_code_version.inspect(io)
      io << ", code_configuration="
      io << "[REDACTED]"
      io << ", source_directory="
      @source_directory.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::ConfigurationSource, ConfigurationSource,
    {Repository, "REPOSITORY", ""},
    {Api, "API", ""},
  )

  # Describes an App Runner connection resource.
  class Connection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The customer-provided connection name.
    member connection_name : ::String, "ConnectionName"

    # The Amazon Resource Name (ARN) of this connection.
    member connection_arn : ::String, "ConnectionArn"

    # The source repository provider.
    member provider_type : (AWS::AppRunner::ProviderType | ::String), "ProviderType", converter: AWS::AppRunner::Converters::ProviderType

    # The current state of the App Runner connection. When the state is
    # `AVAILABLE`, you can use the connection to create an App Runner
    # service.
    member status : (AWS::AppRunner::ConnectionStatus | ::String), "Status", converter: AWS::AppRunner::Converters::ConnectionStatus

    # The App Runner connection creation time, expressed as a Unix time
    # stamp.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::ConnectionStatus, ConnectionStatus,
    {PendingHandshake, "PENDING_HANDSHAKE", ""},
    {Available, "AVAILABLE", ""},
    {Error, "ERROR", ""},
    {Deleted, "DELETED", ""},
  )

  # Provides summary information about an App Runner connection resource.
  class ConnectionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The customer-provided connection name.
    member connection_name : ::String, "ConnectionName"

    # The Amazon Resource Name (ARN) of this connection.
    member connection_arn : ::String, "ConnectionArn"

    # The source repository provider.
    member provider_type : (AWS::AppRunner::ProviderType | ::String), "ProviderType", converter: AWS::AppRunner::Converters::ProviderType

    # The current state of the App Runner connection. When the state is
    # `AVAILABLE`, you can use the connection to create an App Runner
    # service.
    member status : (AWS::AppRunner::ConnectionStatus | ::String), "Status", converter: AWS::AppRunner::Converters::ConnectionStatus

    # The App Runner connection creation time, expressed as a Unix time
    # stamp.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateAutoScalingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the auto scaling configuration. When you use it for the
    # first time in an Amazon Web Services Region, App Runner creates
    # revision number `1` of this name. When you use the same name in
    # subsequent calls, App Runner creates incremental revisions of the
    # configuration.
    #
    # **Note:**
    #
    # Prior to the release of [Auto scale configuration
    # enhancements](https://docs.aws.amazon.com/apprunner/latest/relnotes/release-2023-09-22-auto-scale-config.html),
    # the name `DefaultConfiguration` was reserved.
    #
    # This restriction is no longer in place. You can now manage
    # `DefaultConfiguration` the same way you manage your custom auto
    # scaling configurations. This means you can do the following with the
    # `DefaultConfiguration` that App Runner provides:
    #
    # - Create new revisions of the `DefaultConfiguration`.
    # - Delete the revisions of the `DefaultConfiguration`.
    # - Delete the auto scaling configuration for which the App Runner
    #   `DefaultConfiguration` was created.
    # - If you delete the auto scaling configuration you can create another
    #   custom auto scaling configuration with the same
    #   `DefaultConfiguration` name. The original `DefaultConfiguration`
    #   resource provided by App Runner remains in your account unless you
    #   make changes to it.
    member auto_scaling_configuration_name : ::String, "AutoScalingConfigurationName", required: true

    # The maximum number of concurrent requests that you want an instance to
    # process. If the number of concurrent requests exceeds this limit, App
    # Runner scales up your service.
    #
    # Default: `100`
    member max_concurrency : ::Int32, "MaxConcurrency"

    # The minimum number of instances that App Runner provisions for your
    # service. The service always has at least `MinSize` provisioned
    # instances. Some of them actively serve traffic. The rest of them
    # (provisioned and inactive instances) are a cost-effective compute
    # capacity reserve and are ready to be quickly activated. You pay for
    # memory usage of all the provisioned instances. You pay for CPU usage
    # of only the active subset.
    #
    # App Runner temporarily doubles the number of provisioned instances
    # during deployments, to maintain the same capacity for both old and new
    # code.
    #
    # Default: `1`
    member min_size : ::Int32, "MinSize"

    # The maximum number of instances that your service scales up to. At
    # most `MaxSize` instances actively serve traffic for your service.
    #
    # Default: `25`
    member max_size : ::Int32, "MaxSize"

    # A list of metadata items that you can associate with your auto scaling
    # configuration resource. A tag is a key-value pair.
    member tags : ::Array(AWS::AppRunner::Tag), "Tags"

    define_shape_methods
  end

  class CreateAutoScalingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner auto scaling configuration that's
    # created by this request.
    member auto_scaling_configuration : AWS::AppRunner::AutoScalingConfiguration, "AutoScalingConfiguration", required: true

    define_shape_methods
  end

  class CreateConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the new connection. It must be unique across all App Runner
    # connections for the Amazon Web Services account in the Amazon Web
    # Services Region.
    member connection_name : ::String, "ConnectionName", required: true

    # **Required.**
    # The source repository provider.
    member provider_type : (AWS::AppRunner::ProviderType | ::String), "ProviderType", converter: AWS::AppRunner::Converters::ProviderType, required: true

    # A list of metadata items that you can associate with your connection
    # resource. A tag is a key-value pair.
    member tags : ::Array(AWS::AppRunner::Tag), "Tags"

    define_shape_methods
  end

  class CreateConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner connection that's created by this
    # request.
    member connection : AWS::AppRunner::Connection, "Connection", required: true

    define_shape_methods
  end

  class CreateObservabilityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the observability configuration. When you use it for the
    # first time in an Amazon Web Services Region, App Runner creates
    # revision number `1` of this name. When you use the same name in
    # subsequent calls, App Runner creates incremental revisions of the
    # configuration.
    #
    # **Note:**
    #
    # The name `DefaultConfiguration` is reserved. You can't use it to
    # create a new observability configuration, and you can't create a
    # revision of it.
    #
    # When you want to use your own observability configuration for your App
    # Runner service, *create a configuration with a different name*, and
    # then provide it when you create or update your service.
    member observability_configuration_name : ::String, "ObservabilityConfigurationName", required: true

    # The configuration of the tracing feature within this observability
    # configuration. If you don't specify it, App Runner doesn't enable
    # tracing.
    member trace_configuration : AWS::AppRunner::TraceConfiguration, "TraceConfiguration"

    # A list of metadata items that you can associate with your
    # observability configuration resource. A tag is a key-value pair.
    member tags : ::Array(AWS::AppRunner::Tag), "Tags"

    define_shape_methods
  end

  class CreateObservabilityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner observability configuration that's
    # created by this request.
    member observability_configuration : AWS::AppRunner::ObservabilityConfiguration, "ObservabilityConfiguration", required: true

    define_shape_methods
  end

  class CreateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the App Runner service. It must be unique across all the
    # running App Runner services in your Amazon Web Services account in the
    # Amazon Web Services Region.
    member service_name : ::String, "ServiceName", required: true

    # **Required.**
    # The source to deploy to the App Runner service. It can be a code or an
    # image repository.
    member source_configuration : AWS::AppRunner::SourceConfiguration, "SourceConfiguration", required: true

    # The runtime configuration of instances (scaling units) of your
    # service.
    member instance_configuration : AWS::AppRunner::InstanceConfiguration, "InstanceConfiguration"

    # An optional list of metadata items that you can associate with the App
    # Runner service resource. A tag is a key-value pair.
    member tags : ::Array(AWS::AppRunner::Tag), "Tags"

    # An optional custom encryption key that App Runner uses to encrypt the
    # copy of your source repository that it maintains and your service
    # logs. By default, App Runner uses an Amazon Web Services managed key.
    member encryption_configuration : AWS::AppRunner::EncryptionConfiguration, "EncryptionConfiguration"

    # The settings for the health check that App Runner performs to monitor
    # the health of the App Runner service.
    member health_check_configuration : AWS::AppRunner::HealthCheckConfiguration, "HealthCheckConfiguration"

    # The Amazon Resource Name (ARN) of an App Runner automatic scaling
    # configuration resource that you want to associate with your service.
    # If not provided, App Runner associates the latest revision of a
    # default auto scaling configuration.
    #
    # Specify an ARN with a name and a revision number to associate that
    # revision. For example:
    # `arn:aws:apprunner:us-east-1:123456789012:autoscalingconfiguration/high-availability/3`
    #
    # Specify just the name to associate the latest revision. For example:
    # `arn:aws:apprunner:us-east-1:123456789012:autoscalingconfiguration/high-availability`
    member auto_scaling_configuration_arn : ::String, "AutoScalingConfigurationArn"

    # Configuration settings related to network traffic of the web
    # application that the App Runner service runs.
    member network_configuration : AWS::AppRunner::NetworkConfiguration, "NetworkConfiguration"

    # The observability configuration of your service.
    member observability_configuration : AWS::AppRunner::ServiceObservabilityConfiguration, "ObservabilityConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_name="
      @service_name.inspect(io)
      io << ", source_configuration="
      io << "[REDACTED]"
      io << ", instance_configuration="
      @instance_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", health_check_configuration="
      @health_check_configuration.inspect(io)
      io << ", auto_scaling_configuration_arn="
      @auto_scaling_configuration_arn.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", observability_configuration="
      @observability_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner service that's created by this
    # request.
    member service : AWS::AppRunner::Service, "Service", required: true

    # **Required.**
    # The unique ID of the asynchronous operation that this request started.
    # You can use it combined with the
    # [ListOperations](https://docs.aws.amazon.com/apprunner/latest/api/API_ListOperations.html)
    # call to track the operation's progress.
    member operation_id : ::String, "OperationId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ", operation_id="
      @operation_id.inspect(io)
      io << ">"
    end
  end

  class CreateVpcConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the VPC connector.
    member vpc_connector_name : ::String, "VpcConnectorName", required: true

    # **Required.**
    # A list of IDs of subnets that App Runner should use when it associates
    # your service with a custom Amazon VPC. Specify IDs of subnets of a
    # single Amazon VPC. App Runner determines the Amazon VPC from the
    # subnets you specify.
    #
    # **Note:**
    #
    # App Runner only supports subnets of IP address type *IPv4* and *dual
    # stack* (IPv4 and IPv6).
    member subnets : ::Array(::String), "Subnets", required: true

    # A list of IDs of security groups that App Runner should use for access
    # to Amazon Web Services resources under the specified subnets. If not
    # specified, App Runner uses the default security group of the Amazon
    # VPC. The default security group allows all outbound traffic.
    member security_groups : ::Array(::String), "SecurityGroups"

    # A list of metadata items that you can associate with your VPC
    # connector resource. A tag is a key-value pair.
    member tags : ::Array(AWS::AppRunner::Tag), "Tags"

    define_shape_methods
  end

  class CreateVpcConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner VPC connector that's created by this
    # request.
    member vpc_connector : AWS::AppRunner::VpcConnector, "VpcConnector", required: true

    define_shape_methods
  end

  class CreateVpcIngressConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for this App Runner service that is
    # used to create the VPC Ingress Connection resource.
    member service_arn : ::String, "ServiceArn", required: true

    # **Required.**
    # A name for the VPC Ingress Connection resource. It must be unique
    # across all the active VPC Ingress Connections in your Amazon Web
    # Services account in the Amazon Web Services Region.
    member vpc_ingress_connection_name : ::String, "VpcIngressConnectionName", required: true

    # **Required.**
    # Specifications for the customer’s Amazon VPC and the related Amazon
    # Web Services PrivateLink VPC endpoint that are used to create the VPC
    # Ingress Connection resource.
    member ingress_vpc_configuration : AWS::AppRunner::IngressVpcConfiguration, "IngressVpcConfiguration", required: true

    # An optional list of metadata items that you can associate with the VPC
    # Ingress Connection resource. A tag is a key-value pair.
    member tags : ::Array(AWS::AppRunner::Tag), "Tags"

    define_shape_methods
  end

  class CreateVpcIngressConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner VPC Ingress Connection resource that's
    # created by this request.
    member vpc_ingress_connection : AWS::AppRunner::VpcIngressConnection, "VpcIngressConnection", required: true

    define_shape_methods
  end

  # Describes a custom domain that's associated with an App Runner service.
  class CustomDomain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An associated custom domain endpoint. It can be a root domain (for
    # example, `example.com`), a subdomain (for example, `login.example.com`
    # or `admin.login.example.com`), or a wildcard (for example,
    # `*.example.com`).
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # When `true`, the subdomain `www.DomainName` is associated with the App
    # Runner service in addition to the base domain.
    member enable_www_subdomain : ::Bool, "EnableWWWSubdomain", required: true

    # **Required.**
    # The current state of the domain name association.
    member status : (AWS::AppRunner::CustomDomainAssociationStatus | ::String), "Status", converter: AWS::AppRunner::Converters::CustomDomainAssociationStatus, required: true

    # A list of certificate CNAME records that's used for this domain name.
    member certificate_validation_records : ::Array(AWS::AppRunner::CertificateValidationRecord), "CertificateValidationRecords"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::CustomDomainAssociationStatus, CustomDomainAssociationStatus,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {PendingCertificateDnsValidation, "PENDING_CERTIFICATE_DNS_VALIDATION", ""},
    {BindingCertificate, "BINDING_CERTIFICATE", ""},
  )

  class DeleteAutoScalingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner auto scaling
    # configuration that you want to delete.
    #
    # The ARN can be a full auto scaling configuration ARN, or a partial ARN
    # ending with either `.../name` or `.../name/revision`. If a revision
    # isn't specified, the latest active revision is deleted.
    member auto_scaling_configuration_arn : ::String, "AutoScalingConfigurationArn", required: true

    # Set to `true` to delete all of the revisions associated with the
    # `AutoScalingConfigurationArn` parameter value.
    #
    # When `DeleteAllRevisions` is set to `true`, the only valid value for
    # the Amazon Resource Name (ARN) is a partial ARN ending with:
    # `.../name`.
    member delete_all_revisions : ::Bool, "DeleteAllRevisions"

    define_shape_methods
  end

  class DeleteAutoScalingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner auto scaling configuration that this
    # request just deleted.
    member auto_scaling_configuration : AWS::AppRunner::AutoScalingConfiguration, "AutoScalingConfiguration", required: true

    define_shape_methods
  end

  class DeleteConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner connection that you
    # want to delete.
    member connection_arn : ::String, "ConnectionArn", required: true

    define_shape_methods
  end

  class DeleteConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the App Runner connection that this request just
    # deleted.
    member connection : AWS::AppRunner::Connection, "Connection"

    define_shape_methods
  end

  class DeleteObservabilityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner observability
    # configuration that you want to delete.
    #
    # The ARN can be a full observability configuration ARN, or a partial
    # ARN ending with either `.../name` or `.../name/revision`. If a
    # revision isn't specified, the latest active revision is deleted.
    member observability_configuration_arn : ::String, "ObservabilityConfigurationArn", required: true

    define_shape_methods
  end

  class DeleteObservabilityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner observability configuration that this
    # request just deleted.
    member observability_configuration : AWS::AppRunner::ObservabilityConfiguration, "ObservabilityConfiguration", required: true

    define_shape_methods
  end

  class DeleteServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service that you want
    # to delete.
    member service_arn : ::String, "ServiceArn", required: true

    define_shape_methods
  end

  class DeleteServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner service that this request just
    # deleted.
    member service : AWS::AppRunner::Service, "Service", required: true

    # **Required.**
    # The unique ID of the asynchronous operation that this request started.
    # You can use it combined with the ListOperations call to track the
    # operation's progress.
    member operation_id : ::String, "OperationId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ", operation_id="
      @operation_id.inspect(io)
      io << ">"
    end
  end

  class DeleteVpcConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner VPC connector that
    # you want to delete.
    #
    # The ARN must be a full VPC connector ARN.
    member vpc_connector_arn : ::String, "VpcConnectorArn", required: true

    define_shape_methods
  end

  class DeleteVpcConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner VPC connector that this request just
    # deleted.
    member vpc_connector : AWS::AppRunner::VpcConnector, "VpcConnector", required: true

    define_shape_methods
  end

  class DeleteVpcIngressConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner VPC Ingress
    # Connection that you want to delete.
    member vpc_ingress_connection_arn : ::String, "VpcIngressConnectionArn", required: true

    define_shape_methods
  end

  class DeleteVpcIngressConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner VPC Ingress Connection that this
    # request just deleted.
    member vpc_ingress_connection : AWS::AppRunner::VpcIngressConnection, "VpcIngressConnection", required: true

    define_shape_methods
  end

  class DescribeAutoScalingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner auto scaling
    # configuration that you want a description for.
    #
    # The ARN can be a full auto scaling configuration ARN, or a partial ARN
    # ending with either `.../name` or `.../name/revision`. If a revision
    # isn't specified, the latest active revision is described.
    member auto_scaling_configuration_arn : ::String, "AutoScalingConfigurationArn", required: true

    define_shape_methods
  end

  class DescribeAutoScalingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A full description of the App Runner auto scaling configuration that
    # you specified in this request.
    member auto_scaling_configuration : AWS::AppRunner::AutoScalingConfiguration, "AutoScalingConfiguration", required: true

    define_shape_methods
  end

  class DescribeCustomDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service that you want
    # associated custom domain names to be described for.
    member service_arn : ::String, "ServiceArn", required: true

    # A token from a previous result page. It's used for a paginated
    # request. The request retrieves the next result page. All other
    # parameter values must be identical to the ones that are specified in
    # the initial request.
    #
    # If you don't specify `NextToken`, the request retrieves the first
    # result page.
    member next_token : ::String, "NextToken"

    # The maximum number of results that each response (result page) can
    # include. It's used for a paginated request.
    #
    # If you don't specify `MaxResults`, the request retrieves all available
    # results in a single response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeCustomDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The App Runner subdomain of the App Runner service. The associated
    # custom domain names are mapped to this target name.
    member dns_target : ::String, "DNSTarget", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service whose
    # associated custom domain names you want to describe.
    member service_arn : ::String, "ServiceArn", required: true

    # **Required.**
    # A list of descriptions of custom domain names that are associated with
    # the service. In a paginated request, the request returns up to
    # `MaxResults` records per call.
    member custom_domains : ::Array(AWS::AppRunner::CustomDomain), "CustomDomains", required: true

    # **Required.**
    # DNS Target records for the custom domains of this Amazon VPC.
    member vpc_dns_targets : ::Array(AWS::AppRunner::VpcDNSTarget), "VpcDNSTargets", required: true

    # The token that you can pass in a subsequent request to get the next
    # result page. It's returned in a paginated request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeObservabilityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner observability
    # configuration that you want a description for.
    #
    # The ARN can be a full observability configuration ARN, or a partial
    # ARN ending with either `.../name` or `.../name/revision`. If a
    # revision isn't specified, the latest active revision is described.
    member observability_configuration_arn : ::String, "ObservabilityConfigurationArn", required: true

    define_shape_methods
  end

  class DescribeObservabilityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A full description of the App Runner observability configuration that
    # you specified in this request.
    member observability_configuration : AWS::AppRunner::ObservabilityConfiguration, "ObservabilityConfiguration", required: true

    define_shape_methods
  end

  class DescribeServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service that you want
    # a description for.
    member service_arn : ::String, "ServiceArn", required: true

    define_shape_methods
  end

  class DescribeServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A full description of the App Runner service that you specified in
    # this request.
    member service : AWS::AppRunner::Service, "Service", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeVpcConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner VPC connector that
    # you want a description for.
    #
    # The ARN must be a full VPC connector ARN.
    member vpc_connector_arn : ::String, "VpcConnectorArn", required: true

    define_shape_methods
  end

  class DescribeVpcConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner VPC connector that you specified in
    # this request.
    member vpc_connector : AWS::AppRunner::VpcConnector, "VpcConnector", required: true

    define_shape_methods
  end

  class DescribeVpcIngressConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner VPC Ingress
    # Connection that you want a description for.
    member vpc_ingress_connection_arn : ::String, "VpcIngressConnectionArn", required: true

    define_shape_methods
  end

  class DescribeVpcIngressConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner VPC Ingress Connection that you
    # specified in this request.
    member vpc_ingress_connection : AWS::AppRunner::VpcIngressConnection, "VpcIngressConnection", required: true

    define_shape_methods
  end

  class DisassociateCustomDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service that you want
    # to disassociate a custom domain name from.
    member service_arn : ::String, "ServiceArn", required: true

    # **Required.**
    # The domain name that you want to disassociate from the App Runner
    # service.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  class DisassociateCustomDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The App Runner subdomain of the App Runner service. The disassociated
    # custom domain name was mapped to this target name.
    member dns_target : ::String, "DNSTarget", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service that a custom
    # domain name is disassociated from.
    member service_arn : ::String, "ServiceArn", required: true

    # **Required.**
    # A description of the domain name that's being disassociated.
    member custom_domain : AWS::AppRunner::CustomDomain, "CustomDomain", required: true

    # **Required.**
    # DNS Target records for the custom domains of this Amazon VPC.
    member vpc_dns_targets : ::Array(AWS::AppRunner::VpcDNSTarget), "VpcDNSTargets", required: true

    define_shape_methods
  end

  # Describes configuration settings related to outbound network traffic of
  # an App Runner service.
  class EgressConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of egress configuration.
    #
    # Set to `DEFAULT` for access to resources hosted on public networks.
    #
    # Set to `VPC` to associate your service to a custom VPC specified by
    # `VpcConnectorArn`.
    member egress_type : (AWS::AppRunner::EgressType | ::String), "EgressType", converter: AWS::AppRunner::Converters::EgressType

    # The Amazon Resource Name (ARN) of the App Runner VPC connector that
    # you want to associate with your App Runner service. Only valid when
    # `EgressType = VPC`.
    member vpc_connector_arn : ::String, "VpcConnectorArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::EgressType, EgressType,
    {Default, "DEFAULT", ""},
    {Vpc, "VPC", ""},
  )

  # Describes a custom encryption key that App Runner uses to encrypt copies
  # of the source repository and service logs.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the KMS key that's used for encryption.
    member kms_key : ::String, "KmsKey", required: true

    define_shape_methods
  end

  # Describes the settings for the health check that App Runner performs to
  # monitor the health of a service.
  class HealthCheckConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP protocol that App Runner uses to perform health checks for your
    # service.
    #
    # If you set `Protocol` to `HTTP`, App Runner sends health check
    # requests to the HTTP path specified by `Path`.
    #
    # Default: `TCP`
    member protocol : (AWS::AppRunner::HealthCheckProtocol | ::String), "Protocol", converter: AWS::AppRunner::Converters::HealthCheckProtocol

    # The URL that health check requests are sent to.
    #
    # `Path` is only applicable when you set `Protocol` to `HTTP`.
    #
    # Default: `"/"`
    member path : ::String, "Path"

    # The time interval, in seconds, between health checks.
    #
    # Default: `5`
    member interval : ::Int32, "Interval"

    # The time, in seconds, to wait for a health check response before
    # deciding it failed.
    #
    # Default: `2`
    member timeout : ::Int32, "Timeout"

    # The number of consecutive checks that must succeed before App Runner
    # decides that the service is healthy.
    #
    # Default: `1`
    member healthy_threshold : ::Int32, "HealthyThreshold"

    # The number of consecutive checks that must fail before App Runner
    # decides that the service is unhealthy.
    #
    # Default: `5`
    member unhealthy_threshold : ::Int32, "UnhealthyThreshold"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::HealthCheckProtocol, HealthCheckProtocol,
    {Tcp, "TCP", ""},
    {Http, "HTTP", ""},
  )

  # Describes the configuration that App Runner uses to run an App Runner
  # service using an image pulled from a source image repository.
  class ImageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Environment variables that are available to your running App Runner
    # service. An array of key-value pairs.
    member runtime_environment_variables : ::Hash(::String, ::String), "RuntimeEnvironmentVariables"

    # An optional command that App Runner runs to start the application in
    # the source image. If specified, this command overrides the Docker
    # image’s default start command.
    member start_command : ::String, "StartCommand"

    # The port that your application listens to in the container.
    #
    # Default: `8080`
    member port : ::String, "Port"

    # An array of key-value pairs representing the secrets and parameters
    # that get referenced to your service as an environment variable. The
    # supported values are either the full Amazon Resource Name (ARN) of the
    # Secrets Manager secret or the full ARN of the parameter in the Amazon
    # Web Services Systems Manager Parameter Store.
    #
    # **Note:**
    #
    # - If the Amazon Web Services Systems Manager Parameter Store parameter
    #   exists in the same Amazon Web Services Region as the service that
    #   you're launching, you can use either the full ARN or name of the
    #   secret. If the parameter exists in a different Region, then the full
    #   ARN must be specified.
    # - Currently, cross account referencing of Amazon Web Services Systems
    #   Manager Parameter Store parameter is not supported.
    member runtime_environment_secrets : ::Hash(::String, ::String), "RuntimeEnvironmentSecrets"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " runtime_environment_variables="
      io << "[REDACTED]"
      io << ", start_command="
      io << "[REDACTED]"
      io << ", port="
      @port.inspect(io)
      io << ", runtime_environment_secrets="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes a source image repository.
  class ImageRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of an image.
    #
    # For an image in Amazon Elastic Container Registry (Amazon ECR), this
    # is an image name. For the image name format, see [Pulling an
    # image](https://docs.aws.amazon.com/AmazonECR/latest/userguide/docker-pull-ecr-image.html)
    # in the *Amazon ECR User Guide*.
    member image_identifier : ::String, "ImageIdentifier", required: true

    # **Required.**
    # The type of the image repository. This reflects the repository
    # provider and whether the repository is private or public.
    member image_repository_type : (AWS::AppRunner::ImageRepositoryType | ::String), "ImageRepositoryType", converter: AWS::AppRunner::Converters::ImageRepositoryType, required: true

    # Configuration for running the identified image.
    member image_configuration : AWS::AppRunner::ImageConfiguration, "ImageConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " image_identifier="
      @image_identifier.inspect(io)
      io << ", image_repository_type="
      @image_repository_type.inspect(io)
      io << ", image_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::ImageRepositoryType, ImageRepositoryType,
    {Ecr, "ECR", ""},
    {EcrPublic, "ECR_PUBLIC", ""},
  )

  # Network configuration settings for inbound network traffic.
  class IngressConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether your App Runner service is publicly accessible. To
    # make the service publicly accessible set it to `True`. To make the
    # service privately accessible, from only within an Amazon VPC set it to
    # `False`.
    member is_publicly_accessible : ::Bool, "IsPubliclyAccessible", default: false

    define_shape_methods
  end

  # The configuration of your VPC and the associated VPC endpoint. The VPC
  # endpoint is an Amazon Web Services PrivateLink resource that allows
  # access to your App Runner services from within an Amazon VPC.
  class IngressVpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the VPC that is used for the VPC endpoint.
    member vpc_id : ::String, "VpcId"

    # The ID of the VPC endpoint that your App Runner service connects to.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    define_shape_methods
  end

  # Describes the runtime configuration of an App Runner service instance
  # (scaling unit).
  class InstanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of CPU units reserved for each instance of your App Runner
    # service.
    #
    # Default: `1 vCPU`
    member cpu : ::String, "Cpu"

    # The amount of memory, in MB or GB, reserved for each instance of your
    # App Runner service.
    #
    # Default: `2 GB`
    member memory : ::String, "Memory"

    # The Amazon Resource Name (ARN) of an IAM role that provides
    # permissions to your App Runner service. These are permissions that
    # your code needs when it calls any Amazon Web Services APIs.
    member instance_role_arn : ::String, "InstanceRoleArn"

    define_shape_methods
  end

  struct InternalServiceErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An unexpected service exception occurred.
  class InternalServiceErrorException < ServiceError
    json_error InternalServiceErrorExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more input parameters aren't valid. Refer to the API action's
  # document page, correct the input parameters, and try the action again.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You can't perform this action when the resource is in its current state.
  class InvalidStateException < ServiceError
    json_error InvalidStateExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::IpAddressType, IpAddressType,
    {Ipv4, "IPV4", ""},
    {DualStack, "DUAL_STACK", ""},
  )

  class ListAutoScalingConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the App Runner auto scaling configuration that you want to
    # list. If specified, App Runner lists revisions that share this name.
    # If not specified, App Runner returns revisions of all active
    # configurations.
    member auto_scaling_configuration_name : ::String, "AutoScalingConfigurationName"

    # Set to `true` to list only the latest revision for each requested
    # configuration name.
    #
    # Set to `false` to list all revisions for each requested configuration
    # name.
    #
    # Default: `true`
    member latest_only : ::Bool, "LatestOnly"

    # The maximum number of results to include in each response (result
    # page). It's used for a paginated request.
    #
    # If you don't specify `MaxResults`, the request retrieves all available
    # results in a single response.
    member max_results : ::Int32, "MaxResults"

    # A token from a previous result page. It's used for a paginated
    # request. The request retrieves the next result page. All other
    # parameter values must be identical to the ones that are specified in
    # the initial request.
    #
    # If you don't specify `NextToken`, the request retrieves the first
    # result page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAutoScalingConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summary information records for auto scaling configurations.
    # In a paginated request, the request returns up to `MaxResults` records
    # for each call.
    member auto_scaling_configuration_summary_list : ::Array(AWS::AppRunner::AutoScalingConfigurationSummary), "AutoScalingConfigurationSummaryList", required: true

    # The token that you can pass in a subsequent request to get the next
    # result page. It's returned in a paginated request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If specified, only this connection is returned. If not specified, the
    # result isn't filtered by name.
    member connection_name : ::String, "ConnectionName"

    # The maximum number of results to include in each response (result
    # page). Used for a paginated request.
    #
    # If you don't specify `MaxResults`, the request retrieves all available
    # results in a single response.
    member max_results : ::Int32, "MaxResults"

    # A token from a previous result page. Used for a paginated request. The
    # request retrieves the next result page. All other parameter values
    # must be identical to the ones specified in the initial request.
    #
    # If you don't specify `NextToken`, the request retrieves the first
    # result page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summary information records for connections. In a paginated
    # request, the request returns up to `MaxResults` records for each call.
    member connection_summary_list : ::Array(AWS::AppRunner::ConnectionSummary), "ConnectionSummaryList", required: true

    # The token that you can pass in a subsequent request to get the next
    # result page. Returned in a paginated request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListObservabilityConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the App Runner observability configuration that you want
    # to list. If specified, App Runner lists revisions that share this
    # name. If not specified, App Runner returns revisions of all active
    # configurations.
    member observability_configuration_name : ::String, "ObservabilityConfigurationName"

    # Set to `true` to list only the latest revision for each requested
    # configuration name.
    #
    # Set to `false` to list all revisions for each requested configuration
    # name.
    #
    # Default: `true`
    member latest_only : ::Bool, "LatestOnly"

    # The maximum number of results to include in each response (result
    # page). It's used for a paginated request.
    #
    # If you don't specify `MaxResults`, the request retrieves all available
    # results in a single response.
    member max_results : ::Int32, "MaxResults"

    # A token from a previous result page. It's used for a paginated
    # request. The request retrieves the next result page. All other
    # parameter values must be identical to the ones that are specified in
    # the initial request.
    #
    # If you don't specify `NextToken`, the request retrieves the first
    # result page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListObservabilityConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summary information records for observability
    # configurations. In a paginated request, the request returns up to
    # `MaxResults` records for each call.
    member observability_configuration_summary_list : ::Array(AWS::AppRunner::ObservabilityConfigurationSummary), "ObservabilityConfigurationSummaryList", required: true

    # The token that you can pass in a subsequent request to get the next
    # result page. It's returned in a paginated request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service that you want
    # a list of operations for.
    member service_arn : ::String, "ServiceArn", required: true

    # A token from a previous result page. It's used for a paginated
    # request. The request retrieves the next result page. All other
    # parameter values must be identical to the ones specified in the
    # initial request.
    #
    # If you don't specify `NextToken`, the request retrieves the first
    # result page.
    member next_token : ::String, "NextToken"

    # The maximum number of results to include in each response (result
    # page). It's used for a paginated request.
    #
    # If you don't specify `MaxResults`, the request retrieves all available
    # results in a single response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of operation summary information records. In a paginated
    # request, the request returns up to `MaxResults` records for each call.
    member operation_summary_list : ::Array(AWS::AppRunner::OperationSummary), "OperationSummaryList"

    # The token that you can pass in a subsequent request to get the next
    # result page. It's returned in a paginated request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServicesForAutoScalingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner auto scaling
    # configuration that you want to list the services for.
    #
    # The ARN can be a full auto scaling configuration ARN, or a partial ARN
    # ending with either `.../name` or `.../name/revision`. If a revision
    # isn't specified, the latest active revision is used.
    member auto_scaling_configuration_arn : ::String, "AutoScalingConfigurationArn", required: true

    # The maximum number of results to include in each response (result
    # page). It's used for a paginated request.
    #
    # If you don't specify `MaxResults`, the request retrieves all available
    # results in a single response.
    member max_results : ::Int32, "MaxResults"

    # A token from a previous result page. It's used for a paginated
    # request. The request retrieves the next result page. All other
    # parameter values must be identical to the ones specified in the
    # initial request.
    #
    # If you don't specify `NextToken`, the request retrieves the first
    # result page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServicesForAutoScalingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of service ARN records. In a paginated request, the request
    # returns up to `MaxResults` records for each call.
    member service_arn_list : ::Array(::String), "ServiceArnList", required: true

    # The token that you can pass in a subsequent request to get the next
    # result page. It's returned in a paginated request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token from a previous result page. Used for a paginated request. The
    # request retrieves the next result page. All other parameter values
    # must be identical to the ones specified in the initial request.
    #
    # If you don't specify `NextToken`, the request retrieves the first
    # result page.
    member next_token : ::String, "NextToken"

    # The maximum number of results to include in each response (result
    # page). It's used for a paginated request.
    #
    # If you don't specify `MaxResults`, the request retrieves all available
    # results in a single response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of service summary information records. In a paginated request,
    # the request returns up to `MaxResults` records for each call.
    member service_summary_list : ::Array(AWS::AppRunner::ServiceSummary), "ServiceSummaryList", required: true

    # The token that you can pass in a subsequent request to get the next
    # result page. It's returned in a paginated request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that a tag list is
    # requested for.
    #
    # It must be the ARN of an App Runner resource.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the tag key-value pairs that are associated with the
    # resource.
    member tags : ::Array(AWS::AppRunner::Tag), "Tags"

    define_shape_methods
  end

  class ListVpcConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to include in each response (result
    # page). It's used for a paginated request.
    #
    # If you don't specify `MaxResults`, the request retrieves all available
    # results in a single response.
    member max_results : ::Int32, "MaxResults"

    # A token from a previous result page. It's used for a paginated
    # request. The request retrieves the next result page. All other
    # parameter values must be identical to the ones that are specified in
    # the initial request.
    #
    # If you don't specify `NextToken`, the request retrieves the first
    # result page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListVpcConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of information records for VPC connectors. In a paginated
    # request, the request returns up to `MaxResults` records for each call.
    member vpc_connectors : ::Array(AWS::AppRunner::VpcConnector), "VpcConnectors", required: true

    # The token that you can pass in a subsequent request to get the next
    # result page. It's returned in a paginated request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Returns a list of VPC Ingress Connections based on the filter provided.
  # It can return either `ServiceArn` or `VpcEndpointId`, or both.
  class ListVpcIngressConnectionsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a service to filter by.
    member service_arn : ::String, "ServiceArn"

    # The ID of a VPC Endpoint to filter by.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    define_shape_methods
  end

  class ListVpcIngressConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The VPC Ingress Connections to be listed based on either the Service
    # Arn or Vpc Endpoint Id, or both.
    member filter : AWS::AppRunner::ListVpcIngressConnectionsFilter, "Filter"

    # The maximum number of results to include in each response (result
    # page). It's used for a paginated request.
    #
    # If you don't specify `MaxResults`, the request retrieves all available
    # results in a single response.
    member max_results : ::Int32, "MaxResults"

    # A token from a previous result page. It's used for a paginated
    # request. The request retrieves the next result page. All other
    # parameter values must be identical to the ones that are specified in
    # the initial request.
    #
    # If you don't specify `NextToken`, the request retrieves the first
    # result page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListVpcIngressConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summary information records for VPC Ingress Connections. In
    # a paginated request, the request returns up to `MaxResults` records
    # for each call.
    member vpc_ingress_connection_summary_list : ::Array(AWS::AppRunner::VpcIngressConnectionSummary), "VpcIngressConnectionSummaryList", required: true

    # The token that you can pass in a subsequent request to get the next
    # result page. It's returned in a paginated request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Describes configuration settings related to network traffic of an App
  # Runner service. Consists of embedded objects for each configurable
  # network feature.
  class NetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Network configuration settings for outbound message traffic.
    member egress_configuration : AWS::AppRunner::EgressConfiguration, "EgressConfiguration"

    # Network configuration settings for inbound message traffic.
    member ingress_configuration : AWS::AppRunner::IngressConfiguration, "IngressConfiguration"

    # App Runner provides you with the option to choose between *IPv4* and
    # *dual stack* (IPv4 and IPv6). This is an optional parameter. If you do
    # not specify an `IpAddressType`, it defaults to select IPv4.
    member ip_address_type : (AWS::AppRunner::IpAddressType | ::String), "IpAddressType", converter: AWS::AppRunner::Converters::IpAddressType

    define_shape_methods
  end

  # Describes an App Runner observability configuration resource. Multiple
  # revisions of a configuration have the same
  # `ObservabilityConfigurationName` and different
  # `ObservabilityConfigurationRevision` values.
  #
  # The resource is designed to configure multiple features (currently one
  # feature, tracing). This type contains optional members that describe the
  # configuration of these features (currently one member,
  # `TraceConfiguration`). If a feature member isn't specified, the feature
  # isn't enabled.
  class ObservabilityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of this observability configuration.
    member observability_configuration_arn : ::String, "ObservabilityConfigurationArn"

    # The customer-provided observability configuration name. It can be used
    # in multiple revisions of a configuration.
    member observability_configuration_name : ::String, "ObservabilityConfigurationName"

    # The configuration of the tracing feature within this observability
    # configuration. If not specified, tracing isn't enabled.
    member trace_configuration : AWS::AppRunner::TraceConfiguration, "TraceConfiguration"

    # The revision of this observability configuration. It's unique among
    # all the active configurations (`"Status": "ACTIVE"`) that share the
    # same `ObservabilityConfigurationName`.
    member observability_configuration_revision : ::Int32, "ObservabilityConfigurationRevision", default: 0

    # It's set to `true` for the configuration with the highest `Revision`
    # among all configurations that share the same
    # `ObservabilityConfigurationName`. It's set to `false` otherwise.
    member latest : ::Bool, "Latest", default: false

    # The current state of the observability configuration. If the status of
    # a configuration revision is `INACTIVE`, it was deleted and can't be
    # used. Inactive configuration revisions are permanently removed some
    # time after they are deleted.
    member status : (AWS::AppRunner::ObservabilityConfigurationStatus | ::String), "Status", converter: AWS::AppRunner::Converters::ObservabilityConfigurationStatus

    # The time when the observability configuration was created. It's in
    # Unix time stamp format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the observability configuration was deleted. It's in
    # Unix time stamp format.
    member deleted_at : ::Time, "DeletedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::ObservabilityConfigurationStatus, ObservabilityConfigurationStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Provides summary information about an App Runner observability
  # configuration resource.
  #
  # This type contains limited information about an observability
  # configuration. It includes only identification information, without
  # configuration details. It's returned by the
  # ListObservabilityConfigurations action. Complete configuration
  # information is returned by the CreateObservabilityConfiguration,
  # DescribeObservabilityConfiguration, and DeleteObservabilityConfiguration
  # actions using the ObservabilityConfiguration type.
  class ObservabilityConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of this observability configuration.
    member observability_configuration_arn : ::String, "ObservabilityConfigurationArn"

    # The customer-provided observability configuration name. It can be used
    # in multiple revisions of a configuration.
    member observability_configuration_name : ::String, "ObservabilityConfigurationName"

    # The revision of this observability configuration. It's unique among
    # all the active configurations (`"Status": "ACTIVE"`) that share the
    # same `ObservabilityConfigurationName`.
    member observability_configuration_revision : ::Int32, "ObservabilityConfigurationRevision", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::OperationStatus, OperationStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {RollbackInProgress, "ROLLBACK_IN_PROGRESS", ""},
    {RollbackFailed, "ROLLBACK_FAILED", ""},
    {RollbackSucceeded, "ROLLBACK_SUCCEEDED", ""},
  )

  # Provides summary information for an operation that occurred on an App
  # Runner service.
  class OperationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique ID of this operation. It's unique in the scope of the App
    # Runner service.
    member id : ::String, "Id"

    # The type of operation. It indicates a specific action that occured.
    member type_ : (AWS::AppRunner::OperationType | ::String), "Type", converter: AWS::AppRunner::Converters::OperationType

    # The current state of the operation.
    member status : (AWS::AppRunner::OperationStatus | ::String), "Status", converter: AWS::AppRunner::Converters::OperationStatus

    # The Amazon Resource Name (ARN) of the resource that the operation
    # acted on (for example, an App Runner service).
    member target_arn : ::String, "TargetArn"

    # The time when the operation started. It's in the Unix time stamp
    # format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the operation ended. It's in the Unix time stamp format.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the operation was last updated. It's in the Unix time
    # stamp format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::OperationType, OperationType,
    {StartDeployment, "START_DEPLOYMENT", ""},
    {CreateService, "CREATE_SERVICE", ""},
    {PauseService, "PAUSE_SERVICE", ""},
    {ResumeService, "RESUME_SERVICE", ""},
    {DeleteService, "DELETE_SERVICE", ""},
    {UpdateService, "UPDATE_SERVICE", ""},
  )

  class PauseServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service that you want
    # to pause.
    member service_arn : ::String, "ServiceArn", required: true

    define_shape_methods
  end

  class PauseServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner service that this request just paused.
    member service : AWS::AppRunner::Service, "Service", required: true

    # The unique ID of the asynchronous operation that this request started.
    # You can use it combined with the ListOperations call to track the
    # operation's progress.
    member operation_id : ::String, "OperationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ", operation_id="
      @operation_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::ProviderType, ProviderType,
    {Github, "GITHUB", ""},
    {Bitbucket, "BITBUCKET", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource doesn't exist for the specified Amazon Resource Name (ARN) in
  # your Amazon Web Services account.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class ResumeServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service that you want
    # to resume.
    member service_arn : ::String, "ServiceArn", required: true

    define_shape_methods
  end

  class ResumeServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner service that this request just
    # resumed.
    member service : AWS::AppRunner::Service, "Service", required: true

    # The unique ID of the asynchronous operation that this request started.
    # You can use it combined with the ListOperations call to track the
    # operation's progress.
    member operation_id : ::String, "OperationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ", operation_id="
      @operation_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::Runtime, Runtime,
    {Python3, "PYTHON_3", ""},
    {Nodejs12, "NODEJS_12", ""},
    {Nodejs14, "NODEJS_14", ""},
    {Corretto8, "CORRETTO_8", ""},
    {Corretto11, "CORRETTO_11", ""},
    {Nodejs16, "NODEJS_16", ""},
    {Go1, "GO_1", ""},
    {Dotnet6, "DOTNET_6", ""},
    {Php81, "PHP_81", ""},
    {Ruby31, "RUBY_31", ""},
    {Python311, "PYTHON_311", ""},
    {Nodejs18, "NODEJS_18", ""},
    {Nodejs22, "NODEJS_22", ""},
  )

  # Describes an App Runner service. It can describe a service in any state,
  # including deleted services.
  #
  # This type contains the full information about a service, including
  # configuration details. It's returned by the
  # [CreateService](https://docs.aws.amazon.com/apprunner/latest/api/API_CreateService.html),
  # [DescribeService](https://docs.aws.amazon.com/apprunner/latest/api/API_DescribeService.html),
  # and
  # [DeleteService](https://docs.aws.amazon.com/apprunner/latest/api/API_DeleteService.html)
  # actions. A subset of this information is returned by the
  # [ListServices](https://docs.aws.amazon.com/apprunner/latest/api/API_ListServices.html)
  # action using the
  # [ServiceSummary](https://docs.aws.amazon.com/apprunner/latest/api/API_ServiceSummary.html)
  # type.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The customer-provided service name.
    member service_name : ::String, "ServiceName", required: true

    # **Required.**
    # An ID that App Runner generated for this service. It's unique within
    # the Amazon Web Services Region.
    member service_id : ::String, "ServiceId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of this service.
    member service_arn : ::String, "ServiceArn", required: true

    # **Required.**
    # The time when the App Runner service was created. It's in the Unix
    # time stamp format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the App Runner service was last updated at. It's in the
    # Unix time stamp format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current state of the App Runner service. These particular values
    # mean the following.
    #
    # - `CREATE_FAILED` – The service failed to create. The failed service
    #   isn't usable, and still counts towards your service quota. To
    #   troubleshoot this failure, read the failure events and logs, change
    #   any parameters that need to be fixed, and rebuild your service using
    #   `UpdateService`.
    # - `DELETE_FAILED` – The service failed to delete and can't be
    #   successfully recovered. Retry the service deletion call to ensure
    #   that all related resources are removed.
    member status : (AWS::AppRunner::ServiceStatus | ::String), "Status", converter: AWS::AppRunner::Converters::ServiceStatus, required: true

    # **Required.**
    # The source deployed to the App Runner service. It can be a code or an
    # image repository.
    member source_configuration : AWS::AppRunner::SourceConfiguration, "SourceConfiguration", required: true

    # **Required.**
    # The runtime configuration of instances (scaling units) of this
    # service.
    member instance_configuration : AWS::AppRunner::InstanceConfiguration, "InstanceConfiguration", required: true

    # **Required.**
    # Summary information for the App Runner automatic scaling configuration
    # resource that's associated with this service.
    member auto_scaling_configuration_summary : AWS::AppRunner::AutoScalingConfigurationSummary, "AutoScalingConfigurationSummary", required: true

    # **Required.**
    # Configuration settings related to network traffic of the web
    # application that this service runs.
    member network_configuration : AWS::AppRunner::NetworkConfiguration, "NetworkConfiguration", required: true

    # A subdomain URL that App Runner generated for this service. You can
    # use this URL to access your service web application.
    member service_url : ::String, "ServiceUrl"

    # The time when the App Runner service was deleted. It's in the Unix
    # time stamp format.
    member deleted_at : ::Time, "DeletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The encryption key that App Runner uses to encrypt the service logs
    # and the copy of the source repository that App Runner maintains for
    # the service. It can be either a customer-provided encryption key or an
    # Amazon Web Services managed key.
    member encryption_configuration : AWS::AppRunner::EncryptionConfiguration, "EncryptionConfiguration"

    # The settings for the health check that App Runner performs to monitor
    # the health of this service.
    member health_check_configuration : AWS::AppRunner::HealthCheckConfiguration, "HealthCheckConfiguration"

    # The observability configuration of this service.
    member observability_configuration : AWS::AppRunner::ServiceObservabilityConfiguration, "ObservabilityConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_name="
      @service_name.inspect(io)
      io << ", service_id="
      @service_id.inspect(io)
      io << ", service_arn="
      @service_arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", source_configuration="
      io << "[REDACTED]"
      io << ", instance_configuration="
      @instance_configuration.inspect(io)
      io << ", auto_scaling_configuration_summary="
      @auto_scaling_configuration_summary.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", service_url="
      @service_url.inspect(io)
      io << ", deleted_at="
      @deleted_at.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", health_check_configuration="
      @health_check_configuration.inspect(io)
      io << ", observability_configuration="
      @observability_configuration.inspect(io)
      io << ">"
    end
  end

  # Describes the observability configuration of an App Runner service.
  # These are additional observability features, like tracing, that you
  # choose to enable. They're configured in a separate resource that you
  # associate with your service.
  class ServiceObservabilityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # When `true`, an observability configuration resource is associated
    # with the service, and an `ObservabilityConfigurationArn` is specified.
    member observability_enabled : ::Bool, "ObservabilityEnabled", default: false, required: true

    # The Amazon Resource Name (ARN) of the observability configuration that
    # is associated with the service. Specified only when
    # `ObservabilityEnabled` is `true`.
    #
    # Specify an ARN with a name and a revision number to associate that
    # revision. For example:
    # `arn:aws:apprunner:us-east-1:123456789012:observabilityconfiguration/xray-tracing/3`
    #
    # Specify just the name to associate the latest revision. For example:
    # `arn:aws:apprunner:us-east-1:123456789012:observabilityconfiguration/xray-tracing`
    member observability_configuration_arn : ::String, "ObservabilityConfigurationArn"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # App Runner can't create this resource. You've reached your account quota
  # for this resource type.
  #
  # For App Runner per-resource quotas, see [App Runner endpoints and
  # quotas](https://docs.aws.amazon.com/general/latest/gr/apprunner.html) in
  # the *Amazon Web Services General Reference*.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::ServiceStatus, ServiceStatus,
    {CreateFailed, "CREATE_FAILED", ""},
    {Running, "RUNNING", ""},
    {Deleted, "DELETED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Paused, "PAUSED", ""},
    {OperationInProgress, "OPERATION_IN_PROGRESS", ""},
  )

  # Provides summary information for an App Runner service.
  #
  # This type contains limited information about a service. It doesn't
  # include configuration details. It's returned by the
  # [ListServices](https://docs.aws.amazon.com/apprunner/latest/api/API_ListServices.html)
  # action. Complete service information is returned by the
  # [CreateService](https://docs.aws.amazon.com/apprunner/latest/api/API_CreateService.html),
  # [DescribeService](https://docs.aws.amazon.com/apprunner/latest/api/API_DescribeService.html),
  # and
  # [DeleteService](https://docs.aws.amazon.com/apprunner/latest/api/API_DeleteService.html)
  # actions using the
  # [Service](https://docs.aws.amazon.com/apprunner/latest/api/API_Service.html)
  # type.
  class ServiceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The customer-provided service name.
    member service_name : ::String, "ServiceName"

    # An ID that App Runner generated for this service. It's unique within
    # the Amazon Web Services Region.
    member service_id : ::String, "ServiceId"

    # The Amazon Resource Name (ARN) of this service.
    member service_arn : ::String, "ServiceArn"

    # A subdomain URL that App Runner generated for this service. You can
    # use this URL to access your service web application.
    member service_url : ::String, "ServiceUrl"

    # The time when the App Runner service was created. It's in the Unix
    # time stamp format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the App Runner service was last updated. It's in theUnix
    # time stamp format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current state of the App Runner service. These particular values
    # mean the following.
    #
    # - `CREATE_FAILED` – The service failed to create. The failed service
    #   isn't usable, and still counts towards your service quota. To
    #   troubleshoot this failure, read the failure events and logs, change
    #   any parameters that need to be fixed, and rebuild your service using
    #   `UpdateService`.
    # - `DELETE_FAILED` – The service failed to delete and can't be
    #   successfully recovered. Retry the service deletion call to ensure
    #   that all related resources are removed.
    member status : (AWS::AppRunner::ServiceStatus | ::String), "Status", converter: AWS::AppRunner::Converters::ServiceStatus

    define_shape_methods
  end

  # Identifies a version of code that App Runner refers to within a source
  # code repository.
  class SourceCodeVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of version identifier.
    #
    # For a git-based repository, branches represent versions.
    member type_ : (AWS::AppRunner::SourceCodeVersionType | ::String), "Type", converter: AWS::AppRunner::Converters::SourceCodeVersionType, required: true

    # **Required.**
    # A source code version.
    #
    # For a git-based repository, a branch name maps to a specific version.
    # App Runner uses the most recent commit to the branch.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::SourceCodeVersionType, SourceCodeVersionType,
    {Branch, "BRANCH", ""},
  )

  # Describes the source deployed to an App Runner service. It can be a code
  # or an image repository.
  class SourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of a source code repository.
    #
    # You must provide either this member or `ImageRepository` (but not
    # both).
    member code_repository : AWS::AppRunner::CodeRepository, "CodeRepository"

    # The description of a source image repository.
    #
    # You must provide either this member or `CodeRepository` (but not
    # both).
    member image_repository : AWS::AppRunner::ImageRepository, "ImageRepository"

    # If `true`, continuous integration from the source repository is
    # enabled for the App Runner service. Each repository change (including
    # any source code commit or new image version) starts a deployment.
    #
    # Default: App Runner sets to `false` for a source image that uses an
    # ECR Public repository or an ECR repository that's in an Amazon Web
    # Services account other than the one that the service is in. App Runner
    # sets to `true` in all other cases (which currently include a source
    # code repository or a source image using a same-account ECR
    # repository).
    member auto_deployments_enabled : ::Bool, "AutoDeploymentsEnabled"

    # Describes the resources that are needed to authenticate access to some
    # source repositories.
    member authentication_configuration : AWS::AppRunner::AuthenticationConfiguration, "AuthenticationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code_repository="
      io << "[REDACTED]"
      io << ", image_repository="
      io << "[REDACTED]"
      io << ", auto_deployments_enabled="
      @auto_deployments_enabled.inspect(io)
      io << ", authentication_configuration="
      @authentication_configuration.inspect(io)
      io << ">"
    end
  end

  class StartDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service that you want
    # to manually deploy to.
    member service_arn : ::String, "ServiceArn", required: true

    define_shape_methods
  end

  class StartDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the asynchronous operation that this request started.
    # You can use it combined with the ListOperations call to track the
    # operation's progress.
    member operation_id : ::String, "OperationId", required: true

    define_shape_methods
  end

  # Describes a tag that is applied to an App Runner resource. A tag is a
  # metadata item consisting of a key-value pair.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of the tag.
    member key : ::String, "Key"

    # The value of the tag.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to update
    # tags for.
    #
    # It must be the ARN of an App Runner resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of tag key-value pairs to add or update. If a key is new to the
    # resource, the tag is added with the provided value. If a key is
    # already associated with the resource, the value of the tag is updated.
    member tags : ::Array(AWS::AppRunner::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes the configuration of the tracing feature within an App Runner
  # observability configuration.
  class TraceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The implementation provider chosen for tracing App Runner services.
    member vendor : (AWS::AppRunner::TracingVendor | ::String), "Vendor", converter: AWS::AppRunner::Converters::TracingVendor, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::TracingVendor, TracingVendor,
    {Awsxray, "AWSXRAY", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to remove
    # tags from.
    #
    # It must be the ARN of an App Runner resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of tag keys that you want to remove.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDefaultAutoScalingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner auto scaling
    # configuration that you want to set as the default.
    #
    # The ARN can be a full auto scaling configuration ARN, or a partial ARN
    # ending with either `.../name` or `.../name/revision`. If a revision
    # isn't specified, the latest active revision is set as the default.
    member auto_scaling_configuration_arn : ::String, "AutoScalingConfigurationArn", required: true

    define_shape_methods
  end

  class UpdateDefaultAutoScalingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner auto scaling configuration that was
    # set as default.
    member auto_scaling_configuration : AWS::AppRunner::AutoScalingConfiguration, "AutoScalingConfiguration", required: true

    define_shape_methods
  end

  class UpdateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the App Runner service that you want
    # to update.
    member service_arn : ::String, "ServiceArn", required: true

    # The source configuration to apply to the App Runner service.
    #
    # You can change the configuration of the code or image repository that
    # the service uses. However, you can't switch from code to image or the
    # other way around. This means that you must provide the same structure
    # member of `SourceConfiguration` that you originally included when you
    # created the service. Specifically, you can include either
    # `CodeRepository` or `ImageRepository`. To update the source
    # configuration, set the values to members of the structure that you
    # include.
    member source_configuration : AWS::AppRunner::SourceConfiguration, "SourceConfiguration"

    # The runtime configuration to apply to instances (scaling units) of
    # your service.
    member instance_configuration : AWS::AppRunner::InstanceConfiguration, "InstanceConfiguration"

    # The Amazon Resource Name (ARN) of an App Runner automatic scaling
    # configuration resource that you want to associate with the App Runner
    # service.
    member auto_scaling_configuration_arn : ::String, "AutoScalingConfigurationArn"

    # The settings for the health check that App Runner performs to monitor
    # the health of the App Runner service.
    member health_check_configuration : AWS::AppRunner::HealthCheckConfiguration, "HealthCheckConfiguration"

    # Configuration settings related to network traffic of the web
    # application that the App Runner service runs.
    member network_configuration : AWS::AppRunner::NetworkConfiguration, "NetworkConfiguration"

    # The observability configuration of your service.
    member observability_configuration : AWS::AppRunner::ServiceObservabilityConfiguration, "ObservabilityConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_arn="
      @service_arn.inspect(io)
      io << ", source_configuration="
      io << "[REDACTED]"
      io << ", instance_configuration="
      @instance_configuration.inspect(io)
      io << ", auto_scaling_configuration_arn="
      @auto_scaling_configuration_arn.inspect(io)
      io << ", health_check_configuration="
      @health_check_configuration.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", observability_configuration="
      @observability_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner service updated by this request. All
    # configuration values in the returned `Service` structure reflect
    # configuration changes that are being applied by this request.
    member service : AWS::AppRunner::Service, "Service", required: true

    # **Required.**
    # The unique ID of the asynchronous operation that this request started.
    # You can use it combined with the ListOperations call to track the
    # operation's progress.
    member operation_id : ::String, "OperationId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ", operation_id="
      @operation_id.inspect(io)
      io << ">"
    end
  end

  class UpdateVpcIngressConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (Arn) for the App Runner VPC Ingress
    # Connection resource that you want to update.
    member vpc_ingress_connection_arn : ::String, "VpcIngressConnectionArn", required: true

    # **Required.**
    # Specifications for the customer’s Amazon VPC and the related Amazon
    # Web Services PrivateLink VPC endpoint that are used to update the VPC
    # Ingress Connection resource.
    member ingress_vpc_configuration : AWS::AppRunner::IngressVpcConfiguration, "IngressVpcConfiguration", required: true

    define_shape_methods
  end

  class UpdateVpcIngressConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the App Runner VPC Ingress Connection resource that's
    # updated by this request.
    member vpc_ingress_connection : AWS::AppRunner::VpcIngressConnection, "VpcIngressConnection", required: true

    define_shape_methods
  end

  # Describes an App Runner VPC connector resource. A VPC connector
  # describes the Amazon Virtual Private Cloud (Amazon VPC) that an App
  # Runner service is associated with, and the subnets and security group
  # that are used.
  #
  # Multiple revisions of a connector might have the same `Name` and
  # different `Revision` values.
  #
  # **Note:**
  #
  # At this time, App Runner supports only one revision per name.
  class VpcConnector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The customer-provided VPC connector name.
    member vpc_connector_name : ::String, "VpcConnectorName"

    # The Amazon Resource Name (ARN) of this VPC connector.
    member vpc_connector_arn : ::String, "VpcConnectorArn"

    # The revision of this VPC connector. It's unique among all the active
    # connectors (`"Status": "ACTIVE"`) that share the same `Name`.
    #
    # **Note:**
    #
    # At this time, App Runner supports only one revision per name.
    member vpc_connector_revision : ::Int32, "VpcConnectorRevision", default: 0

    # A list of IDs of subnets that App Runner uses for your service. All
    # IDs are of subnets of a single Amazon VPC.
    member subnets : ::Array(::String), "Subnets"

    # A list of IDs of security groups that App Runner uses for access to
    # Amazon Web Services resources under the specified subnets. If not
    # specified, App Runner uses the default security group of the Amazon
    # VPC. The default security group allows all outbound traffic.
    member security_groups : ::Array(::String), "SecurityGroups"

    # The current state of the VPC connector. If the status of a connector
    # revision is `INACTIVE`, it was deleted and can't be used. Inactive
    # connector revisions are permanently removed some time after they are
    # deleted.
    member status : (AWS::AppRunner::VpcConnectorStatus | ::String), "Status", converter: AWS::AppRunner::Converters::VpcConnectorStatus

    # The time when the VPC connector was created. It's in Unix time stamp
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the VPC connector was deleted. It's in Unix time stamp
    # format.
    member deleted_at : ::Time, "DeletedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::VpcConnectorStatus, VpcConnectorStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # DNS Target record for a custom domain of this Amazon VPC.
  class VpcDNSTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the VPC Ingress Connection that is
    # associated with your service.
    member vpc_ingress_connection_arn : ::String, "VpcIngressConnectionArn"

    # The ID of the Amazon VPC that is associated with the custom domain
    # name of the target DNS.
    member vpc_id : ::String, "VpcId"

    # The domain name of your target DNS that is associated with the Amazon
    # VPC.
    member domain_name : ::String, "DomainName"

    define_shape_methods
  end

  # The App Runner resource that specifies an App Runner endpoint for
  # incoming traffic. It establishes a connection between a VPC interface
  # endpoint and a App Runner service, to make your App Runner service
  # accessible from only within an Amazon VPC.
  class VpcIngressConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the VPC Ingress Connection.
    member vpc_ingress_connection_arn : ::String, "VpcIngressConnectionArn"

    # The customer-provided VPC Ingress Connection name.
    member vpc_ingress_connection_name : ::String, "VpcIngressConnectionName"

    # The Amazon Resource Name (ARN) of the service associated with the VPC
    # Ingress Connection.
    member service_arn : ::String, "ServiceArn"

    # The current status of the VPC Ingress Connection. The VPC Ingress
    # Connection displays one of the following statuses: `AVAILABLE`,
    # `PENDING_CREATION`, `PENDING_UPDATE`,
    # `PENDING_DELETION`,`FAILED_CREATION`, `FAILED_UPDATE`,
    # `FAILED_DELETION`, and `DELETED`..
    member status : (AWS::AppRunner::VpcIngressConnectionStatus | ::String), "Status", converter: AWS::AppRunner::Converters::VpcIngressConnectionStatus

    # The Account Id you use to create the VPC Ingress Connection resource.
    member account_id : ::String, "AccountId"

    # The domain name associated with the VPC Ingress Connection resource.
    member domain_name : ::String, "DomainName"

    # Specifications for the customer’s VPC and related PrivateLink VPC
    # endpoint that are used to associate with the VPC Ingress Connection
    # resource.
    member ingress_vpc_configuration : AWS::AppRunner::IngressVpcConfiguration, "IngressVpcConfiguration"

    # The time when the VPC Ingress Connection was created. It's in the Unix
    # time stamp format.
    #
    # - Type: Timestamp
    # - Required: Yes
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the App Runner service was deleted. It's in the Unix
    # time stamp format.
    #
    # - Type: Timestamp
    # - Required: No
    member deleted_at : ::Time, "DeletedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppRunner::VpcIngressConnectionStatus, VpcIngressConnectionStatus,
    {Available, "AVAILABLE", ""},
    {PendingCreation, "PENDING_CREATION", ""},
    {PendingUpdate, "PENDING_UPDATE", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
    {FailedCreation, "FAILED_CREATION", ""},
    {FailedUpdate, "FAILED_UPDATE", ""},
    {FailedDeletion, "FAILED_DELETION", ""},
    {Deleted, "DELETED", ""},
  )

  # Provides summary information about an VPC Ingress Connection, which
  # includes its VPC Ingress Connection ARN and its associated Service ARN.
  class VpcIngressConnectionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the VPC Ingress Connection.
    member vpc_ingress_connection_arn : ::String, "VpcIngressConnectionArn"

    # The Amazon Resource Name (ARN) of the service associated with the VPC
    # Ingress Connection.
    member service_arn : ::String, "ServiceArn"

    define_shape_methods
  end
end
