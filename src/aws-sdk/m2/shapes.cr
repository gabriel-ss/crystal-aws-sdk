require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::M2
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The account or role doesn't have the right permissions to make the
  # request.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Defines an alternate key. This value is optional. A legacy data set
  # might not have any alternate key defined but if those alternate keys
  # definitions exist, provide them, as some applications will make use of
  # them.
  class AlternateKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A positive integer value representing the offset to mark the start of
    # the alternate key part in the record byte array.
    member offset : ::Int32, "offset", default: 0, required: true

    # **Required.**
    # A strictly positive integer value representing the length of the
    # alternate key.
    member length : ::Int32, "length", default: 0, required: true

    # The name of the alternate key.
    member name : ::String, "name"

    # Indicates whether the alternate key values are supposed to be unique
    # for the given data set.
    member allow_duplicates : ::Bool, "allowDuplicates", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::M2::ApplicationDeploymentLifecycle, ApplicationDeploymentLifecycle,
    {Deploying, "Deploying", ""},
    {Deployed, "Deployed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::M2::ApplicationLifecycle, ApplicationLifecycle,
    {Creating, "Creating", ""},
    {Created, "Created", ""},
    {Available, "Available", ""},
    {Ready, "Ready", ""},
    {Starting, "Starting", ""},
    {Running, "Running", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
    {Failed, "Failed", ""},
    {Deleting, "Deleting", ""},
    {DeletingFromEnvironment, "Deleting From Environment", ""},
  )

  # A subset of the possible application attributes. Used in the application
  # list.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "applicationArn", required: true

    # **Required.**
    # The version of the application.
    member application_version : ::Int32, "applicationVersion", required: true

    # **Required.**
    # The status of the application.
    member status : (AWS::M2::ApplicationLifecycle | ::String), "status", converter: AWS::M2::Converters::ApplicationLifecycle, required: true

    # **Required.**
    # The type of the target platform for this application.
    member engine_type : (AWS::M2::EngineType | ::String), "engineType", converter: AWS::M2::Converters::EngineType, required: true

    # **Required.**
    # The timestamp when the application was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the application.
    member description : ::String, "description"

    # The unique identifier of the runtime environment that hosts this
    # application.
    member environment_id : ::String, "environmentId"

    # The timestamp when you last started the application. Null until the
    # application runs for the first time.
    member last_start_time : ::Time, "lastStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the status of the latest version of the application.
    member version_status : (AWS::M2::ApplicationVersionLifecycle | ::String), "versionStatus", converter: AWS::M2::Converters::ApplicationVersionLifecycle

    # Indicates either an ongoing deployment or if the application has ever
    # deployed successfully.
    member deployment_status : (AWS::M2::ApplicationDeploymentLifecycle | ::String), "deploymentStatus", converter: AWS::M2::Converters::ApplicationDeploymentLifecycle

    # The Amazon Resource Name (ARN) of the role associated with the
    # application.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::M2::ApplicationVersionLifecycle, ApplicationVersionLifecycle,
    {Creating, "Creating", ""},
    {Available, "Available", ""},
    {Failed, "Failed", ""},
  )

  # Defines an application version summary.
  class ApplicationVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The application version.
    member application_version : ::Int32, "applicationVersion", required: true

    # **Required.**
    # The status of the application.
    member status : (AWS::M2::ApplicationVersionLifecycle | ::String), "status", converter: AWS::M2::Converters::ApplicationVersionLifecycle, required: true

    # **Required.**
    # The timestamp when the application version was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason for the reported status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # Defines the details of a batch job.
  module BatchJobDefinition
    module Readers
      define_variant_readers(
        {as_file_batch_job_definition, Variants::FileBatchJobDefinition, AWS::M2::FileBatchJobDefinition},
        {as_script_batch_job_definition, Variants::ScriptBatchJobDefinition, AWS::M2::ScriptBatchJobDefinition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies a file containing a batch job definition.
      class FileBatchJobDefinition
        getter value : AWS::M2::FileBatchJobDefinition

        def initialize(@value : AWS::M2::FileBatchJobDefinition)
        end

        include Readers
        override_variant_reader(as_file_batch_job_definition, AWS::M2::FileBatchJobDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::FileBatchJobDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A script containing a batch job definition.
      class ScriptBatchJobDefinition
        getter value : AWS::M2::ScriptBatchJobDefinition

        def initialize(@value : AWS::M2::ScriptBatchJobDefinition)
        end

        include Readers
        override_variant_reader(as_script_batch_job_definition, AWS::M2::ScriptBatchJobDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::ScriptBatchJobDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FileBatchJobDefinition | Variants::ScriptBatchJobDefinition | Unknown

    define_variant_factories(
      {file_batch_job_definition, FileBatchJobDefinition, AWS::M2::FileBatchJobDefinition},
      {script_batch_job_definition, ScriptBatchJobDefinition, AWS::M2::ScriptBatchJobDefinition},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "fileBatchJobDefinition"   then Variants::FileBatchJobDefinition.new(pull)
                 when "scriptBatchJobDefinition" then Variants::ScriptBatchJobDefinition.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BatchJobDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BatchJobDefinition",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::FileBatchJobDefinition   then "fileBatchJobDefinition"
              in Variants::ScriptBatchJobDefinition then "scriptBatchJobDefinition"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("M2::BatchJobDefinition::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::M2::BatchJobDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::M2::BatchJobDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::M2::BatchJobDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::M2::BatchJobDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::M2::BatchJobExecutionStatus, BatchJobExecutionStatus,
    {Submitting, "Submitting", ""},
    {Holding, "Holding", ""},
    {Dispatch, "Dispatching", ""},
    {Running, "Running", ""},
    {Cancelling, "Cancelling", ""},
    {Cancelled, "Cancelled", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
    {Purged, "Purged", ""},
    {SucceededWithWarning, "Succeeded With Warning", ""},
  )

  # A subset of the possible batch job attributes. Used in the batch job
  # list.
  class BatchJobExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of this execution of the batch job.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The unique identifier of the application that hosts this batch job.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The status of a particular batch job execution.
    member status : (AWS::M2::BatchJobExecutionStatus | ::String), "status", converter: AWS::M2::Converters::BatchJobExecutionStatus, required: true

    # **Required.**
    # The timestamp when a particular batch job execution started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The unique identifier of a particular batch job.
    member job_id : ::String, "jobId"

    # The name of a particular batch job.
    member job_name : ::String, "jobName"

    # The type of a particular batch job execution.
    member job_type : (AWS::M2::BatchJobType | ::String), "jobType", converter: AWS::M2::Converters::BatchJobType

    # The timestamp when this batch job execution ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The batch job return code from either the Blu Age or Micro Focus
    # runtime engines. For more information, see [Batch return
    # codes](https://www.ibm.com/docs/en/was/8.5.5?topic=model-batch-return-codes)
    # in the *IBM WebSphere Application Server* documentation.
    member return_code : ::String, "returnCode"

    # The unique identifier of this batch job.
    member batch_job_identifier : AWS::M2::BatchJobIdentifier::Type, "batchJobIdentifier", converter: AWS::M2::BatchJobIdentifier

    define_shape_methods
  end

  # Identifies a specific batch job.
  module BatchJobIdentifier
    module Readers
      define_variant_readers(
        {as_file_batch_job_identifier, Variants::FileBatchJobIdentifier, AWS::M2::FileBatchJobIdentifier},
        {as_script_batch_job_identifier, Variants::ScriptBatchJobIdentifier, AWS::M2::ScriptBatchJobIdentifier},
        {as_s3_batch_job_identifier, Variants::S3BatchJobIdentifier, AWS::M2::S3BatchJobIdentifier},
        {as_restart_batch_job_identifier, Variants::RestartBatchJobIdentifier, AWS::M2::RestartBatchJobIdentifier},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies a file associated with a specific batch job.
      class FileBatchJobIdentifier
        getter value : AWS::M2::FileBatchJobIdentifier

        def initialize(@value : AWS::M2::FileBatchJobIdentifier)
        end

        include Readers
        override_variant_reader(as_file_batch_job_identifier, AWS::M2::FileBatchJobIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::FileBatchJobIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A batch job identifier in which the batch job to run is identified by
      # the script name.
      class ScriptBatchJobIdentifier
        getter value : AWS::M2::ScriptBatchJobIdentifier

        def initialize(@value : AWS::M2::ScriptBatchJobIdentifier)
        end

        include Readers
        override_variant_reader(as_script_batch_job_identifier, AWS::M2::ScriptBatchJobIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::ScriptBatchJobIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies an Amazon S3 location that identifies the batch jobs that
      # you want to run. Use this identifier to run ad hoc batch jobs.
      class S3BatchJobIdentifier
        getter value : AWS::M2::S3BatchJobIdentifier

        def initialize(@value : AWS::M2::S3BatchJobIdentifier)
        end

        include Readers
        override_variant_reader(as_s3_batch_job_identifier, AWS::M2::S3BatchJobIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::S3BatchJobIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies the required information for restart, including
      # `executionId` and `JobStepRestartMarker`.
      class RestartBatchJobIdentifier
        getter value : AWS::M2::RestartBatchJobIdentifier

        def initialize(@value : AWS::M2::RestartBatchJobIdentifier)
        end

        include Readers
        override_variant_reader(as_restart_batch_job_identifier, AWS::M2::RestartBatchJobIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::RestartBatchJobIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FileBatchJobIdentifier | Variants::ScriptBatchJobIdentifier | Variants::S3BatchJobIdentifier | Variants::RestartBatchJobIdentifier | Unknown

    define_variant_factories(
      {file_batch_job_identifier, FileBatchJobIdentifier, AWS::M2::FileBatchJobIdentifier},
      {script_batch_job_identifier, ScriptBatchJobIdentifier, AWS::M2::ScriptBatchJobIdentifier},
      {s3_batch_job_identifier, S3BatchJobIdentifier, AWS::M2::S3BatchJobIdentifier},
      {restart_batch_job_identifier, RestartBatchJobIdentifier, AWS::M2::RestartBatchJobIdentifier},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "fileBatchJobIdentifier"    then Variants::FileBatchJobIdentifier.new(pull)
                 when "scriptBatchJobIdentifier"  then Variants::ScriptBatchJobIdentifier.new(pull)
                 when "s3BatchJobIdentifier"      then Variants::S3BatchJobIdentifier.new(pull)
                 when "restartBatchJobIdentifier" then Variants::RestartBatchJobIdentifier.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BatchJobIdentifier",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BatchJobIdentifier",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::FileBatchJobIdentifier    then "fileBatchJobIdentifier"
              in Variants::ScriptBatchJobIdentifier  then "scriptBatchJobIdentifier"
              in Variants::S3BatchJobIdentifier      then "s3BatchJobIdentifier"
              in Variants::RestartBatchJobIdentifier then "restartBatchJobIdentifier"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("M2::BatchJobIdentifier::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::M2::BatchJobIdentifier.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::M2::BatchJobIdentifier.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::M2::BatchJobIdentifier.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::M2::BatchJobIdentifier.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::M2::BatchJobType, BatchJobType,
    {Vse, "VSE", ""},
    {Jes2, "JES2", ""},
    {Jes3, "JES3", ""},
  )

  class CancelBatchJobExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the batch job execution.
    member execution_id : ::String, "executionId", ignore_serialize: true, required: true, http: {location: :label, wire: "executionId"}

    # The Amazon Web Services Secrets Manager containing user's credentials
    # for authentication and authorization for Cancel Batch Job Execution
    # operation.
    member auth_secrets_manager_arn : ::String, "authSecretsManagerArn"

    define_shape_methods
  end

  class CancelBatchJobExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The ID of the conflicting resource.
    member resource_id : ::String, "resourceId"

    # The type of the conflicting resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The parameters provided in the request conflict with existing resources.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the target platform for this application.
    member engine_type : (AWS::M2::EngineType | ::String), "engineType", converter: AWS::M2::Converters::EngineType, required: true

    # **Required.**
    # The application definition for this application. You can specify
    # either inline JSON or an S3 bucket location.
    member definition : AWS::M2::Definition::Type, "definition", converter: AWS::M2::Definition, required: true

    # The description of the application.
    member description : ::String, "description"

    # A list of tags to apply to the application.
    member tags : ::Hash(::String, ::String), "tags"

    # A client token is a unique, case-sensitive string of up to 128 ASCII
    # characters with ASCII values of 33-126 inclusive. It's generated by
    # the client to ensure idempotent operations, allowing for safe retries
    # without unintended side effects.
    member client_token : ::String, "clientToken"

    # The identifier of a customer managed key.
    member kms_key_id : ::String, "kmsKeyId"

    # The Amazon Resource Name (ARN) that identifies a role that the
    # application uses to access Amazon Web Services resources that are not
    # part of the application or are in a different Amazon Web Services
    # account.
    member role_arn : ::String, "roleArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "applicationArn", required: true

    # **Required.**
    # The unique application identifier.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The version number of the application.
    member application_version : ::Int32, "applicationVersion", required: true

    define_shape_methods
  end

  class CreateDataSetExportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application for which you want to export
    # data sets.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The data set export task configuration.
    member export_config : AWS::M2::DataSetExportConfig::Type, "exportConfig", converter: AWS::M2::DataSetExportConfig, required: true

    # Unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request to create a data set export. The service
    # generates the clientToken when the API call is triggered. The token
    # expires after one hour, so if you retry the API within this timeframe
    # with the same clientToken, you will get the same response. The service
    # also handles deleting the clientToken after it expires.
    member client_token : ::String, "clientToken"

    # The identifier of a customer managed key.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDataSetExportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The task identifier. This operation is asynchronous. Use this
    # identifier with the GetDataSetExportTask operation to obtain the
    # status of this task.
    member task_id : ::String, "taskId", required: true

    define_shape_methods
  end

  class CreateDataSetImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application for which you want to import
    # data sets.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The data set import task configuration.
    member import_config : AWS::M2::DataSetImportConfig::Type, "importConfig", converter: AWS::M2::DataSetImportConfig, required: true

    # Unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request to create a data set import. The service
    # generates the clientToken when the API call is triggered. The token
    # expires after one hour, so if you retry the API within this timeframe
    # with the same clientToken, you will get the same response. The service
    # also handles deleting the clientToken after it expires.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDataSetImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The task identifier. This operation is asynchronous. Use this
    # identifier with the GetDataSetImportTask operation to obtain the
    # status of this task.
    member task_id : ::String, "taskId", required: true

    define_shape_methods
  end

  class CreateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the runtime environment where you want to deploy
    # this application.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The application identifier.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The version of the application to deploy.
    member application_version : ::Int32, "applicationVersion", required: true

    # Unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request to create a deployment. The service
    # generates the clientToken when the API call is triggered. The token
    # expires after one hour, so if you retry the API within this timeframe
    # with the same clientToken, you will get the same response. The service
    # also handles deleting the clientToken after it expires.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    define_shape_methods
  end

  class CreateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the runtime environment. Must be unique within the
    # account.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of instance for the runtime environment.
    member instance_type : ::String, "instanceType", required: true

    # **Required.**
    # The engine type for the runtime environment.
    member engine_type : (AWS::M2::EngineType | ::String), "engineType", converter: AWS::M2::Converters::EngineType, required: true

    # The description of the runtime environment.
    member description : ::String, "description"

    # The version of the engine type for the runtime environment.
    member engine_version : ::String, "engineVersion"

    # The list of subnets associated with the VPC for this runtime
    # environment.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The list of security groups for the VPC associated with this runtime
    # environment.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # Optional. The storage configurations for this runtime environment.
    member storage_configurations : ::Array(AWS::M2::StorageConfiguration::Type), "storageConfigurations", converter: AWS::M2::StorageConfiguration::JSONArrayConverter

    # Specifies whether the runtime environment is publicly accessible.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # The details of a high availability configuration for this runtime
    # environment.
    member high_availability_config : AWS::M2::HighAvailabilityConfig, "highAvailabilityConfig"

    # The tags for the runtime environment.
    member tags : ::Hash(::String, ::String), "tags"

    # Configures the maintenance window that you want for the runtime
    # environment. The maintenance window must have the format
    # `ddd:hh24:mi-ddd:hh24:mi` and must be less than 24 hours. The
    # following two examples are valid maintenance windows:
    # `sun:23:45-mon:00:15` or `sat:01:00-sat:03:00`.
    #
    # If you do not provide a value, a random system-generated value will be
    # assigned.
    member preferred_maintenance_window : ::String, "preferredMaintenanceWindow"

    # The network type required for the runtime environment.
    member network_type : (AWS::M2::NetworkType | ::String), "networkType", converter: AWS::M2::Converters::NetworkType

    # Unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request to create an environment. The service
    # generates the clientToken when the API call is triggered. The token
    # expires after one hour, so if you retry the API within this timeframe
    # with the same clientToken, you will get the same response. The service
    # also handles deleting the clientToken after it expires.
    member client_token : ::String, "clientToken"

    # The identifier of a customer managed key.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the runtime environment.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # Defines a data set.
  class DataSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The logical identifier for a specific data set (in mainframe format).
    member dataset_name : ::String, "datasetName", required: true

    # **Required.**
    # The type of dataset. The only supported value is VSAM.
    member dataset_org : AWS::M2::DatasetOrgAttributes::Type, "datasetOrg", converter: AWS::M2::DatasetOrgAttributes, required: true

    # **Required.**
    # The length of a record.
    member record_length : AWS::M2::RecordLength, "recordLength", required: true

    # The storage type of the data set: database or file system. For Micro
    # Focus, database corresponds to datastore and file system corresponds
    # to EFS/FSX. For Blu Age, there is no support of file system and
    # database corresponds to Blusam.
    member storage_type : ::String, "storageType"

    # The relative location of the data set in the database or file system.
    member relative_path : ::String, "relativePath"

    define_shape_methods
  end

  # Identifies one or more data sets you want to import with the
  # CreateDataSetExportTask operation.
  module DataSetExportConfig
    module Readers
      define_variant_readers(
        {as_s3_location, Variants::S3Location, ::String},
        {as_data_sets, Variants::DataSets, ::Array(AWS::M2::DataSetExportItem)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon S3 location of the data sets.
      class S3Location
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_location, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The data sets.
      class DataSets
        getter value : ::Array(AWS::M2::DataSetExportItem)

        def initialize(@value : ::Array(AWS::M2::DataSetExportItem))
        end

        include Readers
        override_variant_reader(as_data_sets, ::Array(AWS::M2::DataSetExportItem))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::M2::DataSetExportItem
          pull.read_array { arr << AWS::M2::DataSetExportItem.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Location | Variants::DataSets | Unknown

    define_variant_factories(
      {s3_location, S3Location, ::String},
      {data_sets, DataSets, ::Array(AWS::M2::DataSetExportItem)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "s3Location" then Variants::S3Location.new(pull)
                 when "dataSets"   then Variants::DataSets.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DataSetExportConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DataSetExportConfig",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::S3Location then "s3Location"
              in Variants::DataSets   then "dataSets"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("M2::DataSetExportConfig::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::M2::DataSetExportConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::M2::DataSetExportConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::M2::DataSetExportConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::M2::DataSetExportConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Identifies a specific data set to export from an external location.
  class DataSetExportItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data set.
    member dataset_name : ::String, "datasetName", required: true

    # **Required.**
    # The location of the data set.
    member external_location : AWS::M2::ExternalLocation::Type, "externalLocation", converter: AWS::M2::ExternalLocation, required: true

    define_shape_methods
  end

  # Represents a summary of data set exports.
  class DataSetExportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of data set exports.
    member total : ::Int32, "total", default: 0, required: true

    # **Required.**
    # The number of data set exports that have succeeded.
    member succeeded : ::Int32, "succeeded", default: 0, required: true

    # **Required.**
    # The number of data set exports that have failed.
    member failed : ::Int32, "failed", default: 0, required: true

    # **Required.**
    # The number of data set exports that are pending.
    member pending : ::Int32, "pending", default: 0, required: true

    # **Required.**
    # The number of data set exports that are in progress.
    member in_progress : ::Int32, "inProgress", default: 0, required: true

    define_shape_methods
  end

  # Contains information about a data set export task.
  class DataSetExportTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the data set export task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The status of the data set export task.
    member status : (AWS::M2::DataSetTaskLifecycle | ::String), "status", converter: AWS::M2::Converters::DataSetTaskLifecycle, required: true

    # **Required.**
    # A summary of the data set export task.
    member summary : AWS::M2::DataSetExportSummary, "summary", required: true

    # If dataset exports failed, the failure reason will show here.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # Identifies one or more data sets you want to import with the
  # CreateDataSetImportTask operation.
  module DataSetImportConfig
    module Readers
      define_variant_readers(
        {as_s3_location, Variants::S3Location, ::String},
        {as_data_sets, Variants::DataSets, ::Array(AWS::M2::DataSetImportItem)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon S3 location of the data sets.
      class S3Location
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_location, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The data sets.
      class DataSets
        getter value : ::Array(AWS::M2::DataSetImportItem)

        def initialize(@value : ::Array(AWS::M2::DataSetImportItem))
        end

        include Readers
        override_variant_reader(as_data_sets, ::Array(AWS::M2::DataSetImportItem))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::M2::DataSetImportItem
          pull.read_array { arr << AWS::M2::DataSetImportItem.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Location | Variants::DataSets | Unknown

    define_variant_factories(
      {s3_location, S3Location, ::String},
      {data_sets, DataSets, ::Array(AWS::M2::DataSetImportItem)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "s3Location" then Variants::S3Location.new(pull)
                 when "dataSets"   then Variants::DataSets.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DataSetImportConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DataSetImportConfig",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::S3Location then "s3Location"
              in Variants::DataSets   then "dataSets"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("M2::DataSetImportConfig::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::M2::DataSetImportConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::M2::DataSetImportConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::M2::DataSetImportConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::M2::DataSetImportConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Identifies a specific data set to import from an external location.
  class DataSetImportItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data set.
    member data_set : AWS::M2::DataSet, "dataSet", required: true

    # **Required.**
    # The location of the data set.
    member external_location : AWS::M2::ExternalLocation::Type, "externalLocation", converter: AWS::M2::ExternalLocation, required: true

    define_shape_methods
  end

  # Represents a summary of data set imports.
  class DataSetImportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of data set imports.
    member total : ::Int32, "total", default: 0, required: true

    # **Required.**
    # The number of data set imports that have succeeded.
    member succeeded : ::Int32, "succeeded", default: 0, required: true

    # **Required.**
    # The number of data set imports that have failed.
    member failed : ::Int32, "failed", default: 0, required: true

    # **Required.**
    # The number of data set imports that are pending.
    member pending : ::Int32, "pending", default: 0, required: true

    # **Required.**
    # The number of data set imports that are in progress.
    member in_progress : ::Int32, "inProgress", default: 0, required: true

    define_shape_methods
  end

  # Contains information about a data set import task.
  class DataSetImportTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the data set import task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The status of the data set import task.
    member status : (AWS::M2::DataSetTaskLifecycle | ::String), "status", converter: AWS::M2::Converters::DataSetTaskLifecycle, required: true

    # **Required.**
    # A summary of the data set import task.
    member summary : AWS::M2::DataSetImportSummary, "summary", required: true

    # If dataset import failed, the failure reason will show here.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # A subset of the possible data set attributes.
  class DataSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the data set.
    member data_set_name : ::String, "dataSetName", required: true

    # The type of data set. The only supported value is VSAM.
    member data_set_org : ::String, "dataSetOrg"

    # The format of the data set.
    member format : ::String, "format"

    # The timestamp when the data set was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the data set was updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the data set was referenced.
    member last_referenced_time : ::Time, "lastReferencedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::M2::DataSetTaskLifecycle, DataSetTaskLifecycle,
    {Creating, "Creating", ""},
    {Running, "Running", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
  )

  # Additional details about the data set. Different attributes correspond to
  # different data set organizations. The values are populated based on
  # datasetOrg, storageType and backend (Blu Age or Micro Focus).
  module DatasetDetailOrgAttributes
    module Readers
      define_variant_readers(
        {as_vsam, Variants::Vsam, AWS::M2::VsamDetailAttributes},
        {as_gdg, Variants::Gdg, AWS::M2::GdgDetailAttributes},
        {as_po, Variants::Po, AWS::M2::PoDetailAttributes},
        {as_ps, Variants::Ps, AWS::M2::PsDetailAttributes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The details of a VSAM data set.
      class Vsam
        getter value : AWS::M2::VsamDetailAttributes

        def initialize(@value : AWS::M2::VsamDetailAttributes)
        end

        include Readers
        override_variant_reader(as_vsam, AWS::M2::VsamDetailAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::VsamDetailAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The generation data group of the data set.
      class Gdg
        getter value : AWS::M2::GdgDetailAttributes

        def initialize(@value : AWS::M2::GdgDetailAttributes)
        end

        include Readers
        override_variant_reader(as_gdg, AWS::M2::GdgDetailAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::GdgDetailAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of a PO type data set.
      class Po
        getter value : AWS::M2::PoDetailAttributes

        def initialize(@value : AWS::M2::PoDetailAttributes)
        end

        include Readers
        override_variant_reader(as_po, AWS::M2::PoDetailAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::PoDetailAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of a PS type data set.
      class Ps
        getter value : AWS::M2::PsDetailAttributes

        def initialize(@value : AWS::M2::PsDetailAttributes)
        end

        include Readers
        override_variant_reader(as_ps, AWS::M2::PsDetailAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::PsDetailAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Vsam | Variants::Gdg | Variants::Po | Variants::Ps | Unknown

    define_variant_factories(
      {vsam, Vsam, AWS::M2::VsamDetailAttributes},
      {gdg, Gdg, AWS::M2::GdgDetailAttributes},
      {po, Po, AWS::M2::PoDetailAttributes},
      {ps, Ps, AWS::M2::PsDetailAttributes},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "vsam" then Variants::Vsam.new(pull)
                 when "gdg"  then Variants::Gdg.new(pull)
                 when "po"   then Variants::Po.new(pull)
                 when "ps"   then Variants::Ps.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DatasetDetailOrgAttributes",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DatasetDetailOrgAttributes",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Vsam then "vsam"
              in Variants::Gdg  then "gdg"
              in Variants::Po   then "po"
              in Variants::Ps   then "ps"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("M2::DatasetDetailOrgAttributes::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::M2::DatasetDetailOrgAttributes.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::M2::DatasetDetailOrgAttributes.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::M2::DatasetDetailOrgAttributes.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::M2::DatasetDetailOrgAttributes.to_json(__v, json) } }
        end
      end
    end
  end

  # Additional details about the data set. Different attributes correspond to
  # different data set organizations. The values are populated based on
  # datasetOrg, storageType and backend (Blu Age or Micro Focus).
  module DatasetOrgAttributes
    module Readers
      define_variant_readers(
        {as_vsam, Variants::Vsam, AWS::M2::VsamAttributes},
        {as_gdg, Variants::Gdg, AWS::M2::GdgAttributes},
        {as_po, Variants::Po, AWS::M2::PoAttributes},
        {as_ps, Variants::Ps, AWS::M2::PsAttributes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The details of a VSAM data set.
      class Vsam
        getter value : AWS::M2::VsamAttributes

        def initialize(@value : AWS::M2::VsamAttributes)
        end

        include Readers
        override_variant_reader(as_vsam, AWS::M2::VsamAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::VsamAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The generation data group of the data set.
      class Gdg
        getter value : AWS::M2::GdgAttributes

        def initialize(@value : AWS::M2::GdgAttributes)
        end

        include Readers
        override_variant_reader(as_gdg, AWS::M2::GdgAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::GdgAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of a PO type data set.
      class Po
        getter value : AWS::M2::PoAttributes

        def initialize(@value : AWS::M2::PoAttributes)
        end

        include Readers
        override_variant_reader(as_po, AWS::M2::PoAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::PoAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of a PS type data set.
      class Ps
        getter value : AWS::M2::PsAttributes

        def initialize(@value : AWS::M2::PsAttributes)
        end

        include Readers
        override_variant_reader(as_ps, AWS::M2::PsAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::PsAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Vsam | Variants::Gdg | Variants::Po | Variants::Ps | Unknown

    define_variant_factories(
      {vsam, Vsam, AWS::M2::VsamAttributes},
      {gdg, Gdg, AWS::M2::GdgAttributes},
      {po, Po, AWS::M2::PoAttributes},
      {ps, Ps, AWS::M2::PsAttributes},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "vsam" then Variants::Vsam.new(pull)
                 when "gdg"  then Variants::Gdg.new(pull)
                 when "po"   then Variants::Po.new(pull)
                 when "ps"   then Variants::Ps.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DatasetOrgAttributes",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DatasetOrgAttributes",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Vsam then "vsam"
              in Variants::Gdg  then "gdg"
              in Variants::Po   then "po"
              in Variants::Ps   then "ps"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("M2::DatasetOrgAttributes::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::M2::DatasetOrgAttributes.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::M2::DatasetOrgAttributes.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::M2::DatasetOrgAttributes.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::M2::DatasetOrgAttributes.to_json(__v, json) } }
        end
      end
    end
  end

  # The application definition for a particular application.
  module Definition
    module Readers
      define_variant_readers(
        {as_s3_location, Variants::S3Location, ::String},
        {as_content, Variants::Content, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The S3 bucket that contains the application definition.
      class S3Location
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_location, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The content of the application definition. This is a JSON object that
      # contains the resource configuration/definitions that identify an
      # application.
      class Content
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_content, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Location | Variants::Content | Unknown

    define_variant_factories(
      {s3_location, S3Location, ::String},
      {content, Content, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "s3Location" then Variants::S3Location.new(pull)
                 when "content"    then Variants::Content.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Definition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Definition",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::S3Location then "s3Location"
              in Variants::Content    then "content"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("M2::Definition::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::M2::Definition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::M2::Definition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::M2::Definition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::M2::Definition.to_json(__v, json) } }
        end
      end
    end
  end

  class DeleteApplicationFromEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application you want to delete.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the runtime environment where the application
    # was previously deployed.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    define_shape_methods
  end

  class DeleteApplicationFromEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application you want to delete.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the runtime environment you want to delete.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    define_shape_methods
  end

  class DeleteEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains a summary of a deployed application.
  class DeployedVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the deployed application.
    member application_version : ::Int32, "applicationVersion", required: true

    # **Required.**
    # The status of the deployment.
    member status : (AWS::M2::DeploymentLifecycle | ::String), "status", converter: AWS::M2::Converters::DeploymentLifecycle, required: true

    # The reason for the reported status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::M2::DeploymentLifecycle, DeploymentLifecycle,
    {Deploying, "Deploying", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
    {DeployUpdate, "Updating Deployment", ""},
  )

  # A subset of information about a specific deployment.
  class DeploymentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The unique identifier of the runtime environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The version of the application.
    member application_version : ::Int32, "applicationVersion", required: true

    # **Required.**
    # The current status of the deployment.
    member status : (AWS::M2::DeploymentLifecycle | ::String), "status", converter: AWS::M2::Converters::DeploymentLifecycle, required: true

    # **Required.**
    # The timestamp when the deployment was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason for the reported status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # Defines the storage configuration for an Amazon EFS file system.
  class EfsStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file system identifier.
    member file_system_id : ::String, "file-system-id", required: true

    # **Required.**
    # The mount point for the file system.
    member mount_point : ::String, "mount-point", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::M2::EngineType, EngineType,
    {Microfocus, "microfocus", ""},
    {Bluage, "bluage", ""},
  )

  # A subset of information about the engine version for a specific
  # application.
  class EngineVersionsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of target platform for the application.
    member engine_type : ::String, "engineType", required: true

    # **Required.**
    # The version of the engine type used by the application.
    member engine_version : ::String, "engineVersion", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::M2::EnvironmentLifecycle, EnvironmentLifecycle,
    {Creating, "Creating", ""},
    {Available, "Available", ""},
    {Updating, "Updating", ""},
    {Deleting, "Deleting", ""},
    {Failed, "Failed", ""},
    {Unhealthy, "UnHealthy", ""},
  )

  # Contains a subset of the possible runtime environment attributes. Used
  # in the environment list.
  class EnvironmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the runtime environment.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of a particular runtime environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The unique identifier of a particular runtime environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The instance type of the runtime environment.
    member instance_type : ::String, "instanceType", required: true

    # **Required.**
    # The status of the runtime environment
    member status : (AWS::M2::EnvironmentLifecycle | ::String), "status", converter: AWS::M2::Converters::EnvironmentLifecycle, required: true

    # **Required.**
    # The target platform for the runtime environment.
    member engine_type : (AWS::M2::EngineType | ::String), "engineType", converter: AWS::M2::Converters::EngineType, required: true

    # **Required.**
    # The version of the runtime engine.
    member engine_version : ::String, "engineVersion", required: true

    # **Required.**
    # The timestamp when the runtime environment was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The network type supported by the runtime environment.
    member network_type : (AWS::M2::NetworkType | ::String), "networkType", converter: AWS::M2::Converters::NetworkType

    define_shape_methods
  end

  struct ExecutionTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Failed to connect to server, or didn’t receive response within
  # expected time period.
  class ExecutionTimeoutException < ServiceError
    json_error ExecutionTimeoutExceptionPayload, message: message, message_key: "message"
  end

  # Defines an external storage location.
  module ExternalLocation
    module Readers
      define_variant_readers(
        {as_s3_location, Variants::S3Location, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The URI of the Amazon S3 bucket.
      class S3Location
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_location, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Location | Unknown

    define_variant_factories(
      {s3_location, S3Location, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "s3Location" then Variants::S3Location.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ExternalLocation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ExternalLocation",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::S3Location then "s3Location"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("M2::ExternalLocation::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::M2::ExternalLocation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::M2::ExternalLocation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::M2::ExternalLocation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::M2::ExternalLocation.to_json(__v, json) } }
        end
      end
    end
  end

  # A file containing a batch job definition.
  class FileBatchJobDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the file containing the batch job definition.
    member file_name : ::String, "fileName", required: true

    # The path to the file containing the batch job definition.
    member folder_path : ::String, "folderPath"

    define_shape_methods
  end

  # A batch job identifier in which the batch job to run is identified by
  # the file name and the relative path to the file name.
  class FileBatchJobIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file name for the batch job identifier.
    member file_name : ::String, "fileName", required: true

    # The relative path to the file name for the batch job identifier.
    member folder_path : ::String, "folderPath"

    define_shape_methods
  end

  # Defines the storage configuration for an Amazon FSx file system.
  class FsxStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file system identifier.
    member file_system_id : ::String, "file-system-id", required: true

    # **Required.**
    # The mount point for the file system.
    member mount_point : ::String, "mount-point", required: true

    define_shape_methods
  end

  # The required attributes for a generation data group data set. A
  # generation data set is one of a collection of successive, historically
  # related, catalogued data sets that together are known as a generation
  # data group (GDG). Use this structure when you want to import a GDG. For
  # more information on GDG, see [Generation data
  # sets](https://www.ibm.com/docs/en/zos/2.3.0?topic=guide-generation-data-sets).
  class GdgAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of generation data sets, up to 255, in a GDG.
    member limit : ::Int32, "limit", default: 0

    # The disposition of the data set in the catalog.
    member roll_disposition : ::String, "rollDisposition"

    define_shape_methods
  end

  # The required attributes for a generation data group data set. A
  # generation data set is one of a collection of successive, historically
  # related, catalogued data sets that together are known as a generation
  # data group (GDG). Use this structure when you want to import a GDG. For
  # more information on GDG, see [Generation data
  # sets](https://www.ibm.com/docs/en/zos/2.3.0?topic=guide-generation-data-sets).
  class GdgDetailAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of generation data sets, up to 255, in a GDG.
    member limit : ::Int32, "limit", default: 0

    # The disposition of the data set in the catalog.
    member roll_disposition : ::String, "rollDisposition"

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the application.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier of the application.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "applicationArn", required: true

    # **Required.**
    # The status of the application.
    member status : (AWS::M2::ApplicationLifecycle | ::String), "status", converter: AWS::M2::Converters::ApplicationLifecycle, required: true

    # **Required.**
    # The latest version of the application.
    member latest_version : AWS::M2::ApplicationVersionSummary, "latestVersion", required: true

    # **Required.**
    # The type of the target platform for the application.
    member engine_type : (AWS::M2::EngineType | ::String), "engineType", converter: AWS::M2::Converters::EngineType, required: true

    # **Required.**
    # The timestamp when this application was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the application.
    member description : ::String, "description"

    # The version of the application that is deployed.
    member deployed_version : AWS::M2::DeployedVersionSummary, "deployedVersion"

    # The list of log summaries. Each log summary includes the log type as
    # well as the log group identifier. These are CloudWatch logs. Amazon
    # Web Services Mainframe Modernization pushes the application log to
    # CloudWatch under the customer's account.
    member log_groups : ::Array(AWS::M2::LogGroupSummary), "logGroups"

    # The timestamp when you last started the application. Null until the
    # application runs for the first time.
    member last_start_time : ::Time, "lastStartTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of tags associated with the application.
    member tags : ::Hash(::String, ::String), "tags"

    # The identifier of the runtime environment where you want to deploy the
    # application.
    member environment_id : ::String, "environmentId"

    # Returns the Amazon Resource Names (ARNs) of the target groups that are
    # attached to the network load balancer.
    member target_group_arns : ::Array(::String), "targetGroupArns"

    # The Amazon Resource Name (ARN) for the network load balancer listener
    # created in your Amazon Web Services account. Amazon Web Services
    # Mainframe Modernization creates this listener for you the first time
    # you deploy an application.
    member listener_arns : ::Array(::String), "listenerArns"

    # The port associated with the network load balancer listener created in
    # your Amazon Web Services account.
    member listener_ports : ::Array(::Int32), "listenerPorts"

    # The public DNS name of the load balancer created in your Amazon Web
    # Services account.
    member load_balancer_dns_name : ::String, "loadBalancerDnsName"

    # The reason for the reported status.
    member status_reason : ::String, "statusReason"

    # The identifier of a customer managed key.
    member kms_key_id : ::String, "kmsKeyId"

    # The Amazon Resource Name (ARN) of the role associated with the
    # application.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  class GetApplicationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The specific version of the application.
    member application_version : ::Int32, "applicationVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationVersion"}

    define_shape_methods
  end

  class GetApplicationVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application version.
    member name : ::String, "name", required: true

    # **Required.**
    # The specific version of the application.
    member application_version : ::Int32, "applicationVersion", required: true

    # **Required.**
    # The content of the application definition. This is a JSON object that
    # contains the resource configuration and definitions that identify an
    # application.
    member definition_content : ::String, "definitionContent", required: true

    # **Required.**
    # The status of the application version.
    member status : (AWS::M2::ApplicationVersionLifecycle | ::String), "status", converter: AWS::M2::Converters::ApplicationVersionLifecycle, required: true

    # **Required.**
    # The timestamp when the application version was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The application description.
    member description : ::String, "description"

    # The reason for the reported status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  class GetBatchJobExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the batch job execution.
    member execution_id : ::String, "executionId", ignore_serialize: true, required: true, http: {location: :label, wire: "executionId"}

    define_shape_methods
  end

  class GetBatchJobExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for this batch job execution.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The identifier of the application.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The status of the batch job execution.
    member status : (AWS::M2::BatchJobExecutionStatus | ::String), "status", converter: AWS::M2::Converters::BatchJobExecutionStatus, required: true

    # **Required.**
    # The timestamp when the batch job execution started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The unique identifier for this batch job.
    member job_id : ::String, "jobId"

    # The name of this batch job.
    member job_name : ::String, "jobName"

    # The user for the job.
    member job_user : ::String, "jobUser"

    # The type of job.
    member job_type : (AWS::M2::BatchJobType | ::String), "jobType", converter: AWS::M2::Converters::BatchJobType

    # The timestamp when the batch job execution ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The reason for the reported status.
    member status_reason : ::String, "statusReason"

    # The batch job return code from either the Blu Age or Micro Focus
    # runtime engines. For more information, see [Batch return
    # codes](https://www.ibm.com/docs/en/was/8.5.5?topic=model-batch-return-codes)
    # in the *IBM WebSphere Application Server* documentation.
    member return_code : ::String, "returnCode"

    # The unique identifier of this batch job.
    member batch_job_identifier : AWS::M2::BatchJobIdentifier::Type, "batchJobIdentifier", converter: AWS::M2::BatchJobIdentifier

    # The step/procedure step information for the restart batch job
    # operation.
    member job_step_restart_marker : AWS::M2::JobStepRestartMarker, "jobStepRestartMarker"

    define_shape_methods
  end

  class GetDataSetDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application that this data set is
    # associated with.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The name of the data set.
    member data_set_name : ::String, "dataSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSetName"}

    define_shape_methods
  end

  class GetDataSetDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the data set.
    member data_set_name : ::String, "dataSetName", required: true

    # The type of data set. The only supported value is VSAM.
    member data_set_org : AWS::M2::DatasetDetailOrgAttributes::Type, "dataSetOrg", converter: AWS::M2::DatasetDetailOrgAttributes

    # The length of records in the data set.
    member record_length : ::Int32, "recordLength"

    # The location where the data set is stored.
    member location : ::String, "location"

    # The size of the block on disk.
    member blocksize : ::Int32, "blocksize"

    # The timestamp when the data set was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the data set was updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the data set was referenced.
    member last_referenced_time : ::Time, "lastReferencedTime", converter: AWS::JSON::EpochSecondsConverter

    # File size of the dataset.
    member file_size : ::Int64, "fileSize"

    define_shape_methods
  end

  class GetDataSetExportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application identifier.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The task identifier returned by the CreateDataSetExportTask operation.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class GetDataSetExportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The task identifier.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The status of the task.
    member status : (AWS::M2::DataSetTaskLifecycle | ::String), "status", converter: AWS::M2::Converters::DataSetTaskLifecycle, required: true

    # A summary of the status of the task.
    member summary : AWS::M2::DataSetExportSummary, "summary"

    # If dataset export failed, the failure reason will show here.
    member status_reason : ::String, "statusReason"

    # The identifier of a customer managed key used for exported data set
    # encryption.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class GetDataSetImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application identifier.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The task identifier returned by the CreateDataSetImportTask operation.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class GetDataSetImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The task identifier.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The status of the task.
    member status : (AWS::M2::DataSetTaskLifecycle | ::String), "status", converter: AWS::M2::Converters::DataSetTaskLifecycle, required: true

    # A summary of the status of the task.
    member summary : AWS::M2::DataSetImportSummary, "summary"

    define_shape_methods
  end

  class GetDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the deployment.
    member deployment_id : ::String, "deploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentId"}

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class GetDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The unique identifier of the runtime environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The application version.
    member application_version : ::Int32, "applicationVersion", required: true

    # **Required.**
    # The status of the deployment.
    member status : (AWS::M2::DeploymentLifecycle | ::String), "status", converter: AWS::M2::Converters::DeploymentLifecycle, required: true

    # **Required.**
    # The timestamp when the deployment was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason for the reported status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  class GetEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the runtime environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    define_shape_methods
  end

  class GetEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the runtime environment. Must be unique within the
    # account.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The unique identifier of the runtime environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The type of instance underlying the runtime environment.
    member instance_type : ::String, "instanceType", required: true

    # **Required.**
    # The status of the runtime environment. If the Amazon Web Services
    # Mainframe Modernization environment is missing a connection to the
    # customer owned dependent resource, the status will be `Unhealthy`.
    member status : (AWS::M2::EnvironmentLifecycle | ::String), "status", converter: AWS::M2::Converters::EnvironmentLifecycle, required: true

    # **Required.**
    # The target platform for the runtime environment.
    member engine_type : (AWS::M2::EngineType | ::String), "engineType", converter: AWS::M2::Converters::EngineType, required: true

    # **Required.**
    # The version of the runtime engine.
    member engine_version : ::String, "engineVersion", required: true

    # **Required.**
    # The unique identifier for the VPC used with this runtime environment.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The unique identifiers of the subnets assigned to this runtime
    # environment.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The unique identifiers of the security groups assigned to this runtime
    # environment.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # The timestamp when the runtime environment was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the runtime environment.
    member description : ::String, "description"

    # The storage configurations defined for the runtime environment.
    member storage_configurations : ::Array(AWS::M2::StorageConfiguration::Type), "storageConfigurations", converter: AWS::M2::StorageConfiguration::JSONArrayConverter

    # The tags defined for this runtime environment.
    member tags : ::Hash(::String, ::String), "tags"

    # The desired capacity of the high availability configuration for the
    # runtime environment.
    member high_availability_config : AWS::M2::HighAvailabilityConfig, "highAvailabilityConfig"

    # Whether applications running in this runtime environment are publicly
    # accessible.
    member publicly_accessible : ::Bool, "publiclyAccessible", default: false

    # The number of instances included in the runtime environment. A
    # standalone runtime environment has a maximum of one instance.
    # Currently, a high availability runtime environment has a maximum of
    # two instances.
    member actual_capacity : ::Int32, "actualCapacity"

    # The Amazon Resource Name (ARN) for the load balancer used with the
    # runtime environment.
    member load_balancer_arn : ::String, "loadBalancerArn"

    # The reason for the reported status.
    member status_reason : ::String, "statusReason"

    # The maintenance window for the runtime environment. If you don't
    # provide a value for the maintenance window, the service assigns a
    # random value.
    member preferred_maintenance_window : ::String, "preferredMaintenanceWindow"

    # Indicates the pending maintenance scheduled on this environment.
    member pending_maintenance : AWS::M2::PendingMaintenance, "pendingMaintenance"

    # The identifier of a customer managed key.
    member kms_key_id : ::String, "kmsKeyId"

    # The network type supported by the runtime environment.
    member network_type : (AWS::M2::NetworkType | ::String), "networkType", converter: AWS::M2::Converters::NetworkType

    define_shape_methods
  end

  class GetSignedBluinsightsUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Single sign-on AWS Blu Insights URL.
    member signed_bi_url : ::String, "signedBiUrl", required: true

    define_shape_methods
  end

  # Defines the details of a high availability configuration.
  class HighAvailabilityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of instances in a high availability configuration. The
    # minimum possible value is 1 and the maximum is 100.
    member desired_capacity : ::Int32, "desiredCapacity", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An unexpected error occurred during the processing of the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  # Identifies a specific batch job.
  module JobIdentifier
    module Readers
      define_variant_readers(
        {as_file_name, Variants::FileName, ::String},
        {as_script_name, Variants::ScriptName, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The name of the file that contains the batch job definition.
      class FileName
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_file_name, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The name of the script that contains the batch job definition.
      class ScriptName
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_script_name, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FileName | Variants::ScriptName | Unknown

    define_variant_factories(
      {file_name, FileName, ::String},
      {script_name, ScriptName, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "fileName"   then Variants::FileName.new(pull)
                 when "scriptName" then Variants::ScriptName.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "JobIdentifier",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "JobIdentifier",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::FileName   then "fileName"
              in Variants::ScriptName then "scriptName"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("M2::JobIdentifier::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::M2::JobIdentifier.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::M2::JobIdentifier.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::M2::JobIdentifier.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::M2::JobIdentifier.to_json(__v, json) } }
        end
      end
    end
  end

  # Provides information related to a job step.
  class JobStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of a step.
    member step_number : ::Int32, "stepNumber", default: 0

    # The name of a step.
    member step_name : ::String, "stepName"

    # The number of a procedure step.
    member proc_step_number : ::Int32, "procStepNumber", default: 0

    # The name of a procedure step.
    member proc_step_name : ::String, "procStepName"

    # The condition code of a step.
    member step_cond_code : ::String, "stepCondCode"

    # Specifies if a step can be restarted or not.
    member step_restartable : ::Bool, "stepRestartable", default: false

    # A registered step-level checkpoint identifier that can be used for
    # restarting an Amazon Web Services Blu Age application batch job.
    member step_checkpoint : ::Int32, "stepCheckpoint"

    # The step-level checkpoint status for an Amazon Web Services Blu Age
    # application batch job.
    member step_checkpoint_status : ::String, "stepCheckpointStatus"

    # The step-level checkpoint status for an Amazon Web Services Blu Age
    # application batch job.
    member step_checkpoint_time : ::Time, "stepCheckpointTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides step/procedure step information for a restart batch job
  # operation.
  class JobStepRestartMarker
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The step name that a batch job was restarted from.
    member from_step : ::String, "fromStep", required: true

    # The procedure step name that a batch job was restarted from.
    member from_proc_step : ::String, "fromProcStep"

    # The step name that a batch job was restarted to.
    member to_step : ::String, "toStep"

    # The procedure step name that a batch job was restarted to.
    member to_proc_step : ::String, "toProcStep"

    # Skip selected step and issue a restart from immediate successor step
    # for an Amazon Web Services Blu Age application batch job.
    member step_checkpoint : ::Int32, "stepCheckpoint"

    # The step-level checkpoint timestamp (creation or last modification)
    # for an Amazon Web Services Blu Age application batch job.
    member skip : ::Bool, "skip"

    define_shape_methods
  end

  class ListApplicationVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token returned from a previous call to this operation.
    # This specifies the next item to return. To return to the beginning of
    # the list, exclude this parameter.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of application versions to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class ListApplicationVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of application versions.
    member application_versions : ::Array(AWS::M2::ApplicationVersionSummary), "applicationVersions", required: true

    # If there are more items to return, this contains a token that is
    # passed to a subsequent call to this operation to retrieve the next set
    # of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token to control the number of applications displayed in
    # the list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of applications to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The names of the applications.
    member names : ::Array(::String), "names", ignore_serialize: true, http: {location: :query, wire: "names", list: true}

    # The unique identifier of the runtime environment where the
    # applications are deployed.
    member environment_id : ::String, "environmentId", ignore_serialize: true, http: {location: :query, wire: "environmentId"}

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a list of summary details for all the applications in a
    # runtime environment.
    member applications : ::Array(AWS::M2::ApplicationSummary), "applications", required: true

    # A pagination token that's returned when the response doesn't contain
    # all applications.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBatchJobDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token returned from a previous call to this operation.
    # This specifies the next item to return. To return to the beginning of
    # the list, exclude this parameter.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of batch job definitions to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The identifier of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # If the batch job definition is a FileBatchJobDefinition, the prefix
    # allows you to search on the file names of FileBatchJobDefinitions.
    member prefix : ::String, "prefix", ignore_serialize: true, http: {location: :query, wire: "prefix"}

    define_shape_methods
  end

  class ListBatchJobDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of batch job definitions.
    member batch_job_definitions : ::Array(AWS::M2::BatchJobDefinition::Type), "batchJobDefinitions", converter: AWS::M2::BatchJobDefinition::JSONArrayConverter, required: true

    # If there are more items to return, this contains a token that is
    # passed to a subsequent call to this operation to retrieve the next set
    # of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBatchJobExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # A pagination token to control the number of batch job executions
    # displayed in the list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of batch job executions to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The unique identifier of each batch job execution.
    member execution_ids : ::Array(::String), "executionIds", ignore_serialize: true, http: {location: :query, wire: "executionIds", list: true}

    # The name of each batch job execution.
    member job_name : ::String, "jobName", ignore_serialize: true, http: {location: :query, wire: "jobName"}

    # The status of the batch job executions.
    member status : (AWS::M2::BatchJobExecutionStatus | ::String), "status", converter: AWS::M2::Converters::BatchJobExecutionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The time after which the batch job executions started.
    member started_after : ::Time, "startedAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startedAfter"}

    # The time before the batch job executions started.
    member started_before : ::Time, "startedBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startedBefore"}

    define_shape_methods
  end

  class ListBatchJobExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a list of batch job executions for an application.
    member batch_job_executions : ::Array(AWS::M2::BatchJobExecutionSummary), "batchJobExecutions", required: true

    # A pagination token that's returned when the response doesn't contain
    # all batch job executions.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBatchJobRestartPointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the batch job execution.
    member execution_id : ::String, "executionId", ignore_serialize: true, required: true, http: {location: :label, wire: "executionId"}

    # The Amazon Web Services Secrets Manager containing user's credentials
    # for authentication and authorization for List Batch Job Restart Points
    # operation.
    member auth_secrets_manager_arn : ::String, "authSecretsManagerArn", ignore_serialize: true, http: {location: :query, wire: "authSecretsManagerArn"}

    define_shape_methods
  end

  class ListBatchJobRestartPointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns all the batch job steps and related information for a batch
    # job that previously ran.
    member batch_job_steps : ::Array(AWS::M2::JobStep), "batchJobSteps"

    define_shape_methods
  end

  class ListDataSetExportHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token returned from a previous call to this operation.
    # This specifies the next item to return. To return to the beginning of
    # the list, exclude this parameter.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of objects to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class ListDataSetExportHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data set export tasks.
    member data_set_export_tasks : ::Array(AWS::M2::DataSetExportTask), "dataSetExportTasks", required: true

    # If there are more items to return, this contains a token that is
    # passed to a subsequent call to this operation to retrieve the next set
    # of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDataSetImportHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token returned from a previous call to this operation.
    # This specifies the next item to return. To return to the beginning of
    # the list, exclude this parameter.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of objects to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The unique identifier of the application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class ListDataSetImportHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data set import tasks.
    member data_set_import_tasks : ::Array(AWS::M2::DataSetImportTask), "dataSetImportTasks", required: true

    # If there are more items to return, this contains a token that is
    # passed to a subsequent call to this operation to retrieve the next set
    # of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDataSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application for which you want to list
    # the associated data sets.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # A pagination token returned from a previous call to this operation.
    # This specifies the next item to return. To return to the beginning of
    # the list, exclude this parameter.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of objects to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The prefix of the data set name, which you can use to filter the list
    # of data sets.
    member prefix : ::String, "prefix", ignore_serialize: true, http: {location: :query, wire: "prefix"}

    # Filter dataset name matching the specified pattern. Can use * and % as
    # wild cards.
    member name_filter : ::String, "nameFilter", ignore_serialize: true, http: {location: :query, wire: "nameFilter"}

    define_shape_methods
  end

  class ListDataSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of data sets, containing information including the creation
    # time, the data set name, the data set organization, the data set
    # format, and the last time the data set was referenced or updated.
    member data_sets : ::Array(AWS::M2::DataSetSummary), "dataSets", required: true

    # If there are more items to return, this contains a token that is
    # passed to a subsequent call to this operation to retrieve the next set
    # of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token returned from a previous call to this operation.
    # This specifies the next item to return. To return to the beginning of
    # the list, exclude this parameter.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of objects to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The application identifier.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class ListDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of deployments that is returned.
    member deployments : ::Array(AWS::M2::DeploymentSummary), "deployments", required: true

    # If there are more items to return, this contains a token that is
    # passed to a subsequent call to this operation to retrieve the next set
    # of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEngineVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of target platform.
    member engine_type : (AWS::M2::EngineType | ::String), "engineType", converter: AWS::M2::Converters::EngineType, ignore_serialize: true, http: {location: :query, wire: "engineType"}

    # A pagination token returned from a previous call to this operation.
    # This specifies the next item to return. To return to the beginning of
    # the list, exclude this parameter.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of objects to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListEngineVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the engine versions.
    member engine_versions : ::Array(AWS::M2::EngineVersionsSummary), "engineVersions", required: true

    # If there are more items to return, this contains a token that is
    # passed to a subsequent call to this operation to retrieve the next set
    # of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token to control the number of runtime environments
    # displayed in the list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of runtime environments to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The names of the runtime environments. Must be unique within the
    # account.
    member names : ::Array(::String), "names", ignore_serialize: true, http: {location: :query, wire: "names", list: true}

    # The engine type for the runtime environment.
    member engine_type : (AWS::M2::EngineType | ::String), "engineType", converter: AWS::M2::Converters::EngineType, ignore_serialize: true, http: {location: :query, wire: "engineType"}

    define_shape_methods
  end

  class ListEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a list of summary details for all the runtime environments in
    # your account.
    member environments : ::Array(AWS::M2::EnvironmentSummary), "environments", required: true

    # A pagination token that's returned when the response doesn't contain
    # all the runtime environments.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # A subset of the attributes that describe a log group. In CloudWatch a
  # log group is a group of log streams that share the same retention,
  # monitoring, and access control settings.
  class LogGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of log.
    member log_type : ::String, "logType", required: true

    # **Required.**
    # The name of the log group.
    member log_group_name : ::String, "logGroupName", required: true

    define_shape_methods
  end

  # The information about the maintenance schedule.
  class MaintenanceSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time the scheduled maintenance is to start.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the scheduled maintenance is to end.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::M2::NetworkType, NetworkType,
    {Ipv4, "ipv4", ""},
    {Dual, "dual", ""},
  )

  # The scheduled maintenance for a runtime engine.
  class PendingMaintenance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maintenance schedule for the runtime engine version.
    member schedule : AWS::M2::MaintenanceSchedule, "schedule"

    # The specific runtime engine that the maintenance schedule applies to.
    member engine_version : ::String, "engineVersion"

    define_shape_methods
  end

  # The supported properties for a PO type data set.
  class PoAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format of the data set records.
    member format : ::String, "format", required: true

    # **Required.**
    # An array containing one or more filename extensions, allowing you to
    # specify which files to be included as PDS member.
    member member_file_extensions : ::Array(::String), "memberFileExtensions", required: true

    # The character set encoding of the data set.
    member encoding : ::String, "encoding"

    define_shape_methods
  end

  # The supported properties for a PO type data set.
  class PoDetailAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of the data set records.
    member format : ::String, "format", required: true

    # **Required.**
    # The character set encoding of the data set.
    member encoding : ::String, "encoding", required: true

    define_shape_methods
  end

  # The primary key for a KSDS data set.
  class PrimaryKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A positive integer value representing the offset to mark the start of
    # the primary key in the record byte array.
    member offset : ::Int32, "offset", default: 0, required: true

    # **Required.**
    # A strictly positive integer value representing the length of the
    # primary key.
    member length : ::Int32, "length", default: 0, required: true

    # A name for the Primary Key.
    member name : ::String, "name"

    define_shape_methods
  end

  # The supported properties for a PS type data set.
  class PsAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format of the data set records.
    member format : ::String, "format", required: true

    # The character set encoding of the data set.
    member encoding : ::String, "encoding"

    define_shape_methods
  end

  # The supported properties for a PS type data set.
  class PsDetailAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of the data set records.
    member format : ::String, "format", required: true

    # **Required.**
    # The character set encoding of the data set.
    member encoding : ::String, "encoding", required: true

    define_shape_methods
  end

  # The length of the records in the data set.
  class RecordLength
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum record length of a record.
    member min : ::Int32, "min", default: 0, required: true

    # **Required.**
    # The maximum record length. In case of fixed, both minimum and maximum
    # are the same.
    member max : ::Int32, "max", default: 0, required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The ID of the missing resource.
    member resource_id : ::String, "resourceId"

    # The type of the missing resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An identifier for the `StartBatchJob` API to show that it is a restart
  # operation.
  class RestartBatchJobIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `executionId` from the `StartBatchJob` response when the job ran
    # for the first time.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The step/procedure step information for a restart batch job operation.
    member job_step_restart_marker : AWS::M2::JobStepRestartMarker, "jobStepRestartMarker", required: true

    define_shape_methods
  end

  # A batch job identifier in which the batch jobs to run are identified by
  # an Amazon S3 location.
  class S3BatchJobIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket that contains the batch job definitions.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # Identifies the batch job definition. This identifier can also point to
    # any batch job definition that already exists in the application or to
    # one of the batch job definitions within the directory that is
    # specified in `keyPrefix`.
    member identifier : AWS::M2::JobIdentifier::Type, "identifier", converter: AWS::M2::JobIdentifier, required: true

    # The key prefix that specifies the path to the folder in the S3 bucket
    # that has the batch job definitions.
    member key_prefix : ::String, "keyPrefix"

    define_shape_methods
  end

  # A batch job definition contained in a script.
  class ScriptBatchJobDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the script containing the batch job definition.
    member script_name : ::String, "scriptName", required: true

    define_shape_methods
  end

  # A batch job identifier in which the batch job to run is identified by
  # the script name.
  class ScriptBatchJobIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the script containing the batch job definition.
    member script_name : ::String, "scriptName", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The ID of the resource that is exceeding the quota limit.
    member resource_id : ::String, "resourceId"

    # The type of resource that is exceeding the quota limit for Amazon Web
    # Services Mainframe Modernization.
    member resource_type : ::String, "resourceType"

    # A code that identifies the service that the exceeded quota belongs to.
    member service_code : ::String, "serviceCode"

    # The identifier of the exceeded quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # One or more quotas for Amazon Web Services Mainframe Modernization
  # exceeds the limit.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Server cannot process the request at the moment.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  class StartApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application you want to start.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class StartApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartBatchJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application associated with this batch
    # job.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the batch job.
    member batch_job_identifier : AWS::M2::BatchJobIdentifier::Type, "batchJobIdentifier", converter: AWS::M2::BatchJobIdentifier, required: true

    # The collection of batch job parameters. For details about limits for
    # keys and values, see [Coding variables in
    # JCL](https://www.ibm.com/docs/en/workload-automation/9.3.0?topic=zos-coding-variables-in-jcl).
    member job_params : ::Hash(::String, ::String), "jobParams"

    # The Amazon Web Services Secrets Manager containing user's credentials
    # for authentication and authorization for Start Batch Job execution
    # operation.
    member auth_secrets_manager_arn : ::String, "authSecretsManagerArn"

    define_shape_methods
  end

  class StartBatchJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of this execution of the batch job.
    member execution_id : ::String, "executionId", required: true

    define_shape_methods
  end

  class StopApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application you want to stop.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # Stopping an application process can take a long time. Setting this
    # parameter to true lets you force stop the application so you don't
    # need to wait until the process finishes to apply another action on the
    # application. The default value is false.
    member force_stop : ::Bool, "forceStop"

    define_shape_methods
  end

  class StopApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Defines the storage configuration for a runtime environment.
  module StorageConfiguration
    module Readers
      define_variant_readers(
        {as_efs, Variants::Efs, AWS::M2::EfsStorageConfiguration},
        {as_fsx, Variants::Fsx, AWS::M2::FsxStorageConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Defines the storage configuration for an Amazon EFS file system.
      class Efs
        getter value : AWS::M2::EfsStorageConfiguration

        def initialize(@value : AWS::M2::EfsStorageConfiguration)
        end

        include Readers
        override_variant_reader(as_efs, AWS::M2::EfsStorageConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::EfsStorageConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Defines the storage configuration for an Amazon FSx file system.
      class Fsx
        getter value : AWS::M2::FsxStorageConfiguration

        def initialize(@value : AWS::M2::FsxStorageConfiguration)
        end

        include Readers
        override_variant_reader(as_fsx, AWS::M2::FsxStorageConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::M2::FsxStorageConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Efs | Variants::Fsx | Unknown

    define_variant_factories(
      {efs, Efs, AWS::M2::EfsStorageConfiguration},
      {fsx, Fsx, AWS::M2::FsxStorageConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "efs" then Variants::Efs.new(pull)
                 when "fsx" then Variants::Fsx.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StorageConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StorageConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Efs then "efs"
              in Variants::Fsx then "fsx"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("M2::StorageConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::M2::StorageConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::M2::StorageConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::M2::StorageConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::M2::StorageConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to add to the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The identifier of the service that the throttled request was made to.
    member service_code : ::String, "serviceCode"

    # The identifier of the throttled request.
    member quota_code : ::String, "quotaCode"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The number of requests made exceeds the limit.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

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
    # The unique identifier of the application you want to update.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The current version of the application to update.
    member current_application_version : ::Int32, "currentApplicationVersion", required: true

    # The description of the application to update.
    member description : ::String, "description"

    # The application definition for this application. You can specify
    # either inline JSON or an S3 bucket location.
    member definition : AWS::M2::Definition::Type, "definition", converter: AWS::M2::Definition

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The new version of the application.
    member application_version : ::Int32, "applicationVersion", required: true

    define_shape_methods
  end

  class UpdateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the runtime environment that you want to
    # update.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # The desired capacity for the runtime environment to update. The
    # minimum possible value is 0 and the maximum is 100.
    member desired_capacity : ::Int32, "desiredCapacity"

    # The instance type for the runtime environment to update.
    member instance_type : ::String, "instanceType"

    # The version of the runtime engine for the runtime environment.
    member engine_version : ::String, "engineVersion"

    # Configures the maintenance window that you want for the runtime
    # environment. The maintenance window must have the format
    # `ddd:hh24:mi-ddd:hh24:mi` and must be less than 24 hours. The
    # following two examples are valid maintenance windows:
    # `sun:23:45-mon:00:15` or `sat:01:00-sat:03:00`.
    #
    # If you do not provide a value, a random system-generated value will be
    # assigned.
    member preferred_maintenance_window : ::String, "preferredMaintenanceWindow"

    # Indicates whether to update the runtime environment during the
    # maintenance window. The default is false. Currently, Amazon Web
    # Services Mainframe Modernization accepts the `engineVersion` parameter
    # only if `applyDuringMaintenanceWindow` is true. If any parameter other
    # than `engineVersion` is provided in `UpdateEnvironmentRequest`, it
    # will fail if `applyDuringMaintenanceWindow` is set to true.
    member apply_during_maintenance_window : ::Bool, "applyDuringMaintenanceWindow"

    # Forces the updates on the environment. This option is needed if the
    # applications in the environment are not stopped or if there are
    # ongoing application-related activities in the environment.
    #
    # If you use this option, be aware that it could lead to data corruption
    # in the applications, and that you might need to perform repair and
    # recovery procedures for the applications.
    #
    # This option is not needed if the attribute being updated is
    # `preferredMaintenanceWindow`.
    member force_update : ::Bool, "forceUpdate"

    define_shape_methods
  end

  class UpdateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the runtime environment that was updated.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The reason why it failed service validation.
    member reason : (AWS::M2::ValidationExceptionReason | ::String), "reason", converter: AWS::M2::Converters::ValidationExceptionReason

    # The list of fields that failed service validation.
    member field_list : ::Array(AWS::M2::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # One or more parameters provided in the request is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about a validation exception field.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the exception field.
    member name : ::String, "name", required: true

    # **Required.**
    # The message of the exception field.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::M2::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FeatureNotAvailable, "featureNotAvailable", ""},
    {UnsupportedEngineVersion, "unsupportedEngineVersion", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )

  # The attributes of a VSAM type data set.
  class VsamAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The record format of the data set.
    member format : ::String, "format", required: true

    # The character set used by the data set. Can be ASCII, EBCDIC, or
    # unknown.
    member encoding : ::String, "encoding"

    # Indicates whether indexes for this dataset are stored as compressed
    # values. If you have a large data set (typically > 100 Mb), consider
    # setting this flag to True.
    member compressed : ::Bool, "compressed", default: false

    # The primary key of the data set.
    member primary_key : AWS::M2::PrimaryKey, "primaryKey"

    # The alternate key definitions, if any. A legacy dataset might not have
    # any alternate key defined, but if those alternate keys definitions
    # exist, provide them as some applications will make use of them.
    member alternate_keys : ::Array(AWS::M2::AlternateKey), "alternateKeys"

    define_shape_methods
  end

  # The attributes of a VSAM type data set.
  class VsamDetailAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The character set used by the data set. Can be ASCII, EBCDIC, or
    # unknown.
    member encoding : ::String, "encoding"

    # The record format of the data set.
    member record_format : ::String, "recordFormat"

    # Indicates whether indexes for this dataset are stored as compressed
    # values. If you have a large data set (typically > 100 Mb), consider
    # setting this flag to True.
    member compressed : ::Bool, "compressed"

    # If set to True, enforces loading the data set into cache before it’s
    # used by the application.
    member cache_at_startup : ::Bool, "cacheAtStartup"

    # The primary key of the data set.
    member primary_key : AWS::M2::PrimaryKey, "primaryKey"

    # The alternate key definitions, if any. A legacy dataset might not have
    # any alternate key defined, but if those alternate keys definitions
    # exist, provide them as some applications will make use of them.
    member alternate_keys : ::Array(AWS::M2::AlternateKey), "alternateKeys"

    define_shape_methods
  end
end
