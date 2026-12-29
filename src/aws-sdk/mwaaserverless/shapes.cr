require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MWAAServerless
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient permission to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Specifies the Amazon S3 location of code artifacts that workflows use
  # during execution.
  module Code
    module Readers
      define_variant_readers(
        {as_s3_location, Variants::S3Location, AWS::MWAAServerless::S3Location},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon S3 location of the code artifacts that your workflow tasks
      # use during execution.
      class S3Location
        getter value : AWS::MWAAServerless::S3Location

        def initialize(@value : AWS::MWAAServerless::S3Location)
        end

        include Readers
        override_variant_reader(as_s3_location, AWS::MWAAServerless::S3Location)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MWAAServerless::S3Location.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Location | Unknown

    define_variant_factories(
      {s3_location, S3Location, AWS::MWAAServerless::S3Location},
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
                 when "S3Location" then Variants::S3Location.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Code",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Code",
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
              in Variants::S3Location then "S3Location"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MWAAServerless::Code::Unknown"))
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
        pull.read_array { arr << ::AWS::MWAAServerless::Code.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MWAAServerless::Code.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MWAAServerless::Code.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MWAAServerless::Code.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The unique identifier of the resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The type of the resource.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # You cannot create a resource that already exists, or the resource is in
  # a state that prevents the requested operation.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateAirflowUiUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the number of seconds that the launch URL stays valid. This
    # value limits only the time to open the URL, not the length of the UI
    # session. The default is 300.
    member expires_in_seconds : ::Int32, "ExpiresInSeconds"

    # Specifies the number of seconds that the UI session lasts, starting
    # from when you call this operation. The default is 43200 (12 hours).
    member session_duration_in_seconds : ::Int32, "SessionDurationInSeconds"

    define_shape_methods
  end

  class CreateAirflowUiUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The launch URL that opens the Airflow UI. Open it in a browser before
    # `UrlExpiresAt`. The UI session uses the permissions of the identity
    # that called this operation.
    member authorized_url : ::String, "AuthorizedUrl", required: true

    # **Required.**
    # The URL starts a UI session that has this identifier.
    member session_id : ::String, "SessionId", required: true

    # **Required.**
    # The launch URL stops being valid at this time. The value is in ISO
    # 8601 date-time format.
    member url_expires_at : ::Time, "UrlExpiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The UI session ends at this time. The value is in ISO 8601 date-time
    # format. After this time, create a new URL to open the UI again.
    member session_expires_at : ::Time, "SessionExpiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authorized_url="
      io << "[REDACTED]"
      io << ", session_id="
      io << "[REDACTED]"
      io << ", url_expires_at="
      @url_expires_at.inspect(io)
      io << ", session_expires_at="
      @session_expires_at.inspect(io)
      io << ">"
    end
  end

  class CreateWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workflow. You must use unique workflow names within
    # your Amazon Web Services account. The service generates a unique
    # identifier that is appended to ensure temporal uniqueness across the
    # account lifecycle.
    member name : ::String, "Name", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. This token prevents duplicate workflow
    # creation requests.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The Amazon S3 location where the workflow definition file is stored.
    # This must point to a valid YAML file that defines the workflow
    # structure using supported Amazon Web Services operators and tasks.
    # Amazon Managed Workflows for Apache Airflow Serverless takes a
    # snapshot of the definition at creation time, so subsequent changes to
    # the Amazon S3 object will not affect the workflow unless you create a
    # new version. In your YAML definition, include task dependencies,
    # scheduling information, and operator configurations that are
    # compatible with the Amazon Managed Workflows for Apache Airflow
    # Serverless execution environment.
    member definition_s3_location : AWS::MWAAServerless::DefinitionS3Location, "DefinitionS3Location", required: true

    # The location of code artifacts in Amazon S3 for the workflow. The
    # service copies the code from this location at the time of the request.
    member code : AWS::MWAAServerless::Code::Type, "Code", converter: AWS::MWAAServerless::Code

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that Amazon Managed
    # Workflows for Apache Airflow Serverless assumes when executing the
    # workflow. This role must have the necessary permissions to access the
    # required Amazon Web Services services and resources that your workflow
    # tasks will interact with. The role is used for task execution in the
    # isolated, multi-tenant environment and should follow the principle of
    # least privilege. Amazon Managed Workflows for Apache Airflow
    # Serverless validates role access during workflow creation but runtime
    # permission checks are performed by the target services.
    member role_arn : ::String, "RoleArn", required: true

    # An optional description of the workflow that you can use to provide
    # additional context about the workflow's purpose and functionality.
    member description : ::String, "Description"

    # The configuration for encrypting workflow data at rest and in transit.
    # Specifies the encryption type and optional KMS key for
    # customer-managed encryption.
    member encryption_configuration : AWS::MWAAServerless::EncryptionConfiguration, "EncryptionConfiguration"

    # The configuration for workflow logging. Specifies the CloudWatch log
    # group where workflow execution logs are stored. Amazon Managed
    # Workflows for Apache Airflow Serverless automatically exports worker
    # logs and task-level information to the specified log group in your
    # account using remote logging functionality. This provides
    # comprehensive observability for debugging and monitoring workflow
    # execution across the distributed, serverless environment.
    member logging_configuration : AWS::MWAAServerless::LoggingConfiguration, "LoggingConfiguration"

    # The version of the Amazon Managed Workflows for Apache Airflow
    # Serverless engine that you want to use for this workflow. This
    # determines the feature set, supported operators, and execution
    # environment capabilities available to your workflow. Amazon Managed
    # Workflows for Apache Airflow Serverless maintains backward
    # compatibility across versions while introducing new features and
    # improvements. Currently supports version 1 with plans for additional
    # versions as the service evolves.
    member engine_version : ::Int32, "EngineVersion"

    # Network configuration for the workflow execution environment,
    # including VPC security groups and subnets for secure network access.
    # When specified, Amazon Managed Workflows for Apache Airflow Serverless
    # deploys ECS worker tasks in your customer VPC to provide secure
    # connectivity to your resources. If not specified, tasks run in the
    # service's default worker VPC with network isolation from other
    # customers. This configuration enables secure access to VPC-only
    # resources like RDS databases or private endpoints.
    member network_configuration : AWS::MWAAServerless::NetworkConfiguration, "NetworkConfiguration"

    # The environment variables to set for tasks in the workflow. If you
    # don't specify this parameter, the workflow has no environment
    # variables.
    member environment : AWS::MWAAServerless::Environment, "Environment"

    # A map of tags to assign to the workflow resource. Tags are key-value
    # pairs that are used for resource organization and cost allocation.
    member tags : ::Hash(::String, ::String), "Tags"

    # The trigger mode for the workflow execution.
    member trigger_mode : ::String, "TriggerMode"

    # Specifies whether scheduled runs of the workflow carry your identity
    # context in addition to the execution role. Identity context is
    # information about your user identity that Amazon Web Services
    # propagates with your credentials, for example when you sign in through
    # IAM Identity Center. Specify one of the following values:
    #
    # - `EXECUTION_ROLE` – If you specify this value, scheduled runs use
    #   only the execution role that you specify in `RoleArn`. This is the
    #   default value.
    # - `ORIGIN_IDENTITY` – If you specify this value, scheduled runs use
    #   the execution role that you specify in `RoleArn`, with your identity
    #   context attached. To use this value, the workflow definition must
    #   include a schedule. The credentials that you sign the request with
    #   must also include identity context.
    #
    # If you don't specify this parameter, scheduled runs use
    # `EXECUTION_ROLE`.
    member on_behalf_of : (AWS::MWAAServerless::OnBehalfOfIdentity | ::String), "OnBehalfOf", converter: AWS::MWAAServerless::Converters::OnBehalfOfIdentity

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", definition_s3_location="
      @definition_s3_location.inspect(io)
      io << ", code="
      @code.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", logging_configuration="
      @logging_configuration.inspect(io)
      io << ", engine_version="
      @engine_version.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", environment="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", trigger_mode="
      @trigger_mode.inspect(io)
      io << ", on_behalf_of="
      @on_behalf_of.inspect(io)
      io << ">"
    end
  end

  class CreateWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the newly created workflow. This ARN
    # uniquely identifies the workflow resource.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # The timestamp when the workflow was created, in ISO 8601 date-time
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # A unique identifier for this revision of the workflow configuration.
    # This ID changes when the workflow is updated and you can use it for
    # optimistic concurrency control in update operations. The revision ID
    # helps prevent conflicting updates and ensures that updates are applied
    # to the expected version of the workflow configuration.
    member revision_id : ::String, "RevisionId"

    # The current status of the workflow. Possible values are `READY`
    # (workflow is ready to run) and `DELETING` (workflow is being deleted).
    member workflow_status : (AWS::MWAAServerless::WorkflowStatus | ::String), "WorkflowStatus", converter: AWS::MWAAServerless::Converters::WorkflowStatus

    # The version identifier of the workflow. This is a service-generated
    # alphanumeric string that uniquely identifies this version of the
    # workflow. Amazon Managed Workflows for Apache Airflow Serverless uses
    # a version-first approach where each workflow can have multiple
    # immutable versions, which allows you to maintain different
    # configurations and roll back to previous versions as needed. The
    # version identifier is used in ARNs and API operations to reference
    # specific workflow versions.
    member workflow_version : ::String, "WorkflowVersion"

    # A Boolean flag that indicates whether this workflow version is the
    # latest version of the workflow.
    member is_latest_version : ::Bool, "IsLatestVersion"

    # Warning messages generated during workflow creation.
    member warnings : ::Array(::String), "Warnings"

    define_shape_methods
  end

  # Specifies the Amazon S3 location of a workflow definition file. This
  # structure contains the bucket name, object key, and optional version ID
  # for the workflow definition. Amazon Managed Workflows for Apache Airflow
  # Serverless takes a snapshot of the definition file at the time of
  # workflow creation or update, ensuring that the workflow behavior remains
  # consistent even if the source file is modified. The definition must be a
  # valid YAML file that uses supported Amazon Web Services operators and
  # Amazon Managed Workflows for Apache Airflow Serverless syntax.
  class DefinitionS3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Amazon S3 bucket that contains the workflow definition
    # file.
    member bucket : ::String, "Bucket", required: true

    # **Required.**
    # The key (name) of the workflow definition file within the S3 bucket.
    member object_key : ::String, "ObjectKey", required: true

    # Optional. The version ID of the workflow definition file in Amazon S3.
    # If you don't specify a version, we use the latest version.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  class DeleteWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow you want to delete.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # Optional. The specific version of the workflow to delete. If not
    # specified, all versions of the workflow are deleted.
    member workflow_version : ::String, "WorkflowVersion"

    define_shape_methods
  end

  class DeleteWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted workflow.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # The version of the workflow that was deleted.
    member workflow_version : ::String, "WorkflowVersion"

    define_shape_methods
  end

  # Configuration for encrypting workflow data at rest and in transit.
  # Amazon Managed Workflows for Apache Airflow Serverless provides
  # comprehensive encryption capabilities to protect sensitive workflow
  # data, parameters, and execution logs. When using customer-managed keys,
  # the service integrates with Amazon Web Services KMS to provide
  # fine-grained access control and audit capabilities. Encryption is
  # applied consistently across the distributed execution environment
  # including task containers, metadata storage, and log streams.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of encryption to use. Values are `AWS_MANAGED_KEY` (Amazon
    # Web Services manages the encryption key) or `CUSTOMER_MANAGED_KEY`
    # (you provide a KMS key).
    member type_ : (AWS::MWAAServerless::EncryptionType | ::String), "Type", converter: AWS::MWAAServerless::Converters::EncryptionType, required: true

    # The ID or ARN of the Amazon Web Services KMS key to use for
    # encryption. Required when `Type` is `CUSTOMER_MANAGED_KEY`.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAAServerless::EncryptionType, EncryptionType,
    {AwsManagedKey, "AWS_MANAGED_KEY", ""},
    {CustomerManagedKey, "CUSTOMER_MANAGED_KEY", ""},
  )

  # Contains the environment variables that tasks in a workflow use during
  # execution.
  class Environment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of environment variable names to values. Your workflow tasks use
    # these variables while they run. You can specify up to 50 environment
    # variables. Each name must be between 1 and 128 characters, start with
    # a letter, and contain only letters, numbers, and underscores. Each
    # value can be up to 255 characters.
    #
    # Names that start with `AWS_` or `AIRFLOW__` are reserved. You can use
    # the following Apache Airflow secrets backend settings, which are
    # exceptions:
    #
    # - `AIRFLOW__WORKERS__SECRETS_BACKEND` – The secrets backend class
    #   that workers use.
    # - `AIRFLOW__WORKERS__SECRETS_BACKEND_KWARGS` – The keyword arguments
    #   for the secrets backend, as a JSON string.
    # - `AIRFLOW__WORKERS__SECRETS_BACKEND_KWARG__*` – Names with this
    #   prefix, for additional secrets backend configuration.
    #
    # If you set `EncryptionConfiguration` to use a customer managed AWS KMS
    # key, we encrypt the environment variables with that key. Otherwise, we
    # store them with default encryption at rest.
    member variables : ::Hash(::String, ::String), "Variables"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " variables="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetTaskInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow that contains the task
    # instance.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # **Required.**
    # The unique identifier of the task instance to retrieve.
    member task_instance_id : ::String, "TaskInstanceId", required: true

    # **Required.**
    # The unique identifier of the workflow run that contains the task
    # instance.
    member run_id : ::String, "RunId", required: true

    define_shape_methods
  end

  class GetTaskInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow that contains this task
    # instance.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # **Required.**
    # The unique identifier of the workflow run that contains this task
    # instance.
    member run_id : ::String, "RunId", required: true

    # **Required.**
    # The unique identifier of this task instance.
    member task_instance_id : ::String, "TaskInstanceId", required: true

    # The version of the workflow that contains this task instance.
    member workflow_version : ::String, "WorkflowVersion"

    # The current status of the task instance.
    member status : (AWS::MWAAServerless::TaskInstanceStatus | ::String), "Status", converter: AWS::MWAAServerless::Converters::TaskInstanceStatus

    # The duration of the task instance execution in seconds. This value is
    # null if the task is not complete.
    member duration_in_seconds : ::Int32, "DurationInSeconds"

    # The name of the Apache Airflow operator used for this task instance.
    member operator_name : ::String, "OperatorName"

    # The timestamp when the task instance was last modified, in ISO 8601
    # date-time format.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the task instance completed execution, in ISO 8601
    # date-time format. This value is null if the task is not complete.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the task instance started execution, in ISO 8601
    # date-time format. This value is null if the task has not started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter

    # The attempt number for this task instance.
    member attempt_number : ::Int32, "AttemptNumber"

    # The error message if the task instance failed. This value is null if
    # the task completed successfully.
    member error_message : ::String, "ErrorMessage"

    # The unique identifier of the task definition within the workflow.
    member task_id : ::String, "TaskId"

    # The CloudWatch log stream name for this task instance execution.
    member log_stream : ::String, "LogStream"

    # Cross-communication data exchanged between tasks in the workflow
    # execution.
    member xcom : ::Hash(::String, ::String), "Xcom"

    define_shape_methods
  end

  class GetWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow you want to retrieve.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # Optional. The specific version of the workflow to retrieve. If not
    # specified, the latest version is returned.
    member workflow_version : ::String, "WorkflowVersion"

    define_shape_methods
  end

  class GetWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # The version identifier of the workflow.
    member workflow_version : ::String, "WorkflowVersion"

    # The name of the workflow.
    member name : ::String, "Name"

    # The description of the workflow.
    member description : ::String, "Description"

    # The timestamp when the workflow was created, in ISO 8601 date-time
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the workflow was last modified, in ISO 8601
    # date-time format.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The encryption configuration for the workflow.
    member encryption_configuration : AWS::MWAAServerless::EncryptionConfiguration, "EncryptionConfiguration"

    # The logging configuration for the workflow.
    member logging_configuration : AWS::MWAAServerless::LoggingConfiguration, "LoggingConfiguration"

    # The version of the Amazon Managed Workflows for Apache Airflow
    # Serverless engine that this workflow uses.
    member engine_version : ::Int32, "EngineVersion"

    # The current status of the workflow.
    member workflow_status : (AWS::MWAAServerless::WorkflowStatus | ::String), "WorkflowStatus", converter: AWS::MWAAServerless::Converters::WorkflowStatus

    # The Amazon S3 location of the workflow definition file.
    member definition_s3_location : AWS::MWAAServerless::DefinitionS3Location, "DefinitionS3Location"

    # The Amazon S3 location of the code artifacts provided during workflow
    # creation or update.
    member code : AWS::MWAAServerless::Code::Type, "Code", converter: AWS::MWAAServerless::Code

    # The time at which the code artifacts were copied for this workflow, in
    # ISO 8601 date-time format.
    member code_snapshotted_at : ::Time, "CodeSnapshottedAt", converter: AWS::JSON::DateTimeStringConverter

    # The schedule configuration for the workflow. Only one version of a
    # workflow can have an active schedule at any given time.
    member schedule_configuration : AWS::MWAAServerless::ScheduleConfiguration, "ScheduleConfiguration"

    # The Amazon Resource Name (ARN) of the IAM role used for workflow
    # execution.
    member role_arn : ::String, "RoleArn"

    # The network configuration for the workflow execution environment.
    member network_configuration : AWS::MWAAServerless::NetworkConfiguration, "NetworkConfiguration"

    # The environment variables that tasks in the workflow use during
    # execution.
    member environment : AWS::MWAAServerless::Environment, "Environment"

    # The trigger mode for the workflow execution.
    member trigger_mode : ::String, "TriggerMode"

    # The workflow definition content.
    member workflow_definition : ::String, "WorkflowDefinition"

    # Details about the identity context that scheduled runs of the workflow
    # carry in addition to the execution role. Amazon Managed Workflows for
    # Apache Airflow Serverless returns this field only when the workflow
    # has `OnBehalfOf` set to `ORIGIN_IDENTITY`.
    member on_behalf_of : AWS::MWAAServerless::OnBehalfOfDetails, "OnBehalfOf"

    # The status of the identity context that scheduled runs of the workflow
    # carry. Amazon Managed Workflows for Apache Airflow Serverless returns
    # this field only when the workflow has `OnBehalfOf` set to
    # `ORIGIN_IDENTITY`.
    member identity_context_status : AWS::MWAAServerless::IdentityContextStatus, "IdentityContextStatus"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workflow_arn="
      @workflow_arn.inspect(io)
      io << ", workflow_version="
      @workflow_version.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", modified_at="
      @modified_at.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", logging_configuration="
      @logging_configuration.inspect(io)
      io << ", engine_version="
      @engine_version.inspect(io)
      io << ", workflow_status="
      @workflow_status.inspect(io)
      io << ", definition_s3_location="
      @definition_s3_location.inspect(io)
      io << ", code="
      @code.inspect(io)
      io << ", code_snapshotted_at="
      @code_snapshotted_at.inspect(io)
      io << ", schedule_configuration="
      @schedule_configuration.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", environment="
      io << "[REDACTED]"
      io << ", trigger_mode="
      @trigger_mode.inspect(io)
      io << ", workflow_definition="
      @workflow_definition.inspect(io)
      io << ", on_behalf_of="
      io << "[REDACTED]"
      io << ", identity_context_status="
      @identity_context_status.inspect(io)
      io << ">"
    end
  end

  class GetWorkflowRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow that contains the run.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # **Required.**
    # The unique identifier of the workflow run to retrieve.
    member run_id : ::String, "RunId", required: true

    define_shape_methods
  end

  class GetWorkflowRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the workflow that contains this run.
    member workflow_arn : ::String, "WorkflowArn"

    # The version of the workflow that is used for this run.
    member workflow_version : ::String, "WorkflowVersion"

    # The unique identifier of this workflow run.
    member run_id : ::String, "RunId"

    # The type of workflow run. Values are `ON_DEMAND` (manually triggered)
    # or `SCHEDULED` (automatically triggered by schedule).
    member run_type : (AWS::MWAAServerless::RunType | ::String), "RunType", converter: AWS::MWAAServerless::Converters::RunType

    # Parameters that were overridden for this specific workflow run.
    member override_parameters : ::Hash(::String, ::AWS::Document), "OverrideParameters"

    # Detailed information about the workflow run execution, including
    # timing, status, and task instances.
    member run_detail : AWS::MWAAServerless::WorkflowRunDetail, "RunDetail"

    # Details about the identity context that the workflow run carries in
    # addition to the execution role. Amazon Managed Workflows for Apache
    # Airflow Serverless returns this field only for runs that execute with
    # identity context, such as scheduled runs of a workflow that has
    # `OnBehalfOf` set to `ORIGIN_IDENTITY`. A run that you start with
    # credentials that include identity context can also return this field,
    # whatever the `OnBehalfOf` value of the workflow is.
    member on_behalf_of : AWS::MWAAServerless::OnBehalfOfDetails, "OnBehalfOf"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workflow_arn="
      @workflow_arn.inspect(io)
      io << ", workflow_version="
      @workflow_version.inspect(io)
      io << ", run_id="
      @run_id.inspect(io)
      io << ", run_type="
      @run_type.inspect(io)
      io << ", override_parameters="
      io << "[REDACTED]"
      io << ", run_detail="
      @run_detail.inspect(io)
      io << ", on_behalf_of="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes whether scheduled runs of a workflow version can still carry
  # the identity context from the request that created that version. Amazon
  # Managed Workflows for Apache Airflow Serverless returns this information
  # only for workflows that have `OnBehalfOf` set to `ORIGIN_IDENTITY`.
  class IdentityContextStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identity context has one of the following statuses:
    #
    # - `ACTIVE` – Scheduled runs can carry the identity context.
    # - `EXPIRED` – Scheduled runs can't carry the identity context, and
    #   they fail until you update the workflow with `OnBehalfOf` set to
    #   `ORIGIN_IDENTITY` again. Sign the update request with credentials
    #   that include the identity context that you want scheduled runs to
    #   carry.
    member status : (AWS::MWAAServerless::IdentityContextStatusValue | ::String), "Status", converter: AWS::MWAAServerless::Converters::IdentityContextStatusValue

    # This message explains why `Status` is `EXPIRED`, for example because
    # the identity context reached its maximum lifetime or was revoked.
    # Amazon Managed Workflows for Apache Airflow Serverless returns this
    # field only when `Status` is `EXPIRED`.
    member reason : ::String, "Reason"

    # This value is the latest time that scheduled runs can carry the
    # identity context, in ISO 8601 date-time format. Amazon Managed
    # Workflows for Apache Airflow Serverless can't renew the identity
    # context past this time. For IAM Identity Center users, the background
    # session duration that you configure sets this limit. To extend it,
    # update the workflow with `OnBehalfOf` set to `ORIGIN_IDENTITY` again.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAAServerless::IdentityContextStatusValue, IdentityContextStatusValue,
    {Active, "ACTIVE", ""},
    {Expired, "EXPIRED", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The number of seconds to wait before retrying the operation.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds"

    define_shape_methods
  end

  # An unexpected server-side error occurred during request processing.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which to list tags.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of tags that are associated with the resource, where each tag
    # consists of a key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class ListTaskInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow that contains the run.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # **Required.**
    # The unique identifier of the workflow run for which you want a list of
    # task instances.
    member run_id : ::String, "RunId", required: true

    # The maximum number of task instances to return in a single response.
    member max_results : ::Int32, "MaxResults"

    # The pagination token you need to use to retrieve the next set of
    # results. This value is returned from a previous call to
    # `ListTaskInstances`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTaskInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of task instance summaries for the specified workflow run.
    member task_instances : ::Array(AWS::MWAAServerless::TaskInstanceSummary), "TaskInstances"

    # The pagination token you need to use to retrieve the next set of
    # results. This value is null if there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWorkflowRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of workflow runs to return in a single response.
    member max_results : ::Int32, "MaxResults"

    # The pagination token you need to use to retrieve the next set of
    # results. This value is returned from a previous call to
    # `ListWorkflowRuns`.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow for which you want a
    # list of runs.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # Optional. The specific version of the workflow for which you want a
    # list of runs. If not specified, runs for all versions are returned.
    member workflow_version : ::String, "WorkflowVersion"

    define_shape_methods
  end

  class ListWorkflowRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of workflow run summaries for the specified workflow.
    member workflow_runs : ::Array(AWS::MWAAServerless::WorkflowRunSummary), "WorkflowRuns"

    # The pagination token you need to use to retrieve the next set of
    # results. This value is null if there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWorkflowVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of workflow versions to return in a single
    # response.
    member max_results : ::Int32, "MaxResults"

    # The pagination token you need to use to retrieve the next set of
    # results. This value is returned from a previous call to
    # `ListWorkflowVersions`.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow for which you want to
    # list versions.
    member workflow_arn : ::String, "WorkflowArn", required: true

    define_shape_methods
  end

  class ListWorkflowVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of workflow version summaries for the specified workflow.
    member workflow_versions : ::Array(AWS::MWAAServerless::WorkflowVersionSummary), "WorkflowVersions"

    # The pagination token you need to use to retrieve the next set of
    # results. This value is null if there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWorkflowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of workflows you want to return in a single
    # response.
    member max_results : ::Int32, "MaxResults"

    # The pagination token you need to use to retrieve the next set of
    # results. This value is returned from a previous call to
    # `ListWorkflows`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWorkflowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of workflow summaries for all workflows in your account.
    member workflows : ::Array(AWS::MWAAServerless::WorkflowSummary), "Workflows", required: true

    # The pagination token you need to use to retrieve the next set of
    # results. This value is null if there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Configuration for workflow logging that specifies where you should store
  # your workflow execution logs. Amazon Managed Workflows for Apache
  # Airflow Serverless provides comprehensive logging capabilities that
  # capture workflow execution details, task-level information, and system
  # events. Logs are automatically exported to your specified CloudWatch log
  # group using remote logging functionality, providing centralized
  # observability across the distributed, multi-tenant execution
  # environment. This enables effective debugging, monitoring, and
  # compliance auditing of workflow executions.
  class LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the CloudWatch log group where workflow execution logs are
    # stored.
    member log_group_name : ::String, "LogGroupName", required: true

    define_shape_methods
  end

  # Network configuration for workflow execution. Specifies VPC security
  # groups and subnets for secure network access. When provided, Amazon
  # Managed Workflows for Apache Airflow Serverless deploys ECS worker tasks
  # in your specified VPC configuration, enabling secure access to VPC-only
  # resources. The service uses a proxy API container architecture where one
  # container handles external communication while the worker container
  # connects to your VPC for task execution. This design provides both
  # security isolation and connectivity flexibility.
  class NetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of VPC security group IDs to associate with the workflow
    # execution environment.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # A list of VPC subnet IDs where the workflow execution environment is
    # deployed.
    member subnet_ids : ::Array(::String), "SubnetIds"

    define_shape_methods
  end

  # Describes the identity context that a workflow or workflow run carries
  # in addition to the execution role. For a workflow, Amazon Managed
  # Workflows for Apache Airflow Serverless returns this information only
  # when the workflow has `OnBehalfOf` set to `ORIGIN_IDENTITY`. For a
  # workflow run, Amazon Managed Workflows for Apache Airflow Serverless
  # returns this information only when the run executes with identity
  # context, whatever the `OnBehalfOf` value of the workflow is.
  class OnBehalfOfDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The display identifier from the identity context that the workflow or
    # workflow run carries, such as an email address or user ID.
    member subject : ::String, "Subject"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " subject="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies whether scheduled runs of a workflow carry identity context in
  # addition to the execution role.
  ::AWS::Core.define_aws_enum(::AWS::MWAAServerless::OnBehalfOfIdentity, OnBehalfOfIdentity,
    {ExecutionRole, "EXECUTION_ROLE", "Specifies that scheduled runs use only the execution role of the workflow.\nThis is the default value."},
    {OriginIdentity, "ORIGIN_IDENTITY", "Specifies that scheduled runs use the execution role of the workflow, with\nthe identity context from the request that created the workflow version\nattached. Identity context is information about your user identity that\nAmazon Web Services propagates with your credentials, for example when you\nsign in through IAM Identity Center. To set this value, sign the request\nwith credentials that include identity context."},
  )

  struct OperationTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation timed out.
  class OperationTimeoutException < ServiceError
    json_error OperationTimeoutExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The unique identifier of the resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The type of the resource.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The specified resource was not found. You can only access or modify a
  # resource that already exists.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Summary information about a workflow run's execution details, including
  # status and timing information.
  class RunDetailSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the workflow run.
    member status : (AWS::MWAAServerless::WorkflowRunStatus | ::String), "Status", converter: AWS::MWAAServerless::Converters::WorkflowRunStatus

    # The timestamp when the workflow run was created, in ISO 8601 date-time
    # format.
    member created_on : ::Time, "CreatedOn", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the workflow run started execution, in ISO 8601
    # date-time format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the workflow run completed execution, in ISO 8601
    # date-time format. This value is null if the run is not complete.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAAServerless::RunType, RunType,
    {OnDemand, "ON_DEMAND", ""},
    {Scheduled, "SCHEDULED", ""},
  )

  # Specifies the Amazon S3 location of code artifacts that workflows use
  # during execution.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Amazon S3 bucket.
    member bucket : ::String, "Bucket", required: true

    # **Required.**
    # The key of the code artifact within the Amazon S3 bucket.
    member object_key : ::String, "ObjectKey", required: true

    # Specifies the version ID of the object in Amazon S3. If you don't
    # specify a version, we use the latest version.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  # Contains the configuration used to schedule automated workflow
  # execution. Only one version of a workflow can have an active schedule at
  # any time.
  class ScheduleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The schedule expression that determines when the workflow runs, as
    # specified in the `schedule` parameter of the workflow's YAML
    # definition. You can specify one of the following types of schedule
    # expressions:
    #
    # - Apache Airflow cron expression – Five fields, such as `0 12 1 *
    #   *`.
    # - Apache Airflow schedule preset – `@hourly`, `@daily`, `@weekly`,
    #   `@monthly`, `@yearly`, or `@annually`.
    # - EventBridge Scheduler rate expression – For example, `rate(5
    #   minutes)`. Supported units are minutes, hours, and days.
    # - EventBridge Scheduler cron expression – Six fields, such as
    #   `cron(0 12 * * ? *)`.
    #
    # In a cron expression, specify either a day-of-month or a day-of-week,
    # not both.
    member cron_expression : ::String, "CronExpression"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The unique identifier of the resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The type of resource affected.
    member resource_type : ::String, "ResourceType"

    # **Required.**
    # The code for the service.
    member service_code : ::String, "ServiceCode"

    # **Required.**
    # The code of the quota.
    member quota_code : ::String, "QuotaCode"

    define_shape_methods
  end

  # The request exceeds the service quota for Amazon Managed Workflows for
  # Apache Airflow Serverless resources. This can occur when you attempt to
  # create more workflows than allowed, exceed concurrent workflow run
  # limits, or surpass task execution limits. Amazon Managed Workflows for
  # Apache Airflow Serverless implements admission control using
  # DynamoDB-based counters to manage resource utilization across the
  # multi-tenant environment. Contact Amazon Web Services Support to request
  # quota increases if you need higher limits for your use case.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  class StartWorkflowRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow you want to run.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. This token prevents duplicate workflow run
    # requests.
    member client_token : ::String, "ClientToken"

    # Optional parameters to override default workflow parameters for this
    # specific run. These parameters are passed to the workflow during
    # execution and can be used to customize behavior without modifying the
    # workflow definition. Parameters are made available as environment
    # variables to tasks and you can reference them within the YAML workflow
    # definition using standard parameter substitution syntax.
    member override_parameters : ::Hash(::String, ::AWS::Document), "OverrideParameters"

    # Optional. The specific version of the workflow to execute. If you
    # don't specify a version, we use the latest version.
    member workflow_version : ::String, "WorkflowVersion"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workflow_arn="
      @workflow_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", override_parameters="
      io << "[REDACTED]"
      io << ", workflow_version="
      @workflow_version.inspect(io)
      io << ">"
    end
  end

  class StartWorkflowRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the newly started workflow run.
    member run_id : ::String, "RunId"

    # The initial status of the workflow run. This is typically `STARTING`
    # when you first create the run.
    member status : (AWS::MWAAServerless::WorkflowRunStatus | ::String), "Status", converter: AWS::MWAAServerless::Converters::WorkflowRunStatus

    # The timestamp when the workflow run was started, in ISO 8601 date-time
    # format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class StopWorkflowRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow that contains the run
    # you want to stop.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # **Required.**
    # The unique identifier of the workflow run to stop.
    member run_id : ::String, "RunId", required: true

    define_shape_methods
  end

  class StopWorkflowRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the workflow that contains the
    # stopped run.
    member workflow_arn : ::String, "WorkflowArn"

    # The version of the workflow that was stopped.
    member workflow_version : ::String, "WorkflowVersion"

    # The unique identifier of the stopped workflow run.
    member run_id : ::String, "RunId"

    # The status of the workflow run after the stop operation. This is
    # typically `STOPPING` or `STOPPED`.
    member status : (AWS::MWAAServerless::WorkflowRunStatus | ::String), "Status", converter: AWS::MWAAServerless::Converters::WorkflowRunStatus

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which to add tags.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A map of tags to add to the resource. Each tag consists of a key-value
    # pair.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAAServerless::TaskInstanceStatus, TaskInstanceStatus,
    {Queued, "QUEUED", ""},
    {Failed, "FAILED", ""},
    {Scheduled, "SCHEDULED", ""},
    {Running, "RUNNING", ""},
    {Success, "SUCCESS", ""},
    {UpForReschedule, "UP_FOR_RESCHEDULE", ""},
    {UpForRetry, "UP_FOR_RETRY", ""},
    {UpstreamFailed, "UPSTREAM_FAILED", ""},
    {Removed, "REMOVED", ""},
    {Restarting, "RESTARTING", ""},
    {Deferred, "DEFERRED", ""},
    {None, "NONE", ""},
    {Cancelled, "CANCELLED", ""},
    {Timeout, "TIMEOUT", ""},
  )

  # Summary information about a task instance within a workflow run,
  # including its status and execution details.
  class TaskInstanceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the workflow that contains this task
    # instance.
    member workflow_arn : ::String, "WorkflowArn"

    # The version of the workflow that contains this task instance.
    member workflow_version : ::String, "WorkflowVersion"

    # The unique identifier of the workflow run that contains this task
    # instance.
    member run_id : ::String, "RunId"

    # The unique identifier of this task instance.
    member task_instance_id : ::String, "TaskInstanceId"

    # The current status of the task instance.
    member status : (AWS::MWAAServerless::TaskInstanceStatus | ::String), "Status", converter: AWS::MWAAServerless::Converters::TaskInstanceStatus

    # The duration of the task instance execution in seconds. This value is
    # null if the task is not complete.
    member duration_in_seconds : ::Int32, "DurationInSeconds"

    # The name of the Apache Airflow operator used for this task instance.
    member operator_name : ::String, "OperatorName"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The code for the service.
    member service_code : ::String, "ServiceCode"

    # **Required.**
    # The code of the quota.
    member quota_code : ::String, "QuotaCode"

    # The number of seconds to wait before retrying the operation.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds"

    define_shape_methods
  end

  # The request was denied because too many requests were made in a short
  # period, exceeding the service rate limits. Amazon Managed Workflows for
  # Apache Airflow Serverless implements throttling controls to ensure fair
  # resource allocation across all customers in the multi-tenant
  # environment. This helps maintain service stability and performance. If
  # you encounter throttling, implement exponential backoff and retry logic
  # in your applications, or consider distributing your API calls over a
  # longer time period.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource from which to remove
    # tags.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of tag keys to remove from the resource. Only the keys are
    # required; the values are ignored.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow you want to update.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # **Required.**
    # The Amazon S3 location where the updated workflow definition file is
    # stored.
    member definition_s3_location : AWS::MWAAServerless::DefinitionS3Location, "DefinitionS3Location", required: true

    # The location of code artifacts in Amazon S3 for the updated workflow.
    # The service copies the code from this location at the time of the
    # request.
    member code : AWS::MWAAServerless::Code::Type, "Code", converter: AWS::MWAAServerless::Code

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that Amazon Managed
    # Workflows for Apache Airflow Serverless assumes when it executes the
    # updated workflow.
    member role_arn : ::String, "RoleArn", required: true

    # An updated description for the workflow.
    member description : ::String, "Description"

    # Updated logging configuration for the workflow.
    member logging_configuration : AWS::MWAAServerless::LoggingConfiguration, "LoggingConfiguration"

    # The version of the Amazon Managed Workflows for Apache Airflow
    # Serverless engine that you want to use for the updated workflow.
    member engine_version : ::Int32, "EngineVersion"

    # Updated network configuration for the workflow execution environment.
    member network_configuration : AWS::MWAAServerless::NetworkConfiguration, "NetworkConfiguration"

    # The environment variables to set for tasks in the workflow.
    #
    # **Important:**
    #
    # The variables that you specify replace all existing environment
    # variables for the workflow. If you don't specify this parameter, the
    # workflow has no environment variables. To keep existing environment
    # variables, include them in the request.
    member environment : AWS::MWAAServerless::Environment, "Environment"

    # The trigger mode for the workflow execution.
    member trigger_mode : ::String, "TriggerMode"

    # Specifies whether scheduled runs of the new workflow version carry
    # your identity context in addition to the execution role. Identity
    # context is information about your user identity that Amazon Web
    # Services propagates with your credentials, for example when you sign
    # in through IAM Identity Center. Specify one of the following values:
    #
    # - `EXECUTION_ROLE` – If you specify this value, scheduled runs use
    #   only the execution role that you specify in `RoleArn`.
    # - `ORIGIN_IDENTITY` – If you specify this value, scheduled runs use
    #   the execution role that you specify in `RoleArn`, with your identity
    #   context attached. To use this value, the workflow definition must
    #   include a schedule. The credentials that you sign the request with
    #   must also include identity context.
    #
    # **Important:**
    #
    # If you don't specify this parameter, the new workflow version uses
    # `EXECUTION_ROLE`, and its scheduled runs no longer carry your identity
    # context. To keep your identity context attached to scheduled runs,
    # specify `ORIGIN_IDENTITY` again. Scheduled runs of the new version
    # then carry the identity context from your update request.
    member on_behalf_of : (AWS::MWAAServerless::OnBehalfOfIdentity | ::String), "OnBehalfOf", converter: AWS::MWAAServerless::Converters::OnBehalfOfIdentity

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workflow_arn="
      @workflow_arn.inspect(io)
      io << ", definition_s3_location="
      @definition_s3_location.inspect(io)
      io << ", code="
      @code.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", logging_configuration="
      @logging_configuration.inspect(io)
      io << ", engine_version="
      @engine_version.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", environment="
      io << "[REDACTED]"
      io << ", trigger_mode="
      @trigger_mode.inspect(io)
      io << ", on_behalf_of="
      @on_behalf_of.inspect(io)
      io << ">"
    end
  end

  class UpdateWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated workflow.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # The timestamp when the workflow was last modified, in ISO 8601
    # date-time format.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The version identifier of the updated workflow.
    member workflow_version : ::String, "WorkflowVersion"

    # Warning messages generated during workflow update.
    member warnings : ::Array(::String), "Warnings"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The reason the request failed validation.
    member reason : (AWS::MWAAServerless::ValidationExceptionReason | ::String), "Reason", converter: AWS::MWAAServerless::Converters::ValidationExceptionReason

    # The fields that failed validation.
    member field_list : ::Array(AWS::MWAAServerless::ValidationExceptionField), "FieldList"

    define_shape_methods
  end

  # The specified request parameters are invalid, missing, or inconsistent
  # with Amazon Managed Workflows for Apache Airflow Serverless service
  # requirements. This can occur when workflow definitions contain
  # unsupported operators, when required IAM permissions are missing, when
  # S3 locations are inaccessible, or when network configurations are
  # invalid. The service validates workflow definitions, execution roles,
  # and resource configurations to ensure compatibility with the managed
  # Airflow environment and security requirements.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # Contains information about a field that failed validation, including the
  # field name and a descriptive error message.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "Name", required: true

    # **Required.**
    # A message that describes why the field failed validation.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAAServerless::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )

  # Detailed information about a workflow run execution, including timing,
  # status, error information, and associated task instances. This structure
  # provides comprehensive visibility into the workflow execution lifecycle
  # within the Amazon Managed Workflows for Apache Airflow Serverless
  # serverless environment. The service tracks execution across distributed
  # ECS worker tasks and provides detailed timing information, error
  # diagnostics, and task instance relationships to support effective
  # monitoring and troubleshooting of complex workflow executions.
  class WorkflowRunDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the workflow that contains this run.
    member workflow_arn : ::String, "WorkflowArn"

    # The version of the workflow used for this run.
    member workflow_version : ::String, "WorkflowVersion"

    # The unique identifier of this workflow run.
    member run_id : ::String, "RunId"

    # The type of workflow run.
    member run_type : (AWS::MWAAServerless::RunType | ::String), "RunType", converter: AWS::MWAAServerless::Converters::RunType

    # The timestamp when the workflow run started execution, in ISO 8601
    # date-time format.
    member started_on : ::Time, "StartedOn", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the workflow run was created, in ISO 8601 date-time
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the workflow run completed execution, in ISO 8601
    # date-time format. This value is null if the run is not complete.
    member completed_on : ::Time, "CompletedOn", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the workflow run was last modified, in ISO 8601
    # date-time format.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The total duration of the workflow run execution in seconds. This
    # value is null if the run is not complete.
    member duration : ::Int32, "Duration"

    # The error message if the workflow run failed. This value is null if
    # the run completed successfully.
    member error_message : ::String, "ErrorMessage"

    # A list of task instance IDs that are part of this workflow run.
    member task_instances : ::Array(::String), "TaskInstances"

    # The current execution state of the workflow run.
    member run_state : (AWS::MWAAServerless::WorkflowRunStatus | ::String), "RunState", converter: AWS::MWAAServerless::Converters::WorkflowRunStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAAServerless::WorkflowRunStatus, WorkflowRunStatus,
    {Starting, "STARTING", ""},
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {Timeout, "TIMEOUT", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  # Summary information about a workflow run, including basic identification
  # and status information.
  class WorkflowRunSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the workflow run.
    member run_id : ::String, "RunId"

    # The Amazon Resource Name (ARN) of the workflow that contains this run.
    member workflow_arn : ::String, "WorkflowArn"

    # The version of the workflow used for this run.
    member workflow_version : ::String, "WorkflowVersion"

    # The type of workflow run.
    member run_type : (AWS::MWAAServerless::RunType | ::String), "RunType", converter: AWS::MWAAServerless::Converters::RunType

    # Summary details about the workflow run execution.
    member run_detail_summary : AWS::MWAAServerless::RunDetailSummary, "RunDetailSummary"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAAServerless::WorkflowStatus, WorkflowStatus,
    {Ready, "READY", ""},
    {Deleting, "DELETING", ""},
  )

  # Summary information about a workflow, including basic identification and
  # metadata.
  class WorkflowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # The version identifier of the workflow.
    member workflow_version : ::String, "WorkflowVersion"

    # The name of the workflow.
    member name : ::String, "Name"

    # The description of the workflow.
    member description : ::String, "Description"

    # The timestamp when the workflow was created, in ISO 8601 date-time
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the workflow was last modified, in ISO 8601
    # date-time format.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The current status of the workflow.
    member workflow_status : (AWS::MWAAServerless::WorkflowStatus | ::String), "WorkflowStatus", converter: AWS::MWAAServerless::Converters::WorkflowStatus

    # The trigger mode for the workflow execution.
    member trigger_mode : ::String, "TriggerMode"

    define_shape_methods
  end

  # Summary information about a workflow version, including identification
  # and configuration details.
  class WorkflowVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version identifier of the workflow version.
    member workflow_version : ::String, "WorkflowVersion", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow that contains this
    # version.
    member workflow_arn : ::String, "WorkflowArn", required: true

    # Boolean flag that indicates whether this is the latest version of the
    # workflow.
    member is_latest_version : ::Bool, "IsLatestVersion"

    # The timestamp when the workflow version was created, in ISO 8601
    # date-time format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the workflow version was last modified, in ISO 8601
    # date-time format.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon S3 location of the workflow definition file for this
    # version.
    member definition_s3_location : AWS::MWAAServerless::DefinitionS3Location, "DefinitionS3Location"

    # The schedule configuration for this workflow version.
    member schedule_configuration : AWS::MWAAServerless::ScheduleConfiguration, "ScheduleConfiguration"

    # The trigger mode for the workflow execution.
    member trigger_mode : ::String, "TriggerMode"

    define_shape_methods
  end
end
