require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ElasticBeanstalk
  class AbortEnvironmentUpdateMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # This specifies the ID of the environment with the in-progress update
    # that you want to cancel.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # This specifies the name of the environment with the in-progress update
    # that you want to cancel.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::ActionHistoryStatus, ActionHistoryStatus,
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {Unknown, "Unknown", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::ActionStatus, ActionStatus,
    {Scheduled, "Scheduled", ""},
    {Pending, "Pending", ""},
    {Running, "Running", ""},
    {Unknown, "Unknown", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::ActionType, ActionType,
    {InstanceRefresh, "InstanceRefresh", ""},
    {PlatformUpdate, "PlatformUpdate", ""},
    {Unknown, "Unknown", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::AmiArchitecture, AmiArchitecture,
    {X8664, "x86_64", ""},
    {Arm64, "arm64", ""},
  )

  # Describes the properties of an application.
  class ApplicationDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "ApplicationArn",
      xml_read: {name: "ApplicationArn", kind: :read_text}

    # The name of the application.
    member application_name : ::String, "ApplicationName",
      xml_read: {name: "ApplicationName", kind: :read_text}

    # User-defined description of the application.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The date when the application was created.
    member date_created : ::Time, "DateCreated",
      xml_read: {name: "DateCreated", kind: :read_time}

    # The date when the application was last modified.
    member date_updated : ::Time, "DateUpdated",
      xml_read: {name: "DateUpdated", kind: :read_time}

    # The names of the versions for this application.
    member versions : ::Array(::String), "Versions",
      xml_read: {name: "Versions", kind: :list, elem: :read_text}

    # The names of the configuration templates associated with this
    # application.
    member configuration_templates : ::Array(::String), "ConfigurationTemplates",
      xml_read: {name: "ConfigurationTemplates", kind: :list, elem: :read_text}

    # The lifecycle settings for the application.
    member resource_lifecycle_config : AWS::ElasticBeanstalk::ApplicationResourceLifecycleConfig, "ResourceLifecycleConfig",
      xml_read: {name: "ResourceLifecycleConfig", kind: :struct}

    define_shape_methods
  end

  # Result message containing a single description of an application.
  class ApplicationDescriptionMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ApplicationDescription of the application.
    member application : AWS::ElasticBeanstalk::ApplicationDescription, "Application",
      xml_read: {name: "Application", kind: :struct}

    define_shape_methods
  end

  # Result message containing a list of application descriptions.
  class ApplicationDescriptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # This parameter contains a list of ApplicationDescription.
    member applications : ::Array(AWS::ElasticBeanstalk::ApplicationDescription), "Applications",
      xml_read: {name: "Applications", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Application request metrics for an Elastic Beanstalk environment.
  class ApplicationMetrics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The amount of time that the metrics cover (usually 10 seconds). For
    # example, you might have 5 requests (`request_count`) within the most
    # recent time slice of 10 seconds (`duration`).
    member duration : ::Int32, "Duration",
      xml_read: {name: "Duration", kind: :read_i32}

    # Average number of requests handled by the web server per second over
    # the last 10 seconds.
    member request_count : ::Int32, "RequestCount", default: 0,
      xml_read: {name: "RequestCount", kind: :read_i32}

    # Represents the percentage of requests over the last 10 seconds that
    # resulted in each type of status code response.
    member status_codes : AWS::ElasticBeanstalk::StatusCodes, "StatusCodes",
      xml_read: {name: "StatusCodes", kind: :struct}

    # Represents the average latency for the slowest X percent of requests
    # over the last 10 seconds. Latencies are in seconds with one
    # millisecond resolution.
    member latency : AWS::ElasticBeanstalk::Latency, "Latency",
      xml_read: {name: "Latency", kind: :struct}

    define_shape_methods
  end

  # The resource lifecycle configuration for an application. Defines
  # lifecycle settings for resources that belong to the application, and the
  # service role that Elastic Beanstalk assumes in order to apply lifecycle
  # settings. The version lifecycle configuration defines lifecycle settings
  # for application versions.
  class ApplicationResourceLifecycleConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ARN of an IAM service role that Elastic Beanstalk has permission
    # to assume.
    #
    # The `ServiceRole` property is required the first time that you provide
    # a `VersionLifecycleConfig` for the application in one of the
    # supporting calls (`CreateApplication` or
    # `UpdateApplicationResourceLifecycle`). After you provide it once, in
    # either one of the calls, Elastic Beanstalk persists the Service Role
    # with the application, and you don't need to specify it again in
    # subsequent `UpdateApplicationResourceLifecycle` calls. You can,
    # however, specify it in subsequent calls to change the Service Role to
    # another value.
    member service_role : ::String, "ServiceRole",
      query: {key: "ServiceRole", kind: :scalar},
      xml_read: {name: "ServiceRole", kind: :read_text}

    # Defines lifecycle settings for application versions.
    member version_lifecycle_config : AWS::ElasticBeanstalk::ApplicationVersionLifecycleConfig, "VersionLifecycleConfig",
      query: {key: "VersionLifecycleConfig", kind: :nested},
      xml_read: {name: "VersionLifecycleConfig", kind: :struct}

    define_shape_methods
  end

  class ApplicationResourceLifecycleDescriptionMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the application.
    member application_name : ::String, "ApplicationName",
      xml_read: {name: "ApplicationName", kind: :read_text}

    # The lifecycle configuration.
    member resource_lifecycle_config : AWS::ElasticBeanstalk::ApplicationResourceLifecycleConfig, "ResourceLifecycleConfig",
      xml_read: {name: "ResourceLifecycleConfig", kind: :struct}

    define_shape_methods
  end

  # Describes the properties of an application version.
  class ApplicationVersionDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the application version.
    member application_version_arn : ::String, "ApplicationVersionArn",
      xml_read: {name: "ApplicationVersionArn", kind: :read_text}

    # The name of the application to which the application version belongs.
    member application_name : ::String, "ApplicationName",
      xml_read: {name: "ApplicationName", kind: :read_text}

    # The description of the application version.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # A unique identifier for the application version.
    member version_label : ::String, "VersionLabel",
      xml_read: {name: "VersionLabel", kind: :read_text}

    # If the version's source code was retrieved from CodeCommit, the
    # location of the source code for the application version.
    member source_build_information : AWS::ElasticBeanstalk::SourceBuildInformation, "SourceBuildInformation",
      xml_read: {name: "SourceBuildInformation", kind: :struct}

    # Reference to the artifact from the CodeBuild build.
    member build_arn : ::String, "BuildArn",
      xml_read: {name: "BuildArn", kind: :read_text}

    # The storage location of the application version's source bundle in
    # Amazon S3.
    member source_bundle : AWS::ElasticBeanstalk::S3Location, "SourceBundle",
      xml_read: {name: "SourceBundle", kind: :struct}

    # The location of the container image for the application version.
    #
    # For an application version created from an image you provide, this is
    # that image. For one that Elastic Beanstalk builds from your source
    # bundle, Elastic Beanstalk fills this in with the image it pushed after
    # the build succeeds.
    member image_source : AWS::ElasticBeanstalk::ImageSource, "ImageSource",
      xml_read: {name: "ImageSource", kind: :struct}

    # The settings that Elastic Beanstalk uses to build a container image
    # from the source bundle of the application version. Not present for an
    # application version created from an image you provide.
    member image_build_configuration : AWS::ElasticBeanstalk::ImageBuildConfiguration, "ImageBuildConfiguration",
      xml_read: {name: "ImageBuildConfiguration", kind: :struct}

    # Indicates whether Elastic Beanstalk pre-processed and validated the
    # environment manifest (`env.yaml`) and configuration files (`*.config`
    # files in the `.ebextensions` folder) in the source bundle of the
    # application version.
    member process : ::Bool, "Process",
      xml_read: {name: "Process", kind: :read_bool}

    # The creation date of the application version.
    member date_created : ::Time, "DateCreated",
      xml_read: {name: "DateCreated", kind: :read_time}

    # The last modified date of the application version.
    member date_updated : ::Time, "DateUpdated",
      xml_read: {name: "DateUpdated", kind: :read_time}

    # The processing status of the application version. Reflects the state
    # of the application version during its creation. Many of the values are
    # only applicable if you specified `True` for the `Process` parameter of
    # the `CreateApplicationVersion` action. The following list describes
    # the possible values.
    #
    # - `Unprocessed` – Application version wasn't pre-processed or
    #   validated. Elastic Beanstalk will validate configuration files
    #   during deployment of the application version to an environment.
    # - `Processing` – Elastic Beanstalk is currently processing the
    #   application version.
    # - `Building` – Application version is currently undergoing an
    #   CodeBuild build.
    # - `Processed` – Elastic Beanstalk was successfully pre-processed and
    #   validated.
    # - `Failed` – Either the CodeBuild build failed or configuration
    #   files didn't pass validation. This application version isn't usable.
    member status : (AWS::ElasticBeanstalk::ApplicationVersionStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    define_shape_methods
  end

  # Result message wrapping a single description of an application version.
  class ApplicationVersionDescriptionMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ApplicationVersionDescription of the application version.
    member application_version : AWS::ElasticBeanstalk::ApplicationVersionDescription, "ApplicationVersion",
      xml_read: {name: "ApplicationVersion", kind: :struct}

    define_shape_methods
  end

  # Result message wrapping a list of application version descriptions.
  class ApplicationVersionDescriptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # List of `ApplicationVersionDescription` objects sorted in order of
    # creation.
    member application_versions : ::Array(AWS::ElasticBeanstalk::ApplicationVersionDescription), "ApplicationVersions",
      xml_read: {name: "ApplicationVersions", kind: :list, elem: :struct}

    # In a paginated request, the token that you can pass in a subsequent
    # request to get the next response page.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # The application version lifecycle settings for an application. Defines
  # the rules that Elastic Beanstalk applies to an application's versions in
  # order to avoid hitting the per-region limit for application versions.
  #
  # When Elastic Beanstalk deletes an application version from its database,
  # you can no longer deploy that version to an environment. The source
  # bundle remains in S3 unless you configure the rule to delete it.
  class ApplicationVersionLifecycleConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specify a max count rule to restrict the number of application
    # versions that are retained for an application.
    member max_count_rule : AWS::ElasticBeanstalk::MaxCountRule, "MaxCountRule",
      query: {key: "MaxCountRule", kind: :nested},
      xml_read: {name: "MaxCountRule", kind: :struct}

    # Specify a max age rule to restrict the length of time that application
    # versions are retained for an application.
    member max_age_rule : AWS::ElasticBeanstalk::MaxAgeRule, "MaxAgeRule",
      query: {key: "MaxAgeRule", kind: :nested},
      xml_read: {name: "MaxAgeRule", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::ApplicationVersionStatus, ApplicationVersionStatus,
    {Processed, "Processed", ""},
    {Unprocessed, "Unprocessed", ""},
    {Failed, "Failed", ""},
    {Processing, "Processing", ""},
    {Building, "Building", ""},
  )

  # Request to execute a scheduled managed action immediately.
  class ApplyEnvironmentManagedActionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the target environment.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # The environment ID of the target environment.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # **Required.**
    # The action ID of the scheduled managed action to execute.
    member action_id : ::String, "ActionId", required: true,
      query: {key: "ActionId", kind: :scalar}

    define_shape_methods
  end

  # The result message containing information about the managed action.
  class ApplyEnvironmentManagedActionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The action ID of the managed action.
    member action_id : ::String, "ActionId",
      xml_read: {name: "ActionId", kind: :read_text}

    # A description of the managed action.
    member action_description : ::String, "ActionDescription",
      xml_read: {name: "ActionDescription", kind: :read_text}

    # The type of managed action.
    member action_type : (AWS::ElasticBeanstalk::ActionType | ::String), "ActionType",
      xml_read: {name: "ActionType", kind: :enum}

    # The status of the managed action.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::ArchitectureType, ArchitectureType,
    {Amd64, "amd64", ""},
    {Arm64, "arm64", ""},
  )

  # Request to add or change the operations role used by an environment.
  class AssociateEnvironmentOperationsRoleMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the environment to which to set the operations role.
    member environment_name : ::String, "EnvironmentName", required: true,
      query: {key: "EnvironmentName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of an existing IAM role to be used as
    # the environment's operations role.
    member operations_role : ::String, "OperationsRole", required: true,
      query: {key: "OperationsRole", kind: :scalar}

    define_shape_methods
  end

  # Describes an Auto Scaling launch configuration.
  class AutoScalingGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the `AutoScalingGroup` .
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  # Settings for an CodeBuild build.
  class BuildConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that enables CodeBuild to interact with dependent Amazon
    # Web Services service on behalf of the Amazon Web Services account.
    member code_build_service_role : ::String, "CodeBuildServiceRole", required: true,
      query: {key: "CodeBuildServiceRole", kind: :scalar}

    # **Required.**
    # The ID of the Docker image to use for this build project.
    member image : ::String, "Image", required: true,
      query: {key: "Image", kind: :scalar}

    # The name of the artifact of the CodeBuild build. If provided, Elastic
    # Beanstalk stores the build artifact in the S3 location
    # *S3-bucket*/resources/*application-name*/codebuild/codebuild-*version-label*-*artifact-name*.zip.
    # If not provided, Elastic Beanstalk stores the build artifact in the S3
    # location
    # *S3-bucket*/resources/*application-name*/codebuild/codebuild-*version-label*.zip.
    member artifact_name : ::String, "ArtifactName",
      query: {key: "ArtifactName", kind: :scalar}

    # Information about the compute resources the build project will use.
    #
    # - `BUILD_GENERAL1_SMALL: Use up to 3 GB memory and 2 vCPUs for builds`
    # - `BUILD_GENERAL1_MEDIUM: Use up to 7 GB memory and 4 vCPUs for
    #   builds`
    # - `BUILD_GENERAL1_LARGE: Use up to 15 GB memory and 8 vCPUs for
    #   builds`
    member compute_type : (AWS::ElasticBeanstalk::ComputeType | ::String), "ComputeType",
      query: {key: "ComputeType", kind: :scalar}

    # How long in minutes, from 5 to 480 (8 hours), for CodeBuild to wait
    # until timing out any related build that does not get marked as
    # completed. The default is 60 minutes.
    member timeout_in_minutes : ::Int32, "TimeoutInMinutes",
      query: {key: "TimeoutInMinutes", kind: :scalar}

    define_shape_methods
  end

  # The builder used to build the custom platform.
  class Builder
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ARN of the builder.
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    define_shape_methods
  end

  # CPU utilization metrics for an instance.
  class CPUUtilization
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Percentage of time that the CPU has spent in the `User` state over the
    # last 10 seconds.
    member user : ::Float64, "User",
      xml_read: {name: "User", kind: :read_f64}

    # Available on Linux environments only.
    #
    # Percentage of time that the CPU has spent in the `Nice` state over the
    # last 10 seconds.
    member nice : ::Float64, "Nice",
      xml_read: {name: "Nice", kind: :read_f64}

    # Available on Linux environments only.
    #
    # Percentage of time that the CPU has spent in the `System` state over
    # the last 10 seconds.
    member system : ::Float64, "System",
      xml_read: {name: "System", kind: :read_f64}

    # Percentage of time that the CPU has spent in the `Idle` state over the
    # last 10 seconds.
    member idle : ::Float64, "Idle",
      xml_read: {name: "Idle", kind: :read_f64}

    # Available on Linux environments only.
    #
    # Percentage of time that the CPU has spent in the `I/O Wait` state over
    # the last 10 seconds.
    member io_wait : ::Float64, "IOWait",
      xml_read: {name: "IOWait", kind: :read_f64}

    # Available on Linux environments only.
    #
    # Percentage of time that the CPU has spent in the `IRQ` state over the
    # last 10 seconds.
    member irq : ::Float64, "IRQ",
      xml_read: {name: "IRQ", kind: :read_f64}

    # Available on Linux environments only.
    #
    # Percentage of time that the CPU has spent in the `SoftIRQ` state over
    # the last 10 seconds.
    member soft_irq : ::Float64, "SoftIRQ",
      xml_read: {name: "SoftIRQ", kind: :read_f64}

    # Available on Windows environments only.
    #
    # Percentage of time that the CPU has spent in the `Privileged` state
    # over the last 10 seconds.
    member privileged : ::Float64, "Privileged",
      xml_read: {name: "Privileged", kind: :read_f64}

    define_shape_methods
  end

  # Results message indicating whether a CNAME is available.
  class CheckDNSAvailabilityMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The prefix used when this CNAME is reserved.
    member cname_prefix : ::String, "CNAMEPrefix", required: true,
      query: {key: "CNAMEPrefix", kind: :scalar}

    define_shape_methods
  end

  # Indicates if the specified CNAME is available.
  class CheckDNSAvailabilityResultMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates if the specified CNAME is available:
    #
    # - `true` : The CNAME is available.
    # - `false` : The CNAME is not available.
    member available : ::Bool, "Available",
      xml_read: {name: "Available", kind: :read_bool}

    # The fully qualified CNAME to reserve when CreateEnvironment is called
    # with the provided prefix.
    member fully_qualified_cname : ::String, "FullyQualifiedCNAME",
      xml_read: {name: "FullyQualifiedCNAME", kind: :read_text}

    define_shape_methods
  end

  # Describes the Amazon EKS cluster that an environment runs on.
  class Cluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the Amazon EKS cluster.
    member cluster_arn : ::String, "ClusterArn",
      xml_read: {name: "ClusterArn", kind: :read_text}

    define_shape_methods
  end

  # CodeBuild is not available in the specified region.
  class CodeBuildNotInServiceRegionException < ServiceError
    query_error
  end

  # Request to create or update a group of environments.
  class ComposeEnvironmentsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the application to which the specified source bundles
    # belong.
    member application_name : ::String, "ApplicationName",
      query: {key: "ApplicationName", kind: :scalar}

    # The name of the group to which the target environments belong. Specify
    # a group name only if the environment name defined in each target
    # environment's manifest ends with a + (plus) character. See
    # [Environment Manifest
    # (env.yaml)](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/environment-cfg-manifest.html)
    # for details.
    member group_name : ::String, "GroupName",
      query: {key: "GroupName", kind: :scalar}

    # A list of version labels, specifying one or more application source
    # bundles that belong to the target application. Each source bundle must
    # include an environment manifest that specifies the name of the
    # environment and the name of the solution stack to use, and optionally
    # can specify environment links to create.
    member version_labels : ::Array(::String), "VersionLabels",
      query: {key: "VersionLabels", kind: :list}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::ComputeType, ComputeType,
    {BuildGeneral1Small, "BUILD_GENERAL1_SMALL", ""},
    {BuildGeneral1Medium, "BUILD_GENERAL1_MEDIUM", ""},
    {BuildGeneral1Large, "BUILD_GENERAL1_LARGE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::ConfigurationDeploymentStatus, ConfigurationDeploymentStatus,
    {Deployed, "deployed", ""},
    {Pending, "pending", ""},
    {Failed, "failed", ""},
  )

  # Describes the possible values for a configuration option.
  class ConfigurationOptionDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique namespace identifying the option's associated Amazon Web
    # Services resource.
    member namespace : ::String, "Namespace",
      xml_read: {name: "Namespace", kind: :read_text}

    # The name of the configuration option.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The default value for this configuration option.
    member default_value : ::String, "DefaultValue",
      xml_read: {name: "DefaultValue", kind: :read_text}

    # An indication of which action is required if the value for this
    # configuration option changes:
    #
    # - `NoInterruption` : There is no interruption to the environment or
    #   application availability.
    # - `RestartEnvironment` : The environment is entirely restarted, all A
    #   resources are deleted and recreated, and the environment is
    #   unavailable during the process.
    # - `RestartApplicationServer` : The environment is available the entire
    #   time. However, a short application outage occurs when the
    #   application servers on the running Amazon EC2 instances are
    #   restarted.
    member change_severity : ::String, "ChangeSeverity",
      xml_read: {name: "ChangeSeverity", kind: :read_text}

    # An indication of whether the user defined this configuration option:
    #
    # - `true` : This configuration option was defined by the user. It is a
    #   valid choice for specifying if this as an `Option to Remove` when
    #   updating configuration settings.
    # - `false` : This configuration was not defined by the user.
    #
    # Constraint: You can remove only `UserDefined` options from a
    # configuration.
    #
    # Valid Values: `true` | `false`
    member user_defined : ::Bool, "UserDefined",
      xml_read: {name: "UserDefined", kind: :read_bool}

    # An indication of which type of values this option has and whether it
    # is allowable to select one or more than one of the possible values:
    #
    # - `Scalar` : Values for this option are a single selection from the
    #   possible values, or an unformatted string, or numeric value governed
    #   by the `MIN/MAX/Regex` constraints.
    # - `List` : Values for this option are multiple selections from the
    #   possible values.
    # - `Boolean` : Values for this option are either `true` or `false` .
    # - `Json` : Values for this option are a JSON representation of a
    #   `ConfigDocument`.
    member value_type : (AWS::ElasticBeanstalk::ConfigurationOptionValueType | ::String), "ValueType",
      xml_read: {name: "ValueType", kind: :enum}

    # If specified, values for the configuration option are selected from
    # this list.
    member value_options : ::Array(::String), "ValueOptions",
      xml_read: {name: "ValueOptions", kind: :list, elem: :read_text}

    # If specified, the configuration option must be a numeric value greater
    # than this value.
    member min_value : ::Int32, "MinValue",
      xml_read: {name: "MinValue", kind: :read_i32}

    # If specified, the configuration option must be a numeric value less
    # than this value.
    member max_value : ::Int32, "MaxValue",
      xml_read: {name: "MaxValue", kind: :read_i32}

    # If specified, the configuration option must be a string value no
    # longer than this value.
    member max_length : ::Int32, "MaxLength",
      xml_read: {name: "MaxLength", kind: :read_i32}

    # If specified, the configuration option must be a string value that
    # satisfies this regular expression.
    member regex : AWS::ElasticBeanstalk::OptionRestrictionRegex, "Regex",
      xml_read: {name: "Regex", kind: :struct}

    define_shape_methods
  end

  # A specification identifying an individual configuration option along
  # with its current value. For a list of possible namespaces and option
  # values, see [Option
  # Values](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/command-options.html)
  # in the *Elastic Beanstalk Developer Guide*.
  class ConfigurationOptionSetting
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique resource name for the option setting. Use it for a
    # time–based scaling configuration option.
    member resource_name : ::String, "ResourceName",
      query: {key: "ResourceName", kind: :scalar},
      xml_read: {name: "ResourceName", kind: :read_text}

    # A unique namespace that identifies the option's associated Amazon Web
    # Services resource.
    member namespace : ::String, "Namespace",
      query: {key: "Namespace", kind: :scalar},
      xml_read: {name: "Namespace", kind: :read_text}

    # The name of the configuration option.
    member option_name : ::String, "OptionName",
      query: {key: "OptionName", kind: :scalar},
      xml_read: {name: "OptionName", kind: :read_text}

    # The current value for the configuration option.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::ConfigurationOptionValueType, ConfigurationOptionValueType,
    {Scalar, "Scalar", ""},
    {List, "List", ""},
  )

  # Describes the settings for a specified configuration set.
  class ConfigurationOptionsDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the solution stack these configuration options belong to.
    member solution_stack_name : ::String, "SolutionStackName",
      xml_read: {name: "SolutionStackName", kind: :read_text}

    # The ARN of the platform version.
    member platform_arn : ::String, "PlatformArn",
      xml_read: {name: "PlatformArn", kind: :read_text}

    # A list of ConfigurationOptionDescription.
    member options : ::Array(AWS::ElasticBeanstalk::ConfigurationOptionDescription), "Options",
      xml_read: {name: "Options", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes the settings for a configuration set.
  class ConfigurationSettingsDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the solution stack this configuration set uses.
    member solution_stack_name : ::String, "SolutionStackName",
      xml_read: {name: "SolutionStackName", kind: :read_text}

    # The ARN of the platform version.
    member platform_arn : ::String, "PlatformArn",
      xml_read: {name: "PlatformArn", kind: :read_text}

    # The name of the application associated with this configuration set.
    member application_name : ::String, "ApplicationName",
      xml_read: {name: "ApplicationName", kind: :read_text}

    # If not `null`, the name of the configuration template for this
    # configuration set.
    member template_name : ::String, "TemplateName",
      xml_read: {name: "TemplateName", kind: :read_text}

    # Describes this configuration set.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # If not `null`, the name of the environment for this configuration set.
    member environment_name : ::String, "EnvironmentName",
      xml_read: {name: "EnvironmentName", kind: :read_text}

    # If this configuration set is associated with an environment, the
    # `DeploymentStatus` parameter indicates the deployment status of this
    # configuration set:
    #
    # - `null`: This configuration is not associated with a running
    #   environment.
    # - `pending`: This is a draft configuration that is not deployed to the
    #   associated environment but is in the process of deploying.
    # - `deployed`: This is the configuration that is currently deployed to
    #   the associated running environment.
    # - `failed`: This is a draft configuration that failed to successfully
    #   deploy.
    member deployment_status : (AWS::ElasticBeanstalk::ConfigurationDeploymentStatus | ::String), "DeploymentStatus",
      xml_read: {name: "DeploymentStatus", kind: :enum}

    # The date (in UTC time) when this configuration set was created.
    member date_created : ::Time, "DateCreated",
      xml_read: {name: "DateCreated", kind: :read_time}

    # The date (in UTC time) when this configuration set was last modified.
    member date_updated : ::Time, "DateUpdated",
      xml_read: {name: "DateUpdated", kind: :read_time}

    # A list of the configuration options and their values in this
    # configuration set.
    member option_settings : ::Array(AWS::ElasticBeanstalk::ConfigurationOptionSetting), "OptionSettings",
      xml_read: {name: "OptionSettings", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The results from a request to change the configuration settings of an
  # environment.
  class ConfigurationSettingsDescriptions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of ConfigurationSettingsDescription.
    member configuration_settings : ::Array(AWS::ElasticBeanstalk::ConfigurationSettingsDescription), "ConfigurationSettings",
      xml_read: {name: "ConfigurationSettings", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Provides a list of validation messages.
  class ConfigurationSettingsValidationMessages
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of ValidationMessage.
    member messages : ::Array(AWS::ElasticBeanstalk::ValidationMessage), "Messages",
      xml_read: {name: "Messages", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Request to create an application.
  class CreateApplicationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application. Must be unique within your account.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # Your description of the application.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # Specifies an application resource lifecycle configuration to prevent
    # your application from accumulating too many versions.
    member resource_lifecycle_config : AWS::ElasticBeanstalk::ApplicationResourceLifecycleConfig, "ResourceLifecycleConfig",
      query: {key: "ResourceLifecycleConfig", kind: :nested}

    # Specifies the tags applied to the application.
    #
    # Elastic Beanstalk applies these tags only to the application.
    # Environments that you create in the application don't inherit the
    # tags.
    member tags : ::Array(AWS::ElasticBeanstalk::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class CreateApplicationVersionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application. If no application is found with this
    # name, and `AutoCreateApplication` is `false`, returns an
    # `InvalidParameterValue` error.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # **Required.**
    # A label identifying this version.
    #
    # Constraint: Must be unique per application. If an application version
    # already exists with this label for the specified application, Elastic
    # Beanstalk returns an `InvalidParameterValue` error.
    member version_label : ::String, "VersionLabel", required: true,
      query: {key: "VersionLabel", kind: :scalar}

    # A description of this application version.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # Specify a commit in an CodeCommit Git repository to use as the source
    # code for the application version.
    member source_build_information : AWS::ElasticBeanstalk::SourceBuildInformation, "SourceBuildInformation",
      query: {key: "SourceBuildInformation", kind: :nested}

    # The Amazon S3 bucket and key that identify the location of the source
    # bundle for this version.
    #
    # **Note:**
    #
    # The Amazon S3 bucket must be in the same region as the environment.
    #
    # Unless you're specifying a source bundle in the bucket that Elastic
    # Beanstalk manages in your account, you must assign a custom policy to
    # your user, and grant `Allow` permission to the `s3:Get*` actions on
    # your S3 object resource, for example,
    # `arn:aws:s3:::your-bucket/your-source-bundle-object`.
    #
    # Specify a source bundle in Amazon S3 or a commit in an CodeCommit
    # repository (with `SourceBuildInformation`), but not both. If neither
    # `SourceBundle` nor `SourceBuildInformation` are provided, Elastic
    # Beanstalk uses a sample application.
    member source_bundle : AWS::ElasticBeanstalk::S3Location, "SourceBundle",
      query: {key: "SourceBundle", kind: :nested}

    # Settings for an CodeBuild build.
    #
    # Don't specify `BuildConfiguration` together with `ImageConfiguration`,
    # which configures a container image build instead.
    member build_configuration : AWS::ElasticBeanstalk::BuildConfiguration, "BuildConfiguration",
      query: {key: "BuildConfiguration", kind: :nested}

    # Set to `true` to create an application with the specified name if it
    # doesn't already exist.
    member auto_create_application : ::Bool, "AutoCreateApplication",
      query: {key: "AutoCreateApplication", kind: :scalar}

    # Pre-processes and validates the environment manifest (`env.yaml`) and
    # configuration files (`*.config` files in the `.ebextensions` folder)
    # in the source bundle. Validating configuration files can identify
    # issues prior to deploying the application version to an environment.
    #
    # You must turn processing on for application versions that you create
    # using CodeBuild or CodeCommit. For application versions built from a
    # source bundle in Amazon S3, processing is optional.
    #
    # For application versions with `ImageConfiguration.Build`, `Process`
    # determines when Elastic Beanstalk builds the container image. Set it
    # to `true` to build the image when you create the application version.
    # If you don't, Elastic Beanstalk builds the image when you first deploy
    # the application version to an environment.
    #
    # **Note:**
    #
    # The `Process` option validates Elastic Beanstalk configuration files.
    # It doesn't validate your application's configuration files, like proxy
    # server or Docker configuration.
    member process : ::Bool, "Process",
      query: {key: "Process", kind: :scalar}

    # Specifies the tags applied to the application version.
    #
    # Elastic Beanstalk applies these tags only to the application version.
    # Environments that use the application version don't inherit the tags.
    member tags : ::Array(AWS::ElasticBeanstalk::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # The source of the container image for this application version. You
    # can specify an image that you built and pushed to a container registry
    # yourself, or settings for Elastic Beanstalk to build one from your
    # source bundle. Specify exactly one of the `Source` and `Build`
    # members.
    #
    # Don't specify `ImageConfiguration` together with `BuildConfiguration`,
    # which configures an CodeBuild build instead.
    member image_configuration : AWS::ElasticBeanstalk::ImageConfiguration, "ImageConfiguration",
      query: {key: "ImageConfiguration", kind: :nested}

    define_shape_methods
  end

  # Request to create a configuration template.
  class CreateConfigurationTemplateMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Elastic Beanstalk application to associate with this
    # configuration template.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # **Required.**
    # The name of the configuration template.
    #
    # Constraint: This name must be unique per application.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar}

    # The name of an Elastic Beanstalk solution stack (platform version)
    # that this configuration uses. For example, `64bit Amazon Linux 2013.09
    # running Tomcat 7 Java 7`. A solution stack specifies the operating
    # system, runtime, and application server for a configuration template.
    # It also determines the set of configuration options as well as the
    # possible and default values. For more information, see [Supported
    # Platforms](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/concepts.platforms.html)
    # in the *Elastic Beanstalk Developer Guide*.
    #
    # You must specify `SolutionStackName` if you don't specify
    # `PlatformArn`, `EnvironmentId`, or `SourceConfiguration`.
    #
    # Use the
    # [`ListAvailableSolutionStacks`](https://docs.aws.amazon.com/elasticbeanstalk/latest/api/API_ListAvailableSolutionStacks.html)
    # API to obtain a list of available solution stacks.
    member solution_stack_name : ::String, "SolutionStackName",
      query: {key: "SolutionStackName", kind: :scalar}

    # The Amazon Resource Name (ARN) of the custom platform. For more
    # information, see [Custom
    # Platforms](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/custom-platforms.html)
    # in the *Elastic Beanstalk Developer Guide*.
    #
    # **Note:**
    #
    # If you specify `PlatformArn`, then don't specify `SolutionStackName`.
    member platform_arn : ::String, "PlatformArn",
      query: {key: "PlatformArn", kind: :scalar}

    # An Elastic Beanstalk configuration template to base this one on. If
    # specified, Elastic Beanstalk uses the configuration values from the
    # specified configuration template to create a new configuration.
    #
    # Values specified in `OptionSettings` override any values obtained from
    # the `SourceConfiguration`.
    #
    # You must specify `SourceConfiguration` if you don't specify
    # `PlatformArn`, `EnvironmentId`, or `SolutionStackName`.
    #
    # Constraint: If both solution stack name and source configuration are
    # specified, the solution stack of the source configuration template
    # must match the specified solution stack name.
    member source_configuration : AWS::ElasticBeanstalk::SourceConfiguration, "SourceConfiguration",
      query: {key: "SourceConfiguration", kind: :nested}

    # The ID of an environment whose settings you want to use to create the
    # configuration template. You must specify `EnvironmentId` if you don't
    # specify `PlatformArn`, `SolutionStackName`, or `SourceConfiguration`.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # An optional description for this configuration.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # Option values for the Elastic Beanstalk configuration, such as the
    # instance type. If specified, these values override the values obtained
    # from the solution stack or the source configuration template. For a
    # complete list of Elastic Beanstalk configuration options, see [Option
    # Values](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/command-options.html)
    # in the *Elastic Beanstalk Developer Guide*.
    member option_settings : ::Array(AWS::ElasticBeanstalk::ConfigurationOptionSetting), "OptionSettings",
      query: {key: "OptionSettings", kind: :list}

    # Specifies the tags applied to the configuration template.
    member tags : ::Array(AWS::ElasticBeanstalk::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class CreateEnvironmentMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application that is associated with this environment.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # A unique name for the environment.
    #
    # Constraint: Must be from 4 to 40 characters in length. The name can
    # contain only letters, numbers, and hyphens. It can't start or end with
    # a hyphen. This name must be unique within a region in your account. If
    # the specified name already exists in the region, Elastic Beanstalk
    # returns an `InvalidParameterValue` error.
    #
    # If you don't specify the `CNAMEPrefix` parameter, the environment name
    # becomes part of the CNAME, and therefore part of the visible URL for
    # your application.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # The name of the group to which the target environment belongs. Specify
    # a group name only if the environment's name is specified in an
    # environment manifest and not with the environment name parameter. See
    # [Environment Manifest
    # (env.yaml)](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/environment-cfg-manifest.html)
    # for details.
    member group_name : ::String, "GroupName",
      query: {key: "GroupName", kind: :scalar}

    # Your description for this environment.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # If specified, the environment attempts to use this value as the prefix
    # for the CNAME in your Elastic Beanstalk environment URL. If not
    # specified, the CNAME is generated automatically by appending a random
    # alphanumeric string to the environment name.
    member cname_prefix : ::String, "CNAMEPrefix",
      query: {key: "CNAMEPrefix", kind: :scalar}

    # Specifies the tier to use in creating this environment. The
    # environment tier that you choose determines whether Elastic Beanstalk
    # provisions resources on Amazon EC2 instances or on an Amazon EKS
    # cluster, and, for Amazon EC2, whether the environment serves HTTP(S)
    # requests or processes background tasks from a queue.
    member tier : AWS::ElasticBeanstalk::EnvironmentTier, "Tier",
      query: {key: "Tier", kind: :nested}

    # Specifies the tags applied to resources in the environment.
    member tags : ::Array(AWS::ElasticBeanstalk::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # The name of the application version to deploy.
    #
    # Default: If not specified, Elastic Beanstalk attempts to deploy the
    # sample application.
    member version_label : ::String, "VersionLabel",
      query: {key: "VersionLabel", kind: :scalar}

    # The name of the Elastic Beanstalk configuration template to use with
    # the environment.
    #
    # **Note:**
    #
    # If you specify `TemplateName`, then don't specify `SolutionStackName`.
    member template_name : ::String, "TemplateName",
      query: {key: "TemplateName", kind: :scalar}

    # The name of an Elastic Beanstalk solution stack (platform version) to
    # use with the environment. If specified, Elastic Beanstalk sets the
    # configuration values to the default values associated with the
    # specified solution stack. For a list of current solution stacks, see
    # [Elastic Beanstalk Supported
    # Platforms](https://docs.aws.amazon.com/elasticbeanstalk/latest/platforms/platforms-supported.html)
    # in the *Elastic Beanstalk Platforms* guide.
    #
    # **Note:**
    #
    # If you specify `SolutionStackName`, don't specify `PlatformArn` or
    # `TemplateName`.
    member solution_stack_name : ::String, "SolutionStackName",
      query: {key: "SolutionStackName", kind: :scalar}

    # The Amazon Resource Name (ARN) of the custom platform to use with the
    # environment. For more information, see [Custom
    # Platforms](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/custom-platforms.html)
    # in the *Elastic Beanstalk Developer Guide*.
    #
    # **Note:**
    #
    # If you specify `PlatformArn`, don't specify `SolutionStackName`.
    member platform_arn : ::String, "PlatformArn",
      query: {key: "PlatformArn", kind: :scalar}

    # If specified, Elastic Beanstalk sets the specified configuration
    # options to the requested value in the configuration set for the new
    # environment. These override the values obtained from the solution
    # stack or the configuration template.
    member option_settings : ::Array(AWS::ElasticBeanstalk::ConfigurationOptionSetting), "OptionSettings",
      query: {key: "OptionSettings", kind: :list}

    # A list of custom user-defined configuration options to remove from the
    # configuration set for this new environment.
    member options_to_remove : ::Array(AWS::ElasticBeanstalk::OptionSpecification), "OptionsToRemove",
      query: {key: "OptionsToRemove", kind: :list}

    # **Important:**
    #
    # The operations role feature of Elastic Beanstalk is in beta release
    # and is subject to change.
    #
    # The Amazon Resource Name (ARN) of an existing IAM role to be used as
    # the environment's operations role. If specified, Elastic Beanstalk
    # uses the operations role for permissions to downstream services during
    # this call and during subsequent calls acting on this environment. To
    # specify an operations role, you must have the `iam:PassRole`
    # permission for the role.
    member operations_role : ::String, "OperationsRole",
      query: {key: "OperationsRole", kind: :scalar}

    define_shape_methods
  end

  # Request to create a new platform version.
  class CreatePlatformVersionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of your custom platform.
    member platform_name : ::String, "PlatformName", required: true,
      query: {key: "PlatformName", kind: :scalar}

    # **Required.**
    # The number, such as 1.0.2, for the new platform version.
    member platform_version : ::String, "PlatformVersion", required: true,
      query: {key: "PlatformVersion", kind: :scalar}

    # **Required.**
    # The location of the platform definition archive in Amazon S3.
    member platform_definition_bundle : AWS::ElasticBeanstalk::S3Location, "PlatformDefinitionBundle", required: true,
      query: {key: "PlatformDefinitionBundle", kind: :nested}

    # The name of the builder environment.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # The configuration option settings to apply to the builder environment.
    member option_settings : ::Array(AWS::ElasticBeanstalk::ConfigurationOptionSetting), "OptionSettings",
      query: {key: "OptionSettings", kind: :list}

    # Specifies the tags applied to the new platform version.
    #
    # Elastic Beanstalk applies these tags only to the platform version.
    # Environments that you create using the platform version don't inherit
    # the tags.
    member tags : ::Array(AWS::ElasticBeanstalk::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class CreatePlatformVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Detailed information about the new version of the custom platform.
    member platform_summary : AWS::ElasticBeanstalk::PlatformSummary, "PlatformSummary",
      xml_read: {name: "PlatformSummary", kind: :struct}

    # The builder used to create the custom platform.
    member builder : AWS::ElasticBeanstalk::Builder, "Builder",
      xml_read: {name: "Builder", kind: :struct}

    define_shape_methods
  end

  # Results of a CreateStorageLocationResult call.
  class CreateStorageLocationResultMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Amazon S3 bucket created.
    member s3_bucket : ::String, "S3Bucket",
      xml_read: {name: "S3Bucket", kind: :read_text}

    define_shape_methods
  end

  # A custom AMI available to platforms.
  class CustomAmi
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The type of virtualization used to create the custom AMI.
    member virtualization_type : ::String, "VirtualizationType",
      xml_read: {name: "VirtualizationType", kind: :read_text}

    # THe ID of the image used to create the custom AMI.
    member image_id : ::String, "ImageId",
      xml_read: {name: "ImageId", kind: :read_text}

    define_shape_methods
  end

  # An AMI that Elastic Beanstalk uses by default for a platform version and
  # processor architecture.
  class DefaultAmi
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The processor architecture of the AMI.
    member architecture : (AWS::ElasticBeanstalk::AmiArchitecture | ::String), "Architecture",
      xml_read: {name: "Architecture", kind: :enum}

    # The ID of the AMI.
    member image_id : ::String, "ImageId",
      xml_read: {name: "ImageId", kind: :read_text}

    define_shape_methods
  end

  # Request to delete an application.
  class DeleteApplicationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application to delete.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # When set to true, running environments will be terminated before
    # deleting the application.
    member terminate_env_by_force : ::Bool, "TerminateEnvByForce",
      query: {key: "TerminateEnvByForce", kind: :scalar}

    define_shape_methods
  end

  # Request to delete an application version.
  class DeleteApplicationVersionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application to which the version belongs.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # **Required.**
    # The label of the version to delete.
    member version_label : ::String, "VersionLabel", required: true,
      query: {key: "VersionLabel", kind: :scalar}

    # Set to `true` to delete the source bundle from your storage bucket.
    # Otherwise, the application version is deleted only from Elastic
    # Beanstalk and the source bundle remains in Amazon S3.
    member delete_source_bundle : ::Bool, "DeleteSourceBundle",
      query: {key: "DeleteSourceBundle", kind: :scalar}

    define_shape_methods
  end

  # Request to delete a configuration template.
  class DeleteConfigurationTemplateMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application to delete the configuration template from.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # **Required.**
    # The name of the configuration template to delete.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar}

    define_shape_methods
  end

  # Request to delete a draft environment configuration.
  class DeleteEnvironmentConfigurationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application the environment is associated with.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # **Required.**
    # The name of the environment to delete the draft configuration from.
    member environment_name : ::String, "EnvironmentName", required: true,
      query: {key: "EnvironmentName", kind: :scalar}

    define_shape_methods
  end

  class DeletePlatformVersionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ARN of the version of the custom platform.
    member platform_arn : ::String, "PlatformArn",
      query: {key: "PlatformArn", kind: :scalar}

    define_shape_methods
  end

  class DeletePlatformVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Detailed information about the version of the custom platform.
    member platform_summary : AWS::ElasticBeanstalk::PlatformSummary, "PlatformSummary",
      xml_read: {name: "PlatformSummary", kind: :struct}

    define_shape_methods
  end

  # Information about an application version deployment.
  class Deployment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The version label of the application version in the deployment.
    member version_label : ::String, "VersionLabel",
      xml_read: {name: "VersionLabel", kind: :read_text}

    # The ID of the deployment. This number increases by one each time that
    # you deploy source code or change instance configuration settings.
    member deployment_id : ::Int64, "DeploymentId",
      xml_read: {name: "DeploymentId", kind: :read_i64}

    # The status of the deployment:
    #
    # - `In Progress` : The deployment is in progress.
    # - `Deployed` : The deployment succeeded.
    # - `Failed` : The deployment failed.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # For in-progress deployments, the time that the deployment started.
    #
    # For completed deployments, the time that the deployment ended.
    member deployment_time : ::Time, "DeploymentTime",
      xml_read: {name: "DeploymentTime", kind: :read_time}

    define_shape_methods
  end

  class DescribeAccountAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Elastic Beanstalk resource quotas associated with the calling
    # Amazon Web Services account.
    member resource_quotas : AWS::ElasticBeanstalk::ResourceQuotas, "ResourceQuotas",
      xml_read: {name: "ResourceQuotas", kind: :struct}

    define_shape_methods
  end

  # Request to describe application versions.
  class DescribeApplicationVersionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Specify an application name to show only application versions for that
    # application.
    member application_name : ::String, "ApplicationName",
      query: {key: "ApplicationName", kind: :scalar}

    # Specify a version label to show a specific application version.
    member version_labels : ::Array(::String), "VersionLabels",
      query: {key: "VersionLabels", kind: :list}

    # For a paginated request. Specify a maximum number of application
    # versions to include in each response.
    #
    # If no `MaxRecords` is specified, all available application versions
    # are retrieved in a single response.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # For a paginated request. Specify a token from a previous response page
    # to retrieve the next response page. All other parameter values must be
    # identical to the ones specified in the initial request.
    #
    # If no `NextToken` is specified, the first page is retrieved.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  # Request to describe one or more applications.
  class DescribeApplicationsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # only include those with the specified names.
    member application_names : ::Array(::String), "ApplicationNames",
      query: {key: "ApplicationNames", kind: :list}

    define_shape_methods
  end

  # Result message containing a list of application version descriptions.
  class DescribeConfigurationOptionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the application associated with the configuration template
    # or environment. Only needed if you want to describe the configuration
    # options associated with either the configuration template or
    # environment.
    member application_name : ::String, "ApplicationName",
      query: {key: "ApplicationName", kind: :scalar}

    # The name of the configuration template whose configuration options you
    # want to describe.
    member template_name : ::String, "TemplateName",
      query: {key: "TemplateName", kind: :scalar}

    # The name of the environment whose configuration options you want to
    # describe.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # The name of the solution stack whose configuration options you want to
    # describe.
    member solution_stack_name : ::String, "SolutionStackName",
      query: {key: "SolutionStackName", kind: :scalar}

    # The ARN of the custom platform.
    member platform_arn : ::String, "PlatformArn",
      query: {key: "PlatformArn", kind: :scalar}

    # If specified, restricts the descriptions to only the specified
    # options.
    member options : ::Array(AWS::ElasticBeanstalk::OptionSpecification), "Options",
      query: {key: "Options", kind: :list}

    define_shape_methods
  end

  # Result message containing all of the configuration settings for a
  # specified solution stack or configuration template.
  class DescribeConfigurationSettingsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The application for the environment or configuration template.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # The name of the configuration template to describe.
    #
    # Conditional: You must specify either this parameter or an
    # EnvironmentName, but not both. If you specify both, Elastic Beanstalk
    # returns an `InvalidParameterCombination` error. If you do not specify
    # either, Elastic Beanstalk returns a `MissingRequiredParameter` error.
    member template_name : ::String, "TemplateName",
      query: {key: "TemplateName", kind: :scalar}

    # The name of the environment to describe.
    #
    # Condition: You must specify either this or a TemplateName, but not
    # both. If you specify both, Elastic Beanstalk returns an
    # `InvalidParameterCombination` error. If you do not specify either,
    # Elastic Beanstalk returns `MissingRequiredParameter` error.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    define_shape_methods
  end

  # See the example below to learn how to create a request body.
  class DescribeEnvironmentHealthRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Specify the environment by name.
    #
    # You must specify either this or an EnvironmentName, or both.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # Specify the environment by ID.
    #
    # You must specify either this or an EnvironmentName, or both.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # Specify the response elements to return. To retrieve all attributes,
    # set to `All`. If no attribute names are specified, returns the name of
    # the environment.
    member attribute_names : ::Array((AWS::ElasticBeanstalk::EnvironmentHealthAttribute | ::String)), "AttributeNames",
      query: {key: "AttributeNames", kind: :list}

    define_shape_methods
  end

  # Health details for an Elastic Beanstalk environment.
  class DescribeEnvironmentHealthResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The environment's name.
    member environment_name : ::String, "EnvironmentName",
      xml_read: {name: "EnvironmentName", kind: :read_text}

    # The [health
    # status](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/health-enhanced-status.html)
    # of the environment. For example, `Ok`.
    member health_status : ::String, "HealthStatus",
      xml_read: {name: "HealthStatus", kind: :read_text}

    # The environment's operational status. `Ready`, `Launching`,
    # `Updating`, `Terminating`, or `Terminated`.
    member status : (AWS::ElasticBeanstalk::EnvironmentHealth | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The [health
    # color](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/health-enhanced-status.html)
    # of the environment.
    member color : ::String, "Color",
      xml_read: {name: "Color", kind: :read_text}

    # Descriptions of the data that contributed to the environment's current
    # health status.
    member causes : ::Array(::String), "Causes",
      xml_read: {name: "Causes", kind: :list, elem: :read_text}

    # Application request metrics for the environment.
    member application_metrics : AWS::ElasticBeanstalk::ApplicationMetrics, "ApplicationMetrics",
      xml_read: {name: "ApplicationMetrics", kind: :struct}

    # Summary health information for the instances in the environment.
    member instances_health : AWS::ElasticBeanstalk::InstanceHealthSummary, "InstancesHealth",
      xml_read: {name: "InstancesHealth", kind: :struct}

    # The date and time that the health information was retrieved.
    member refreshed_at : ::Time, "RefreshedAt",
      xml_read: {name: "RefreshedAt", kind: :read_time}

    define_shape_methods
  end

  # Request to list completed and failed managed actions.
  class DescribeEnvironmentManagedActionHistoryRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The environment ID of the target environment.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # The name of the target environment.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # The pagination token returned by a previous request.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of items to return for a single request.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # A result message containing a list of completed and failed managed
  # actions.
  class DescribeEnvironmentManagedActionHistoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of completed and failed managed actions.
    member managed_action_history_items : ::Array(AWS::ElasticBeanstalk::ManagedActionHistoryItem), "ManagedActionHistoryItems",
      xml_read: {name: "ManagedActionHistoryItems", kind: :list, elem: :struct}

    # A pagination token that you pass to
    # DescribeEnvironmentManagedActionHistory to get the next page of
    # results.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # Request to list an environment's upcoming and in-progress managed
  # actions.
  class DescribeEnvironmentManagedActionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the target environment.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # The environment ID of the target environment.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # To show only actions with a particular status, specify a status.
    member status : (AWS::ElasticBeanstalk::ActionStatus | ::String), "Status",
      query: {key: "Status", kind: :scalar}

    define_shape_methods
  end

  # The result message containing a list of managed actions.
  class DescribeEnvironmentManagedActionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of upcoming and in-progress managed actions.
    member managed_actions : ::Array(AWS::ElasticBeanstalk::ManagedAction), "ManagedActions",
      xml_read: {name: "ManagedActions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Request to describe the resources in an environment.
  class DescribeEnvironmentResourcesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the environment to retrieve Amazon Web Services resource
    # usage data.
    #
    # Condition: You must specify either this or an EnvironmentName, or
    # both. If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # The name of the environment to retrieve Amazon Web Services resource
    # usage data.
    #
    # Condition: You must specify either this or an EnvironmentId, or both.
    # If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    define_shape_methods
  end

  # Request to describe one or more environments.
  class DescribeEnvironmentsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # include only those that are associated with this application.
    member application_name : ::String, "ApplicationName",
      query: {key: "ApplicationName", kind: :scalar}

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # include only those that are associated with this application version.
    member version_label : ::String, "VersionLabel",
      query: {key: "VersionLabel", kind: :scalar}

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # include only those that have the specified IDs.
    member environment_ids : ::Array(::String), "EnvironmentIds",
      query: {key: "EnvironmentIds", kind: :list}

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # include only those that have the specified names.
    member environment_names : ::Array(::String), "EnvironmentNames",
      query: {key: "EnvironmentNames", kind: :list}

    # Indicates whether to include deleted environments:
    #
    # `true`: Environments that have been deleted after
    # `IncludedDeletedBackTo` are displayed.
    #
    # `false`: Do not include deleted environments.
    member include_deleted : ::Bool, "IncludeDeleted",
      query: {key: "IncludeDeleted", kind: :scalar}

    # If specified when `IncludeDeleted` is set to `true`, then environments
    # deleted after this date are displayed.
    member included_deleted_back_to : ::Time, "IncludedDeletedBackTo",
      query: {key: "IncludedDeletedBackTo", kind: :scalar}

    # For a paginated request. Specify a maximum number of environments to
    # include in each response.
    #
    # If no `MaxRecords` is specified, all available environments are
    # retrieved in a single response.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # For a paginated request. Specify a token from a previous response page
    # to retrieve the next response page. All other parameter values must be
    # identical to the ones specified in the initial request.
    #
    # If no `NextToken` is specified, the first page is retrieved.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  # Request to retrieve a list of events for an environment.
  class DescribeEventsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # include only those associated with this application.
    member application_name : ::String, "ApplicationName",
      query: {key: "ApplicationName", kind: :scalar}

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # those associated with this application version.
    member version_label : ::String, "VersionLabel",
      query: {key: "VersionLabel", kind: :scalar}

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # those that are associated with this environment configuration.
    member template_name : ::String, "TemplateName",
      query: {key: "TemplateName", kind: :scalar}

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # those associated with this environment.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # those associated with this environment.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # The ARN of a custom platform version. If specified, Elastic Beanstalk
    # restricts the returned descriptions to those associated with this
    # custom platform version.
    member platform_arn : ::String, "PlatformArn",
      query: {key: "PlatformArn", kind: :scalar}

    # If specified, Elastic Beanstalk restricts the described events to
    # include only those associated with this request ID.
    member request_id : ::String, "RequestId",
      query: {key: "RequestId", kind: :scalar}

    # If specified, limits the events returned from this call to include
    # only those with the specified severity or higher.
    member severity : (AWS::ElasticBeanstalk::EventSeverity | ::String), "Severity",
      query: {key: "Severity", kind: :scalar}

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # those that occur on or after this time.
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # If specified, Elastic Beanstalk restricts the returned descriptions to
    # those that occur up to, but not including, the `EndTime`.
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # Specifies the maximum number of events that can be returned, beginning
    # with the most recent event.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # Pagination token. If specified, the events return the next batch of
    # results.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  # Parameters for a call to `DescribeInstancesHealth`.
  class DescribeInstancesHealthRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Specify the Elastic Beanstalk environment by name.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # Specify the Elastic Beanstalk environment by ID.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # Specifies the response elements you wish to receive. To retrieve all
    # attributes, set to `All`. If no attribute names are specified, returns
    # a list of instances.
    member attribute_names : ::Array((AWS::ElasticBeanstalk::InstancesHealthAttribute | ::String)), "AttributeNames",
      query: {key: "AttributeNames", kind: :list}

    # Specify the pagination token returned by a previous call.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  # Detailed health information about the Amazon EC2 instances in an Elastic
  # Beanstalk environment.
  class DescribeInstancesHealthResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Detailed health information about each instance.
    #
    # The output differs slightly between Linux and Windows environments.
    # There is a difference in the members that are supported under the
    # type.
    member instance_health_list : ::Array(AWS::ElasticBeanstalk::SingleInstanceHealth), "InstanceHealthList",
      xml_read: {name: "InstanceHealthList", kind: :list, elem: :struct}

    # The date and time that the health information was retrieved.
    member refreshed_at : ::Time, "RefreshedAt",
      xml_read: {name: "RefreshedAt", kind: :read_time}

    # Pagination token for the next page of results, if available.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribePlatformVersionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ARN of the platform version.
    member platform_arn : ::String, "PlatformArn",
      query: {key: "PlatformArn", kind: :scalar}

    define_shape_methods
  end

  class DescribePlatformVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Detailed information about the platform version.
    member platform_description : AWS::ElasticBeanstalk::PlatformDescription, "PlatformDescription",
      xml_read: {name: "PlatformDescription", kind: :struct}

    define_shape_methods
  end

  # Request to disassociate the operations role from an environment.
  class DisassociateEnvironmentOperationsRoleMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the environment from which to disassociate the operations
    # role.
    member environment_name : ::String, "EnvironmentName", required: true,
      query: {key: "EnvironmentName", kind: :scalar}

    define_shape_methods
  end

  # A generic service exception has occurred.
  class ElasticBeanstalkServiceException < ServiceError
    query_error
  end

  # Describes the properties of an environment.
  class EnvironmentDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of this environment.
    member environment_name : ::String, "EnvironmentName",
      xml_read: {name: "EnvironmentName", kind: :read_text}

    # The ID of this environment.
    member environment_id : ::String, "EnvironmentId",
      xml_read: {name: "EnvironmentId", kind: :read_text}

    # The name of the application associated with this environment.
    member application_name : ::String, "ApplicationName",
      xml_read: {name: "ApplicationName", kind: :read_text}

    # The application version deployed in this environment.
    member version_label : ::String, "VersionLabel",
      xml_read: {name: "VersionLabel", kind: :read_text}

    # The name of the `SolutionStack` deployed with this environment.
    member solution_stack_name : ::String, "SolutionStackName",
      xml_read: {name: "SolutionStackName", kind: :read_text}

    # The ARN of the platform version.
    member platform_arn : ::String, "PlatformArn",
      xml_read: {name: "PlatformArn", kind: :read_text}

    # The name of the configuration template used to originally launch this
    # environment.
    member template_name : ::String, "TemplateName",
      xml_read: {name: "TemplateName", kind: :read_text}

    # Describes this environment.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # For load-balanced, autoscaling environments, the URL to the
    # LoadBalancer. For single-instance environments, the IP address of the
    # instance.
    member endpoint_url : ::String, "EndpointURL",
      xml_read: {name: "EndpointURL", kind: :read_text}

    # The URL to the CNAME for this environment.
    member cname : ::String, "CNAME",
      xml_read: {name: "CNAME", kind: :read_text}

    # The creation date for this environment.
    member date_created : ::Time, "DateCreated",
      xml_read: {name: "DateCreated", kind: :read_time}

    # The last modified date for this environment.
    member date_updated : ::Time, "DateUpdated",
      xml_read: {name: "DateUpdated", kind: :read_time}

    # The current operational status of the environment:
    #
    # - `Aborting`: Environment is in the process of aborting a deployment.
    # - `Launching`: Environment is in the process of initial deployment.
    # - `LinkingFrom`: Environment is in the process of being linked to by
    #   another environment. See [Environment
    #   links](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/environment-cfg-links.html)
    #   for details.
    # - `LinkingTo`: Environment is in the process of linking to another
    #   environment. See [Environment
    #   links](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/environment-cfg-links.html)
    #   for details.
    # - `Updating`: Environment is in the process of updating its
    #   configuration settings or application version.
    # - `Ready`: Environment is available to have an action performed on it,
    #   such as update or terminate.
    # - `Terminating`: Environment is in the shut-down process.
    # - `Terminated`: Environment is not running.
    member status : (AWS::ElasticBeanstalk::EnvironmentStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # Indicates if there is an in-progress environment configuration update
    # or application version deployment that you can cancel.
    #
    # `true:` There is an update in progress.
    #
    # `false:` There are no updates currently in progress.
    member abortable_operation_in_progress : ::Bool, "AbortableOperationInProgress",
      xml_read: {name: "AbortableOperationInProgress", kind: :read_bool}

    # Describes the health status of the environment. Elastic Beanstalk
    # indicates the failure levels for a running environment:
    #
    # - `Red`: Indicates the environment is not responsive. Occurs when
    #   three or more consecutive failures occur for an environment.
    # - `Yellow`: Indicates that something is wrong. Occurs when two
    #   consecutive failures occur for an environment.
    # - `Green`: Indicates the environment is healthy and fully functional.
    # - `Grey`: Default health for a new environment. The environment is not
    #   fully launched and health checks have not started or health checks
    #   are suspended during an `UpdateEnvironment` or `RestartEnvironment`
    #   request.
    #
    # Default: `Grey`
    member health : (AWS::ElasticBeanstalk::EnvironmentHealth | ::String), "Health",
      xml_read: {name: "Health", kind: :enum}

    # Returns the health status of the application running in your
    # environment. For more information, see [Health Colors and
    # Statuses](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/health-enhanced-status.html).
    member health_status : (AWS::ElasticBeanstalk::EnvironmentHealthStatus | ::String), "HealthStatus",
      xml_read: {name: "HealthStatus", kind: :enum}

    # The description of the Amazon Web Services resources used by this
    # environment.
    member resources : AWS::ElasticBeanstalk::EnvironmentResourcesDescription, "Resources",
      xml_read: {name: "Resources", kind: :struct}

    # Describes the current tier of this environment.
    member tier : AWS::ElasticBeanstalk::EnvironmentTier, "Tier",
      xml_read: {name: "Tier", kind: :struct}

    # A list of links to other environments in the same group.
    member environment_links : ::Array(AWS::ElasticBeanstalk::EnvironmentLink), "EnvironmentLinks",
      xml_read: {name: "EnvironmentLinks", kind: :list, elem: :struct}

    # The environment's Amazon Resource Name (ARN), which can be used in
    # other API requests that require an ARN.
    member environment_arn : ::String, "EnvironmentArn",
      xml_read: {name: "EnvironmentArn", kind: :read_text}

    # **Important:**
    #
    # The operations role feature of Elastic Beanstalk is in beta release
    # and is subject to change.
    #
    # The Amazon Resource Name (ARN) of the environment's operations role.
    member operations_role : ::String, "OperationsRole",
      xml_read: {name: "OperationsRole", kind: :read_text}

    define_shape_methods
  end

  # Result message containing a list of environment descriptions.
  class EnvironmentDescriptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Returns an EnvironmentDescription list.
    member environments : ::Array(AWS::ElasticBeanstalk::EnvironmentDescription), "Environments",
      xml_read: {name: "Environments", kind: :list, elem: :struct}

    # In a paginated request, the token that you can pass in a subsequent
    # request to get the next response page.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::EnvironmentHealth, EnvironmentHealth,
    {Green, "Green", ""},
    {Yellow, "Yellow", ""},
    {Red, "Red", ""},
    {Grey, "Grey", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::EnvironmentHealthAttribute, EnvironmentHealthAttribute,
    {Status, "Status", ""},
    {Color, "Color", ""},
    {Causes, "Causes", ""},
    {ApplicationMetrics, "ApplicationMetrics", ""},
    {InstancesHealth, "InstancesHealth", ""},
    {All, "All", ""},
    {HealthStatus, "HealthStatus", ""},
    {RefreshedAt, "RefreshedAt", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::EnvironmentHealthStatus, EnvironmentHealthStatus,
    {NoData, "NoData", ""},
    {Unknown, "Unknown", ""},
    {Pending, "Pending", ""},
    {Ok, "Ok", ""},
    {Info, "Info", ""},
    {Warning, "Warning", ""},
    {Degraded, "Degraded", ""},
    {Severe, "Severe", ""},
    {Suspended, "Suspended", ""},
  )

  # The information retrieved from the Amazon EC2 instances.
  class EnvironmentInfoDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The type of information retrieved.
    member info_type : (AWS::ElasticBeanstalk::EnvironmentInfoType | ::String), "InfoType",
      xml_read: {name: "InfoType", kind: :enum}

    # The Amazon EC2 Instance ID for this information.
    member ec2_instance_id : ::String, "Ec2InstanceId",
      xml_read: {name: "Ec2InstanceId", kind: :read_text}

    # The time stamp when this information was retrieved.
    member sample_timestamp : ::Time, "SampleTimestamp",
      xml_read: {name: "SampleTimestamp", kind: :read_time}

    # The retrieved information. Currently contains a presigned Amazon S3
    # URL. The files are deleted after 15 minutes.
    #
    # Anyone in possession of this URL can access the files before they are
    # deleted. Make the URL available only to trusted parties.
    member message : ::String, "Message",
      xml_read: {name: "Message", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::EnvironmentInfoType, EnvironmentInfoType,
    {Tail, "tail", ""},
    {Bundle, "bundle", ""},
    {Analyze, "analyze", ""},
  )

  # A link to another environment, defined in the environment's manifest.
  # Links provide connection information in system properties that can be
  # used to connect to another environment in the same group. See
  # [Environment Manifest
  # (env.yaml)](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/environment-cfg-manifest.html)
  # for details.
  class EnvironmentLink
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the link.
    member link_name : ::String, "LinkName",
      xml_read: {name: "LinkName", kind: :read_text}

    # The name of the linked environment (the dependency).
    member environment_name : ::String, "EnvironmentName",
      xml_read: {name: "EnvironmentName", kind: :read_text}

    define_shape_methods
  end

  # Describes the Amazon Web Services resources in use by this environment.
  # This data is live.
  class EnvironmentResourceDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the environment.
    member environment_name : ::String, "EnvironmentName",
      xml_read: {name: "EnvironmentName", kind: :read_text}

    # The `AutoScalingGroups` used by this environment.
    member auto_scaling_groups : ::Array(AWS::ElasticBeanstalk::AutoScalingGroup), "AutoScalingGroups",
      xml_read: {name: "AutoScalingGroups", kind: :list, elem: :struct}

    # The Amazon EKS cluster that this environment runs on. This member is
    # present only for environments in the *Cluster* tier.
    member cluster : AWS::ElasticBeanstalk::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    # The Amazon EC2 instances used by this environment.
    member instances : ::Array(AWS::ElasticBeanstalk::Instance), "Instances",
      xml_read: {name: "Instances", kind: :list, elem: :struct}

    # The Auto Scaling launch configurations in use by this environment.
    member launch_configurations : ::Array(AWS::ElasticBeanstalk::LaunchConfiguration), "LaunchConfigurations",
      xml_read: {name: "LaunchConfigurations", kind: :list, elem: :struct}

    # The Amazon EC2 launch templates in use by this environment.
    member launch_templates : ::Array(AWS::ElasticBeanstalk::LaunchTemplate), "LaunchTemplates",
      xml_read: {name: "LaunchTemplates", kind: :list, elem: :struct}

    # The LoadBalancers in use by this environment.
    member load_balancers : ::Array(AWS::ElasticBeanstalk::LoadBalancer), "LoadBalancers",
      xml_read: {name: "LoadBalancers", kind: :list, elem: :struct}

    # The `AutoScaling` triggers in use by this environment.
    member triggers : ::Array(AWS::ElasticBeanstalk::Trigger), "Triggers",
      xml_read: {name: "Triggers", kind: :list, elem: :struct}

    # The queues used by this environment.
    member queues : ::Array(AWS::ElasticBeanstalk::Queue), "Queues",
      xml_read: {name: "Queues", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Result message containing a list of environment resource descriptions.
  class EnvironmentResourceDescriptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of EnvironmentResourceDescription.
    member environment_resources : AWS::ElasticBeanstalk::EnvironmentResourceDescription, "EnvironmentResources",
      xml_read: {name: "EnvironmentResources", kind: :struct}

    define_shape_methods
  end

  # Describes the Amazon Web Services resources in use by this environment.
  # This data is not live data.
  class EnvironmentResourcesDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Describes the LoadBalancer.
    member load_balancer : AWS::ElasticBeanstalk::LoadBalancerDescription, "LoadBalancer",
      xml_read: {name: "LoadBalancer", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::EnvironmentStatus, EnvironmentStatus,
    {Aborting, "Aborting", ""},
    {Launching, "Launching", ""},
    {Updating, "Updating", ""},
    {LinkingFrom, "LinkingFrom", ""},
    {LinkingTo, "LinkingTo", ""},
    {Ready, "Ready", ""},
    {Terminating, "Terminating", ""},
    {Terminated, "Terminated", ""},
  )

  # Describes the properties of an environment tier
  class EnvironmentTier
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of this environment tier.
    #
    # Valid values:
    #
    # - For *Standard-mode EC2-based web server* – `WebServer`
    # - For *Standard-mode EC2-based backend application with Amazon SQS*
    #   – `Worker`
    # - For *Cluster-mode Amazon EKS-based applications* – `Cluster`
    member name : ::String, "Name",
      query: {key: "Name", kind: :scalar},
      xml_read: {name: "Name", kind: :read_text}

    # The type of this environment tier.
    #
    # Valid values:
    #
    # - For *Web server tier* – `Standard`
    # - For *Worker tier* – `SQS/HTTP`
    # - For *Cluster tier* – `EKS`
    member type_ : ::String, "Type",
      query: {key: "Type", kind: :scalar},
      xml_read: {name: "Type", kind: :read_text}

    # The version of this environment tier. When you don't set a value to
    # it, Elastic Beanstalk uses the latest compatible worker tier version.
    #
    # **Note:**
    #
    # This member is deprecated. Any specific version that you set may
    # become out of date. We recommend leaving it unspecified.
    member version : ::String, "Version",
      query: {key: "Version", kind: :scalar},
      xml_read: {name: "Version", kind: :read_text}

    define_shape_methods
  end

  # Describes an event.
  class EventDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The date when the event occurred.
    member event_date : ::Time, "EventDate",
      xml_read: {name: "EventDate", kind: :read_time}

    # The event message.
    member message : ::String, "Message",
      xml_read: {name: "Message", kind: :read_text}

    # The application associated with the event.
    member application_name : ::String, "ApplicationName",
      xml_read: {name: "ApplicationName", kind: :read_text}

    # The release label for the application version associated with this
    # event.
    member version_label : ::String, "VersionLabel",
      xml_read: {name: "VersionLabel", kind: :read_text}

    # The name of the configuration associated with this event.
    member template_name : ::String, "TemplateName",
      xml_read: {name: "TemplateName", kind: :read_text}

    # The name of the environment associated with this event.
    member environment_name : ::String, "EnvironmentName",
      xml_read: {name: "EnvironmentName", kind: :read_text}

    # The ARN of the platform version.
    member platform_arn : ::String, "PlatformArn",
      xml_read: {name: "PlatformArn", kind: :read_text}

    # The web service request ID for the activity of this event.
    member request_id : ::String, "RequestId",
      xml_read: {name: "RequestId", kind: :read_text}

    # The severity level of this event.
    member severity : (AWS::ElasticBeanstalk::EventSeverity | ::String), "Severity",
      xml_read: {name: "Severity", kind: :enum}

    define_shape_methods
  end

  # Result message wrapping a list of event descriptions.
  class EventDescriptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of EventDescription.
    member events : ::Array(AWS::ElasticBeanstalk::EventDescription), "Events",
      xml_read: {name: "Events", kind: :list, elem: :struct}

    # If returned, this indicates that there are more results to obtain. Use
    # this token in the next DescribeEvents call to get the next batch of
    # events.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::EventSeverity, EventSeverity,
    {Trace, "TRACE", ""},
    {Debug, "DEBUG", ""},
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
    {Error, "ERROR", ""},
    {Fatal, "FATAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::FailureType, FailureType,
    {UpdateCancelled, "UpdateCancelled", ""},
    {CancellationFailed, "CancellationFailed", ""},
    {RollbackFailed, "RollbackFailed", ""},
    {RollbackSuccessful, "RollbackSuccessful", ""},
    {InternalFailure, "InternalFailure", ""},
    {InvalidEnvironmentState, "InvalidEnvironmentState", ""},
    {PermissionsError, "PermissionsError", ""},
  )

  # Settings that Elastic Beanstalk uses to build a container image from the
  # source bundle of an application version.
  class ImageBuildConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # How Elastic Beanstalk builds the container image. Elastic Beanstalk
    # rejects a `Build` that doesn't specify it.
    #
    # Valid values:
    #
    # - `docker` – Elastic Beanstalk builds the image from a Dockerfile in
    #   your source bundle. Specify the Dockerfile with
    #   `DockerfileLocation`.
    # - `buildpack` – Elastic Beanstalk builds the image with a Cloud
    #   Native Buildpacks builder. Specify the builder with `Buildpack`.
    member type_ : (AWS::ElasticBeanstalk::ImageBuildType | ::String), "Type",
      query: {key: "Type", kind: :scalar},
      xml_read: {name: "Type", kind: :enum}

    # The path to the Dockerfile within the source bundle, relative to the
    # root of the source bundle. For example, `backend/Dockerfile`.
    #
    # Elastic Beanstalk uses this member only when `Type` is `docker`. If
    # you don't specify it, Elastic Beanstalk uses the Dockerfile at the
    # root of the source bundle.
    member dockerfile_location : ::String, "DockerfileLocation",
      query: {key: "DockerfileLocation", kind: :scalar},
      xml_read: {name: "DockerfileLocation", kind: :read_text}

    # The Cloud Native Buildpacks builder image that Elastic Beanstalk uses
    # to build the container image. For example,
    # `paketobuildpacks/builder-jammy-base`.
    #
    # This member is required when `Type` is `buildpack`. Elastic Beanstalk
    # doesn't provide a default builder.
    member buildpack : ::String, "Buildpack",
      query: {key: "Buildpack", kind: :scalar},
      xml_read: {name: "Buildpack", kind: :read_text}

    # The processor architecture that Elastic Beanstalk builds the container
    # image for. The architecture must match the architecture of the
    # instances in the environment that you deploy the application version
    # to.
    #
    # Valid values:
    #
    # - `amd64` – x86-64 instances. This is the default.
    # - `arm64` – Amazon Web Services Graviton instances.
    member architecture : (AWS::ElasticBeanstalk::ArchitectureType | ::String), "Architecture",
      query: {key: "Architecture", kind: :scalar},
      xml_read: {name: "Architecture", kind: :enum}

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that CodeBuild assumes to run the build in your Amazon Web
    # Services account. Elastic Beanstalk rejects a `Build` that doesn't
    # specify this role.
    member code_build_service_role : ::String, "CodeBuildServiceRole",
      query: {key: "CodeBuildServiceRole", kind: :scalar},
      xml_read: {name: "CodeBuildServiceRole", kind: :read_text}

    # The size of the compute resources that run the build. If you don't
    # specify it, Elastic Beanstalk uses `BUILD_GENERAL1_MEDIUM`.
    #
    # Valid values:
    #
    # - `BUILD_GENERAL1_SMALL` – Use up to 3 GB memory and 2 vCPUs for
    #   builds.
    # - `BUILD_GENERAL1_MEDIUM` – Use up to 7 GB memory and 4 vCPUs for
    #   builds.
    # - `BUILD_GENERAL1_LARGE` – Use up to 15 GB memory and 8 vCPUs for
    #   builds.
    member compute_type : (AWS::ElasticBeanstalk::ComputeType | ::String), "ComputeType",
      query: {key: "ComputeType", kind: :scalar},
      xml_read: {name: "ComputeType", kind: :enum}

    # How long, in minutes from 5 to 480 (8 hours), Elastic Beanstalk waits
    # before stopping a build that hasn't completed. The default is 60
    # minutes.
    member timeout_in_minutes : ::Int32, "TimeoutInMinutes",
      query: {key: "TimeoutInMinutes", kind: :scalar},
      xml_read: {name: "TimeoutInMinutes", kind: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::ImageBuildType, ImageBuildType,
    {Docker, "docker", ""},
    {Buildpack, "buildpack", ""},
  )

  # The source of the container image for an application version: an image
  # that you built and pushed to a container registry yourself, or settings
  # for Elastic Beanstalk to build one from your source bundle.
  class ImageConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The location of a container image that you built and pushed to a
    # container registry yourself. Elastic Beanstalk deploys the image
    # without a build step.
    #
    # If you specify `Source`, don't specify `Build` or the request's
    # `SourceBundle` parameter.
    member source : AWS::ElasticBeanstalk::ImageSource, "Source",
      query: {key: "Source", kind: :nested}

    # Settings that Elastic Beanstalk uses to build a container image from
    # the source bundle of the application version.
    #
    # If you specify `Build`, also specify the request's `SourceBundle`
    # parameter, and don't specify `Source`.
    #
    # To build the image when you create the application version instead of
    # on first deployment, also set `Process` to `true`.
    member build : AWS::ElasticBeanstalk::ImageBuildConfiguration, "Build",
      query: {key: "Build", kind: :nested}

    define_shape_methods
  end

  # The location of a container image.
  class ImageSource
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The URI of the container image, including the registry, the
    # repository, and the image tag or digest. For example,
    # `111122223333.dkr.ecr.us-east-1.amazonaws.com/my-repository:latest`.
    member uri : ::String, "Uri",
      query: {key: "Uri", kind: :scalar},
      xml_read: {name: "Uri", kind: :read_text}

    define_shape_methods
  end

  # The description of an Amazon EC2 instance.
  class Instance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the Amazon EC2 instance.
    member id : ::String, "Id",
      xml_read: {name: "Id", kind: :read_text}

    define_shape_methods
  end

  # Represents summary information about the health of an instance. For more
  # information, see [Health Colors and
  # Statuses](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/health-enhanced-status.html).
  class InstanceHealthSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Grey.** Elastic Beanstalk and the health agent are reporting no data
    # on an instance.
    member no_data : ::Int32, "NoData",
      xml_read: {name: "NoData", kind: :read_i32}

    # **Grey.** Elastic Beanstalk and the health agent are reporting an
    # insufficient amount of data on an instance.
    member unknown : ::Int32, "Unknown",
      xml_read: {name: "Unknown", kind: :read_i32}

    # **Grey.** An operation is in progress on an instance within the
    # command timeout.
    member pending : ::Int32, "Pending",
      xml_read: {name: "Pending", kind: :read_i32}

    # **Green.** An instance is passing health checks and the health agent
    # is not reporting any problems.
    member ok : ::Int32, "Ok",
      xml_read: {name: "Ok", kind: :read_i32}

    # **Green.** An operation is in progress on an instance.
    member info : ::Int32, "Info",
      xml_read: {name: "Info", kind: :read_i32}

    # **Yellow.** The health agent is reporting a moderate number of request
    # failures or other issues for an instance or environment.
    member warning : ::Int32, "Warning",
      xml_read: {name: "Warning", kind: :read_i32}

    # **Red.** The health agent is reporting a high number of request
    # failures or other issues for an instance or environment.
    member degraded : ::Int32, "Degraded",
      xml_read: {name: "Degraded", kind: :read_i32}

    # **Red.** The health agent is reporting a very high number of request
    # failures or other issues for an instance or environment.
    member severe : ::Int32, "Severe",
      xml_read: {name: "Severe", kind: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::InstancesHealthAttribute, InstancesHealthAttribute,
    {HealthStatus, "HealthStatus", ""},
    {Color, "Color", ""},
    {Causes, "Causes", ""},
    {ApplicationMetrics, "ApplicationMetrics", ""},
    {RefreshedAt, "RefreshedAt", ""},
    {LaunchedAt, "LaunchedAt", ""},
    {System, "System", ""},
    {Deployment, "Deployment", ""},
    {AvailabilityZone, "AvailabilityZone", ""},
    {InstanceType, "InstanceType", ""},
    {All, "All", ""},
  )

  # The specified account does not have sufficient privileges for one or
  # more Amazon Web Services services.
  class InsufficientPrivilegesException < ServiceError
    query_error
  end

  # One or more input parameters is not valid. Please correct the input
  # parameters and try the operation again.
  class InvalidRequestException < ServiceError
    query_error
  end

  # Represents the average latency for the slowest X percent of requests
  # over the last 10 seconds.
  class Latency
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The average latency for the slowest 0.1 percent of requests over the
    # last 10 seconds.
    member p999 : ::Float64, "P999",
      xml_read: {name: "P999", kind: :read_f64}

    # The average latency for the slowest 1 percent of requests over the
    # last 10 seconds.
    member p99 : ::Float64, "P99",
      xml_read: {name: "P99", kind: :read_f64}

    # The average latency for the slowest 5 percent of requests over the
    # last 10 seconds.
    member p95 : ::Float64, "P95",
      xml_read: {name: "P95", kind: :read_f64}

    # The average latency for the slowest 10 percent of requests over the
    # last 10 seconds.
    member p90 : ::Float64, "P90",
      xml_read: {name: "P90", kind: :read_f64}

    # The average latency for the slowest 15 percent of requests over the
    # last 10 seconds.
    member p85 : ::Float64, "P85",
      xml_read: {name: "P85", kind: :read_f64}

    # The average latency for the slowest 25 percent of requests over the
    # last 10 seconds.
    member p75 : ::Float64, "P75",
      xml_read: {name: "P75", kind: :read_f64}

    # The average latency for the slowest 50 percent of requests over the
    # last 10 seconds.
    member p50 : ::Float64, "P50",
      xml_read: {name: "P50", kind: :read_f64}

    # The average latency for the slowest 90 percent of requests over the
    # last 10 seconds.
    member p10 : ::Float64, "P10",
      xml_read: {name: "P10", kind: :read_f64}

    define_shape_methods
  end

  # Describes an Auto Scaling launch configuration.
  class LaunchConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the launch configuration.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  # Describes an Amazon EC2 launch template.
  class LaunchTemplate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the launch template.
    member id : ::String, "Id",
      xml_read: {name: "Id", kind: :read_text}

    define_shape_methods
  end

  # A list of available Elastic Beanstalk solution stacks.
  class ListAvailableSolutionStacksResultMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of available solution stacks.
    member solution_stacks : ::Array(::String), "SolutionStacks",
      xml_read: {name: "SolutionStacks", kind: :list, elem: :read_text}

    # A list of available solution stacks and their
    # SolutionStackDescription.
    member solution_stack_details : ::Array(AWS::ElasticBeanstalk::SolutionStackDescription), "SolutionStackDetails",
      xml_read: {name: "SolutionStackDetails", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ListPlatformBranchesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Criteria for restricting the resulting list of platform branches. The
    # filter is evaluated as a logical conjunction (AND) of the separate
    # `SearchFilter` terms.
    #
    # The following list shows valid attribute values for each of the
    # `SearchFilter` terms. Most operators take a single value. The `in` and
    # `not_in` operators can take multiple values.
    #
    # - `Attribute = BranchName`: `Operator`: `=` | `!=` | `begins_with` |
    #   `ends_with` | `contains` | `in` | `not_in`
    #
    # `Attribute = LifecycleState`:
    #
    # - `Operator`: `=` | `!=` | `in` | `not_in`
    # - `Values`: `beta` | `supported` | `deprecated` | `retired`
    #
    # `Attribute = PlatformName`:
    #
    # - `Operator`: `=` | `!=` | `begins_with` | `ends_with` | `contains` |
    #   `in` | `not_in`
    #
    # `Attribute = TierType`:
    #
    # - `Operator`: `=` | `!=`
    # - `Values`: `WebServer/Standard` | `Worker/SQS/HTTP`
    #
    # Array size: limited to 10 `SearchFilter` objects.
    #
    # Within each `SearchFilter` item, the `Values` array is limited to 10
    # items.
    member filters : ::Array(AWS::ElasticBeanstalk::SearchFilter), "Filters",
      query: {key: "Filters", kind: :list}

    # The maximum number of platform branch values returned in one call.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # For a paginated request. Specify a token from a previous response page
    # to retrieve the next response page. All other parameter values must be
    # identical to the ones specified in the initial request.
    #
    # If no `NextToken` is specified, the first page is retrieved.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  class ListPlatformBranchesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Summary information about the platform branches.
    member platform_branch_summary_list : ::Array(AWS::ElasticBeanstalk::PlatformBranchSummary), "PlatformBranchSummaryList",
      xml_read: {name: "PlatformBranchSummaryList", kind: :list, elem: :struct}

    # In a paginated request, if this value isn't `null`, it's the token
    # that you can pass in a subsequent request to get the next response
    # page.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListPlatformVersionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Criteria for restricting the resulting list of platform versions. The
    # filter is interpreted as a logical conjunction (AND) of the separate
    # `PlatformFilter` terms.
    member filters : ::Array(AWS::ElasticBeanstalk::PlatformFilter), "Filters",
      query: {key: "Filters", kind: :list}

    # The maximum number of platform version values returned in one call.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # For a paginated request. Specify a token from a previous response page
    # to retrieve the next response page. All other parameter values must be
    # identical to the ones specified in the initial request.
    #
    # If no `NextToken` is specified, the first page is retrieved.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  class ListPlatformVersionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Summary information about the platform versions.
    member platform_summary_list : ::Array(AWS::ElasticBeanstalk::PlatformSummary), "PlatformSummaryList",
      xml_read: {name: "PlatformSummaryList", kind: :list, elem: :struct}

    # In a paginated request, if this value isn't `null`, it's the token
    # that you can pass in a subsequent request to get the next response
    # page.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListTagsForResourceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resouce for which a tag list is
    # requested.
    #
    # Must be the ARN of an Elastic Beanstalk resource.
    member resource_arn : ::String, "ResourceArn", required: true,
      query: {key: "ResourceArn", kind: :scalar}

    define_shape_methods
  end

  # Describes the properties of a Listener for the LoadBalancer.
  class Listener
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The protocol that is used by the Listener.
    member protocol : ::String, "Protocol",
      xml_read: {name: "Protocol", kind: :read_text}

    # The port that is used by the Listener.
    member port : ::Int32, "Port", default: 0,
      xml_read: {name: "Port", kind: :read_i32}

    define_shape_methods
  end

  # Describes a LoadBalancer.
  class LoadBalancer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the LoadBalancer.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  # Describes the details of a LoadBalancer.
  class LoadBalancerDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the LoadBalancer.
    member load_balancer_name : ::String, "LoadBalancerName",
      xml_read: {name: "LoadBalancerName", kind: :read_text}

    # The domain name of the LoadBalancer.
    member domain : ::String, "Domain",
      xml_read: {name: "Domain", kind: :read_text}

    # A list of Listeners used by the LoadBalancer.
    member listeners : ::Array(AWS::ElasticBeanstalk::Listener), "Listeners",
      xml_read: {name: "Listeners", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The record of an upcoming or in-progress managed action.
  class ManagedAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique identifier for the managed action.
    member action_id : ::String, "ActionId",
      xml_read: {name: "ActionId", kind: :read_text}

    # A description of the managed action.
    member action_description : ::String, "ActionDescription",
      xml_read: {name: "ActionDescription", kind: :read_text}

    # The type of managed action.
    member action_type : (AWS::ElasticBeanstalk::ActionType | ::String), "ActionType",
      xml_read: {name: "ActionType", kind: :enum}

    # The status of the managed action. If the action is `Scheduled`, you
    # can apply it immediately with ApplyEnvironmentManagedAction.
    member status : (AWS::ElasticBeanstalk::ActionStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The start time of the maintenance window in which the managed action
    # will execute.
    member window_start_time : ::Time, "WindowStartTime",
      xml_read: {name: "WindowStartTime", kind: :read_time}

    define_shape_methods
  end

  # The record of a completed or failed managed action.
  class ManagedActionHistoryItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique identifier for the managed action.
    member action_id : ::String, "ActionId",
      xml_read: {name: "ActionId", kind: :read_text}

    # The type of the managed action.
    member action_type : (AWS::ElasticBeanstalk::ActionType | ::String), "ActionType",
      xml_read: {name: "ActionType", kind: :enum}

    # A description of the managed action.
    member action_description : ::String, "ActionDescription",
      xml_read: {name: "ActionDescription", kind: :read_text}

    # If the action failed, the type of failure.
    member failure_type : (AWS::ElasticBeanstalk::FailureType | ::String), "FailureType",
      xml_read: {name: "FailureType", kind: :enum}

    # The status of the action.
    member status : (AWS::ElasticBeanstalk::ActionHistoryStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # If the action failed, a description of the failure.
    member failure_description : ::String, "FailureDescription",
      xml_read: {name: "FailureDescription", kind: :read_text}

    # The date and time that the action started executing.
    member executed_time : ::Time, "ExecutedTime",
      xml_read: {name: "ExecutedTime", kind: :read_time}

    # The date and time that the action finished executing.
    member finished_time : ::Time, "FinishedTime",
      xml_read: {name: "FinishedTime", kind: :read_time}

    define_shape_methods
  end

  # Cannot modify the managed action in its current state.
  class ManagedActionInvalidStateException < ServiceError
    query_error
  end

  # A lifecycle rule that deletes application versions after the specified
  # number of days.
  class MaxAgeRule
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Specify `true` to apply the rule, or `false` to disable it.
    member enabled : ::Bool, "Enabled", required: true,
      query: {key: "Enabled", kind: :scalar},
      xml_read: {name: "Enabled", kind: :read_bool}

    # Specify the number of days to retain an application versions.
    member max_age_in_days : ::Int32, "MaxAgeInDays",
      query: {key: "MaxAgeInDays", kind: :scalar},
      xml_read: {name: "MaxAgeInDays", kind: :read_i32}

    # Set to `true` to delete a version's source bundle from Amazon S3 when
    # Elastic Beanstalk deletes the application version.
    member delete_source_from_s3 : ::Bool, "DeleteSourceFromS3",
      query: {key: "DeleteSourceFromS3", kind: :scalar},
      xml_read: {name: "DeleteSourceFromS3", kind: :read_bool}

    define_shape_methods
  end

  # A lifecycle rule that deletes the oldest application version when the
  # maximum count is exceeded.
  class MaxCountRule
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Specify `true` to apply the rule, or `false` to disable it.
    member enabled : ::Bool, "Enabled", required: true,
      query: {key: "Enabled", kind: :scalar},
      xml_read: {name: "Enabled", kind: :read_bool}

    # Specify the maximum number of application versions to retain.
    member max_count : ::Int32, "MaxCount",
      query: {key: "MaxCount", kind: :scalar},
      xml_read: {name: "MaxCount", kind: :read_i32}

    # Set to `true` to delete a version's source bundle from Amazon S3 when
    # Elastic Beanstalk deletes the application version.
    member delete_source_from_s3 : ::Bool, "DeleteSourceFromS3",
      query: {key: "DeleteSourceFromS3", kind: :scalar},
      xml_read: {name: "DeleteSourceFromS3", kind: :read_bool}

    define_shape_methods
  end

  # Unable to perform the specified operation because another operation that
  # effects an element in this activity is already in progress.
  class OperationInProgressException < ServiceError
    query_error
  end

  # A regular expression representing a restriction on a string
  # configuration option value.
  class OptionRestrictionRegex
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The regular expression pattern that a string configuration option
    # value with this restriction must match.
    member pattern : ::String, "Pattern",
      xml_read: {name: "Pattern", kind: :read_text}

    # A unique name representing this regular expression.
    member label : ::String, "Label",
      xml_read: {name: "Label", kind: :read_text}

    define_shape_methods
  end

  # A specification identifying an individual configuration option.
  class OptionSpecification
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A unique resource name for a time-based scaling configuration option.
    member resource_name : ::String, "ResourceName",
      query: {key: "ResourceName", kind: :scalar}

    # A unique namespace identifying the option's associated Amazon Web
    # Services resource.
    member namespace : ::String, "Namespace",
      query: {key: "Namespace", kind: :scalar}

    # The name of the configuration option.
    member option_name : ::String, "OptionName",
      query: {key: "OptionName", kind: :scalar}

    define_shape_methods
  end

  # Summary information about a platform branch.
  class PlatformBranchSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the platform to which this platform branch belongs.
    member platform_name : ::String, "PlatformName",
      xml_read: {name: "PlatformName", kind: :read_text}

    # The name of the platform branch.
    member branch_name : ::String, "BranchName",
      xml_read: {name: "BranchName", kind: :read_text}

    # The support life cycle state of the platform branch.
    #
    # Possible values: `beta` | `supported` | `deprecated` | `retired`
    member lifecycle_state : ::String, "LifecycleState",
      xml_read: {name: "LifecycleState", kind: :read_text}

    # An ordinal number that designates the order in which platform branches
    # have been added to a platform. This can be helpful, for example, if
    # your code calls the `ListPlatformBranches` action and then displays a
    # list of platform branches.
    #
    # A larger `BranchOrder` value designates a newer platform branch within
    # the platform.
    member branch_order : ::Int32, "BranchOrder", default: 0,
      xml_read: {name: "BranchOrder", kind: :read_i32}

    # The environment tiers that platform versions in this branch support.
    #
    # Possible values: `WebServer/Standard` | `Worker/SQS/HTTP`
    member supported_tier_list : ::Array(::String), "SupportedTierList",
      xml_read: {name: "SupportedTierList", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Detailed information about a platform version.
  class PlatformDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ARN of the platform version.
    member platform_arn : ::String, "PlatformArn",
      xml_read: {name: "PlatformArn", kind: :read_text}

    # The Amazon Web Services account ID of the person who created the
    # platform version.
    member platform_owner : ::String, "PlatformOwner",
      xml_read: {name: "PlatformOwner", kind: :read_text}

    # The name of the platform version.
    member platform_name : ::String, "PlatformName",
      xml_read: {name: "PlatformName", kind: :read_text}

    # The version of the platform version.
    member platform_version : ::String, "PlatformVersion",
      xml_read: {name: "PlatformVersion", kind: :read_text}

    # The name of the solution stack used by the platform version.
    member solution_stack_name : ::String, "SolutionStackName",
      xml_read: {name: "SolutionStackName", kind: :read_text}

    # The status of the platform version.
    member platform_status : (AWS::ElasticBeanstalk::PlatformStatus | ::String), "PlatformStatus",
      xml_read: {name: "PlatformStatus", kind: :enum}

    # The date when the platform version was created.
    member date_created : ::Time, "DateCreated",
      xml_read: {name: "DateCreated", kind: :read_time}

    # The date when the platform version was last updated.
    member date_updated : ::Time, "DateUpdated",
      xml_read: {name: "DateUpdated", kind: :read_time}

    # The category of the platform version.
    member platform_category : ::String, "PlatformCategory",
      xml_read: {name: "PlatformCategory", kind: :read_text}

    # The description of the platform version.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # Information about the maintainer of the platform version.
    member maintainer : ::String, "Maintainer",
      xml_read: {name: "Maintainer", kind: :read_text}

    # The operating system used by the platform version.
    member operating_system_name : ::String, "OperatingSystemName",
      xml_read: {name: "OperatingSystemName", kind: :read_text}

    # The version of the operating system used by the platform version.
    member operating_system_version : ::String, "OperatingSystemVersion",
      xml_read: {name: "OperatingSystemVersion", kind: :read_text}

    # The programming languages supported by the platform version.
    member programming_languages : ::Array(AWS::ElasticBeanstalk::PlatformProgrammingLanguage), "ProgrammingLanguages",
      xml_read: {name: "ProgrammingLanguages", kind: :list, elem: :struct}

    # The frameworks supported by the platform version.
    member frameworks : ::Array(AWS::ElasticBeanstalk::PlatformFramework), "Frameworks",
      xml_read: {name: "Frameworks", kind: :list, elem: :struct}

    # The AMIs of the platform version, by virtualization type. For Elastic
    # Beanstalk managed platforms, these are the default `x86_64` AMIs; for
    # custom platforms, the `hvm` entry is the AMI built for the platform
    # version. To find a managed platform's default AMIs for every supported
    # processor architecture, including `arm64`, use `DefaultAmiList`.
    member custom_ami_list : ::Array(AWS::ElasticBeanstalk::CustomAmi), "CustomAmiList",
      xml_read: {name: "CustomAmiList", kind: :list, elem: :struct}

    # The AMIs that Elastic Beanstalk uses by default for the platform
    # version, one for each supported processor architecture. When an
    # environment doesn't specify a custom AMI, Elastic Beanstalk chooses
    # the default AMI that matches the environment's architecture.
    #
    # This list isn't returned for custom platforms.
    member default_ami_list : ::Array(AWS::ElasticBeanstalk::DefaultAmi), "DefaultAmiList",
      xml_read: {name: "DefaultAmiList", kind: :list, elem: :struct}

    # The tiers supported by the platform version.
    member supported_tier_list : ::Array(::String), "SupportedTierList",
      xml_read: {name: "SupportedTierList", kind: :list, elem: :read_text}

    # The additions supported by the platform version.
    member supported_addon_list : ::Array(::String), "SupportedAddonList",
      xml_read: {name: "SupportedAddonList", kind: :list, elem: :read_text}

    # The state of the platform version in its lifecycle.
    #
    # Possible values: `Recommended` | `null`
    #
    # If a null value is returned, the platform version isn't the
    # recommended one for its branch. Each platform branch has a single
    # recommended platform version, typically the most recent one.
    member platform_lifecycle_state : ::String, "PlatformLifecycleState",
      xml_read: {name: "PlatformLifecycleState", kind: :read_text}

    # The platform branch to which the platform version belongs.
    member platform_branch_name : ::String, "PlatformBranchName",
      xml_read: {name: "PlatformBranchName", kind: :read_text}

    # The state of the platform version's branch in its lifecycle.
    #
    # Possible values: `Beta` | `Supported` | `Deprecated` | `Retired`
    member platform_branch_lifecycle_state : ::String, "PlatformBranchLifecycleState",
      xml_read: {name: "PlatformBranchLifecycleState", kind: :read_text}

    define_shape_methods
  end

  # Describes criteria to restrict the results when listing platform
  # versions.
  #
  # The filter is evaluated as follows: `Type Operator Values[1]`
  class PlatformFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The platform version attribute to which the filter values are applied.
    #
    # Valid values: `PlatformName` | `PlatformVersion` | `PlatformStatus` |
    # `PlatformBranchName` | `PlatformLifecycleState` | `PlatformOwner` |
    # `SupportedTier` | `SupportedAddon` | `ProgrammingLanguageName` |
    # `OperatingSystemName`
    member type_ : ::String, "Type",
      query: {key: "Type", kind: :scalar}

    # The operator to apply to the `Type` with each of the `Values`.
    #
    # Valid values: `=` | `!=` | `` | `>=` | `contains` | `begins_with` |
    # `ends_with`
    member operator : ::String, "Operator",
      query: {key: "Operator", kind: :scalar}

    # The list of values applied to the filtering platform version
    # attribute. Only one value is supported for all current operators.
    #
    # The following list shows valid filter values for some filter
    # attributes.
    #
    # - `PlatformStatus`: `Creating` | `Failed` | `Ready` | `Deleting` |
    #   `Deleted`
    # - `PlatformLifecycleState`: `recommended`
    # - `SupportedTier`: `WebServer/Standard` | `Worker/SQS/HTTP`
    # - `SupportedAddon`: `Log/S3` | `Monitoring/Healthd` |
    #   `WorkerDaemon/SQSD`
    member values : ::Array(::String), "Values",
      query: {key: "Values", kind: :list}

    define_shape_methods
  end

  # A framework supported by the platform.
  class PlatformFramework
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the framework.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The version of the framework.
    member version : ::String, "Version",
      xml_read: {name: "Version", kind: :read_text}

    define_shape_methods
  end

  # A programming language supported by the platform.
  class PlatformProgrammingLanguage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the programming language.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The version of the programming language.
    member version : ::String, "Version",
      xml_read: {name: "Version", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::PlatformStatus, PlatformStatus,
    {Creating, "Creating", ""},
    {Failed, "Failed", ""},
    {Ready, "Ready", ""},
    {Deleting, "Deleting", ""},
    {Deleted, "Deleted", ""},
  )

  # Summary information about a platform version.
  class PlatformSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ARN of the platform version.
    member platform_arn : ::String, "PlatformArn",
      xml_read: {name: "PlatformArn", kind: :read_text}

    # The Amazon Web Services account ID of the person who created the
    # platform version.
    member platform_owner : ::String, "PlatformOwner",
      xml_read: {name: "PlatformOwner", kind: :read_text}

    # The status of the platform version. You can create an environment from
    # the platform version once it is ready.
    member platform_status : (AWS::ElasticBeanstalk::PlatformStatus | ::String), "PlatformStatus",
      xml_read: {name: "PlatformStatus", kind: :enum}

    # The category of platform version.
    member platform_category : ::String, "PlatformCategory",
      xml_read: {name: "PlatformCategory", kind: :read_text}

    # The operating system used by the platform version.
    member operating_system_name : ::String, "OperatingSystemName",
      xml_read: {name: "OperatingSystemName", kind: :read_text}

    # The version of the operating system used by the platform version.
    member operating_system_version : ::String, "OperatingSystemVersion",
      xml_read: {name: "OperatingSystemVersion", kind: :read_text}

    # The tiers in which the platform version runs.
    member supported_tier_list : ::Array(::String), "SupportedTierList",
      xml_read: {name: "SupportedTierList", kind: :list, elem: :read_text}

    # The additions associated with the platform version.
    member supported_addon_list : ::Array(::String), "SupportedAddonList",
      xml_read: {name: "SupportedAddonList", kind: :list, elem: :read_text}

    # The state of the platform version in its lifecycle.
    #
    # Possible values: `recommended` | empty
    #
    # If an empty value is returned, the platform version is supported but
    # isn't the recommended one for its branch.
    member platform_lifecycle_state : ::String, "PlatformLifecycleState",
      xml_read: {name: "PlatformLifecycleState", kind: :read_text}

    # The version string of the platform version.
    member platform_version : ::String, "PlatformVersion",
      xml_read: {name: "PlatformVersion", kind: :read_text}

    # The platform branch to which the platform version belongs.
    member platform_branch_name : ::String, "PlatformBranchName",
      xml_read: {name: "PlatformBranchName", kind: :read_text}

    # The state of the platform version's branch in its lifecycle.
    #
    # Possible values: `beta` | `supported` | `deprecated` | `retired`
    member platform_branch_lifecycle_state : ::String, "PlatformBranchLifecycleState",
      xml_read: {name: "PlatformBranchLifecycleState", kind: :read_text}

    define_shape_methods
  end

  # You cannot delete the platform version because there are still
  # environments running on it.
  class PlatformVersionStillReferencedException < ServiceError
    query_error
  end

  # Describes a queue.
  class Queue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the queue.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The URL of the queue.
    member url : ::String, "URL",
      xml_read: {name: "URL", kind: :read_text}

    define_shape_methods
  end

  class RebuildEnvironmentMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the environment to rebuild.
    #
    # Condition: You must specify either this or an EnvironmentName, or
    # both. If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # The name of the environment to rebuild.
    #
    # Condition: You must specify either this or an EnvironmentId, or both.
    # If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    define_shape_methods
  end

  # Request to retrieve logs from an environment and store them in your
  # Elastic Beanstalk storage bucket.
  class RequestEnvironmentInfoMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the environment of the requested data.
    #
    # If no such environment is found, `RequestEnvironmentInfo` returns an
    # `InvalidParameterValue` error.
    #
    # Condition: You must specify either this or an EnvironmentName, or
    # both. If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # The name of the environment of the requested data.
    #
    # If no such environment is found, `RequestEnvironmentInfo` returns an
    # `InvalidParameterValue` error.
    #
    # Condition: You must specify either this or an EnvironmentId, or both.
    # If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # **Required.**
    # The type of information to request.
    member info_type : (AWS::ElasticBeanstalk::EnvironmentInfoType | ::String), "InfoType", required: true,
      query: {key: "InfoType", kind: :scalar}

    define_shape_methods
  end

  # A resource doesn't exist for the specified Amazon Resource Name (ARN).
  class ResourceNotFoundException < ServiceError
    query_error
  end

  # The Elastic Beanstalk quota information for a single resource type in an
  # Amazon Web Services account. It reflects the resource's limits for this
  # account.
  class ResourceQuota
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The maximum number of instances of this Elastic Beanstalk resource
    # type that an Amazon Web Services account can use.
    member maximum : ::Int32, "Maximum",
      xml_read: {name: "Maximum", kind: :read_i32}

    define_shape_methods
  end

  # A set of per-resource Elastic Beanstalk quotas associated with an Amazon
  # Web Services account. They reflect Elastic Beanstalk resource limits for
  # this account.
  class ResourceQuotas
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The quota for applications in the Amazon Web Services account.
    member application_quota : AWS::ElasticBeanstalk::ResourceQuota, "ApplicationQuota",
      xml_read: {name: "ApplicationQuota", kind: :struct}

    # The quota for application versions in the Amazon Web Services account.
    member application_version_quota : AWS::ElasticBeanstalk::ResourceQuota, "ApplicationVersionQuota",
      xml_read: {name: "ApplicationVersionQuota", kind: :struct}

    # The quota for environments in the Amazon Web Services account.
    member environment_quota : AWS::ElasticBeanstalk::ResourceQuota, "EnvironmentQuota",
      xml_read: {name: "EnvironmentQuota", kind: :struct}

    # The quota for configuration templates in the Amazon Web Services
    # account.
    member configuration_template_quota : AWS::ElasticBeanstalk::ResourceQuota, "ConfigurationTemplateQuota",
      xml_read: {name: "ConfigurationTemplateQuota", kind: :struct}

    # The quota for custom platforms in the Amazon Web Services account.
    member custom_platform_quota : AWS::ElasticBeanstalk::ResourceQuota, "CustomPlatformQuota",
      xml_read: {name: "CustomPlatformQuota", kind: :struct}

    define_shape_methods
  end

  class ResourceTagsDescriptionMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the resource for which a tag list
    # was requested.
    member resource_arn : ::String, "ResourceArn",
      xml_read: {name: "ResourceArn", kind: :read_text}

    # A list of tag key-value pairs.
    member resource_tags : ::Array(AWS::ElasticBeanstalk::Tag), "ResourceTags",
      xml_read: {name: "ResourceTags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The type of the specified Amazon Resource Name (ARN) isn't supported for
  # this operation.
  class ResourceTypeNotSupportedException < ServiceError
    query_error
  end

  class RestartAppServerMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the environment to restart the server for.
    #
    # Condition: You must specify either this or an EnvironmentName, or
    # both. If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # The name of the environment to restart the server for.
    #
    # Condition: You must specify either this or an EnvironmentId, or both.
    # If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    define_shape_methods
  end

  # Request to download logs retrieved with RequestEnvironmentInfo.
  class RetrieveEnvironmentInfoMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the data's environment.
    #
    # If no such environment is found, returns an `InvalidParameterValue`
    # error.
    #
    # Condition: You must specify either this or an EnvironmentName, or
    # both. If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # The name of the data's environment.
    #
    # If no such environment is found, returns an `InvalidParameterValue`
    # error.
    #
    # Condition: You must specify either this or an EnvironmentId, or both.
    # If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # **Required.**
    # The type of information to retrieve.
    member info_type : (AWS::ElasticBeanstalk::EnvironmentInfoType | ::String), "InfoType", required: true,
      query: {key: "InfoType", kind: :scalar}

    define_shape_methods
  end

  # Result message containing a description of the requested environment
  # info.
  class RetrieveEnvironmentInfoResultMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The EnvironmentInfoDescription of the environment.
    member environment_info : ::Array(AWS::ElasticBeanstalk::EnvironmentInfoDescription), "EnvironmentInfo",
      xml_read: {name: "EnvironmentInfo", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The bucket and key of an item stored in Amazon S3.
  class S3Location
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon S3 bucket where the data is located.
    member s3_bucket : ::String, "S3Bucket",
      query: {key: "S3Bucket", kind: :scalar},
      xml_read: {name: "S3Bucket", kind: :read_text}

    # The Amazon S3 key where the data is located.
    member s3_key : ::String, "S3Key",
      query: {key: "S3Key", kind: :scalar},
      xml_read: {name: "S3Key", kind: :read_text}

    define_shape_methods
  end

  # The specified S3 bucket does not belong to the S3 region in which the
  # service is running. The following regions are supported:
  #
  # - IAD/us-east-1
  # - PDX/us-west-2
  # - DUB/eu-west-1
  class S3LocationNotInServiceRegionException < ServiceError
    query_error
  end

  # The specified account does not have a subscription to Amazon S3.
  class S3SubscriptionRequiredException < ServiceError
    query_error
  end

  # Describes criteria to restrict a list of results.
  #
  # For operators that apply a single value to the attribute, the filter is
  # evaluated as follows: `Attribute Operator Values[1]`
  #
  # Some operators, e.g. `in`, can apply multiple values. In this case, the
  # filter is evaluated as a logical union (OR) of applications of the
  # operator to the attribute with each one of the values: `(Attribute
  # Operator Values[1]) OR (Attribute Operator Values[2]) OR ...`
  #
  # The valid values for attributes of `SearchFilter` depend on the API
  # action. For valid values, see the reference page for the API action
  # you're calling that takes a `SearchFilter` parameter.
  class SearchFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The result attribute to which the filter values are applied. Valid
    # values vary by API action.
    member attribute : ::String, "Attribute",
      query: {key: "Attribute", kind: :scalar}

    # The operator to apply to the `Attribute` with each of the `Values`.
    # Valid values vary by `Attribute`.
    member operator : ::String, "Operator",
      query: {key: "Operator", kind: :scalar}

    # The list of values applied to the `Attribute` and `Operator`
    # attributes. Number of values and valid values vary by `Attribute`.
    member values : ::Array(::String), "Values",
      query: {key: "Values", kind: :list}

    define_shape_methods
  end

  # Detailed health information about an Amazon EC2 instance in your Elastic
  # Beanstalk environment.
  class SingleInstanceHealth
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the Amazon EC2 instance.
    member instance_id : ::String, "InstanceId",
      xml_read: {name: "InstanceId", kind: :read_text}

    # Returns the health status of the specified instance. For more
    # information, see [Health Colors and
    # Statuses](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/health-enhanced-status.html).
    member health_status : ::String, "HealthStatus",
      xml_read: {name: "HealthStatus", kind: :read_text}

    # Represents the color indicator that gives you information about the
    # health of the EC2 instance. For more information, see [Health Colors
    # and
    # Statuses](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/health-enhanced-status.html).
    member color : ::String, "Color",
      xml_read: {name: "Color", kind: :read_text}

    # Represents the causes, which provide more information about the
    # current health status.
    member causes : ::Array(::String), "Causes",
      xml_read: {name: "Causes", kind: :list, elem: :read_text}

    # The time at which the EC2 instance was launched.
    member launched_at : ::Time, "LaunchedAt",
      xml_read: {name: "LaunchedAt", kind: :read_time}

    # Request metrics from your application.
    member application_metrics : AWS::ElasticBeanstalk::ApplicationMetrics, "ApplicationMetrics",
      xml_read: {name: "ApplicationMetrics", kind: :struct}

    # Operating system metrics from the instance.
    member system : AWS::ElasticBeanstalk::SystemStatus, "System",
      xml_read: {name: "System", kind: :struct}

    # Information about the most recent deployment to an instance.
    member deployment : AWS::ElasticBeanstalk::Deployment, "Deployment",
      xml_read: {name: "Deployment", kind: :struct}

    # The availability zone in which the instance runs.
    member availability_zone : ::String, "AvailabilityZone",
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # The instance's type.
    member instance_type : ::String, "InstanceType",
      xml_read: {name: "InstanceType", kind: :read_text}

    define_shape_methods
  end

  # Describes the solution stack.
  class SolutionStackDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the solution stack.
    member solution_stack_name : ::String, "SolutionStackName",
      xml_read: {name: "SolutionStackName", kind: :read_text}

    # The permitted file types allowed for a solution stack.
    member permitted_file_types : ::Array(::String), "PermittedFileTypes",
      xml_read: {name: "PermittedFileTypes", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Location of the source code for an application version.
  class SourceBuildInformation
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The type of repository.
    #
    # - `Git`
    # - `Zip`
    member source_type : (AWS::ElasticBeanstalk::SourceType | ::String), "SourceType", required: true,
      query: {key: "SourceType", kind: :scalar},
      xml_read: {name: "SourceType", kind: :enum}

    # **Required.**
    # Location where the repository is stored.
    #
    # - `CodeCommit`
    # - `S3`
    member source_repository : (AWS::ElasticBeanstalk::SourceRepository | ::String), "SourceRepository", required: true,
      query: {key: "SourceRepository", kind: :scalar},
      xml_read: {name: "SourceRepository", kind: :enum}

    # **Required.**
    # The location of the source code, as a formatted string, depending on
    # the value of `SourceRepository`
    #
    # - For `CodeCommit`, the format is the repository name and commit ID,
    #   separated by a forward slash. For example,
    #   `my-git-repo/265cfa0cf6af46153527f55d6503ec030551f57a`.
    # - For `S3`, the format is the S3 bucket name and object key, separated
    #   by a forward slash. For example,
    #   `my-s3-bucket/Folders/my-source-file`.
    member source_location : ::String, "SourceLocation", required: true,
      query: {key: "SourceLocation", kind: :scalar},
      xml_read: {name: "SourceLocation", kind: :read_text}

    define_shape_methods
  end

  # Unable to delete the Amazon S3 source bundle associated with the
  # application version. The application version was deleted successfully.
  class SourceBundleDeletionException < ServiceError
    query_error
  end

  # A specification for an environment configuration.
  class SourceConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the application associated with the configuration.
    member application_name : ::String, "ApplicationName",
      query: {key: "ApplicationName", kind: :scalar}

    # The name of the configuration template.
    member template_name : ::String, "TemplateName",
      query: {key: "TemplateName", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::SourceRepository, SourceRepository,
    {CodeCommit, "CodeCommit", ""},
    {S3, "S3", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::SourceType, SourceType,
    {Git, "Git", ""},
    {Zip, "Zip", ""},
  )

  # Represents the percentage of requests over the last 10 seconds that
  # resulted in each type of status code response. For more information, see
  # [Status Code
  # Definitions](http://www.w3.org/Protocols/rfc2616/rfc2616-sec10.html).
  class StatusCodes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The percentage of requests over the last 10 seconds that resulted in a
    # 2xx (200, 201, etc.) status code.
    member status2xx : ::Int32, "Status2xx",
      xml_read: {name: "Status2xx", kind: :read_i32}

    # The percentage of requests over the last 10 seconds that resulted in a
    # 3xx (300, 301, etc.) status code.
    member status3xx : ::Int32, "Status3xx",
      xml_read: {name: "Status3xx", kind: :read_i32}

    # The percentage of requests over the last 10 seconds that resulted in a
    # 4xx (400, 401, etc.) status code.
    member status4xx : ::Int32, "Status4xx",
      xml_read: {name: "Status4xx", kind: :read_i32}

    # The percentage of requests over the last 10 seconds that resulted in a
    # 5xx (500, 501, etc.) status code.
    member status5xx : ::Int32, "Status5xx",
      xml_read: {name: "Status5xx", kind: :read_i32}

    define_shape_methods
  end

  # Swaps the CNAMEs of two environments.
  class SwapEnvironmentCNAMEsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the source environment.
    #
    # Condition: You must specify at least the `SourceEnvironmentID` or the
    # `SourceEnvironmentName`. You may also specify both. If you specify the
    # `SourceEnvironmentId`, you must specify the
    # `DestinationEnvironmentId`.
    member source_environment_id : ::String, "SourceEnvironmentId",
      query: {key: "SourceEnvironmentId", kind: :scalar}

    # The name of the source environment.
    #
    # Condition: You must specify at least the `SourceEnvironmentID` or the
    # `SourceEnvironmentName`. You may also specify both. If you specify the
    # `SourceEnvironmentName`, you must specify the
    # `DestinationEnvironmentName`.
    member source_environment_name : ::String, "SourceEnvironmentName",
      query: {key: "SourceEnvironmentName", kind: :scalar}

    # The ID of the destination environment.
    #
    # Condition: You must specify at least the `DestinationEnvironmentID` or
    # the `DestinationEnvironmentName`. You may also specify both. You must
    # specify the `SourceEnvironmentId` with the `DestinationEnvironmentId`.
    member destination_environment_id : ::String, "DestinationEnvironmentId",
      query: {key: "DestinationEnvironmentId", kind: :scalar}

    # The name of the destination environment.
    #
    # Condition: You must specify at least the `DestinationEnvironmentID` or
    # the `DestinationEnvironmentName`. You may also specify both. You must
    # specify the `SourceEnvironmentName` with the
    # `DestinationEnvironmentName`.
    member destination_environment_name : ::String, "DestinationEnvironmentName",
      query: {key: "DestinationEnvironmentName", kind: :scalar}

    define_shape_methods
  end

  # CPU utilization and load average metrics for an Amazon EC2 instance.
  class SystemStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # CPU utilization metrics for the instance.
    member cpu_utilization : AWS::ElasticBeanstalk::CPUUtilization, "CPUUtilization",
      xml_read: {name: "CPUUtilization", kind: :struct}

    # Load average in the last 1-minute, 5-minute, and 15-minute periods.
    # For more information, see [Operating System
    # Metrics](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/health-enhanced-metrics.html#health-enhanced-metrics-os).
    member load_average : ::Array(::Float64), "LoadAverage",
      xml_read: {name: "LoadAverage", kind: :list, elem: :read_f64}

    define_shape_methods
  end

  # Describes a tag applied to a resource in an environment.
  class Tag
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The key of the tag.
    member key : ::String, "Key",
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # The value of the tag.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # Request to terminate an environment.
  class TerminateEnvironmentMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the environment to terminate.
    #
    # Condition: You must specify either this or an EnvironmentName, or
    # both. If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # The name of the environment to terminate.
    #
    # Condition: You must specify either this or an EnvironmentId, or both.
    # If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # Indicates whether the associated Amazon Web Services resources should
    # shut down when the environment is terminated:
    #
    # - `true`: The specified environment as well as the associated Amazon
    #   Web Services resources, such as Auto Scaling group and LoadBalancer,
    #   are terminated.
    # - `false`: Elastic Beanstalk resource management is removed from the
    #   environment, but the Amazon Web Services resources continue to
    #   operate.
    #
    # For more information, see the [Elastic Beanstalk User
    # Guide.](https://docs.aws.amazon.com/elasticbeanstalk/latest/ug/)
    #
    # Default: `true`
    #
    # Valid Values: `true` | `false`
    member terminate_resources : ::Bool, "TerminateResources",
      query: {key: "TerminateResources", kind: :scalar}

    # Terminates the target environment even if another environment in the
    # same group is dependent on it.
    member force_terminate : ::Bool, "ForceTerminate",
      query: {key: "ForceTerminate", kind: :scalar}

    define_shape_methods
  end

  # The specified account has reached its limit of application versions.
  class TooManyApplicationVersionsException < ServiceError
    query_error
  end

  # The specified account has reached its limit of applications.
  class TooManyApplicationsException < ServiceError
    query_error
  end

  # The specified account has reached its limit of Amazon S3 buckets.
  class TooManyBucketsException < ServiceError
    query_error
  end

  # The specified account has reached its limit of configuration templates.
  class TooManyConfigurationTemplatesException < ServiceError
    query_error
  end

  # The specified account has reached its limit of environments.
  class TooManyEnvironmentsException < ServiceError
    query_error
  end

  # You have exceeded the maximum number of allowed platforms associated
  # with the account.
  class TooManyPlatformsException < ServiceError
    query_error
  end

  # The number of tags in the resource would exceed the number of tags that
  # each resource can have.
  #
  # To calculate this, the operation considers both the number of tags the
  # resource already has and the tags this operation would add if it
  # succeeded.
  class TooManyTagsException < ServiceError
    query_error
  end

  # Describes a trigger.
  class Trigger
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the trigger.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  # Request to update an application.
  class UpdateApplicationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application to update. If no such application is
    # found, `UpdateApplication` returns an `InvalidParameterValue` error.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # A new description for the application.
    #
    # Default: If not specified, Elastic Beanstalk does not update the
    # description.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    define_shape_methods
  end

  class UpdateApplicationResourceLifecycleMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # **Required.**
    # The lifecycle configuration.
    member resource_lifecycle_config : AWS::ElasticBeanstalk::ApplicationResourceLifecycleConfig, "ResourceLifecycleConfig", required: true,
      query: {key: "ResourceLifecycleConfig", kind: :nested}

    define_shape_methods
  end

  class UpdateApplicationVersionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application associated with this version.
    #
    # If no application is found with this name, `UpdateApplication` returns
    # an `InvalidParameterValue` error.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # **Required.**
    # The name of the version to update.
    #
    # If no application version is found with this label,
    # `UpdateApplication` returns an `InvalidParameterValue` error.
    member version_label : ::String, "VersionLabel", required: true,
      query: {key: "VersionLabel", kind: :scalar}

    # A new description for this version.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    define_shape_methods
  end

  # The result message containing the options for the specified solution
  # stack.
  class UpdateConfigurationTemplateMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application associated with the configuration template
    # to update.
    #
    # If no application is found with this name,
    # `UpdateConfigurationTemplate` returns an `InvalidParameterValue`
    # error.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # **Required.**
    # The name of the configuration template to update.
    #
    # If no configuration template is found with this name,
    # `UpdateConfigurationTemplate` returns an `InvalidParameterValue`
    # error.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar}

    # A new description for the configuration.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # A list of configuration option settings to update with the new
    # specified option value.
    member option_settings : ::Array(AWS::ElasticBeanstalk::ConfigurationOptionSetting), "OptionSettings",
      query: {key: "OptionSettings", kind: :list}

    # A list of configuration options to remove from the configuration set.
    #
    # Constraint: You can remove only `UserDefined` configuration options.
    member options_to_remove : ::Array(AWS::ElasticBeanstalk::OptionSpecification), "OptionsToRemove",
      query: {key: "OptionsToRemove", kind: :list}

    define_shape_methods
  end

  # Request to update an environment.
  class UpdateEnvironmentMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the application with which the environment is associated.
    member application_name : ::String, "ApplicationName",
      query: {key: "ApplicationName", kind: :scalar}

    # The ID of the environment to update.
    #
    # If no environment with this ID exists, Elastic Beanstalk returns an
    # `InvalidParameterValue` error.
    #
    # Condition: You must specify either this or an EnvironmentName, or
    # both. If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_id : ::String, "EnvironmentId",
      query: {key: "EnvironmentId", kind: :scalar}

    # The name of the environment to update. If no environment with this
    # name exists, Elastic Beanstalk returns an `InvalidParameterValue`
    # error.
    #
    # Condition: You must specify either this or an EnvironmentId, or both.
    # If you do not specify either, Elastic Beanstalk returns
    # `MissingRequiredParameter` error.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # The name of the group to which the target environment belongs. Specify
    # a group name only if the environment's name is specified in an
    # environment manifest and not with the environment name or environment
    # ID parameters. See [Environment Manifest
    # (env.yaml)](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/environment-cfg-manifest.html)
    # for details.
    member group_name : ::String, "GroupName",
      query: {key: "GroupName", kind: :scalar}

    # If this parameter is specified, Elastic Beanstalk updates the
    # description of this environment.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # This specifies the tier to use to update the environment.
    #
    # Condition: At this time, if you change the tier version, name, or
    # type, Elastic Beanstalk returns `InvalidParameterValue` error.
    member tier : AWS::ElasticBeanstalk::EnvironmentTier, "Tier",
      query: {key: "Tier", kind: :nested}

    # If this parameter is specified, Elastic Beanstalk deploys the named
    # application version to the environment. If no such application version
    # is found, returns an `InvalidParameterValue` error.
    member version_label : ::String, "VersionLabel",
      query: {key: "VersionLabel", kind: :scalar}

    # If this parameter is specified, Elastic Beanstalk deploys this
    # configuration template to the environment. If no such configuration
    # template is found, Elastic Beanstalk returns an
    # `InvalidParameterValue` error.
    member template_name : ::String, "TemplateName",
      query: {key: "TemplateName", kind: :scalar}

    # This specifies the platform version that the environment will run
    # after the environment is updated.
    member solution_stack_name : ::String, "SolutionStackName",
      query: {key: "SolutionStackName", kind: :scalar}

    # The ARN of the platform, if used.
    member platform_arn : ::String, "PlatformArn",
      query: {key: "PlatformArn", kind: :scalar}

    # If specified, Elastic Beanstalk updates the configuration set
    # associated with the running environment and sets the specified
    # configuration options to the requested value.
    member option_settings : ::Array(AWS::ElasticBeanstalk::ConfigurationOptionSetting), "OptionSettings",
      query: {key: "OptionSettings", kind: :list}

    # A list of custom user-defined configuration options to remove from the
    # configuration set for this environment.
    member options_to_remove : ::Array(AWS::ElasticBeanstalk::OptionSpecification), "OptionsToRemove",
      query: {key: "OptionsToRemove", kind: :list}

    define_shape_methods
  end

  class UpdateTagsForResourceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resouce to be updated.
    #
    # Must be the ARN of an Elastic Beanstalk resource.
    member resource_arn : ::String, "ResourceArn", required: true,
      query: {key: "ResourceArn", kind: :scalar}

    # A list of tags to add or update. If a key of an existing tag is added,
    # the tag's value is updated.
    #
    # Specify at least one of these parameters: `TagsToAdd`, `TagsToRemove`.
    member tags_to_add : ::Array(AWS::ElasticBeanstalk::Tag), "TagsToAdd",
      query: {key: "TagsToAdd", kind: :list}

    # A list of tag keys to remove. If a tag key doesn't exist, it is
    # silently ignored.
    #
    # Specify at least one of these parameters: `TagsToAdd`, `TagsToRemove`.
    member tags_to_remove : ::Array(::String), "TagsToRemove",
      query: {key: "TagsToRemove", kind: :list}

    define_shape_methods
  end

  # A list of validation messages for a specified configuration template.
  class ValidateConfigurationSettingsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the application that the configuration template or
    # environment belongs to.
    member application_name : ::String, "ApplicationName", required: true,
      query: {key: "ApplicationName", kind: :scalar}

    # The name of the configuration template to validate the settings
    # against.
    #
    # Condition: You cannot specify both this and an environment name.
    member template_name : ::String, "TemplateName",
      query: {key: "TemplateName", kind: :scalar}

    # The name of the environment to validate the settings against.
    #
    # Condition: You cannot specify both this and a configuration template
    # name.
    member environment_name : ::String, "EnvironmentName",
      query: {key: "EnvironmentName", kind: :scalar}

    # **Required.**
    # A list of the options and desired values to evaluate.
    member option_settings : ::Array(AWS::ElasticBeanstalk::ConfigurationOptionSetting), "OptionSettings", required: true,
      query: {key: "OptionSettings", kind: :list}

    define_shape_methods
  end

  # An error or warning for a desired configuration option value.
  class ValidationMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A message describing the error or warning.
    member message : ::String, "Message",
      xml_read: {name: "Message", kind: :read_text}

    # An indication of the severity of this message:
    #
    # - `error`: This message indicates that this is not a valid setting for
    #   an option.
    # - `warning`: This message is providing information you should take
    #   into account.
    member severity : (AWS::ElasticBeanstalk::ValidationSeverity | ::String), "Severity",
      xml_read: {name: "Severity", kind: :enum}

    # The namespace to which the option belongs.
    member namespace : ::String, "Namespace",
      xml_read: {name: "Namespace", kind: :read_text}

    # The name of the option.
    member option_name : ::String, "OptionName",
      xml_read: {name: "OptionName", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticBeanstalk::ValidationSeverity, ValidationSeverity,
    {Error, "error", ""},
    {Warning, "warning", ""},
  )
end
