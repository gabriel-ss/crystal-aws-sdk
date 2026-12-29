require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CodeBuild
  struct AccountLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # An Amazon Web Services service limit was exceeded for the calling Amazon
  # Web Services account.
  class AccountLimitExceededException < ServiceError
    cbor_error AccountLimitExceededExceptionPayload, message: message
  end

  struct AccountSuspendedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The CodeBuild access has been suspended for the calling Amazon Web
  # Services account.
  class AccountSuspendedException < ServiceError
    cbor_error AccountSuspendedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ArtifactNamespace, ArtifactNamespace,
    {None, "NONE", ""},
    {BuildId, "BUILD_ID", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ArtifactPackaging, ArtifactPackaging,
    {None, "NONE", ""},
    {Zip, "ZIP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ArtifactsType, ArtifactsType,
    {Codepipeline, "CODEPIPELINE", ""},
    {S3, "S3", ""},
    {NoArtifacts, "NO_ARTIFACTS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::AuthType, AuthType,
    {Oauth, "OAUTH", ""},
    {BasicAuth, "BASIC_AUTH", ""},
    {PersonalAccessToken, "PERSONAL_ACCESS_TOKEN", ""},
    {Codeconnections, "CODECONNECTIONS", ""},
    {SecretsManager, "SECRETS_MANAGER", ""},
  )

  # Information about the auto-retry configuration for the build.
  class AutoRetryConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of additional automatic retries after a failed
    # build. For example, if the auto-retry limit is set to 2, CodeBuild
    # will call the `RetryBuild` API to automatically retry your build for
    # up to 2 additional times.
    member auto_retry_limit : ::Int32, "autoRetryLimit"

    # The number of times that the build has been retried. The initial build
    # will have an auto-retry number of 0.
    member auto_retry_number : ::Int32, "autoRetryNumber"

    # The build ARN of the auto-retried build triggered by the current
    # build. The next auto-retry will be `null` for builds that don't
    # trigger an auto-retry.
    member next_auto_retry : ::String, "nextAutoRetry"

    # The build ARN of the build that triggered the current auto-retry
    # build. The previous auto-retry will be `null` for the initial build.
    member previous_auto_retry : ::String, "previousAutoRetry"

    define_shape_methods
  end

  class BatchDeleteBuildsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IDs of the builds to delete.
    member ids : ::Array(::String), "ids", required: true

    define_shape_methods
  end

  class BatchDeleteBuildsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IDs of the builds that were successfully deleted.
    member builds_deleted : ::Array(::String), "buildsDeleted"

    # Information about any builds that could not be successfully deleted.
    member builds_not_deleted : ::Array(AWS::CodeBuild::BuildNotDeleted), "buildsNotDeleted"

    define_shape_methods
  end

  class BatchGetBuildBatchesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array that contains the batch build identifiers to retrieve.
    member ids : ::Array(::String), "ids", required: true

    define_shape_methods
  end

  class BatchGetBuildBatchesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of `BuildBatch` objects that represent the retrieved batch
    # builds.
    member build_batches : ::Array(AWS::CodeBuild::BuildBatch), "buildBatches"

    # An array that contains the identifiers of any batch builds that are
    # not found.
    member build_batches_not_found : ::Array(::String), "buildBatchesNotFound"

    define_shape_methods
  end

  class BatchGetBuildsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IDs of the builds.
    member ids : ::Array(::String), "ids", required: true

    define_shape_methods
  end

  class BatchGetBuildsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the requested builds.
    member builds : ::Array(AWS::CodeBuild::Build), "builds"

    # The IDs of builds for which information could not be found.
    member builds_not_found : ::Array(::String), "buildsNotFound"

    define_shape_methods
  end

  class BatchGetCommandExecutionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A `sandboxId` or `sandboxArn`.
    member sandbox_id : ::String, "sandboxId", required: true

    # **Required.**
    # A comma separated list of `commandExecutionIds`.
    member command_execution_ids : ::Array(::String), "commandExecutionIds", required: true

    define_shape_methods
  end

  class BatchGetCommandExecutionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the requested command executions.
    member command_executions : ::Array(AWS::CodeBuild::CommandExecution), "commandExecutions"

    # The IDs of command executions for which information could not be
    # found.
    member command_executions_not_found : ::Array(::String), "commandExecutionsNotFound"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " command_executions="
      io << "[REDACTED]"
      io << ", command_executions_not_found="
      @command_executions_not_found.inspect(io)
      io << ">"
    end
  end

  class BatchGetFleetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The names or ARNs of the compute fleets.
    member names : ::Array(::String), "names", required: true

    define_shape_methods
  end

  class BatchGetFleetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the requested compute fleets.
    member fleets : ::Array(AWS::CodeBuild::Fleet), "fleets"

    # The names of compute fleets for which information could not be found.
    member fleets_not_found : ::Array(::String), "fleetsNotFound"

    define_shape_methods
  end

  class BatchGetProjectsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The names or ARNs of the build projects. To get information about a
    # project shared with your Amazon Web Services account, its ARN must be
    # specified. You cannot specify a shared project using its name.
    member names : ::Array(::String), "names", required: true

    define_shape_methods
  end

  class BatchGetProjectsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the requested build projects.
    member projects : ::Array(AWS::CodeBuild::Project), "projects"

    # The names of build projects for which information could not be found.
    member projects_not_found : ::Array(::String), "projectsNotFound"

    define_shape_methods
  end

  class BatchGetReportGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of report group ARNs that identify the report groups to
    # return.
    member report_group_arns : ::Array(::String), "reportGroupArns", required: true

    define_shape_methods
  end

  class BatchGetReportGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The array of report groups returned by `BatchGetReportGroups`.
    member report_groups : ::Array(AWS::CodeBuild::ReportGroup), "reportGroups"

    # An array of ARNs passed to `BatchGetReportGroups` that are not
    # associated with a `ReportGroup`.
    member report_groups_not_found : ::Array(::String), "reportGroupsNotFound"

    define_shape_methods
  end

  class BatchGetReportsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of ARNs that identify the `Report` objects to return.
    member report_arns : ::Array(::String), "reportArns", required: true

    define_shape_methods
  end

  class BatchGetReportsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The array of `Report` objects returned by `BatchGetReports`.
    member reports : ::Array(AWS::CodeBuild::Report), "reports"

    # An array of ARNs passed to `BatchGetReportGroups` that are not
    # associated with a `Report`.
    member reports_not_found : ::Array(::String), "reportsNotFound"

    define_shape_methods
  end

  class BatchGetSandboxesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A comma separated list of `sandboxIds` or `sandboxArns`.
    member ids : ::Array(::String), "ids", required: true

    define_shape_methods
  end

  class BatchGetSandboxesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the requested sandboxes.
    member sandboxes : ::Array(AWS::CodeBuild::Sandbox), "sandboxes"

    # The IDs of sandboxes for which information could not be found.
    member sandboxes_not_found : ::Array(::String), "sandboxesNotFound"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::BatchReportModeType, BatchReportModeType,
    {ReportIndividualBuilds, "REPORT_INDIVIDUAL_BUILDS", ""},
    {ReportAggregatedBatch, "REPORT_AGGREGATED_BATCH", ""},
  )

  # Specifies restrictions for the batch build.
  class BatchRestrictions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the maximum number of builds allowed.
    member maximum_builds_allowed : ::Int32, "maximumBuildsAllowed"

    # An array of strings that specify the compute types that are allowed
    # for the batch build. See [Build environment compute
    # types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html)
    # in the *CodeBuild User Guide* for these values.
    member compute_types_allowed : ::Array(::String), "computeTypesAllowed"

    # An array of strings that specify the fleets that are allowed for the
    # batch build. See [Run builds on reserved capacity
    # fleets](https://docs.aws.amazon.com/codebuild/latest/userguide/fleets.html)
    # in the *CodeBuild User Guide* for more information.
    member fleets_allowed : ::Array(::String), "fleetsAllowed"

    define_shape_methods
  end

  # Specifies the bucket owner's access for objects that another account
  # uploads to their Amazon S3 bucket. By default, only the account that
  # uploads the objects to the bucket has access to these objects. This
  # property allows you to give the bucket owner access to these objects.
  #
  # **Note:**
  #
  # To use this property, your CodeBuild service role must have the
  # `s3:PutBucketAcl` permission. This permission allows CodeBuild to modify
  # the access control list for the bucket.
  #
  # This property can be one of the following values:
  #
  # NONE
  #
  # The bucket owner does not have access to the objects. This is the
  # default.
  #
  # READ_ONLY
  #
  # The bucket owner has read-only access to the objects. The uploading
  # account retains ownership of the objects.
  #
  # FULL
  #
  # The bucket owner has full access to the objects. Object ownership is
  # determined by the following criteria:
  #
  # - If the bucket is configured with the **Bucket owner preferred**
  #   setting, the bucket owner owns the objects. The uploading account will
  #   have object access as specified by the bucket's policy.
  # - Otherwise, the uploading account retains ownership of the objects.
  #
  # For more information about Amazon S3 object ownership, see [Controlling
  # ownership of uploaded objects using S3 Object
  # Ownership](https://docs.aws.amazon.com/AmazonS3/latest/userguide/about-object-ownership.html)
  # in the *Amazon Simple Storage Service User Guide*.
  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::BucketOwnerAccess, BucketOwnerAccess,
    {None, "NONE", ""},
    {ReadOnly, "READ_ONLY", ""},
    {Full, "FULL", ""},
  )

  # Information about a build.
  class Build
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID for the build.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the build.
    member arn : ::String, "arn"

    # The number of the build. For each project, the `buildNumber` of its
    # first build is `1`. The `buildNumber` of each subsequent build is
    # incremented by `1`. If a build is deleted, the `buildNumber` of other
    # builds does not change.
    member build_number : ::Int64, "buildNumber"

    # When the build process started, expressed in Unix time format.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # When the build process ended, expressed in Unix time format.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The current build phase.
    member current_phase : ::String, "currentPhase"

    # The current status of the build. Valid values include:
    #
    # - `FAILED`: The build failed.
    # - `FAULT`: The build faulted.
    # - `IN_PROGRESS`: The build is still in progress.
    # - `STOPPED`: The build stopped.
    # - `SUCCEEDED`: The build succeeded.
    # - `TIMED_OUT`: The build timed out.
    member build_status : (AWS::CodeBuild::StatusType | ::String), "buildStatus", converter: AWS::CodeBuild::Converters::StatusType

    # Any version identifier for the version of the source code to be built.
    # If `sourceVersion` is specified at the project level, then this
    # `sourceVersion` (at the build level) takes precedence.
    #
    # For more information, see [Source Version Sample with
    # CodeBuild](https://docs.aws.amazon.com/codebuild/latest/userguide/sample-source-version.html)
    # in the *CodeBuild User Guide*.
    member source_version : ::String, "sourceVersion"

    # An identifier for the version of this build's source code.
    #
    # - For CodeCommit, GitHub, GitHub Enterprise, and BitBucket, the commit
    #   ID.
    # - For CodePipeline, the source revision provided by CodePipeline.
    # - For Amazon S3, this does not apply.
    member resolved_source_version : ::String, "resolvedSourceVersion"

    # The name of the CodeBuild project.
    member project_name : ::String, "projectName"

    # Information about all previous build phases that are complete and
    # information about any current build phase that is not yet complete.
    member phases : ::Array(AWS::CodeBuild::BuildPhase), "phases"

    # Information about the source code to be built.
    member source : AWS::CodeBuild::ProjectSource, "source"

    # An array of `ProjectSource` objects.
    member secondary_sources : ::Array(AWS::CodeBuild::ProjectSource), "secondarySources"

    # An array of `ProjectSourceVersion` objects. Each
    # `ProjectSourceVersion` must be one of:
    #
    # - For CodeCommit: the commit ID, branch, or Git tag to use.
    # - For GitHub: the commit ID, pull request ID, branch name, or tag name
    #   that corresponds to the version of the source code you want to
    #   build. If a pull request ID is specified, it must use the format
    #   `pr/pull-request-ID` (for example, `pr/25`). If a branch name is
    #   specified, the branch's HEAD commit ID is used. If not specified,
    #   the default branch's HEAD commit ID is used.
    # - For Bitbucket: the commit ID, branch name, or tag name that
    #   corresponds to the version of the source code you want to build. If
    #   a branch name is specified, the branch's HEAD commit ID is used. If
    #   not specified, the default branch's HEAD commit ID is used.
    # - For Amazon S3: the version ID of the object that represents the
    #   build input ZIP file to use.
    member secondary_source_versions : ::Array(AWS::CodeBuild::ProjectSourceVersion), "secondarySourceVersions"

    # Information about the output artifacts for the build.
    member artifacts : AWS::CodeBuild::BuildArtifacts, "artifacts"

    # An array of `ProjectArtifacts` objects.
    member secondary_artifacts : ::Array(AWS::CodeBuild::BuildArtifacts), "secondaryArtifacts"

    # Information about the cache for the build.
    member cache : AWS::CodeBuild::ProjectCache, "cache"

    # Information about the build environment for this build.
    member environment : AWS::CodeBuild::ProjectEnvironment, "environment"

    # The name of a service role used for this build.
    member service_role : ::String, "serviceRole"

    # Information about the build's logs in CloudWatch Logs.
    member logs : AWS::CodeBuild::LogsLocation, "logs"

    # How long, in minutes, from 5 to 2160 (36 hours), for CodeBuild to wait
    # before timing out this build if it does not get marked as completed.
    member timeout_in_minutes : ::Int32, "timeoutInMinutes"

    # The number of minutes a build is allowed to be queued before it times
    # out.
    member queued_timeout_in_minutes : ::Int32, "queuedTimeoutInMinutes"

    # Whether the build is complete. True if complete; otherwise, false.
    member build_complete : ::Bool, "buildComplete", default: false

    # The entity that started the build. Valid values include:
    #
    # - If CodePipeline started the build, the pipeline's name (for example,
    #   `codepipeline/my-demo-pipeline`).
    # - If a user started the build, the user's name (for example,
    #   `MyUserName`).
    # - If the Jenkins plugin for CodeBuild started the build, the string
    #   `CodeBuild-Jenkins-Plugin`.
    member initiator : ::String, "initiator"

    # If your CodeBuild project accesses resources in an Amazon VPC, you
    # provide this parameter that identifies the VPC ID and the list of
    # security group IDs and subnet IDs. The security groups and subnets
    # must belong to the same VPC. You must provide at least one security
    # group and one subnet ID.
    member vpc_config : AWS::CodeBuild::VpcConfig, "vpcConfig"

    # Describes a network interface.
    member network_interface : AWS::CodeBuild::NetworkInterface, "networkInterface"

    # The Key Management Service customer master key (CMK) to be used for
    # encrypting the build output artifacts.
    #
    # **Note:**
    #
    # You can use a cross-account KMS key to encrypt the build output
    # artifacts if your service role has permission to that key.
    #
    # You can specify either the Amazon Resource Name (ARN) of the CMK or,
    # if available, the CMK's alias (using the format `alias/`).
    member encryption_key : ::String, "encryptionKey"

    # A list of exported environment variables for this build.
    #
    # Exported environment variables are used in conjunction with
    # CodePipeline to export environment variables from the current build
    # stage to subsequent stages in the pipeline. For more information, see
    # [Working with
    # variables](https://docs.aws.amazon.com/codepipeline/latest/userguide/actions-variables.html)
    # in the *CodePipeline User Guide*.
    member exported_environment_variables : ::Array(AWS::CodeBuild::ExportedEnvironmentVariable), "exportedEnvironmentVariables"

    # An array of the ARNs associated with this build's reports.
    member report_arns : ::Array(::String), "reportArns"

    # An array of `ProjectFileSystemLocation` objects for a CodeBuild build
    # project. A `ProjectFileSystemLocation` object specifies the
    # `identifier`, `location`, `mountOptions`, `mountPoint`, and `type` of
    # a file system created using Amazon Elastic File System.
    member file_system_locations : ::Array(AWS::CodeBuild::ProjectFileSystemLocation), "fileSystemLocations"

    # Contains information about the debug session for this build.
    member debug_session : AWS::CodeBuild::DebugSession, "debugSession"

    # The ARN of the batch build that this build is a member of, if
    # applicable.
    member build_batch_arn : ::String, "buildBatchArn"

    # Information about the auto-retry configuration for the build.
    member auto_retry_config : AWS::CodeBuild::AutoRetryConfig, "autoRetryConfig"

    define_shape_methods
  end

  # Information about build output artifacts.
  class BuildArtifacts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the location of the build artifacts.
    member location : ::String, "location"

    # The SHA-256 hash of the build artifact.
    #
    # You can use this hash along with a checksum tool to confirm file
    # integrity and authenticity.
    #
    # **Note:**
    #
    # This value is available only if the build project's `packaging` value
    # is set to `ZIP`.
    member sha256sum : ::String, "sha256sum"

    # The MD5 hash of the build artifact.
    #
    # You can use this hash along with a checksum tool to confirm file
    # integrity and authenticity.
    #
    # **Note:**
    #
    # This value is available only if the build project's `packaging` value
    # is set to `ZIP`.
    member md5sum : ::String, "md5sum"

    # If this flag is set, a name specified in the buildspec file overrides
    # the artifact name. The name specified in a buildspec file is
    # calculated at build time and uses the Shell Command Language. For
    # example, you can append a date and time to your artifact name so that
    # it is always unique.
    member override_artifact_name : ::Bool, "overrideArtifactName"

    # Information that tells you if encryption for build artifacts is
    # disabled.
    member encryption_disabled : ::Bool, "encryptionDisabled"

    # An identifier for this artifact definition.
    member artifact_identifier : ::String, "artifactIdentifier"

    member bucket_owner_access : (AWS::CodeBuild::BucketOwnerAccess | ::String), "bucketOwnerAccess", converter: AWS::CodeBuild::Converters::BucketOwnerAccess

    define_shape_methods
  end

  # Contains information about a batch build.
  class BuildBatch
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the batch build.
    member id : ::String, "id"

    # The ARN of the batch build.
    member arn : ::String, "arn"

    # The date and time that the batch build started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the batch build ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The current phase of the batch build.
    member current_phase : ::String, "currentPhase"

    # The status of the batch build.
    member build_batch_status : (AWS::CodeBuild::StatusType | ::String), "buildBatchStatus", converter: AWS::CodeBuild::Converters::StatusType

    # The identifier of the version of the source code to be built.
    member source_version : ::String, "sourceVersion"

    # The identifier of the resolved version of this batch build's source
    # code.
    #
    # - For CodeCommit, GitHub, GitHub Enterprise, and BitBucket, the commit
    #   ID.
    # - For CodePipeline, the source revision provided by CodePipeline.
    # - For Amazon S3, this does not apply.
    member resolved_source_version : ::String, "resolvedSourceVersion"

    # The name of the batch build project.
    member project_name : ::String, "projectName"

    # An array of `BuildBatchPhase` objects the specify the phases of the
    # batch build.
    member phases : ::Array(AWS::CodeBuild::BuildBatchPhase), "phases"

    member source : AWS::CodeBuild::ProjectSource, "source"

    # An array of `ProjectSource` objects that define the sources for the
    # batch build.
    member secondary_sources : ::Array(AWS::CodeBuild::ProjectSource), "secondarySources"

    # An array of `ProjectSourceVersion` objects. Each
    # `ProjectSourceVersion` must be one of:
    #
    # - For CodeCommit: the commit ID, branch, or Git tag to use.
    # - For GitHub: the commit ID, pull request ID, branch name, or tag name
    #   that corresponds to the version of the source code you want to
    #   build. If a pull request ID is specified, it must use the format
    #   `pr/pull-request-ID` (for example, `pr/25`). If a branch name is
    #   specified, the branch's HEAD commit ID is used. If not specified,
    #   the default branch's HEAD commit ID is used.
    # - For Bitbucket: the commit ID, branch name, or tag name that
    #   corresponds to the version of the source code you want to build. If
    #   a branch name is specified, the branch's HEAD commit ID is used. If
    #   not specified, the default branch's HEAD commit ID is used.
    # - For Amazon S3: the version ID of the object that represents the
    #   build input ZIP file to use.
    member secondary_source_versions : ::Array(AWS::CodeBuild::ProjectSourceVersion), "secondarySourceVersions"

    # A `BuildArtifacts` object the defines the build artifacts for this
    # batch build.
    member artifacts : AWS::CodeBuild::BuildArtifacts, "artifacts"

    # An array of `BuildArtifacts` objects the define the build artifacts
    # for this batch build.
    member secondary_artifacts : ::Array(AWS::CodeBuild::BuildArtifacts), "secondaryArtifacts"

    member cache : AWS::CodeBuild::ProjectCache, "cache"

    member environment : AWS::CodeBuild::ProjectEnvironment, "environment"

    # The name of a service role used for builds in the batch.
    member service_role : ::String, "serviceRole"

    member log_config : AWS::CodeBuild::LogsConfig, "logConfig"

    # Specifies the maximum amount of time, in minutes, that the build in a
    # batch must be completed in.
    member build_timeout_in_minutes : ::Int32, "buildTimeoutInMinutes"

    # Specifies the amount of time, in minutes, that the batch build is
    # allowed to be queued before it times out.
    member queued_timeout_in_minutes : ::Int32, "queuedTimeoutInMinutes"

    # Indicates if the batch build is complete.
    member complete : ::Bool, "complete", default: false

    # The entity that started the batch build. Valid values include:
    #
    # - If CodePipeline started the build, the pipeline's name (for example,
    #   `codepipeline/my-demo-pipeline`).
    # - If a user started the build, the user's name.
    # - If the Jenkins plugin for CodeBuild started the build, the string
    #   `CodeBuild-Jenkins-Plugin`.
    member initiator : ::String, "initiator"

    member vpc_config : AWS::CodeBuild::VpcConfig, "vpcConfig"

    # The Key Management Service customer master key (CMK) to be used for
    # encrypting the batch build output artifacts.
    #
    # **Note:**
    #
    # You can use a cross-account KMS key to encrypt the build output
    # artifacts if your service role has permission to that key.
    #
    # You can specify either the Amazon Resource Name (ARN) of the CMK or,
    # if available, the CMK's alias (using the format `alias/`).
    member encryption_key : ::String, "encryptionKey"

    # The number of the batch build. For each project, the
    # `buildBatchNumber` of its first batch build is `1`. The
    # `buildBatchNumber` of each subsequent batch build is incremented by
    # `1`. If a batch build is deleted, the `buildBatchNumber` of other
    # batch builds does not change.
    member build_batch_number : ::Int64, "buildBatchNumber"

    # An array of `ProjectFileSystemLocation` objects for the batch build
    # project. A `ProjectFileSystemLocation` object specifies the
    # `identifier`, `location`, `mountOptions`, `mountPoint`, and `type` of
    # a file system created using Amazon Elastic File System.
    member file_system_locations : ::Array(AWS::CodeBuild::ProjectFileSystemLocation), "fileSystemLocations"

    member build_batch_config : AWS::CodeBuild::ProjectBuildBatchConfig, "buildBatchConfig"

    # An array of `BuildGroup` objects that define the build groups for the
    # batch build.
    member build_groups : ::Array(AWS::CodeBuild::BuildGroup), "buildGroups"

    # Specifies if session debugging is enabled for this batch build. For
    # more information, see [Viewing a running build in Session
    # Manager](https://docs.aws.amazon.com/codebuild/latest/userguide/session-manager.html).
    # Batch session debugging is not supported for matrix batch builds.
    member debug_session_enabled : ::Bool, "debugSessionEnabled"

    # An array that contains the ARNs of reports created by merging reports
    # from builds associated with this batch build.
    member report_arns : ::Array(::String), "reportArns"

    define_shape_methods
  end

  # Specifies filters when retrieving batch builds.
  class BuildBatchFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the batch builds to retrieve. Only batch builds that
    # have this status will be retrieved.
    member status : (AWS::CodeBuild::StatusType | ::String), "status", converter: AWS::CodeBuild::Converters::StatusType

    define_shape_methods
  end

  # Contains information about a stage for a batch build.
  class BuildBatchPhase
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the batch build phase. Valid values include:
    #
    # COMBINE_ARTIFACTS
    #
    # Build output artifacts are being combined and uploaded to the output
    # location.
    #
    # DOWNLOAD_BATCHSPEC
    #
    # The batch build specification is being downloaded.
    #
    # FAILED
    #
    # One or more of the builds failed.
    #
    # IN_PROGRESS
    #
    # The batch build is in progress.
    #
    # STOPPED
    #
    # The batch build was stopped.
    #
    # SUBMITTED
    #
    # The btach build has been submitted.
    #
    # SUCCEEDED
    #
    # The batch build succeeded.
    member phase_type : (AWS::CodeBuild::BuildBatchPhaseType | ::String), "phaseType", converter: AWS::CodeBuild::Converters::BuildBatchPhaseType

    # The current status of the batch build phase. Valid values include:
    #
    # FAILED
    #
    # The build phase failed.
    #
    # FAULT
    #
    # The build phase faulted.
    #
    # IN_PROGRESS
    #
    # The build phase is still in progress.
    #
    # STOPPED
    #
    # The build phase stopped.
    #
    # SUCCEEDED
    #
    # The build phase succeeded.
    #
    # TIMED_OUT
    #
    # The build phase timed out.
    member phase_status : (AWS::CodeBuild::StatusType | ::String), "phaseStatus", converter: AWS::CodeBuild::Converters::StatusType

    # When the batch build phase started, expressed in Unix time format.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # When the batch build phase ended, expressed in Unix time format.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # How long, in seconds, between the starting and ending times of the
    # batch build's phase.
    member duration_in_seconds : ::Int64, "durationInSeconds"

    # Additional information about the batch build phase. Especially to help
    # troubleshoot a failed batch build.
    member contexts : ::Array(AWS::CodeBuild::PhaseContext), "contexts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::BuildBatchPhaseType, BuildBatchPhaseType,
    {Submitted, "SUBMITTED", ""},
    {DownloadBatchspec, "DOWNLOAD_BATCHSPEC", ""},
    {InProgress, "IN_PROGRESS", ""},
    {CombineArtifacts, "COMBINE_ARTIFACTS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
  )

  # Contains information about a batch build build group. Build groups are
  # used to combine builds that can run in parallel, while still being able
  # to set dependencies on other build groups.
  class BuildGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Contains the identifier of the build group.
    member identifier : ::String, "identifier"

    # An array of strings that contain the identifiers of the build groups
    # that this build group depends on.
    member depends_on : ::Array(::String), "dependsOn"

    # Specifies if failures in this build group can be ignored.
    member ignore_failure : ::Bool, "ignoreFailure", default: false

    # A `BuildSummary` object that contains a summary of the current build
    # group.
    member current_build_summary : AWS::CodeBuild::BuildSummary, "currentBuildSummary"

    # An array of `BuildSummary` objects that contain summaries of previous
    # build groups.
    member prior_build_summary_list : ::Array(AWS::CodeBuild::BuildSummary), "priorBuildSummaryList"

    define_shape_methods
  end

  # Information about a build that could not be successfully deleted.
  class BuildNotDeleted
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the build that could not be successfully deleted.
    member id : ::String, "id"

    # Additional information about the build that could not be successfully
    # deleted.
    member status_code : ::String, "statusCode"

    define_shape_methods
  end

  # Information about a stage for a build.
  class BuildPhase
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the build phase. Valid values include:
    #
    # BUILD
    #
    # Core build activities typically occur in this build phase.
    #
    # COMPLETED
    #
    # The build has been completed.
    #
    # DOWNLOAD_SOURCE
    #
    # Source code is being downloaded in this build phase.
    #
    # FINALIZING
    #
    # The build process is completing in this build phase.
    #
    # INSTALL
    #
    # Installation activities typically occur in this build phase.
    #
    # POST_BUILD
    #
    # Post-build activities typically occur in this build phase.
    #
    # PRE_BUILD
    #
    # Pre-build activities typically occur in this build phase.
    #
    # PROVISIONING
    #
    # The build environment is being set up.
    #
    # QUEUED
    #
    # The build has been submitted and is queued behind other submitted
    # builds.
    #
    # SUBMITTED
    #
    # The build has been submitted.
    #
    # UPLOAD_ARTIFACTS
    #
    # Build output artifacts are being uploaded to the output location.
    member phase_type : (AWS::CodeBuild::BuildPhaseType | ::String), "phaseType", converter: AWS::CodeBuild::Converters::BuildPhaseType

    # The current status of the build phase. Valid values include:
    #
    # FAILED
    #
    # The build phase failed.
    #
    # FAULT
    #
    # The build phase faulted.
    #
    # IN_PROGRESS
    #
    # The build phase is still in progress.
    #
    # STOPPED
    #
    # The build phase stopped.
    #
    # SUCCEEDED
    #
    # The build phase succeeded.
    #
    # TIMED_OUT
    #
    # The build phase timed out.
    member phase_status : (AWS::CodeBuild::StatusType | ::String), "phaseStatus", converter: AWS::CodeBuild::Converters::StatusType

    # When the build phase started, expressed in Unix time format.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # When the build phase ended, expressed in Unix time format.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # How long, in seconds, between the starting and ending times of the
    # build's phase.
    member duration_in_seconds : ::Int64, "durationInSeconds"

    # Additional information about a build phase, especially to help
    # troubleshoot a failed build.
    member contexts : ::Array(AWS::CodeBuild::PhaseContext), "contexts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::BuildPhaseType, BuildPhaseType,
    {Submitted, "SUBMITTED", ""},
    {Queued, "QUEUED", ""},
    {Provisioning, "PROVISIONING", ""},
    {DownloadSource, "DOWNLOAD_SOURCE", ""},
    {Install, "INSTALL", ""},
    {PreBuild, "PRE_BUILD", ""},
    {Build, "BUILD", ""},
    {PostBuild, "POST_BUILD", ""},
    {UploadArtifacts, "UPLOAD_ARTIFACTS", ""},
    {Finalizing, "FINALIZING", ""},
    {Completed, "COMPLETED", ""},
  )

  # Contains information that defines how the CodeBuild build project
  # reports the build status to the source provider.
  class BuildStatusConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the context of the build status CodeBuild sends to the
    # source provider. The usage of this parameter depends on the source
    # provider.
    #
    # Bitbucket
    #
    # This parameter is used for the `name` parameter in the Bitbucket
    # commit status. For more information, see
    # [build](https://developer.atlassian.com/bitbucket/api/2/reference/resource/repositories/%7Bworkspace%7D/%7Brepo_slug%7D/commit/%7Bnode%7D/statuses/build)
    # in the Bitbucket API documentation.
    #
    # GitHub/GitHub Enterprise Server
    #
    # This parameter is used for the `context` parameter in the GitHub
    # commit status. For more information, see [Create a commit
    # status](https://developer.github.com/v3/repos/statuses/#create-a-commit-status)
    # in the GitHub developer guide.
    member context : ::String, "context"

    # Specifies the target url of the build status CodeBuild sends to the
    # source provider. The usage of this parameter depends on the source
    # provider.
    #
    # Bitbucket
    #
    # This parameter is used for the `url` parameter in the Bitbucket commit
    # status. For more information, see
    # [build](https://developer.atlassian.com/bitbucket/api/2/reference/resource/repositories/%7Bworkspace%7D/%7Brepo_slug%7D/commit/%7Bnode%7D/statuses/build)
    # in the Bitbucket API documentation.
    #
    # GitHub/GitHub Enterprise Server
    #
    # This parameter is used for the `target_url` parameter in the GitHub
    # commit status. For more information, see [Create a commit
    # status](https://developer.github.com/v3/repos/statuses/#create-a-commit-status)
    # in the GitHub developer guide.
    member target_url : ::String, "targetUrl"

    define_shape_methods
  end

  # Contains summary information about a batch build group.
  class BuildSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The batch build ARN.
    member arn : ::String, "arn"

    # When the build was started, expressed in Unix time format.
    member requested_on : ::Time, "requestedOn", converter: AWS::JSON::EpochSecondsConverter

    # The status of the build group.
    #
    # FAILED
    #
    # The build group failed.
    #
    # FAULT
    #
    # The build group faulted.
    #
    # IN_PROGRESS
    #
    # The build group is still in progress.
    #
    # STOPPED
    #
    # The build group stopped.
    #
    # SUCCEEDED
    #
    # The build group succeeded.
    #
    # TIMED_OUT
    #
    # The build group timed out.
    member build_status : (AWS::CodeBuild::StatusType | ::String), "buildStatus", converter: AWS::CodeBuild::Converters::StatusType

    # A `ResolvedArtifact` object that represents the primary build
    # artifacts for the build group.
    member primary_artifact : AWS::CodeBuild::ResolvedArtifact, "primaryArtifact"

    # An array of `ResolvedArtifact` objects that represents the secondary
    # build artifacts for the build group.
    member secondary_artifacts : ::Array(AWS::CodeBuild::ResolvedArtifact), "secondaryArtifacts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::CacheMode, CacheMode,
    {LocalDockerLayerCache, "LOCAL_DOCKER_LAYER_CACHE", ""},
    {LocalSourceCache, "LOCAL_SOURCE_CACHE", ""},
    {LocalCustomCache, "LOCAL_CUSTOM_CACHE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::CacheType, CacheType,
    {NoCache, "NO_CACHE", ""},
    {S3, "S3", ""},
    {Local, "LOCAL", ""},
  )

  # Information about CloudWatch Logs for a build project.
  class CloudWatchLogsConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The current status of the logs in CloudWatch Logs for a build project.
    # Valid values are:
    #
    # - `ENABLED`: CloudWatch Logs are enabled for this build project.
    # - `DISABLED`: CloudWatch Logs are not enabled for this build project.
    member status : (AWS::CodeBuild::LogsConfigStatusType | ::String), "status", converter: AWS::CodeBuild::Converters::LogsConfigStatusType, required: true

    # The group name of the logs in CloudWatch Logs. For more information,
    # see [Working with Log Groups and Log
    # Streams](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/Working-with-log-groups-and-streams.html).
    member group_name : ::String, "groupName"

    # The prefix of the stream name of the CloudWatch Logs. For more
    # information, see [Working with Log Groups and Log
    # Streams](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/Working-with-log-groups-and-streams.html).
    member stream_name : ::String, "streamName"

    define_shape_methods
  end

  # Contains code coverage report information.
  #
  # Line coverage measures how many statements your tests cover. A statement
  # is a single instruction, not including comments, conditionals, etc.
  #
  # Branch coverage determines if your tests cover every possible branch of
  # a control structure, such as an `if` or `case` statement.
  class CodeCoverage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the code coverage report.
    member id : ::String, "id"

    # The ARN of the report.
    member report_arn : ::String, "reportARN"

    # The path of the test report file.
    member file_path : ::String, "filePath"

    # The percentage of lines that are covered by your tests.
    member line_coverage_percentage : ::Float64, "lineCoveragePercentage", converter: AWS::JSON::Float64Converter

    # The number of lines that are covered by your tests.
    member lines_covered : ::Int32, "linesCovered"

    # The number of lines that are not covered by your tests.
    member lines_missed : ::Int32, "linesMissed"

    # The percentage of branches that are covered by your tests.
    member branch_coverage_percentage : ::Float64, "branchCoveragePercentage", converter: AWS::JSON::Float64Converter

    # The number of conditional branches that are covered by your tests.
    member branches_covered : ::Int32, "branchesCovered"

    # The number of conditional branches that are not covered by your tests.
    member branches_missed : ::Int32, "branchesMissed"

    # The date and time that the tests were run.
    member expired : ::Time, "expired", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains a summary of a code coverage report.
  #
  # Line coverage measures how many statements your tests cover. A statement
  # is a single instruction, not including comments, conditionals, etc.
  #
  # Branch coverage determines if your tests cover every possible branch of
  # a control structure, such as an `if` or `case` statement.
  class CodeCoverageReportSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The percentage of lines that are covered by your tests.
    member line_coverage_percentage : ::Float64, "lineCoveragePercentage", converter: AWS::JSON::Float64Converter

    # The number of lines that are covered by your tests.
    member lines_covered : ::Int32, "linesCovered"

    # The number of lines that are not covered by your tests.
    member lines_missed : ::Int32, "linesMissed"

    # The percentage of branches that are covered by your tests.
    member branch_coverage_percentage : ::Float64, "branchCoveragePercentage", converter: AWS::JSON::Float64Converter

    # The number of conditional branches that are covered by your tests.
    member branches_covered : ::Int32, "branchesCovered"

    # The number of conditional branches that are not covered by your tests.
    member branches_missed : ::Int32, "branchesMissed"

    define_shape_methods
  end

  # Contains command execution information.
  class CommandExecution
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the command execution.
    member id : ::String, "id"

    # A `sandboxId`.
    member sandbox_id : ::String, "sandboxId"

    # When the command execution process was initially submitted, expressed
    # in Unix time format.
    member submit_time : ::Time, "submitTime", converter: AWS::JSON::EpochSecondsConverter

    # When the command execution process started, expressed in Unix time
    # format.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # When the command execution process ended, expressed in Unix time
    # format.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the command execution.
    member status : ::String, "status"

    # The command that needs to be executed.
    member command : ::String, "command"

    # The command type.
    member type_ : (AWS::CodeBuild::CommandType | ::String), "type", converter: AWS::CodeBuild::Converters::CommandType

    # The exit code to return upon completion.
    member exit_code : ::String, "exitCode"

    # The text written by the command to stdout.
    member standard_output_content : ::String, "standardOutputContent"

    # The text written by the command to stderr.
    member standard_err_content : ::String, "standardErrContent"

    member logs : AWS::CodeBuild::LogsLocation, "logs"

    # A `sandboxArn`.
    member sandbox_arn : ::String, "sandboxArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", sandbox_id="
      @sandbox_id.inspect(io)
      io << ", submit_time="
      @submit_time.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", command="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", exit_code="
      @exit_code.inspect(io)
      io << ", standard_output_content="
      io << "[REDACTED]"
      io << ", standard_err_content="
      io << "[REDACTED]"
      io << ", logs="
      @logs.inspect(io)
      io << ", sandbox_arn="
      @sandbox_arn.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::CommandType, CommandType,
    {Shell, "SHELL", ""},
  )

  # Contains compute attributes. These attributes only need be specified
  # when your project's or fleet's `computeType` is set to
  # `ATTRIBUTE_BASED_COMPUTE` or `CUSTOM_INSTANCE_TYPE`.
  class ComputeConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of vCPUs of the instance type included in your fleet.
    member v_cpu : ::Int64, "vCpu"

    # The amount of memory of the instance type included in your fleet.
    member memory : ::Int64, "memory"

    # The amount of disk space of the instance type included in your fleet.
    member disk : ::Int64, "disk"

    # The machine type of the instance type included in your fleet.
    member machine_type : (AWS::CodeBuild::MachineType | ::String), "machineType", converter: AWS::CodeBuild::Converters::MachineType

    # The EC2 instance type to be launched in your fleet.
    member instance_type : ::String, "instanceType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ComputeType, ComputeType,
    {BuildGeneral1Small, "BUILD_GENERAL1_SMALL", ""},
    {BuildGeneral1Medium, "BUILD_GENERAL1_MEDIUM", ""},
    {BuildGeneral1Large, "BUILD_GENERAL1_LARGE", ""},
    {BuildGeneral1Xlarge, "BUILD_GENERAL1_XLARGE", ""},
    {BuildGeneral12Xlarge, "BUILD_GENERAL1_2XLARGE", ""},
    {BuildLambda1Gb, "BUILD_LAMBDA_1GB", ""},
    {BuildLambda2Gb, "BUILD_LAMBDA_2GB", ""},
    {BuildLambda4Gb, "BUILD_LAMBDA_4GB", ""},
    {BuildLambda8Gb, "BUILD_LAMBDA_8GB", ""},
    {BuildLambda10Gb, "BUILD_LAMBDA_10GB", ""},
    {AttributeBasedCompute, "ATTRIBUTE_BASED_COMPUTE", ""},
    {CustomInstanceType, "CUSTOM_INSTANCE_TYPE", ""},
    {BuildMicrovmBase512Mb, "BUILD_MICROVM_BASE_512MB", ""},
    {BuildMicrovmBase1Gb, "BUILD_MICROVM_BASE_1GB", ""},
    {BuildMicrovmBase2Gb, "BUILD_MICROVM_BASE_2GB", ""},
    {BuildMicrovmBase4Gb, "BUILD_MICROVM_BASE_4GB", ""},
    {BuildMicrovmBase8Gb, "BUILD_MICROVM_BASE_8GB", ""},
  )

  class CreateFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the compute fleet.
    member name : ::String, "name", required: true

    # **Required.**
    # The initial number of machines allocated to the ﬂeet, which deﬁnes
    # the number of builds that can run in parallel.
    member base_capacity : ::Int32, "baseCapacity", required: true

    # **Required.**
    # The environment type of the compute fleet.
    #
    # - The environment type `ARM_CONTAINER` is available only in regions US
    #   East (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland),
    #   Asia Pacific (Mumbai), Asia Pacific (Tokyo), Asia Pacific
    #   (Singapore), Asia Pacific (Sydney), EU (Frankfurt), and South
    #   America (São Paulo).
    # - The environment type `ARM_EC2` is available only in regions US East
    #   (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland), EU
    #   (Frankfurt), Asia Pacific (Tokyo), Asia Pacific (Singapore), Asia
    #   Pacific (Sydney), South America (São Paulo), and Asia Pacific
    #   (Mumbai).
    # - The environment type `LINUX_CONTAINER` is available only in regions
    #   US East (N. Virginia), US East (Ohio), US West (Oregon), EU
    #   (Ireland), EU (Frankfurt), Asia Pacific (Tokyo), Asia Pacific
    #   (Singapore), Asia Pacific (Sydney), South America (São Paulo), and
    #   Asia Pacific (Mumbai).
    # - The environment type `LINUX_EC2` is available only in regions US
    #   East (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland),
    #   EU (Frankfurt), Asia Pacific (Tokyo), Asia Pacific (Singapore), Asia
    #   Pacific (Sydney), South America (São Paulo), and Asia Pacific
    #   (Mumbai).
    # - The environment type `LINUX_GPU_CONTAINER` is available only in
    #   regions US East (N. Virginia), US East (Ohio), US West (Oregon), EU
    #   (Ireland), EU (Frankfurt), Asia Pacific (Tokyo), and Asia Pacific
    #   (Sydney).
    # - The environment type `MAC_ARM` is available for Medium fleets only
    #   in regions US East (N. Virginia), US East (Ohio), US West (Oregon),
    #   Asia Pacific (Sydney), and EU (Frankfurt)
    # - The environment type `MAC_ARM` is available for Large fleets only in
    #   regions US East (N. Virginia), US East (Ohio), US West (Oregon), and
    #   Asia Pacific (Sydney).
    # - The environment type `WINDOWS_EC2` is available only in regions US
    #   East (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland),
    #   EU (Frankfurt), Asia Pacific (Tokyo), Asia Pacific (Singapore), Asia
    #   Pacific (Sydney), South America (São Paulo), and Asia Pacific
    #   (Mumbai).
    # - The environment type `WINDOWS_SERVER_2019_CONTAINER` is available
    #   only in regions US East (N. Virginia), US East (Ohio), US West
    #   (Oregon), Asia Pacific (Sydney), Asia Pacific (Tokyo), Asia Pacific
    #   (Mumbai) and EU (Ireland).
    # - The environment type `WINDOWS_SERVER_2022_CONTAINER` is available
    #   only in regions US East (N. Virginia), US East (Ohio), US West
    #   (Oregon), EU (Ireland), EU (Frankfurt), Asia Pacific (Sydney), Asia
    #   Pacific (Singapore), Asia Pacific (Tokyo), South America (São
    #   Paulo) and Asia Pacific (Mumbai).
    #
    # For more information, see [Build environment compute
    # types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html)
    # in the *CodeBuild user guide*.
    member environment_type : (AWS::CodeBuild::EnvironmentType | ::String), "environmentType", converter: AWS::CodeBuild::Converters::EnvironmentType, required: true

    # **Required.**
    # Information about the compute resources the compute fleet uses.
    # Available values include:
    #
    # - `ATTRIBUTE_BASED_COMPUTE`: Specify the amount of vCPUs, memory, disk
    #   space, and the type of machine. If you use
    #   `ATTRIBUTE_BASED_COMPUTE`, you must define your attributes by using
    #   `computeConfiguration`. CodeBuild will select the cheapest instance
    #   that satisfies your specified attributes. For more information, see
    #   [Reserved capacity environment
    #   types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment-reserved-capacity.types)
    #   in the *CodeBuild User Guide*.
    # - `CUSTOM_INSTANCE_TYPE`: Specify the instance type for your compute
    #   fleet. For a list of supported instance types, see [Supported
    #   instance
    #   families](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment-reserved-capacity.instance-types)
    #   in the *CodeBuild User Guide*.
    # - `BUILD_GENERAL1_SMALL`: Use up to 4 GiB memory and 2 vCPUs for
    #   builds.
    # - `BUILD_GENERAL1_MEDIUM`: Use up to 8 GiB memory and 4 vCPUs for
    #   builds.
    # - `BUILD_GENERAL1_LARGE`: Use up to 16 GiB memory and 8 vCPUs for
    #   builds, depending on your environment type.
    # - `BUILD_GENERAL1_XLARGE`: Use up to 72 GiB memory and 36 vCPUs for
    #   builds, depending on your environment type.
    # - `BUILD_GENERAL1_2XLARGE`: Use up to 144 GiB memory, 72 vCPUs, and
    #   824 GB of SSD storage for builds. This compute type supports Docker
    #   images up to 100 GB uncompressed.
    # - `BUILD_LAMBDA_1GB`: Use up to 1 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_2GB`: Use up to 2 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_4GB`: Use up to 4 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_8GB`: Use up to 8 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_10GB`: Use up to 10 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    #
    # If you use `BUILD_GENERAL1_SMALL`:
    #
    # - For environment type `LINUX_CONTAINER`, you can use up to 4 GiB
    #   memory and 2 vCPUs for builds.
    # - For environment type `LINUX_GPU_CONTAINER`, you can use up to 16 GiB
    #   memory, 4 vCPUs, and 1 NVIDIA A10G Tensor Core GPU for builds.
    # - For environment type `ARM_CONTAINER`, you can use up to 4 GiB memory
    #   and 2 vCPUs on ARM-based processors for builds.
    #
    # If you use `BUILD_GENERAL1_LARGE`:
    #
    # - For environment type `LINUX_CONTAINER`, you can use up to 16 GiB
    #   memory and 8 vCPUs for builds.
    # - For environment type `LINUX_GPU_CONTAINER`, you can use up to 255
    #   GiB memory, 32 vCPUs, and 4 NVIDIA Tesla V100 GPUs for builds.
    # - For environment type `ARM_CONTAINER`, you can use up to 16 GiB
    #   memory and 8 vCPUs on ARM-based processors for builds.
    #
    # For more information, see [On-demand environment
    # types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment.types)
    # in the *CodeBuild User Guide.*
    member compute_type : (AWS::CodeBuild::ComputeType | ::String), "computeType", converter: AWS::CodeBuild::Converters::ComputeType, required: true

    # The compute configuration of the compute fleet. This is only required
    # if `computeType` is set to `ATTRIBUTE_BASED_COMPUTE` or
    # `CUSTOM_INSTANCE_TYPE`.
    member compute_configuration : AWS::CodeBuild::ComputeConfiguration, "computeConfiguration"

    # The scaling configuration of the compute fleet.
    member scaling_configuration : AWS::CodeBuild::ScalingConfigurationInput, "scalingConfiguration"

    # The compute fleet overflow behavior.
    #
    # - For overflow behavior `QUEUE`, your overflow builds need to wait on
    #   the existing fleet instance to become available.
    # - For overflow behavior `ON_DEMAND`, your overflow builds run on
    #   CodeBuild on-demand. If you choose to set your overflow behavior to
    #   on-demand while creating a VPC-connected fleet, make sure that you
    #   add the required VPC permissions to your project service role. For
    #   more information, see [Example policy statement to allow CodeBuild
    #   access to Amazon Web Services services required to create a VPC
    #   network
    #   interface](https://docs.aws.amazon.com/codebuild/latest/userguide/auth-and-access-control-iam-identity-based-access-control.html#customer-managed-policies-example-create-vpc-network-interface).
    member overflow_behavior : (AWS::CodeBuild::FleetOverflowBehavior | ::String), "overflowBehavior", converter: AWS::CodeBuild::Converters::FleetOverflowBehavior

    member vpc_config : AWS::CodeBuild::VpcConfig, "vpcConfig"

    # The proxy configuration of the compute fleet.
    member proxy_configuration : AWS::CodeBuild::ProxyConfiguration, "proxyConfiguration"

    # The Amazon Machine Image (AMI) of the compute fleet.
    member image_id : ::String, "imageId"

    # The service role associated with the compute fleet. For more
    # information, see [Allow a user to add a permission policy for a fleet
    # service
    # role](https://docs.aws.amazon.com/codebuild/latest/userguide/auth-and-access-control-iam-identity-based-access-control.html#customer-managed-policies-example-permission-policy-fleet-service-role.html)
    # in the *CodeBuild User Guide*.
    member fleet_service_role : ::String, "fleetServiceRole"

    # A list of tag key and value pairs associated with this compute fleet.
    #
    # These tags are available for use by Amazon Web Services services that
    # support CodeBuild build project tags.
    member tags : ::Array(AWS::CodeBuild::Tag), "tags"

    define_shape_methods
  end

  class CreateFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the compute fleet
    member fleet : AWS::CodeBuild::Fleet, "fleet"

    define_shape_methods
  end

  class CreateProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the build project.
    member name : ::String, "name", required: true

    # A description that makes the build project easy to identify.
    member description : ::String, "description"

    # **Required.**
    # Information about the build input source code for the build project.
    member source : AWS::CodeBuild::ProjectSource, "source", required: true

    # An array of `ProjectSource` objects.
    member secondary_sources : ::Array(AWS::CodeBuild::ProjectSource), "secondarySources"

    # A version of the build input to be built for this project. If not
    # specified, the latest version is used. If specified, it must be one
    # of:
    #
    # - For CodeCommit: the commit ID, branch, or Git tag to use.
    # - For GitHub: the commit ID, pull request ID, branch name, or tag name
    #   that corresponds to the version of the source code you want to
    #   build. If a pull request ID is specified, it must use the format
    #   `pr/pull-request-ID` (for example `pr/25`). If a branch name is
    #   specified, the branch's HEAD commit ID is used. If not specified,
    #   the default branch's HEAD commit ID is used.
    # - For GitLab: the commit ID, branch, or Git tag to use.
    # - For Bitbucket: the commit ID, branch name, or tag name that
    #   corresponds to the version of the source code you want to build. If
    #   a branch name is specified, the branch's HEAD commit ID is used. If
    #   not specified, the default branch's HEAD commit ID is used.
    # - For Amazon S3: the version ID of the object that represents the
    #   build input ZIP file to use.
    #
    # If `sourceVersion` is specified at the build level, then that version
    # takes precedence over this `sourceVersion` (at the project level).
    #
    # For more information, see [Source Version Sample with
    # CodeBuild](https://docs.aws.amazon.com/codebuild/latest/userguide/sample-source-version.html)
    # in the *CodeBuild User Guide*.
    member source_version : ::String, "sourceVersion"

    # An array of `ProjectSourceVersion` objects. If
    # `secondarySourceVersions` is specified at the build level, then they
    # take precedence over these `secondarySourceVersions` (at the project
    # level).
    member secondary_source_versions : ::Array(AWS::CodeBuild::ProjectSourceVersion), "secondarySourceVersions"

    # **Required.**
    # Information about the build output artifacts for the build project.
    member artifacts : AWS::CodeBuild::ProjectArtifacts, "artifacts", required: true

    # An array of `ProjectArtifacts` objects.
    member secondary_artifacts : ::Array(AWS::CodeBuild::ProjectArtifacts), "secondaryArtifacts"

    # Stores recently used information so that it can be quickly accessed at
    # a later time.
    member cache : AWS::CodeBuild::ProjectCache, "cache"

    # **Required.**
    # Information about the build environment for the build project.
    member environment : AWS::CodeBuild::ProjectEnvironment, "environment", required: true

    # **Required.**
    # The ARN of the IAM role that enables CodeBuild to interact with
    # dependent Amazon Web Services services on behalf of the Amazon Web
    # Services account.
    member service_role : ::String, "serviceRole", required: true

    # How long, in minutes, from 5 to 2160 (36 hours), for CodeBuild to wait
    # before it times out any build that has not been marked as completed.
    # The default is 60 minutes.
    member timeout_in_minutes : ::Int32, "timeoutInMinutes"

    # The number of minutes a build is allowed to be queued before it times
    # out.
    member queued_timeout_in_minutes : ::Int32, "queuedTimeoutInMinutes"

    # The Key Management Service customer master key (CMK) to be used for
    # encrypting the build output artifacts.
    #
    # **Note:**
    #
    # You can use a cross-account KMS key to encrypt the build output
    # artifacts if your service role has permission to that key.
    #
    # You can specify either the Amazon Resource Name (ARN) of the CMK or,
    # if available, the CMK's alias (using the format `alias/`).
    member encryption_key : ::String, "encryptionKey"

    # A list of tag key and value pairs associated with this build project.
    #
    # These tags are available for use by Amazon Web Services services that
    # support CodeBuild build project tags.
    member tags : ::Array(AWS::CodeBuild::Tag), "tags"

    # VpcConfig enables CodeBuild to access resources in an Amazon VPC.
    #
    # **Note:**
    #
    # If you're using compute fleets during project creation, do not provide
    # vpcConfig.
    member vpc_config : AWS::CodeBuild::VpcConfig, "vpcConfig"

    # Set this to true to generate a publicly accessible URL for your
    # project's build badge.
    member badge_enabled : ::Bool, "badgeEnabled"

    # Information about logs for the build project. These can be logs in
    # CloudWatch Logs, logs uploaded to a specified S3 bucket, or both.
    member logs_config : AWS::CodeBuild::LogsConfig, "logsConfig"

    # An array of `ProjectFileSystemLocation` objects for a CodeBuild build
    # project. A `ProjectFileSystemLocation` object specifies the
    # `identifier`, `location`, `mountOptions`, `mountPoint`, and `type` of
    # a file system created using Amazon Elastic File System.
    member file_system_locations : ::Array(AWS::CodeBuild::ProjectFileSystemLocation), "fileSystemLocations"

    # A ProjectBuildBatchConfig object that defines the batch build options
    # for the project.
    member build_batch_config : AWS::CodeBuild::ProjectBuildBatchConfig, "buildBatchConfig"

    # The maximum number of concurrent builds that are allowed for this
    # project.
    #
    # New builds are only started if the current number of builds is less
    # than or equal to this limit. If the current build count meets this
    # limit, new builds are throttled and are not run.
    member concurrent_build_limit : ::Int32, "concurrentBuildLimit"

    # The maximum number of additional automatic retries after a failed
    # build. For example, if the auto-retry limit is set to 2, CodeBuild
    # will call the `RetryBuild` API to automatically retry your build for
    # up to 2 additional times.
    member auto_retry_limit : ::Int32, "autoRetryLimit"

    define_shape_methods
  end

  class CreateProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the build project that was created.
    member project : AWS::CodeBuild::Project, "project"

    define_shape_methods
  end

  class CreateReportGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the report group.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of report group.
    member type_ : (AWS::CodeBuild::ReportType | ::String), "type", converter: AWS::CodeBuild::Converters::ReportType, required: true

    # **Required.**
    # A `ReportExportConfig` object that contains information about where
    # the report group test results are exported.
    member export_config : AWS::CodeBuild::ReportExportConfig, "exportConfig", required: true

    # A list of tag key and value pairs associated with this report group.
    #
    # These tags are available for use by Amazon Web Services services that
    # support CodeBuild report group tags.
    member tags : ::Array(AWS::CodeBuild::Tag), "tags"

    define_shape_methods
  end

  class CreateReportGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the report group that was created.
    member report_group : AWS::CodeBuild::ReportGroup, "reportGroup"

    define_shape_methods
  end

  class CreateWebhookRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the CodeBuild project.
    member project_name : ::String, "projectName", required: true

    # A regular expression used to determine which repository branches are
    # built when a webhook is triggered. If the name of a branch matches the
    # regular expression, then it is built. If `branchFilter` is empty, then
    # all branches are built.
    #
    # **Note:**
    #
    # It is recommended that you use `filterGroups` instead of
    # `branchFilter`.
    member branch_filter : ::String, "branchFilter"

    # An array of arrays of `WebhookFilter` objects used to determine which
    # webhooks are triggered. At least one `WebhookFilter` in the array must
    # specify `EVENT` as its `type`.
    #
    # For a build to be triggered, at least one filter group in the
    # `filterGroups` array must pass. For a filter group to pass, each of
    # its filters must pass.
    member filter_groups : ::Array(::Array(AWS::CodeBuild::WebhookFilter)), "filterGroups"

    # Specifies the type of build this webhook will trigger.
    #
    # **Note:**
    #
    # `RUNNER_BUILDKITE_BUILD` is only available for `NO_SOURCE` source type
    # projects configured for Buildkite runner builds. For more information
    # about CodeBuild-hosted Buildkite runner builds, see [Tutorial:
    # Configure a CodeBuild-hosted Buildkite
    # runner](https://docs.aws.amazon.com/codebuild/latest/userguide/sample-runner-buildkite.html)
    # in the *CodeBuild user guide*.
    member build_type : (AWS::CodeBuild::WebhookBuildType | ::String), "buildType", converter: AWS::CodeBuild::Converters::WebhookBuildType

    # If manualCreation is true, CodeBuild doesn't create a webhook in
    # GitHub and instead returns `payloadUrl` and `secret` values for the
    # webhook. The `payloadUrl` and `secret` values in the output can be
    # used to manually create a webhook within GitHub.
    #
    # **Note:**
    #
    # `manualCreation` is only available for GitHub webhooks.
    member manual_creation : ::Bool, "manualCreation"

    # The scope configuration for global or organization webhooks.
    #
    # **Note:**
    #
    # Global or organization webhooks are only available for GitHub and
    # Github Enterprise webhooks.
    member scope_configuration : AWS::CodeBuild::ScopeConfiguration, "scopeConfiguration"

    # A PullRequestBuildPolicy object that defines comment-based approval
    # requirements for triggering builds on pull requests. This policy helps
    # control when automated builds are executed based on contributor
    # permissions and approval workflows.
    member pull_request_build_policy : AWS::CodeBuild::PullRequestBuildPolicy, "pullRequestBuildPolicy"

    define_shape_methods
  end

  class CreateWebhookResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about a webhook that connects repository events to a build
    # project in CodeBuild.
    member webhook : AWS::CodeBuild::Webhook, "webhook"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::CredentialProviderType, CredentialProviderType,
    {SecretsManager, "SECRETS_MANAGER", ""},
  )

  # Contains information about the debug session for a build. For more
  # information, see [Viewing a running build in Session
  # Manager](https://docs.aws.amazon.com/codebuild/latest/userguide/session-manager.html).
  class DebugSession
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies if session debugging is enabled for this build.
    member session_enabled : ::Bool, "sessionEnabled"

    # Contains the identifier of the Session Manager session used for the
    # build. To work with the paused build, you open this session to
    # examine, control, and resume the build.
    member session_target : ::String, "sessionTarget"

    define_shape_methods
  end

  class DeleteBuildBatchRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the batch build to delete.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeleteBuildBatchResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status code.
    member status_code : ::String, "statusCode"

    # An array of strings that contain the identifiers of the builds that
    # were deleted.
    member builds_deleted : ::Array(::String), "buildsDeleted"

    # An array of `BuildNotDeleted` objects that specify the builds that
    # could not be deleted.
    member builds_not_deleted : ::Array(AWS::CodeBuild::BuildNotDeleted), "buildsNotDeleted"

    define_shape_methods
  end

  class DeleteFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the compute fleet.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the build project.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteReportGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the report group to delete.
    member arn : ::String, "arn", required: true

    # If `true`, deletes any reports that belong to a report group before
    # deleting the report group.
    #
    # If `false`, you must delete any reports in the report group. Use
    # [ListReportsForReportGroup](https://docs.aws.amazon.com/codebuild/latest/APIReference/API_ListReportsForReportGroup.html)
    # to get the reports in a report group. Use
    # [DeleteReport](https://docs.aws.amazon.com/codebuild/latest/APIReference/API_DeleteReport.html)
    # to delete the reports. If you call `DeleteReportGroup` for a report
    # group that contains one or more reports, an exception is thrown.
    member delete_reports : ::Bool, "deleteReports"

    define_shape_methods
  end

  class DeleteReportGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteReportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the report to delete.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource that is associated with the resource policy.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteSourceCredentialsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the token.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteSourceCredentialsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the token.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class DeleteWebhookRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the CodeBuild project.
    member project_name : ::String, "projectName", required: true

    define_shape_methods
  end

  class DeleteWebhookResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeCodeCoveragesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the report for which test cases are returned.
    member report_arn : ::String, "reportArn", required: true

    # The `nextToken` value returned from a previous call to
    # `DescribeCodeCoverages`. This specifies the next item to return. To
    # return the beginning of the list, exclude this parameter.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # Specifies if the results are sorted in ascending or descending order.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # Specifies how the results are sorted. Possible values are:
    #
    # FILE_PATH
    #
    # The results are sorted by file path.
    #
    # LINE_COVERAGE_PERCENTAGE
    #
    # The results are sorted by the percentage of lines that are covered.
    member sort_by : (AWS::CodeBuild::ReportCodeCoverageSortByType | ::String), "sortBy", converter: AWS::CodeBuild::Converters::ReportCodeCoverageSortByType

    # The minimum line coverage percentage to report.
    member min_line_coverage_percentage : ::Float64, "minLineCoveragePercentage", converter: AWS::JSON::Float64Converter

    # The maximum line coverage percentage to report.
    member max_line_coverage_percentage : ::Float64, "maxLineCoveragePercentage", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class DescribeCodeCoveragesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If there are more items to return, this contains a token that is
    # passed to a subsequent call to `DescribeCodeCoverages` to retrieve the
    # next set of items.
    member next_token : ::String, "nextToken"

    # An array of `CodeCoverage` objects that contain the results.
    member code_coverages : ::Array(AWS::CodeBuild::CodeCoverage), "codeCoverages"

    define_shape_methods
  end

  class DescribeTestCasesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the report for which test cases are returned.
    member report_arn : ::String, "reportArn", required: true

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    # The maximum number of paginated test cases returned per response. Use
    # `nextToken` to iterate pages in the list of returned `TestCase`
    # objects. The default value is 100.
    member max_results : ::Int32, "maxResults"

    # A `TestCaseFilter` object used to filter the returned reports.
    member filter : AWS::CodeBuild::TestCaseFilter, "filter"

    define_shape_methods
  end

  class DescribeTestCasesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    # The returned list of test cases.
    member test_cases : ::Array(AWS::CodeBuild::TestCase), "testCases"

    define_shape_methods
  end

  # Contains docker server information.
  class DockerServer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the compute resources the docker server uses.
    # Available values include:
    #
    # - `BUILD_GENERAL1_SMALL`: Use up to 4 GiB memory and 2 vCPUs for your
    #   docker server.
    # - `BUILD_GENERAL1_MEDIUM`: Use up to 8 GiB memory and 4 vCPUs for your
    #   docker server.
    # - `BUILD_GENERAL1_LARGE`: Use up to 16 GiB memory and 8 vCPUs for your
    #   docker server.
    # - `BUILD_GENERAL1_XLARGE`: Use up to 64 GiB memory and 32 vCPUs for
    #   your docker server.
    # - `BUILD_GENERAL1_2XLARGE`: Use up to 128 GiB memory and 64 vCPUs for
    #   your docker server.
    member compute_type : (AWS::CodeBuild::ComputeType | ::String), "computeType", converter: AWS::CodeBuild::Converters::ComputeType, required: true

    # A list of one or more security groups IDs.
    #
    # **Note:**
    #
    # Security groups configured for Docker servers should allow ingress
    # network traffic from the VPC configured in the project. They should
    # allow ingress on port 9876.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # A DockerServerStatus object to use for this docker server.
    #
    # **Note:**
    #
    # Note that `status` is only an output and cannot be passed in as an
    # input.
    member status : AWS::CodeBuild::DockerServerStatus, "status"

    define_shape_methods
  end

  # Contains information about the status of the docker server.
  class DockerServerStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the docker server.
    member status : ::String, "status"

    # A message associated with the status of a docker server.
    member message : ::String, "message"

    define_shape_methods
  end

  # Information about a Docker image that is managed by CodeBuild.
  class EnvironmentImage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Docker image.
    member name : ::String, "name"

    # The description of the Docker image.
    member description : ::String, "description"

    # A list of environment image versions.
    member versions : ::Array(::String), "versions"

    define_shape_methods
  end

  # A set of Docker images that are related by programming language and are
  # managed by CodeBuild.
  class EnvironmentLanguage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The programming language for the Docker images.
    member language : (AWS::CodeBuild::LanguageType | ::String), "language", converter: AWS::CodeBuild::Converters::LanguageType

    # The list of Docker images that are related by the specified
    # programming language.
    member images : ::Array(AWS::CodeBuild::EnvironmentImage), "images"

    define_shape_methods
  end

  # A set of Docker images that are related by platform and are managed by
  # CodeBuild.
  class EnvironmentPlatform
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The platform's name.
    member platform : (AWS::CodeBuild::PlatformType | ::String), "platform", converter: AWS::CodeBuild::Converters::PlatformType

    # The list of programming languages that are available for the specified
    # platform.
    member languages : ::Array(AWS::CodeBuild::EnvironmentLanguage), "languages"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::EnvironmentType, EnvironmentType,
    {WindowsContainer, "WINDOWS_CONTAINER", ""},
    {LinuxContainer, "LINUX_CONTAINER", ""},
    {LinuxGpuContainer, "LINUX_GPU_CONTAINER", ""},
    {ArmContainer, "ARM_CONTAINER", ""},
    {WindowsServer2019Container, "WINDOWS_SERVER_2019_CONTAINER", ""},
    {WindowsServer2022Container, "WINDOWS_SERVER_2022_CONTAINER", ""},
    {LinuxLambdaContainer, "LINUX_LAMBDA_CONTAINER", ""},
    {ArmLambdaContainer, "ARM_LAMBDA_CONTAINER", ""},
    {LinuxEc2, "LINUX_EC2", ""},
    {ArmEc2, "ARM_EC2", ""},
    {WindowsEc2, "WINDOWS_EC2", ""},
    {MacArm, "MAC_ARM", ""},
    {ArmLambdaMicrovm, "ARM_LAMBDA_MICROVM", ""},
  )

  # Information about an environment variable for a build project or a
  # build.
  class EnvironmentVariable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name or key of the environment variable.
    member name : ::String, "name", required: true

    # **Required.**
    # The value of the environment variable.
    #
    # **Important:**
    #
    # We strongly discourage the use of `PLAINTEXT` environment variables to
    # store sensitive values, especially Amazon Web Services secret key IDs.
    # `PLAINTEXT` environment variables can be displayed in plain text using
    # the CodeBuild console and the CLI. For sensitive values, we recommend
    # you use an environment variable of type `PARAMETER_STORE` or
    # `SECRETS_MANAGER`.
    member value : ::String, "value", required: true

    # The type of environment variable. Valid values include:
    #
    # - `PARAMETER_STORE`: An environment variable stored in Systems Manager
    #   Parameter Store. For environment variables of this type, specify the
    #   name of the parameter as the `value` of the EnvironmentVariable. The
    #   parameter value will be substituted for the name at runtime. You can
    #   also define Parameter Store environment variables in the buildspec.
    #   To learn how to do so, see
    #   [env/parameter-store](https://docs.aws.amazon.com/codebuild/latest/userguide/build-spec-ref.html#build-spec.env.parameter-store)
    #   in the *CodeBuild User Guide*.
    # - `PLAINTEXT`: An environment variable in plain text format. This is
    #   the default value.
    # - `SECRETS_MANAGER`: An environment variable stored in Secrets
    #   Manager. For environment variables of this type, specify the name of
    #   the secret as the `value` of the EnvironmentVariable. The secret
    #   value will be substituted for the name at runtime. You can also
    #   define Secrets Manager environment variables in the buildspec. To
    #   learn how to do so, see
    #   [env/secrets-manager](https://docs.aws.amazon.com/codebuild/latest/userguide/build-spec-ref.html#build-spec.env.secrets-manager)
    #   in the *CodeBuild User Guide*.
    member type_ : (AWS::CodeBuild::EnvironmentVariableType | ::String), "type", converter: AWS::CodeBuild::Converters::EnvironmentVariableType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::EnvironmentVariableType, EnvironmentVariableType,
    {Plaintext, "PLAINTEXT", ""},
    {ParameterStore, "PARAMETER_STORE", ""},
    {SecretsManager, "SECRETS_MANAGER", ""},
  )

  # Contains information about an exported environment variable.
  #
  # Exported environment variables are used in conjunction with CodePipeline
  # to export environment variables from the current build stage to
  # subsequent stages in the pipeline. For more information, see [Working
  # with
  # variables](https://docs.aws.amazon.com/codepipeline/latest/userguide/actions-variables.html)
  # in the *CodePipeline User Guide*.
  #
  # **Note:**
  #
  # During a build, the value of a variable is available starting with the
  # `install` phase. It can be updated between the start of the `install`
  # phase and the end of the `post_build` phase. After the `post_build`
  # phase ends, the value of exported variables cannot change.
  class ExportedEnvironmentVariable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the exported environment variable.
    member name : ::String, "name"

    # The value assigned to the exported environment variable.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::FileSystemType, FileSystemType,
    {Efs, "EFS", ""},
  )

  # A set of dedicated instances for your build environment.
  class Fleet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the compute fleet.
    member arn : ::String, "arn"

    # The name of the compute fleet.
    member name : ::String, "name"

    # The ID of the compute fleet.
    member id : ::String, "id"

    # The time at which the compute fleet was created.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the compute fleet was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::EpochSecondsConverter

    # The status of the compute fleet.
    member status : AWS::CodeBuild::FleetStatus, "status"

    # The initial number of machines allocated to the compute ﬂeet, which
    # deﬁnes the number of builds that can run in parallel.
    member base_capacity : ::Int32, "baseCapacity"

    # The environment type of the compute fleet.
    #
    # - The environment type `ARM_CONTAINER` is available only in regions US
    #   East (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland),
    #   Asia Pacific (Mumbai), Asia Pacific (Tokyo), Asia Pacific
    #   (Singapore), Asia Pacific (Sydney), EU (Frankfurt), and South
    #   America (São Paulo).
    # - The environment type `ARM_EC2` is available only in regions US East
    #   (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland), EU
    #   (Frankfurt), Asia Pacific (Tokyo), Asia Pacific (Singapore), Asia
    #   Pacific (Sydney), South America (São Paulo), and Asia Pacific
    #   (Mumbai).
    # - The environment type `LINUX_CONTAINER` is available only in regions
    #   US East (N. Virginia), US East (Ohio), US West (Oregon), EU
    #   (Ireland), EU (Frankfurt), Asia Pacific (Tokyo), Asia Pacific
    #   (Singapore), Asia Pacific (Sydney), South America (São Paulo), and
    #   Asia Pacific (Mumbai).
    # - The environment type `LINUX_EC2` is available only in regions US
    #   East (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland),
    #   EU (Frankfurt), Asia Pacific (Tokyo), Asia Pacific (Singapore), Asia
    #   Pacific (Sydney), South America (São Paulo), and Asia Pacific
    #   (Mumbai).
    # - The environment type `LINUX_GPU_CONTAINER` is available only in
    #   regions US East (N. Virginia), US East (Ohio), US West (Oregon), EU
    #   (Ireland), EU (Frankfurt), Asia Pacific (Tokyo), and Asia Pacific
    #   (Sydney).
    # - The environment type `MAC_ARM` is available for Medium fleets only
    #   in regions US East (N. Virginia), US East (Ohio), US West (Oregon),
    #   Asia Pacific (Sydney), and EU (Frankfurt)
    # - The environment type `MAC_ARM` is available for Large fleets only in
    #   regions US East (N. Virginia), US East (Ohio), US West (Oregon), and
    #   Asia Pacific (Sydney).
    # - The environment type `WINDOWS_EC2` is available only in regions US
    #   East (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland),
    #   EU (Frankfurt), Asia Pacific (Tokyo), Asia Pacific (Singapore), Asia
    #   Pacific (Sydney), South America (São Paulo), and Asia Pacific
    #   (Mumbai).
    # - The environment type `WINDOWS_SERVER_2019_CONTAINER` is available
    #   only in regions US East (N. Virginia), US East (Ohio), US West
    #   (Oregon), Asia Pacific (Sydney), Asia Pacific (Tokyo), Asia Pacific
    #   (Mumbai) and EU (Ireland).
    # - The environment type `WINDOWS_SERVER_2022_CONTAINER` is available
    #   only in regions US East (N. Virginia), US East (Ohio), US West
    #   (Oregon), EU (Ireland), EU (Frankfurt), Asia Pacific (Sydney), Asia
    #   Pacific (Singapore), Asia Pacific (Tokyo), South America (São
    #   Paulo) and Asia Pacific (Mumbai).
    #
    # For more information, see [Build environment compute
    # types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html)
    # in the *CodeBuild user guide*.
    member environment_type : (AWS::CodeBuild::EnvironmentType | ::String), "environmentType", converter: AWS::CodeBuild::Converters::EnvironmentType

    # Information about the compute resources the compute fleet uses.
    # Available values include:
    #
    # - `ATTRIBUTE_BASED_COMPUTE`: Specify the amount of vCPUs, memory, disk
    #   space, and the type of machine. If you use
    #   `ATTRIBUTE_BASED_COMPUTE`, you must define your attributes by using
    #   `computeConfiguration`. CodeBuild will select the cheapest instance
    #   that satisfies your specified attributes. For more information, see
    #   [Reserved capacity environment
    #   types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment-reserved-capacity.types)
    #   in the *CodeBuild User Guide*.
    # - `CUSTOM_INSTANCE_TYPE`: Specify the instance type for your compute
    #   fleet. For a list of supported instance types, see [Supported
    #   instance
    #   families](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment-reserved-capacity.instance-types)
    #   in the *CodeBuild User Guide*.
    # - `BUILD_GENERAL1_SMALL`: Use up to 4 GiB memory and 2 vCPUs for
    #   builds.
    # - `BUILD_GENERAL1_MEDIUM`: Use up to 8 GiB memory and 4 vCPUs for
    #   builds.
    # - `BUILD_GENERAL1_LARGE`: Use up to 16 GiB memory and 8 vCPUs for
    #   builds, depending on your environment type.
    # - `BUILD_GENERAL1_XLARGE`: Use up to 72 GiB memory and 36 vCPUs for
    #   builds, depending on your environment type.
    # - `BUILD_GENERAL1_2XLARGE`: Use up to 144 GiB memory, 72 vCPUs, and
    #   824 GB of SSD storage for builds. This compute type supports Docker
    #   images up to 100 GB uncompressed.
    # - `BUILD_LAMBDA_1GB`: Use up to 1 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_2GB`: Use up to 2 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_4GB`: Use up to 4 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_8GB`: Use up to 8 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_10GB`: Use up to 10 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    #
    # If you use `BUILD_GENERAL1_SMALL`:
    #
    # - For environment type `LINUX_CONTAINER`, you can use up to 4 GiB
    #   memory and 2 vCPUs for builds.
    # - For environment type `LINUX_GPU_CONTAINER`, you can use up to 16 GiB
    #   memory, 4 vCPUs, and 1 NVIDIA A10G Tensor Core GPU for builds.
    # - For environment type `ARM_CONTAINER`, you can use up to 4 GiB memory
    #   and 2 vCPUs on ARM-based processors for builds.
    #
    # If you use `BUILD_GENERAL1_LARGE`:
    #
    # - For environment type `LINUX_CONTAINER`, you can use up to 16 GiB
    #   memory and 8 vCPUs for builds.
    # - For environment type `LINUX_GPU_CONTAINER`, you can use up to 255
    #   GiB memory, 32 vCPUs, and 4 NVIDIA Tesla V100 GPUs for builds.
    # - For environment type `ARM_CONTAINER`, you can use up to 16 GiB
    #   memory and 8 vCPUs on ARM-based processors for builds.
    #
    # For more information, see [On-demand environment
    # types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment.types)
    # in the *CodeBuild User Guide.*
    member compute_type : (AWS::CodeBuild::ComputeType | ::String), "computeType", converter: AWS::CodeBuild::Converters::ComputeType

    # The compute configuration of the compute fleet. This is only required
    # if `computeType` is set to `ATTRIBUTE_BASED_COMPUTE` or
    # `CUSTOM_INSTANCE_TYPE`.
    member compute_configuration : AWS::CodeBuild::ComputeConfiguration, "computeConfiguration"

    # The scaling configuration of the compute fleet.
    member scaling_configuration : AWS::CodeBuild::ScalingConfigurationOutput, "scalingConfiguration"

    # The compute fleet overflow behavior.
    #
    # - For overflow behavior `QUEUE`, your overflow builds need to wait on
    #   the existing fleet instance to become available.
    # - For overflow behavior `ON_DEMAND`, your overflow builds run on
    #   CodeBuild on-demand. If you choose to set your overflow behavior to
    #   on-demand while creating a VPC-connected fleet, make sure that you
    #   add the required VPC permissions to your project service role. For
    #   more information, see [Example policy statement to allow CodeBuild
    #   access to Amazon Web Services services required to create a VPC
    #   network
    #   interface](https://docs.aws.amazon.com/codebuild/latest/userguide/auth-and-access-control-iam-identity-based-access-control.html#customer-managed-policies-example-create-vpc-network-interface).
    member overflow_behavior : (AWS::CodeBuild::FleetOverflowBehavior | ::String), "overflowBehavior", converter: AWS::CodeBuild::Converters::FleetOverflowBehavior

    member vpc_config : AWS::CodeBuild::VpcConfig, "vpcConfig"

    # The proxy configuration of the compute fleet.
    member proxy_configuration : AWS::CodeBuild::ProxyConfiguration, "proxyConfiguration"

    # The Amazon Machine Image (AMI) of the compute fleet.
    member image_id : ::String, "imageId"

    # The service role associated with the compute fleet. For more
    # information, see [Allow a user to add a permission policy for a fleet
    # service
    # role](https://docs.aws.amazon.com/codebuild/latest/userguide/auth-and-access-control-iam-identity-based-access-control.html#customer-managed-policies-example-permission-policy-fleet-service-role.html)
    # in the *CodeBuild User Guide*.
    member fleet_service_role : ::String, "fleetServiceRole"

    # A list of tag key and value pairs associated with this compute fleet.
    #
    # These tags are available for use by Amazon Web Services services that
    # support CodeBuild build project tags.
    member tags : ::Array(AWS::CodeBuild::Tag), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::FleetContextCode, FleetContextCode,
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {ActionRequired, "ACTION_REQUIRED", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
    {InsufficientCapacity, "INSUFFICIENT_CAPACITY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::FleetOverflowBehavior, FleetOverflowBehavior,
    {Queue, "QUEUE", ""},
    {OnDemand, "ON_DEMAND", ""},
  )

  # Information about the proxy rule for your reserved capacity instances.
  class FleetProxyRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of proxy rule.
    member type_ : (AWS::CodeBuild::FleetProxyRuleType | ::String), "type", converter: AWS::CodeBuild::Converters::FleetProxyRuleType, required: true

    # **Required.**
    # The behavior of the proxy rule.
    member effect : (AWS::CodeBuild::FleetProxyRuleEffectType | ::String), "effect", converter: AWS::CodeBuild::Converters::FleetProxyRuleEffectType, required: true

    # **Required.**
    # The destination of the proxy rule.
    member entities : ::Array(::String), "entities", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::FleetProxyRuleBehavior, FleetProxyRuleBehavior,
    {AllowAll, "ALLOW_ALL", ""},
    {DenyAll, "DENY_ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::FleetProxyRuleEffectType, FleetProxyRuleEffectType,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::FleetProxyRuleType, FleetProxyRuleType,
    {Domain, "DOMAIN", ""},
    {Ip, "IP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::FleetScalingMetricType, FleetScalingMetricType,
    {FleetUtilizationRate, "FLEET_UTILIZATION_RATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::FleetScalingType, FleetScalingType,
    {TargetTrackingScaling, "TARGET_TRACKING_SCALING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::FleetSortByType, FleetSortByType,
    {Name, "NAME", ""},
    {CreatedTime, "CREATED_TIME", ""},
    {LastModifiedTime, "LAST_MODIFIED_TIME", ""},
  )

  # The status of the compute fleet.
  class FleetStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status code of the compute fleet. Valid values include:
    #
    # - `CREATING`: The compute fleet is being created.
    # - `UPDATING`: The compute fleet is being updated.
    # - `ROTATING`: The compute fleet is being rotated.
    # - `PENDING_DELETION`: The compute fleet is pending deletion.
    # - `DELETING`: The compute fleet is being deleted.
    # - `CREATE_FAILED`: The compute fleet has failed to create.
    # - `UPDATE_ROLLBACK_FAILED`: The compute fleet has failed to update and
    #   could not rollback to previous state.
    # - `ACTIVE`: The compute fleet has succeeded and is active.
    member status_code : (AWS::CodeBuild::FleetStatusCode | ::String), "statusCode", converter: AWS::CodeBuild::Converters::FleetStatusCode

    # Additional information about a compute fleet. Valid values include:
    #
    # - `CREATE_FAILED`: The compute fleet has failed to create.
    # - `UPDATE_FAILED`: The compute fleet has failed to update.
    member context : (AWS::CodeBuild::FleetContextCode | ::String), "context", converter: AWS::CodeBuild::Converters::FleetContextCode

    # A message associated with the status of a compute fleet.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::FleetStatusCode, FleetStatusCode,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Rotating, "ROTATING", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
    {Deleting, "DELETING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateRollbackFailed, "UPDATE_ROLLBACK_FAILED", ""},
    {Active, "ACTIVE", ""},
  )

  class GetReportGroupTrendRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the report group that contains the reports to analyze.
    member report_group_arn : ::String, "reportGroupArn", required: true

    # The number of reports to analyze. This operation always retrieves the
    # most recent reports.
    #
    # If this parameter is omitted, the most recent 100 reports are
    # analyzed.
    member num_of_reports : ::Int32, "numOfReports"

    # **Required.**
    # The test report value to accumulate. This must be one of the following
    # values:
    #
    # Test reports:
    #
    # DURATION
    #
    # Accumulate the test run times for the specified reports.
    #
    # PASS_RATE
    #
    # Accumulate the percentage of tests that passed for the specified test
    # reports.
    #
    # TOTAL
    #
    # Accumulate the total number of tests for the specified test reports.
    #
    # Code coverage reports:
    #
    # BRANCH_COVERAGE
    #
    # Accumulate the branch coverage percentages for the specified test
    # reports.
    #
    # BRANCHES_COVERED
    #
    # Accumulate the branches covered values for the specified test reports.
    #
    # BRANCHES_MISSED
    #
    # Accumulate the branches missed values for the specified test reports.
    #
    # LINE_COVERAGE
    #
    # Accumulate the line coverage percentages for the specified test
    # reports.
    #
    # LINES_COVERED
    #
    # Accumulate the lines covered values for the specified test reports.
    #
    # LINES_MISSED
    #
    # Accumulate the lines not covered values for the specified test
    # reports.
    member trend_field : (AWS::CodeBuild::ReportGroupTrendFieldType | ::String), "trendField", converter: AWS::CodeBuild::Converters::ReportGroupTrendFieldType, required: true

    define_shape_methods
  end

  class GetReportGroupTrendResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Contains the accumulated trend data.
    member stats : AWS::CodeBuild::ReportGroupTrendStats, "stats"

    # An array that contains the raw data for each report.
    member raw_data : ::Array(AWS::CodeBuild::ReportWithRawData), "rawData"

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource that is associated with the resource policy.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The resource policy for the resource identified by the input ARN
    # parameter.
    member policy : ::String, "policy"

    define_shape_methods
  end

  # Information about the Git submodules configuration for an CodeBuild
  # build project.
  class GitSubmodulesConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Set to true to fetch Git submodules for your CodeBuild build project.
    member fetch_submodules : ::Bool, "fetchSubmodules", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::HostKernel, HostKernel,
    {LinuxKernel4, "LINUX_KERNEL_4", ""},
    {LinuxKernel6, "LINUX_KERNEL_6", ""},
    {LinuxKernelLatest, "LINUX_KERNEL_LATEST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ImagePullCredentialsType, ImagePullCredentialsType,
    {Codebuild, "CODEBUILD", ""},
    {ServiceRole, "SERVICE_ROLE", ""},
  )

  class ImportSourceCredentialsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Bitbucket username when the `authType` is BASIC_AUTH. This
    # parameter is not valid for other types of source providers or
    # connections.
    member username : ::String, "username"

    # **Required.**
    # For GitHub or GitHub Enterprise, this is the personal access token.
    # For Bitbucket, this is either the access token or the app password.
    # For the `authType` CODECONNECTIONS, this is the `connectionArn`. For
    # the `authType` SECRETS_MANAGER, this is the `secretArn`.
    member token : ::String, "token", required: true

    # **Required.**
    # The source provider used for this project.
    member server_type : (AWS::CodeBuild::ServerType | ::String), "serverType", converter: AWS::CodeBuild::Converters::ServerType, required: true

    # **Required.**
    # The type of authentication used to connect to a GitHub, GitHub
    # Enterprise, GitLab, GitLab Self Managed, or Bitbucket repository. An
    # OAUTH connection is not supported by the API and must be created using
    # the CodeBuild console.
    member auth_type : (AWS::CodeBuild::AuthType | ::String), "authType", converter: AWS::CodeBuild::Converters::AuthType, required: true

    # Set to `false` to prevent overwriting the repository source
    # credentials. Set to `true` to overwrite the repository source
    # credentials. The default value is `true`.
    member should_overwrite : ::Bool, "shouldOverwrite"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", token="
      io << "[REDACTED]"
      io << ", server_type="
      @server_type.inspect(io)
      io << ", auth_type="
      @auth_type.inspect(io)
      io << ", should_overwrite="
      @should_overwrite.inspect(io)
      io << ">"
    end
  end

  class ImportSourceCredentialsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the token.
    member arn : ::String, "arn"

    define_shape_methods
  end

  struct InvalidInputExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The input value that was provided is not valid.
  class InvalidInputException < ServiceError
    cbor_error InvalidInputExceptionPayload, message: message
  end

  class InvalidateProjectCacheRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the CodeBuild build project that the cache is reset for.
    member project_name : ::String, "projectName", required: true

    define_shape_methods
  end

  class InvalidateProjectCacheResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::LanguageType, LanguageType,
    {Java, "JAVA", ""},
    {Python, "PYTHON", ""},
    {NodeJs, "NODE_JS", ""},
    {Ruby, "RUBY", ""},
    {Golang, "GOLANG", ""},
    {Docker, "DOCKER", ""},
    {Android, "ANDROID", ""},
    {Dotnet, "DOTNET", ""},
    {Base, "BASE", ""},
    {Php, "PHP", ""},
  )

  class ListBuildBatchesForProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the project.
    member project_name : ::String, "projectName"

    # A `BuildBatchFilter` object that specifies the filters for the search.
    member filter : AWS::CodeBuild::BuildBatchFilter, "filter"

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # Specifies the sort order of the returned items. Valid values include:
    #
    # - `ASCENDING`: List the batch build identifiers in ascending order by
    #   identifier.
    # - `DESCENDING`: List the batch build identifiers in descending order
    #   by identifier.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # The `nextToken` value returned from a previous call to
    # `ListBuildBatchesForProject`. This specifies the next item to return.
    # To return the beginning of the list, exclude this parameter.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBuildBatchesForProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of strings that contains the batch build identifiers.
    member ids : ::Array(::String), "ids"

    # If there are more items to return, this contains a token that is
    # passed to a subsequent call to `ListBuildBatchesForProject` to
    # retrieve the next set of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBuildBatchesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A `BuildBatchFilter` object that specifies the filters for the search.
    member filter : AWS::CodeBuild::BuildBatchFilter, "filter"

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # Specifies the sort order of the returned items. Valid values include:
    #
    # - `ASCENDING`: List the batch build identifiers in ascending order by
    #   identifier.
    # - `DESCENDING`: List the batch build identifiers in descending order
    #   by identifier.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # The `nextToken` value returned from a previous call to
    # `ListBuildBatches`. This specifies the next item to return. To return
    # the beginning of the list, exclude this parameter.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBuildBatchesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of strings that contains the batch build identifiers.
    member ids : ::Array(::String), "ids"

    # If there are more items to return, this contains a token that is
    # passed to a subsequent call to `ListBuildBatches` to retrieve the next
    # set of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBuildsForProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the CodeBuild project.
    member project_name : ::String, "projectName", required: true

    # The order to sort the results in. The results are sorted by build
    # number, not the build identifier. If this is not specified, the
    # results are sorted in descending order.
    #
    # Valid values include:
    #
    # - `ASCENDING`: List the build identifiers in ascending order, by build
    #   number.
    # - `DESCENDING`: List the build identifiers in descending order, by
    #   build number.
    #
    # If the project has more than 100 builds, setting the sort order will
    # result in an error.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # During a previous call, if there are more than 100 items in the list,
    # only the first 100 items are returned, along with a unique string
    # called a *nextToken*. To get the next batch of items in the list, call
    # this operation again, adding the next token to the call. To get all of
    # the items in the list, keep calling this operation with each
    # subsequent next token that is returned, until no more next tokens are
    # returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBuildsForProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of build identifiers for the specified build project, with each
    # build ID representing a single build.
    member ids : ::Array(::String), "ids"

    # If there are more than 100 items in the list, only the first 100 items
    # are returned, along with a unique string called a *nextToken*. To get
    # the next batch of items in the list, call this operation again, adding
    # the next token to the call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBuildsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The order to list build IDs. Valid values include:
    #
    # - `ASCENDING`: List the build IDs in ascending order by build ID.
    # - `DESCENDING`: List the build IDs in descending order by build ID.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # During a previous call, if there are more than 100 items in the list,
    # only the first 100 items are returned, along with a unique string
    # called a *nextToken*. To get the next batch of items in the list, call
    # this operation again, adding the next token to the call. To get all of
    # the items in the list, keep calling this operation with each
    # subsequent next token that is returned, until no more next tokens are
    # returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBuildsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of build IDs, with each build ID representing a single build.
    member ids : ::Array(::String), "ids"

    # If there are more than 100 items in the list, only the first 100 items
    # are returned, along with a unique string called a *nextToken*. To get
    # the next batch of items in the list, call this operation again, adding
    # the next token to the call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCommandExecutionsForSandboxRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A `sandboxId` or `sandboxArn`.
    member sandbox_id : ::String, "sandboxId", required: true

    # The maximum number of sandbox records to be retrieved.
    member max_results : ::Int32, "maxResults"

    # The order in which sandbox records should be retrieved.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # The next token, if any, to get paginated results. You will get this
    # value from previous execution of list sandboxes.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sandbox_id="
      @sandbox_id.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", sort_order="
      @sort_order.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListCommandExecutionsForSandboxResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the requested command executions.
    member command_executions : ::Array(AWS::CodeBuild::CommandExecution), "commandExecutions"

    # Information about the next token to get paginated results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " command_executions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListCuratedEnvironmentImagesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ListCuratedEnvironmentImagesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about supported platforms for Docker images that are
    # managed by CodeBuild.
    member platforms : ::Array(AWS::CodeBuild::EnvironmentPlatform), "platforms"

    define_shape_methods
  end

  class ListFleetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # During a previous call, if there are more than 100 items in the list,
    # only the first 100 items are returned, along with a unique string
    # called a *nextToken*. To get the next batch of items in the list, call
    # this operation again, adding the next token to the call. To get all of
    # the items in the list, keep calling this operation with each
    # subsequent next token that is returned, until no more next tokens are
    # returned.
    member next_token : ::String, "nextToken"

    # The maximum number of paginated compute fleets returned per response.
    # Use `nextToken` to iterate pages in the list of returned compute
    # fleets.
    member max_results : ::Int32, "maxResults"

    # The order in which to list compute fleets. Valid values include:
    #
    # - `ASCENDING`: List in ascending order.
    # - `DESCENDING`: List in descending order.
    #
    # Use `sortBy` to specify the criterion to be used to list compute fleet
    # names.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # The criterion to be used to list compute fleet names. Valid values
    # include:
    #
    # - `CREATED_TIME`: List based on when each compute fleet was created.
    # - `LAST_MODIFIED_TIME`: List based on when information about each
    #   compute fleet was last changed.
    # - `NAME`: List based on each compute fleet's name.
    #
    # Use `sortOrder` to specify in what order to list the compute fleet
    # names based on the preceding criteria.
    member sort_by : (AWS::CodeBuild::FleetSortByType | ::String), "sortBy", converter: AWS::CodeBuild::Converters::FleetSortByType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", sort_order="
      @sort_order.inspect(io)
      io << ", sort_by="
      @sort_by.inspect(io)
      io << ">"
    end
  end

  class ListFleetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If there are more than 100 items in the list, only the first 100 items
    # are returned, along with a unique string called a *nextToken*. To get
    # the next batch of items in the list, call this operation again, adding
    # the next token to the call.
    member next_token : ::String, "nextToken"

    # The list of compute fleet names.
    member fleets : ::Array(::String), "fleets"

    define_shape_methods
  end

  class ListProjectsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The criterion to be used to list build project names. Valid values
    # include:
    #
    # - `CREATED_TIME`: List based on when each build project was created.
    # - `LAST_MODIFIED_TIME`: List based on when information about each
    #   build project was last changed.
    # - `NAME`: List based on each build project's name.
    #
    # Use `sortOrder` to specify in what order to list the build project
    # names based on the preceding criteria.
    member sort_by : (AWS::CodeBuild::ProjectSortByType | ::String), "sortBy", converter: AWS::CodeBuild::Converters::ProjectSortByType

    # The order in which to list build projects. Valid values include:
    #
    # - `ASCENDING`: List in ascending order.
    # - `DESCENDING`: List in descending order.
    #
    # Use `sortBy` to specify the criterion to be used to list build project
    # names.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # During a previous call, if there are more than 100 items in the list,
    # only the first 100 items are returned, along with a unique string
    # called a *nextToken*. To get the next batch of items in the list, call
    # this operation again, adding the next token to the call. To get all of
    # the items in the list, keep calling this operation with each
    # subsequent next token that is returned, until no more next tokens are
    # returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProjectsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If there are more than 100 items in the list, only the first 100 items
    # are returned, along with a unique string called a *nextToken*. To get
    # the next batch of items in the list, call this operation again, adding
    # the next token to the call.
    member next_token : ::String, "nextToken"

    # The list of build project names, with each build project name
    # representing a single build project.
    member projects : ::Array(::String), "projects"

    define_shape_methods
  end

  class ListReportGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Used to specify the order to sort the list of returned report groups.
    # Valid values are `ASCENDING` and `DESCENDING`.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # The criterion to be used to list build report groups. Valid values
    # include:
    #
    # - `CREATED_TIME`: List based on when each report group was created.
    # - `LAST_MODIFIED_TIME`: List based on when each report group was last
    #   changed.
    # - `NAME`: List based on each report group's name.
    member sort_by : (AWS::CodeBuild::ReportGroupSortByType | ::String), "sortBy", converter: AWS::CodeBuild::Converters::ReportGroupSortByType

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    # The maximum number of paginated report groups returned per response.
    # Use `nextToken` to iterate pages in the list of returned `ReportGroup`
    # objects. The default value is 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListReportGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    # The list of ARNs for the report groups in the current Amazon Web
    # Services account.
    member report_groups : ::Array(::String), "reportGroups"

    define_shape_methods
  end

  class ListReportsForReportGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the report group for which you want to return report ARNs.
    member report_group_arn : ::String, "reportGroupArn", required: true

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    # Use to specify whether the results are returned in ascending or
    # descending order.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # The maximum number of paginated reports in this report group returned
    # per response. Use `nextToken` to iterate pages in the list of returned
    # `Report` objects. The default value is 100.
    member max_results : ::Int32, "maxResults"

    # A `ReportFilter` object used to filter the returned reports.
    member filter : AWS::CodeBuild::ReportFilter, "filter"

    define_shape_methods
  end

  class ListReportsForReportGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    # The list of report ARNs.
    member reports : ::Array(::String), "reports"

    define_shape_methods
  end

  class ListReportsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the sort order for the list of returned reports. Valid
    # values are:
    #
    # - `ASCENDING`: return reports in chronological order based on their
    #   creation date.
    # - `DESCENDING`: return reports in the reverse chronological order
    #   based on their creation date.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    # The maximum number of paginated reports returned per response. Use
    # `nextToken` to iterate pages in the list of returned `Report` objects.
    # The default value is 100.
    member max_results : ::Int32, "maxResults"

    # A `ReportFilter` object used to filter the returned reports.
    member filter : AWS::CodeBuild::ReportFilter, "filter"

    define_shape_methods
  end

  class ListReportsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    # The list of returned ARNs for the reports in the current Amazon Web
    # Services account.
    member reports : ::Array(::String), "reports"

    define_shape_methods
  end

  class ListSandboxesForProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The CodeBuild project name.
    member project_name : ::String, "projectName", required: true

    # The maximum number of sandbox records to be retrieved.
    member max_results : ::Int32, "maxResults"

    # The order in which sandbox records should be retrieved.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # The next token, if any, to get paginated results. You will get this
    # value from previous execution of list sandboxes.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " project_name="
      @project_name.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", sort_order="
      @sort_order.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListSandboxesForProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the requested sandbox IDs.
    member ids : ::Array(::String), "ids"

    # Information about the next token to get paginated results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSandboxesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of sandbox records to be retrieved.
    member max_results : ::Int32, "maxResults"

    # The order in which sandbox records should be retrieved.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # The next token, if any, to get paginated results. You will get this
    # value from previous execution of list sandboxes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSandboxesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the requested sandbox IDs.
    member ids : ::Array(::String), "ids"

    # Information about the next token to get paginated results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSharedProjectsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The criterion to be used to list build projects shared with the
    # current Amazon Web Services account or user. Valid values include:
    #
    # - `ARN`: List based on the ARN.
    # - `MODIFIED_TIME`: List based on when information about the shared
    #   project was last changed.
    member sort_by : (AWS::CodeBuild::SharedResourceSortByType | ::String), "sortBy", converter: AWS::CodeBuild::Converters::SharedResourceSortByType

    # The order in which to list shared build projects. Valid values
    # include:
    #
    # - `ASCENDING`: List in ascending order.
    # - `DESCENDING`: List in descending order.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # The maximum number of paginated shared build projects returned per
    # response. Use `nextToken` to iterate pages in the list of returned
    # `Project` objects. The default value is 100.
    member max_results : ::Int32, "maxResults"

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSharedProjectsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    # The list of ARNs for the build projects shared with the current Amazon
    # Web Services account or user.
    member projects : ::Array(::String), "projects"

    define_shape_methods
  end

  class ListSharedReportGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The order in which to list shared report groups. Valid values include:
    #
    # - `ASCENDING`: List in ascending order.
    # - `DESCENDING`: List in descending order.
    member sort_order : (AWS::CodeBuild::SortOrderType | ::String), "sortOrder", converter: AWS::CodeBuild::Converters::SortOrderType

    # The criterion to be used to list report groups shared with the current
    # Amazon Web Services account or user. Valid values include:
    #
    # - `ARN`: List based on the ARN.
    # - `MODIFIED_TIME`: List based on when information about the shared
    #   report group was last changed.
    member sort_by : (AWS::CodeBuild::SharedResourceSortByType | ::String), "sortBy", converter: AWS::CodeBuild::Converters::SharedResourceSortByType

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    # The maximum number of paginated shared report groups per response. Use
    # `nextToken` to iterate pages in the list of returned `ReportGroup`
    # objects. The default value is 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSharedReportGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # During a previous call, the maximum number of items that can be
    # returned is the value specified in `maxResults`. If there more items
    # in the list, then a unique string called a *nextToken* is returned. To
    # get the next batch of items in the list, call this operation again,
    # adding the next token to the call. To get all of the items in the
    # list, keep calling this operation with each subsequent next token that
    # is returned, until no more next tokens are returned.
    member next_token : ::String, "nextToken"

    # The list of ARNs for the report groups shared with the current Amazon
    # Web Services account or user.
    member report_groups : ::Array(::String), "reportGroups"

    define_shape_methods
  end

  class ListSourceCredentialsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ListSourceCredentialsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of `SourceCredentialsInfo` objects. Each
    # `SourceCredentialsInfo` object includes the authentication type, token
    # ARN, and type of source provider for one set of credentials.
    member source_credentials_infos : ::Array(AWS::CodeBuild::SourceCredentialsInfo), "sourceCredentialsInfos"

    define_shape_methods
  end

  # Information about logs for a build project. These can be logs in
  # CloudWatch Logs, built in a specified S3 bucket, or both.
  class LogsConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about CloudWatch Logs for a build project. CloudWatch Logs
    # are enabled by default.
    member cloud_watch_logs : AWS::CodeBuild::CloudWatchLogsConfig, "cloudWatchLogs"

    # Information about logs built to an S3 bucket for a build project. S3
    # logs are not enabled by default.
    member s3_logs : AWS::CodeBuild::S3LogsConfig, "s3Logs"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::LogsConfigStatusType, LogsConfigStatusType,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Information about build logs in CloudWatch Logs.
  class LogsLocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the CloudWatch Logs group for the build logs.
    member group_name : ::String, "groupName"

    # The name of the CloudWatch Logs stream for the build logs.
    member stream_name : ::String, "streamName"

    # The URL to an individual build log in CloudWatch Logs. The log stream
    # is created during the PROVISIONING phase of a build and the `deeplink`
    # will not be valid until it is created.
    member deep_link : ::String, "deepLink"

    # The URL to a build log in an S3 bucket.
    member s3_deep_link : ::String, "s3DeepLink"

    # The ARN of the CloudWatch Logs stream for a build execution. Its
    # format is
    # `arn:${Partition}:logs:${Region}:${Account}:log-group:${LogGroupName}:log-stream:${LogStreamName}`.
    # The CloudWatch Logs stream is created during the PROVISIONING phase of
    # a build and the ARN will not be valid until it is created. For more
    # information, see [Resources Defined by CloudWatch
    # Logs](https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazoncloudwatchlogs.html#amazoncloudwatchlogs-resources-for-iam-policies).
    member cloud_watch_logs_arn : ::String, "cloudWatchLogsArn"

    # The ARN of S3 logs for a build project. Its format is
    # `arn:${Partition}:s3:::${BucketName}/${ObjectName}`. For more
    # information, see [Resources Defined by Amazon
    # S3](https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazons3.html#amazons3-resources-for-iam-policies).
    member s3_logs_arn : ::String, "s3LogsArn"

    # Information about CloudWatch Logs for a build project.
    member cloud_watch_logs : AWS::CodeBuild::CloudWatchLogsConfig, "cloudWatchLogs"

    # Information about S3 logs for a build project.
    member s3_logs : AWS::CodeBuild::S3LogsConfig, "s3Logs"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::MachineType, MachineType,
    {General, "GENERAL", ""},
    {Nvme, "NVME", ""},
  )

  # Describes a network interface.
  class NetworkInterface
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the subnet.
    member subnet_id : ::String, "subnetId"

    # The ID of the network interface.
    member network_interface_id : ::String, "networkInterfaceId"

    define_shape_methods
  end

  struct OAuthProviderExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # There was a problem with the underlying OAuth provider.
  class OAuthProviderException < ServiceError
    cbor_error OAuthProviderExceptionPayload, message: message
  end

  # Additional information about a build phase that has an error. You can
  # use this information for troubleshooting.
  class PhaseContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status code for the context of the build phase.
    member status_code : ::String, "statusCode"

    # An explanation of the build phase's context. This might include a
    # command ID and an exit code.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::PlatformType, PlatformType,
    {Debian, "DEBIAN", ""},
    {AmazonLinux, "AMAZON_LINUX", ""},
    {Ubuntu, "UBUNTU", ""},
    {WindowsServer, "WINDOWS_SERVER", ""},
    {ArmLambdaMicrovm, "ARM_LAMBDA_MICROVM", ""},
  )

  # Information about a build project.
  class Project
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the build project.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the build project.
    member arn : ::String, "arn"

    # A description that makes the build project easy to identify.
    member description : ::String, "description"

    # Information about the build input source code for this build project.
    member source : AWS::CodeBuild::ProjectSource, "source"

    # An array of `ProjectSource` objects.
    member secondary_sources : ::Array(AWS::CodeBuild::ProjectSource), "secondarySources"

    # A version of the build input to be built for this project. If not
    # specified, the latest version is used. If specified, it must be one
    # of:
    #
    # - For CodeCommit: the commit ID, branch, or Git tag to use.
    # - For GitHub: the commit ID, pull request ID, branch name, or tag name
    #   that corresponds to the version of the source code you want to
    #   build. If a pull request ID is specified, it must use the format
    #   `pr/pull-request-ID` (for example `pr/25`). If a branch name is
    #   specified, the branch's HEAD commit ID is used. If not specified,
    #   the default branch's HEAD commit ID is used.
    # - For GitLab: the commit ID, branch, or Git tag to use.
    # - For Bitbucket: the commit ID, branch name, or tag name that
    #   corresponds to the version of the source code you want to build. If
    #   a branch name is specified, the branch's HEAD commit ID is used. If
    #   not specified, the default branch's HEAD commit ID is used.
    # - For Amazon S3: the version ID of the object that represents the
    #   build input ZIP file to use.
    #
    # If `sourceVersion` is specified at the build level, then that version
    # takes precedence over this `sourceVersion` (at the project level).
    #
    # For more information, see [Source Version Sample with
    # CodeBuild](https://docs.aws.amazon.com/codebuild/latest/userguide/sample-source-version.html)
    # in the *CodeBuild User Guide*.
    member source_version : ::String, "sourceVersion"

    # An array of `ProjectSourceVersion` objects. If
    # `secondarySourceVersions` is specified at the build level, then they
    # take over these `secondarySourceVersions` (at the project level).
    member secondary_source_versions : ::Array(AWS::CodeBuild::ProjectSourceVersion), "secondarySourceVersions"

    # Information about the build output artifacts for the build project.
    member artifacts : AWS::CodeBuild::ProjectArtifacts, "artifacts"

    # An array of `ProjectArtifacts` objects.
    member secondary_artifacts : ::Array(AWS::CodeBuild::ProjectArtifacts), "secondaryArtifacts"

    # Information about the cache for the build project.
    member cache : AWS::CodeBuild::ProjectCache, "cache"

    # Information about the build environment for this build project.
    member environment : AWS::CodeBuild::ProjectEnvironment, "environment"

    # The ARN of the IAM role that enables CodeBuild to interact with
    # dependent Amazon Web Services services on behalf of the Amazon Web
    # Services account.
    member service_role : ::String, "serviceRole"

    # How long, in minutes, from 5 to 2160 (36 hours), for CodeBuild to wait
    # before timing out any related build that did not get marked as
    # completed. The default is 60 minutes.
    member timeout_in_minutes : ::Int32, "timeoutInMinutes"

    # The number of minutes a build is allowed to be queued before it times
    # out.
    member queued_timeout_in_minutes : ::Int32, "queuedTimeoutInMinutes"

    # The Key Management Service customer master key (CMK) to be used for
    # encrypting the build output artifacts.
    #
    # **Note:**
    #
    # You can use a cross-account KMS key to encrypt the build output
    # artifacts if your service role has permission to that key.
    #
    # You can specify either the Amazon Resource Name (ARN) of the CMK or,
    # if available, the CMK's alias (using the format `alias/`). If you
    # don't specify a value, CodeBuild uses the managed CMK for Amazon
    # Simple Storage Service (Amazon S3).
    member encryption_key : ::String, "encryptionKey"

    # A list of tag key and value pairs associated with this build project.
    #
    # These tags are available for use by Amazon Web Services services that
    # support CodeBuild build project tags.
    member tags : ::Array(AWS::CodeBuild::Tag), "tags"

    # When the build project was created, expressed in Unix time format.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # When the build project's settings were last modified, expressed in
    # Unix time format.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::EpochSecondsConverter

    # Information about a webhook that connects repository events to a build
    # project in CodeBuild.
    member webhook : AWS::CodeBuild::Webhook, "webhook"

    # Information about the VPC configuration that CodeBuild accesses.
    member vpc_config : AWS::CodeBuild::VpcConfig, "vpcConfig"

    # Information about the build badge for the build project.
    member badge : AWS::CodeBuild::ProjectBadge, "badge"

    # Information about logs for the build project. A project can create
    # logs in CloudWatch Logs, an S3 bucket, or both.
    member logs_config : AWS::CodeBuild::LogsConfig, "logsConfig"

    # An array of `ProjectFileSystemLocation` objects for a CodeBuild build
    # project. A `ProjectFileSystemLocation` object specifies the
    # `identifier`, `location`, `mountOptions`, `mountPoint`, and `type` of
    # a file system created using Amazon Elastic File System.
    member file_system_locations : ::Array(AWS::CodeBuild::ProjectFileSystemLocation), "fileSystemLocations"

    # A ProjectBuildBatchConfig object that defines the batch build options
    # for the project.
    member build_batch_config : AWS::CodeBuild::ProjectBuildBatchConfig, "buildBatchConfig"

    # The maximum number of concurrent builds that are allowed for this
    # project.
    #
    # New builds are only started if the current number of builds is less
    # than or equal to this limit. If the current build count meets this
    # limit, new builds are throttled and are not run.
    member concurrent_build_limit : ::Int32, "concurrentBuildLimit"

    member project_visibility : (AWS::CodeBuild::ProjectVisibilityType | ::String), "projectVisibility", converter: AWS::CodeBuild::Converters::ProjectVisibilityType

    # Contains the project identifier used with the public build APIs.
    member public_project_alias : ::String, "publicProjectAlias"

    # The ARN of the IAM role that enables CodeBuild to access the
    # CloudWatch Logs and Amazon S3 artifacts for the project's builds.
    member resource_access_role : ::String, "resourceAccessRole"

    # The maximum number of additional automatic retries after a failed
    # build. For example, if the auto-retry limit is set to 2, CodeBuild
    # will call the `RetryBuild` API to automatically retry your build for
    # up to 2 additional times.
    member auto_retry_limit : ::Int32, "autoRetryLimit"

    define_shape_methods
  end

  # Information about the build output artifacts for the build project.
  class ProjectArtifacts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of build output artifact. Valid values include:
    #
    # - `CODEPIPELINE`: The build project has build output generated through
    #   CodePipeline. The `CODEPIPELINE` type is not supported for
    #   `secondaryArtifacts`.
    # - `NO_ARTIFACTS`: The build project does not produce any build output.
    # - `S3`: The build project stores build output in Amazon S3.
    member type_ : (AWS::CodeBuild::ArtifactsType | ::String), "type", converter: AWS::CodeBuild::Converters::ArtifactsType, required: true

    # Information about the build output artifact location:
    #
    # - If `type` is set to `CODEPIPELINE`, CodePipeline ignores this value
    #   if specified. This is because CodePipeline manages its build output
    #   locations instead of CodeBuild.
    # - If `type` is set to `NO_ARTIFACTS`, this value is ignored if
    #   specified, because no build output is produced.
    # - If `type` is set to `S3`, this is the name of the output bucket.
    member location : ::String, "location"

    # Along with `namespaceType` and `name`, the pattern that CodeBuild uses
    # to name and store the output artifact:
    #
    # - If `type` is set to `CODEPIPELINE`, CodePipeline ignores this value
    #   if specified. This is because CodePipeline manages its build output
    #   names instead of CodeBuild.
    # - If `type` is set to `NO_ARTIFACTS`, this value is ignored if
    #   specified, because no build output is produced.
    # - If `type` is set to `S3`, this is the path to the output artifact.
    #   If `path` is not specified, `path` is not used.
    #
    # For example, if `path` is set to `MyArtifacts`, `namespaceType` is set
    # to `NONE`, and `name` is set to `MyArtifact.zip`, the output artifact
    # is stored in the output bucket at `MyArtifacts/MyArtifact.zip`.
    member path : ::String, "path"

    # Along with `path` and `name`, the pattern that CodeBuild uses to
    # determine the name and location to store the output artifact:
    #
    # - If `type` is set to `CODEPIPELINE`, CodePipeline ignores this value
    #   if specified. This is because CodePipeline manages its build output
    #   names instead of CodeBuild.
    # - If `type` is set to `NO_ARTIFACTS`, this value is ignored if
    #   specified, because no build output is produced.
    # - If `type` is set to `S3`, valid values include: `BUILD_ID`: Include
    #   the build ID in the location of the build output artifact.
    # - `NONE`: Do not include the build ID. This is the default if
    #   `namespaceType` is not specified.
    #
    # For example, if `path` is set to `MyArtifacts`, `namespaceType` is set
    # to `BUILD_ID`, and `name` is set to `MyArtifact.zip`, the output
    # artifact is stored in `MyArtifacts//MyArtifact.zip`.
    member namespace_type : (AWS::CodeBuild::ArtifactNamespace | ::String), "namespaceType", converter: AWS::CodeBuild::Converters::ArtifactNamespace

    # Along with `path` and `namespaceType`, the pattern that CodeBuild uses
    # to name and store the output artifact:
    #
    # - If `type` is set to `CODEPIPELINE`, CodePipeline ignores this value
    #   if specified. This is because CodePipeline manages its build output
    #   names instead of CodeBuild.
    # - If `type` is set to `NO_ARTIFACTS`, this value is ignored if
    #   specified, because no build output is produced.
    # - If `type` is set to `S3`, this is the name of the output artifact
    #   object. If you set the name to be a forward slash ("/"), the
    #   artifact is stored in the root of the output bucket.
    #
    # For example:
    #
    # - If `path` is set to `MyArtifacts`, `namespaceType` is set to
    #   `BUILD_ID`, and `name` is set to `MyArtifact.zip`, then the output
    #   artifact is stored in `MyArtifacts//MyArtifact.zip`.
    # - If `path` is empty, `namespaceType` is set to `NONE`, and `name` is
    #   set to "`/`", the output artifact is stored in the root of the
    #   output bucket.
    # - If `path` is set to `MyArtifacts`, `namespaceType` is set to
    #   `BUILD_ID`, and `name` is set to "`/`", the output artifact is
    #   stored in `MyArtifacts/`.
    member name : ::String, "name"

    # The type of build output artifact to create:
    #
    # - If `type` is set to `CODEPIPELINE`, CodePipeline ignores this value
    #   if specified. This is because CodePipeline manages its build output
    #   artifacts instead of CodeBuild.
    # - If `type` is set to `NO_ARTIFACTS`, this value is ignored if
    #   specified, because no build output is produced.
    # - If `type` is set to `S3`, valid values include: `NONE`: CodeBuild
    #   creates in the output bucket a folder that contains the build
    #   output. This is the default if `packaging` is not specified.
    # - `ZIP`: CodeBuild creates in the output bucket a ZIP file that
    #   contains the build output.
    member packaging : (AWS::CodeBuild::ArtifactPackaging | ::String), "packaging", converter: AWS::CodeBuild::Converters::ArtifactPackaging

    # If this flag is set, a name specified in the buildspec file overrides
    # the artifact name. The name specified in a buildspec file is
    # calculated at build time and uses the Shell Command Language. For
    # example, you can append a date and time to your artifact name so that
    # it is always unique.
    member override_artifact_name : ::Bool, "overrideArtifactName"

    # Set to true if you do not want your output artifacts encrypted. This
    # option is valid only if your artifacts type is Amazon S3. If this is
    # set with another artifacts type, an invalidInputException is thrown.
    member encryption_disabled : ::Bool, "encryptionDisabled"

    # An identifier for this artifact definition.
    member artifact_identifier : ::String, "artifactIdentifier"

    member bucket_owner_access : (AWS::CodeBuild::BucketOwnerAccess | ::String), "bucketOwnerAccess", converter: AWS::CodeBuild::Converters::BucketOwnerAccess

    define_shape_methods
  end

  # Information about the build badge for the build project.
  class ProjectBadge
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Set this to true to generate a publicly accessible URL for your
    # project's build badge.
    member badge_enabled : ::Bool, "badgeEnabled", default: false

    # The publicly-accessible URL through which you can access the build
    # badge for your project.
    member badge_request_url : ::String, "badgeRequestUrl"

    define_shape_methods
  end

  # Contains configuration information about a batch build project.
  class ProjectBuildBatchConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the service role ARN for the batch build project.
    member service_role : ::String, "serviceRole"

    # Specifies if the build artifacts for the batch build should be
    # combined into a single artifact location.
    member combine_artifacts : ::Bool, "combineArtifacts"

    # A `BatchRestrictions` object that specifies the restrictions for the
    # batch build.
    member restrictions : AWS::CodeBuild::BatchRestrictions, "restrictions"

    # Specifies the maximum amount of time, in minutes, that the batch build
    # must be completed in.
    member timeout_in_mins : ::Int32, "timeoutInMins"

    # Specifies how build status reports are sent to the source provider for
    # the batch build. This property is only used when the source provider
    # for your project is Bitbucket, GitHub, or GitHub Enterprise, and your
    # project is configured to report build statuses to the source provider.
    #
    # REPORT_AGGREGATED_BATCH
    #
    # (Default) Aggregate all of the build statuses into a single status
    # report.
    #
    # REPORT_INDIVIDUAL_BUILDS
    #
    # Send a separate status report for each individual build.
    member batch_report_mode : (AWS::CodeBuild::BatchReportModeType | ::String), "batchReportMode", converter: AWS::CodeBuild::Converters::BatchReportModeType

    define_shape_methods
  end

  # Information about the cache for the build project.
  class ProjectCache
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of cache used by the build project. Valid values include:
    #
    # - `NO_CACHE`: The build project does not use any cache.
    # - `S3`: The build project reads and writes from and to S3.
    # - `LOCAL`: The build project stores a cache locally on a build host
    #   that is only available to that build host.
    member type_ : (AWS::CodeBuild::CacheType | ::String), "type", converter: AWS::CodeBuild::Converters::CacheType, required: true

    # Information about the cache location:
    #
    # - `NO_CACHE` or `LOCAL`: This value is ignored.
    # - `S3`: This is the S3 bucket name/prefix.
    member location : ::String, "location"

    # An array of strings that specify the local cache modes. You can use
    # one or more local cache modes at the same time. This is only used for
    # `LOCAL` cache types.
    #
    # Possible values are:
    #
    # LOCAL_SOURCE_CACHE
    #
    # Caches Git metadata for primary and secondary sources. After the cache
    # is created, subsequent builds pull only the change between commits.
    # This mode is a good choice for projects with a clean working directory
    # and a source that is a large Git repository. If you choose this option
    # and your project does not use a Git repository (GitHub, GitHub
    # Enterprise, or Bitbucket), the option is ignored.
    #
    # LOCAL_DOCKER_LAYER_CACHE
    #
    # Caches existing Docker layers. This mode is a good choice for projects
    # that build or pull large Docker images. It can prevent the performance
    # issues caused by pulling large Docker images down from the network.
    #
    # **Note:**
    #
    # - You can use a Docker layer cache in the Linux environment only.
    # - The `privileged` flag must be set so that your project has the
    #   required Docker permissions.
    # - You should consider the security implications before you use a
    #   Docker layer cache.
    #
    # LOCAL_CUSTOM_CACHE
    #
    # Caches directories you specify in the buildspec file. This mode is a
    # good choice if your build scenario is not suited to one of the other
    # three local cache modes. If you use a custom cache:
    #
    # - Only directories can be specified for caching. You cannot specify
    #   individual files.
    # - Symlinks are used to reference cached directories.
    # - Cached directories are linked to your build before it downloads its
    #   project sources. Cached items are overridden if a source item has
    #   the same name. Directories are specified using cache paths in the
    #   buildspec file.
    member modes : ::Array((AWS::CodeBuild::CacheMode | ::String)), "modes", converter: ::JSON::ArrayConverter(AWS::CodeBuild::Converters::CacheMode)

    # Defines the scope of the cache. You can use this namespace to share a
    # cache across multiple projects. For more information, see [Cache
    # sharing between
    # projects](https://docs.aws.amazon.com/codebuild/latest/userguide/caching-s3.html#caching-s3-sharing)
    # in the *CodeBuild User Guide*.
    member cache_namespace : ::String, "cacheNamespace"

    define_shape_methods
  end

  # Information about the build environment of the build project.
  class ProjectEnvironment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of build environment to use for related builds.
    #
    # **Note:**
    #
    # If you're using compute fleets during project creation, `type` will be
    # ignored.
    #
    # For more information, see [Build environment compute
    # types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html)
    # in the *CodeBuild user guide*.
    member type_ : (AWS::CodeBuild::EnvironmentType | ::String), "type", converter: AWS::CodeBuild::Converters::EnvironmentType, required: true

    # **Required.**
    # The image tag or image digest that identifies the Docker image to use
    # for this build project. Use the following formats:
    #
    # - For an image tag: `/:`. For example, in the Docker repository that
    #   CodeBuild uses to manage its Docker images, this would be
    #   `aws/codebuild/standard:4.0`.
    # - For an image digest: `/@`. For example, to specify an image with the
    #   digest
    #   "sha256:cbbf2f9a99b47fc460d422812b6a5adff7dfee951d8fa2e4a98caa0382cfbdbf,"
    #   use
    #   `/@sha256:cbbf2f9a99b47fc460d422812b6a5adff7dfee951d8fa2e4a98caa0382cfbdbf`.
    #
    # For more information, see [Docker images provided by
    # CodeBuild](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-available.html)
    # in the *CodeBuild user guide*.
    member image : ::String, "image", required: true

    # **Required.**
    # Information about the compute resources the build project uses.
    # Available values include:
    #
    # - `ATTRIBUTE_BASED_COMPUTE`: Specify the amount of vCPUs, memory, disk
    #   space, and the type of machine. If you use
    #   `ATTRIBUTE_BASED_COMPUTE`, you must define your attributes by using
    #   `computeConfiguration`. CodeBuild will select the cheapest instance
    #   that satisfies your specified attributes. For more information, see
    #   [Reserved capacity environment
    #   types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment-reserved-capacity.types)
    #   in the *CodeBuild User Guide*.
    # - `BUILD_GENERAL1_SMALL`: Use up to 4 GiB memory and 2 vCPUs for
    #   builds.
    # - `BUILD_GENERAL1_MEDIUM`: Use up to 8 GiB memory and 4 vCPUs for
    #   builds.
    # - `BUILD_GENERAL1_LARGE`: Use up to 16 GiB memory and 8 vCPUs for
    #   builds, depending on your environment type.
    # - `BUILD_GENERAL1_XLARGE`: Use up to 72 GiB memory and 36 vCPUs for
    #   builds, depending on your environment type.
    # - `BUILD_GENERAL1_2XLARGE`: Use up to 144 GiB memory, 72 vCPUs, and
    #   824 GB of SSD storage for builds. This compute type supports Docker
    #   images up to 100 GB uncompressed.
    # - `BUILD_LAMBDA_1GB`: Use up to 1 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_2GB`: Use up to 2 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_4GB`: Use up to 4 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_8GB`: Use up to 8 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_10GB`: Use up to 10 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_MICROVM_BASE_512MB`: Use a baseline of 512 MiB memory for
    #   builds. Only available for environment type `ARM_LAMBDA_MICROVM`.
    # - `BUILD_MICROVM_BASE_1GB`: Use a baseline of 1 GiB memory for builds.
    #   Only available for environment type `ARM_LAMBDA_MICROVM`.
    # - `BUILD_MICROVM_BASE_2GB`: Use a baseline of 2 GiB memory for builds.
    #   Only available for environment type `ARM_LAMBDA_MICROVM`.
    # - `BUILD_MICROVM_BASE_4GB`: Use a baseline of 4 GiB memory for builds.
    #   Only available for environment type `ARM_LAMBDA_MICROVM`.
    # - `BUILD_MICROVM_BASE_8GB`: Use a baseline of 8 GiB memory for builds.
    #   Only available for environment type `ARM_LAMBDA_MICROVM`.
    #
    # If you use `BUILD_GENERAL1_SMALL`:
    #
    # - For environment type `LINUX_CONTAINER`, you can use up to 4 GiB
    #   memory and 2 vCPUs for builds.
    # - For environment type `LINUX_GPU_CONTAINER`, you can use up to 16 GiB
    #   memory, 4 vCPUs, and 1 NVIDIA A10G Tensor Core GPU for builds.
    # - For environment type `ARM_CONTAINER`, you can use up to 4 GiB memory
    #   and 2 vCPUs on ARM-based processors for builds.
    #
    # If you use `BUILD_GENERAL1_LARGE`:
    #
    # - For environment type `LINUX_CONTAINER`, you can use up to 16 GiB
    #   memory and 8 vCPUs for builds.
    # - For environment type `LINUX_GPU_CONTAINER`, you can use up to 255
    #   GiB memory, 32 vCPUs, and 4 NVIDIA Tesla V100 GPUs for builds.
    # - For environment type `ARM_CONTAINER`, you can use up to 16 GiB
    #   memory and 8 vCPUs on ARM-based processors for builds.
    #
    # For more information, see [On-demand environment
    # types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment.types)
    # in the *CodeBuild User Guide.*
    member compute_type : (AWS::CodeBuild::ComputeType | ::String), "computeType", converter: AWS::CodeBuild::Converters::ComputeType, required: true

    # The compute configuration of the build project. This is only required
    # if `computeType` is set to `ATTRIBUTE_BASED_COMPUTE`.
    member compute_configuration : AWS::CodeBuild::ComputeConfiguration, "computeConfiguration"

    # A ProjectFleet object to use for this build project.
    member fleet : AWS::CodeBuild::ProjectFleet, "fleet"

    # A set of environment variables to make available to builds for this
    # build project.
    member environment_variables : ::Array(AWS::CodeBuild::EnvironmentVariable), "environmentVariables"

    # Enables running the Docker daemon inside a Docker container. Set to
    # true only if the build project is used to build Docker images.
    # Otherwise, a build that attempts to interact with the Docker daemon
    # fails. The default setting is `false`.
    #
    # You can initialize the Docker daemon during the install phase of your
    # build by adding one of the following sets of commands to the install
    # phase of your buildspec file:
    #
    # If the operating system's base image is Ubuntu Linux:
    #
    # `- nohup /usr/local/bin/dockerd --host=unix:///var/run/docker.sock
    # --host=tcp://0.0.0.0:2375 --storage-driver=overlay&`
    #
    # `- timeout 15 sh -c "until docker info; do echo .; sleep 1; done"`
    #
    # If the operating system's base image is Alpine Linux and the previous
    # command does not work, add the `-t` argument to `timeout`:
    #
    # `- nohup /usr/local/bin/dockerd --host=unix:///var/run/docker.sock
    # --host=tcp://0.0.0.0:2375 --storage-driver=overlay&`
    #
    # `- timeout -t 15 sh -c "until docker info; do echo .; sleep 1; done"`
    member privileged_mode : ::Bool, "privilegedMode"

    # The ARN of the Amazon S3 bucket, path prefix, and object key that
    # contains the PEM-encoded certificate for the build project. For more
    # information, see
    # [certificate](https://docs.aws.amazon.com/codebuild/latest/userguide/create-project-cli.html#cli.environment.certificate)
    # in the *CodeBuild User Guide*.
    member certificate : ::String, "certificate"

    # The credentials for access to a private registry.
    member registry_credential : AWS::CodeBuild::RegistryCredential, "registryCredential"

    # The type of credentials CodeBuild uses to pull images in your build.
    # There are two valid values:
    #
    # - `CODEBUILD` specifies that CodeBuild uses its own credentials. This
    #   requires that you modify your ECR repository policy to trust
    #   CodeBuild service principal.
    # - `SERVICE_ROLE` specifies that CodeBuild uses your build project's
    #   service role.
    #
    # When you use a cross-account or private registry image, you must use
    # SERVICE_ROLE credentials. When you use an CodeBuild curated image, you
    # must use CODEBUILD credentials.
    member image_pull_credentials_type : (AWS::CodeBuild::ImagePullCredentialsType | ::String), "imagePullCredentialsType", converter: AWS::CodeBuild::Converters::ImagePullCredentialsType

    # A DockerServer object to use for this build project.
    member docker_server : AWS::CodeBuild::DockerServer, "dockerServer"

    # The host operating system kernel used for on-demand builds in the
    # build project. The host kernel does not affect the build environment
    # operating system, which is determined by the image you specify. Valid
    # values are:
    #
    # - `LINUX_KERNEL_4`: Runs on an Amazon Linux 2 host (kernel 4.x).
    # - `LINUX_KERNEL_6`: Runs on an Amazon Linux 2023 host (kernel 6.x).
    # - `LINUX_KERNEL_LATEST`: Runs on the latest supported host kernel.
    #
    # This setting applies to the `LINUX_CONTAINER`, `ARM_CONTAINER`,
    # `LINUX_EC2`, and `ARM_EC2` environment types. It is not applicable to
    # Windows, Lambda, or Mac environment types.
    member host_kernel : (AWS::CodeBuild::HostKernel | ::String), "hostKernel", converter: AWS::CodeBuild::Converters::HostKernel

    define_shape_methods
  end

  # Information about a file system created by Amazon Elastic File System
  # (EFS). For more information, see [What Is Amazon Elastic File
  # System?](https://docs.aws.amazon.com/efs/latest/ug/whatisefs.html)
  class ProjectFileSystemLocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of the file system. The one supported type is `EFS`.
    member type_ : (AWS::CodeBuild::FileSystemType | ::String), "type", converter: AWS::CodeBuild::Converters::FileSystemType

    # A string that specifies the location of the file system created by
    # Amazon EFS. Its format is `efs-dns-name:/directory-path`. You can find
    # the DNS name of file system when you view it in the Amazon EFS
    # console. The directory path is a path to a directory in the file
    # system that CodeBuild mounts. For example, if the DNS name of a file
    # system is `fs-abcd1234.efs.us-west-2.amazonaws.com`, and its mount
    # directory is `my-efs-mount-directory`, then the `location` is
    # `fs-abcd1234.efs.us-west-2.amazonaws.com:/my-efs-mount-directory`.
    #
    # The directory path in the format `efs-dns-name:/directory-path` is
    # optional. If you do not specify a directory path, the location is only
    # the DNS name and CodeBuild mounts the entire file system.
    member location : ::String, "location"

    # The location in the container where you mount the file system.
    member mount_point : ::String, "mountPoint"

    # The name used to access a file system created by Amazon EFS. CodeBuild
    # creates an environment variable by appending the `identifier` in all
    # capital letters to `CODEBUILD_`. For example, if you specify `my_efs`
    # for `identifier`, a new environment variable is create named
    # `CODEBUILD_MY_EFS`.
    #
    # The `identifier` is used to mount your file system.
    member identifier : ::String, "identifier"

    # The mount options for a file system created by Amazon EFS. The default
    # mount options used by CodeBuild are
    # `nfsvers=4.1,rsize=1048576,wsize=1048576,hard,timeo=600,retrans=2`.
    # For more information, see [Recommended NFS Mount
    # Options](https://docs.aws.amazon.com/efs/latest/ug/mounting-fs-nfs-mount-settings.html).
    member mount_options : ::String, "mountOptions"

    define_shape_methods
  end

  # Information about the compute fleet of the build project. For more
  # information, see [Working with reserved capacity in
  # CodeBuild](https://docs.aws.amazon.com/codebuild/latest/userguide/fleets.html).
  class ProjectFleet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the compute fleet ARN for the build project.
    member fleet_arn : ::String, "fleetArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ProjectSortByType, ProjectSortByType,
    {Name, "NAME", ""},
    {CreatedTime, "CREATED_TIME", ""},
    {LastModifiedTime, "LAST_MODIFIED_TIME", ""},
  )

  # Information about the build input source code for the build project.
  class ProjectSource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of repository that contains the source code to be built.
    # Valid values include:
    #
    # - `BITBUCKET`: The source code is in a Bitbucket repository.
    # - `CODECOMMIT`: The source code is in an CodeCommit repository.
    # - `CODEPIPELINE`: The source code settings are specified in the source
    #   action of a pipeline in CodePipeline.
    # - `GITHUB`: The source code is in a GitHub repository.
    # - `GITHUB_ENTERPRISE`: The source code is in a GitHub Enterprise
    #   Server repository.
    # - `GITLAB`: The source code is in a GitLab repository.
    # - `GITLAB_SELF_MANAGED`: The source code is in a self-managed GitLab
    #   repository.
    # - `NO_SOURCE`: The project does not have input source code.
    # - `S3`: The source code is in an Amazon S3 bucket.
    member type_ : (AWS::CodeBuild::SourceType | ::String), "type", converter: AWS::CodeBuild::Converters::SourceType, required: true

    # Information about the location of the source code to be built. Valid
    # values include:
    #
    # - For source code settings that are specified in the source action of
    #   a pipeline in CodePipeline, `location` should not be specified. If
    #   it is specified, CodePipeline ignores it. This is because
    #   CodePipeline uses the settings in a pipeline's source action instead
    #   of this value.
    # - For source code in an CodeCommit repository, the HTTPS clone URL to
    #   the repository that contains the source code and the buildspec file
    #   (for example, `https://git-codecommit..amazonaws.com/v1/repos/`).
    # - For source code in an Amazon S3 input bucket, one of the following.
    #   The path to the ZIP file that contains the source code (for example,
    #   `//.zip`).
    # - The path to the folder that contains the source code (for example,
    #   `///`).
    #
    # For source code in a GitHub repository, the HTTPS clone URL to the
    # repository that contains the source and the buildspec file. You must
    # connect your Amazon Web Services account to your GitHub account. Use
    # the CodeBuild console to start creating a build project. When you use
    # the console to connect (or reconnect) with GitHub, on the GitHub
    # **Authorize application** page, for **Organization access**, choose
    # **Request access** next to each repository you want to allow CodeBuild
    # to have access to, and then choose **Authorize application**. (After
    # you have connected to your GitHub account, you do not need to finish
    # creating the build project. You can leave the CodeBuild console.) To
    # instruct CodeBuild to use this connection, in the `source` object, set
    # the `auth` object's `type` value to `OAUTH`.
    #
    # For source code in an GitLab or self-managed GitLab repository, the
    # HTTPS clone URL to the repository that contains the source and the
    # buildspec file. You must connect your Amazon Web Services account to
    # your GitLab account. Use the CodeBuild console to start creating a
    # build project. When you use the console to connect (or reconnect) with
    # GitLab, on the Connections **Authorize application** page, choose
    # **Authorize**. Then on the CodeConnections **Create GitLab
    # connection** page, choose **Connect to GitLab**. (After you have
    # connected to your GitLab account, you do not need to finish creating
    # the build project. You can leave the CodeBuild console.) To instruct
    # CodeBuild to override the default connection and use this connection
    # instead, set the `auth` object's `type` value to `CODECONNECTIONS` in
    # the `source` object.
    #
    # For source code in a Bitbucket repository, the HTTPS clone URL to the
    # repository that contains the source and the buildspec file. You must
    # connect your Amazon Web Services account to your Bitbucket account.
    # Use the CodeBuild console to start creating a build project. When you
    # use the console to connect (or reconnect) with Bitbucket, on the
    # Bitbucket **Confirm access to your account** page, choose **Grant
    # access**. (After you have connected to your Bitbucket account, you do
    # not need to finish creating the build project. You can leave the
    # CodeBuild console.) To instruct CodeBuild to use this connection, in
    # the `source` object, set the `auth` object's `type` value to `OAUTH`.
    #
    # If you specify `CODEPIPELINE` for the `Type` property, don't specify
    # this property. For all of the other types, you must specify
    # `Location`.
    member location : ::String, "location"

    # Information about the Git clone depth for the build project.
    member git_clone_depth : ::Int32, "gitCloneDepth"

    # Information about the Git submodules configuration for the build
    # project.
    member git_submodules_config : AWS::CodeBuild::GitSubmodulesConfig, "gitSubmodulesConfig"

    # The buildspec file declaration to use for the builds in this build
    # project.
    #
    # If this value is set, it can be either an inline buildspec definition,
    # the path to an alternate buildspec file relative to the value of the
    # built-in `CODEBUILD_SRC_DIR` environment variable, or the path to an
    # S3 bucket. The bucket must be in the same Amazon Web Services Region
    # as the build project. Specify the buildspec file using its ARN (for
    # example, `arn:aws:s3:::my-codebuild-sample2/buildspec.yml`). If this
    # value is not provided or is set to an empty string, the source code
    # must contain a buildspec file in its root directory. For more
    # information, see [Buildspec File Name and Storage
    # Location](https://docs.aws.amazon.com/codebuild/latest/userguide/build-spec-ref.html#build-spec-ref-name-storage).
    member buildspec : ::String, "buildspec"

    # Information about the authorization settings for CodeBuild to access
    # the source code to be built.
    member auth : AWS::CodeBuild::SourceAuth, "auth"

    # Set to true to report the status of a build's start and finish to your
    # source provider. This option is valid only when your source provider
    # is GitHub, GitHub Enterprise, GitLab, GitLab Self Managed, GitLab,
    # GitLab Self Managed, or Bitbucket. If this is set and you use a
    # different source provider, an `invalidInputException` is thrown.
    #
    # To be able to report the build status to the source provider, the user
    # associated with the source provider must have write access to the
    # repo. If the user does not have write access, the build status cannot
    # be updated. For more information, see [Source provider
    # access](https://docs.aws.amazon.com/codebuild/latest/userguide/access-tokens.html)
    # in the *CodeBuild User Guide*.
    #
    # The status of a build triggered by a webhook is always reported to
    # your source provider.
    #
    # If your project's builds are triggered by a webhook, you must push a
    # new commit to the repo for a change to this property to take effect.
    member report_build_status : ::Bool, "reportBuildStatus"

    # Contains information that defines how the build project reports the
    # build status to the source provider. This option is only used when the
    # source provider is `GITHUB`, `GITHUB_ENTERPRISE`, or `BITBUCKET`.
    member build_status_config : AWS::CodeBuild::BuildStatusConfig, "buildStatusConfig"

    # Enable this flag to ignore SSL warnings while connecting to the
    # project source code.
    member insecure_ssl : ::Bool, "insecureSsl"

    # An identifier for this project source. The identifier can only contain
    # alphanumeric characters and underscores, and must be less than 128
    # characters in length.
    member source_identifier : ::String, "sourceIdentifier"

    define_shape_methods
  end

  # A source identifier and its corresponding version.
  class ProjectSourceVersion
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An identifier for a source in the build project. The identifier can
    # only contain alphanumeric characters and underscores, and must be less
    # than 128 characters in length.
    member source_identifier : ::String, "sourceIdentifier", required: true

    # **Required.**
    # The source version for the corresponding source identifier. If
    # specified, must be one of:
    #
    # - For CodeCommit: the commit ID, branch, or Git tag to use.
    # - For GitHub: the commit ID, pull request ID, branch name, or tag name
    #   that corresponds to the version of the source code you want to
    #   build. If a pull request ID is specified, it must use the format
    #   `pr/pull-request-ID` (for example, `pr/25`). If a branch name is
    #   specified, the branch's HEAD commit ID is used. If not specified,
    #   the default branch's HEAD commit ID is used.
    # - For GitLab: the commit ID, branch, or Git tag to use.
    # - For Bitbucket: the commit ID, branch name, or tag name that
    #   corresponds to the version of the source code you want to build. If
    #   a branch name is specified, the branch's HEAD commit ID is used. If
    #   not specified, the default branch's HEAD commit ID is used.
    # - For Amazon S3: the version ID of the object that represents the
    #   build input ZIP file to use.
    #
    # For more information, see [Source Version Sample with
    # CodeBuild](https://docs.aws.amazon.com/codebuild/latest/userguide/sample-source-version.html)
    # in the *CodeBuild User Guide*.
    member source_version : ::String, "sourceVersion", required: true

    define_shape_methods
  end

  # Specifies the visibility of the project's builds. Possible values are:
  #
  # PUBLIC_READ
  #
  # The project builds are visible to the public.
  #
  # PRIVATE
  #
  # The project builds are not visible to the public.
  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ProjectVisibilityType, ProjectVisibilityType,
    {PublicRead, "PUBLIC_READ", ""},
    {Private, "PRIVATE", ""},
  )

  # Information about the proxy configurations that apply network access
  # control to your reserved capacity instances.
  class ProxyConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The default behavior of outgoing traffic.
    member default_behavior : (AWS::CodeBuild::FleetProxyRuleBehavior | ::String), "defaultBehavior", converter: AWS::CodeBuild::Converters::FleetProxyRuleBehavior

    # An array of `FleetProxyRule` objects that represent the specified
    # destination domains or IPs to allow or deny network access control to.
    member ordered_proxy_rules : ::Array(AWS::CodeBuild::FleetProxyRule), "orderedProxyRules"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::PullRequestBuildApproverRole, PullRequestBuildApproverRole,
    {GithubRead, "GITHUB_READ", ""},
    {GithubTriage, "GITHUB_TRIAGE", ""},
    {GithubWrite, "GITHUB_WRITE", ""},
    {GithubMaintain, "GITHUB_MAINTAIN", ""},
    {GithubAdmin, "GITHUB_ADMIN", ""},
    {GitlabGuest, "GITLAB_GUEST", ""},
    {GitlabPlanner, "GITLAB_PLANNER", ""},
    {GitlabReporter, "GITLAB_REPORTER", ""},
    {GitlabDeveloper, "GITLAB_DEVELOPER", ""},
    {GitlabMaintainer, "GITLAB_MAINTAINER", ""},
    {GitlabOwner, "GITLAB_OWNER", ""},
    {BitbucketRead, "BITBUCKET_READ", ""},
    {BitbucketWrite, "BITBUCKET_WRITE", ""},
    {BitbucketAdmin, "BITBUCKET_ADMIN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::PullRequestBuildCommentApproval, PullRequestBuildCommentApproval,
    {Disabled, "DISABLED", ""},
    {AllPullRequests, "ALL_PULL_REQUESTS", ""},
    {ForkPullRequests, "FORK_PULL_REQUESTS", ""},
  )

  # A PullRequestBuildPolicy object that defines comment-based approval
  # requirements for triggering builds on pull requests. This policy helps
  # control when automated builds are executed based on contributor
  # permissions and approval workflows.
  class PullRequestBuildPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies when comment-based approval is required before triggering a
    # build on pull requests. This setting determines whether builds run
    # automatically or require explicit approval through comments.
    #
    # - *DISABLED*: Builds trigger automatically without requiring comment
    #   approval
    # - *ALL_PULL_REQUESTS*: All pull requests require comment approval
    #   before builds execute (unless contributor is one of the approver
    #   roles)
    # - *FORK_PULL_REQUESTS*: Only pull requests from forked repositories
    #   require comment approval (unless contributor is one of the approver
    #   roles)
    member requires_comment_approval : (AWS::CodeBuild::PullRequestBuildCommentApproval | ::String), "requiresCommentApproval", converter: AWS::CodeBuild::Converters::PullRequestBuildCommentApproval, required: true

    # List of repository roles that have approval privileges for pull
    # request builds when comment approval is required. Only users with
    # these roles can provide valid comment approvals. If a pull request
    # contributor is one of these roles, their pull request builds will
    # trigger automatically. This field is only applicable when
    # `requiresCommentApproval` is not *DISABLED*.
    member approver_roles : ::Array((AWS::CodeBuild::PullRequestBuildApproverRole | ::String)), "approverRoles", converter: ::JSON::ArrayConverter(AWS::CodeBuild::Converters::PullRequestBuildApproverRole)

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A JSON-formatted resource policy. For more information, see [Sharing a
    # Project](https://docs.aws.amazon.com/codebuild/latest/userguide/project-sharing.html#project-sharing-share)
    # and [Sharing a Report
    # Group](https://docs.aws.amazon.com/codebuild/latest/userguide/report-groups-sharing.html#report-groups-sharing-share)
    # in the *CodeBuild User Guide*.
    member policy : ::String, "policy", required: true

    # **Required.**
    # The ARN of the `Project` or `ReportGroup` resource you want to
    # associate with a resource policy.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the `Project` or `ReportGroup` resource that is associated
    # with a resource policy.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # Information about credentials that provide access to a private Docker
  # registry. When this is set:
  #
  # - `imagePullCredentialsType` must be set to `SERVICE_ROLE`.
  # - images cannot be curated or an Amazon ECR image.
  #
  # For more information, see [Private Registry with Secrets Manager Sample
  # for
  # CodeBuild](https://docs.aws.amazon.com/codebuild/latest/userguide/sample-private-registry.html).
  class RegistryCredential
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) or name of credentials created using
    # Secrets Manager.
    #
    # **Note:**
    #
    # The `credential` can use the name of the credentials only if they
    # exist in your current Amazon Web Services Region.
    member credential : ::String, "credential", required: true

    # **Required.**
    # The service that created the credentials to access a private Docker
    # registry. The valid value, SECRETS_MANAGER, is for Secrets Manager.
    member credential_provider : (AWS::CodeBuild::CredentialProviderType | ::String), "credentialProvider", converter: AWS::CodeBuild::Converters::CredentialProviderType, required: true

    define_shape_methods
  end

  # Information about the results from running a series of test cases during
  # the run of a build project. The test cases are specified in the
  # buildspec for the build project using one or more paths to the test case
  # files. You can specify any type of tests you want, such as unit tests,
  # integration tests, and functional tests.
  class Report
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the report run.
    member arn : ::String, "arn"

    # The type of the report that was run.
    #
    # CODE_COVERAGE
    #
    # A code coverage report.
    #
    # TEST
    #
    # A test report.
    member type_ : (AWS::CodeBuild::ReportType | ::String), "type", converter: AWS::CodeBuild::Converters::ReportType

    # The name of the report that was run.
    member name : ::String, "name"

    # The ARN of the report group associated with this report.
    member report_group_arn : ::String, "reportGroupArn"

    # The ARN of the build run that generated this report.
    member execution_id : ::String, "executionId"

    # The status of this report.
    member status : (AWS::CodeBuild::ReportStatusType | ::String), "status", converter: AWS::CodeBuild::Converters::ReportStatusType

    # The date and time this report run occurred.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # The date and time a report expires. A report expires 30 days after it
    # is created. An expired report is not available to view in CodeBuild.
    member expired : ::Time, "expired", converter: AWS::JSON::EpochSecondsConverter

    # Information about where the raw data used to generate this report was
    # exported.
    member export_config : AWS::CodeBuild::ReportExportConfig, "exportConfig"

    # A boolean that specifies if this report run is truncated. The list of
    # test cases is truncated after the maximum number of test cases is
    # reached.
    member truncated : ::Bool, "truncated"

    # A `TestReportSummary` object that contains information about this test
    # report.
    member test_summary : AWS::CodeBuild::TestReportSummary, "testSummary"

    # A `CodeCoverageReportSummary` object that contains a code coverage
    # summary for this report.
    member code_coverage_summary : AWS::CodeBuild::CodeCoverageReportSummary, "codeCoverageSummary"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ReportCodeCoverageSortByType, ReportCodeCoverageSortByType,
    {LineCoveragePercentage, "LINE_COVERAGE_PERCENTAGE", ""},
    {FilePath, "FILE_PATH", ""},
  )

  # Information about the location where the run of a report is exported.
  class ReportExportConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The export configuration type. Valid values are:
    #
    # - `S3`: The report results are exported to an S3 bucket.
    # - `NO_EXPORT`: The report results are not exported.
    member export_config_type : (AWS::CodeBuild::ReportExportConfigType | ::String), "exportConfigType", converter: AWS::CodeBuild::Converters::ReportExportConfigType

    # A `S3ReportExportConfig` object that contains information about the S3
    # bucket where the run of a report is exported.
    member s3_destination : AWS::CodeBuild::S3ReportExportConfig, "s3Destination"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ReportExportConfigType, ReportExportConfigType,
    {S3, "S3", ""},
    {NoExport, "NO_EXPORT", ""},
  )

  # A filter used to return reports with the status specified by the input
  # `status` parameter.
  class ReportFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status used to filter reports. You can filter using one status
    # only.
    member status : (AWS::CodeBuild::ReportStatusType | ::String), "status", converter: AWS::CodeBuild::Converters::ReportStatusType

    define_shape_methods
  end

  # A series of reports. Each report contains information about the results
  # from running a series of test cases. You specify the test cases for a
  # report group in the buildspec for a build project using one or more
  # paths to the test case files.
  class ReportGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the `ReportGroup`.
    member arn : ::String, "arn"

    # The name of the `ReportGroup`.
    member name : ::String, "name"

    # The type of the `ReportGroup`. This can be one of the following
    # values:
    #
    # CODE_COVERAGE
    #
    # The report group contains code coverage reports.
    #
    # TEST
    #
    # The report group contains test reports.
    member type_ : (AWS::CodeBuild::ReportType | ::String), "type", converter: AWS::CodeBuild::Converters::ReportType

    # Information about the destination where the raw data of this
    # `ReportGroup` is exported.
    member export_config : AWS::CodeBuild::ReportExportConfig, "exportConfig"

    # The date and time this `ReportGroup` was created.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # The date and time this `ReportGroup` was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::EpochSecondsConverter

    # A list of tag key and value pairs associated with this report group.
    #
    # These tags are available for use by Amazon Web Services services that
    # support CodeBuild report group tags.
    member tags : ::Array(AWS::CodeBuild::Tag), "tags"

    # The status of the report group. This property is read-only.
    #
    # This can be one of the following values:
    #
    # ACTIVE
    #
    # The report group is active.
    #
    # DELETING
    #
    # The report group is in the process of being deleted.
    member status : (AWS::CodeBuild::ReportGroupStatusType | ::String), "status", converter: AWS::CodeBuild::Converters::ReportGroupStatusType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ReportGroupSortByType, ReportGroupSortByType,
    {Name, "NAME", ""},
    {CreatedTime, "CREATED_TIME", ""},
    {LastModifiedTime, "LAST_MODIFIED_TIME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ReportGroupStatusType, ReportGroupStatusType,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ReportGroupTrendFieldType, ReportGroupTrendFieldType,
    {PassRate, "PASS_RATE", ""},
    {Duration, "DURATION", ""},
    {Total, "TOTAL", ""},
    {LineCoverage, "LINE_COVERAGE", ""},
    {LinesCovered, "LINES_COVERED", ""},
    {LinesMissed, "LINES_MISSED", ""},
    {BranchCoverage, "BRANCH_COVERAGE", ""},
    {BranchesCovered, "BRANCHES_COVERED", ""},
    {BranchesMissed, "BRANCHES_MISSED", ""},
  )

  # Contains trend statistics for a set of reports. The actual values depend
  # on the type of trend being collected. For more information, see .
  class ReportGroupTrendStats
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Contains the average of all values analyzed.
    member average : ::String, "average"

    # Contains the maximum value analyzed.
    member max : ::String, "max"

    # Contains the minimum value analyzed.
    member min : ::String, "min"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ReportPackagingType, ReportPackagingType,
    {Zip, "ZIP", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ReportStatusType, ReportStatusType,
    {Generating, "GENERATING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Incomplete, "INCOMPLETE", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ReportType, ReportType,
    {Test, "TEST", ""},
    {CodeCoverage, "CODE_COVERAGE", ""},
  )

  # Contains the unmodified data for the report. For more information, see .
  class ReportWithRawData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the report.
    member report_arn : ::String, "reportArn"

    # The value of the requested data field from the report.
    member data : ::String, "data"

    define_shape_methods
  end

  # Represents a resolved build artifact. A resolved artifact is an artifact
  # that is built and deployed to the destination, such as Amazon S3.
  class ResolvedArtifact
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the type of artifact.
    member type_ : (AWS::CodeBuild::ArtifactsType | ::String), "type", converter: AWS::CodeBuild::Converters::ArtifactsType

    # The location of the artifact.
    member location : ::String, "location"

    # The identifier of the artifact.
    member identifier : ::String, "identifier"

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified Amazon Web Services resource cannot be created, because an
  # Amazon Web Services resource with the same settings already exists.
  class ResourceAlreadyExistsException < ServiceError
    cbor_error ResourceAlreadyExistsExceptionPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified Amazon Web Services resource cannot be found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  class RetryBuildBatchRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the identifier of the batch build to restart.
    member id : ::String, "id"

    # A unique, case sensitive identifier you provide to ensure the
    # idempotency of the `RetryBuildBatch` request. The token is included in
    # the `RetryBuildBatch` request and is valid for five minutes. If you
    # repeat the `RetryBuildBatch` request with the same token, but change a
    # parameter, CodeBuild returns a parameter mismatch error.
    member idempotency_token : ::String, "idempotencyToken"

    # Specifies the type of retry to perform.
    member retry_type : (AWS::CodeBuild::RetryBuildBatchType | ::String), "retryType", converter: AWS::CodeBuild::Converters::RetryBuildBatchType

    define_shape_methods
  end

  class RetryBuildBatchResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member build_batch : AWS::CodeBuild::BuildBatch, "buildBatch"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::RetryBuildBatchType, RetryBuildBatchType,
    {RetryAllBuilds, "RETRY_ALL_BUILDS", ""},
    {RetryFailedBuilds, "RETRY_FAILED_BUILDS", ""},
  )

  class RetryBuildRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the identifier of the build to restart.
    member id : ::String, "id"

    # A unique, case sensitive identifier you provide to ensure the
    # idempotency of the `RetryBuild` request. The token is included in the
    # `RetryBuild` request and is valid for five minutes. If you repeat the
    # `RetryBuild` request with the same token, but change a parameter,
    # CodeBuild returns a parameter mismatch error.
    member idempotency_token : ::String, "idempotencyToken"

    define_shape_methods
  end

  class RetryBuildResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member build : AWS::CodeBuild::Build, "build"

    define_shape_methods
  end

  # Information about S3 logs for a build project.
  class S3LogsConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The current status of the S3 build logs. Valid values are:
    #
    # - `ENABLED`: S3 build logs are enabled for this build project.
    # - `DISABLED`: S3 build logs are not enabled for this build project.
    member status : (AWS::CodeBuild::LogsConfigStatusType | ::String), "status", converter: AWS::CodeBuild::Converters::LogsConfigStatusType, required: true

    # The ARN of an S3 bucket and the path prefix for S3 logs. If your
    # Amazon S3 bucket name is `my-bucket`, and your path prefix is
    # `build-log`, then acceptable formats are `my-bucket/build-log` or
    # `arn:aws:s3:::my-bucket/build-log`.
    member location : ::String, "location"

    # Set to true if you do not want your S3 build log output encrypted. By
    # default S3 build logs are encrypted.
    member encryption_disabled : ::Bool, "encryptionDisabled"

    member bucket_owner_access : (AWS::CodeBuild::BucketOwnerAccess | ::String), "bucketOwnerAccess", converter: AWS::CodeBuild::Converters::BucketOwnerAccess

    define_shape_methods
  end

  # Information about the S3 bucket where the raw data of a report are
  # exported.
  class S3ReportExportConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the S3 bucket where the raw data of a report are exported.
    member bucket : ::String, "bucket"

    # The Amazon Web Services account identifier of the owner of the Amazon
    # S3 bucket. This allows report data to be exported to an Amazon S3
    # bucket that is owned by an account other than the account running the
    # build.
    member bucket_owner : ::String, "bucketOwner"

    # The path to the exported report's raw data results.
    member path : ::String, "path"

    # The type of build output artifact to create. Valid values include:
    #
    # - `NONE`: CodeBuild creates the raw data in the output bucket. This is
    #   the default if packaging is not specified.
    # - `ZIP`: CodeBuild creates a ZIP file with the raw data in the output
    #   bucket.
    member packaging : (AWS::CodeBuild::ReportPackagingType | ::String), "packaging", converter: AWS::CodeBuild::Converters::ReportPackagingType

    # The encryption key for the report's encrypted raw data.
    member encryption_key : ::String, "encryptionKey"

    # A boolean value that specifies if the results of a report are
    # encrypted.
    member encryption_disabled : ::Bool, "encryptionDisabled"

    define_shape_methods
  end

  # Contains information about the Session Manager session.
  class SSMSession
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the session.
    member session_id : ::String, "sessionId"

    # An encrypted token value containing session and caller information.
    member token_value : ::String, "tokenValue"

    # A URL back to SSM Agent on the managed node that the Session Manager
    # client uses to send commands and receive output from the node.
    member stream_url : ::String, "streamUrl"

    define_shape_methods
  end

  # Contains sandbox information.
  class Sandbox
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the sandbox.
    member id : ::String, "id"

    # The ARN of the sandbox.
    member arn : ::String, "arn"

    # The CodeBuild project name.
    member project_name : ::String, "projectName"

    # When the sandbox process was initially requested, expressed in Unix
    # time format.
    member request_time : ::Time, "requestTime", converter: AWS::JSON::EpochSecondsConverter

    # When the sandbox process started, expressed in Unix time format.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # When the sandbox process ended, expressed in Unix time format.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the sandbox.
    member status : ::String, "status"

    member source : AWS::CodeBuild::ProjectSource, "source"

    # Any version identifier for the version of the sandbox to be built.
    member source_version : ::String, "sourceVersion"

    # An array of `ProjectSource` objects.
    member secondary_sources : ::Array(AWS::CodeBuild::ProjectSource), "secondarySources"

    # An array of `ProjectSourceVersion` objects.
    member secondary_source_versions : ::Array(AWS::CodeBuild::ProjectSourceVersion), "secondarySourceVersions"

    member environment : AWS::CodeBuild::ProjectEnvironment, "environment"

    # An array of `ProjectFileSystemLocation` objects for a CodeBuild build
    # project. A `ProjectFileSystemLocation` object specifies the
    # `identifier`, `location`, `mountOptions`, `mountPoint`, and `type` of
    # a file system created using Amazon Elastic File System.
    member file_system_locations : ::Array(AWS::CodeBuild::ProjectFileSystemLocation), "fileSystemLocations"

    # How long, in minutes, from 5 to 2160 (36 hours), for CodeBuild to wait
    # before timing out this sandbox if it does not get marked as completed.
    member timeout_in_minutes : ::Int32, "timeoutInMinutes"

    # The number of minutes a sandbox is allowed to be queued before it
    # times out.
    member queued_timeout_in_minutes : ::Int32, "queuedTimeoutInMinutes"

    member vpc_config : AWS::CodeBuild::VpcConfig, "vpcConfig"

    member log_config : AWS::CodeBuild::LogsConfig, "logConfig"

    # The Key Management Service customer master key (CMK) to be used for
    # encrypting the sandbox output artifacts.
    member encryption_key : ::String, "encryptionKey"

    # The name of a service role used for this sandbox.
    member service_role : ::String, "serviceRole"

    # The current session for the sandbox.
    member current_session : AWS::CodeBuild::SandboxSession, "currentSession"

    define_shape_methods
  end

  # Contains information about the sandbox session.
  class SandboxSession
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the sandbox session.
    member id : ::String, "id"

    # The status of the sandbox session.
    member status : ::String, "status"

    # When the sandbox session started, expressed in Unix time format.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # When the sandbox session ended, expressed in Unix time format.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The current phase for the sandbox.
    member current_phase : ::String, "currentPhase"

    # An array of `SandboxSessionPhase` objects.
    member phases : ::Array(AWS::CodeBuild::SandboxSessionPhase), "phases"

    # An identifier for the version of this sandbox's source code.
    member resolved_source_version : ::String, "resolvedSourceVersion"

    member logs : AWS::CodeBuild::LogsLocation, "logs"

    member network_interface : AWS::CodeBuild::NetworkInterface, "networkInterface"

    define_shape_methods
  end

  # Contains information about the sandbox phase.
  class SandboxSessionPhase
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the sandbox phase.
    member phase_type : ::String, "phaseType"

    # The current status of the sandbox phase. Valid values include:
    #
    # FAILED
    #
    # The sandbox phase failed.
    #
    # FAULT
    #
    # The sandbox phase faulted.
    #
    # IN_PROGRESS
    #
    # The sandbox phase is still in progress.
    #
    # STOPPED
    #
    # The sandbox phase stopped.
    #
    # SUCCEEDED
    #
    # The sandbox phase succeeded.
    #
    # TIMED_OUT
    #
    # The sandbox phase timed out.
    member phase_status : (AWS::CodeBuild::StatusType | ::String), "phaseStatus", converter: AWS::CodeBuild::Converters::StatusType

    # When the sandbox phase started, expressed in Unix time format.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # When the sandbox phase ended, expressed in Unix time format.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # How long, in seconds, between the starting and ending times of the
    # sandbox's phase.
    member duration_in_seconds : ::Int64, "durationInSeconds"

    # An array of `PhaseContext` objects.
    member contexts : ::Array(AWS::CodeBuild::PhaseContext), "contexts"

    define_shape_methods
  end

  # The scaling configuration input of a compute fleet.
  class ScalingConfigurationInput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The scaling type for a compute fleet.
    member scaling_type : (AWS::CodeBuild::FleetScalingType | ::String), "scalingType", converter: AWS::CodeBuild::Converters::FleetScalingType

    # A list of `TargetTrackingScalingConfiguration` objects.
    member target_tracking_scaling_configs : ::Array(AWS::CodeBuild::TargetTrackingScalingConfiguration), "targetTrackingScalingConfigs"

    # The maximum number of instances in the ﬂeet when auto-scaling.
    member max_capacity : ::Int32, "maxCapacity"

    define_shape_methods
  end

  # The scaling configuration output of a compute fleet.
  class ScalingConfigurationOutput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The scaling type for a compute fleet.
    member scaling_type : (AWS::CodeBuild::FleetScalingType | ::String), "scalingType", converter: AWS::CodeBuild::Converters::FleetScalingType

    # A list of `TargetTrackingScalingConfiguration` objects.
    member target_tracking_scaling_configs : ::Array(AWS::CodeBuild::TargetTrackingScalingConfiguration), "targetTrackingScalingConfigs"

    # The maximum number of instances in the ﬂeet when auto-scaling.
    member max_capacity : ::Int32, "maxCapacity"

    # The desired number of instances in the ﬂeet when auto-scaling.
    member desired_capacity : ::Int32, "desiredCapacity"

    define_shape_methods
  end

  # Contains configuration information about the scope for a webhook.
  class ScopeConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of either the group, enterprise, or organization that will
    # send webhook events to CodeBuild, depending on the type of webhook.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of scope for a GitHub or GitLab webhook. The scope default is
    # GITHUB_ORGANIZATION.
    member scope : (AWS::CodeBuild::WebhookScopeType | ::String), "scope", converter: AWS::CodeBuild::Converters::WebhookScopeType, required: true

    # The domain of the GitHub Enterprise organization or the GitLab Self
    # Managed group. Note that this parameter is only required if your
    # project's source type is GITHUB_ENTERPRISE or GITLAB_SELF_MANAGED.
    member domain : ::String, "domain"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::ServerType, ServerType,
    {Github, "GITHUB", ""},
    {Bitbucket, "BITBUCKET", ""},
    {GithubEnterprise, "GITHUB_ENTERPRISE", ""},
    {Gitlab, "GITLAB", ""},
    {GitlabSelfManaged, "GITLAB_SELF_MANAGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::SharedResourceSortByType, SharedResourceSortByType,
    {Arn, "ARN", ""},
    {ModifiedTime, "MODIFIED_TIME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::SortOrderType, SortOrderType,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # Information about the authorization settings for CodeBuild to access the
  # source code to be built.
  class SourceAuth
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The authorization type to use. Valid options are OAUTH,
    # CODECONNECTIONS, or SECRETS_MANAGER.
    member type_ : (AWS::CodeBuild::SourceAuthType | ::String), "type", converter: AWS::CodeBuild::Converters::SourceAuthType, required: true

    # The resource value that applies to the specified authorization type.
    member resource : ::String, "resource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::SourceAuthType, SourceAuthType,
    {Oauth, "OAUTH", ""},
    {Codeconnections, "CODECONNECTIONS", ""},
    {SecretsManager, "SECRETS_MANAGER", ""},
  )

  # Information about the credentials for a GitHub, GitHub Enterprise,
  # GitLab, GitLab Self Managed, or Bitbucket repository.
  class SourceCredentialsInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the token.
    member arn : ::String, "arn"

    # The type of source provider. The valid options are GITHUB,
    # GITHUB_ENTERPRISE, GITLAB, GITLAB_SELF_MANAGED, or BITBUCKET.
    member server_type : (AWS::CodeBuild::ServerType | ::String), "serverType", converter: AWS::CodeBuild::Converters::ServerType

    # The type of authentication used by the credentials. Valid options are
    # OAUTH, BASIC_AUTH, PERSONAL_ACCESS_TOKEN, CODECONNECTIONS, or
    # SECRETS_MANAGER.
    member auth_type : (AWS::CodeBuild::AuthType | ::String), "authType", converter: AWS::CodeBuild::Converters::AuthType

    # The connection ARN if your authType is CODECONNECTIONS or
    # SECRETS_MANAGER.
    member resource : ::String, "resource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::SourceType, SourceType,
    {Codecommit, "CODECOMMIT", ""},
    {Codepipeline, "CODEPIPELINE", ""},
    {Github, "GITHUB", ""},
    {Gitlab, "GITLAB", ""},
    {GitlabSelfManaged, "GITLAB_SELF_MANAGED", ""},
    {S3, "S3", ""},
    {Bitbucket, "BITBUCKET", ""},
    {GithubEnterprise, "GITHUB_ENTERPRISE", ""},
    {NoSource, "NO_SOURCE", ""},
  )

  class StartBuildBatchRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the project.
    member project_name : ::String, "projectName", required: true

    # An array of `ProjectSource` objects that override the secondary
    # sources defined in the batch build project.
    member secondary_sources_override : ::Array(AWS::CodeBuild::ProjectSource), "secondarySourcesOverride"

    # An array of `ProjectSourceVersion` objects that override the secondary
    # source versions in the batch build project.
    member secondary_sources_version_override : ::Array(AWS::CodeBuild::ProjectSourceVersion), "secondarySourcesVersionOverride"

    # The version of the batch build input to be built, for this build only.
    # If not specified, the latest version is used. If specified, the
    # contents depends on the source provider:
    #
    # CodeCommit
    #
    # The commit ID, branch, or Git tag to use.
    #
    # GitHub
    #
    # The commit ID, pull request ID, branch name, or tag name that
    # corresponds to the version of the source code you want to build. If a
    # pull request ID is specified, it must use the format
    # `pr/pull-request-ID` (for example `pr/25`). If a branch name is
    # specified, the branch's HEAD commit ID is used. If not specified, the
    # default branch's HEAD commit ID is used.
    #
    # Bitbucket
    #
    # The commit ID, branch name, or tag name that corresponds to the
    # version of the source code you want to build. If a branch name is
    # specified, the branch's HEAD commit ID is used. If not specified, the
    # default branch's HEAD commit ID is used.
    #
    # Amazon S3
    #
    # The version ID of the object that represents the build input ZIP file
    # to use.
    #
    # If `sourceVersion` is specified at the project level, then this
    # `sourceVersion` (at the build level) takes precedence.
    #
    # For more information, see [Source Version Sample with
    # CodeBuild](https://docs.aws.amazon.com/codebuild/latest/userguide/sample-source-version.html)
    # in the *CodeBuild User Guide*.
    member source_version : ::String, "sourceVersion"

    # An array of `ProjectArtifacts` objects that contains information about
    # the build output artifact overrides for the build project.
    member artifacts_override : AWS::CodeBuild::ProjectArtifacts, "artifactsOverride"

    # An array of `ProjectArtifacts` objects that override the secondary
    # artifacts defined in the batch build project.
    member secondary_artifacts_override : ::Array(AWS::CodeBuild::ProjectArtifacts), "secondaryArtifactsOverride"

    # An array of `EnvironmentVariable` objects that override, or add to,
    # the environment variables defined in the batch build project.
    member environment_variables_override : ::Array(AWS::CodeBuild::EnvironmentVariable), "environmentVariablesOverride"

    # The source input type that overrides the source input defined in the
    # batch build project.
    member source_type_override : (AWS::CodeBuild::SourceType | ::String), "sourceTypeOverride", converter: AWS::CodeBuild::Converters::SourceType

    # A location that overrides, for this batch build, the source location
    # defined in the batch build project.
    member source_location_override : ::String, "sourceLocationOverride"

    # A `SourceAuth` object that overrides the one defined in the batch
    # build project. This override applies only if the build project's
    # source is BitBucket or GitHub.
    member source_auth_override : AWS::CodeBuild::SourceAuth, "sourceAuthOverride"

    # The user-defined depth of history, with a minimum value of 0, that
    # overrides, for this batch build only, any previous depth of history
    # defined in the batch build project.
    member git_clone_depth_override : ::Int32, "gitCloneDepthOverride"

    # A `GitSubmodulesConfig` object that overrides the Git submodules
    # configuration for this batch build.
    member git_submodules_config_override : AWS::CodeBuild::GitSubmodulesConfig, "gitSubmodulesConfigOverride"

    # A buildspec file declaration that overrides, for this build only, the
    # latest one already defined in the build project.
    #
    # If this value is set, it can be either an inline buildspec definition,
    # the path to an alternate buildspec file relative to the value of the
    # built-in `CODEBUILD_SRC_DIR` environment variable, or the path to an
    # S3 bucket. The bucket must be in the same Amazon Web Services Region
    # as the build project. Specify the buildspec file using its ARN (for
    # example, `arn:aws:s3:::my-codebuild-sample2/buildspec.yml`). If this
    # value is not provided or is set to an empty string, the source code
    # must contain a buildspec file in its root directory. For more
    # information, see [Buildspec File Name and Storage
    # Location](https://docs.aws.amazon.com/codebuild/latest/userguide/build-spec-ref.html#build-spec-ref-name-storage).
    member buildspec_override : ::String, "buildspecOverride"

    # Enable this flag to override the insecure SSL setting that is
    # specified in the batch build project. The insecure SSL setting
    # determines whether to ignore SSL warnings while connecting to the
    # project source code. This override applies only if the build's source
    # is GitHub Enterprise.
    member insecure_ssl_override : ::Bool, "insecureSslOverride"

    # Set to `true` to report to your source provider the status of a batch
    # build's start and completion. If you use this option with a source
    # provider other than GitHub, GitHub Enterprise, or Bitbucket, an
    # `invalidInputException` is thrown.
    #
    # **Note:**
    #
    # The status of a build triggered by a webhook is always reported to
    # your source provider.
    member report_build_batch_status_override : ::Bool, "reportBuildBatchStatusOverride"

    # A container type for this batch build that overrides the one specified
    # in the batch build project.
    member environment_type_override : (AWS::CodeBuild::EnvironmentType | ::String), "environmentTypeOverride", converter: AWS::CodeBuild::Converters::EnvironmentType

    # The name of an image for this batch build that overrides the one
    # specified in the batch build project.
    member image_override : ::String, "imageOverride"

    # The name of a compute type for this batch build that overrides the one
    # specified in the batch build project.
    member compute_type_override : (AWS::CodeBuild::ComputeType | ::String), "computeTypeOverride", converter: AWS::CodeBuild::Converters::ComputeType

    # The name of a certificate for this batch build that overrides the one
    # specified in the batch build project.
    member certificate_override : ::String, "certificateOverride"

    # A `ProjectCache` object that specifies cache overrides.
    member cache_override : AWS::CodeBuild::ProjectCache, "cacheOverride"

    # The name of a service role for this batch build that overrides the one
    # specified in the batch build project.
    member service_role_override : ::String, "serviceRoleOverride"

    # Enable this flag to override privileged mode in the batch build
    # project.
    member privileged_mode_override : ::Bool, "privilegedModeOverride"

    # Overrides the build timeout specified in the batch build project.
    member build_timeout_in_minutes_override : ::Int32, "buildTimeoutInMinutesOverride"

    # The number of minutes a batch build is allowed to be queued before it
    # times out.
    member queued_timeout_in_minutes_override : ::Int32, "queuedTimeoutInMinutesOverride"

    # The Key Management Service customer master key (CMK) that overrides
    # the one specified in the batch build project. The CMK key encrypts the
    # build output artifacts.
    #
    # **Note:**
    #
    # You can use a cross-account KMS key to encrypt the build output
    # artifacts if your service role has permission to that key.
    #
    # You can specify either the Amazon Resource Name (ARN) of the CMK or,
    # if available, the CMK's alias (using the format `alias/`).
    member encryption_key_override : ::String, "encryptionKeyOverride"

    # A unique, case sensitive identifier you provide to ensure the
    # idempotency of the `StartBuildBatch` request. The token is included in
    # the `StartBuildBatch` request and is valid for five minutes. If you
    # repeat the `StartBuildBatch` request with the same token, but change a
    # parameter, CodeBuild returns a parameter mismatch error.
    member idempotency_token : ::String, "idempotencyToken"

    # A `LogsConfig` object that override the log settings defined in the
    # batch build project.
    member logs_config_override : AWS::CodeBuild::LogsConfig, "logsConfigOverride"

    # A `RegistryCredential` object that overrides credentials for access to
    # a private registry.
    member registry_credential_override : AWS::CodeBuild::RegistryCredential, "registryCredentialOverride"

    # The type of credentials CodeBuild uses to pull images in your batch
    # build. There are two valid values:
    #
    # CODEBUILD
    #
    # Specifies that CodeBuild uses its own credentials. This requires that
    # you modify your ECR repository policy to trust CodeBuild's service
    # principal.
    #
    # SERVICE_ROLE
    #
    # Specifies that CodeBuild uses your build project's service role.
    #
    # When using a cross-account or private registry image, you must use
    # `SERVICE_ROLE` credentials. When using an CodeBuild curated image, you
    # must use `CODEBUILD` credentials.
    member image_pull_credentials_type_override : (AWS::CodeBuild::ImagePullCredentialsType | ::String), "imagePullCredentialsTypeOverride", converter: AWS::CodeBuild::Converters::ImagePullCredentialsType

    # A `BuildBatchConfigOverride` object that contains batch build
    # configuration overrides.
    member build_batch_config_override : AWS::CodeBuild::ProjectBuildBatchConfig, "buildBatchConfigOverride"

    # Specifies if session debugging is enabled for this batch build. For
    # more information, see [Viewing a running build in Session
    # Manager](https://docs.aws.amazon.com/codebuild/latest/userguide/session-manager.html).
    # Batch session debugging is not supported for matrix batch builds.
    member debug_session_enabled : ::Bool, "debugSessionEnabled"

    define_shape_methods
  end

  class StartBuildBatchResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A `BuildBatch` object that contains information about the batch build.
    member build_batch : AWS::CodeBuild::BuildBatch, "buildBatch"

    define_shape_methods
  end

  class StartBuildRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the CodeBuild build project to start running a build.
    member project_name : ::String, "projectName", required: true

    # An array of `ProjectSource` objects.
    member secondary_sources_override : ::Array(AWS::CodeBuild::ProjectSource), "secondarySourcesOverride"

    # An array of `ProjectSourceVersion` objects that specify one or more
    # versions of the project's secondary sources to be used for this build
    # only.
    member secondary_sources_version_override : ::Array(AWS::CodeBuild::ProjectSourceVersion), "secondarySourcesVersionOverride"

    # The version of the build input to be built, for this build only. If
    # not specified, the latest version is used. If specified, the contents
    # depends on the source provider:
    #
    # CodeCommit
    #
    # The commit ID, branch, or Git tag to use.
    #
    # GitHub
    #
    # The commit ID, pull request ID, branch name, or tag name that
    # corresponds to the version of the source code you want to build. If a
    # pull request ID is specified, it must use the format
    # `pr/pull-request-ID` (for example `pr/25`). If a branch name is
    # specified, the branch's HEAD commit ID is used. If not specified, the
    # default branch's HEAD commit ID is used.
    #
    # GitLab
    #
    # The commit ID, branch, or Git tag to use.
    #
    # Bitbucket
    #
    # The commit ID, branch name, or tag name that corresponds to the
    # version of the source code you want to build. If a branch name is
    # specified, the branch's HEAD commit ID is used. If not specified, the
    # default branch's HEAD commit ID is used.
    #
    # Amazon S3
    #
    # The version ID of the object that represents the build input ZIP file
    # to use.
    #
    # If `sourceVersion` is specified at the project level, then this
    # `sourceVersion` (at the build level) takes precedence.
    #
    # For more information, see [Source Version Sample with
    # CodeBuild](https://docs.aws.amazon.com/codebuild/latest/userguide/sample-source-version.html)
    # in the *CodeBuild User Guide*.
    member source_version : ::String, "sourceVersion"

    # Build output artifact settings that override, for this build only, the
    # latest ones already defined in the build project.
    member artifacts_override : AWS::CodeBuild::ProjectArtifacts, "artifactsOverride"

    # An array of `ProjectArtifacts` objects.
    member secondary_artifacts_override : ::Array(AWS::CodeBuild::ProjectArtifacts), "secondaryArtifactsOverride"

    # A set of environment variables that overrides, for this build only,
    # the latest ones already defined in the build project.
    member environment_variables_override : ::Array(AWS::CodeBuild::EnvironmentVariable), "environmentVariablesOverride"

    # A source input type, for this build, that overrides the source input
    # defined in the build project.
    member source_type_override : (AWS::CodeBuild::SourceType | ::String), "sourceTypeOverride", converter: AWS::CodeBuild::Converters::SourceType

    # A location that overrides, for this build, the source location for the
    # one defined in the build project.
    member source_location_override : ::String, "sourceLocationOverride"

    # An authorization type for this build that overrides the one defined in
    # the build project. This override applies only if the build project's
    # source is BitBucket, GitHub, GitLab, or GitLab Self Managed.
    member source_auth_override : AWS::CodeBuild::SourceAuth, "sourceAuthOverride"

    # The user-defined depth of history, with a minimum value of 0, that
    # overrides, for this build only, any previous depth of history defined
    # in the build project.
    member git_clone_depth_override : ::Int32, "gitCloneDepthOverride"

    # Information about the Git submodules configuration for this build of
    # an CodeBuild build project.
    member git_submodules_config_override : AWS::CodeBuild::GitSubmodulesConfig, "gitSubmodulesConfigOverride"

    # A buildspec file declaration that overrides the latest one defined in
    # the build project, for this build only. The buildspec defined on the
    # project is not changed.
    #
    # If this value is set, it can be either an inline buildspec definition,
    # the path to an alternate buildspec file relative to the value of the
    # built-in `CODEBUILD_SRC_DIR` environment variable, or the path to an
    # S3 bucket. The bucket must be in the same Amazon Web Services Region
    # as the build project. Specify the buildspec file using its ARN (for
    # example, `arn:aws:s3:::my-codebuild-sample2/buildspec.yml`). If this
    # value is not provided or is set to an empty string, the source code
    # must contain a buildspec file in its root directory. For more
    # information, see [Buildspec File Name and Storage
    # Location](https://docs.aws.amazon.com/codebuild/latest/userguide/build-spec-ref.html#build-spec-ref-name-storage).
    #
    # **Note:**
    #
    # Since this property allows you to change the build commands that will
    # run in the container, you should note that an IAM principal with the
    # ability to call this API and set this parameter can override the
    # default settings. Moreover, we encourage that you use a trustworthy
    # buildspec location like a file in your source repository or a Amazon
    # S3 bucket. Alternatively, you can restrict overrides to the buildspec
    # by using a condition key: [Prevent unauthorized modifications to
    # project
    # buildspec](https://docs.aws.amazon.com/codebuild/latest/userguide/action-context-keys.html#action-context-keys-example-overridebuildspec.html).
    member buildspec_override : ::String, "buildspecOverride"

    # Enable this flag to override the insecure SSL setting that is
    # specified in the build project. The insecure SSL setting determines
    # whether to ignore SSL warnings while connecting to the project source
    # code. This override applies only if the build's source is GitHub
    # Enterprise.
    member insecure_ssl_override : ::Bool, "insecureSslOverride"

    # Set to true to report to your source provider the status of a build's
    # start and completion. If you use this option with a source provider
    # other than GitHub, GitHub Enterprise, GitLab, GitLab Self Managed, or
    # Bitbucket, an `invalidInputException` is thrown.
    #
    # To be able to report the build status to the source provider, the user
    # associated with the source provider must have write access to the
    # repo. If the user does not have write access, the build status cannot
    # be updated. For more information, see [Source provider
    # access](https://docs.aws.amazon.com/codebuild/latest/userguide/access-tokens.html)
    # in the *CodeBuild User Guide*.
    #
    # **Note:**
    #
    # The status of a build triggered by a webhook is always reported to
    # your source provider.
    member report_build_status_override : ::Bool, "reportBuildStatusOverride"

    # Contains information that defines how the build project reports the
    # build status to the source provider. This option is only used when the
    # source provider is `GITHUB`, `GITHUB_ENTERPRISE`, or `BITBUCKET`.
    member build_status_config_override : AWS::CodeBuild::BuildStatusConfig, "buildStatusConfigOverride"

    # A container type for this build that overrides the one specified in
    # the build project.
    member environment_type_override : (AWS::CodeBuild::EnvironmentType | ::String), "environmentTypeOverride", converter: AWS::CodeBuild::Converters::EnvironmentType

    # The name of an image for this build that overrides the one specified
    # in the build project.
    member image_override : ::String, "imageOverride"

    # The name of a compute type for this build that overrides the one
    # specified in the build project.
    member compute_type_override : (AWS::CodeBuild::ComputeType | ::String), "computeTypeOverride", converter: AWS::CodeBuild::Converters::ComputeType

    # The name of a certificate for this build that overrides the one
    # specified in the build project.
    member certificate_override : ::String, "certificateOverride"

    # A ProjectCache object specified for this build that overrides the one
    # defined in the build project.
    member cache_override : AWS::CodeBuild::ProjectCache, "cacheOverride"

    # The name of a service role for this build that overrides the one
    # specified in the build project.
    member service_role_override : ::String, "serviceRoleOverride"

    # Enable this flag to override privileged mode in the build project.
    member privileged_mode_override : ::Bool, "privilegedModeOverride"

    # The number of build timeout minutes, from 5 to 2160 (36 hours), that
    # overrides, for this build only, the latest setting already defined in
    # the build project.
    member timeout_in_minutes_override : ::Int32, "timeoutInMinutesOverride"

    # The number of minutes a build is allowed to be queued before it times
    # out.
    member queued_timeout_in_minutes_override : ::Int32, "queuedTimeoutInMinutesOverride"

    # The Key Management Service customer master key (CMK) that overrides
    # the one specified in the build project. The CMK key encrypts the build
    # output artifacts.
    #
    # **Note:**
    #
    # You can use a cross-account KMS key to encrypt the build output
    # artifacts if your service role has permission to that key.
    #
    # You can specify either the Amazon Resource Name (ARN) of the CMK or,
    # if available, the CMK's alias (using the format `alias/`).
    member encryption_key_override : ::String, "encryptionKeyOverride"

    # A unique, case sensitive identifier you provide to ensure the
    # idempotency of the StartBuild request. The token is included in the
    # StartBuild request and is valid for 5 minutes. If you repeat the
    # StartBuild request with the same token, but change a parameter,
    # CodeBuild returns a parameter mismatch error.
    member idempotency_token : ::String, "idempotencyToken"

    # Log settings for this build that override the log settings defined in
    # the build project.
    member logs_config_override : AWS::CodeBuild::LogsConfig, "logsConfigOverride"

    # The credentials for access to a private registry.
    member registry_credential_override : AWS::CodeBuild::RegistryCredential, "registryCredentialOverride"

    # The type of credentials CodeBuild uses to pull images in your build.
    # There are two valid values:
    #
    # CODEBUILD
    #
    # Specifies that CodeBuild uses its own credentials. This requires that
    # you modify your ECR repository policy to trust CodeBuild's service
    # principal.
    #
    # SERVICE_ROLE
    #
    # Specifies that CodeBuild uses your build project's service role.
    #
    # When using a cross-account or private registry image, you must use
    # `SERVICE_ROLE` credentials. When using an CodeBuild curated image, you
    # must use `CODEBUILD` credentials.
    member image_pull_credentials_type_override : (AWS::CodeBuild::ImagePullCredentialsType | ::String), "imagePullCredentialsTypeOverride", converter: AWS::CodeBuild::Converters::ImagePullCredentialsType

    # Specifies if session debugging is enabled for this build. For more
    # information, see [Viewing a running build in Session
    # Manager](https://docs.aws.amazon.com/codebuild/latest/userguide/session-manager.html).
    member debug_session_enabled : ::Bool, "debugSessionEnabled"

    # A ProjectFleet object specified for this build that overrides the one
    # defined in the build project.
    member fleet_override : AWS::CodeBuild::ProjectFleet, "fleetOverride"

    # The maximum number of additional automatic retries after a failed
    # build. For example, if the auto-retry limit is set to 2, CodeBuild
    # will call the `RetryBuild` API to automatically retry your build for
    # up to 2 additional times.
    member auto_retry_limit_override : ::Int32, "autoRetryLimitOverride"

    # The host operating system kernel for this build that overrides the one
    # specified in the build project.
    member host_kernel_override : (AWS::CodeBuild::HostKernel | ::String), "hostKernelOverride", converter: AWS::CodeBuild::Converters::HostKernel

    define_shape_methods
  end

  class StartBuildResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the build to be run.
    member build : AWS::CodeBuild::Build, "build"

    define_shape_methods
  end

  class StartCommandExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A `sandboxId` or `sandboxArn`.
    member sandbox_id : ::String, "sandboxId", required: true

    # **Required.**
    # The command that needs to be executed.
    member command : ::String, "command", required: true

    # The command type.
    member type_ : (AWS::CodeBuild::CommandType | ::String), "type", converter: AWS::CodeBuild::Converters::CommandType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sandbox_id="
      @sandbox_id.inspect(io)
      io << ", command="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  class StartCommandExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the requested command executions.
    member command_execution : AWS::CodeBuild::CommandExecution, "commandExecution"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " command_execution="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartSandboxConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A `sandboxId` or `sandboxArn`.
    member sandbox_id : ::String, "sandboxId", required: true

    define_shape_methods
  end

  class StartSandboxConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the Session Manager session.
    member ssm_session : AWS::CodeBuild::SSMSession, "ssmSession"

    define_shape_methods
  end

  class StartSandboxRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The CodeBuild project name.
    member project_name : ::String, "projectName"

    # A unique client token.
    member idempotency_token : ::String, "idempotencyToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " project_name="
      @project_name.inspect(io)
      io << ", idempotency_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartSandboxResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the requested sandbox.
    member sandbox : AWS::CodeBuild::Sandbox, "sandbox"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::StatusType, StatusType,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Fault, "FAULT", ""},
    {TimedOut, "TIMED_OUT", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Stopped, "STOPPED", ""},
  )

  class StopBuildBatchRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the batch build to stop.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class StopBuildBatchResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member build_batch : AWS::CodeBuild::BuildBatch, "buildBatch"

    define_shape_methods
  end

  class StopBuildRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the build.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class StopBuildResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the build.
    member build : AWS::CodeBuild::Build, "build"

    define_shape_methods
  end

  class StopSandboxRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the requested sandbox ID.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class StopSandboxResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the requested sandbox.
    member sandbox : AWS::CodeBuild::Sandbox, "sandbox"

    define_shape_methods
  end

  # A tag, consisting of a key and a value.
  #
  # This tag is available for use by Amazon Web Services services that
  # support tags in CodeBuild.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tag's key.
    member key : ::String, "key"

    # The tag's value.
    member value : ::String, "value"

    define_shape_methods
  end

  # Defines when a new instance is auto-scaled into the compute fleet.
  class TargetTrackingScalingConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The metric type to determine auto-scaling.
    member metric_type : (AWS::CodeBuild::FleetScalingMetricType | ::String), "metricType", converter: AWS::CodeBuild::Converters::FleetScalingMetricType

    # The value of `metricType` when to start scaling.
    member target_value : ::Float64, "targetValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Information about a test case created using a framework such as NUnit or
  # Cucumber. A test case might be a unit test or a configuration test.
  class TestCase
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the report to which the test case belongs.
    member report_arn : ::String, "reportArn"

    # The path to the raw data file that contains the test result.
    member test_raw_data_path : ::String, "testRawDataPath"

    # A string that is applied to a series of related test cases. CodeBuild
    # generates the prefix. The prefix depends on the framework used to
    # generate the tests.
    member prefix : ::String, "prefix"

    # The name of the test case.
    member name : ::String, "name"

    # The status returned by the test case after it was run. Valid statuses
    # are `SUCCEEDED`, `FAILED`, `ERROR`, `SKIPPED`, and `UNKNOWN`.
    member status : ::String, "status"

    # The number of nanoseconds it took to run this test case.
    member duration_in_nano_seconds : ::Int64, "durationInNanoSeconds"

    # A message associated with a test case. For example, an error message
    # or stack trace.
    member message : ::String, "message"

    # The date and time a test case expires. A test case expires 30 days
    # after it is created. An expired test case is not available to view in
    # CodeBuild.
    member expired : ::Time, "expired", converter: AWS::JSON::EpochSecondsConverter

    # The name of the test suite that the test case is a part of.
    member test_suite_name : ::String, "testSuiteName"

    define_shape_methods
  end

  # A filter used to return specific types of test cases. In order to pass
  # the filter, the report must meet all of the filter properties.
  class TestCaseFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status used to filter test cases. A `TestCaseFilter` can have one
    # status. Valid values are:
    #
    # - `SUCCEEDED`
    # - `FAILED`
    # - `ERROR`
    # - `SKIPPED`
    # - `UNKNOWN`
    member status : ::String, "status"

    # A keyword that is used to filter on the `name` or the `prefix` of the
    # test cases. Only test cases where the keyword is a substring of the
    # `name` or the `prefix` will be returned.
    member keyword : ::String, "keyword"

    define_shape_methods
  end

  # Information about a test report.
  class TestReportSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The number of test cases in this `TestReportSummary`. The total
    # includes truncated test cases.
    member total : ::Int32, "total", required: true

    # **Required.**
    # A map that contains the number of each type of status returned by the
    # test results in this `TestReportSummary`.
    member status_counts : ::Hash(::String, ::Int32), "statusCounts", required: true

    # **Required.**
    # The number of nanoseconds it took to run all of the test cases in this
    # report.
    member duration_in_nano_seconds : ::Int64, "durationInNanoSeconds", required: true

    define_shape_methods
  end

  class UpdateFleetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the compute fleet.
    member arn : ::String, "arn", required: true

    # The initial number of machines allocated to the compute ﬂeet, which
    # deﬁnes the number of builds that can run in parallel.
    member base_capacity : ::Int32, "baseCapacity"

    # The environment type of the compute fleet.
    #
    # - The environment type `ARM_CONTAINER` is available only in regions US
    #   East (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland),
    #   Asia Pacific (Mumbai), Asia Pacific (Tokyo), Asia Pacific
    #   (Singapore), Asia Pacific (Sydney), EU (Frankfurt), and South
    #   America (São Paulo).
    # - The environment type `ARM_EC2` is available only in regions US East
    #   (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland), EU
    #   (Frankfurt), Asia Pacific (Tokyo), Asia Pacific (Singapore), Asia
    #   Pacific (Sydney), South America (São Paulo), and Asia Pacific
    #   (Mumbai).
    # - The environment type `LINUX_CONTAINER` is available only in regions
    #   US East (N. Virginia), US East (Ohio), US West (Oregon), EU
    #   (Ireland), EU (Frankfurt), Asia Pacific (Tokyo), Asia Pacific
    #   (Singapore), Asia Pacific (Sydney), South America (São Paulo), and
    #   Asia Pacific (Mumbai).
    # - The environment type `LINUX_EC2` is available only in regions US
    #   East (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland),
    #   EU (Frankfurt), Asia Pacific (Tokyo), Asia Pacific (Singapore), Asia
    #   Pacific (Sydney), South America (São Paulo), and Asia Pacific
    #   (Mumbai).
    # - The environment type `LINUX_GPU_CONTAINER` is available only in
    #   regions US East (N. Virginia), US East (Ohio), US West (Oregon), EU
    #   (Ireland), EU (Frankfurt), Asia Pacific (Tokyo), and Asia Pacific
    #   (Sydney).
    # - The environment type `MAC_ARM` is available for Medium fleets only
    #   in regions US East (N. Virginia), US East (Ohio), US West (Oregon),
    #   Asia Pacific (Sydney), and EU (Frankfurt)
    # - The environment type `MAC_ARM` is available for Large fleets only in
    #   regions US East (N. Virginia), US East (Ohio), US West (Oregon), and
    #   Asia Pacific (Sydney).
    # - The environment type `WINDOWS_EC2` is available only in regions US
    #   East (N. Virginia), US East (Ohio), US West (Oregon), EU (Ireland),
    #   EU (Frankfurt), Asia Pacific (Tokyo), Asia Pacific (Singapore), Asia
    #   Pacific (Sydney), South America (São Paulo), and Asia Pacific
    #   (Mumbai).
    # - The environment type `WINDOWS_SERVER_2019_CONTAINER` is available
    #   only in regions US East (N. Virginia), US East (Ohio), US West
    #   (Oregon), Asia Pacific (Sydney), Asia Pacific (Tokyo), Asia Pacific
    #   (Mumbai) and EU (Ireland).
    # - The environment type `WINDOWS_SERVER_2022_CONTAINER` is available
    #   only in regions US East (N. Virginia), US East (Ohio), US West
    #   (Oregon), EU (Ireland), EU (Frankfurt), Asia Pacific (Sydney), Asia
    #   Pacific (Singapore), Asia Pacific (Tokyo), South America (São
    #   Paulo) and Asia Pacific (Mumbai).
    #
    # For more information, see [Build environment compute
    # types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html)
    # in the *CodeBuild user guide*.
    member environment_type : (AWS::CodeBuild::EnvironmentType | ::String), "environmentType", converter: AWS::CodeBuild::Converters::EnvironmentType

    # Information about the compute resources the compute fleet uses.
    # Available values include:
    #
    # - `ATTRIBUTE_BASED_COMPUTE`: Specify the amount of vCPUs, memory, disk
    #   space, and the type of machine. If you use
    #   `ATTRIBUTE_BASED_COMPUTE`, you must define your attributes by using
    #   `computeConfiguration`. CodeBuild will select the cheapest instance
    #   that satisfies your specified attributes. For more information, see
    #   [Reserved capacity environment
    #   types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment-reserved-capacity.types)
    #   in the *CodeBuild User Guide*.
    # - `CUSTOM_INSTANCE_TYPE`: Specify the instance type for your compute
    #   fleet. For a list of supported instance types, see [Supported
    #   instance
    #   families](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment-reserved-capacity.instance-types)
    #   in the *CodeBuild User Guide*.
    # - `BUILD_GENERAL1_SMALL`: Use up to 4 GiB memory and 2 vCPUs for
    #   builds.
    # - `BUILD_GENERAL1_MEDIUM`: Use up to 8 GiB memory and 4 vCPUs for
    #   builds.
    # - `BUILD_GENERAL1_LARGE`: Use up to 16 GiB memory and 8 vCPUs for
    #   builds, depending on your environment type.
    # - `BUILD_GENERAL1_XLARGE`: Use up to 72 GiB memory and 36 vCPUs for
    #   builds, depending on your environment type.
    # - `BUILD_GENERAL1_2XLARGE`: Use up to 144 GiB memory, 72 vCPUs, and
    #   824 GB of SSD storage for builds. This compute type supports Docker
    #   images up to 100 GB uncompressed.
    # - `BUILD_LAMBDA_1GB`: Use up to 1 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_2GB`: Use up to 2 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_4GB`: Use up to 4 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_8GB`: Use up to 8 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    # - `BUILD_LAMBDA_10GB`: Use up to 10 GiB memory for builds. Only
    #   available for environment type `LINUX_LAMBDA_CONTAINER` and
    #   `ARM_LAMBDA_CONTAINER`.
    #
    # If you use `BUILD_GENERAL1_SMALL`:
    #
    # - For environment type `LINUX_CONTAINER`, you can use up to 4 GiB
    #   memory and 2 vCPUs for builds.
    # - For environment type `LINUX_GPU_CONTAINER`, you can use up to 16 GiB
    #   memory, 4 vCPUs, and 1 NVIDIA A10G Tensor Core GPU for builds.
    # - For environment type `ARM_CONTAINER`, you can use up to 4 GiB memory
    #   and 2 vCPUs on ARM-based processors for builds.
    #
    # If you use `BUILD_GENERAL1_LARGE`:
    #
    # - For environment type `LINUX_CONTAINER`, you can use up to 16 GiB
    #   memory and 8 vCPUs for builds.
    # - For environment type `LINUX_GPU_CONTAINER`, you can use up to 255
    #   GiB memory, 32 vCPUs, and 4 NVIDIA Tesla V100 GPUs for builds.
    # - For environment type `ARM_CONTAINER`, you can use up to 16 GiB
    #   memory and 8 vCPUs on ARM-based processors for builds.
    #
    # For more information, see [On-demand environment
    # types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment.types)
    # in the *CodeBuild User Guide.*
    member compute_type : (AWS::CodeBuild::ComputeType | ::String), "computeType", converter: AWS::CodeBuild::Converters::ComputeType

    # The compute configuration of the compute fleet. This is only required
    # if `computeType` is set to `ATTRIBUTE_BASED_COMPUTE` or
    # `CUSTOM_INSTANCE_TYPE`.
    member compute_configuration : AWS::CodeBuild::ComputeConfiguration, "computeConfiguration"

    # The scaling configuration of the compute fleet.
    member scaling_configuration : AWS::CodeBuild::ScalingConfigurationInput, "scalingConfiguration"

    # The compute fleet overflow behavior.
    #
    # - For overflow behavior `QUEUE`, your overflow builds need to wait on
    #   the existing fleet instance to become available.
    # - For overflow behavior `ON_DEMAND`, your overflow builds run on
    #   CodeBuild on-demand. If you choose to set your overflow behavior to
    #   on-demand while creating a VPC-connected fleet, make sure that you
    #   add the required VPC permissions to your project service role. For
    #   more information, see [Example policy statement to allow CodeBuild
    #   access to Amazon Web Services services required to create a VPC
    #   network
    #   interface](https://docs.aws.amazon.com/codebuild/latest/userguide/auth-and-access-control-iam-identity-based-access-control.html#customer-managed-policies-example-create-vpc-network-interface).
    member overflow_behavior : (AWS::CodeBuild::FleetOverflowBehavior | ::String), "overflowBehavior", converter: AWS::CodeBuild::Converters::FleetOverflowBehavior

    member vpc_config : AWS::CodeBuild::VpcConfig, "vpcConfig"

    # The proxy configuration of the compute fleet.
    member proxy_configuration : AWS::CodeBuild::ProxyConfiguration, "proxyConfiguration"

    # The Amazon Machine Image (AMI) of the compute fleet.
    member image_id : ::String, "imageId"

    # The service role associated with the compute fleet. For more
    # information, see [Allow a user to add a permission policy for a fleet
    # service
    # role](https://docs.aws.amazon.com/codebuild/latest/userguide/auth-and-access-control-iam-identity-based-access-control.html#customer-managed-policies-example-permission-policy-fleet-service-role.html)
    # in the *CodeBuild User Guide*.
    member fleet_service_role : ::String, "fleetServiceRole"

    # A list of tag key and value pairs associated with this compute fleet.
    #
    # These tags are available for use by Amazon Web Services services that
    # support CodeBuild build project tags.
    member tags : ::Array(AWS::CodeBuild::Tag), "tags"

    define_shape_methods
  end

  class UpdateFleetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A `Fleet` object.
    member fleet : AWS::CodeBuild::Fleet, "fleet"

    define_shape_methods
  end

  class UpdateProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the build project.
    #
    # **Note:**
    #
    # You cannot change a build project's name.
    member name : ::String, "name", required: true

    # A new or replacement description of the build project.
    member description : ::String, "description"

    # Information to be changed about the build input source code for the
    # build project.
    member source : AWS::CodeBuild::ProjectSource, "source"

    # An array of `ProjectSource` objects.
    member secondary_sources : ::Array(AWS::CodeBuild::ProjectSource), "secondarySources"

    # A version of the build input to be built for this project. If not
    # specified, the latest version is used. If specified, it must be one
    # of:
    #
    # - For CodeCommit: the commit ID, branch, or Git tag to use.
    # - For GitHub: the commit ID, pull request ID, branch name, or tag name
    #   that corresponds to the version of the source code you want to
    #   build. If a pull request ID is specified, it must use the format
    #   `pr/pull-request-ID` (for example `pr/25`). If a branch name is
    #   specified, the branch's HEAD commit ID is used. If not specified,
    #   the default branch's HEAD commit ID is used.
    # - For GitLab: the commit ID, branch, or Git tag to use.
    # - For Bitbucket: the commit ID, branch name, or tag name that
    #   corresponds to the version of the source code you want to build. If
    #   a branch name is specified, the branch's HEAD commit ID is used. If
    #   not specified, the default branch's HEAD commit ID is used.
    # - For Amazon S3: the version ID of the object that represents the
    #   build input ZIP file to use.
    #
    # If `sourceVersion` is specified at the build level, then that version
    # takes precedence over this `sourceVersion` (at the project level).
    #
    # For more information, see [Source Version Sample with
    # CodeBuild](https://docs.aws.amazon.com/codebuild/latest/userguide/sample-source-version.html)
    # in the *CodeBuild User Guide*.
    member source_version : ::String, "sourceVersion"

    # An array of `ProjectSourceVersion` objects. If
    # `secondarySourceVersions` is specified at the build level, then they
    # take over these `secondarySourceVersions` (at the project level).
    member secondary_source_versions : ::Array(AWS::CodeBuild::ProjectSourceVersion), "secondarySourceVersions"

    # Information to be changed about the build output artifacts for the
    # build project.
    member artifacts : AWS::CodeBuild::ProjectArtifacts, "artifacts"

    # An array of `ProjectArtifact` objects.
    member secondary_artifacts : ::Array(AWS::CodeBuild::ProjectArtifacts), "secondaryArtifacts"

    # Stores recently used information so that it can be quickly accessed at
    # a later time.
    member cache : AWS::CodeBuild::ProjectCache, "cache"

    # Information to be changed about the build environment for the build
    # project.
    member environment : AWS::CodeBuild::ProjectEnvironment, "environment"

    # The replacement ARN of the IAM role that enables CodeBuild to interact
    # with dependent Amazon Web Services services on behalf of the Amazon
    # Web Services account.
    member service_role : ::String, "serviceRole"

    # The replacement value in minutes, from 5 to 2160 (36 hours), for
    # CodeBuild to wait before timing out any related build that did not get
    # marked as completed.
    member timeout_in_minutes : ::Int32, "timeoutInMinutes"

    # The number of minutes a build is allowed to be queued before it times
    # out.
    member queued_timeout_in_minutes : ::Int32, "queuedTimeoutInMinutes"

    # The Key Management Service customer master key (CMK) to be used for
    # encrypting the build output artifacts.
    #
    # **Note:**
    #
    # You can use a cross-account KMS key to encrypt the build output
    # artifacts if your service role has permission to that key.
    #
    # You can specify either the Amazon Resource Name (ARN) of the CMK or,
    # if available, the CMK's alias (using the format `alias/`).
    member encryption_key : ::String, "encryptionKey"

    # An updated list of tag key and value pairs associated with this build
    # project.
    #
    # These tags are available for use by Amazon Web Services services that
    # support CodeBuild build project tags.
    member tags : ::Array(AWS::CodeBuild::Tag), "tags"

    # VpcConfig enables CodeBuild to access resources in an Amazon VPC.
    member vpc_config : AWS::CodeBuild::VpcConfig, "vpcConfig"

    # Set this to true to generate a publicly accessible URL for your
    # project's build badge.
    member badge_enabled : ::Bool, "badgeEnabled"

    # Information about logs for the build project. A project can create
    # logs in CloudWatch Logs, logs in an S3 bucket, or both.
    member logs_config : AWS::CodeBuild::LogsConfig, "logsConfig"

    # An array of `ProjectFileSystemLocation` objects for a CodeBuild build
    # project. A `ProjectFileSystemLocation` object specifies the
    # `identifier`, `location`, `mountOptions`, `mountPoint`, and `type` of
    # a file system created using Amazon Elastic File System.
    member file_system_locations : ::Array(AWS::CodeBuild::ProjectFileSystemLocation), "fileSystemLocations"

    member build_batch_config : AWS::CodeBuild::ProjectBuildBatchConfig, "buildBatchConfig"

    # The maximum number of concurrent builds that are allowed for this
    # project.
    #
    # New builds are only started if the current number of builds is less
    # than or equal to this limit. If the current build count meets this
    # limit, new builds are throttled and are not run.
    #
    # To remove this limit, set this value to -1.
    member concurrent_build_limit : ::Int32, "concurrentBuildLimit"

    # The maximum number of additional automatic retries after a failed
    # build. For example, if the auto-retry limit is set to 2, CodeBuild
    # will call the `RetryBuild` API to automatically retry your build for
    # up to 2 additional times.
    member auto_retry_limit : ::Int32, "autoRetryLimit"

    define_shape_methods
  end

  class UpdateProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the build project that was changed.
    member project : AWS::CodeBuild::Project, "project"

    define_shape_methods
  end

  class UpdateProjectVisibilityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the build project.
    member project_arn : ::String, "projectArn", required: true

    # **Required.**
    member project_visibility : (AWS::CodeBuild::ProjectVisibilityType | ::String), "projectVisibility", converter: AWS::CodeBuild::Converters::ProjectVisibilityType, required: true

    # The ARN of the IAM role that enables CodeBuild to access the
    # CloudWatch Logs and Amazon S3 artifacts for the project's builds.
    member resource_access_role : ::String, "resourceAccessRole"

    define_shape_methods
  end

  class UpdateProjectVisibilityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the build project.
    member project_arn : ::String, "projectArn"

    # Contains the project identifier used with the public build APIs.
    member public_project_alias : ::String, "publicProjectAlias"

    member project_visibility : (AWS::CodeBuild::ProjectVisibilityType | ::String), "projectVisibility", converter: AWS::CodeBuild::Converters::ProjectVisibilityType

    define_shape_methods
  end

  class UpdateReportGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the report group to update.
    member arn : ::String, "arn", required: true

    # Used to specify an updated export type. Valid values are:
    #
    # - `S3`: The report results are exported to an S3 bucket.
    # - `NO_EXPORT`: The report results are not exported.
    member export_config : AWS::CodeBuild::ReportExportConfig, "exportConfig"

    # An updated list of tag key and value pairs associated with this report
    # group.
    #
    # These tags are available for use by Amazon Web Services services that
    # support CodeBuild report group tags.
    member tags : ::Array(AWS::CodeBuild::Tag), "tags"

    define_shape_methods
  end

  class UpdateReportGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the updated report group.
    member report_group : AWS::CodeBuild::ReportGroup, "reportGroup"

    define_shape_methods
  end

  class UpdateWebhookRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the CodeBuild project.
    member project_name : ::String, "projectName", required: true

    # A regular expression used to determine which repository branches are
    # built when a webhook is triggered. If the name of a branch matches the
    # regular expression, then it is built. If `branchFilter` is empty, then
    # all branches are built.
    #
    # **Note:**
    #
    # It is recommended that you use `filterGroups` instead of
    # `branchFilter`.
    member branch_filter : ::String, "branchFilter"

    # A boolean value that specifies whether the associated GitHub
    # repository's secret token should be updated. If you use Bitbucket for
    # your repository, `rotateSecret` is ignored.
    member rotate_secret : ::Bool, "rotateSecret"

    # An array of arrays of `WebhookFilter` objects used to determine if a
    # webhook event can trigger a build. A filter group must contain at
    # least one `EVENT` `WebhookFilter`.
    member filter_groups : ::Array(::Array(AWS::CodeBuild::WebhookFilter)), "filterGroups"

    # Specifies the type of build this webhook will trigger.
    #
    # **Note:**
    #
    # `RUNNER_BUILDKITE_BUILD` is only available for `NO_SOURCE` source type
    # projects configured for Buildkite runner builds. For more information
    # about CodeBuild-hosted Buildkite runner builds, see [Tutorial:
    # Configure a CodeBuild-hosted Buildkite
    # runner](https://docs.aws.amazon.com/codebuild/latest/userguide/sample-runner-buildkite.html)
    # in the *CodeBuild user guide*.
    member build_type : (AWS::CodeBuild::WebhookBuildType | ::String), "buildType", converter: AWS::CodeBuild::Converters::WebhookBuildType

    # A PullRequestBuildPolicy object that defines comment-based approval
    # requirements for triggering builds on pull requests. This policy helps
    # control when automated builds are executed based on contributor
    # permissions and approval workflows.
    member pull_request_build_policy : AWS::CodeBuild::PullRequestBuildPolicy, "pullRequestBuildPolicy"

    define_shape_methods
  end

  class UpdateWebhookResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about a repository's webhook that is associated with a
    # project in CodeBuild.
    member webhook : AWS::CodeBuild::Webhook, "webhook"

    define_shape_methods
  end

  # Information about the VPC configuration that CodeBuild accesses.
  class VpcConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Amazon VPC.
    member vpc_id : ::String, "vpcId"

    # A list of one or more subnet IDs in your Amazon VPC.
    member subnets : ::Array(::String), "subnets"

    # A list of one or more security groups IDs in your Amazon VPC.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    define_shape_methods
  end

  # Information about a webhook that connects repository events to a build
  # project in CodeBuild.
  class Webhook
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The URL to the webhook.
    member url : ::String, "url"

    # The CodeBuild endpoint where webhook events are sent.
    member payload_url : ::String, "payloadUrl"

    # The secret token of the associated repository.
    #
    # **Note:**
    #
    # A Bitbucket webhook does not support `secret`.
    member secret : ::String, "secret"

    # A regular expression used to determine which repository branches are
    # built when a webhook is triggered. If the name of a branch matches the
    # regular expression, then it is built. If `branchFilter` is empty, then
    # all branches are built.
    #
    # **Note:**
    #
    # It is recommended that you use `filterGroups` instead of
    # `branchFilter`.
    member branch_filter : ::String, "branchFilter"

    # An array of arrays of `WebhookFilter` objects used to determine which
    # webhooks are triggered. At least one `WebhookFilter` in the array must
    # specify `EVENT` as its `type`.
    #
    # For a build to be triggered, at least one filter group in the
    # `filterGroups` array must pass. For a filter group to pass, each of
    # its filters must pass.
    member filter_groups : ::Array(::Array(AWS::CodeBuild::WebhookFilter)), "filterGroups"

    # Specifies the type of build this webhook will trigger.
    #
    # **Note:**
    #
    # `RUNNER_BUILDKITE_BUILD` is only available for `NO_SOURCE` source type
    # projects configured for Buildkite runner builds. For more information
    # about CodeBuild-hosted Buildkite runner builds, see [Tutorial:
    # Configure a CodeBuild-hosted Buildkite
    # runner](https://docs.aws.amazon.com/codebuild/latest/userguide/sample-runner-buildkite.html)
    # in the *CodeBuild user guide*.
    member build_type : (AWS::CodeBuild::WebhookBuildType | ::String), "buildType", converter: AWS::CodeBuild::Converters::WebhookBuildType

    # If manualCreation is true, CodeBuild doesn't create a webhook in
    # GitHub and instead returns `payloadUrl` and `secret` values for the
    # webhook. The `payloadUrl` and `secret` values in the output can be
    # used to manually create a webhook within GitHub.
    #
    # **Note:**
    #
    # manualCreation is only available for GitHub webhooks.
    member manual_creation : ::Bool, "manualCreation"

    # A timestamp that indicates the last time a repository's secret token
    # was modified.
    member last_modified_secret : ::Time, "lastModifiedSecret", converter: AWS::JSON::EpochSecondsConverter

    # The scope configuration for global or organization webhooks.
    #
    # **Note:**
    #
    # Global or organization webhooks are only available for GitHub and
    # Github Enterprise webhooks.
    member scope_configuration : AWS::CodeBuild::ScopeConfiguration, "scopeConfiguration"

    # The status of the webhook. Valid values include:
    #
    # - `CREATING`: The webhook is being created.
    # - `CREATE_FAILED`: The webhook has failed to create.
    # - `ACTIVE`: The webhook has succeeded and is active.
    # - `DELETING`: The webhook is being deleted.
    member status : (AWS::CodeBuild::WebhookStatus | ::String), "status", converter: AWS::CodeBuild::Converters::WebhookStatus

    # A message associated with the status of a webhook.
    member status_message : ::String, "statusMessage"

    member pull_request_build_policy : AWS::CodeBuild::PullRequestBuildPolicy, "pullRequestBuildPolicy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::WebhookBuildType, WebhookBuildType,
    {Build, "BUILD", ""},
    {BuildBatch, "BUILD_BATCH", ""},
    {RunnerBuildkiteBuild, "RUNNER_BUILDKITE_BUILD", ""},
  )

  # A filter used to determine which webhooks trigger a build.
  class WebhookFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of webhook filter. There are 11 webhook filter types:
    # `EVENT`, `ACTOR_ACCOUNT_ID`, `HEAD_REF`, `BASE_REF`, `FILE_PATH`,
    # `COMMIT_MESSAGE`, `TAG_NAME`, `RELEASE_NAME`, `REPOSITORY_NAME`,
    # `ORGANIZATION_NAME`, and `WORKFLOW_NAME`.
    #
    # - EVENT A webhook event triggers a build when the provided `pattern`
    #   matches one of nine event types: `PUSH`, `PULL_REQUEST_CREATED`,
    #   `PULL_REQUEST_UPDATED`, `PULL_REQUEST_CLOSED`,
    #   `PULL_REQUEST_REOPENED`, `PULL_REQUEST_MERGED`, `RELEASED`,
    #   `PRERELEASED`, and `WORKFLOW_JOB_QUEUED`. The `EVENT` patterns are
    #   specified as a comma-separated string. For example, `PUSH,
    #   PULL_REQUEST_CREATED, PULL_REQUEST_UPDATED` filters all push, pull
    #   request created, and pull request updated events. Types
    #   `PULL_REQUEST_REOPENED` and `WORKFLOW_JOB_QUEUED` work with GitHub
    #   and GitHub Enterprise only. Types `RELEASED` and `PRERELEASED` work
    #   with GitHub only.
    #
    # ACTOR_ACCOUNT_ID
    #
    # - A webhook event triggers a build when a GitHub, GitHub Enterprise,
    #   or Bitbucket account ID matches the regular expression `pattern`.
    #
    # HEAD_REF
    #
    # - A webhook event triggers a build when the head reference matches the
    #   regular expression `pattern`. For example, `refs/heads/branch-name`
    #   and `refs/tags/tag-name`. Works with GitHub and GitHub Enterprise
    #   push, GitHub and GitHub Enterprise pull request, Bitbucket push, and
    #   Bitbucket pull request events.
    #
    # BASE_REF
    #
    # - A webhook event triggers a build when the base reference matches the
    #   regular expression `pattern`. For example, `refs/heads/branch-name`.
    #   Works with pull request events only.
    #
    # FILE_PATH
    #
    # - A webhook triggers a build when the path of a changed file matches
    #   the regular expression `pattern`. Works with push and pull request
    #   events only.
    #
    # COMMIT_MESSAGE
    #
    # - A webhook triggers a build when the head commit message matches the
    #   regular expression `pattern`. Works with push and pull request
    #   events only.
    #
    # TAG_NAME
    #
    # - A webhook triggers a build when the tag name of the release matches
    #   the regular expression `pattern`. Works with `RELEASED` and
    #   `PRERELEASED` events only.
    #
    # RELEASE_NAME
    #
    # - A webhook triggers a build when the release name matches the regular
    #   expression `pattern`. Works with `RELEASED` and `PRERELEASED` events
    #   only.
    #
    # REPOSITORY_NAME
    #
    # - A webhook triggers a build when the repository name matches the
    #   regular expression `pattern`. Works with GitHub global or
    #   organization webhooks only.
    #
    # ORGANIZATION_NAME
    #
    # - A webhook triggers a build when the organization name matches the
    #   regular expression `pattern`. Works with GitHub global webhooks
    #   only.
    #
    # WORKFLOW_NAME
    #
    # - A webhook triggers a build when the workflow name matches the
    #   regular expression `pattern`. Works with `WORKFLOW_JOB_QUEUED`
    #   events only. For CodeBuild-hosted Buildkite runner builds,
    #   WORKFLOW_NAME filters will filter by pipeline name.
    member type_ : (AWS::CodeBuild::WebhookFilterType | ::String), "type", converter: AWS::CodeBuild::Converters::WebhookFilterType, required: true

    # **Required.**
    # For a `WebHookFilter` that uses `EVENT` type, a comma-separated string
    # that specifies one or more events. For example, the webhook filter
    # `PUSH, PULL_REQUEST_CREATED, PULL_REQUEST_UPDATED` allows all push,
    # pull request created, and pull request updated events to trigger a
    # build.
    #
    # For a `WebHookFilter` that uses any of the other filter types, a
    # regular expression pattern. For example, a `WebHookFilter` that uses
    # `HEAD_REF` for its `type` and the pattern `^refs/heads/` triggers a
    # build when the head reference is a branch with a reference name
    # `refs/heads/branch-name`.
    #
    # CodeBuild evaluates filter patterns using [RE2 regular expression
    # syntax](https://github.com/google/re2/wiki/Syntax). RE2 does not
    # support lookahead assertions (`(?=`, `(?!`), lookbehind assertions
    # (`(?<=`, `(?<!`), or backreferences (`\1`). `CreateWebhook` and
    # `UpdateWebhook` requests that include an unsupported pattern fail with
    # an `InvalidInputException`. To trigger builds only on events that do
    # not match a pattern, use a matching pattern with
    # `excludeMatchedPattern` set to `true` instead of negative lookahead.
    member pattern : ::String, "pattern", required: true

    # Used to indicate that the `pattern` determines which webhook events do
    # not trigger a build. If true, then a webhook event that does not match
    # the `pattern` triggers a build. If false, then a webhook event that
    # matches the `pattern` triggers a build.
    member exclude_matched_pattern : ::Bool, "excludeMatchedPattern"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::WebhookFilterType, WebhookFilterType,
    {Event, "EVENT", ""},
    {BaseRef, "BASE_REF", ""},
    {HeadRef, "HEAD_REF", ""},
    {ActorAccountId, "ACTOR_ACCOUNT_ID", ""},
    {FilePath, "FILE_PATH", ""},
    {CommitMessage, "COMMIT_MESSAGE", ""},
    {WorkflowName, "WORKFLOW_NAME", ""},
    {TagName, "TAG_NAME", ""},
    {ReleaseName, "RELEASE_NAME", ""},
    {RepositoryName, "REPOSITORY_NAME", ""},
    {OrganizationName, "ORGANIZATION_NAME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::WebhookScopeType, WebhookScopeType,
    {GithubOrganization, "GITHUB_ORGANIZATION", ""},
    {GithubGlobal, "GITHUB_GLOBAL", ""},
    {GitlabGroup, "GITLAB_GROUP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeBuild::WebhookStatus, WebhookStatus,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )
end
