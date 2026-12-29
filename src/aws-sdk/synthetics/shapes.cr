require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Synthetics
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have permission to perform this operation on this resource.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that specifies a replica location for a canary, including
  # the Region and optional VPC configuration.
  class AddReplicaLocationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Region where the canary replica should be
    # created, for example `us-east-1`.
    member location : ::String, "Location", required: true

    # The VPC configuration to use for the canary replica in this location.
    # If not specified, the replica runs without VPC connectivity.
    member vpc_config : AWS::Synthetics::VpcConfigInput, "VpcConfig"

    # The Amazon Resource Name (ARN) of the customer-managed AWS Key
    # Management Service (AWS KMS) key used to encrypt the canary replica's
    # AWS Lambda function environment variables at rest. If you don't
    # specify a value, the service uses an AWS-managed key.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  # A structure that contains the configuration for canary artifacts,
  # including the encryption-at-rest settings for artifacts that the canary
  # uploads to Amazon S3.
  class ArtifactConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A structure that contains the configuration of the encryption-at-rest
    # settings for artifacts that the canary uploads to Amazon S3. Artifact
    # encryption functionality is available only for canaries that use
    # Synthetics runtime version syn-nodejs-puppeteer-3.3 or later. For more
    # information, see [Encrypting canary
    # artifacts](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_artifact_encryption.html)
    member s3_encryption : AWS::Synthetics::S3EncryptionConfig, "S3Encryption"

    define_shape_methods
  end

  # A structure that contains the configuration for canary artifacts,
  # including the encryption-at-rest settings for artifacts that the canary
  # uploads to Amazon S3.
  class ArtifactConfigOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the configuration of encryption settings for
    # canary artifacts that are stored in Amazon S3.
    member s3_encryption : AWS::Synthetics::S3EncryptionConfig, "S3Encryption"

    define_shape_methods
  end

  class AssociateResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the group. You can specify the group name, the ARN, or the
    # group ID as the `GroupIdentifier`.
    member group_identifier : ::String, "GroupIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupIdentifier"}

    # **Required.**
    # The ARN of the canary that you want to associate with the specified
    # group.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class AssociateResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was not valid.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  # A structure representing a screenshot that is used as a baseline during
  # visual monitoring comparisons made by the canary.
  class BaseScreenshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the screenshot. This is generated the first time the
    # canary is run after the `UpdateCanary` operation that specified for
    # this canary to perform visual monitoring.
    member screenshot_name : ::String, "ScreenshotName", required: true

    # Coordinates that define the part of a screen to ignore during
    # screenshot comparisons. To obtain the coordinates to use here, use the
    # CloudWatch console to draw the boundaries on the screen. For more
    # information, see [Editing or deleting a
    # canary](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/synthetics_canaries_deletion.html)
    member ignore_coordinates : ::Array(::String), "IgnoreCoordinates"

    define_shape_methods
  end

  # A structure that specifies the browser type to use for a canary run.
  class BrowserConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The browser type associated with this browser configuration.
    member browser_type : (AWS::Synthetics::BrowserType | ::String), "BrowserType", converter: AWS::Synthetics::Converters::BrowserType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::BrowserType, BrowserType,
    {Chrome, "CHROME", ""},
    {Firefox, "FIREFOX", ""},
  )

  # This structure contains all information about one canary in your
  # account.
  class Canary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of this canary.
    member id : ::String, "Id"

    # The name of the canary.
    member name : ::String, "Name"

    member code : AWS::Synthetics::CanaryCodeOutput, "Code"

    # The ARN of the IAM role used to run the canary. This role must include
    # `lambda.amazonaws.com` as a principal in the trust policy.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # A structure that contains information about how often the canary is to
    # run, and when these runs are to stop.
    member schedule : AWS::Synthetics::CanaryScheduleOutput, "Schedule"

    member run_config : AWS::Synthetics::CanaryRunConfigOutput, "RunConfig"

    # The number of days to retain data about successful runs of this
    # canary.
    #
    # This setting affects the range of information returned by
    # [GetCanaryRuns](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_GetCanaryRuns.html),
    # as well as the range of information displayed in the Synthetics
    # console.
    member success_retention_period_in_days : ::Int32, "SuccessRetentionPeriodInDays"

    # The number of days to retain data about failed runs of this canary.
    #
    # This setting affects the range of information returned by
    # [GetCanaryRuns](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_GetCanaryRuns.html),
    # as well as the range of information displayed in the Synthetics
    # console.
    member failure_retention_period_in_days : ::Int32, "FailureRetentionPeriodInDays"

    # A structure that contains information about the canary's status.
    member status : AWS::Synthetics::CanaryStatus, "Status"

    # A structure that contains information about when the canary was
    # created, modified, and most recently run.
    member timeline : AWS::Synthetics::CanaryTimeline, "Timeline"

    # The location in Amazon S3 where Synthetics stores artifacts from the
    # runs of this canary. Artifacts include the log file, screenshots, and
    # HAR files.
    member artifact_s3_location : ::String, "ArtifactS3Location"

    # The ARN of the Lambda function that is used as your canary's engine.
    # For more information about Lambda ARN format, see [Resources and
    # Conditions for Lambda
    # Actions](https://docs.aws.amazon.com/lambda/latest/dg/lambda-api-permissions-ref.html).
    member engine_arn : ::String, "EngineArn"

    # Specifies the runtime version to use for the canary. For more
    # information about runtime versions, see [Canary Runtime
    # Versions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Library.html).
    member runtime_version : ::String, "RuntimeVersion"

    member vpc_config : AWS::Synthetics::VpcConfigOutput, "VpcConfig"

    # If this canary performs visual monitoring by comparing screenshots,
    # this structure contains the ID of the canary run to use as the
    # baseline for screenshots, and the coordinates of any parts of the
    # screen to ignore during the visual monitoring comparison.
    member visual_reference : AWS::Synthetics::VisualReferenceOutput, "VisualReference"

    # Specifies whether to also delete the Lambda functions and layers used
    # by this canary when the canary is deleted. If it is `AUTOMATIC`, the
    # Lambda functions and layers will be deleted when the canary is
    # deleted.
    #
    # If the value of this parameter is `OFF`, then the value of the
    # `DeleteLambda` parameter of the
    # [DeleteCanary](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_DeleteCanary.html)
    # operation determines whether the Lambda functions and layers will be
    # deleted.
    member provisioned_resource_cleanup : (AWS::Synthetics::ProvisionedResourceCleanupSetting | ::String), "ProvisionedResourceCleanup", converter: AWS::Synthetics::Converters::ProvisionedResourceCleanupSetting

    # A structure that specifies the browser type to use for a canary run.
    # CloudWatch Synthetics supports running canaries on both `CHROME` and
    # `FIREFOX` browsers.
    #
    # **Note:**
    #
    # If not specified, `browserConfigs` defaults to Chrome.
    member browser_configs : ::Array(AWS::Synthetics::BrowserConfig), "BrowserConfigs"

    # A list of engine configurations for the canary, one for each browser
    # type that the canary is configured to run on.
    #
    # All runtime versions `syn-nodejs-puppeteer-11.0` and above, and
    # `syn-nodejs-playwright-3.0` and above, use `engineConfigs` only. You
    # can no longer use `engineArn` in these versions.
    #
    # Runtime versions older than `syn-nodejs-puppeteer-11.0` and
    # `syn-nodejs-playwright-3.0` continue to support `engineArn` to ensure
    # backward compatibility.
    member engine_configs : ::Array(AWS::Synthetics::EngineConfig), "EngineConfigs"

    # A list of visual reference configurations for the canary, one for each
    # browser type that the canary is configured to run on. Visual
    # references are used for visual monitoring comparisons.
    #
    # `syn-nodejs-puppeteer-11.0` and above, and `syn-nodejs-playwright-3.0`
    # and above, only supports `visualReferences`. `visualReference` field
    # is not supported.
    #
    # Versions older than `syn-nodejs-puppeteer-11.0` supports both
    # `visualReference` and `visualReferences` for backward compatibility.
    # It is recommended to use `visualReferences` for consistency and future
    # compatibility.
    member visual_references : ::Array(AWS::Synthetics::VisualReferenceOutput), "VisualReferences"

    # If this canary is part of a multi-location configuration, this
    # structure contains information about the canary's location type,
    # primary location, and replicas.
    member multi_location_config : AWS::Synthetics::MultiLocationConfig, "MultiLocationConfig"

    # The list of key-value pairs that are associated with the canary.
    member tags : ::Hash(::String, ::String), "Tags"

    # A structure that contains the configuration for canary artifacts,
    # including the encryption-at-rest settings for artifacts that the
    # canary uploads to Amazon S3.
    member artifact_config : AWS::Synthetics::ArtifactConfigOutput, "ArtifactConfig"

    # The Amazon Resource Name (ARN) of the customer-managed AWS Key
    # Management Service (AWS KMS) key used to encrypt the canary's AWS
    # Lambda function environment variables at rest. If you don't specify a
    # value, the service uses an AWS-managed key.
    member kms_key_arn : ::String, "KmsKeyArn"

    # Returns the dry run configurations for a canary.
    member dry_run_config : AWS::Synthetics::DryRunConfigOutput, "DryRunConfig"

    define_shape_methods
  end

  # Use this structure to input your script code for the canary. This
  # structure contains the Lambda handler with the location where the canary
  # should start running the script. If the script is stored in an Amazon S3
  # bucket, the bucket name, key, and version are also included. If the
  # script was passed into the canary directly, the script code is contained
  # in the value of `Zipfile`.
  #
  # If you are uploading your canary scripts with an Amazon S3 bucket, your
  # zip file should include your script in a certain folder structure.
  #
  # - For Node.js canaries, the folder structure must be
  #   `nodejs/node_modules/myCanaryFilename.js` For more information, see
  #   [Packaging your Node.js canary
  #   files](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_WritingCanary_Nodejs.html#CloudWatch_Synthetics_Canaries_package)
  # - For Python canaries, the folder structure must be
  #   `python/myCanaryFilename.py` or `python/myFolder/myCanaryFilename.py`
  #   For more information, see [Packaging your Python canary
  #   files](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_WritingCanary_Python.html#CloudWatch_Synthetics_Canaries_WritingCanary_Python_package)
  class CanaryCodeInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If your canary script is located in Amazon S3, specify the bucket name
    # here. Do not include `s3://` as the start of the bucket name.
    member s3_bucket : ::String, "S3Bucket"

    # The Amazon S3 key of your script. For more information, see [Working
    # with Amazon S3
    # Objects](https://docs.aws.amazon.com/AmazonS3/latest/dev/UsingObjects.html).
    member s3_key : ::String, "S3Key"

    # The Amazon S3 version ID of your script.
    member s3_version : ::String, "S3Version"

    # If you input your canary script directly into the canary instead of
    # referring to an Amazon S3 location, the value of this parameter is the
    # base64-encoded contents of the .zip file that contains the script. It
    # must be smaller than 225 Kb.
    #
    # For large canary scripts, we recommend that you use an Amazon S3
    # location instead of inputting it directly with this parameter.
    member zip_file : ::Bytes, "ZipFile", converter: AWS::JSON::Base64Converter

    # The entry point to use for the source code when running the canary.
    # For canaries that use the `syn-python-selenium-1.0` runtime or a
    # `syn-nodejs.puppeteer` runtime earlier than
    # `syn-nodejs.puppeteer-3.4`, the handler must be specified as
    # `fileName.handler`. For `syn-python-selenium-1.1`,
    # `syn-nodejs.puppeteer-3.4`, and later runtimes, the handler can be
    # specified as `fileName.functionName`, or you can specify a folder
    # where canary scripts reside as `folder/fileName.functionName`.
    #
    # This field is required when you don't specify `BlueprintTypes` and is
    # not allowed when you specify `BlueprintTypes`.
    member handler : ::String, "Handler", default: ""

    # `BlueprintTypes` is a list of templates that enable simplified canary
    # creation. You can create canaries for common monitoring scenarios by
    # providing only a JSON configuration file instead of writing custom
    # scripts. The only supported value is `multi-checks`.
    #
    # Multi-checks monitors HTTP/DNS/SSL/TCP endpoints with built-in
    # authentication schemes (Basic, API Key, OAuth, SigV4) and assertion
    # capabilities. When you specify `BlueprintTypes`, the `Handler` field
    # cannot be specified since the blueprint provides a pre-defined entry
    # point.
    #
    # `BlueprintTypes` is supported only on canaries for syn-nodejs-3.0
    # runtime or later.
    member blueprint_types : ::Array(::String), "BlueprintTypes"

    # A list of dependencies that should be used for running this canary.
    # Specify the dependencies as a key-value pair, where the key is the
    # type of dependency and the value is the dependency reference.
    member dependencies : ::Array(AWS::Synthetics::Dependency), "Dependencies"

    define_shape_methods
  end

  # This structure contains information about the canary's Lambda handler
  # and where its code is stored by CloudWatch Synthetics.
  class CanaryCodeOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Lambda layer where Synthetics stores the canary script
    # code.
    member source_location_arn : ::String, "SourceLocationArn"

    # The entry point to use for the source code when running the canary.
    #
    # This field is required when you don't specify `BlueprintTypes` and is
    # not allowed when you specify `BlueprintTypes`.
    member handler : ::String, "Handler"

    # `BlueprintTypes` is a list of templates that enable simplified canary
    # creation. You can create canaries for common monitoring scenarios by
    # providing only a JSON configuration file instead of writing custom
    # scripts. The only supported value is `multi-checks`.
    #
    # Multi-checks monitors HTTP/DNS/SSL/TCP endpoints with built-in
    # authentication schemes (Basic, API Key, OAuth, SigV4) and assertion
    # capabilities. When you specify `BlueprintTypes`, the `Handler` field
    # cannot be specified since the blueprint provides a pre-defined entry
    # point.
    #
    # `BlueprintTypes` is supported only on canaries for syn-nodejs-3.0
    # runtime or later.
    member blueprint_types : ::Array(::String), "BlueprintTypes"

    # A list of dependencies that are used for running this canary. The
    # dependencies are specified as a key-value pair, where the key is the
    # type of dependency and the value is the dependency reference.
    member dependencies : ::Array(AWS::Synthetics::Dependency), "Dependencies"

    define_shape_methods
  end

  # Returns the dry run configurations set for a canary.
  class CanaryDryRunConfigOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DryRunId associated with an existing canary’s dry run. You can
    # use this DryRunId to retrieve information about the dry run.
    member dry_run_id : ::String, "DryRunId"

    define_shape_methods
  end

  # This structure contains information about the most recent run of a
  # single canary.
  class CanaryLastRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the canary.
    member canary_name : ::String, "CanaryName"

    # The results from this canary's most recent run.
    member last_run : AWS::Synthetics::CanaryRun, "LastRun"

    define_shape_methods
  end

  # This structure contains the details about one run of one canary.
  class CanaryRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique ID that identifies this canary run.
    member id : ::String, "Id"

    # The ID of the scheduled canary run.
    member scheduled_run_id : ::String, "ScheduledRunId"

    # The count in number of the retry attempt.
    member retry_attempt : ::Int32, "RetryAttempt"

    # The name of the canary.
    member name : ::String, "Name"

    # The status of this run.
    member status : AWS::Synthetics::CanaryRunStatus, "Status"

    # A structure that contains the start and end times of this run.
    member timeline : AWS::Synthetics::CanaryRunTimeline, "Timeline"

    # The location where the canary stored artifacts from the run. Artifacts
    # include the log file, screenshots, and HAR files.
    member artifact_s3_location : ::String, "ArtifactS3Location"

    # Returns the dry run configurations for a canary.
    member dry_run_config : AWS::Synthetics::CanaryDryRunConfigOutput, "DryRunConfig"

    # The browser type associated with this canary run.
    member browser_type : (AWS::Synthetics::BrowserType | ::String), "BrowserType", converter: AWS::Synthetics::Converters::BrowserType

    # The Amazon Web Services Region where this canary run was executed.
    member location : ::String, "Location"

    define_shape_methods
  end

  # A structure that contains input information for a canary run.
  class CanaryRunConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # How long the canary is allowed to run before it must stop. You can't
    # set this time to be longer than the frequency of the runs of this
    # canary.
    #
    # If you omit this field, the frequency of the canary is used as this
    # value, up to a maximum of 14 minutes.
    member timeout_in_seconds : ::Int32, "TimeoutInSeconds"

    # The maximum amount of memory available to the canary while it is
    # running, in MB. This value must be a multiple of 64.
    member memory_in_mb : ::Int32, "MemoryInMB"

    # Specifies whether this canary is to use active X-Ray tracing when it
    # runs. Active tracing enables this canary run to be displayed in the
    # ServiceLens and X-Ray service maps even if the canary does not hit an
    # endpoint that has X-Ray tracing enabled. Using X-Ray tracing incurs
    # charges. For more information, see [Canaries and X-Ray
    # tracing](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_tracing.html).
    #
    # You can enable active tracing only for canaries that use version
    # `syn-nodejs-2.0` or later for their canary runtime.
    member active_tracing : ::Bool, "ActiveTracing"

    # Specifies the keys and values to use for any environment variables
    # used in the canary script. Use the following format:
    #
    # { "key1" : "value1", "key2" : "value2", ...}
    #
    # Keys must start with a letter and be at least two characters. The
    # total size of your environment variables cannot exceed 4 KB. You can't
    # specify any Lambda reserved environment variables as the keys for your
    # environment variables. For more information about reserved keys, see
    # [Runtime environment
    # variables](https://docs.aws.amazon.com/lambda/latest/dg/configuration-envvars.html#configuration-envvars-runtime).
    #
    # **Important:**
    #
    # Environment variable keys and values are encrypted at rest using
    # Amazon Web Services owned KMS keys. However, the environment variables
    # are not encrypted on the client side. Do not store sensitive
    # information in them.
    member environment_variables : ::Hash(::String, ::String), "EnvironmentVariables"

    # Specifies the amount of ephemeral storage (in MB) to allocate for the
    # canary run during execution. This temporary storage is used for
    # storing canary run artifacts (which are uploaded to an Amazon S3
    # bucket at the end of the run), and any canary browser operations. This
    # temporary storage is cleared after the run is completed. Default
    # storage value is 1024 MB.
    member ephemeral_storage : ::Int32, "EphemeralStorage"

    define_shape_methods
  end

  # A structure that contains information about a canary run.
  class CanaryRunConfigOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # How long the canary is allowed to run before it must stop.
    member timeout_in_seconds : ::Int32, "TimeoutInSeconds"

    # The maximum amount of memory available to the canary while it is
    # running, in MB. This value must be a multiple of 64.
    member memory_in_mb : ::Int32, "MemoryInMB"

    # Displays whether this canary run used active X-Ray tracing.
    member active_tracing : ::Bool, "ActiveTracing"

    # Specifies the amount of ephemeral storage (in MB) to allocate for the
    # canary run during execution. This temporary storage is used for
    # storing canary run artifacts (which are uploaded to an Amazon S3
    # bucket at the end of the run), and any canary browser operations. This
    # temporary storage is cleared after the run is completed. Default
    # storage value is 1024 MB.
    member ephemeral_storage : ::Int32, "EphemeralStorage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::CanaryRunState, CanaryRunState,
    {Running, "RUNNING", ""},
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::CanaryRunStateReasonCode, CanaryRunStateReasonCode,
    {CanaryFailure, "CANARY_FAILURE", ""},
    {ExecutionFailure, "EXECUTION_FAILURE", ""},
  )

  # This structure contains the status information about a canary run.
  class CanaryRunStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the run.
    member state : (AWS::Synthetics::CanaryRunState | ::String), "State", converter: AWS::Synthetics::Converters::CanaryRunState

    # If run of the canary failed, this field contains the reason for the
    # error.
    member state_reason : ::String, "StateReason"

    # If this value is `CANARY_FAILURE`, either the canary script failed or
    # Synthetics ran into a fatal error when running the canary. For
    # example, a canary timeout misconfiguration setting can cause the
    # canary to timeout before Synthetics can evaluate its status.
    #
    # If this value is `EXECUTION_FAILURE`, a non-critical failure occurred
    # such as failing to save generated debug artifacts (for example,
    # screenshots or har files).
    #
    # If both types of failures occurred, the `CANARY_FAILURE` takes
    # precedence. To understand the exact error, use the
    # [StateReason](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_CanaryRunStatus.html)
    # API.
    member state_reason_code : (AWS::Synthetics::CanaryRunStateReasonCode | ::String), "StateReasonCode", converter: AWS::Synthetics::Converters::CanaryRunStateReasonCode

    # Specifies the status of canary script for this run. When Synthetics
    # tries to determine the status but fails, the result is marked as
    # `UNKNOWN`. For the overall status of canary run, see
    # [State](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_CanaryRunStatus.html).
    member test_result : (AWS::Synthetics::CanaryRunTestResult | ::String), "TestResult", converter: AWS::Synthetics::Converters::CanaryRunTestResult

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::CanaryRunTestResult, CanaryRunTestResult,
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # This structure contains the start and end times of a single canary run.
  class CanaryRunTimeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start time of the run.
    member started : ::Time, "Started", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the run.
    member completed : ::Time, "Completed", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the metrics will be generated for this run or
    # retries.
    member metric_timestamp_for_run_and_retries : ::Time, "MetricTimestampForRunAndRetries", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # This structure specifies how often a canary is to make runs and the date
  # and time when it should stop making runs.
  class CanaryScheduleInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A `rate` expression or a `cron` expression that defines how often the
    # canary is to run.
    #
    # For a rate expression, The syntax is `rate(number unit)`. *unit* can
    # be `minute`, `minutes`, or `hour`.
    #
    # For example, `rate(1 minute)` runs the canary once a minute, `rate(10
    # minutes)` runs it once every 10 minutes, and `rate(1 hour)` runs it
    # once every hour. You can specify a frequency between `rate(1 minute)`
    # and `rate(1 hour)`.
    #
    # Specifying `rate(0 minute)` or `rate(0 hour)` is a special value that
    # causes the canary to run only once when it is started.
    #
    # Use `cron(expression)` to specify a cron expression. You can't
    # schedule a canary to wait for more than a year before running. For
    # information about the syntax for cron expressions, see [Scheduling
    # canary runs using
    # cron](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_cron.html).
    member expression : ::String, "Expression", required: true

    # How long, in seconds, for the canary to continue making regular runs
    # according to the schedule in the `Expression` value. If you specify 0,
    # the canary continues making runs until you stop it. If you omit this
    # field, the default of 0 is used.
    member duration_in_seconds : ::Int64, "DurationInSeconds"

    # A structure that contains the retry configuration for a canary
    member retry_config : AWS::Synthetics::RetryConfigInput, "RetryConfig"

    define_shape_methods
  end

  # How long, in seconds, for the canary to continue making regular runs
  # according to the schedule in the `Expression` value.
  class CanaryScheduleOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `rate` expression or a `cron` expression that defines how often the
    # canary is to run.
    #
    # For a rate expression, The syntax is `rate(number unit)`. *unit* can
    # be `minute`, `minutes`, or `hour`.
    #
    # For example, `rate(1 minute)` runs the canary once a minute, `rate(10
    # minutes)` runs it once every 10 minutes, and `rate(1 hour)` runs it
    # once every hour. You can specify a frequency between `rate(1 minute)`
    # and `rate(1 hour)`.
    #
    # Specifying `rate(0 minute)` or `rate(0 hour)` is a special value that
    # causes the canary to run only once when it is started.
    #
    # Use `cron(expression)` to specify a cron expression. For information
    # about the syntax for cron expressions, see [Scheduling canary runs
    # using
    # cron](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_cron.html).
    member expression : ::String, "Expression"

    # How long, in seconds, for the canary to continue making regular runs
    # after it was created. The runs are performed according to the schedule
    # in the `Expression` value.
    member duration_in_seconds : ::Int64, "DurationInSeconds"

    # A structure that contains the retry configuration for a canary
    member retry_config : AWS::Synthetics::RetryConfigOutput, "RetryConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::CanaryState, CanaryState,
    {Creating, "CREATING", ""},
    {Ready, "READY", ""},
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Updating, "UPDATING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Error, "ERROR", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::CanaryStateReasonCode, CanaryStateReasonCode,
    {InvalidPermissions, "INVALID_PERMISSIONS", ""},
    {CreatePending, "CREATE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdatePending, "UPDATE_PENDING", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateComplete, "UPDATE_COMPLETE", ""},
    {RollbackComplete, "ROLLBACK_COMPLETE", ""},
    {RollbackFailed, "ROLLBACK_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {SyncDeleteInProgress, "SYNC_DELETE_IN_PROGRESS", ""},
  )

  # A structure that contains the current state of the canary.
  class CanaryStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the canary.
    member state : (AWS::Synthetics::CanaryState | ::String), "State", converter: AWS::Synthetics::Converters::CanaryState

    # If the canary creation or update failed, this field provides details
    # on the failure.
    member state_reason : ::String, "StateReason"

    # If the canary creation or update failed, this field displays the
    # reason code.
    member state_reason_code : (AWS::Synthetics::CanaryStateReasonCode | ::String), "StateReasonCode", converter: AWS::Synthetics::Converters::CanaryStateReasonCode

    define_shape_methods
  end

  # This structure contains information about when the canary was created
  # and modified.
  class CanaryTimeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time the canary was created.
    member created : ::Time, "Created", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the canary was most recently modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the canary's most recent run started.
    member last_started : ::Time, "LastStarted", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the canary's most recent run ended.
    member last_stopped : ::Time, "LastStopped", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A conflicting operation is already in progress.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateCanaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for this canary. Be sure to give it a descriptive name that
    # distinguishes it from other canaries in your account.
    #
    # Do not include secrets or proprietary information in your canary
    # names. The canary name makes up part of the canary ARN, and the ARN is
    # included in outbound calls over the internet. For more information,
    # see [Security Considerations for Synthetics
    # Canaries](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/servicelens_canaries_security.html).
    member name : ::String, "Name", required: true

    # **Required.**
    # A structure that includes the entry point from which the canary should
    # start running your script. If the script is stored in an Amazon S3
    # bucket, the bucket name, key, and version are also included.
    member code : AWS::Synthetics::CanaryCodeInput, "Code", required: true

    # **Required.**
    # The location in Amazon S3 where Synthetics stores artifacts from the
    # test runs of this canary. Artifacts include the log file, screenshots,
    # and HAR files. The name of the Amazon S3 bucket can't include a period
    # (.).
    member artifact_s3_location : ::String, "ArtifactS3Location", required: true

    # **Required.**
    # The ARN of the IAM role to be used to run the canary. This role must
    # already exist, and must include `lambda.amazonaws.com` as a principal
    # in the trust policy. The role must also have the following
    # permissions:
    #
    # - `s3:PutObject`
    # - `s3:GetBucketLocation`
    # - `s3:ListAllMyBuckets`
    # - `cloudwatch:PutMetricData`
    # - `logs:CreateLogGroup`
    # - `logs:CreateLogStream`
    # - `logs:PutLogEvents`
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # **Required.**
    # A structure that contains information about how often the canary is to
    # run and when these test runs are to stop.
    member schedule : AWS::Synthetics::CanaryScheduleInput, "Schedule", required: true

    # A structure that contains the configuration for individual canary
    # runs, such as timeout value and environment variables.
    #
    # **Important:**
    #
    # Environment variable keys and values are encrypted at rest using
    # Amazon Web Services owned KMS keys. However, the environment variables
    # are not encrypted on the client side. Do not store sensitive
    # information in them.
    member run_config : AWS::Synthetics::CanaryRunConfigInput, "RunConfig"

    # The number of days to retain data about successful runs of this
    # canary. If you omit this field, the default of 31 days is used. The
    # valid range is 1 to 455 days.
    #
    # This setting affects the range of information returned by
    # [GetCanaryRuns](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_GetCanaryRuns.html),
    # as well as the range of information displayed in the Synthetics
    # console.
    member success_retention_period_in_days : ::Int32, "SuccessRetentionPeriodInDays"

    # The number of days to retain data about failed runs of this canary. If
    # you omit this field, the default of 31 days is used. The valid range
    # is 1 to 455 days.
    #
    # This setting affects the range of information returned by
    # [GetCanaryRuns](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_GetCanaryRuns.html),
    # as well as the range of information displayed in the Synthetics
    # console.
    member failure_retention_period_in_days : ::Int32, "FailureRetentionPeriodInDays"

    # **Required.**
    # Specifies the runtime version to use for the canary. For a list of
    # valid runtime versions and more information about runtime versions,
    # see [Canary Runtime
    # Versions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Library.html).
    member runtime_version : ::String, "RuntimeVersion", required: true

    # If this canary is to test an endpoint in a VPC, this structure
    # contains information about the subnet and security groups of the VPC
    # endpoint. For more information, see [Running a Canary in a
    # VPC](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_VPC.html).
    member vpc_config : AWS::Synthetics::VpcConfigInput, "VpcConfig"

    # To have the tags that you apply to this canary also be applied to the
    # Lambda function that the canary uses, specify this parameter with the
    # value `lambda-function`.
    #
    # If you specify this parameter and don't specify any tags in the `Tags`
    # parameter, the canary creation fails.
    member resources_to_replicate_tags : ::Array((AWS::Synthetics::ResourceToTag | ::String)), "ResourcesToReplicateTags", converter: ::JSON::ArrayConverter(AWS::Synthetics::Converters::ResourceToTag)

    # Specifies whether to also delete the Lambda functions and layers used
    # by this canary when the canary is deleted. If you omit this parameter,
    # the default of `AUTOMATIC` is used, which means that the Lambda
    # functions and layers will be deleted when the canary is deleted.
    #
    # If the value of this parameter is `OFF`, then the value of the
    # `DeleteLambda` parameter of the
    # [DeleteCanary](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_DeleteCanary.html)
    # operation determines whether the Lambda functions and layers will be
    # deleted.
    member provisioned_resource_cleanup : (AWS::Synthetics::ProvisionedResourceCleanupSetting | ::String), "ProvisionedResourceCleanup", converter: AWS::Synthetics::Converters::ProvisionedResourceCleanupSetting

    # CloudWatch Synthetics now supports multibrowser canaries for
    # `syn-nodejs-puppeteer-11.0` and `syn-nodejs-playwright-3.0` runtimes.
    # This feature allows you to run your canaries on both Firefox and
    # Chrome browsers. To create a multibrowser canary, you need to specify
    # the BrowserConfigs with a list of browsers you want to use.
    #
    # **Note:**
    #
    # If not specified, `browserConfigs` defaults to Chrome.
    member browser_configs : ::Array(AWS::Synthetics::BrowserConfig), "BrowserConfigs"

    # A list of locations (Amazon Web Services Regions) to add as replicas
    # for the canary. Each location specifies a Region and optional VPC
    # configuration for the replica. You can add up to 50 replica locations.
    member add_replica_locations : ::Array(AWS::Synthetics::AddReplicaLocationInput), "AddReplicaLocations"

    # A list of key-value pairs to associate with the canary. You can
    # associate as many as 50 tags with a canary.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions, by granting a user permission to
    # access or change only the resources that have certain tag values.
    #
    # To have the tags that you apply to this canary also be applied to the
    # Lambda function that the canary uses, specify this parameter with the
    # value `lambda-function`.
    member tags : ::Hash(::String, ::String), "Tags"

    # A structure that contains the configuration for canary artifacts,
    # including the encryption-at-rest settings for artifacts that the
    # canary uploads to Amazon S3.
    member artifact_config : AWS::Synthetics::ArtifactConfigInput, "ArtifactConfig"

    # The Amazon Resource Name (ARN) of the customer-managed AWS Key
    # Management Service (AWS KMS) key used to encrypt the canary's AWS
    # Lambda function environment variables at rest. If you don't specify a
    # value, the service uses an AWS-managed key.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  class CreateCanaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full details about the canary you have created.
    member canary : AWS::Synthetics::Canary, "Canary"

    define_shape_methods
  end

  class CreateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the group. It can include any Unicode characters.
    #
    # The names for all groups in your account, across all Regions, must be
    # unique.
    member name : ::String, "Name", required: true

    # A list of key-value pairs to associate with the group. You can
    # associate as many as 50 tags with a group.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions, by granting a user permission to
    # access or change only the resources that have certain tag values.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains information about the group that was just
    # created.
    member group : AWS::Synthetics::Group, "Group"

    define_shape_methods
  end

  class DeleteCanaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the canary that you want to delete. To find the names of
    # your canaries, use
    # [DescribeCanaries](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_DescribeCanaries.html).
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # Specifies whether to also delete the Lambda functions and layers used
    # by this canary. The default is `false`.
    #
    # Your setting for this parameter is used only if the canary doesn't
    # have `AUTOMATIC` for its `ProvisionedResourceCleanup` field. If that
    # field is set to `AUTOMATIC`, then the Lambda functions and layers will
    # be deleted when this canary is deleted.
    #
    # Type: Boolean
    member delete_lambda : ::Bool, "DeleteLambda", ignore_serialize: true, http: {location: :query, wire: "deleteLambda"}

    define_shape_methods
  end

  class DeleteCanaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies which group to delete. You can specify the group name, the
    # ARN, or the group ID as the `GroupIdentifier`.
    member group_identifier : ::String, "GroupIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupIdentifier"}

    define_shape_methods
  end

  class DeleteGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure that contains information about a dependency for a canary.
  class Dependency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The dependency reference. For Lambda layers, this is the ARN of the
    # Lambda layer. For more information about Lambda ARN format, see
    # [Lambda](https://docs.aws.amazon.com/lambda/latest/api/API_Layer.html).
    member reference : ::String, "Reference", required: true

    # The type of dependency. Valid value is `LambdaLayer`.
    member type_ : (AWS::Synthetics::DependencyType | ::String), "Type", converter: AWS::Synthetics::Converters::DependencyType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::DependencyType, DependencyType,
    {LambdaLayer, "LambdaLayer", ""},
  )

  class DescribeCanariesLastRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent `DescribeCanariesLastRun` operation to
    # retrieve the next set of results.
    member next_token : ::String, "NextToken"

    # Specify this parameter to limit how many runs are returned each time
    # you use the `DescribeLastRun` operation. If you omit this parameter,
    # the default of 100 is used.
    member max_results : ::Int32, "MaxResults"

    # Use this parameter to return only canaries that match the names that
    # you specify here. You can specify as many as five canary names.
    #
    # If you specify this parameter, the operation is successful only if you
    # have authorization to view all the canaries that you specify in your
    # request. If you do not have permission to view any of the canaries,
    # the request fails with a 403 response.
    #
    # You are required to use the `Names` parameter if you are logged on to
    # a user or role that has an IAM policy that restricts which canaries
    # that you are allowed to view. For more information, see [Limiting a
    # user to viewing specific
    # canaries](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Restricted.html).
    member names : ::Array(::String), "Names"

    # The type of browser to use for the canary run.
    member browser_type : (AWS::Synthetics::BrowserType | ::String), "BrowserType", converter: AWS::Synthetics::Converters::BrowserType

    define_shape_methods
  end

  class DescribeCanariesLastRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains the information from the most recent run of
    # each canary.
    member canaries_last_run : ::Array(AWS::Synthetics::CanaryLastRun), "CanariesLastRun"

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent `DescribeCanariesLastRun` operation to
    # retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeCanariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent operation to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # Specify this parameter to limit how many canaries are returned each
    # time you use the `DescribeCanaries` operation. If you omit this
    # parameter, the default of 20 is used.
    member max_results : ::Int32, "MaxResults"

    # Use this parameter to return only canaries that match the names that
    # you specify here. You can specify as many as five canary names.
    #
    # If you specify this parameter, the operation is successful only if you
    # have authorization to view all the canaries that you specify in your
    # request. If you do not have permission to view any of the canaries,
    # the request fails with a 403 response.
    #
    # You are required to use this parameter if you are logged on to a user
    # or role that has an IAM policy that restricts which canaries that you
    # are allowed to view. For more information, see [Limiting a user to
    # viewing specific
    # canaries](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Restricted.html).
    member names : ::Array(::String), "Names"

    define_shape_methods
  end

  class DescribeCanariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns an array. Each item in the array contains the full information
    # about one canary.
    member canaries : ::Array(AWS::Synthetics::Canary), "Canaries"

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent `DescribeCanaries` operation to retrieve
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRuntimeVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent `DescribeRuntimeVersions` operation to
    # retrieve the next set of results.
    member next_token : ::String, "NextToken"

    # Specify this parameter to limit how many runs are returned each time
    # you use the `DescribeRuntimeVersions` operation. If you omit this
    # parameter, the default of 100 is used.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeRuntimeVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that display the details about each Synthetics
    # canary runtime version.
    member runtime_versions : ::Array(AWS::Synthetics::RuntimeVersion), "RuntimeVersions"

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent `DescribeRuntimeVersions` operation to
    # retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DisassociateResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the group. You can specify the group name, the ARN, or the
    # group ID as the `GroupIdentifier`.
    member group_identifier : ::String, "GroupIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupIdentifier"}

    # **Required.**
    # The ARN of the canary that you want to remove from the specified
    # group.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DisassociateResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Returns the dry run configurations set for a canary.
  class DryRunConfigOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DryRunId associated with an existing canary’s dry run. You can
    # use this DryRunId to retrieve information about the dry run.
    member dry_run_id : ::String, "DryRunId"

    # Returns the last execution status for a canary's dry run.
    member last_dry_run_execution_status : ::String, "LastDryRunExecutionStatus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::EncryptionMode, EncryptionMode,
    {SseS3, "SSE_S3", ""},
    {SseKms, "SSE_KMS", ""},
  )

  # A structure of engine configurations for the canary, one for each
  # browser type that the canary is configured to run on.
  class EngineConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Each engine configuration contains the ARN of the Lambda function that
    # is used as the canary's engine for a specific browser type.
    member engine_arn : ::String, "EngineArn"

    # The browser type associated with this engine configuration.
    member browser_type : (AWS::Synthetics::BrowserType | ::String), "BrowserType", converter: AWS::Synthetics::Converters::BrowserType

    define_shape_methods
  end

  class GetCanaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the canary that you want details for.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The DryRunId associated with an existing canary’s dry run. You can
    # use this DryRunId to retrieve information about the dry run.
    member dry_run_id : ::String, "DryRunId", ignore_serialize: true, http: {location: :query, wire: "dryRunId"}

    define_shape_methods
  end

  class GetCanaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the full information about the canary.
    member canary : AWS::Synthetics::Canary, "Canary"

    define_shape_methods
  end

  class GetCanaryRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the canary that you want to see runs for.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent `GetCanaryRuns` operation to retrieve the
    # next set of results.
    #
    # **Note:**
    #
    # When auto retry is enabled for the canary, the first subsequent retry
    # is suffixed with *1 indicating its the first retry and the next
    # subsequent try is suffixed with *2.
    member next_token : ::String, "NextToken"

    # Specify this parameter to limit how many runs are returned each time
    # you use the `GetCanaryRuns` operation. If you omit this parameter, the
    # default of 100 is used.
    member max_results : ::Int32, "MaxResults"

    # The DryRunId associated with an existing canary’s dry run. You can
    # use this DryRunId to retrieve information about the dry run.
    member dry_run_id : ::String, "DryRunId"

    # - When you provide `RunType=CANARY_RUN` and `dryRunId`, you will get
    #   an exception
    # - When a value is not provided for `RunType`, the default value is
    #   `CANARY_RUN`
    # - When `CANARY_RUN` is provided, all canary runs excluding dry runs
    #   are returned
    # - When `DRY_RUN` is provided, all dry runs excluding canary runs are
    #   returned
    member run_type : (AWS::Synthetics::RunType | ::String), "RunType", converter: AWS::Synthetics::Converters::RunType

    define_shape_methods
  end

  class GetCanaryRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures. Each structure contains the details of one of
    # the retrieved canary runs.
    member canary_runs : ::Array(AWS::Synthetics::CanaryRun), "CanaryRuns"

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent `GetCanaryRuns` operation to retrieve the
    # next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the group to return information for. You can specify the
    # group name, the ARN, or the group ID as the `GroupIdentifier`.
    member group_identifier : ::String, "GroupIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupIdentifier"}

    define_shape_methods
  end

  class GetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains information about the group.
    member group : AWS::Synthetics::Group, "Group"

    define_shape_methods
  end

  # This structure contains information about one group.
  class Group
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the group.
    member id : ::String, "Id"

    # The name of the group.
    member name : ::String, "Name"

    # The ARN of the group.
    member arn : ::String, "Arn"

    # The list of key-value pairs that are associated with the canary.
    member tags : ::Hash(::String, ::String), "Tags"

    # The date and time that the group was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the group was most recently updated.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A structure containing some information about a group.
  class GroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the group.
    member id : ::String, "Id"

    # The name of the group.
    member name : ::String, "Name"

    # The ARN of the group.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal failure occurred. Try the operation again.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An unknown internal error occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListAssociatedGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent operation to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # Specify this parameter to limit how many groups are returned each time
    # you use the `ListAssociatedGroups` operation. If you omit this
    # parameter, the default of 20 is used.
    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # The ARN of the canary that you want to view groups for.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListAssociatedGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures that contain information about the groups that
    # this canary is associated with.
    member groups : ::Array(AWS::Synthetics::GroupSummary), "Groups"

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent `ListAssociatedGroups` operation to
    # retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGroupResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent operation to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # Specify this parameter to limit how many canary ARNs are returned each
    # time you use the `ListGroupResources` operation. If you omit this
    # parameter, the default of 20 is used.
    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # Specifies the group to return information for. You can specify the
    # group name, the ARN, or the group ID as the `GroupIdentifier`.
    member group_identifier : ::String, "GroupIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupIdentifier"}

    define_shape_methods
  end

  class ListGroupResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of ARNs. These ARNs are for the canaries that are associated
    # with the group.
    member resources : ::Array(::String), "Resources"

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent `ListGroupResources` operation to retrieve
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent operation to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # Specify this parameter to limit how many groups are returned each time
    # you use the `ListGroups` operation. If you omit this parameter, the
    # default of 20 is used.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures that each contain information about one group.
    member groups : ::Array(AWS::Synthetics::GroupSummary), "Groups"

    # A token that indicates that there is more data available. You can use
    # this token in a subsequent `ListGroups` operation to retrieve the next
    # set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the canary or group that you want to view tags for.
    #
    # The ARN format of a canary is
    # `arn:aws:synthetics:Region:account-id:canary:canary-name`.
    #
    # The ARN format of a group is
    # `arn:aws:synthetics:Region:account-id:group:group-name`
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tag keys and values associated with the resource that you
    # specified.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::LocationType, LocationType,
    {Primary, "Primary", ""},
    {Replica, "Replica", ""},
  )

  # A structure that contains information about the multi-location
  # configuration of a canary, including whether it is a primary or replica,
  # the primary location, and the list of replicas.
  class MultiLocationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether this canary is the `Primary` or a `Replica` in the
    # multi-location configuration.
    member location_type : (AWS::Synthetics::LocationType | ::String), "LocationType", converter: AWS::Synthetics::Converters::LocationType

    # The Amazon Web Services Region where the primary canary is located.
    member primary_location : ::String, "PrimaryLocation"

    # A list of replicas for this canary. This field is present only for the
    # primary location canary.
    member replicas : ::Array(AWS::Synthetics::Replica), "Replicas"

    # The overall replication state of the canary across all replica
    # locations. This field is present only for the primary location canary.
    # Valid values are `InProgress`, `InSync`, and `Inconsistent`.
    member replication_state : (AWS::Synthetics::ReplicationState | ::String), "ReplicationState", converter: AWS::Synthetics::Converters::ReplicationState

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource was not found.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::ProvisionedResourceCleanupSetting, ProvisionedResourceCleanupSetting,
    {Automatic, "AUTOMATIC", ""},
    {Off, "OFF", ""},
  )

  # A structure that contains information about a canary replica in a
  # specific location.
  class Replica
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Region where this replica is located.
    member location : ::String, "Location"

    # A structure that contains information about the replication status of
    # this replica.
    member replication_status : AWS::Synthetics::ReplicationStatus, "ReplicationStatus"

    # The current state of the canary in this replica location.
    member canary_state : (AWS::Synthetics::CanaryState | ::String), "CanaryState", converter: AWS::Synthetics::Converters::CanaryState

    # The date and time that the replica was last modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    # The VPC configuration for the canary replica in this location.
    member vpc_config : AWS::Synthetics::VpcConfigOutput, "VpcConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::ReplicationState, ReplicationState,
    {InProgress, "InProgress", ""},
    {InSync, "InSync", ""},
    {Inconsistent, "Inconsistent", ""},
  )

  # A structure that contains information about the replication status of a
  # canary replica.
  class ReplicationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication state of the replica. Valid values are `InProgress`,
    # `InSync`, and `Inconsistent`.
    member state : (AWS::Synthetics::ReplicationState | ::String), "State", converter: AWS::Synthetics::Converters::ReplicationState

    # A description that provides more detail about the current replication
    # state.
    member state_reason : ::String, "StateReason"

    # A code that provides more detail about the current replication state.
    member state_reason_code : ::String, "StateReasonCode"

    define_shape_methods
  end

  struct RequestEntityTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One of the input resources is larger than is allowed.
  class RequestEntityTooLargeException < ServiceError
    json_error RequestEntityTooLargeExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One of the specified resources was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::ResourceToTag, ResourceToTag,
    {LambdaFunction, "lambda-function", ""},
  )

  # This structure contains information about the canary's retry
  # configuration.
  #
  # **Note:**
  #
  # The default account level concurrent execution limit from Lambda is
  # 1000. When you have more than 1000 canaries, it's possible there are
  # more than 1000 Lambda invocations due to retries and the console might
  # hang. For more information on the Lambda execution limit, see
  # [Understanding Lambda function
  # scaling](https://docs.aws.amazon.com/lambda/latest/dg/lambda-concurrency.html#:~:text=As%20your%20functions%20receive%20more,functions%20in%20an%20AWS%20Region).
  #
  # **Note:**
  #
  # For canary with `MaxRetries = 2`, you need to set the
  # `CanaryRunConfigInput.TimeoutInSeconds` to less than 600 seconds to
  # avoid validation errors.
  class RetryConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of retries. The value must be less than or equal to
    # 2.
    member max_retries : ::Int32, "MaxRetries", required: true

    define_shape_methods
  end

  # This structure contains information about the canary's retry
  # configuration.
  class RetryConfigOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of retries. The value must be less than or equal to
    # 2.
    member max_retries : ::Int32, "MaxRetries"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Synthetics::RunType, RunType,
    {CanaryRun, "CANARY_RUN", ""},
    {DryRun, "DRY_RUN", ""},
  )

  # This structure contains information about one canary runtime version.
  # For more information about runtime versions, see [Canary Runtime
  # Versions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Library.html).
  class RuntimeVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the runtime version. For a list of valid runtime versions,
    # see [Canary Runtime
    # Versions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Library.html).
    member version_name : ::String, "VersionName"

    # A description of the runtime version, created by Amazon.
    member description : ::String, "Description"

    # The date that the runtime version was released.
    member release_date : ::Time, "ReleaseDate", converter: AWS::JSON::EpochSecondsConverter

    # If this runtime version is deprecated, this value is the date of
    # deprecation.
    member deprecation_date : ::Time, "DeprecationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A structure that contains the configuration of encryption-at-rest
  # settings for canary artifacts that the canary uploads to Amazon S3.
  #
  # For more information, see [Encrypting canary
  # artifacts](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_artifact_encryption.html)
  class S3EncryptionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The encryption method to use for artifacts created by this canary.
    # Specify `SSE_S3` to use server-side encryption (SSE) with an Amazon
    # S3-managed key. Specify `SSE-KMS` to use server-side encryption with a
    # customer-managed KMS key.
    #
    # If you omit this parameter, an Amazon Web Services-managed KMS key is
    # used.
    member encryption_mode : (AWS::Synthetics::EncryptionMode | ::String), "EncryptionMode", converter: AWS::Synthetics::Converters::EncryptionMode

    # The ARN of the customer-managed KMS key to use, if you specify
    # `SSE-KMS` for `EncryptionMode`
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeded a service quota value.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  class StartCanaryDryRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the canary that you want to dry run. To find canary names,
    # use
    # [DescribeCanaries](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_DescribeCanaries.html).
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    member code : AWS::Synthetics::CanaryCodeInput, "Code"

    # Specifies the runtime version to use for the canary. For a list of
    # valid runtime versions and for more information about runtime
    # versions, see [Canary Runtime
    # Versions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Library.html).
    member runtime_version : ::String, "RuntimeVersion"

    member run_config : AWS::Synthetics::CanaryRunConfigInput, "RunConfig"

    member vpc_config : AWS::Synthetics::VpcConfigInput, "VpcConfig"

    # The ARN of the IAM role to be used to run the canary. This role must
    # already exist, and must include `lambda.amazonaws.com` as a principal
    # in the trust policy. The role must also have the following
    # permissions:
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # The number of days to retain data about successful runs of this
    # canary. If you omit this field, the default of 31 days is used. The
    # valid range is 1 to 455 days.
    #
    # This setting affects the range of information returned by
    # [GetCanaryRuns](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_GetCanaryRuns.html),
    # as well as the range of information displayed in the Synthetics
    # console.
    member success_retention_period_in_days : ::Int32, "SuccessRetentionPeriodInDays"

    # The number of days to retain data about failed runs of this canary. If
    # you omit this field, the default of 31 days is used. The valid range
    # is 1 to 455 days.
    #
    # This setting affects the range of information returned by
    # [GetCanaryRuns](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_GetCanaryRuns.html),
    # as well as the range of information displayed in the Synthetics
    # console.
    member failure_retention_period_in_days : ::Int32, "FailureRetentionPeriodInDays"

    member visual_reference : AWS::Synthetics::VisualReferenceInput, "VisualReference"

    # The location in Amazon S3 where Synthetics stores artifacts from the
    # test runs of this
    #
    # canary. Artifacts include the log file, screenshots, and HAR files.
    # The name of the Amazon S3 bucket can't include a period (.).
    member artifact_s3_location : ::String, "ArtifactS3Location"

    member artifact_config : AWS::Synthetics::ArtifactConfigInput, "ArtifactConfig"

    # Specifies whether to also delete the Lambda functions and layers used
    # by this canary when the canary is deleted. If you omit this parameter,
    # the default of `AUTOMATIC` is used, which means
    #
    # that the Lambda functions and layers will be deleted when the canary
    # is deleted.
    #
    # If the value of this parameter is `OFF`, then the value of the
    # `DeleteLambda` parameter of the
    # [DeleteCanary](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_DeleteCanary.html)
    # operation determines whether the Lambda functions and layers will be
    # deleted.
    member provisioned_resource_cleanup : (AWS::Synthetics::ProvisionedResourceCleanupSetting | ::String), "ProvisionedResourceCleanup", converter: AWS::Synthetics::Converters::ProvisionedResourceCleanupSetting

    # A structure that specifies the browser type to use for a canary run.
    # CloudWatch Synthetics supports running canaries on both `CHROME` and
    # `FIREFOX` browsers.
    #
    # **Note:**
    #
    # If not specified, `browserConfigs` defaults to Chrome.
    member browser_configs : ::Array(AWS::Synthetics::BrowserConfig), "BrowserConfigs"

    # A list of visual reference configurations for the canary, one for each
    # browser type that the canary is configured to run on. Visual
    # references are used for visual monitoring comparisons.
    #
    # `syn-nodejs-puppeteer-11.0` and above, and `syn-nodejs-playwright-3.0`
    # and above, only supports `visualReferences`. `visualReference` field
    # is not supported.
    #
    # Versions older than `syn-nodejs-puppeteer-11.0` supports both
    # `visualReference` and `visualReferences` for backward compatibility.
    # It is recommended to use `visualReferences` for consistency and future
    # compatibility.
    member visual_references : ::Array(AWS::Synthetics::VisualReferenceInput), "VisualReferences"

    define_shape_methods
  end

  class StartCanaryDryRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the dry run configurations for a canary.
    member dry_run_config : AWS::Synthetics::DryRunConfigOutput, "DryRunConfig"

    define_shape_methods
  end

  class StartCanaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the canary that you want to run. To find canary names, use
    # [DescribeCanaries](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_DescribeCanaries.html).
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class StartCanaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopCanaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the canary that you want to stop. To find the names of
    # your canaries, use
    # [ListCanaries](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_DescribeCanaries.html).
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class StopCanaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the canary or group that you're adding tags to.
    #
    # The ARN format of a canary is
    # `arn:aws:synthetics:Region:account-id:canary:canary-name`.
    #
    # The ARN format of a group is
    # `arn:aws:synthetics:Region:account-id:group:group-name`
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The list of key-value pairs to associate with the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There were too many simultaneous requests. Try the operation again.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the canary or group that you're removing tags from.
    #
    # The ARN format of a canary is
    # `arn:aws:synthetics:Region:account-id:canary:canary-name`.
    #
    # The ARN format of a group is
    # `arn:aws:synthetics:Region:account-id:group:group-name`
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCanaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the canary that you want to update. To find the names of
    # your canaries, use
    # [DescribeCanaries](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_DescribeCanaries.html).
    #
    # You cannot change the name of a canary that has already been created.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # A structure that includes the entry point from which the canary should
    # start running your script. If the script is stored in an Amazon S3
    # bucket, the bucket name, key, and version are also included.
    member code : AWS::Synthetics::CanaryCodeInput, "Code"

    # The ARN of the IAM role to be used to run the canary. This role must
    # already exist, and must include `lambda.amazonaws.com` as a principal
    # in the trust policy. The role must also have the following
    # permissions:
    #
    # - `s3:PutObject`
    # - `s3:GetBucketLocation`
    # - `s3:ListAllMyBuckets`
    # - `cloudwatch:PutMetricData`
    # - `logs:CreateLogGroup`
    # - `logs:CreateLogStream`
    # - `logs:CreateLogStream`
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # Specifies the runtime version to use for the canary. For a list of
    # valid runtime versions and for more information about runtime
    # versions, see [Canary Runtime
    # Versions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Library.html).
    member runtime_version : ::String, "RuntimeVersion"

    # A structure that contains information about how often the canary is to
    # run, and when these runs are to stop.
    member schedule : AWS::Synthetics::CanaryScheduleInput, "Schedule"

    # A structure that contains the timeout value that is used for each
    # individual run of the canary.
    #
    # **Important:**
    #
    # Environment variable keys and values are encrypted at rest using
    # Amazon Web Services owned KMS keys. However, the environment variables
    # are not encrypted on the client side. Do not store sensitive
    # information in them.
    member run_config : AWS::Synthetics::CanaryRunConfigInput, "RunConfig"

    # The number of days to retain data about successful runs of this
    # canary.
    #
    # This setting affects the range of information returned by
    # [GetCanaryRuns](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_GetCanaryRuns.html),
    # as well as the range of information displayed in the Synthetics
    # console.
    member success_retention_period_in_days : ::Int32, "SuccessRetentionPeriodInDays"

    # The number of days to retain data about failed runs of this canary.
    #
    # This setting affects the range of information returned by
    # [GetCanaryRuns](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_GetCanaryRuns.html),
    # as well as the range of information displayed in the Synthetics
    # console.
    member failure_retention_period_in_days : ::Int32, "FailureRetentionPeriodInDays"

    # If this canary is to test an endpoint in a VPC, this structure
    # contains information about the subnet and security groups of the VPC
    # endpoint. For more information, see [Running a Canary in a
    # VPC](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_VPC.html).
    member vpc_config : AWS::Synthetics::VpcConfigInput, "VpcConfig"

    # Defines the screenshots to use as the baseline for comparisons during
    # visual monitoring comparisons during future runs of this canary. If
    # you omit this parameter, no changes are made to any baseline
    # screenshots that the canary might be using already.
    #
    # Visual monitoring is supported only on canaries running the
    # **syn-puppeteer-node-3.2** runtime or later. For more information, see
    # [Visual
    # monitoring](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Library_SyntheticsLogger_VisualTesting.html)
    # and [Visual monitoring
    # blueprint](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Blueprints_VisualTesting.html)
    member visual_reference : AWS::Synthetics::VisualReferenceInput, "VisualReference"

    # The location in Amazon S3 where Synthetics stores artifacts from the
    # test runs of this canary. Artifacts include the log file, screenshots,
    # and HAR files. The name of the Amazon S3 bucket can't include a period
    # (.).
    member artifact_s3_location : ::String, "ArtifactS3Location"

    # A structure that contains the configuration for canary artifacts,
    # including the encryption-at-rest settings for artifacts that the
    # canary uploads to Amazon S3.
    member artifact_config : AWS::Synthetics::ArtifactConfigInput, "ArtifactConfig"

    # Specifies whether to also delete the Lambda functions and layers used
    # by this canary when the canary is deleted.
    #
    # If the value of this parameter is `OFF`, then the value of the
    # `DeleteLambda` parameter of the
    # [DeleteCanary](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_DeleteCanary.html)
    # operation determines whether the Lambda functions and layers will be
    # deleted.
    member provisioned_resource_cleanup : (AWS::Synthetics::ProvisionedResourceCleanupSetting | ::String), "ProvisionedResourceCleanup", converter: AWS::Synthetics::Converters::ProvisionedResourceCleanupSetting

    # Update the existing canary using the updated configurations from the
    # DryRun associated with the DryRunId.
    #
    # **Note:**
    #
    # When you use the `dryRunId` field when updating a canary, the only
    # other field you can provide is the `Schedule`. Adding any other field
    # will thrown an exception.
    member dry_run_id : ::String, "DryRunId"

    # A list of visual reference configurations for the canary, one for each
    # browser type that the canary is configured to run on. Visual
    # references are used for visual monitoring comparisons.
    #
    # `syn-nodejs-puppeteer-11.0` and above, and `syn-nodejs-playwright-3.0`
    # and above, only supports `visualReferences`. `visualReference` field
    # is not supported.
    #
    # Versions older than `syn-nodejs-puppeteer-11.0` supports both
    # `visualReference` and `visualReferences` for backward compatibility.
    # It is recommended to use `visualReferences` for consistency and future
    # compatibility.
    #
    # For multibrowser visual monitoring, you can update the baseline for
    # all configured browsers in a single update call by specifying a list
    # of VisualReference objects, one per browser. Each VisualReference
    # object maps to a specific browser configuration, allowing you to
    # manage visual baselines for multiple browsers simultaneously.
    #
    # For single configuration canaries using Chrome browser (default
    # browser), use visualReferences for `syn-nodejs-puppeteer-11.0` and
    # above, and `syn-nodejs-playwright-3.0` and above canaries. The
    # browserType in the visualReference object is not mandatory.
    member visual_references : ::Array(AWS::Synthetics::VisualReferenceInput), "VisualReferences"

    # A structure that specifies the browser type to use for a canary run.
    # CloudWatch Synthetics supports running canaries on both `CHROME` and
    # `FIREFOX` browsers.
    #
    # **Note:**
    #
    # If not specified, `browserConfigs` defaults to Chrome.
    member browser_configs : ::Array(AWS::Synthetics::BrowserConfig), "BrowserConfigs"

    # A list of locations (Amazon Web Services Regions) to add as replicas
    # for the canary. Each location specifies a Region and optional VPC
    # configuration for the replica. You can add up to 50 replica locations.
    member add_replica_locations : ::Array(AWS::Synthetics::AddReplicaLocationInput), "AddReplicaLocations"

    # A list of locations (Amazon Web Services Regions) to remove as
    # replicas for the canary. You must specify at least one location to
    # remove. All replicas can be removed in a single API call and you
    # cannot remove the primary location.
    member remove_replica_locations : ::Array(::String), "RemoveReplicaLocations"

    # The Amazon Resource Name (ARN) of the customer-managed AWS Key
    # Management Service (AWS KMS) key used to encrypt the canary's AWS
    # Lambda function environment variables at rest. If you don't specify a
    # value, the service uses an AWS-managed key. If you omit this
    # parameter, the service retains the existing value. To revert to the
    # AWS-managed key, set this parameter to an empty string.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  class UpdateCanaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A parameter could not be validated.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # An object that specifies what screenshots to use as a baseline for
  # visual monitoring by this canary. It can optionally also specify parts
  # of the screenshots to ignore during the visual monitoring comparison.
  #
  # Visual monitoring is supported only on canaries running the
  # **syn-puppeteer-node-3.2** runtime or later. For more information, see
  # [Visual
  # monitoring](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Library_SyntheticsLogger_VisualTesting.html)
  # and [Visual monitoring
  # blueprint](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Blueprints_VisualTesting.html)
  class VisualReferenceInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies which canary run to use the screenshots from as the baseline
    # for future visual monitoring with this canary. Valid values are
    # `nextrun` to use the screenshots from the next run after this update
    # is made, `lastrun` to use the screenshots from the most recent run
    # before this update was made, or the value of `Id` in the
    # [CanaryRun](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_CanaryRun.html)
    # from a run of this a canary in the past 31 days. If you specify the
    # `Id` of a canary run older than 31 days, the operation returns a 400
    # validation exception error..
    member base_canary_run_id : ::String, "BaseCanaryRunId", required: true

    # An array of screenshots that will be used as the baseline for visual
    # monitoring in future runs of this canary. If there is a screenshot
    # that you don't want to be used for visual monitoring, remove it from
    # this array.
    member base_screenshots : ::Array(AWS::Synthetics::BaseScreenshot), "BaseScreenshots"

    # The browser type associated with this visual reference.
    member browser_type : (AWS::Synthetics::BrowserType | ::String), "BrowserType", converter: AWS::Synthetics::Converters::BrowserType

    define_shape_methods
  end

  # If this canary performs visual monitoring by comparing screenshots, this
  # structure contains the ID of the canary run that is used as the baseline
  # for screenshots, and the coordinates of any parts of those screenshots
  # that are ignored during visual monitoring comparison.
  #
  # Visual monitoring is supported only on canaries running the
  # **syn-puppeteer-node-3.2** runtime or later.
  class VisualReferenceOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of screenshots that are used as the baseline for comparisons
    # during visual monitoring.
    member base_screenshots : ::Array(AWS::Synthetics::BaseScreenshot), "BaseScreenshots"

    # The ID of the canary run that produced the baseline screenshots that
    # are used for visual monitoring comparisons by this canary.
    member base_canary_run_id : ::String, "BaseCanaryRunId"

    # The browser type associated with this visual reference.
    member browser_type : (AWS::Synthetics::BrowserType | ::String), "BrowserType", converter: AWS::Synthetics::Converters::BrowserType

    define_shape_methods
  end

  # If this canary is to test an endpoint in a VPC, this structure contains
  # information about the subnets and security groups of the VPC endpoint.
  # For more information, see [Running a Canary in a
  # VPC](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_VPC.html).
  class VpcConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IDs of the subnets where this canary is to run.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The IDs of the security groups for this canary.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # Set this to `true` to allow outbound IPv6 traffic on VPC canaries that
    # are connected to dual-stack subnets. The default is `false`
    member ipv6_allowed_for_dual_stack : ::Bool, "Ipv6AllowedForDualStack"

    define_shape_methods
  end

  # If this canary is to test an endpoint in a VPC, this structure contains
  # information about the subnets and security groups of the VPC endpoint.
  # For more information, see [Running a Canary in a
  # VPC](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_VPC.html).
  class VpcConfigOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the VPC where this canary is to run.
    member vpc_id : ::String, "VpcId"

    # The IDs of the subnets where this canary is to run.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The IDs of the security groups for this canary.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # Indicates whether this canary allows outbound IPv6 traffic if it is
    # connected to dual-stack subnets.
    member ipv6_allowed_for_dual_stack : ::Bool, "Ipv6AllowedForDualStack"

    define_shape_methods
  end
end
