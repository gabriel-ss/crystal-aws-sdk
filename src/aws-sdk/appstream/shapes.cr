require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AppStream
  # Describes an interface VPC endpoint (interface endpoint) that lets you
  # create a private connection between the virtual private cloud (VPC) that
  # you specify and WorkSpaces Applications. When you specify an interface
  # endpoint for a stack, users of the stack can connect to WorkSpaces
  # Applications only through that endpoint. When you specify an interface
  # endpoint for an image builder, administrators can connect to the image
  # builder only through that endpoint.
  class AccessEndpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of interface endpoint.
    member endpoint_type : (AWS::AppStream::AccessEndpointType | ::String), "EndpointType", converter: AWS::AppStream::Converters::AccessEndpointType, required: true

    # The identifier (ID) of the VPC in which the interface endpoint is
    # used.
    member vpce_id : ::String, "VpceId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::AccessEndpointType, AccessEndpointType,
    {Streaming, "STREAMING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::Action, Action,
    {ClipboardCopyFromLocalDevice, "CLIPBOARD_COPY_FROM_LOCAL_DEVICE", ""},
    {ClipboardCopyToLocalDevice, "CLIPBOARD_COPY_TO_LOCAL_DEVICE", ""},
    {FileUpload, "FILE_UPLOAD", ""},
    {FileDownload, "FILE_DOWNLOAD", ""},
    {PrintingToLocalDevice, "PRINTING_TO_LOCAL_DEVICE", ""},
    {DomainPasswordSignin, "DOMAIN_PASSWORD_SIGNIN", ""},
    {DomainSmartCardSignin, "DOMAIN_SMART_CARD_SIGNIN", ""},
    {AutoTimeZoneRedirection, "AUTO_TIME_ZONE_REDIRECTION", ""},
    {SmartCardRedirection, "SMART_CARD_REDIRECTION", ""},
  )

  # The collection of license usage records.
  class AdminAppLicenseUsageRecord
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the user who used the license-included application.
    member user_arn : ::String, "UserArn", required: true

    # **Required.**
    # The billing period for the license usage record.
    member billing_period : ::String, "BillingPeriod", required: true

    # **Required.**
    # The account ID of the owner of the license.
    member owner_aws_account_id : ::String, "OwnerAWSAccountId", required: true

    # **Required.**
    # The date and time when the license was first used.
    member subscription_first_used_date : ::Time, "SubscriptionFirstUsedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the license was last used.
    member subscription_last_used_date : ::Time, "SubscriptionLastUsedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of license (for example, Microsoft Office).
    member license_type : ::String, "LicenseType", required: true

    # **Required.**
    # The ID of the user who used the license-included application.
    member user_id : ::String, "UserId", required: true

    define_shape_methods
  end

  # The configuration for agent access on a stack. Agent access enables AI
  # agents to interact with desktop applications during streaming sessions.
  class AgentAccessConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of agent access settings that define permissions for each
    # agent action. You must specify at least one setting, and at least one
    # agent action must be enabled.
    member settings : ::Array(AWS::AppStream::AgentAccessSetting), "Settings", required: true

    # The Amazon Resource Name (ARN) of the Amazon S3 bucket where agent
    # screenshots and Replay Session artifacts are stored. Required when
    # ScreenshotsUploadEnabled or ReplaySessionEnabled is true.
    member s3_bucket_arn : ::String, "S3BucketArn"

    # Indicates whether screenshot uploads to Amazon S3 are enabled for
    # agent sessions.
    member screenshots_upload_enabled : ::Bool, "ScreenshotsUploadEnabled"

    # Indicates whether Replay Session is enabled for agent sessions.
    # WorkSpaces Applications delivers a video combining session
    # screenshots, a transcript, and a report for each session. Requires the
    # COMPUTER_VISION agent action.
    member replay_session_enabled : ::Bool, "ReplaySessionEnabled"

    # The Amazon Resource Name (ARN) of the customer managed symmetric
    # encryption KMS key that encrypts Replay Session artifacts while
    # WorkSpaces Applications processes them. The key must be in the same
    # Region as the stack, and ReplaySessionEnabled must be true.
    member kms_key_arn : ::String, "KmsKeyArn"

    # **Required.**
    # The screen resolution for the agent streaming environment.
    member screen_resolution : (AWS::AppStream::ScreenResolution | ::String), "ScreenResolution", converter: AWS::AppStream::Converters::ScreenResolution, required: true

    # **Required.**
    # The image format for agent screen captures.
    member screen_image_format : (AWS::AppStream::ScreenImageFormat | ::String), "ScreenImageFormat", converter: AWS::AppStream::Converters::ScreenImageFormat, required: true

    # The user control mode for agent sessions. This setting determines how
    # users can interact with agent sessions.
    member user_control_mode : (AWS::AppStream::UserControlMode | ::String), "UserControlMode", converter: AWS::AppStream::Converters::UserControlMode

    define_shape_methods
  end

  # The configuration for updating agent access on a stack. This type
  # supports partial updates, so you only need to specify the fields you
  # want to change.
  class AgentAccessConfigForUpdate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of agent access settings that define permissions for each
    # agent action. The merged settings must have at least one agent action
    # enabled.
    member settings : ::Array(AWS::AppStream::AgentAccessSetting), "Settings"

    # The Amazon Resource Name (ARN) of the Amazon S3 bucket where agent
    # screenshots and Replay Session artifacts are stored.
    member s3_bucket_arn : ::String, "S3BucketArn"

    # Indicates whether screenshot uploads to Amazon S3 are enabled for
    # agent sessions.
    member screenshots_upload_enabled : ::Bool, "ScreenshotsUploadEnabled"

    # Indicates whether Replay Session is enabled for agent sessions.
    # Setting this attribute to false also removes the KmsKeyArn value from
    # the stack.
    member replay_session_enabled : ::Bool, "ReplaySessionEnabled"

    # The Amazon Resource Name (ARN) of the customer managed symmetric
    # encryption KMS key that encrypts Replay Session artifacts while
    # WorkSpaces Applications processes them. To remove the key, use
    # AttributesToDelete with the AGENT_ACCESS_CONFIG_KMS_KEY_ARN value.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The screen resolution for the agent streaming environment.
    member screen_resolution : (AWS::AppStream::ScreenResolution | ::String), "ScreenResolution", converter: AWS::AppStream::Converters::ScreenResolution

    # The image format for agent screen captures.
    member screen_image_format : (AWS::AppStream::ScreenImageFormat | ::String), "ScreenImageFormat", converter: AWS::AppStream::Converters::ScreenImageFormat

    # The user control mode for agent sessions. This setting determines how
    # users can interact with agent sessions.
    member user_control_mode : (AWS::AppStream::UserControlMode | ::String), "UserControlMode", converter: AWS::AppStream::Converters::UserControlMode

    define_shape_methods
  end

  # A permission setting for an agent action. Each setting specifies an
  # agent action and whether it is enabled or disabled.
  class AgentAccessSetting
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent action to configure. Valid values are COMPUTER_VISION,
    # COMPUTER_INPUT, and FORWARD_MCP_TOOLS. If you enable COMPUTER_INPUT,
    # you must also enable COMPUTER_VISION.
    member agent_action : (AWS::AppStream::AgentAction | ::String), "AgentAction", converter: AWS::AppStream::Converters::AgentAction, required: true

    # **Required.**
    # Whether the agent action is enabled or disabled.
    member permission : (AWS::AppStream::Permission | ::String), "Permission", converter: AWS::AppStream::Converters::Permission, required: true

    define_shape_methods
  end

  # The type of agent action.
  #
  # - COMPUTER_VISION - Allows agents to take screenshots of the desktop.
  # - COMPUTER_INPUT - Allows agents to click, type, and scroll on the
  #   desktop. Requires COMPUTER_VISION to also be enabled.
  # - FORWARD_MCP_TOOLS - Allows agents to interact with applications and
  #   the desktop operating system through direct MCP calls rather than
  #   using computer use tools. Forwards MCP tools configured on the
  #   WorkSpaces application session to the agent.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::AgentAction, AgentAction,
    {ComputerVision, "COMPUTER_VISION", ""},
    {ComputerInput, "COMPUTER_INPUT", ""},
    {ForwardMcpTools, "FORWARD_MCP_TOOLS", ""},
  )

  # The image type is the type of AppStream image resource.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::AgentSoftwareVersion, AgentSoftwareVersion,
    {CurrentLatest, "CURRENT_LATEST", ""},
    {AlwaysLatest, "ALWAYS_LATEST", ""},
  )

  # Describes an app block.
  #
  # App blocks are a WorkSpaces Applications resource that stores the
  # details about the virtual hard disk in an S3 bucket. It also stores the
  # setup script with details about how to mount the virtual hard disk. The
  # virtual hard disk includes the application binaries and other files
  # necessary to launch your applications. Multiple applications can be
  # assigned to a single app block.
  #
  # This is only supported for Elastic fleets.
  class AppBlock
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the app block.
    member name : ::String, "Name", required: true

    # **Required.**
    # The ARN of the app block.
    member arn : ::String, "Arn", required: true

    # The description of the app block.
    member description : ::String, "Description"

    # The display name of the app block.
    member display_name : ::String, "DisplayName"

    # The source S3 location of the app block.
    member source_s3_location : AWS::AppStream::S3Location, "SourceS3Location"

    # The setup script details of the app block.
    #
    # This only applies to app blocks with PackagingType `CUSTOM`.
    member setup_script_details : AWS::AppStream::ScriptDetails, "SetupScriptDetails"

    # The created time of the app block.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The post setup script details of the app block.
    #
    # This only applies to app blocks with PackagingType `APPSTREAM2`.
    member post_setup_script_details : AWS::AppStream::ScriptDetails, "PostSetupScriptDetails"

    # The packaging type of the app block.
    member packaging_type : (AWS::AppStream::PackagingType | ::String), "PackagingType", converter: AWS::AppStream::Converters::PackagingType

    # The state of the app block.
    #
    # An app block with WorkSpaces Applications packaging will be in the
    # `INACTIVE` state if no application package (VHD) is assigned to it.
    # After an application package (VHD) is created by an app block builder
    # for an app block, it becomes `ACTIVE`.
    #
    # Custom app blocks are always in the `ACTIVE` state and no action is
    # required to use them.
    member state : (AWS::AppStream::AppBlockState | ::String), "State", converter: AWS::AppStream::Converters::AppBlockState

    # The errors of the app block.
    member app_block_errors : ::Array(AWS::AppStream::ErrorDetails), "AppBlockErrors"

    define_shape_methods
  end

  # Describes an app block builder.
  class AppBlockBuilder
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the app block builder.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the app block builder.
    member name : ::String, "Name", required: true

    # The display name of the app block builder.
    member display_name : ::String, "DisplayName"

    # The description of the app block builder.
    member description : ::String, "Description"

    # **Required.**
    # The platform of the app block builder.
    #
    # `WINDOWS_SERVER_2019` is the only valid value.
    member platform : (AWS::AppStream::AppBlockBuilderPlatformType | ::String), "Platform", converter: AWS::AppStream::Converters::AppBlockBuilderPlatformType, required: true

    # **Required.**
    # The instance type of the app block builder.
    member instance_type : ::String, "InstanceType", required: true

    # Indicates whether default internet access is enabled for the app block
    # builder.
    member enable_default_internet_access : ::Bool, "EnableDefaultInternetAccess"

    # The ARN of the IAM role that is applied to the app block builder.
    member iam_role_arn : ::String, "IamRoleArn"

    # **Required.**
    # The VPC configuration for the app block builder.
    member vpc_config : AWS::AppStream::VpcConfig, "VpcConfig", required: true

    # **Required.**
    # The state of the app block builder.
    member state : (AWS::AppStream::AppBlockBuilderState | ::String), "State", converter: AWS::AppStream::Converters::AppBlockBuilderState, required: true

    # The creation time of the app block builder.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The app block builder errors.
    member app_block_builder_errors : ::Array(AWS::AppStream::ResourceError), "AppBlockBuilderErrors"

    # The state change reason.
    member state_change_reason : AWS::AppStream::AppBlockBuilderStateChangeReason, "StateChangeReason"

    # The list of interface VPC endpoint (interface endpoint) objects.
    # Administrators can connect to the app block builder only through the
    # specified endpoints.
    member access_endpoints : ::Array(AWS::AppStream::AccessEndpoint), "AccessEndpoints"

    # Indicates whether Instance Metadata Service Version 1 (IMDSv1) is
    # disabled for the app block builder.
    member disable_imdsv1 : ::Bool, "DisableIMDSV1"

    define_shape_methods
  end

  # Describes an association between an app block builder and app block.
  class AppBlockBuilderAppBlockAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the app block.
    member app_block_arn : ::String, "AppBlockArn", required: true

    # **Required.**
    # The name of the app block builder.
    member app_block_builder_name : ::String, "AppBlockBuilderName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::AppBlockBuilderAttribute, AppBlockBuilderAttribute,
    {IamRoleArn, "IAM_ROLE_ARN", ""},
    {AccessEndpoints, "ACCESS_ENDPOINTS", ""},
    {VpcConfigurationSecurityGroupIds, "VPC_CONFIGURATION_SECURITY_GROUP_IDS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::AppBlockBuilderPlatformType, AppBlockBuilderPlatformType,
    {WindowsServer2019, "WINDOWS_SERVER_2019", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::AppBlockBuilderState, AppBlockBuilderState,
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  # Describes the reason why the last app block builder state change
  # occurred.
  class AppBlockBuilderStateChangeReason
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state change reason code.
    member code : (AWS::AppStream::AppBlockBuilderStateChangeReasonCode | ::String), "Code", converter: AWS::AppStream::Converters::AppBlockBuilderStateChangeReasonCode

    # The state change reason message.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::AppBlockBuilderStateChangeReasonCode, AppBlockBuilderStateChangeReasonCode,
    {InternalError, "INTERNAL_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::AppBlockState, AppBlockState,
    {Inactive, "INACTIVE", ""},
    {Active, "ACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::AppVisibility, AppVisibility,
    {All, "ALL", ""},
    {Associated, "ASSOCIATED", ""},
  )

  # Describes an application in the application catalog.
  class Application
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the application.
    member name : ::String, "Name"

    # The application name to display.
    member display_name : ::String, "DisplayName"

    # The URL for the application icon. This URL might be time-limited.
    member icon_url : ::String, "IconURL"

    # The path to the application executable in the instance.
    member launch_path : ::String, "LaunchPath"

    # The arguments that are passed to the application at launch.
    member launch_parameters : ::String, "LaunchParameters"

    # If there is a problem, the application can be disabled after image
    # creation.
    member enabled : ::Bool, "Enabled"

    # Additional attributes that describe the application.
    member metadata : ::Hash(::String, ::String), "Metadata"

    # The working directory for the application.
    member working_directory : ::String, "WorkingDirectory"

    # The description of the application.
    member description : ::String, "Description"

    # The ARN of the application.
    member arn : ::String, "Arn"

    # The app block ARN of the application.
    member app_block_arn : ::String, "AppBlockArn"

    # The S3 location of the application icon.
    member icon_s3_location : AWS::AppStream::S3Location, "IconS3Location"

    # The platforms on which the application can run.
    member platforms : ::Array((AWS::AppStream::PlatformType | ::String)), "Platforms", converter: ::JSON::ArrayConverter(AWS::AppStream::Converters::PlatformType)

    # The instance families for the application.
    member instance_families : ::Array(::String), "InstanceFamilies"

    # The time at which the application was created within the app block.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::ApplicationAttribute, ApplicationAttribute,
    {LaunchParameters, "LAUNCH_PARAMETERS", ""},
    {WorkingDirectory, "WORKING_DIRECTORY", ""},
  )

  # Configuration for an application in the imported image's application
  # catalog. This structure defines how applications appear and launch for
  # users.
  class ApplicationConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the application. This is a required field that must be
    # unique within the application catalog and between 1-100 characters,
    # matching the pattern ^[a-zA-Z0-9][a-zA-Z0-9_.-]{0,99}$.
    member name : ::String, "Name", required: true

    # The display name shown to users for this application. This field is
    # optional and can be 0-100 characters, matching the pattern
    # ^[a-zA-Z0-9][a-zA-Z0-9_. -]{0,99}$.
    member display_name : ::String, "DisplayName"

    # **Required.**
    # The absolute path to the executable file that launches the
    # application. This is a required field that can be 1-32767 characters
    # to support Windows extended file paths. Use escaped file path strings
    # like "C:\\\\Windows\\\\System32\\\\notepad.exe".
    member absolute_app_path : ::String, "AbsoluteAppPath", required: true

    # The absolute path to the icon file for the application. This field is
    # optional and can be 1-32767 characters. If not provided, the icon is
    # derived from the executable. Use PNG images with proper transparency
    # for the best user experience.
    member absolute_icon_path : ::String, "AbsoluteIconPath"

    # The absolute path to the prewarm manifest file for this application.
    # This field is optional and only applicable when using
    # application-specific manifests. The path can be 1-32767 characters and
    # should point to a text file containing file paths to prewarm.
    member absolute_manifest_path : ::String, "AbsoluteManifestPath"

    # The working directory to use when launching the application. This
    # field is optional and can be 0-32767 characters. Use escaped file path
    # strings like "C:\\\\Path\\\\To\\\\Working\\\\Directory".
    member working_directory : ::String, "WorkingDirectory"

    # The launch parameters to pass to the application executable. This
    # field is optional and can be 0-1024 characters. Use escaped strings
    # with the full list of required parameters, such as PowerShell script
    # paths or command-line arguments.
    member launch_parameters : ::String, "LaunchParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", display_name="
      io << "[REDACTED]"
      io << ", absolute_app_path="
      io << "[REDACTED]"
      io << ", absolute_icon_path="
      io << "[REDACTED]"
      io << ", absolute_manifest_path="
      io << "[REDACTED]"
      io << ", working_directory="
      io << "[REDACTED]"
      io << ", launch_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the application fleet association.
  class ApplicationFleetAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the fleet associated with the application.
    member fleet_name : ::String, "FleetName", required: true

    # **Required.**
    # The ARN of the application associated with the fleet.
    member application_arn : ::String, "ApplicationArn", required: true

    define_shape_methods
  end

  # The persistent application settings for users of a stack.
  class ApplicationSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Enables or disables persistent application settings for users during
    # their streaming sessions.
    member enabled : ::Bool, "Enabled", required: true

    # The path prefix for the S3 bucket where users’ persistent
    # application settings are stored. You can allow the same persistent
    # application settings to be used across multiple stacks by specifying
    # the same settings group for each stack.
    member settings_group : ::String, "SettingsGroup"

    define_shape_methods
  end

  # Describes the persistent application settings for users of a stack.
  class ApplicationSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether persistent application settings are enabled for
    # users during their streaming sessions.
    member enabled : ::Bool, "Enabled"

    # The path prefix for the S3 bucket where users’ persistent
    # application settings are stored.
    member settings_group : ::String, "SettingsGroup"

    # The S3 bucket where users’ persistent application settings are
    # stored. When persistent application settings are enabled for the first
    # time for an account in an AWS Region, an S3 bucket is created. The
    # bucket is unique to the AWS account and the Region.
    member s3_bucket_name : ::String, "S3BucketName"

    define_shape_methods
  end

  class AssociateAppBlockBuilderAppBlockRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the app block.
    member app_block_arn : ::String, "AppBlockArn", required: true

    # **Required.**
    # The name of the app block builder.
    member app_block_builder_name : ::String, "AppBlockBuilderName", required: true

    define_shape_methods
  end

  class AssociateAppBlockBuilderAppBlockResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of app block builders associated with app blocks.
    member app_block_builder_app_block_association : AWS::AppStream::AppBlockBuilderAppBlockAssociation, "AppBlockBuilderAppBlockAssociation"

    define_shape_methods
  end

  class AssociateApplicationFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the fleet.
    member fleet_name : ::String, "FleetName", required: true

    # **Required.**
    # The ARN of the application.
    member application_arn : ::String, "ApplicationArn", required: true

    define_shape_methods
  end

  class AssociateApplicationFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If fleet name is specified, this returns the list of applications that
    # are associated to it. If application ARN is specified, this returns
    # the list of fleets to which it is associated.
    member application_fleet_association : AWS::AppStream::ApplicationFleetAssociation, "ApplicationFleetAssociation"

    define_shape_methods
  end

  class AssociateApplicationToEntitlementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack.
    member stack_name : ::String, "StackName", required: true

    # **Required.**
    # The name of the entitlement.
    member entitlement_name : ::String, "EntitlementName", required: true

    # **Required.**
    # The identifier of the application.
    member application_identifier : ::String, "ApplicationIdentifier", required: true

    define_shape_methods
  end

  class AssociateApplicationToEntitlementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the fleet.
    member fleet_name : ::String, "FleetName", required: true

    # **Required.**
    # The name of the stack.
    member stack_name : ::String, "StackName", required: true

    define_shape_methods
  end

  class AssociateFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateSoftwareToImageBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the target image builder instance.
    member image_builder_name : ::String, "ImageBuilderName", required: true

    # **Required.**
    # The list of license included applications to associate with the image
    # builder.
    #
    # Possible values include the following:
    #
    # - Microsoft_Office_2021_LTSC_Professional_Plus_32Bit
    # - Microsoft_Office_2021_LTSC_Professional_Plus_64Bit
    # - Microsoft_Office_2024_LTSC_Professional_Plus_32Bit
    # - Microsoft_Office_2024_LTSC_Professional_Plus_64Bit
    # - Microsoft_Visio_2021_LTSC_Professional_32Bit
    # - Microsoft_Visio_2021_LTSC_Professional_64Bit
    # - Microsoft_Visio_2024_LTSC_Professional_32Bit
    # - Microsoft_Visio_2024_LTSC_Professional_64Bit
    # - Microsoft_Project_2021_Professional_32Bit
    # - Microsoft_Project_2021_Professional_64Bit
    # - Microsoft_Project_2024_Professional_32Bit
    # - Microsoft_Project_2024_Professional_64Bit
    # - Microsoft_Office_2021_LTSC_Standard_32Bit
    # - Microsoft_Office_2021_LTSC_Standard_64Bit
    # - Microsoft_Office_2024_LTSC_Standard_32Bit
    # - Microsoft_Office_2024_LTSC_Standard_64Bit
    # - Microsoft_Visio_2021_LTSC_Standard_32Bit
    # - Microsoft_Visio_2021_LTSC_Standard_64Bit
    # - Microsoft_Visio_2024_LTSC_Standard_32Bit
    # - Microsoft_Visio_2024_LTSC_Standard_64Bit
    # - Microsoft_Project_2021_Standard_32Bit
    # - Microsoft_Project_2021_Standard_64Bit
    # - Microsoft_Project_2024_Standard_32Bit
    # - Microsoft_Project_2024_Standard_64Bit
    member software_names : ::Array(::String), "SoftwareNames", required: true

    define_shape_methods
  end

  class AssociateSoftwareToImageBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::AuthenticationType, AuthenticationType,
    {Api, "API", ""},
    {Saml, "SAML", ""},
    {Userpool, "USERPOOL", ""},
    {AwsAd, "AWS_AD", ""},
  )

  class BatchAssociateUserStackRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of UserStackAssociation objects.
    member user_stack_associations : ::Array(AWS::AppStream::UserStackAssociation), "UserStackAssociations", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_stack_associations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchAssociateUserStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of UserStackAssociationError objects.
    member errors : ::Array(AWS::AppStream::UserStackAssociationError), "errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchDisassociateUserStackRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of UserStackAssociation objects.
    member user_stack_associations : ::Array(AWS::AppStream::UserStackAssociation), "UserStackAssociations", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_stack_associations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchDisassociateUserStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of UserStackAssociationError objects.
    member errors : ::Array(AWS::AppStream::UserStackAssociationError), "errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The certificate-based authentication properties used to authenticate
  # SAML 2.0 Identity Provider (IdP) user identities to Active Directory
  # domain-joined streaming instances. Fallback is turned on by default when
  # certificate-based authentication is **Enabled** . Fallback allows users
  # to log in using their AD domain password if certificate-based
  # authentication is unsuccessful, or to unlock a desktop lock screen.
  # **Enabled_no_directory_login_fallback** enables certificate-based
  # authentication, but does not allow users to log in using their AD domain
  # password. Users will be disconnected to re-authenticate using
  # certificates.
  class CertificateBasedAuthProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the certificate-based authentication properties.
    member status : (AWS::AppStream::CertificateBasedAuthStatus | ::String), "Status", converter: AWS::AppStream::Converters::CertificateBasedAuthStatus

    # The ARN of the AWS Certificate Manager Private CA resource.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::CertificateBasedAuthStatus, CertificateBasedAuthStatus,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
    {EnabledNoDirectoryLoginFallback, "ENABLED_NO_DIRECTORY_LOGIN_FALLBACK", ""},
  )

  # Describes the capacity for a fleet.
  class ComputeCapacity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The desired number of streaming instances.
    member desired_instances : ::Int32, "DesiredInstances"

    # The desired number of user sessions for a multi-session fleet. This is
    # not allowed for single-session fleets.
    #
    # When you create a fleet, you must set either the DesiredSessions or
    # DesiredInstances attribute, based on the type of fleet you create. You
    # can’t define both attributes or leave both attributes blank.
    member desired_sessions : ::Int32, "DesiredSessions"

    define_shape_methods
  end

  # Describes the capacity status for a fleet.
  class ComputeCapacityStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The desired number of streaming instances.
    member desired : ::Int32, "Desired", required: true

    # The total number of simultaneous streaming instances that are running.
    member running : ::Int32, "Running"

    # The number of instances in use for streaming.
    member in_use : ::Int32, "InUse"

    # The number of currently available instances that can be used to stream
    # sessions.
    member available : ::Int32, "Available"

    # The total number of sessions slots that are either running or pending.
    # This represents the total number of concurrent streaming sessions your
    # fleet can support in a steady state.
    #
    # DesiredUserSessionCapacity = ActualUserSessionCapacity +
    # PendingUserSessionCapacity
    #
    # This only applies to multi-session fleets.
    member desired_user_sessions : ::Int32, "DesiredUserSessions"

    # The number of idle session slots currently available for user
    # sessions.
    #
    # AvailableUserSessionCapacity = ActualUserSessionCapacity -
    # ActiveUserSessions
    #
    # This only applies to multi-session fleets.
    member available_user_sessions : ::Int32, "AvailableUserSessions"

    # The number of user sessions currently being used for streaming
    # sessions. This only applies to multi-session fleets.
    member active_user_sessions : ::Int32, "ActiveUserSessions"

    # The total number of session slots that are available for streaming or
    # are currently streaming.
    #
    # ActualUserSessionCapacity = AvailableUserSessionCapacity +
    # ActiveUserSessions
    #
    # This only applies to multi-session fleets.
    member actual_user_sessions : ::Int32, "ActualUserSessions"

    # The number of instances in drain mode. This only applies to
    # multi-session fleets.
    member draining : ::Int32, "Draining"

    # The number of active user sessions on instances in drain mode. This
    # only applies to multi-session fleets.
    member drain_mode_active_user_sessions : ::Int32, "DrainModeActiveUserSessions"

    # The number of unused session slots on instances in drain mode that
    # cannot be used for user session provisioning. This only applies to
    # multi-session fleets.
    member drain_mode_unused_user_sessions : ::Int32, "DrainModeUnusedUserSessions"

    define_shape_methods
  end

  struct ConcurrentModificationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # An API error occurred. Wait a few minutes and try again.
  class ConcurrentModificationException < ServiceError
    cbor_error ConcurrentModificationExceptionPayload, message: message
  end

  # Configuration for bidirectional URL redirection between the streaming
  # session and the local client. Use HostToClient to redirect URLs from the
  # remote desktop to the local browser.
  class ContentRedirection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Configuration for redirecting URLs from the remote desktop to the
    # local client browser.
    member host_to_client : AWS::AppStream::UrlRedirectionConfig, "HostToClient"

    define_shape_methods
  end

  class CopyImageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the image to copy.
    member source_image_name : ::String, "SourceImageName", required: true

    # **Required.**
    # The name that the image will have when it is copied to the
    # destination.
    member destination_image_name : ::String, "DestinationImageName", required: true

    # **Required.**
    # The destination region to which the image will be copied. This
    # parameter is required, even if you are copying an image within the
    # same region.
    member destination_region : ::String, "DestinationRegion", required: true

    # The description that the image will have when it is copied to the
    # destination.
    member destination_image_description : ::String, "DestinationImageDescription"

    define_shape_methods
  end

  class CopyImageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the destination image.
    member destination_image_name : ::String, "DestinationImageName"

    define_shape_methods
  end

  class CreateAppBlockBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique name for the app block builder.
    member name : ::String, "Name", required: true

    # The description of the app block builder.
    member description : ::String, "Description"

    # The display name of the app block builder.
    member display_name : ::String, "DisplayName"

    # The tags to associate with the app block builder. A tag is a key-value
    # pair, and the value is optional. For example, Environment=Test. If you
    # do not specify a value, Environment=.
    #
    # If you do not specify a value, the value is set to an empty string.
    #
    # Generally allowed characters are: letters, numbers, and spaces
    # representable in UTF-8, and the following special characters:
    #
    # _ . : / = + \ - @
    #
    # For more information, see [Tagging Your
    # Resources](https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    # **Required.**
    # The platform of the app block builder.
    #
    # `WINDOWS_SERVER_2019` is the only valid value.
    member platform : (AWS::AppStream::AppBlockBuilderPlatformType | ::String), "Platform", converter: AWS::AppStream::Converters::AppBlockBuilderPlatformType, required: true

    # **Required.**
    # The instance type to use when launching the app block builder. The
    # following instance types are available:
    #
    # - stream.standard.small
    # - stream.standard.medium
    # - stream.standard.large
    # - stream.standard.xlarge
    # - stream.standard.2xlarge
    member instance_type : ::String, "InstanceType", required: true

    # **Required.**
    # The VPC configuration for the app block builder.
    #
    # App block builders require that you specify at least two subnets in
    # different availability zones.
    member vpc_config : AWS::AppStream::VpcConfig, "VpcConfig", required: true

    # Enables or disables default internet access for the app block builder.
    member enable_default_internet_access : ::Bool, "EnableDefaultInternetAccess"

    # The Amazon Resource Name (ARN) of the IAM role to apply to the app
    # block builder. To assume a role, the app block builder calls the AWS
    # Security Token Service (STS) `AssumeRole` API operation and passes the
    # ARN of the role to use. The operation creates a new session with
    # temporary credentials. WorkSpaces Applications retrieves the temporary
    # credentials and creates the **appstream_machine_role** credential
    # profile on the instance.
    #
    # For more information, see [Using an IAM Role to Grant Permissions to
    # Applications and Scripts Running on WorkSpaces Applications Streaming
    # Instances](https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member iam_role_arn : ::String, "IamRoleArn"

    # The list of interface VPC endpoint (interface endpoint) objects.
    # Administrators can connect to the app block builder only through the
    # specified endpoints.
    member access_endpoints : ::Array(AWS::AppStream::AccessEndpoint), "AccessEndpoints"

    # Set to true to disable Instance Metadata Service Version 1 (IMDSv1)
    # and enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
    #
    # **Note:**
    #
    # Starting July 8, 2026, app block builders default to IMDSv2 only when
    # this parameter is not explicitly set. To retain IMDSv1 access,
    # explicitly set this parameter to false.
    member disable_imdsv1 : ::Bool, "DisableIMDSV1"

    define_shape_methods
  end

  class CreateAppBlockBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The app block builder.
    member app_block_builder : AWS::AppStream::AppBlockBuilder, "AppBlockBuilder"

    define_shape_methods
  end

  class CreateAppBlockBuilderStreamingURLRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the app block builder.
    member app_block_builder_name : ::String, "AppBlockBuilderName", required: true

    # The time that the streaming URL will be valid, in seconds. Specify a
    # value between 1 and 604800 seconds. The default is 3600 seconds.
    member validity : ::Int64, "Validity"

    define_shape_methods
  end

  class CreateAppBlockBuilderStreamingURLResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The URL to start the streaming session.
    member streaming_url : ::String, "StreamingURL"

    # The elapsed time, in seconds after the Unix epoch, when this URL
    # expires.
    member expires : ::Time, "Expires", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " streaming_url="
      io << "[REDACTED]"
      io << ", expires="
      @expires.inspect(io)
      io << ">"
    end
  end

  class CreateAppBlockRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the app block.
    member name : ::String, "Name", required: true

    # The description of the app block.
    member description : ::String, "Description"

    # The display name of the app block. This is not displayed to the user.
    member display_name : ::String, "DisplayName"

    # **Required.**
    # The source S3 location of the app block.
    member source_s3_location : AWS::AppStream::S3Location, "SourceS3Location", required: true

    # The setup script details of the app block. This must be provided for
    # the `CUSTOM` PackagingType.
    member setup_script_details : AWS::AppStream::ScriptDetails, "SetupScriptDetails"

    # The tags assigned to the app block.
    member tags : ::Hash(::String, ::String), "Tags"

    # The post setup script details of the app block. This can only be
    # provided for the `APPSTREAM2` PackagingType.
    member post_setup_script_details : AWS::AppStream::ScriptDetails, "PostSetupScriptDetails"

    # The packaging type of the app block.
    member packaging_type : (AWS::AppStream::PackagingType | ::String), "PackagingType", converter: AWS::AppStream::Converters::PackagingType

    define_shape_methods
  end

  class CreateAppBlockResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The app block.
    member app_block : AWS::AppStream::AppBlock, "AppBlock"

    define_shape_methods
  end

  class CreateApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the application. This name is visible to users when
    # display name is not specified.
    member name : ::String, "Name", required: true

    # The display name of the application. This name is visible to users in
    # the application catalog.
    member display_name : ::String, "DisplayName"

    # The description of the application.
    member description : ::String, "Description"

    # **Required.**
    # The location in S3 of the application icon.
    member icon_s3_location : AWS::AppStream::S3Location, "IconS3Location", required: true

    # **Required.**
    # The launch path of the application.
    member launch_path : ::String, "LaunchPath", required: true

    # The working directory of the application.
    member working_directory : ::String, "WorkingDirectory"

    # The launch parameters of the application.
    member launch_parameters : ::String, "LaunchParameters"

    # **Required.**
    # The platforms the application supports. WINDOWS_SERVER_2019,
    # AMAZON_LINUX2 and UBUNTU_PRO_2404 are supported for Elastic fleets.
    member platforms : ::Array((AWS::AppStream::PlatformType | ::String)), "Platforms", converter: ::JSON::ArrayConverter(AWS::AppStream::Converters::PlatformType), required: true

    # **Required.**
    # The instance families the application supports. Valid values are
    # GENERAL_PURPOSE and GRAPHICS_G4.
    member instance_families : ::Array(::String), "InstanceFamilies", required: true

    # **Required.**
    # The app block ARN to which the application should be associated
    member app_block_arn : ::String, "AppBlockArn", required: true

    # The tags assigned to the application.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The application.
    member application : AWS::AppStream::Application, "Application"

    define_shape_methods
  end

  class CreateDirectoryConfigRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The fully qualified name of the directory (for example,
    # corp.example.com).
    member directory_name : ::String, "DirectoryName", required: true

    # **Required.**
    # The distinguished names of the organizational units for computer
    # accounts.
    member organizational_unit_distinguished_names : ::Array(::String), "OrganizationalUnitDistinguishedNames", required: true

    # The credentials for the service account used by the fleet or image
    # builder to connect to the directory.
    member service_account_credentials : AWS::AppStream::ServiceAccountCredentials, "ServiceAccountCredentials"

    # The certificate-based authentication properties used to authenticate
    # SAML 2.0 Identity Provider (IdP) user identities to Active Directory
    # domain-joined streaming instances. Fallback is turned on by default
    # when certificate-based authentication is **Enabled** . Fallback allows
    # users to log in using their AD domain password if certificate-based
    # authentication is unsuccessful, or to unlock a desktop lock screen.
    # **Enabled_no_directory_login_fallback** enables certificate-based
    # authentication, but does not allow users to log in using their AD
    # domain password. Users will be disconnected to re-authenticate using
    # certificates.
    member certificate_based_auth_properties : AWS::AppStream::CertificateBasedAuthProperties, "CertificateBasedAuthProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_name="
      @directory_name.inspect(io)
      io << ", organizational_unit_distinguished_names="
      @organizational_unit_distinguished_names.inspect(io)
      io << ", service_account_credentials="
      io << "[REDACTED]"
      io << ", certificate_based_auth_properties="
      @certificate_based_auth_properties.inspect(io)
      io << ">"
    end
  end

  class CreateDirectoryConfigResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the directory configuration.
    member directory_config : AWS::AppStream::DirectoryConfig, "DirectoryConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateEntitlementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the entitlement.
    member name : ::String, "Name", required: true

    # **Required.**
    # The name of the stack with which the entitlement is associated.
    member stack_name : ::String, "StackName", required: true

    # The description of the entitlement.
    member description : ::String, "Description"

    # **Required.**
    # Specifies whether all or selected apps are entitled.
    member app_visibility : (AWS::AppStream::AppVisibility | ::String), "AppVisibility", converter: AWS::AppStream::Converters::AppVisibility, required: true

    # **Required.**
    # The attributes of the entitlement.
    member attributes : ::Array(AWS::AppStream::EntitlementAttribute), "Attributes", required: true

    define_shape_methods
  end

  class CreateEntitlementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The entitlement.
    member entitlement : AWS::AppStream::Entitlement, "Entitlement"

    define_shape_methods
  end

  class CreateExportImageTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the WorkSpaces Applications image to export. The image
    # must be in an available state and owned by your account.
    member image_name : ::String, "ImageName", required: true

    # **Required.**
    # The name for the exported EC2 AMI. This is a required field that must
    # be unique within your account and region.
    member ami_name : ::String, "AmiName", required: true

    # **Required.**
    # The ARN of the IAM role that allows WorkSpaces Applications to create
    # the AMI. The role must have permissions to copy images, describe
    # images, and create tags, with a trust relationship allowing
    # appstream.amazonaws.com to assume the role.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # The tags to apply to the exported AMI. These tags help you organize
    # and manage your EC2 AMIs.
    member tag_specifications : ::Hash(::String, ::String), "TagSpecifications"

    # An optional description for the exported AMI. This description will be
    # applied to the resulting EC2 AMI.
    member ami_description : ::String, "AmiDescription"

    define_shape_methods
  end

  class CreateExportImageTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the export image task that was created, including
    # the task ID and initial state.
    member export_image_task : AWS::AppStream::ExportImageTask, "ExportImageTask"

    define_shape_methods
  end

  class CreateFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name for the fleet.
    member name : ::String, "Name", required: true

    # The name of the image used to create the fleet.
    member image_name : ::String, "ImageName"

    # The ARN of the public, private, or shared image to use.
    member image_arn : ::String, "ImageArn"

    # **Required.**
    # The instance type to use when launching fleet instances. The following
    # instance types are available:
    #
    # - stream.standard.small
    # - stream.standard.medium
    # - stream.standard.large
    # - stream.standard.xlarge
    # - stream.standard.2xlarge
    # - stream.compute.large
    # - stream.compute.xlarge
    # - stream.compute.2xlarge
    # - stream.compute.4xlarge
    # - stream.compute.8xlarge
    # - stream.memory.large
    # - stream.memory.xlarge
    # - stream.memory.2xlarge
    # - stream.memory.4xlarge
    # - stream.memory.8xlarge
    # - stream.memory.z1d.large
    # - stream.memory.z1d.xlarge
    # - stream.memory.z1d.2xlarge
    # - stream.memory.z1d.3xlarge
    # - stream.memory.z1d.6xlarge
    # - stream.memory.z1d.12xlarge
    # - stream.graphics.g4dn.xlarge
    # - stream.graphics.g4dn.2xlarge
    # - stream.graphics.g4dn.4xlarge
    # - stream.graphics.g4dn.8xlarge
    # - stream.graphics.g4dn.12xlarge
    # - stream.graphics.g4dn.16xlarge
    # - stream.graphics.g5.xlarge
    # - stream.graphics.g5.2xlarge
    # - stream.graphics.g5.4xlarge
    # - stream.graphics.g5.8xlarge
    # - stream.graphics.g5.12xlarge
    # - stream.graphics.g5.16xlarge
    # - stream.graphics.g5.24xlarge
    # - stream.graphics.g6.xlarge
    # - stream.graphics.g6.2xlarge
    # - stream.graphics.g6.4xlarge
    # - stream.graphics.g6.8xlarge
    # - stream.graphics.g6.16xlarge
    # - stream.graphics.g6.12xlarge
    # - stream.graphics.g6.24xlarge
    # - stream.graphics.gr6.4xlarge
    # - stream.graphics.gr6.8xlarge
    # - stream.graphics.g6f.large
    # - stream.graphics.g6f.xlarge
    # - stream.graphics.g6f.2xlarge
    # - stream.graphics.g6f.4xlarge
    # - stream.graphics.gr6f.4xlarge
    # - stream.graphics.g7.2xlarge
    # - stream.graphics.g7.4xlarge
    # - stream.graphics.g7.8xlarge
    # - stream.graphics.g7.12xlarge
    # - stream.graphics.g7.24xlarge
    # - stream.graphics.g7.48xlarge
    #
    # The following instance types are available for Elastic fleets:
    #
    # - stream.standard.small
    # - stream.standard.medium
    # - stream.standard.large
    # - stream.standard.xlarge
    # - stream.standard.2xlarge
    member instance_type : ::String, "InstanceType", required: true

    # The fleet type.
    #
    # ALWAYS_ON
    #
    # Provides users with instant-on access to their apps. You are charged
    # for all running instances in your fleet, even if no users are
    # streaming apps.
    #
    # ON_DEMAND
    #
    # Provide users with access to applications after they connect, which
    # takes one to two minutes. You are charged for instance streaming when
    # users are connected and a small hourly fee for instances that are not
    # streaming apps.
    member fleet_type : (AWS::AppStream::FleetType | ::String), "FleetType", converter: AWS::AppStream::Converters::FleetType

    # The desired capacity for the fleet. This is not allowed for Elastic
    # fleets. For Elastic fleets, specify MaxConcurrentSessions instead.
    member compute_capacity : AWS::AppStream::ComputeCapacity, "ComputeCapacity"

    # The VPC configuration for the fleet. This is required for Elastic
    # fleets, but not required for other fleet types. Elastic fleets require
    # that you specify at least two subnets in different availability zones.
    member vpc_config : AWS::AppStream::VpcConfig, "VpcConfig"

    # The maximum amount of time that a streaming session can remain active,
    # in seconds. If users are still connected to a streaming instance five
    # minutes before this limit is reached, they are prompted to save any
    # open documents before being disconnected. After this time elapses, the
    # instance is terminated and replaced by a new instance.
    #
    # Specify a value between 600 and 432000.
    member max_user_duration_in_seconds : ::Int32, "MaxUserDurationInSeconds"

    # The amount of time that a streaming session remains active after users
    # disconnect. If users try to reconnect to the streaming session after a
    # disconnection or network interruption within this time interval, they
    # are connected to their previous session. Otherwise, they are connected
    # to a new session with a new streaming instance.
    #
    # Specify a value between 60 and 432000.
    member disconnect_timeout_in_seconds : ::Int32, "DisconnectTimeoutInSeconds"

    # The description to display.
    member description : ::String, "Description"

    # The fleet name to display.
    member display_name : ::String, "DisplayName"

    # Enables or disables default internet access for the fleet.
    member enable_default_internet_access : ::Bool, "EnableDefaultInternetAccess"

    # The name of the directory and organizational unit (OU) to use to join
    # the fleet to a Microsoft Active Directory domain. This is not allowed
    # for Elastic fleets.
    member domain_join_info : AWS::AppStream::DomainJoinInfo, "DomainJoinInfo"

    # The tags to associate with the fleet. A tag is a key-value pair, and
    # the value is optional. For example, Environment=Test. If you do not
    # specify a value, Environment=.
    #
    # If you do not specify a value, the value is set to an empty string.
    #
    # Generally allowed characters are: letters, numbers, and spaces
    # representable in UTF-8, and the following special characters:
    #
    # _ . : / = + \ - @
    #
    # For more information, see [Tagging Your
    # Resources](https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    # The amount of time that users can be idle (inactive) before they are
    # disconnected from their streaming session and the
    # `DisconnectTimeoutInSeconds` time interval begins. Users are notified
    # before they are disconnected due to inactivity. If they try to
    # reconnect to the streaming session before the time interval specified
    # in `DisconnectTimeoutInSeconds` elapses, they are connected to their
    # previous session. Users are considered idle when they stop providing
    # keyboard or mouse input during their streaming session. File uploads
    # and downloads, audio in, audio out, and pixels changing do not qualify
    # as user activity. If users continue to be idle after the time interval
    # in `IdleDisconnectTimeoutInSeconds` elapses, they are disconnected.
    #
    # To prevent users from being disconnected due to inactivity, specify a
    # value of 0. Otherwise, specify a value between 60 and 36000. The
    # default value is 0.
    #
    # **Note:**
    #
    # If you enable this feature, we recommend that you specify a value that
    # corresponds exactly to a whole number of minutes (for example, 60,
    # 120, and 180). If you don't do this, the value is rounded to the
    # nearest minute. For example, if you specify a value of 70, users are
    # disconnected after 1 minute of inactivity. If you specify a value that
    # is at the midpoint between two different minutes, the value is rounded
    # up. For example, if you specify a value of 90, users are disconnected
    # after 2 minutes of inactivity.
    member idle_disconnect_timeout_in_seconds : ::Int32, "IdleDisconnectTimeoutInSeconds"

    # The Amazon Resource Name (ARN) of the IAM role to apply to the fleet.
    # To assume a role, a fleet instance calls the AWS Security Token
    # Service (STS) `AssumeRole` API operation and passes the ARN of the
    # role to use. The operation creates a new session with temporary
    # credentials. WorkSpaces Applications retrieves the temporary
    # credentials and creates the **appstream_machine_role** credential
    # profile on the instance.
    #
    # For more information, see [Using an IAM Role to Grant Permissions to
    # Applications and Scripts Running on WorkSpaces Applications Streaming
    # Instances](https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member iam_role_arn : ::String, "IamRoleArn"

    # The WorkSpaces Applications view that is displayed to your users when
    # they stream from the fleet. When `APP` is specified, only the windows
    # of applications opened by users display. When `DESKTOP` is specified,
    # the standard desktop that is provided by the operating system
    # displays.
    #
    # The default value is `APP`.
    member stream_view : (AWS::AppStream::StreamView | ::String), "StreamView", converter: AWS::AppStream::Converters::StreamView

    # The fleet platform. WINDOWS_SERVER_2019, AMAZON_LINUX2 and
    # UBUNTU_PRO_2404 are supported for Elastic fleets.
    member platform : (AWS::AppStream::PlatformType | ::String), "Platform", converter: AWS::AppStream::Converters::PlatformType

    # The maximum concurrent sessions of the Elastic fleet. This is required
    # for Elastic fleets, and not allowed for other fleet types.
    member max_concurrent_sessions : ::Int32, "MaxConcurrentSessions"

    # The USB device filter strings that specify which USB devices a user
    # can redirect to the fleet streaming session, when using the Windows
    # native client. This is allowed but not required for Elastic fleets.
    member usb_device_filter_strings : ::Array(::String), "UsbDeviceFilterStrings"

    # The S3 location of the session scripts configuration zip file. This
    # only applies to Elastic fleets.
    member session_script_s3_location : AWS::AppStream::S3Location, "SessionScriptS3Location"

    # The maximum number of user sessions on an instance. This only applies
    # to multi-session fleets.
    member max_sessions_per_instance : ::Int32, "MaxSessionsPerInstance"

    # Set to true to disable Instance Metadata Service Version 1 (IMDSv1)
    # and enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
    #
    # **Note:**
    #
    # Starting July 8, 2026, resources default to IMDSv2 only when this
    # parameter is not explicitly set, if the fleet uses a compatible image
    # or is an elastic fleet. A compatible image uses a base image or
    # managed image update released on or after January 16, 2024. Elastic
    # fleets always use compatible base images. To retain IMDSv1 access,
    # explicitly set this parameter to false.
    member disable_imdsv1 : ::Bool, "DisableIMDSV1"

    # The configuration for the root volume of fleet instances. Use this to
    # customize storage capacity from 200 GB up to 500 GB based on your
    # application requirements.
    member root_volume_config : AWS::AppStream::VolumeConfig, "RootVolumeConfig"

    define_shape_methods
  end

  class CreateFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the fleet.
    member fleet : AWS::AppStream::Fleet, "Fleet"

    define_shape_methods
  end

  class CreateImageBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name for the image builder.
    member name : ::String, "Name", required: true

    # The name of the image used to create the image builder.
    member image_name : ::String, "ImageName"

    # The ARN of the public, private, or shared image to use.
    member image_arn : ::String, "ImageArn"

    # **Required.**
    # The instance type to use when launching the image builder. The
    # following instance types are available:
    #
    # - stream.standard.small
    # - stream.standard.medium
    # - stream.standard.large
    # - stream.compute.large
    # - stream.compute.xlarge
    # - stream.compute.2xlarge
    # - stream.compute.4xlarge
    # - stream.compute.8xlarge
    # - stream.memory.large
    # - stream.memory.xlarge
    # - stream.memory.2xlarge
    # - stream.memory.4xlarge
    # - stream.memory.8xlarge
    # - stream.memory.z1d.large
    # - stream.memory.z1d.xlarge
    # - stream.memory.z1d.2xlarge
    # - stream.memory.z1d.3xlarge
    # - stream.memory.z1d.6xlarge
    # - stream.memory.z1d.12xlarge
    # - stream.graphics.g4dn.xlarge
    # - stream.graphics.g4dn.2xlarge
    # - stream.graphics.g4dn.4xlarge
    # - stream.graphics.g4dn.8xlarge
    # - stream.graphics.g4dn.12xlarge
    # - stream.graphics.g4dn.16xlarge
    # - stream.graphics.g5.xlarge
    # - stream.graphics.g5.2xlarge
    # - stream.graphics.g5.4xlarge
    # - stream.graphics.g5.8xlarge
    # - stream.graphics.g5.16xlarge
    # - stream.graphics.g5.12xlarge
    # - stream.graphics.g5.24xlarge
    # - stream.graphics.g6.xlarge
    # - stream.graphics.g6.2xlarge
    # - stream.graphics.g6.4xlarge
    # - stream.graphics.g6.8xlarge
    # - stream.graphics.g6.16xlarge
    # - stream.graphics.g6.12xlarge
    # - stream.graphics.g6.24xlarge
    # - stream.graphics.gr6.4xlarge
    # - stream.graphics.gr6.8xlarge
    # - stream.graphics.g6f.large
    # - stream.graphics.g6f.xlarge
    # - stream.graphics.g6f.2xlarge
    # - stream.graphics.g6f.4xlarge
    # - stream.graphics.gr6f.4xlarge
    # - stream.graphics.g7.2xlarge
    # - stream.graphics.g7.4xlarge
    # - stream.graphics.g7.8xlarge
    # - stream.graphics.g7.12xlarge
    # - stream.graphics.g7.24xlarge
    # - stream.graphics.g7.48xlarge
    member instance_type : ::String, "InstanceType", required: true

    # The description to display.
    member description : ::String, "Description"

    # The image builder name to display.
    member display_name : ::String, "DisplayName"

    # The VPC configuration for the image builder. You can specify only one
    # subnet.
    member vpc_config : AWS::AppStream::VpcConfig, "VpcConfig"

    # The Amazon Resource Name (ARN) of the IAM role to apply to the image
    # builder. To assume a role, the image builder calls the AWS Security
    # Token Service (STS) `AssumeRole` API operation and passes the ARN of
    # the role to use. The operation creates a new session with temporary
    # credentials. WorkSpaces Applications retrieves the temporary
    # credentials and creates the **appstream_machine_role** credential
    # profile on the instance.
    #
    # For more information, see [Using an IAM Role to Grant Permissions to
    # Applications and Scripts Running on WorkSpaces Applications Streaming
    # Instances](https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member iam_role_arn : ::String, "IamRoleArn"

    # Enables or disables default internet access for the image builder.
    member enable_default_internet_access : ::Bool, "EnableDefaultInternetAccess"

    # The name of the directory and organizational unit (OU) to use to join
    # the image builder to a Microsoft Active Directory domain.
    member domain_join_info : AWS::AppStream::DomainJoinInfo, "DomainJoinInfo"

    # The version of the WorkSpaces Applications agent to use for this image
    # builder. To use the latest version of the WorkSpaces Applications
    # agent, specify [LATEST].
    member appstream_agent_version : ::String, "AppstreamAgentVersion"

    # The tags to associate with the image builder. A tag is a key-value
    # pair, and the value is optional. For example, Environment=Test. If you
    # do not specify a value, Environment=.
    #
    # Generally allowed characters are: letters, numbers, and spaces
    # representable in UTF-8, and the following special characters:
    #
    # _ . : / = + \ - @
    #
    # If you do not specify a value, the value is set to an empty string.
    #
    # For more information about tags, see [Tagging Your
    # Resources](https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    # The list of interface VPC endpoint (interface endpoint) objects.
    # Administrators can connect to the image builder only through the
    # specified endpoints.
    member access_endpoints : ::Array(AWS::AppStream::AccessEndpoint), "AccessEndpoints"

    # The configuration for the root volume of the image builder. Use this
    # to customize storage capacity from 200 GB up to 500 GB based on your
    # application installation requirements.
    member root_volume_config : AWS::AppStream::VolumeConfig, "RootVolumeConfig"

    # Set to true to disable Instance Metadata Service Version 1 (IMDSv1)
    # and enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
    #
    # **Note:**
    #
    # Starting July 8, 2026, resources created with compatible images
    # default to IMDSv2 only when this parameter is not explicitly set. A
    # compatible image uses a base image or managed image update released on
    # or after January 16, 2024. To retain IMDSv1 access, explicitly set
    # this parameter to false.
    member disable_imdsv1 : ::Bool, "DisableIMDSV1"

    # The list of license included applications to install on the image
    # builder during creation.
    #
    # Possible values include the following:
    #
    # - Microsoft_Office_2021_LTSC_Professional_Plus_32Bit
    # - Microsoft_Office_2021_LTSC_Professional_Plus_64Bit
    # - Microsoft_Office_2024_LTSC_Professional_Plus_32Bit
    # - Microsoft_Office_2024_LTSC_Professional_Plus_64Bit
    # - Microsoft_Visio_2021_LTSC_Professional_32Bit
    # - Microsoft_Visio_2021_LTSC_Professional_64Bit
    # - Microsoft_Visio_2024_LTSC_Professional_32Bit
    # - Microsoft_Visio_2024_LTSC_Professional_64Bit
    # - Microsoft_Project_2021_Professional_32Bit
    # - Microsoft_Project_2021_Professional_64Bit
    # - Microsoft_Project_2024_Professional_32Bit
    # - Microsoft_Project_2024_Professional_64Bit
    # - Microsoft_Office_2021_LTSC_Standard_32Bit
    # - Microsoft_Office_2021_LTSC_Standard_64Bit
    # - Microsoft_Office_2024_LTSC_Standard_32Bit
    # - Microsoft_Office_2024_LTSC_Standard_64Bit
    # - Microsoft_Visio_2021_LTSC_Standard_32Bit
    # - Microsoft_Visio_2021_LTSC_Standard_64Bit
    # - Microsoft_Visio_2024_LTSC_Standard_32Bit
    # - Microsoft_Visio_2024_LTSC_Standard_64Bit
    # - Microsoft_Project_2021_Standard_32Bit
    # - Microsoft_Project_2021_Standard_64Bit
    # - Microsoft_Project_2024_Standard_32Bit
    # - Microsoft_Project_2024_Standard_64Bit
    member softwares_to_install : ::Array(::String), "SoftwaresToInstall"

    # The list of license included applications to uninstall from the image
    # builder during creation.
    #
    # Possible values include the following:
    #
    # - Microsoft_Office_2021_LTSC_Professional_Plus_32Bit
    # - Microsoft_Office_2021_LTSC_Professional_Plus_64Bit
    # - Microsoft_Office_2024_LTSC_Professional_Plus_32Bit
    # - Microsoft_Office_2024_LTSC_Professional_Plus_64Bit
    # - Microsoft_Visio_2021_LTSC_Professional_32Bit
    # - Microsoft_Visio_2021_LTSC_Professional_64Bit
    # - Microsoft_Visio_2024_LTSC_Professional_32Bit
    # - Microsoft_Visio_2024_LTSC_Professional_64Bit
    # - Microsoft_Project_2021_Professional_32Bit
    # - Microsoft_Project_2021_Professional_64Bit
    # - Microsoft_Project_2024_Professional_32Bit
    # - Microsoft_Project_2024_Professional_64Bit
    # - Microsoft_Office_2021_LTSC_Standard_32Bit
    # - Microsoft_Office_2021_LTSC_Standard_64Bit
    # - Microsoft_Office_2024_LTSC_Standard_32Bit
    # - Microsoft_Office_2024_LTSC_Standard_64Bit
    # - Microsoft_Visio_2021_LTSC_Standard_32Bit
    # - Microsoft_Visio_2021_LTSC_Standard_64Bit
    # - Microsoft_Visio_2024_LTSC_Standard_32Bit
    # - Microsoft_Visio_2024_LTSC_Standard_64Bit
    # - Microsoft_Project_2021_Standard_32Bit
    # - Microsoft_Project_2021_Standard_64Bit
    # - Microsoft_Project_2024_Standard_32Bit
    # - Microsoft_Project_2024_Standard_64Bit
    member softwares_to_uninstall : ::Array(::String), "SoftwaresToUninstall"

    # The configuration for agent access on the image builder. If specified,
    # agent access is enabled for the image builder.
    member agent_access_config : AWS::AppStream::ImageBuilderAgentAccessConfig, "AgentAccessConfig"

    define_shape_methods
  end

  class CreateImageBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the image builder.
    member image_builder : AWS::AppStream::ImageBuilder, "ImageBuilder"

    define_shape_methods
  end

  class CreateImageBuilderStreamingURLRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the image builder.
    member name : ::String, "Name", required: true

    # The time that the streaming URL will be valid, in seconds. Specify a
    # value between 1 and 604800 seconds. The default is 3600 seconds.
    member validity : ::Int64, "Validity"

    define_shape_methods
  end

  class CreateImageBuilderStreamingURLResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The URL to start the WorkSpaces Applications streaming session.
    member streaming_url : ::String, "StreamingURL"

    # The elapsed time, in seconds after the Unix epoch, when this URL
    # expires.
    member expires : ::Time, "Expires", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " streaming_url="
      io << "[REDACTED]"
      io << ", expires="
      @expires.inspect(io)
      io << ">"
    end
  end

  class CreateImportedImageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name for the imported image. The name must be between 1 and
    # 100 characters and can contain letters, numbers, underscores, periods,
    # and hyphens.
    member name : ::String, "Name", required: true

    # The ID of the EC2 AMI to import.
    member source_ami_id : ::String, "SourceAmiId"

    # The ID of the Workspaces Image to import.
    member workspace_image_id : ::String, "WorkspaceImageId"

    # The ARN of the IAM role that allows WorkSpaces Applications to access
    # your AMI. The role must have permissions to modify image attributes
    # and describe images, with a trust relationship allowing
    # appstream.amazonaws.com to assume the role.
    member iam_role_arn : ::String, "IamRoleArn"

    # An optional description for the imported image. The description must
    # match approved regex patterns and can be up to 256 characters.
    member description : ::String, "Description"

    # An optional display name for the imported image. The display name must
    # match approved regex patterns and can be up to 100 characters.
    member display_name : ::String, "DisplayName"

    # The tags to apply to the imported image. Tags help you organize and
    # manage your WorkSpaces Applications resources.
    member tags : ::Hash(::String, ::String), "Tags"

    # Configuration for runtime validation of the imported image. When
    # specified, WorkSpaces Applications provisions an instance to test
    # streaming functionality, which helps ensure the image is suitable for
    # use.
    member runtime_validation_config : AWS::AppStream::RuntimeValidationConfig, "RuntimeValidationConfig"

    # The version of the WorkSpaces Applications agent to use for the
    # imported image. Choose CURRENT_LATEST to use the agent version
    # available at the time of import, or ALWAYS_LATEST to automatically
    # update to the latest agent version when new versions are released.
    member agent_software_version : (AWS::AppStream::AgentSoftwareVersion | ::String), "AgentSoftwareVersion", converter: AWS::AppStream::Converters::AgentSoftwareVersion

    # Configuration for the application catalog of the imported image. This
    # allows you to specify applications available for streaming, including
    # their paths, icons, and launch parameters. This field contains
    # sensitive data.
    member app_catalog_config : ::Array(AWS::AppStream::ApplicationConfig), "AppCatalogConfig"

    # When set to true, performs validation checks without actually creating
    # the imported image. Use this to verify your configuration before
    # executing the actual import operation.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", source_ami_id="
      @source_ami_id.inspect(io)
      io << ", workspace_image_id="
      @workspace_image_id.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", runtime_validation_config="
      @runtime_validation_config.inspect(io)
      io << ", agent_software_version="
      @agent_software_version.inspect(io)
      io << ", app_catalog_config="
      io << "[REDACTED]"
      io << ", dry_run="
      @dry_run.inspect(io)
      io << ">"
    end
  end

  class CreateImportedImageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the image.
    member image : AWS::AppStream::Image, "Image"

    define_shape_methods
  end

  class CreateStackRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack.
    member name : ::String, "Name", required: true

    # The description to display.
    member description : ::String, "Description"

    # The stack name to display.
    member display_name : ::String, "DisplayName"

    # The storage connectors to enable.
    member storage_connectors : ::Array(AWS::AppStream::StorageConnector), "StorageConnectors"

    # The URL that users are redirected to after their streaming session
    # ends.
    member redirect_url : ::String, "RedirectURL"

    # The URL that users are redirected to after they click the Send
    # Feedback link. If no URL is specified, no Send Feedback link is
    # displayed.
    member feedback_url : ::String, "FeedbackURL"

    # The actions that are enabled or disabled for users during their
    # streaming sessions. By default, these actions are enabled.
    member user_settings : ::Array(AWS::AppStream::UserSetting), "UserSettings"

    # The persistent application settings for users of a stack. When these
    # settings are enabled, changes that users make to applications and
    # Windows settings are automatically saved after each session and
    # applied to the next session.
    member application_settings : AWS::AppStream::ApplicationSettings, "ApplicationSettings"

    # The tags to associate with the stack. A tag is a key-value pair, and
    # the value is optional. For example, Environment=Test. If you do not
    # specify a value, Environment=.
    #
    # If you do not specify a value, the value is set to an empty string.
    #
    # Generally allowed characters are: letters, numbers, and spaces
    # representable in UTF-8, and the following special characters:
    #
    # _ . : / = + \ - @
    #
    # For more information about tags, see [Tagging Your
    # Resources](https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    # The list of interface VPC endpoint (interface endpoint) objects. Users
    # of the stack can connect to WorkSpaces Applications only through the
    # specified endpoints.
    member access_endpoints : ::Array(AWS::AppStream::AccessEndpoint), "AccessEndpoints"

    # The domains where WorkSpaces Applications streaming sessions can be
    # embedded in an iframe. You must approve the domains that you want to
    # host embedded WorkSpaces Applications streaming sessions.
    member embed_host_domains : ::Array(::String), "EmbedHostDomains"

    # The streaming protocol you want your stack to prefer. This can be UDP
    # or TCP. Currently, UDP is only supported in the Windows native client.
    member streaming_experience_settings : AWS::AppStream::StreamingExperienceSettings, "StreamingExperienceSettings"

    # Configuration for bidirectional URL redirection between the streaming
    # session and the local client. Use HostToClient to redirect URLs from
    # the remote desktop to the local browser.
    member content_redirection : AWS::AppStream::ContentRedirection, "ContentRedirection"

    # Configuration for WebAuthn redirection between the streaming session
    # and the user's local device. Use ProcessCompatibilityList to specify
    # which processes can use WebAuthn redirection on Windows fleets.
    member web_authn_redirection : AWS::AppStream::WebAuthnRedirection, "WebAuthnRedirection"

    # The configuration for agent access on the stack. If specified, agent
    # access is enabled for the stack.
    member agent_access_config : AWS::AppStream::AgentAccessConfig, "AgentAccessConfig"

    # Specifies whether users' cloud storage authentication persists across
    # streaming sessions. When you specify FORCE_REAUTHENTICATION,
    # WorkSpaces Applications removes the stored authentication for the
    # stack's OneDrive and Google Drive connectors when a user's session
    # ends. The user links their cloud storage again on their next session.
    # The default is REUSE_CREDENTIALS.
    member storage_connector_authentication : (AWS::AppStream::StorageConnectorAuthentication | ::String), "StorageConnectorAuthentication", converter: AWS::AppStream::Converters::StorageConnectorAuthentication

    # The network optimization configuration for the stack. If you omit this
    # parameter, the AWS default applies. The AWS default is currently
    # disabled.
    member network_optimizer_configuration : AWS::AppStream::NetworkOptimizerConfiguration, "NetworkOptimizerConfiguration"

    define_shape_methods
  end

  class CreateStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the stack.
    member stack : AWS::AppStream::Stack, "Stack"

    define_shape_methods
  end

  class CreateStreamingURLRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack.
    member stack_name : ::String, "StackName", required: true

    # **Required.**
    # The name of the fleet.
    member fleet_name : ::String, "FleetName", required: true

    # **Required.**
    # The identifier of the user.
    member user_id : ::String, "UserId", required: true

    # The name of the application to launch after the session starts. This
    # is the name that you specified as **Name** in the Image Assistant. If
    # your fleet is enabled for the **Desktop** stream view, you can also
    # choose to launch directly to the operating system desktop. To do so,
    # specify **Desktop**.
    member application_id : ::String, "ApplicationId"

    # The time that the streaming URL will be valid, in seconds. Specify a
    # value between 1 and 604800 seconds. The default is 60 seconds.
    member validity : ::Int64, "Validity"

    # The session context. For more information, see [Session
    # Context](https://docs.aws.amazon.com/appstream2/latest/developerguide/managing-stacks-fleets.html#managing-stacks-fleets-parameters)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member session_context : ::String, "SessionContext"

    define_shape_methods
  end

  class CreateStreamingURLResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The URL to start the WorkSpaces Applications streaming session.
    member streaming_url : ::String, "StreamingURL"

    # The elapsed time, in seconds after the Unix epoch, when this URL
    # expires.
    member expires : ::Time, "Expires", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " streaming_url="
      io << "[REDACTED]"
      io << ", expires="
      @expires.inspect(io)
      io << ">"
    end
  end

  class CreateThemeForStackRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack for the theme.
    member stack_name : ::String, "StackName", required: true

    # The links that are displayed in the footer of the streaming
    # application catalog page. These links are helpful resources for users,
    # such as the organization's IT support and product marketing sites.
    member footer_links : ::Array(AWS::AppStream::ThemeFooterLink), "FooterLinks"

    # **Required.**
    # The title that is displayed at the top of the browser tab during
    # users' application streaming sessions.
    member title_text : ::String, "TitleText", required: true

    # **Required.**
    # The color theme that is applied to website links, text, and buttons.
    # These colors are also applied as accents in the background for the
    # streaming application catalog page.
    member theme_styling : (AWS::AppStream::ThemeStyling | ::String), "ThemeStyling", converter: AWS::AppStream::Converters::ThemeStyling, required: true

    # **Required.**
    # The organization logo that appears on the streaming application
    # catalog page.
    member organization_logo_s3_location : AWS::AppStream::S3Location, "OrganizationLogoS3Location", required: true

    # **Required.**
    # The S3 location of the favicon. The favicon enables users to recognize
    # their application streaming site in a browser full of tabs or
    # bookmarks. It is displayed at the top of the browser tab for the
    # application streaming site during users' streaming sessions.
    member favicon_s3_location : AWS::AppStream::S3Location, "FaviconS3Location", required: true

    define_shape_methods
  end

  class CreateThemeForStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The theme object that contains the metadata of the custom branding.
    member theme : AWS::AppStream::Theme, "Theme"

    define_shape_methods
  end

  class CreateUpdatedImageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the image to update.
    member existing_image_name : ::String, "existingImageName", required: true

    # **Required.**
    # The name of the new image. The name must be unique within the AWS
    # account and Region.
    member new_image_name : ::String, "newImageName", required: true

    # The description to display for the new image.
    member new_image_description : ::String, "newImageDescription"

    # The name to display for the new image.
    member new_image_display_name : ::String, "newImageDisplayName"

    # The tags to associate with the new image. A tag is a key-value pair,
    # and the value is optional. For example, Environment=Test. If you do
    # not specify a value, Environment=.
    #
    # Generally allowed characters are: letters, numbers, and spaces
    # representable in UTF-8, and the following special characters:
    #
    # _ . : / = + \ - @
    #
    # If you do not specify a value, the value is set to an empty string.
    #
    # For more information about tags, see [Tagging Your
    # Resources](https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member new_image_tags : ::Hash(::String, ::String), "newImageTags"

    # Indicates whether to display the status of image update availability
    # before WorkSpaces Applications initiates the process of creating a new
    # updated image. If this value is set to `true`, WorkSpaces Applications
    # displays whether image updates are available. If this value is set to
    # `false`, WorkSpaces Applications initiates the process of creating a
    # new updated image without displaying whether image updates are
    # available.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  class CreateUpdatedImageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the image.
    member image : AWS::AppStream::Image, "image"

    # Indicates whether a new image can be created.
    member can_update_image : ::Bool, "canUpdateImage"

    define_shape_methods
  end

  class CreateUsageReportSubscriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class CreateUsageReportSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon S3 bucket where generated reports are stored.
    #
    # If you enabled on-instance session scripts and Amazon S3 logging for
    # your session script configuration, WorkSpaces Applications created an
    # S3 bucket to store the script output. The bucket is unique to your
    # account and Region. When you enable usage reporting in this case,
    # WorkSpaces Applications uses the same bucket to store your usage
    # reports. If you haven't already enabled on-instance session scripts,
    # when you enable usage reports, WorkSpaces Applications creates a new
    # S3 bucket.
    member s3_bucket_name : ::String, "S3BucketName"

    # The schedule for generating usage reports.
    member schedule : (AWS::AppStream::UsageReportSchedule | ::String), "Schedule", converter: AWS::AppStream::Converters::UsageReportSchedule

    define_shape_methods
  end

  class CreateUserRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The email address of the user.
    #
    # **Note:**
    #
    # Users' email addresses are case-sensitive. During login, if they
    # specify an email address that doesn't use the same capitalization as
    # the email address specified when their user pool account was created,
    # a "user does not exist" error message displays.
    member user_name : ::String, "UserName", required: true

    # The action to take for the welcome email that is sent to a user after
    # the user is created in the user pool. If you specify SUPPRESS, no
    # email is sent. If you specify RESEND, do not specify the first name or
    # last name of the user. If the value is null, the email is sent.
    #
    # **Note:**
    #
    # The temporary password in the welcome email is valid for only 7 days.
    # If users don’t set their passwords within 7 days, you must send them
    # a new welcome email.
    member message_action : (AWS::AppStream::MessageAction | ::String), "MessageAction", converter: AWS::AppStream::Converters::MessageAction

    # The first name, or given name, of the user.
    member first_name : ::String, "FirstName"

    # The last name, or surname, of the user.
    member last_name : ::String, "LastName"

    # **Required.**
    # The authentication type for the user. You must specify USERPOOL.
    member authentication_type : (AWS::AppStream::AuthenticationType | ::String), "AuthenticationType", converter: AWS::AppStream::Converters::AuthenticationType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_name="
      io << "[REDACTED]"
      io << ", message_action="
      @message_action.inspect(io)
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ">"
    end
  end

  class CreateUserResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteAppBlockBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the app block builder.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteAppBlockBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteAppBlockRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the app block.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteAppBlockResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the application.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteDirectoryConfigRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the directory configuration.
    member directory_name : ::String, "DirectoryName", required: true

    define_shape_methods
  end

  class DeleteDirectoryConfigResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteEntitlementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the entitlement.
    member name : ::String, "Name", required: true

    # **Required.**
    # The name of the stack with which the entitlement is associated.
    member stack_name : ::String, "StackName", required: true

    define_shape_methods
  end

  class DeleteEntitlementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the fleet.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteImageBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the image builder.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteImageBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the image builder.
    member image_builder : AWS::AppStream::ImageBuilder, "ImageBuilder"

    define_shape_methods
  end

  class DeleteImagePermissionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the private image.
    member name : ::String, "Name", required: true

    # **Required.**
    # The 12-digit identifier of the AWS account for which to delete image
    # permissions.
    member shared_account_id : ::String, "SharedAccountId", required: true

    define_shape_methods
  end

  class DeleteImagePermissionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteImageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the image.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteImageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the image.
    member image : AWS::AppStream::Image, "Image"

    define_shape_methods
  end

  class DeleteStackRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteThemeForStackRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack for the theme.
    member stack_name : ::String, "StackName", required: true

    define_shape_methods
  end

  class DeleteThemeForStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteUsageReportSubscriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteUsageReportSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteUserRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The email address of the user.
    #
    # **Note:**
    #
    # Users' email addresses are case-sensitive.
    member user_name : ::String, "UserName", required: true

    # **Required.**
    # The authentication type for the user. You must specify USERPOOL.
    member authentication_type : (AWS::AppStream::AuthenticationType | ::String), "AuthenticationType", converter: AWS::AppStream::Converters::AuthenticationType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_name="
      io << "[REDACTED]"
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ">"
    end
  end

  class DeleteUserResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeAppBlockBuilderAppBlockAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the app block.
    member app_block_arn : ::String, "AppBlockArn"

    # The name of the app block builder.
    member app_block_builder_name : ::String, "AppBlockBuilderName"

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAppBlockBuilderAppBlockAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # This list of app block builders associated with app blocks.
    member app_block_builder_app_block_associations : ::Array(AWS::AppStream::AppBlockBuilderAppBlockAssociation), "AppBlockBuilderAppBlockAssociations"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAppBlockBuildersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The names of the app block builders.
    member names : ::Array(::String), "Names"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    # The maximum size of each page of results. The maximum value is 25.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeAppBlockBuildersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list that describes one or more app block builders.
    member app_block_builders : ::Array(AWS::AppStream::AppBlockBuilder), "AppBlockBuilders"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAppBlocksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARNs of the app blocks.
    member arns : ::Array(::String), "Arns"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeAppBlocksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The app blocks in the list.
    member app_blocks : ::Array(AWS::AppStream::AppBlock), "AppBlocks"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAppLicenseUsageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Billing period for the usage record.
    #
    # Specify the value in *yyyy-mm* format. For example, for August 2025,
    # use *2025-08*.
    member billing_period : ::String, "BillingPeriod", required: true

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # Token for pagination of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAppLicenseUsageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Collection of license usage records.
    member app_license_usages : ::Array(AWS::AppStream::AdminAppLicenseUsageRecord), "AppLicenseUsages"

    # Token for pagination of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeApplicationFleetAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the fleet.
    member fleet_name : ::String, "FleetName"

    # The ARN of the application.
    member application_arn : ::String, "ApplicationArn"

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeApplicationFleetAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The application fleet associations in the list.
    member application_fleet_associations : ::Array(AWS::AppStream::ApplicationFleetAssociation), "ApplicationFleetAssociations"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeApplicationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARNs for the applications.
    member arns : ::Array(::String), "Arns"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeApplicationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The applications in the list.
    member applications : ::Array(AWS::AppStream::Application), "Applications"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDirectoryConfigsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The directory names.
    member directory_names : ::Array(::String), "DirectoryNames"

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDirectoryConfigsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the directory configurations. Note that although the
    # response syntax in this topic includes the account password, this
    # password is not returned in the actual response.
    member directory_configs : ::Array(AWS::AppStream::DirectoryConfig), "DirectoryConfigs"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_configs="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeEntitlementsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the entitlement.
    member name : ::String, "Name"

    # **Required.**
    # The name of the stack with which the entitlement is associated.
    member stack_name : ::String, "StackName", required: true

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeEntitlementsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The entitlements.
    member entitlements : ::Array(AWS::AppStream::Entitlement), "Entitlements"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The names of the fleets to describe.
    member names : ::Array(::String), "Names"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the fleets.
    member fleets : ::Array(AWS::AppStream::Fleet), "Fleets"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeImageBuildersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The names of the image builders to describe.
    member names : ::Array(::String), "Names"

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeImageBuildersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the image builders.
    member image_builders : ::Array(AWS::AppStream::ImageBuilder), "ImageBuilders"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeImagePermissionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the private image for which to describe permissions. The
    # image must be one that you own.
    member name : ::String, "Name", required: true

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    # The 12-digit identifier of one or more AWS accounts with which the
    # image is shared.
    member shared_aws_account_ids : ::Array(::String), "SharedAwsAccountIds"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeImagePermissionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the private image.
    member name : ::String, "Name"

    # The permissions for a private image that you own.
    member shared_image_permissions_list : ::Array(AWS::AppStream::SharedImagePermissions), "SharedImagePermissionsList"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeImagesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The names of the public or private images to describe.
    member names : ::Array(::String), "Names"

    # The ARNs of the public, private, and shared images to describe.
    member arns : ::Array(::String), "Arns"

    # The type of image (public, private, or shared) to describe.
    member type_ : (AWS::AppStream::VisibilityType | ::String), "Type", converter: AWS::AppStream::Converters::VisibilityType

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeImagesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the images.
    member images : ::Array(AWS::AppStream::Image), "Images"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSessionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack. This value is case-sensitive.
    member stack_name : ::String, "StackName", required: true

    # **Required.**
    # The name of the fleet. This value is case-sensitive.
    member fleet_name : ::String, "FleetName", required: true

    # The user identifier (ID). If you specify a user ID, you must also
    # specify the authentication type.
    member user_id : ::String, "UserId"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    # The size of each page of results. The default value is 20 and the
    # maximum value is 50.
    member limit : ::Int32, "Limit"

    # The authentication method. Specify `API` for a user authenticated
    # using a streaming URL or `SAML` for a SAML federated user. The default
    # is to authenticate users using a streaming URL.
    member authentication_type : (AWS::AppStream::AuthenticationType | ::String), "AuthenticationType", converter: AWS::AppStream::Converters::AuthenticationType

    # The identifier for the instance hosting the session.
    member instance_id : ::String, "InstanceId"

    define_shape_methods
  end

  class DescribeSessionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the streaming sessions.
    member sessions : ::Array(AWS::AppStream::Session), "Sessions"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSoftwareAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource to describe software associations. Possible
    # resources are Image and ImageBuilder.
    member associated_resource : ::String, "AssociatedResource", required: true

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSoftwareAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the resource to describe software associations.
    member associated_resource : ::String, "AssociatedResource"

    # Collection of license included applications association details
    # including:
    #
    # - License included application name and version information
    # - Deployment status (SoftwareDeploymentStatus enum)
    # - Error details for failed deployments
    # - Association timestamps
    member software_associations : ::Array(AWS::AppStream::SoftwareAssociations), "SoftwareAssociations"

    # The pagination token to use to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeStacksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The names of the stacks to describe.
    member names : ::Array(::String), "Names"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeStacksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the stacks.
    member stacks : ::Array(AWS::AppStream::Stack), "Stacks"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeThemeForStackRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack for the theme.
    member stack_name : ::String, "StackName", required: true

    define_shape_methods
  end

  class DescribeThemeForStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The theme object that contains the metadata of the custom branding.
    member theme : AWS::AppStream::Theme, "Theme"

    define_shape_methods
  end

  class DescribeUsageReportSubscriptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeUsageReportSubscriptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the usage report subscription.
    member usage_report_subscriptions : ::Array(AWS::AppStream::UsageReportSubscription), "UsageReportSubscriptions"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeUserStackAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the stack that is associated with the user.
    member stack_name : ::String, "StackName"

    # The email address of the user who is associated with the stack.
    #
    # **Note:**
    #
    # Users' email addresses are case-sensitive.
    member user_name : ::String, "UserName"

    # The authentication type for the user who is associated with the stack.
    # You must specify USERPOOL.
    member authentication_type : (AWS::AppStream::AuthenticationType | ::String), "AuthenticationType", converter: AWS::AppStream::Converters::AuthenticationType

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stack_name="
      @stack_name.inspect(io)
      io << ", user_name="
      io << "[REDACTED]"
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeUserStackAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The UserStackAssociation objects.
    member user_stack_associations : ::Array(AWS::AppStream::UserStackAssociation), "UserStackAssociations"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_stack_associations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeUsersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The authentication type for the users in the user pool to describe.
    # You must specify USERPOOL.
    member authentication_type : (AWS::AppStream::AuthenticationType | ::String), "AuthenticationType", converter: AWS::AppStream::Converters::AuthenticationType, required: true

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeUsersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about users in the user pool.
    member users : ::Array(AWS::AppStream::User), "Users"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " users="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Describes the configuration information required to join fleets and
  # image builders to Microsoft Active Directory domains.
  class DirectoryConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The fully qualified name of the directory (for example,
    # corp.example.com).
    member directory_name : ::String, "DirectoryName", required: true

    # The distinguished names of the organizational units for computer
    # accounts.
    member organizational_unit_distinguished_names : ::Array(::String), "OrganizationalUnitDistinguishedNames"

    # The credentials for the service account used by the fleet or image
    # builder to connect to the directory.
    member service_account_credentials : AWS::AppStream::ServiceAccountCredentials, "ServiceAccountCredentials"

    # The time the directory configuration was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The certificate-based authentication properties used to authenticate
    # SAML 2.0 Identity Provider (IdP) user identities to Active Directory
    # domain-joined streaming instances. Fallback is turned on by default
    # when certificate-based authentication is **Enabled** . Fallback allows
    # users to log in using their AD domain password if certificate-based
    # authentication is unsuccessful, or to unlock a desktop lock screen.
    # **Enabled_no_directory_login_fallback** enables certificate-based
    # authentication, but does not allow users to log in using their AD
    # domain password. Users will be disconnected to re-authenticate using
    # certificates.
    member certificate_based_auth_properties : AWS::AppStream::CertificateBasedAuthProperties, "CertificateBasedAuthProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_name="
      @directory_name.inspect(io)
      io << ", organizational_unit_distinguished_names="
      @organizational_unit_distinguished_names.inspect(io)
      io << ", service_account_credentials="
      io << "[REDACTED]"
      io << ", created_time="
      @created_time.inspect(io)
      io << ", certificate_based_auth_properties="
      @certificate_based_auth_properties.inspect(io)
      io << ">"
    end
  end

  class DisableUserRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The email address of the user.
    #
    # **Note:**
    #
    # Users' email addresses are case-sensitive.
    member user_name : ::String, "UserName", required: true

    # **Required.**
    # The authentication type for the user. You must specify USERPOOL.
    member authentication_type : (AWS::AppStream::AuthenticationType | ::String), "AuthenticationType", converter: AWS::AppStream::Converters::AuthenticationType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_name="
      io << "[REDACTED]"
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ">"
    end
  end

  class DisableUserResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateAppBlockBuilderAppBlockRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the app block.
    member app_block_arn : ::String, "AppBlockArn", required: true

    # **Required.**
    # The name of the app block builder.
    member app_block_builder_name : ::String, "AppBlockBuilderName", required: true

    define_shape_methods
  end

  class DisassociateAppBlockBuilderAppBlockResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateApplicationFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the fleet.
    member fleet_name : ::String, "FleetName", required: true

    # **Required.**
    # The ARN of the application.
    member application_arn : ::String, "ApplicationArn", required: true

    define_shape_methods
  end

  class DisassociateApplicationFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateApplicationFromEntitlementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack with which the entitlement is associated.
    member stack_name : ::String, "StackName", required: true

    # **Required.**
    # The name of the entitlement.
    member entitlement_name : ::String, "EntitlementName", required: true

    # **Required.**
    # The identifier of the application to remove from the entitlement.
    member application_identifier : ::String, "ApplicationIdentifier", required: true

    define_shape_methods
  end

  class DisassociateApplicationFromEntitlementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the fleet.
    member fleet_name : ::String, "FleetName", required: true

    # **Required.**
    # The name of the stack.
    member stack_name : ::String, "StackName", required: true

    define_shape_methods
  end

  class DisassociateFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateSoftwareFromImageBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the target image builder instance.
    member image_builder_name : ::String, "ImageBuilderName", required: true

    # **Required.**
    # The list of license included applications to disassociate from the
    # image builder.
    #
    # Possible values include the following:
    #
    # - Microsoft_Office_2021_LTSC_Professional_Plus_32Bit
    # - Microsoft_Office_2021_LTSC_Professional_Plus_64Bit
    # - Microsoft_Office_2024_LTSC_Professional_Plus_32Bit
    # - Microsoft_Office_2024_LTSC_Professional_Plus_64Bit
    # - Microsoft_Visio_2021_LTSC_Professional_32Bit
    # - Microsoft_Visio_2021_LTSC_Professional_64Bit
    # - Microsoft_Visio_2024_LTSC_Professional_32Bit
    # - Microsoft_Visio_2024_LTSC_Professional_64Bit
    # - Microsoft_Project_2021_Professional_32Bit
    # - Microsoft_Project_2021_Professional_64Bit
    # - Microsoft_Project_2024_Professional_32Bit
    # - Microsoft_Project_2024_Professional_64Bit
    # - Microsoft_Office_2021_LTSC_Standard_32Bit
    # - Microsoft_Office_2021_LTSC_Standard_64Bit
    # - Microsoft_Office_2024_LTSC_Standard_32Bit
    # - Microsoft_Office_2024_LTSC_Standard_64Bit
    # - Microsoft_Visio_2021_LTSC_Standard_32Bit
    # - Microsoft_Visio_2021_LTSC_Standard_64Bit
    # - Microsoft_Visio_2024_LTSC_Standard_32Bit
    # - Microsoft_Visio_2024_LTSC_Standard_64Bit
    # - Microsoft_Project_2021_Standard_32Bit
    # - Microsoft_Project_2021_Standard_64Bit
    # - Microsoft_Project_2024_Standard_32Bit
    # - Microsoft_Project_2024_Standard_64Bit
    member software_names : ::Array(::String), "SoftwareNames", required: true

    define_shape_methods
  end

  class DisassociateSoftwareFromImageBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Describes the configuration information required to join fleets and
  # image builders to Microsoft Active Directory domains.
  class DomainJoinInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The fully qualified name of the directory (for example,
    # corp.example.com).
    member directory_name : ::String, "DirectoryName"

    # The distinguished name of the organizational unit for computer
    # accounts.
    member organizational_unit_distinguished_name : ::String, "OrganizationalUnitDistinguishedName"

    define_shape_methods
  end

  class DrainSessionInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the streaming session.
    member session_id : ::String, "SessionId", required: true

    define_shape_methods
  end

  class DrainSessionInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct DryRunOperationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The exception that is thrown when a dry run operation is requested. This
  # indicates that the validation checks have been performed successfully,
  # but no actual resources were created or modified.
  class DryRunOperationException < ServiceError
    cbor_error DryRunOperationExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::DynamicAppProvidersEnabled, DynamicAppProvidersEnabled,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class EnableUserRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The email address of the user.
    #
    # **Note:**
    #
    # Users' email addresses are case-sensitive. During login, if they
    # specify an email address that doesn't use the same capitalization as
    # the email address specified when their user pool account was created,
    # a "user does not exist" error message displays.
    member user_name : ::String, "UserName", required: true

    # **Required.**
    # The authentication type for the user. You must specify USERPOOL.
    member authentication_type : (AWS::AppStream::AuthenticationType | ::String), "AuthenticationType", converter: AWS::AppStream::Converters::AuthenticationType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_name="
      io << "[REDACTED]"
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ">"
    end
  end

  class EnableUserResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The application associated to an entitlement. Access is controlled based
  # on user attributes.
  class EntitledApplication
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the application.
    member application_identifier : ::String, "ApplicationIdentifier", required: true

    define_shape_methods
  end

  # Specifies an entitlement. Entitlements control access to specific
  # applications within a stack, based on user attributes. Entitlements
  # apply to SAML 2.0 federated user identities. WorkSpaces Applications
  # user pool and streaming URL users are entitled to all applications in a
  # stack. Entitlements don't apply to the desktop stream view application,
  # or to applications managed by a dynamic app provider using the Dynamic
  # Application Framework.
  class Entitlement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the entitlement.
    member name : ::String, "Name", required: true

    # **Required.**
    # The name of the stack with which the entitlement is associated.
    member stack_name : ::String, "StackName", required: true

    # The description of the entitlement.
    member description : ::String, "Description"

    # **Required.**
    # Specifies whether all or selected apps are entitled.
    member app_visibility : (AWS::AppStream::AppVisibility | ::String), "AppVisibility", converter: AWS::AppStream::Converters::AppVisibility, required: true

    # **Required.**
    # The attributes of the entitlement.
    member attributes : ::Array(AWS::AppStream::EntitlementAttribute), "Attributes", required: true

    # The time when the entitlement was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the entitlement was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct EntitlementAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The entitlement already exists.
  class EntitlementAlreadyExistsException < ServiceError
    cbor_error EntitlementAlreadyExistsExceptionPayload, message: message
  end

  # An attribute associated with an entitlement. Application entitlements
  # work by matching a supported SAML 2.0 attribute name to a value when a
  # user identity federates to a WorkSpaces Applications SAML application.
  class EntitlementAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A supported AWS IAM SAML `PrincipalTag` attribute that is matched to
    # the associated value when a user identity federates into a WorkSpaces
    # Applications SAML application.
    #
    # The following are valid values:
    #
    # - roles
    # - department
    # - organization
    # - groups
    # - title
    # - costCenter
    # - userType
    member name : ::String, "Name", required: true

    # **Required.**
    # A value that is matched to a supported SAML attribute name when a user
    # identity federates into a WorkSpaces Applications SAML application.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  struct EntitlementNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The entitlement can't be found.
  class EntitlementNotFoundException < ServiceError
    cbor_error EntitlementNotFoundExceptionPayload, message: message
  end

  # The error details.
  class ErrorDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error code.
    member error_code : ::String, "ErrorCode"

    # The error message.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class ExpireSessionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the streaming session.
    member session_id : ::String, "SessionId", required: true

    define_shape_methods
  end

  class ExpireSessionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Information about an export image task, including its current state,
  # timestamps, and any error details.
  class ExportImageTask
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the export image task. Use this ID to track
    # the task's progress and retrieve its details.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The ARN of the WorkSpaces Applications image being exported.
    member image_arn : ::String, "ImageArn", required: true

    # **Required.**
    # The name of the EC2 AMI that will be created by this export task.
    member ami_name : ::String, "AmiName", required: true

    # **Required.**
    # The date and time when the export image task was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description that will be applied to the exported EC2 AMI.
    member ami_description : ::String, "AmiDescription"

    # The current state of the export image task, such as PENDING, RUNNING,
    # COMPLETED, or FAILED.
    member state : (AWS::AppStream::ExportImageTaskState | ::String), "State", converter: AWS::AppStream::Converters::ExportImageTaskState

    # The ID of the EC2 AMI that was created by this export task. This field
    # is only populated when the task completes successfully.
    member ami_id : ::String, "AmiId"

    # The tags that will be applied to the exported EC2 AMI.
    member tag_specifications : ::Hash(::String, ::String), "TagSpecifications"

    # Details about any errors that occurred during the export process. This
    # field is only populated when the task fails.
    member error_details : ::Array(AWS::AppStream::ErrorDetails), "ErrorDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::ExportImageTaskState, ExportImageTaskState,
    {Exporting, "EXPORTING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # A filter for narrowing down the results when listing export image tasks.
  # Filters allow you to specify criteria such as task state or creation
  # date.
  class Filter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the filter. Valid filter names depend on the operation
    # being performed.
    member name : ::String, "Name", required: true

    # **Required.**
    # The values for the filter. Multiple values can be specified for a
    # single filter name.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Describes a fleet.
  class Fleet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) for the fleet.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the fleet.
    member name : ::String, "Name", required: true

    # The fleet name to display.
    member display_name : ::String, "DisplayName"

    # The description to display.
    member description : ::String, "Description"

    # The name of the image used to create the fleet.
    member image_name : ::String, "ImageName"

    # The ARN for the public, private, or shared image.
    member image_arn : ::String, "ImageArn"

    # **Required.**
    # The instance type to use when launching fleet instances. The following
    # instance types are available:
    #
    # - stream.standard.small
    # - stream.standard.medium
    # - stream.standard.large
    # - stream.compute.large
    # - stream.compute.xlarge
    # - stream.compute.2xlarge
    # - stream.compute.4xlarge
    # - stream.compute.8xlarge
    # - stream.memory.large
    # - stream.memory.xlarge
    # - stream.memory.2xlarge
    # - stream.memory.4xlarge
    # - stream.memory.8xlarge
    # - stream.memory.z1d.large
    # - stream.memory.z1d.xlarge
    # - stream.memory.z1d.2xlarge
    # - stream.memory.z1d.3xlarge
    # - stream.memory.z1d.6xlarge
    # - stream.memory.z1d.12xlarge
    # - stream.graphics.g4dn.xlarge
    # - stream.graphics.g4dn.2xlarge
    # - stream.graphics.g4dn.4xlarge
    # - stream.graphics.g4dn.8xlarge
    # - stream.graphics.g4dn.12xlarge
    # - stream.graphics.g4dn.16xlarge
    # - stream.graphics.g5.xlarge
    # - stream.graphics.g5.2xlarge
    # - stream.graphics.g5.4xlarge
    # - stream.graphics.g5.8xlarge
    # - stream.graphics.g5.16xlarge
    # - stream.graphics.g5.12xlarge
    # - stream.graphics.g5.24xlarge
    # - stream.graphics.g6.xlarge
    # - stream.graphics.g6.2xlarge
    # - stream.graphics.g6.4xlarge
    # - stream.graphics.g6.8xlarge
    # - stream.graphics.g6.16xlarge
    # - stream.graphics.g6.12xlarge
    # - stream.graphics.g6.24xlarge
    # - stream.graphics.gr6.4xlarge
    # - stream.graphics.gr6.8xlarge
    # - stream.graphics.g6f.large
    # - stream.graphics.g6f.xlarge
    # - stream.graphics.g6f.2xlarge
    # - stream.graphics.g6f.4xlarge
    # - stream.graphics.gr6f.4xlarge
    # - stream.graphics.g7.2xlarge
    # - stream.graphics.g7.4xlarge
    # - stream.graphics.g7.8xlarge
    # - stream.graphics.g7.12xlarge
    # - stream.graphics.g7.24xlarge
    # - stream.graphics.g7.48xlarge
    member instance_type : ::String, "InstanceType", required: true

    # The fleet type.
    #
    # ALWAYS_ON
    #
    # Provides users with instant-on access to their apps. You are charged
    # for all running instances in your fleet, even if no users are
    # streaming apps.
    #
    # ON_DEMAND
    #
    # Provide users with access to applications after they connect, which
    # takes one to two minutes. You are charged for instance streaming when
    # users are connected and a small hourly fee for instances that are not
    # streaming apps.
    member fleet_type : (AWS::AppStream::FleetType | ::String), "FleetType", converter: AWS::AppStream::Converters::FleetType

    # **Required.**
    # The capacity status for the fleet.
    member compute_capacity_status : AWS::AppStream::ComputeCapacityStatus, "ComputeCapacityStatus", required: true

    # The maximum amount of time that a streaming session can remain active,
    # in seconds. If users are still connected to a streaming instance five
    # minutes before this limit is reached, they are prompted to save any
    # open documents before being disconnected. After this time elapses, the
    # instance is terminated and replaced by a new instance.
    #
    # Specify a value between 600 and 432000.
    member max_user_duration_in_seconds : ::Int32, "MaxUserDurationInSeconds"

    # The amount of time that a streaming session remains active after users
    # disconnect. If they try to reconnect to the streaming session after a
    # disconnection or network interruption within this time interval, they
    # are connected to their previous session. Otherwise, they are connected
    # to a new session with a new streaming instance.
    #
    # Specify a value between 60 and 432000.
    member disconnect_timeout_in_seconds : ::Int32, "DisconnectTimeoutInSeconds"

    # **Required.**
    # The current state for the fleet.
    member state : (AWS::AppStream::FleetState | ::String), "State", converter: AWS::AppStream::Converters::FleetState, required: true

    # The VPC configuration for the fleet.
    member vpc_config : AWS::AppStream::VpcConfig, "VpcConfig"

    # The time the fleet was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The fleet errors.
    member fleet_errors : ::Array(AWS::AppStream::FleetError), "FleetErrors"

    # Indicates whether default internet access is enabled for the fleet.
    member enable_default_internet_access : ::Bool, "EnableDefaultInternetAccess"

    # The name of the directory and organizational unit (OU) to use to join
    # the fleet to a Microsoft Active Directory domain.
    member domain_join_info : AWS::AppStream::DomainJoinInfo, "DomainJoinInfo"

    # The amount of time that users can be idle (inactive) before they are
    # disconnected from their streaming session and the
    # `DisconnectTimeoutInSeconds` time interval begins. Users are notified
    # before they are disconnected due to inactivity. If users try to
    # reconnect to the streaming session before the time interval specified
    # in `DisconnectTimeoutInSeconds` elapses, they are connected to their
    # previous session. Users are considered idle when they stop providing
    # keyboard or mouse input during their streaming session. File uploads
    # and downloads, audio in, audio out, and pixels changing do not qualify
    # as user activity. If users continue to be idle after the time interval
    # in `IdleDisconnectTimeoutInSeconds` elapses, they are disconnected.
    #
    # To prevent users from being disconnected due to inactivity, specify a
    # value of 0. Otherwise, specify a value between 60 and 36000. The
    # default value is 0.
    #
    # **Note:**
    #
    # If you enable this feature, we recommend that you specify a value that
    # corresponds exactly to a whole number of minutes (for example, 60,
    # 120, and 180). If you don't do this, the value is rounded to the
    # nearest minute. For example, if you specify a value of 70, users are
    # disconnected after 1 minute of inactivity. If you specify a value that
    # is at the midpoint between two different minutes, the value is rounded
    # up. For example, if you specify a value of 90, users are disconnected
    # after 2 minutes of inactivity.
    member idle_disconnect_timeout_in_seconds : ::Int32, "IdleDisconnectTimeoutInSeconds"

    # The ARN of the IAM role that is applied to the fleet. To assume a
    # role, the fleet instance calls the AWS Security Token Service (STS)
    # `AssumeRole` API operation and passes the ARN of the role to use. The
    # operation creates a new session with temporary credentials. WorkSpaces
    # Applications retrieves the temporary credentials and creates the
    # **appstream_machine_role** credential profile on the instance.
    #
    # For more information, see [Using an IAM Role to Grant Permissions to
    # Applications and Scripts Running on WorkSpaces Applications Streaming
    # Instances](https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member iam_role_arn : ::String, "IamRoleArn"

    # The WorkSpaces Applications view that is displayed to your users when
    # they stream from the fleet. When `APP` is specified, only the windows
    # of applications opened by users display. When `DESKTOP` is specified,
    # the standard desktop that is provided by the operating system
    # displays.
    #
    # The default value is `APP`.
    member stream_view : (AWS::AppStream::StreamView | ::String), "StreamView", converter: AWS::AppStream::Converters::StreamView

    # The platform of the fleet.
    member platform : (AWS::AppStream::PlatformType | ::String), "Platform", converter: AWS::AppStream::Converters::PlatformType

    # The maximum number of concurrent sessions for the fleet.
    member max_concurrent_sessions : ::Int32, "MaxConcurrentSessions"

    # The USB device filter strings associated with the fleet.
    member usb_device_filter_strings : ::Array(::String), "UsbDeviceFilterStrings"

    # The S3 location of the session scripts configuration zip file. This
    # only applies to Elastic fleets.
    member session_script_s3_location : AWS::AppStream::S3Location, "SessionScriptS3Location"

    # The maximum number of user sessions on an instance. This only applies
    # to multi-session fleets.
    member max_sessions_per_instance : ::Int32, "MaxSessionsPerInstance"

    # Indicates whether Instance Metadata Service Version 1 (IMDSv1) is
    # disabled for the fleet.
    member disable_imdsv1 : ::Bool, "DisableIMDSV1"

    # The current configuration of the root volume for fleet instances,
    # including the storage size in GB.
    member root_volume_config : AWS::AppStream::VolumeConfig, "RootVolumeConfig"

    define_shape_methods
  end

  # The fleet attribute.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::FleetAttribute, FleetAttribute,
    {VpcConfiguration, "VPC_CONFIGURATION", ""},
    {VpcConfigurationSecurityGroupIds, "VPC_CONFIGURATION_SECURITY_GROUP_IDS", ""},
    {DomainJoinInfo, "DOMAIN_JOIN_INFO", ""},
    {IamRoleArn, "IAM_ROLE_ARN", ""},
    {UsbDeviceFilterStrings, "USB_DEVICE_FILTER_STRINGS", ""},
    {SessionScriptS3Location, "SESSION_SCRIPT_S3_LOCATION", ""},
    {MaxSessionsPerInstance, "MAX_SESSIONS_PER_INSTANCE", ""},
    {VolumeConfiguration, "VOLUME_CONFIGURATION", ""},
  )

  # Describes a fleet error.
  class FleetError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error code.
    member error_code : (AWS::AppStream::FleetErrorCode | ::String), "ErrorCode", converter: AWS::AppStream::Converters::FleetErrorCode

    # The error message.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::FleetErrorCode, FleetErrorCode,
    {IamServiceRoleMissingEniDescribeAction, "IAM_SERVICE_ROLE_MISSING_ENI_DESCRIBE_ACTION", ""},
    {IamServiceRoleMissingEniCreateAction, "IAM_SERVICE_ROLE_MISSING_ENI_CREATE_ACTION", ""},
    {IamServiceRoleMissingEniDeleteAction, "IAM_SERVICE_ROLE_MISSING_ENI_DELETE_ACTION", ""},
    {NetworkInterfaceLimitExceeded, "NETWORK_INTERFACE_LIMIT_EXCEEDED", ""},
    {InternalServiceError, "INTERNAL_SERVICE_ERROR", ""},
    {IamServiceRoleIsMissing, "IAM_SERVICE_ROLE_IS_MISSING", ""},
    {MachineRoleIsMissing, "MACHINE_ROLE_IS_MISSING", ""},
    {StsDisabledInRegion, "STS_DISABLED_IN_REGION", ""},
    {SubnetHasInsufficientIpAddresses, "SUBNET_HAS_INSUFFICIENT_IP_ADDRESSES", ""},
    {IamServiceRoleMissingDescribeSubnetAction, "IAM_SERVICE_ROLE_MISSING_DESCRIBE_SUBNET_ACTION", ""},
    {SubnetNotFound, "SUBNET_NOT_FOUND", ""},
    {ImageNotFound, "IMAGE_NOT_FOUND", ""},
    {InvalidSubnetConfiguration, "INVALID_SUBNET_CONFIGURATION", ""},
    {SecurityGroupsNotFound, "SECURITY_GROUPS_NOT_FOUND", ""},
    {IgwNotAttached, "IGW_NOT_ATTACHED", ""},
    {IamServiceRoleMissingDescribeSecurityGroupsAction, "IAM_SERVICE_ROLE_MISSING_DESCRIBE_SECURITY_GROUPS_ACTION", ""},
    {InsufficientCapacityErrorFleetAz, "INSUFFICIENT_CAPACITY_ERROR_FLEET_AZ", ""},
    {OnDemandFleetSessionReservationError, "ON_DEMAND_FLEET_SESSION_RESERVATION_ERROR", ""},
    {FleetStopped, "FLEET_STOPPED", ""},
    {FleetInstanceProvisioningFailure, "FLEET_INSTANCE_PROVISIONING_FAILURE", ""},
    {DomainJoinErrorFileNotFound, "DOMAIN_JOIN_ERROR_FILE_NOT_FOUND", ""},
    {DomainJoinErrorAccessDenied, "DOMAIN_JOIN_ERROR_ACCESS_DENIED", ""},
    {DomainJoinErrorLogonFailure, "DOMAIN_JOIN_ERROR_LOGON_FAILURE", ""},
    {DomainJoinErrorInvalidParameter, "DOMAIN_JOIN_ERROR_INVALID_PARAMETER", ""},
    {DomainJoinErrorMoreData, "DOMAIN_JOIN_ERROR_MORE_DATA", ""},
    {DomainJoinErrorNoSuchDomain, "DOMAIN_JOIN_ERROR_NO_SUCH_DOMAIN", ""},
    {DomainJoinErrorNotSupported, "DOMAIN_JOIN_ERROR_NOT_SUPPORTED", ""},
    {DomainJoinNerrInvalidWorkgroupName, "DOMAIN_JOIN_NERR_INVALID_WORKGROUP_NAME", ""},
    {DomainJoinNerrWorkstationNotStarted, "DOMAIN_JOIN_NERR_WORKSTATION_NOT_STARTED", ""},
    {DomainJoinErrorDsMachineAccountQuotaExceeded, "DOMAIN_JOIN_ERROR_DS_MACHINE_ACCOUNT_QUOTA_EXCEEDED", ""},
    {DomainJoinNerrPasswordExpired, "DOMAIN_JOIN_NERR_PASSWORD_EXPIRED", ""},
    {DomainJoinInternalServiceError, "DOMAIN_JOIN_INTERNAL_SERVICE_ERROR", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::FleetState, FleetState,
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::FleetType, FleetType,
    {AlwaysOn, "ALWAYS_ON", ""},
    {OnDemand, "ON_DEMAND", ""},
    {Elastic, "ELASTIC", ""},
  )

  class GetExportImageTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the export image task to retrieve information
    # about.
    member task_id : ::String, "TaskId"

    define_shape_methods
  end

  class GetExportImageTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the export image task, including its current state,
    # created date, and any error details.
    member export_image_task : AWS::AppStream::ExportImageTask, "ExportImageTask"

    define_shape_methods
  end

  # Describes an image.
  class Image
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the image.
    member name : ::String, "Name", required: true

    # The ARN of the image.
    member arn : ::String, "Arn"

    # The ARN of the image from which this image was created.
    member base_image_arn : ::String, "BaseImageArn"

    # The image name to display.
    member display_name : ::String, "DisplayName"

    # The image starts in the `PENDING` state. If image creation succeeds,
    # the state is `AVAILABLE`. If image creation fails, the state is
    # `FAILED`.
    member state : (AWS::AppStream::ImageState | ::String), "State", converter: AWS::AppStream::Converters::ImageState

    # Indicates whether the image is public or private.
    member visibility : (AWS::AppStream::VisibilityType | ::String), "Visibility", converter: AWS::AppStream::Converters::VisibilityType

    # Indicates whether an image builder can be launched from this image.
    member image_builder_supported : ::Bool, "ImageBuilderSupported"

    # The name of the image builder that was used to create the private
    # image. If the image is shared, copied, or updated by using Managed
    # Image Updates, this value is null.
    member image_builder_name : ::String, "ImageBuilderName"

    # The operating system platform of the image.
    member platform : (AWS::AppStream::PlatformType | ::String), "Platform", converter: AWS::AppStream::Converters::PlatformType

    # The description to display.
    member description : ::String, "Description"

    # The reason why the last state change occurred.
    member state_change_reason : AWS::AppStream::ImageStateChangeReason, "StateChangeReason"

    # The applications associated with the image.
    member applications : ::Array(AWS::AppStream::Application), "Applications"

    # The time the image was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The release date of the public base image. For private images, this
    # date is the release date of the base image from which the image was
    # created.
    member public_base_image_released_date : ::Time, "PublicBaseImageReleasedDate", converter: AWS::JSON::EpochSecondsConverter

    # The version of the WorkSpaces Applications agent to use for instances
    # that are launched from this image.
    member appstream_agent_version : ::String, "AppstreamAgentVersion"

    # The permissions to provide to the destination AWS account for the
    # specified image.
    member image_permissions : AWS::AppStream::ImagePermissions, "ImagePermissions"

    # The configuration of the root volume for the image, including the
    # storage size in GB.
    member root_volume_config : AWS::AppStream::VolumeConfig, "RootVolumeConfig"

    # Describes the errors that are returned when a new image can't be
    # created.
    member image_errors : ::Array(AWS::AppStream::ResourceError), "ImageErrors"

    # Indicates whether the image is using the latest WorkSpaces
    # Applications agent version or not.
    member latest_appstream_agent_version : (AWS::AppStream::LatestAppstreamAgentVersion | ::String), "LatestAppstreamAgentVersion", converter: AWS::AppStream::Converters::LatestAppstreamAgentVersion

    # The supported instances families that determine which image a customer
    # can use when the customer launches a fleet or image builder. The
    # following instances families are supported:
    #
    # - General Purpose
    # - Compute Optimized
    # - Memory Optimized
    # - Graphics G4
    # - Graphics G5
    # - Graphics G6
    member supported_instance_families : ::Array(::String), "SupportedInstanceFamilies"

    # Indicates whether dynamic app providers are enabled within an
    # WorkSpaces Applications image or not.
    member dynamic_app_providers_enabled : (AWS::AppStream::DynamicAppProvidersEnabled | ::String), "DynamicAppProvidersEnabled", converter: AWS::AppStream::Converters::DynamicAppProvidersEnabled

    # Indicates whether the image is shared with another account ID.
    member image_shared_with_others : (AWS::AppStream::ImageSharedWithOthers | ::String), "ImageSharedWithOthers", converter: AWS::AppStream::Converters::ImageSharedWithOthers

    # The type of the image. Images created through AMI import have type
    # "custom", while WorkSpaces Applications provided images have type
    # "native". Custom images support additional instance types including
    # GeneralPurpose, MemoryOptimized, ComputeOptimized, and Accelerated
    # instance families.
    member image_type : (AWS::AppStream::ImageType | ::String), "ImageType", converter: AWS::AppStream::Converters::ImageType

    # The software metadata associated with the image.
    member image_software_metadata : AWS::AppStream::ImageSoftwareMetadata, "ImageSoftwareMetadata"

    # Indicates whether the image includes license-included applications.
    member managed_software_included : ::Bool, "ManagedSoftwareIncluded"

    define_shape_methods
  end

  # Describes a virtual machine that is used to create an image.
  class ImageBuilder
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the image builder.
    member name : ::String, "Name", required: true

    # The ARN for the image builder.
    member arn : ::String, "Arn"

    # The ARN of the image from which this builder was created.
    member image_arn : ::String, "ImageArn"

    # The description to display.
    member description : ::String, "Description"

    # The image builder name to display.
    member display_name : ::String, "DisplayName"

    # The VPC configuration of the image builder.
    member vpc_config : AWS::AppStream::VpcConfig, "VpcConfig"

    # The instance type for the image builder. The following instance types
    # are available:
    #
    # - stream.standard.small
    # - stream.standard.medium
    # - stream.standard.large
    # - stream.compute.large
    # - stream.compute.xlarge
    # - stream.compute.2xlarge
    # - stream.compute.4xlarge
    # - stream.compute.8xlarge
    # - stream.memory.large
    # - stream.memory.xlarge
    # - stream.memory.2xlarge
    # - stream.memory.4xlarge
    # - stream.memory.8xlarge
    # - stream.memory.z1d.large
    # - stream.memory.z1d.xlarge
    # - stream.memory.z1d.2xlarge
    # - stream.memory.z1d.3xlarge
    # - stream.memory.z1d.6xlarge
    # - stream.memory.z1d.12xlarge
    # - stream.graphics.g4dn.xlarge
    # - stream.graphics.g4dn.2xlarge
    # - stream.graphics.g4dn.4xlarge
    # - stream.graphics.g4dn.8xlarge
    # - stream.graphics.g4dn.12xlarge
    # - stream.graphics.g4dn.16xlarge
    # - stream.graphics.g5.xlarge
    # - stream.graphics.g5.2xlarge
    # - stream.graphics.g5.4xlarge
    # - stream.graphics.g5.8xlarge
    # - stream.graphics.g5.16xlarge
    # - stream.graphics.g5.12xlarge
    # - stream.graphics.g5.24xlarge
    # - stream.graphics.g6.xlarge
    # - stream.graphics.g6.2xlarge
    # - stream.graphics.g6.4xlarge
    # - stream.graphics.g6.8xlarge
    # - stream.graphics.g6.16xlarge
    # - stream.graphics.g6.12xlarge
    # - stream.graphics.g6.24xlarge
    # - stream.graphics.gr6.4xlarge
    # - stream.graphics.gr6.8xlarge
    # - stream.graphics.g6f.large
    # - stream.graphics.g6f.xlarge
    # - stream.graphics.g6f.2xlarge
    # - stream.graphics.g6f.4xlarge
    # - stream.graphics.gr6f.4xlarge
    # - stream.graphics.g7.2xlarge
    # - stream.graphics.g7.4xlarge
    # - stream.graphics.g7.8xlarge
    # - stream.graphics.g7.12xlarge
    # - stream.graphics.g7.24xlarge
    # - stream.graphics.g7.48xlarge
    member instance_type : ::String, "InstanceType"

    # The operating system platform of the image builder.
    member platform : (AWS::AppStream::PlatformType | ::String), "Platform", converter: AWS::AppStream::Converters::PlatformType

    # The ARN of the IAM role that is applied to the image builder. To
    # assume a role, the image builder calls the AWS Security Token Service
    # (STS) `AssumeRole` API operation and passes the ARN of the role to
    # use. The operation creates a new session with temporary credentials.
    # WorkSpaces Applications retrieves the temporary credentials and
    # creates the **appstream_machine_role** credential profile on the
    # instance.
    #
    # For more information, see [Using an IAM Role to Grant Permissions to
    # Applications and Scripts Running on WorkSpaces Applications Streaming
    # Instances](https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member iam_role_arn : ::String, "IamRoleArn"

    # The state of the image builder.
    member state : (AWS::AppStream::ImageBuilderState | ::String), "State", converter: AWS::AppStream::Converters::ImageBuilderState

    # The reason why the last state change occurred.
    member state_change_reason : AWS::AppStream::ImageBuilderStateChangeReason, "StateChangeReason"

    # The time stamp when the image builder was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Enables or disables default internet access for the image builder.
    member enable_default_internet_access : ::Bool, "EnableDefaultInternetAccess"

    # The name of the directory and organizational unit (OU) to use to join
    # the image builder to a Microsoft Active Directory domain.
    member domain_join_info : AWS::AppStream::DomainJoinInfo, "DomainJoinInfo"

    # The network details for the image builder.
    member network_access_configuration : AWS::AppStream::NetworkAccessConfiguration, "NetworkAccessConfiguration"

    # The image builder errors.
    member image_builder_errors : ::Array(AWS::AppStream::ResourceError), "ImageBuilderErrors"

    # The version of the WorkSpaces Applications agent that is currently
    # being used by the image builder.
    member appstream_agent_version : ::String, "AppstreamAgentVersion"

    # The list of virtual private cloud (VPC) interface endpoint objects.
    # Administrators can connect to the image builder only through the
    # specified endpoints.
    member access_endpoints : ::Array(AWS::AppStream::AccessEndpoint), "AccessEndpoints"

    # The current configuration of the root volume for the image builder,
    # including the storage size in GB.
    member root_volume_config : AWS::AppStream::VolumeConfig, "RootVolumeConfig"

    # Indicates whether Instance Metadata Service Version 1 (IMDSv1) is
    # disabled for the image builder.
    member disable_imdsv1 : ::Bool, "DisableIMDSV1"

    # Indicates whether the image builder is using the latest WorkSpaces
    # Applications agent version or not.
    member latest_appstream_agent_version : (AWS::AppStream::LatestAppstreamAgentVersion | ::String), "LatestAppstreamAgentVersion", converter: AWS::AppStream::Converters::LatestAppstreamAgentVersion

    # The agent access configuration of the image builder, if agent access
    # is enabled.
    member agent_access_config : AWS::AppStream::ImageBuilderAgentAccessConfig, "AgentAccessConfig"

    define_shape_methods
  end

  # The configuration for agent access on an image builder. Agent access
  # enables AI agents to interact with desktop applications during streaming
  # sessions to the image builder.
  class ImageBuilderAgentAccessConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of agent access settings that define permissions for each
    # agent action. You must specify at least one setting, and at least one
    # agent action must be enabled.
    member settings : ::Array(AWS::AppStream::AgentAccessSetting), "Settings", required: true

    # The Amazon Resource Name (ARN) of the Amazon S3 bucket where agent
    # screenshots are stored. Required when ScreenshotsUploadEnabled is
    # true.
    member s3_bucket_arn : ::String, "S3BucketArn"

    # Specifies whether screenshot uploads to Amazon S3 are enabled for
    # agent sessions.
    member screenshots_upload_enabled : ::Bool, "ScreenshotsUploadEnabled"

    # **Required.**
    # The screen resolution for the agent streaming environment.
    #
    # - W_1280xH_720 - 1280 x 720 pixels.
    member screen_resolution : (AWS::AppStream::ScreenResolution | ::String), "ScreenResolution", converter: AWS::AppStream::Converters::ScreenResolution, required: true

    # **Required.**
    # The image format for agent screen captures.
    #
    # - PNG - PNG format.
    # - JPEG - JPEG format.
    member screen_image_format : (AWS::AppStream::ScreenImageFormat | ::String), "ScreenImageFormat", converter: AWS::AppStream::Converters::ScreenImageFormat, required: true

    # The user control mode for agent sessions. This setting determines how
    # users can interact with agent sessions.
    #
    # - VIEW_ONLY - Users can view and observe agent actions as they happen.
    # - VIEW_STOP - Users can view agent actions and stop the agent if
    #   needed.
    # - DISABLED - Users cannot view or stop the agent session.
    member user_control_mode : (AWS::AppStream::UserControlMode | ::String), "UserControlMode", converter: AWS::AppStream::Converters::UserControlMode

    define_shape_methods
  end

  # The configuration for updating agent access on an image builder. This
  # type supports partial updates, so you only need to specify the fields
  # you want to change. Fields that you omit keep their stored values.
  class ImageBuilderAgentAccessConfigForUpdate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of agent access settings that define permissions for each
    # agent action. These settings are merged with the stored settings by
    # agent action. A setting that you specify replaces the stored setting
    # for the same agent action. The merged settings must have at least one
    # agent action enabled.
    member settings : ::Array(AWS::AppStream::AgentAccessSetting), "Settings"

    # The Amazon Resource Name (ARN) of the Amazon S3 bucket where agent
    # screenshots are stored. If ScreenshotsUploadEnabled is false after the
    # merge, the stored bucket ARN is removed.
    member s3_bucket_arn : ::String, "S3BucketArn"

    # Specifies whether screenshot uploads to Amazon S3 are enabled for
    # agent sessions.
    member screenshots_upload_enabled : ::Bool, "ScreenshotsUploadEnabled"

    # The screen resolution for the agent streaming environment.
    #
    # - W_1280xH_720 - 1280 x 720 pixels.
    member screen_resolution : (AWS::AppStream::ScreenResolution | ::String), "ScreenResolution", converter: AWS::AppStream::Converters::ScreenResolution

    # The image format for agent screen captures.
    #
    # - PNG - PNG format.
    # - JPEG - JPEG format.
    member screen_image_format : (AWS::AppStream::ScreenImageFormat | ::String), "ScreenImageFormat", converter: AWS::AppStream::Converters::ScreenImageFormat

    # The user control mode for agent sessions. This setting determines how
    # users can interact with agent sessions.
    #
    # - VIEW_ONLY - Users can view and observe agent actions as they happen.
    # - VIEW_STOP - Users can view agent actions and stop the agent if
    #   needed.
    # - DISABLED - Users cannot view or stop the agent session.
    member user_control_mode : (AWS::AppStream::UserControlMode | ::String), "UserControlMode", converter: AWS::AppStream::Converters::UserControlMode

    define_shape_methods
  end

  # An image builder attribute that you can delete by using the
  # AttributesToDelete parameter of UpdateImageBuilder.
  #
  # - AGENT_ACCESS_CONFIG - Removes the stored agent access configuration
  #   from the image builder.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::ImageBuilderAttribute, ImageBuilderAttribute,
    {AgentAccessConfig, "AGENT_ACCESS_CONFIG", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::ImageBuilderState, ImageBuilderState,
    {Pending, "PENDING", ""},
    {UpdatingAgent, "UPDATING_AGENT", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Rebooting, "REBOOTING", ""},
    {Snapshotting, "SNAPSHOTTING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
    {PendingQualification, "PENDING_QUALIFICATION", ""},
    {PendingSyncingApps, "PENDING_SYNCING_APPS", ""},
    {SyncingApps, "SYNCING_APPS", ""},
    {PendingImageImport, "PENDING_IMAGE_IMPORT", ""},
  )

  # Describes the reason why the last image builder state change occurred.
  class ImageBuilderStateChangeReason
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state change reason code.
    member code : (AWS::AppStream::ImageBuilderStateChangeReasonCode | ::String), "Code", converter: AWS::AppStream::Converters::ImageBuilderStateChangeReasonCode

    # The state change reason message.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::ImageBuilderStateChangeReasonCode, ImageBuilderStateChangeReasonCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {ImageUnavailable, "IMAGE_UNAVAILABLE", ""},
  )

  # Describes the permissions for an image.
  class ImagePermissions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether the image can be used for a fleet.
    member allow_fleet : ::Bool, "allowFleet"

    # Indicates whether the image can be used for an image builder.
    member allow_image_builder : ::Bool, "allowImageBuilder"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::ImageSharedWithOthers, ImageSharedWithOthers,
    {True, "TRUE", ""},
    {False, "FALSE", ""},
  )

  # Describes the software metadata for an image, such as the installed
  # NVIDIA GRID driver version.
  class ImageSoftwareMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The version of the NVIDIA GRID driver installed on the image. This
    # field is empty if no NVIDIA GRID driver is installed.
    member nvidia_grid_driver_version : ::String, "nvidiaGridDriverVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::ImageState, ImageState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Failed, "FAILED", ""},
    {Copying, "COPYING", ""},
    {Deleting, "DELETING", ""},
    {Creating, "CREATING", ""},
    {Importing, "IMPORTING", ""},
    {Validating, "VALIDATING", ""},
  )

  # Describes the reason why the last image state change occurred.
  class ImageStateChangeReason
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state change reason code.
    member code : (AWS::AppStream::ImageStateChangeReasonCode | ::String), "Code", converter: AWS::AppStream::Converters::ImageStateChangeReasonCode

    # The state change reason message.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::ImageStateChangeReasonCode, ImageStateChangeReasonCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {ImageBuilderNotAvailable, "IMAGE_BUILDER_NOT_AVAILABLE", ""},
    {ImageCopyFailure, "IMAGE_COPY_FAILURE", ""},
    {ImageUpdateFailure, "IMAGE_UPDATE_FAILURE", ""},
    {ImageImportFailure, "IMAGE_IMPORT_FAILURE", ""},
  )

  # The image type is the type of AppStream image resource.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::ImageType, ImageType,
    {Custom, "CUSTOM", ""},
    {Native, "NATIVE", ""},
    {Byol, "BYOL", ""},
  )

  struct IncompatibleImageExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The image can't be updated because it's not compatible for updates.
  class IncompatibleImageException < ServiceError
    cbor_error IncompatibleImageExceptionPayload, message: message
  end

  # Possible values for the drain status of a streaming instance.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::InstanceDrainStatus, InstanceDrainStatus,
    {Active, "ACTIVE", ""},
    {Draining, "DRAINING", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
  )

  struct InvalidAccountStatusExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource cannot be created because your AWS account is suspended.
  # For assistance, contact AWS Support.
  class InvalidAccountStatusException < ServiceError
    cbor_error InvalidAccountStatusExceptionPayload, message: message
  end

  struct InvalidParameterCombinationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates an incorrect combination of parameters, or a missing
  # parameter.
  class InvalidParameterCombinationException < ServiceError
    cbor_error InvalidParameterCombinationExceptionPayload, message: message
  end

  struct InvalidRoleExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified role is invalid.
  class InvalidRoleException < ServiceError
    cbor_error InvalidRoleExceptionPayload, message: message
  end

  # Describes the error that is returned when a usage report can't be
  # generated.
  class LastReportGenerationExecutionError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error code for the error that is returned when a usage report
    # can't be generated.
    member error_code : (AWS::AppStream::UsageReportExecutionErrorCode | ::String), "ErrorCode", converter: AWS::AppStream::Converters::UsageReportExecutionErrorCode

    # The error message for the error that is returned when a usage report
    # can't be generated.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::LatestAppstreamAgentVersion, LatestAppstreamAgentVersion,
    {True, "TRUE", ""},
    {False, "FALSE", ""},
  )

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested limit exceeds the permitted limit for an account.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  class ListAssociatedFleetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack.
    member stack_name : ::String, "StackName", required: true

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAssociatedFleetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the fleet.
    member names : ::Array(::String), "Names"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAssociatedStacksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the fleet.
    member fleet_name : ::String, "FleetName", required: true

    # The pagination token to use to retrieve the next page of results for
    # this operation. If this value is null, it retrieves the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAssociatedStacksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the stack.
    member names : ::Array(::String), "Names"

    # The pagination token to use to retrieve the next page of results for
    # this operation. If there are no more pages, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEntitledApplicationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack with which the entitlement is associated.
    member stack_name : ::String, "StackName", required: true

    # **Required.**
    # The name of the entitlement.
    member entitlement_name : ::String, "EntitlementName", required: true

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    # The maximum size of each page of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEntitledApplicationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The entitled applications.
    member entitled_applications : ::Array(AWS::AppStream::EntitledApplication), "EntitledApplications"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListExportImageTasksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Optional filters to apply when listing export image tasks. Filters
    # help you narrow down the results based on specific criteria.
    member filters : ::Array(AWS::AppStream::Filter), "Filters"

    # The maximum number of export image tasks to return in a single
    # request. The valid range is 1-500, with a default of 50.
    member max_results : ::Int32, "MaxResults"

    # The pagination token from a previous request. Use this to retrieve the
    # next page of results when there are more tasks than the MaxResults
    # limit.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListExportImageTasksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of export image tasks that match the specified criteria.
    member export_image_tasks : ::Array(AWS::AppStream::ExportImageTask), "ExportImageTasks"

    # The pagination token to use for retrieving the next page of results.
    # This field is only present when there are more results available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The information about the tags.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::MessageAction, MessageAction,
    {Suppress, "SUPPRESS", ""},
    {Resend, "RESEND", ""},
  )

  # Describes the network details of the fleet or image builder instance.
  class NetworkAccessConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The private IP address of the elastic network interface that is
    # attached to instances in your VPC.
    member eni_private_ip_address : ::String, "EniPrivateIpAddress"

    # The IPv6 addresses assigned to the elastic network interface. This
    # field supports IPv6 connectivity for WorkSpaces Applications
    # instances.
    member eni_ipv6_addresses : ::Array(::String), "EniIpv6Addresses"

    # The resource identifier of the elastic network interface that is
    # attached to instances in your VPC. All network interfaces have the
    # eni-xxxxxxxx resource identifier.
    member eni_id : ::String, "EniId"

    define_shape_methods
  end

  # Describes the network optimization configuration for a stack. When
  # network optimization is enabled, WorkSpaces Applications automatically
  # routes streaming traffic over the AWS global network if the connection
  # can benefit. Traffic may be routed through other AWS Regions, including
  # commercial and opt-in Regions.
  #
  # If you don't specify a network optimization configuration for a stack,
  # the AWS default applies. The AWS default is currently disabled.
  class NetworkOptimizerConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies whether network optimization is enabled for the stack.
    # ENABLED corresponds to Always on in the console, and DISABLED
    # corresponds to Always off.
    member status : (AWS::AppStream::NetworkOptimizerStatus | ::String), "Status", converter: AWS::AppStream::Converters::NetworkOptimizerStatus, required: true

    define_shape_methods
  end

  # The status of network optimization for a stack. Valid values are ENABLED
  # (Always on in the console) and DISABLED (Always off in the console). To
  # use the AWS default, don't specify a network optimization configuration.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::NetworkOptimizerStatus, NetworkOptimizerStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct OperationNotPermittedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The attempted operation is not permitted.
  class OperationNotPermittedException < ServiceError
    cbor_error OperationNotPermittedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::PackagingType, PackagingType,
    {Custom, "CUSTOM", ""},
    {Appstream2, "APPSTREAM2", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::Permission, Permission,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::PlatformType, PlatformType,
    {Windows, "WINDOWS", ""},
    {WindowsServer2016, "WINDOWS_SERVER_2016", ""},
    {WindowsServer2019, "WINDOWS_SERVER_2019", ""},
    {WindowsServer2022, "WINDOWS_SERVER_2022", ""},
    {WindowsServer2025, "WINDOWS_SERVER_2025", ""},
    {Windows11, "WINDOWS_11", ""},
    {AmazonLinux2, "AMAZON_LINUX2", ""},
    {Rhel8, "RHEL8", ""},
    {RockyLinux8, "ROCKY_LINUX8", ""},
    {UbuntuPro2404, "UBUNTU_PRO_2404", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::PreferredProtocol, PreferredProtocol,
    {Tcp, "TCP", ""},
    {Udp, "UDP", ""},
  )

  struct RequestLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # WorkSpaces Applications can't process the request right now because this
  # operation is being throttled. Try again later.
  class RequestLimitExceededException < ServiceError
    cbor_error RequestLimitExceededExceptionPayload, message: message
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource already exists.
  class ResourceAlreadyExistsException < ServiceError
    cbor_error ResourceAlreadyExistsExceptionPayload, message: message
  end

  # Describes a resource error.
  class ResourceError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error code.
    member error_code : (AWS::AppStream::FleetErrorCode | ::String), "ErrorCode", converter: AWS::AppStream::Converters::FleetErrorCode

    # The error message.
    member error_message : ::String, "ErrorMessage"

    # The time the error occurred.
    member error_timestamp : ::Time, "ErrorTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource is in use.
  class ResourceInUseException < ServiceError
    cbor_error ResourceInUseExceptionPayload, message: message
  end

  struct ResourceNotAvailableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource exists and is not in use, but isn't available.
  class ResourceNotAvailableException < ServiceError
    cbor_error ResourceNotAvailableExceptionPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # Configuration for runtime validation of imported images. This structure
  # specifies the instance type to use for testing the imported image's
  # streaming capabilities.
  class RuntimeValidationConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The instance type to use for runtime validation testing. It's
    # recommended to use the same instance type you plan to use for your
    # fleet to ensure accurate validation results.
    member intended_instance_type : ::String, "IntendedInstanceType"

    define_shape_methods
  end

  # Describes the S3 location.
  class S3Location
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The S3 bucket of the S3 object.
    member s3_bucket : ::String, "S3Bucket", required: true

    # The S3 key of the S3 object.
    #
    # This is required when used for the following:
    #
    # - IconS3Location (Actions: CreateApplication and UpdateApplication)
    # - SessionScriptS3Location (Actions: CreateFleet and UpdateFleet)
    # - ScriptDetails (Actions: CreateAppBlock)
    # - SourceS3Location when creating an app block with `CUSTOM`
    #   PackagingType (Actions: CreateAppBlock)
    # - SourceS3Location when creating an app block with `APPSTREAM2`
    #   PackagingType, and using an existing application package (VHD file).
    #   In this case, `S3Key` refers to the VHD file. If a new application
    #   package is required, then `S3Key` is not required. (Actions:
    #   CreateAppBlock)
    member s3_key : ::String, "S3Key"

    define_shape_methods
  end

  # The image format for agent screen captures.
  #
  # - PNG - PNG format.
  # - JPEG - JPEG format.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::ScreenImageFormat, ScreenImageFormat,
    {Png, "PNG", ""},
    {Jpeg, "JPEG", ""},
  )

  # The screen resolution for the agent streaming environment.
  #
  # - W_1280xH_720 - 1280 x 720 pixels.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::ScreenResolution, ScreenResolution,
    {W1280xh720, "W_1280xH_720", ""},
  )

  # Describes the details of the script.
  class ScriptDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The S3 object location for the script.
    member script_s3_location : AWS::AppStream::S3Location, "ScriptS3Location", required: true

    # **Required.**
    # The run path for the script.
    member executable_path : ::String, "ExecutablePath", required: true

    # The runtime parameters passed to the run path for the script.
    member executable_parameters : ::String, "ExecutableParameters"

    # **Required.**
    # The run timeout, in seconds, for the script.
    member timeout_in_seconds : ::Int32, "TimeoutInSeconds", required: true

    define_shape_methods
  end

  # Describes the credentials for the service account used by the fleet or
  # image builder to connect to the directory.
  class ServiceAccountCredentials
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The user name of the account. This account must have the following
    # privileges: create computer objects, join computers to the domain, and
    # change/reset the password on descendant computer objects for the
    # organizational units specified.
    member account_name : ::String, "AccountName", required: true

    # **Required.**
    # The password for the account.
    member account_password : ::String, "AccountPassword", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_name="
      io << "[REDACTED]"
      io << ", account_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes a streaming session.
  class Session
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the streaming session.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the user for whom the session was created.
    member user_id : ::String, "UserId", required: true

    # **Required.**
    # The name of the stack for the streaming session.
    member stack_name : ::String, "StackName", required: true

    # **Required.**
    # The name of the fleet for the streaming session.
    member fleet_name : ::String, "FleetName", required: true

    # **Required.**
    # The current state of the streaming session.
    member state : (AWS::AppStream::SessionState | ::String), "State", converter: AWS::AppStream::Converters::SessionState, required: true

    # Specifies whether a user is connected to the streaming session.
    member connection_state : (AWS::AppStream::SessionConnectionState | ::String), "ConnectionState", converter: AWS::AppStream::Converters::SessionConnectionState

    # The time when a streaming instance is dedicated for the user.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the streaming session is set to expire. This time is
    # based on the `MaxUserDurationinSeconds` value, which determines the
    # maximum length of time that a streaming session can run. A streaming
    # session might end earlier than the time specified in
    # `SessionMaxExpirationTime`, when the `DisconnectTimeOutInSeconds`
    # elapses or the user chooses to end his or her session. If the
    # `DisconnectTimeOutInSeconds` elapses, or the user chooses to end his
    # or her session, the streaming instance is terminated and the streaming
    # session ends.
    member max_expiration_time : ::Time, "MaxExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    # The authentication method. The user is authenticated using a streaming
    # URL (`API`) or SAML 2.0 federation (`SAML`).
    member authentication_type : (AWS::AppStream::AuthenticationType | ::String), "AuthenticationType", converter: AWS::AppStream::Converters::AuthenticationType

    # The network details for the streaming session.
    member network_access_configuration : AWS::AppStream::NetworkAccessConfiguration, "NetworkAccessConfiguration"

    # The identifier for the instance hosting the session.
    member instance_id : ::String, "InstanceId"

    # The drain status of the instance hosting the streaming session. This
    # only applies to multi-session fleets.
    member instance_drain_status : (AWS::AppStream::InstanceDrainStatus | ::String), "InstanceDrainStatus", converter: AWS::AppStream::Converters::InstanceDrainStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::SessionConnectionState, SessionConnectionState,
    {Connected, "CONNECTED", ""},
    {NotConnected, "NOT_CONNECTED", ""},
  )

  # Possible values for the state of a streaming session.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::SessionState, SessionState,
    {Active, "ACTIVE", ""},
    {Pending, "PENDING", ""},
    {Expired, "EXPIRED", ""},
  )

  # Describes the permissions that are available to the specified AWS
  # account for a shared image.
  class SharedImagePermissions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The 12-digit identifier of the AWS account with which the image is
    # shared.
    member shared_account_id : ::String, "sharedAccountId", required: true

    # **Required.**
    # Describes the permissions for a shared image.
    member image_permissions : AWS::AppStream::ImagePermissions, "imagePermissions", required: true

    define_shape_methods
  end

  # The association between a license-included application and a resource.
  class SoftwareAssociations
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the license-included application.
    #
    # Possible values include the following:
    #
    # - Microsoft_Office_2021_LTSC_Professional_Plus_32Bit
    # - Microsoft_Office_2021_LTSC_Professional_Plus_64Bit
    # - Microsoft_Office_2024_LTSC_Professional_Plus_32Bit
    # - Microsoft_Office_2024_LTSC_Professional_Plus_64Bit
    # - Microsoft_Visio_2021_LTSC_Professional_32Bit
    # - Microsoft_Visio_2021_LTSC_Professional_64Bit
    # - Microsoft_Visio_2024_LTSC_Professional_32Bit
    # - Microsoft_Visio_2024_LTSC_Professional_64Bit
    # - Microsoft_Project_2021_Professional_32Bit
    # - Microsoft_Project_2021_Professional_64Bit
    # - Microsoft_Project_2024_Professional_32Bit
    # - Microsoft_Project_2024_Professional_64Bit
    # - Microsoft_Office_2021_LTSC_Standard_32Bit
    # - Microsoft_Office_2021_LTSC_Standard_64Bit
    # - Microsoft_Office_2024_LTSC_Standard_32Bit
    # - Microsoft_Office_2024_LTSC_Standard_64Bit
    # - Microsoft_Visio_2021_LTSC_Standard_32Bit
    # - Microsoft_Visio_2021_LTSC_Standard_64Bit
    # - Microsoft_Visio_2024_LTSC_Standard_32Bit
    # - Microsoft_Visio_2024_LTSC_Standard_64Bit
    # - Microsoft_Project_2021_Standard_32Bit
    # - Microsoft_Project_2021_Standard_64Bit
    # - Microsoft_Project_2024_Standard_32Bit
    # - Microsoft_Project_2024_Standard_64Bit
    member software_name : ::String, "SoftwareName"

    # The deployment status of the license-included application.
    member status : (AWS::AppStream::SoftwareDeploymentStatus | ::String), "Status", converter: AWS::AppStream::Converters::SoftwareDeploymentStatus

    # The error details for failed deployments of the license-included
    # application.
    member deployment_error : ::Array(AWS::AppStream::ErrorDetails), "DeploymentError"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::SoftwareDeploymentStatus, SoftwareDeploymentStatus,
    {StagedForInstallation, "STAGED_FOR_INSTALLATION", ""},
    {PendingInstallation, "PENDING_INSTALLATION", ""},
    {Installed, "INSTALLED", ""},
    {StagedForUninstallation, "STAGED_FOR_UNINSTALLATION", ""},
    {PendingUninstallation, "PENDING_UNINSTALLATION", ""},
    {FailedToInstall, "FAILED_TO_INSTALL", ""},
    {FailedToUninstall, "FAILED_TO_UNINSTALL", ""},
  )

  # Describes a stack.
  class Stack
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the stack.
    member arn : ::String, "Arn"

    # **Required.**
    # The name of the stack.
    member name : ::String, "Name", required: true

    # The description to display.
    member description : ::String, "Description"

    # The stack name to display.
    member display_name : ::String, "DisplayName"

    # The time the stack was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The storage connectors to enable.
    member storage_connectors : ::Array(AWS::AppStream::StorageConnector), "StorageConnectors"

    # The URL that users are redirected to after their streaming session
    # ends.
    member redirect_url : ::String, "RedirectURL"

    # The URL that users are redirected to after they click the Send
    # Feedback link. If no URL is specified, no Send Feedback link is
    # displayed.
    member feedback_url : ::String, "FeedbackURL"

    # The errors for the stack.
    member stack_errors : ::Array(AWS::AppStream::StackError), "StackErrors"

    # The actions that are enabled or disabled for users during their
    # streaming sessions. By default these actions are enabled.
    member user_settings : ::Array(AWS::AppStream::UserSetting), "UserSettings"

    # The persistent application settings for users of the stack.
    member application_settings : AWS::AppStream::ApplicationSettingsResponse, "ApplicationSettings"

    # The list of virtual private cloud (VPC) interface endpoint objects.
    # Users of the stack can connect to WorkSpaces Applications only through
    # the specified endpoints.
    member access_endpoints : ::Array(AWS::AppStream::AccessEndpoint), "AccessEndpoints"

    # The domains where WorkSpaces Applications streaming sessions can be
    # embedded in an iframe. You must approve the domains that you want to
    # host embedded WorkSpaces Applications streaming sessions.
    member embed_host_domains : ::Array(::String), "EmbedHostDomains"

    # The streaming protocol you want your stack to prefer. This can be UDP
    # or TCP. Currently, UDP is only supported in the Windows native client.
    member streaming_experience_settings : AWS::AppStream::StreamingExperienceSettings, "StreamingExperienceSettings"

    # Configuration for bidirectional URL redirection between the streaming
    # session and the local client. Use HostToClient to redirect URLs from
    # the remote desktop to the local browser.
    member content_redirection : AWS::AppStream::ContentRedirection, "ContentRedirection"

    # Configuration for WebAuthn redirection between the streaming session
    # and the user's local device. Use ProcessCompatibilityList to specify
    # which processes can use WebAuthn redirection on Windows fleets.
    member web_authn_redirection : AWS::AppStream::WebAuthnRedirection, "WebAuthnRedirection"

    # The agent access configuration of the stack, if agent access is
    # enabled.
    member agent_access_config : AWS::AppStream::AgentAccessConfig, "AgentAccessConfig"

    # Indicates whether users' cloud storage authentication persists across
    # streaming sessions. When this attribute is FORCE_REAUTHENTICATION,
    # WorkSpaces Applications removes the stored authentication for the
    # stack's OneDrive and Google Drive connectors when a user's session
    # ends. The user links their cloud storage again on their next session.
    # The default is REUSE_CREDENTIALS.
    member storage_connector_authentication : (AWS::AppStream::StorageConnectorAuthentication | ::String), "StorageConnectorAuthentication", converter: AWS::AppStream::Converters::StorageConnectorAuthentication

    # The network optimization configuration of the stack. This value is
    # returned only if network optimization is configured for the stack. If
    # it isn't returned, the AWS default applies.
    member network_optimizer_configuration : AWS::AppStream::NetworkOptimizerConfiguration, "NetworkOptimizerConfiguration"

    define_shape_methods
  end

  # The stack attributes to delete.
  #
  # - STORAGE_CONNECTORS
  # - STORAGE_CONNECTOR_HOMEFOLDERS
  # - STORAGE_CONNECTOR_GOOGLE_DRIVE
  # - STORAGE_CONNECTOR_ONE_DRIVE
  # - REDIRECT_URL
  # - FEEDBACK_URL
  # - THEME_NAME
  # - USER_SETTINGS
  # - EMBED_HOST_DOMAINS
  # - IAM_ROLE_ARN
  # - ACCESS_ENDPOINTS
  # - STREAMING_EXPERIENCE_SETTINGS
  # - AGENT_ACCESS_CONFIG
  # - AGENT_ACCESS_CONFIG_KMS_KEY_ARN
  # - STORAGE_CONNECTOR_AUTHENTICATION
  # - WEB_AUTHN_REDIRECTION
  # - NETWORK_OPTIMIZER_CONFIGURATION
  ::AWS::Core.define_aws_enum(::AWS::AppStream::StackAttribute, StackAttribute,
    {StorageConnectors, "STORAGE_CONNECTORS", ""},
    {StorageConnectorHomefolders, "STORAGE_CONNECTOR_HOMEFOLDERS", ""},
    {StorageConnectorGoogleDrive, "STORAGE_CONNECTOR_GOOGLE_DRIVE", ""},
    {StorageConnectorOneDrive, "STORAGE_CONNECTOR_ONE_DRIVE", ""},
    {RedirectUrl, "REDIRECT_URL", ""},
    {FeedbackUrl, "FEEDBACK_URL", ""},
    {ThemeName, "THEME_NAME", ""},
    {UserSettings, "USER_SETTINGS", ""},
    {EmbedHostDomains, "EMBED_HOST_DOMAINS", ""},
    {IamRoleArn, "IAM_ROLE_ARN", ""},
    {AccessEndpoints, "ACCESS_ENDPOINTS", ""},
    {StreamingExperienceSettings, "STREAMING_EXPERIENCE_SETTINGS", ""},
    {ContentRedirection, "CONTENT_REDIRECTION", ""},
    {WebAuthnRedirection, "WEB_AUTHN_REDIRECTION", ""},
    {AgentAccessConfig, "AGENT_ACCESS_CONFIG", ""},
    {AgentAccessConfigKmsKeyArn, "AGENT_ACCESS_CONFIG_KMS_KEY_ARN", ""},
    {StorageConnectorAuthentication, "STORAGE_CONNECTOR_AUTHENTICATION", ""},
    {NetworkOptimizerConfiguration, "NETWORK_OPTIMIZER_CONFIGURATION", ""},
  )

  # Describes a stack error.
  class StackError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error code.
    member error_code : (AWS::AppStream::StackErrorCode | ::String), "ErrorCode", converter: AWS::AppStream::Converters::StackErrorCode

    # The error message.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::StackErrorCode, StackErrorCode,
    {StorageConnectorError, "STORAGE_CONNECTOR_ERROR", ""},
    {InternalServiceError, "INTERNAL_SERVICE_ERROR", ""},
  )

  class StartAppBlockBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the app block builder.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class StartAppBlockBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The app block builder.
    member app_block_builder : AWS::AppStream::AppBlockBuilder, "AppBlockBuilder"

    define_shape_methods
  end

  class StartFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the fleet.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class StartFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class StartImageBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the image builder.
    member name : ::String, "Name", required: true

    # The version of the WorkSpaces Applications agent to use for this image
    # builder. To use the latest version of the WorkSpaces Applications
    # agent, specify [LATEST].
    member appstream_agent_version : ::String, "AppstreamAgentVersion"

    define_shape_methods
  end

  class StartImageBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the image builder.
    member image_builder : AWS::AppStream::ImageBuilder, "ImageBuilder"

    define_shape_methods
  end

  class StartSoftwareDeploymentToImageBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the target image builder instance.
    member image_builder_name : ::String, "ImageBuilderName", required: true

    # Whether to retry previously failed license included application
    # deployments.
    member retry_failed_deployments : ::Bool, "RetryFailedDeployments"

    define_shape_methods
  end

  class StartSoftwareDeploymentToImageBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class StopAppBlockBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the app block builder.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class StopAppBlockBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The app block builder.
    member app_block_builder : AWS::AppStream::AppBlockBuilder, "AppBlockBuilder"

    define_shape_methods
  end

  class StopFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the fleet.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class StopFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class StopImageBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the image builder.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class StopImageBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the image builder.
    member image_builder : AWS::AppStream::ImageBuilder, "ImageBuilder"

    define_shape_methods
  end

  # Describes a connector that enables persistent storage for users.
  class StorageConnector
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of storage connector.
    member connector_type : (AWS::AppStream::StorageConnectorType | ::String), "ConnectorType", converter: AWS::AppStream::Converters::StorageConnectorType, required: true

    # The ARN of the storage connector.
    member resource_identifier : ::String, "ResourceIdentifier"

    # The names of the domains for the account.
    member domains : ::Array(::String), "Domains"

    # The OneDrive for Business domains where you require admin consent when
    # users try to link their OneDrive account to WorkSpaces Applications.
    # The attribute can only be specified when ConnectorType=ONE_DRIVE.
    member domains_require_admin_consent : ::Array(::String), "DomainsRequireAdminConsent"

    define_shape_methods
  end

  # Specifies whether users' cloud storage authentication persists across
  # streaming sessions.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::StorageConnectorAuthentication, StorageConnectorAuthentication,
    {ForceReauthentication, "FORCE_REAUTHENTICATION", ""},
    {ReuseCredentials, "REUSE_CREDENTIALS", ""},
  )

  # The type of storage connector.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::StorageConnectorType, StorageConnectorType,
    {Homefolders, "HOMEFOLDERS", ""},
    {GoogleDrive, "GOOGLE_DRIVE", ""},
    {OneDrive, "ONE_DRIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::StreamView, StreamView,
    {App, "APP", ""},
    {Desktop, "DESKTOP", ""},
  )

  # The streaming protocol you want your stack to prefer. This can be UDP or
  # TCP. Currently, UDP is only supported in the Windows native client.
  class StreamingExperienceSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The preferred protocol that you want to use while streaming your
    # application.
    member preferred_protocol : (AWS::AppStream::PreferredProtocol | ::String), "PreferredProtocol", converter: AWS::AppStream::Converters::PreferredProtocol

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags to associate. A tag is a key-value pair, and the value is
    # optional. For example, Environment=Test. If you do not specify a
    # value, Environment=.
    #
    # If you do not specify a value, the value is set to an empty string.
    #
    # Generally allowed characters are: letters, numbers, and spaces
    # representable in UTF-8, and the following special characters:
    #
    # _ . : / = + \ - @
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The custom branding theme, which might include a custom logo, website
  # links, and other branding to display to users.
  class Theme
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The stack that has the custom branding theme.
    member stack_name : ::String, "StackName"

    # The state of the theme.
    member state : (AWS::AppStream::ThemeState | ::String), "State", converter: AWS::AppStream::Converters::ThemeState

    # The browser tab page title.
    member theme_title_text : ::String, "ThemeTitleText"

    # The color that is used for the website links, text, buttons, and
    # catalog page background.
    member theme_styling : (AWS::AppStream::ThemeStyling | ::String), "ThemeStyling", converter: AWS::AppStream::Converters::ThemeStyling

    # The website links that display in the catalog page footer.
    member theme_footer_links : ::Array(AWS::AppStream::ThemeFooterLink), "ThemeFooterLinks"

    # The URL of the logo that displays in the catalog page header.
    member theme_organization_logo_url : ::String, "ThemeOrganizationLogoURL"

    # The URL of the icon that displays at the top of a user's browser tab
    # during streaming sessions.
    member theme_favicon_url : ::String, "ThemeFaviconURL"

    # The time the theme was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::ThemeAttribute, ThemeAttribute,
    {FooterLinks, "FOOTER_LINKS", ""},
  )

  # The website links that display in the catalog page footer.
  class ThemeFooterLink
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the websites that display in the catalog page footer.
    member display_name : ::String, "DisplayName"

    # The URL of the websites that display in the catalog page footer.
    member footer_link_url : ::String, "FooterLinkURL"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::ThemeState, ThemeState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::ThemeStyling, ThemeStyling,
    {LightBlue, "LIGHT_BLUE", ""},
    {Blue, "BLUE", ""},
    {Pink, "PINK", ""},
    {Red, "RED", ""},
  )

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tag keys for the tags to disassociate.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateAppBlockBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique name for the app block builder.
    member name : ::String, "Name", required: true

    # The description of the app block builder.
    member description : ::String, "Description"

    # The display name of the app block builder.
    member display_name : ::String, "DisplayName"

    # The platform of the app block builder.
    #
    # `WINDOWS_SERVER_2019` is the only valid value.
    member platform : (AWS::AppStream::PlatformType | ::String), "Platform", converter: AWS::AppStream::Converters::PlatformType

    # The instance type to use when launching the app block builder. The
    # following instance types are available:
    #
    # - stream.standard.small
    # - stream.standard.medium
    # - stream.standard.large
    # - stream.standard.xlarge
    # - stream.standard.2xlarge
    member instance_type : ::String, "InstanceType"

    # The VPC configuration for the app block builder.
    #
    # App block builders require that you specify at least two subnets in
    # different availability zones.
    member vpc_config : AWS::AppStream::VpcConfig, "VpcConfig"

    # Enables or disables default internet access for the app block builder.
    member enable_default_internet_access : ::Bool, "EnableDefaultInternetAccess"

    # The Amazon Resource Name (ARN) of the IAM role to apply to the app
    # block builder. To assume a role, the app block builder calls the AWS
    # Security Token Service (STS) `AssumeRole` API operation and passes the
    # ARN of the role to use. The operation creates a new session with
    # temporary credentials. WorkSpaces Applications retrieves the temporary
    # credentials and creates the **appstream_machine_role** credential
    # profile on the instance.
    #
    # For more information, see [Using an IAM Role to Grant Permissions to
    # Applications and Scripts Running on WorkSpaces Applications Streaming
    # Instances](https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member iam_role_arn : ::String, "IamRoleArn"

    # The list of interface VPC endpoint (interface endpoint) objects.
    # Administrators can connect to the app block builder only through the
    # specified endpoints.
    member access_endpoints : ::Array(AWS::AppStream::AccessEndpoint), "AccessEndpoints"

    # The attributes to delete from the app block builder.
    member attributes_to_delete : ::Array((AWS::AppStream::AppBlockBuilderAttribute | ::String)), "AttributesToDelete", converter: ::JSON::ArrayConverter(AWS::AppStream::Converters::AppBlockBuilderAttribute)

    # Set to true to disable Instance Metadata Service Version 1 (IMDSv1)
    # and enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
    member disable_imdsv1 : ::Bool, "DisableIMDSV1"

    define_shape_methods
  end

  class UpdateAppBlockBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The app block builder.
    member app_block_builder : AWS::AppStream::AppBlockBuilder, "AppBlockBuilder"

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the application. This name is visible to users when
    # display name is not specified.
    member name : ::String, "Name", required: true

    # The display name of the application. This name is visible to users in
    # the application catalog.
    member display_name : ::String, "DisplayName"

    # The description of the application.
    member description : ::String, "Description"

    # The icon S3 location of the application.
    member icon_s3_location : AWS::AppStream::S3Location, "IconS3Location"

    # The launch path of the application.
    member launch_path : ::String, "LaunchPath"

    # The working directory of the application.
    member working_directory : ::String, "WorkingDirectory"

    # The launch parameters of the application.
    member launch_parameters : ::String, "LaunchParameters"

    # The ARN of the app block.
    member app_block_arn : ::String, "AppBlockArn"

    # The attributes to delete for an application.
    member attributes_to_delete : ::Array((AWS::AppStream::ApplicationAttribute | ::String)), "AttributesToDelete", converter: ::JSON::ArrayConverter(AWS::AppStream::Converters::ApplicationAttribute)

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The application.
    member application : AWS::AppStream::Application, "Application"

    define_shape_methods
  end

  class UpdateDirectoryConfigRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Directory Config object.
    member directory_name : ::String, "DirectoryName", required: true

    # The distinguished names of the organizational units for computer
    # accounts.
    member organizational_unit_distinguished_names : ::Array(::String), "OrganizationalUnitDistinguishedNames"

    # The credentials for the service account used by the fleet or image
    # builder to connect to the directory.
    member service_account_credentials : AWS::AppStream::ServiceAccountCredentials, "ServiceAccountCredentials"

    # The certificate-based authentication properties used to authenticate
    # SAML 2.0 Identity Provider (IdP) user identities to Active Directory
    # domain-joined streaming instances. Fallback is turned on by default
    # when certificate-based authentication is **Enabled** . Fallback allows
    # users to log in using their AD domain password if certificate-based
    # authentication is unsuccessful, or to unlock a desktop lock screen.
    # **Enabled_no_directory_login_fallback** enables certificate-based
    # authentication, but does not allow users to log in using their AD
    # domain password. Users will be disconnected to re-authenticate using
    # certificates.
    member certificate_based_auth_properties : AWS::AppStream::CertificateBasedAuthProperties, "CertificateBasedAuthProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_name="
      @directory_name.inspect(io)
      io << ", organizational_unit_distinguished_names="
      @organizational_unit_distinguished_names.inspect(io)
      io << ", service_account_credentials="
      io << "[REDACTED]"
      io << ", certificate_based_auth_properties="
      @certificate_based_auth_properties.inspect(io)
      io << ">"
    end
  end

  class UpdateDirectoryConfigResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the Directory Config object.
    member directory_config : AWS::AppStream::DirectoryConfig, "DirectoryConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateEntitlementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the entitlement.
    member name : ::String, "Name", required: true

    # **Required.**
    # The name of the stack with which the entitlement is associated.
    member stack_name : ::String, "StackName", required: true

    # The description of the entitlement.
    member description : ::String, "Description"

    # Specifies whether all or only selected apps are entitled.
    member app_visibility : (AWS::AppStream::AppVisibility | ::String), "AppVisibility", converter: AWS::AppStream::Converters::AppVisibility

    # The attributes of the entitlement.
    member attributes : ::Array(AWS::AppStream::EntitlementAttribute), "Attributes"

    define_shape_methods
  end

  class UpdateEntitlementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The entitlement.
    member entitlement : AWS::AppStream::Entitlement, "Entitlement"

    define_shape_methods
  end

  class UpdateFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the image used to create the fleet.
    member image_name : ::String, "ImageName"

    # The ARN of the public, private, or shared image to use.
    member image_arn : ::String, "ImageArn"

    # A unique name for the fleet.
    member name : ::String, "Name"

    # The instance type to use when launching fleet instances. The following
    # instance types are available:
    #
    # - stream.standard.small
    # - stream.standard.medium
    # - stream.standard.large
    # - stream.standard.xlarge
    # - stream.standard.2xlarge
    # - stream.compute.large
    # - stream.compute.xlarge
    # - stream.compute.2xlarge
    # - stream.compute.4xlarge
    # - stream.compute.8xlarge
    # - stream.memory.large
    # - stream.memory.xlarge
    # - stream.memory.2xlarge
    # - stream.memory.4xlarge
    # - stream.memory.8xlarge
    # - stream.memory.z1d.large
    # - stream.memory.z1d.xlarge
    # - stream.memory.z1d.2xlarge
    # - stream.memory.z1d.3xlarge
    # - stream.memory.z1d.6xlarge
    # - stream.memory.z1d.12xlarge
    # - stream.graphics.g4dn.xlarge
    # - stream.graphics.g4dn.2xlarge
    # - stream.graphics.g4dn.4xlarge
    # - stream.graphics.g4dn.8xlarge
    # - stream.graphics.g4dn.12xlarge
    # - stream.graphics.g4dn.16xlarge
    # - stream.graphics.g5.xlarge
    # - stream.graphics.g5.2xlarge
    # - stream.graphics.g5.4xlarge
    # - stream.graphics.g5.8xlarge
    # - stream.graphics.g5.16xlarge
    # - stream.graphics.g5.12xlarge
    # - stream.graphics.g5.24xlarge
    # - stream.graphics.g6.xlarge
    # - stream.graphics.g6.2xlarge
    # - stream.graphics.g6.4xlarge
    # - stream.graphics.g6.8xlarge
    # - stream.graphics.g6.16xlarge
    # - stream.graphics.g6.12xlarge
    # - stream.graphics.g6.24xlarge
    # - stream.graphics.gr6.4xlarge
    # - stream.graphics.gr6.8xlarge
    # - stream.graphics.g6f.large
    # - stream.graphics.g6f.xlarge
    # - stream.graphics.g6f.2xlarge
    # - stream.graphics.g6f.4xlarge
    # - stream.graphics.gr6f.4xlarge
    # - stream.graphics.g7.2xlarge
    # - stream.graphics.g7.4xlarge
    # - stream.graphics.g7.8xlarge
    # - stream.graphics.g7.12xlarge
    # - stream.graphics.g7.24xlarge
    # - stream.graphics.g7.48xlarge
    #
    # The following instance types are available for Elastic fleets:
    #
    # - stream.standard.small
    # - stream.standard.medium
    # - stream.standard.large
    # - stream.standard.xlarge
    # - stream.standard.2xlarge
    member instance_type : ::String, "InstanceType"

    # The desired capacity for the fleet. This is not allowed for Elastic
    # fleets.
    member compute_capacity : AWS::AppStream::ComputeCapacity, "ComputeCapacity"

    # The VPC configuration for the fleet. This is required for Elastic
    # fleets, but not required for other fleet types. Elastic fleets require
    # that you specify at least two subnets in different availability zones.
    member vpc_config : AWS::AppStream::VpcConfig, "VpcConfig"

    # The maximum amount of time that a streaming session can remain active,
    # in seconds. If users are still connected to a streaming instance five
    # minutes before this limit is reached, they are prompted to save any
    # open documents before being disconnected. After this time elapses, the
    # instance is terminated and replaced by a new instance.
    #
    # Specify a value between 600 and 432000.
    member max_user_duration_in_seconds : ::Int32, "MaxUserDurationInSeconds"

    # The amount of time that a streaming session remains active after users
    # disconnect. If users try to reconnect to the streaming session after a
    # disconnection or network interruption within this time interval, they
    # are connected to their previous session. Otherwise, they are connected
    # to a new session with a new streaming instance.
    #
    # Specify a value between 60 and 432000.
    member disconnect_timeout_in_seconds : ::Int32, "DisconnectTimeoutInSeconds"

    # **Deprecated.**
    #
    # Deletes the VPC association for the specified fleet.
    member delete_vpc_config : ::Bool, "DeleteVpcConfig"

    # The description to display.
    member description : ::String, "Description"

    # The fleet name to display.
    member display_name : ::String, "DisplayName"

    # Enables or disables default internet access for the fleet.
    member enable_default_internet_access : ::Bool, "EnableDefaultInternetAccess"

    # The name of the directory and organizational unit (OU) to use to join
    # the fleet to a Microsoft Active Directory domain.
    member domain_join_info : AWS::AppStream::DomainJoinInfo, "DomainJoinInfo"

    # The amount of time that users can be idle (inactive) before they are
    # disconnected from their streaming session and the
    # `DisconnectTimeoutInSeconds` time interval begins. Users are notified
    # before they are disconnected due to inactivity. If users try to
    # reconnect to the streaming session before the time interval specified
    # in `DisconnectTimeoutInSeconds` elapses, they are connected to their
    # previous session. Users are considered idle when they stop providing
    # keyboard or mouse input during their streaming session. File uploads
    # and downloads, audio in, audio out, and pixels changing do not qualify
    # as user activity. If users continue to be idle after the time interval
    # in `IdleDisconnectTimeoutInSeconds` elapses, they are disconnected.
    #
    # To prevent users from being disconnected due to inactivity, specify a
    # value of 0. Otherwise, specify a value between 60 and 36000. The
    # default value is 0.
    #
    # **Note:**
    #
    # If you enable this feature, we recommend that you specify a value that
    # corresponds exactly to a whole number of minutes (for example, 60,
    # 120, and 180). If you don't do this, the value is rounded to the
    # nearest minute. For example, if you specify a value of 70, users are
    # disconnected after 1 minute of inactivity. If you specify a value that
    # is at the midpoint between two different minutes, the value is rounded
    # up. For example, if you specify a value of 90, users are disconnected
    # after 2 minutes of inactivity.
    member idle_disconnect_timeout_in_seconds : ::Int32, "IdleDisconnectTimeoutInSeconds"

    # The fleet attributes to delete.
    member attributes_to_delete : ::Array((AWS::AppStream::FleetAttribute | ::String)), "AttributesToDelete", converter: ::JSON::ArrayConverter(AWS::AppStream::Converters::FleetAttribute)

    # The Amazon Resource Name (ARN) of the IAM role to apply to the fleet.
    # To assume a role, a fleet instance calls the AWS Security Token
    # Service (STS) `AssumeRole` API operation and passes the ARN of the
    # role to use. The operation creates a new session with temporary
    # credentials. WorkSpaces Applications retrieves the temporary
    # credentials and creates the **appstream_machine_role** credential
    # profile on the instance.
    #
    # For more information, see [Using an IAM Role to Grant Permissions to
    # Applications and Scripts Running on WorkSpaces Applications Streaming
    # Instances](https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    member iam_role_arn : ::String, "IamRoleArn"

    # The WorkSpaces Applications view that is displayed to your users when
    # they stream from the fleet. When `APP` is specified, only the windows
    # of applications opened by users display. When `DESKTOP` is specified,
    # the standard desktop that is provided by the operating system
    # displays.
    #
    # The default value is `APP`.
    member stream_view : (AWS::AppStream::StreamView | ::String), "StreamView", converter: AWS::AppStream::Converters::StreamView

    # The platform of the fleet. WINDOWS_SERVER_2019, AMAZON_LINUX2 and
    # UBUNTU_PRO_2404 are supported for Elastic fleets.
    member platform : (AWS::AppStream::PlatformType | ::String), "Platform", converter: AWS::AppStream::Converters::PlatformType

    # The maximum number of concurrent sessions for a fleet.
    member max_concurrent_sessions : ::Int32, "MaxConcurrentSessions"

    # The USB device filter strings that specify which USB devices a user
    # can redirect to the fleet streaming session, when using the Windows
    # native client. This is allowed but not required for Elastic fleets.
    member usb_device_filter_strings : ::Array(::String), "UsbDeviceFilterStrings"

    # The S3 location of the session scripts configuration zip file. This
    # only applies to Elastic fleets.
    member session_script_s3_location : AWS::AppStream::S3Location, "SessionScriptS3Location"

    # The maximum number of user sessions on an instance. This only applies
    # to multi-session fleets.
    member max_sessions_per_instance : ::Int32, "MaxSessionsPerInstance"

    # Set to true to disable Instance Metadata Service Version 1 (IMDSv1)
    # and enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
    #
    # **Note:**
    #
    # Before disabling IMDSv1, ensure your WorkSpaces Applications images
    # are running the agent version or managed image update released on or
    # after January 16, 2024 to support IMDSv2 enforcement.
    member disable_imdsv1 : ::Bool, "DisableIMDSV1"

    # The updated configuration for the root volume of fleet instances. Note
    # that volume size cannot be decreased below the image volume size.
    member root_volume_config : AWS::AppStream::VolumeConfig, "RootVolumeConfig"

    define_shape_methods
  end

  class UpdateFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the fleet.
    member fleet : AWS::AppStream::Fleet, "Fleet"

    define_shape_methods
  end

  class UpdateImageBuilderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the image builder.
    member name : ::String, "Name", required: true

    # The description to display.
    member description : ::String, "Description"

    # The image builder name to display.
    member display_name : ::String, "DisplayName"

    # The configuration for agent access on the image builder. Specify this
    # to update agent access settings. To remove agent access, use
    # AttributesToDelete with the AGENT_ACCESS_CONFIG value.
    member agent_access_config : AWS::AppStream::ImageBuilderAgentAccessConfigForUpdate, "AgentAccessConfig"

    # The image builder attributes to delete.
    member attributes_to_delete : ::Array((AWS::AppStream::ImageBuilderAttribute | ::String)), "AttributesToDelete", converter: ::JSON::ArrayConverter(AWS::AppStream::Converters::ImageBuilderAttribute)

    define_shape_methods
  end

  class UpdateImageBuilderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the image builder.
    member image_builder : AWS::AppStream::ImageBuilder, "ImageBuilder"

    define_shape_methods
  end

  class UpdateImagePermissionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the private image.
    member name : ::String, "Name", required: true

    # **Required.**
    # The 12-digit identifier of the AWS account for which you want add or
    # update image permissions.
    member shared_account_id : ::String, "SharedAccountId", required: true

    # **Required.**
    # The permissions for the image.
    member image_permissions : AWS::AppStream::ImagePermissions, "ImagePermissions", required: true

    define_shape_methods
  end

  class UpdateImagePermissionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateStackRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The stack name to display.
    member display_name : ::String, "DisplayName"

    # The description to display.
    member description : ::String, "Description"

    # **Required.**
    # The name of the stack.
    member name : ::String, "Name", required: true

    # The storage connectors to enable.
    member storage_connectors : ::Array(AWS::AppStream::StorageConnector), "StorageConnectors"

    # **Deprecated.**
    #
    # Deletes the storage connectors currently enabled for the stack.
    member delete_storage_connectors : ::Bool, "DeleteStorageConnectors"

    # The URL that users are redirected to after their streaming session
    # ends.
    member redirect_url : ::String, "RedirectURL"

    # The URL that users are redirected to after they choose the Send
    # Feedback link. If no URL is specified, no Send Feedback link is
    # displayed.
    member feedback_url : ::String, "FeedbackURL"

    # The stack attributes to delete.
    member attributes_to_delete : ::Array((AWS::AppStream::StackAttribute | ::String)), "AttributesToDelete", converter: ::JSON::ArrayConverter(AWS::AppStream::Converters::StackAttribute)

    # The actions that are enabled or disabled for users during their
    # streaming sessions. By default, these actions are enabled.
    member user_settings : ::Array(AWS::AppStream::UserSetting), "UserSettings"

    # The persistent application settings for users of a stack. When these
    # settings are enabled, changes that users make to applications and
    # Windows settings are automatically saved after each session and
    # applied to the next session.
    member application_settings : AWS::AppStream::ApplicationSettings, "ApplicationSettings"

    # The list of interface VPC endpoint (interface endpoint) objects. Users
    # of the stack can connect to WorkSpaces Applications only through the
    # specified endpoints.
    member access_endpoints : ::Array(AWS::AppStream::AccessEndpoint), "AccessEndpoints"

    # The domains where WorkSpaces Applications streaming sessions can be
    # embedded in an iframe. You must approve the domains that you want to
    # host embedded WorkSpaces Applications streaming sessions.
    member embed_host_domains : ::Array(::String), "EmbedHostDomains"

    # The streaming protocol you want your stack to prefer. This can be UDP
    # or TCP. Currently, UDP is only supported in the Windows native client.
    member streaming_experience_settings : AWS::AppStream::StreamingExperienceSettings, "StreamingExperienceSettings"

    # Configuration for bidirectional URL redirection between the streaming
    # session and the local client. Use HostToClient to redirect URLs from
    # the remote desktop to the local browser.
    member content_redirection : AWS::AppStream::ContentRedirection, "ContentRedirection"

    # Configuration for WebAuthn redirection between the streaming session
    # and the user's local device. Use ProcessCompatibilityList to specify
    # which processes can use WebAuthn redirection on Windows fleets. To
    # remove WebAuthn redirection, use AttributesToDelete with the
    # WEB_AUTHN_REDIRECTION value.
    member web_authn_redirection : AWS::AppStream::WebAuthnRedirection, "WebAuthnRedirection"

    # The configuration for agent access on the stack. Specify this to
    # update agent access settings. To remove agent access, use
    # AttributesToDelete with the AGENT_ACCESS_CONFIG value.
    member agent_access_config : AWS::AppStream::AgentAccessConfigForUpdate, "AgentAccessConfig"

    # Specifies whether users' cloud storage authentication persists across
    # streaming sessions. When you specify FORCE_REAUTHENTICATION,
    # WorkSpaces Applications removes the stored authentication for the
    # stack's OneDrive and Google Drive connectors when a user's session
    # ends. The user links their cloud storage again on their next session.
    # To clear this attribute, add STORAGE_CONNECTOR_AUTHENTICATION to
    # AttributesToDelete.
    member storage_connector_authentication : (AWS::AppStream::StorageConnectorAuthentication | ::String), "StorageConnectorAuthentication", converter: AWS::AppStream::Converters::StorageConnectorAuthentication

    # The network optimization configuration for the stack. If you omit this
    # parameter, the current configuration is unchanged. To return the stack
    # to the AWS default, use AttributesToDelete with the
    # NETWORK_OPTIMIZER_CONFIGURATION value.
    member network_optimizer_configuration : AWS::AppStream::NetworkOptimizerConfiguration, "NetworkOptimizerConfiguration"

    define_shape_methods
  end

  class UpdateStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the stack.
    member stack : AWS::AppStream::Stack, "Stack"

    define_shape_methods
  end

  class UpdateThemeForStackRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack for the theme.
    member stack_name : ::String, "StackName", required: true

    # The links that are displayed in the footer of the streaming
    # application catalog page. These links are helpful resources for users,
    # such as the organization's IT support and product marketing sites.
    member footer_links : ::Array(AWS::AppStream::ThemeFooterLink), "FooterLinks"

    # The title that is displayed at the top of the browser tab during
    # users' application streaming sessions.
    member title_text : ::String, "TitleText"

    # The color theme that is applied to website links, text, and buttons.
    # These colors are also applied as accents in the background for the
    # streaming application catalog page.
    member theme_styling : (AWS::AppStream::ThemeStyling | ::String), "ThemeStyling", converter: AWS::AppStream::Converters::ThemeStyling

    # The organization logo that appears on the streaming application
    # catalog page.
    member organization_logo_s3_location : AWS::AppStream::S3Location, "OrganizationLogoS3Location"

    # The S3 location of the favicon. The favicon enables users to recognize
    # their application streaming site in a browser full of tabs or
    # bookmarks. It is displayed at the top of the browser tab for the
    # application streaming site during users' streaming sessions.
    member favicon_s3_location : AWS::AppStream::S3Location, "FaviconS3Location"

    # Specifies whether custom branding should be applied to catalog page or
    # not.
    member state : (AWS::AppStream::ThemeState | ::String), "State", converter: AWS::AppStream::Converters::ThemeState

    # The attributes to delete.
    member attributes_to_delete : ::Array((AWS::AppStream::ThemeAttribute | ::String)), "AttributesToDelete", converter: ::JSON::ArrayConverter(AWS::AppStream::Converters::ThemeAttribute)

    define_shape_methods
  end

  class UpdateThemeForStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The theme object that contains the metadata of the custom branding.
    member theme : AWS::AppStream::Theme, "Theme"

    define_shape_methods
  end

  # Configuration for URL redirection in a specific direction
  # (host-to-client or client-to-host). When enabled, URLs matching the
  # allowed or denied patterns are redirected accordingly. The denied list
  # takes precedence over the allowed list.
  class UrlRedirectionConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Whether URL redirection is enabled for this direction.
    member enabled : ::Bool, "Enabled", required: true

    # List of URL patterns that are allowed to be redirected. URLs matching
    # these patterns will be redirected unless they also match a pattern in
    # the denied list.
    member allowed_urls : ::Array(::String), "AllowedUrls"

    # List of URL patterns that are denied from redirection. This list takes
    # precedence over the allowed list.
    member denied_urls : ::Array(::String), "DeniedUrls"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::UsageReportExecutionErrorCode, UsageReportExecutionErrorCode,
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {InternalServiceError, "INTERNAL_SERVICE_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::UsageReportSchedule, UsageReportSchedule,
    {Daily, "DAILY", ""},
  )

  # Describes information about the usage report subscription.
  class UsageReportSubscription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon S3 bucket where generated reports are stored.
    #
    # If you enabled on-instance session scripts and Amazon S3 logging for
    # your session script configuration, WorkSpaces Applications created an
    # S3 bucket to store the script output. The bucket is unique to your
    # account and Region. When you enable usage reporting in this case,
    # WorkSpaces Applications uses the same bucket to store your usage
    # reports. If you haven't already enabled on-instance session scripts,
    # when you enable usage reports, WorkSpaces Applications creates a new
    # S3 bucket.
    member s3_bucket_name : ::String, "S3BucketName"

    # The schedule for generating usage reports.
    member schedule : (AWS::AppStream::UsageReportSchedule | ::String), "Schedule", converter: AWS::AppStream::Converters::UsageReportSchedule

    # The time when the last usage report was generated.
    member last_generated_report_date : ::Time, "LastGeneratedReportDate", converter: AWS::JSON::EpochSecondsConverter

    # The errors that were returned if usage reports couldn't be generated.
    member subscription_errors : ::Array(AWS::AppStream::LastReportGenerationExecutionError), "SubscriptionErrors"

    define_shape_methods
  end

  # Describes a user in the user pool.
  class User
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the user.
    member arn : ::String, "Arn"

    # The email address of the user.
    #
    # **Note:**
    #
    # Users' email addresses are case-sensitive.
    member user_name : ::String, "UserName"

    # Specifies whether the user in the user pool is enabled.
    member enabled : ::Bool, "Enabled"

    # The status of the user in the user pool. The status can be one of the
    # following:
    #
    # - UNCONFIRMED – The user is created but not confirmed.
    # - CONFIRMED – The user is confirmed.
    # - ARCHIVED – The user is no longer active.
    # - COMPROMISED – The user is disabled because of a potential security
    #   threat.
    # - UNKNOWN – The user status is not known.
    member status : ::String, "Status"

    # The first name, or given name, of the user.
    member first_name : ::String, "FirstName"

    # The last name, or surname, of the user.
    member last_name : ::String, "LastName"

    # The date and time the user was created in the user pool.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # **Required.**
    # The authentication type for the user.
    member authentication_type : (AWS::AppStream::AuthenticationType | ::String), "AuthenticationType", converter: AWS::AppStream::Converters::AuthenticationType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", user_name="
      io << "[REDACTED]"
      io << ", enabled="
      @enabled.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", created_time="
      @created_time.inspect(io)
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ">"
    end
  end

  # The user control mode for agent sessions.
  #
  # - VIEW_ONLY - Users can view and observe agent actions as they happen.
  # - VIEW_STOP - Users can view agent actions and stop the agent if needed.
  # - DISABLED - Users cannot view or stop the agent session.
  ::AWS::Core.define_aws_enum(::AWS::AppStream::UserControlMode, UserControlMode,
    {ViewOnly, "VIEW_ONLY", ""},
    {ViewStop, "VIEW_STOP", ""},
    {Disabled, "DISABLED", ""},
  )

  # Describes an action and whether the action is enabled or disabled for
  # users during their streaming sessions.
  class UserSetting
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The action you want to enable or disable. Choose from the following:
    #
    # AUTO_TIME_ZONE_REDIRECTION
    #
    # Controls whether the streaming session's time zone matches the time
    # zone of your local device.
    #
    # CLIPBOARD_COPY_FROM_LOCAL_DEVICE
    #
    # Controls whether you can copy data from your local device and paste it
    # into the streaming session.
    #
    # CLIPBOARD_COPY_TO_LOCAL_DEVICE
    #
    # Controls whether you can copy data from the streaming session and
    # paste it to your local device.
    #
    # DOMAIN_PASSWORD_SIGNIN
    #
    # Controls whether you can sign in to a domain-joined streaming session
    # by using your password.
    #
    # DOMAIN_SMART_CARD_SIGNIN
    #
    # Controls whether you can sign in to a domain-joined streaming session
    # by using a smart card.
    #
    # FILE_DOWNLOAD
    #
    # Controls whether you can download files from the streaming session to
    # your local device.
    #
    # FILE_UPLOAD
    #
    # Controls whether you can upload files from your local device to the
    # streaming session.
    #
    # PRINTING_TO_LOCAL_DEVICE
    #
    # Controls whether you can print from the streaming session to a printer
    # on your local device.
    #
    # SMART_CARD_REDIRECTION
    #
    # Controls whether smart cards connected to your local device are
    # redirected into the streaming session. Applications in the session can
    # access the local smart card for use cases such as authentication,
    # digital signing, and email encryption.
    #
    # **Note:**
    #
    # Smart card redirection was on by default for existing streaming
    # sessions that use a Windows single-session fleet. To preserve that
    # behavior, `SMART_CARD_REDIRECTION` is `ENABLED` by default on existing
    # stacks associated with Windows single-session fleets. To turn it off,
    # call `UpdateStack` with `SMART_CARD_REDIRECTION` set to `DISABLED`,
    # and use an image that includes the latest WorkSpaces Applications
    # agent version.
    member action : (AWS::AppStream::Action | ::String), "Action", converter: AWS::AppStream::Converters::Action, required: true

    # **Required.**
    # Specifies whether to turn the action on or off.
    member permission : (AWS::AppStream::Permission | ::String), "Permission", converter: AWS::AppStream::Converters::Permission, required: true

    # Specifies the number of characters that can be copied by end users
    # from the local device to the remote session, and to the local device
    # from the remote session.
    #
    # This can be specified only for the `CLIPBOARD_COPY_FROM_LOCAL_DEVICE`
    # and `CLIPBOARD_COPY_TO_LOCAL_DEVICE` actions.
    #
    # This defaults to 20,971,520 (20 MB) when unspecified and the
    # permission is `ENABLED`. This can't be specified when the permission
    # is `DISABLED`.
    #
    # The value can be between 1 and 20,971,520 (20 MB).
    member maximum_length : ::Int32, "MaximumLength"

    define_shape_methods
  end

  # Describes a user in the user pool and the associated stack.
  class UserStackAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stack that is associated with the user.
    member stack_name : ::String, "StackName", required: true

    # **Required.**
    # The email address of the user who is associated with the stack.
    #
    # **Note:**
    #
    # Users' email addresses are case-sensitive.
    member user_name : ::String, "UserName", required: true

    # **Required.**
    # The authentication type for the user.
    member authentication_type : (AWS::AppStream::AuthenticationType | ::String), "AuthenticationType", converter: AWS::AppStream::Converters::AuthenticationType, required: true

    # Specifies whether a welcome email is sent to a user after the user is
    # created in the user pool.
    member send_email_notification : ::Bool, "SendEmailNotification"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stack_name="
      @stack_name.inspect(io)
      io << ", user_name="
      io << "[REDACTED]"
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ", send_email_notification="
      @send_email_notification.inspect(io)
      io << ">"
    end
  end

  # Describes the error that is returned when a user can’t be associated
  # with or disassociated from a stack.
  class UserStackAssociationError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the user and associated stack.
    member user_stack_association : AWS::AppStream::UserStackAssociation, "UserStackAssociation"

    # The error code for the error that is returned when a user can’t be
    # associated with or disassociated from a stack.
    member error_code : (AWS::AppStream::UserStackAssociationErrorCode | ::String), "ErrorCode", converter: AWS::AppStream::Converters::UserStackAssociationErrorCode

    # The error message for the error that is returned when a user can’t
    # be associated with or disassociated from a stack.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_stack_association="
      io << "[REDACTED]"
      io << ", error_code="
      @error_code.inspect(io)
      io << ", error_message="
      @error_message.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AppStream::UserStackAssociationErrorCode, UserStackAssociationErrorCode,
    {StackNotFound, "STACK_NOT_FOUND", ""},
    {UserNameNotFound, "USER_NAME_NOT_FOUND", ""},
    {DirectoryNotFound, "DIRECTORY_NOT_FOUND", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppStream::VisibilityType, VisibilityType,
    {Public, "PUBLIC", ""},
    {Private, "PRIVATE", ""},
    {Shared, "SHARED", ""},
  )

  # Configuration for the root volume of fleet instances and image builders.
  # This allows you to customize the storage capacity beyond the default 200
  # GB.
  class VolumeConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The size of the root volume in GB. Valid range is 200-500 GB. The
    # default is 200 GB, which is included in the hourly instance rate.
    # Additional storage beyond 200 GB incurs extra charges and applies to
    # instances regardless of their running state.
    member volume_size_in_gb : ::Int32, "VolumeSizeInGb"

    define_shape_methods
  end

  # Describes VPC configuration information for fleets and image builders.
  class VpcConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifiers of the subnets to which a network interface is
    # attached from the fleet instance or image builder instance. Fleet
    # instances use one or more subnets. Image builder instances use one
    # subnet.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The identifiers of the security groups for the fleet or image builder.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    define_shape_methods
  end

  # Describes the WebAuthn redirection configuration for a stack. With
  # WebAuthn redirection, your users can complete passkey and security-key
  # authentication from a streaming session by using an authenticator
  # attached to their local device.
  class WebAuthnRedirection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies whether WebAuthn redirection is enabled for the stack.
    member enabled : ::Bool, "Enabled", required: true

    # The list of process executable names for which you enable WebAuthn
    # redirection. For example, chrome.exe.
    member process_compatibility_list : ::Array(::String), "ProcessCompatibilityList"

    define_shape_methods
  end
end
