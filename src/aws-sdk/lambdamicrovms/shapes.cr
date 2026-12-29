require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LambdaMicrovms
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LambdaMicrovms::Architecture, Architecture,
    {Arm64, "ARM_64", ""},
    {X8664, "X86_64", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LambdaMicrovms::BuildState, BuildState,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Successful, "SUCCESSFUL", ""},
    {Failed, "FAILED", ""},
  )

  # Capability granted to the application when booted
  ::AWS::Core.define_aws_enum(::AWS::LambdaMicrovms::Capability, Capability,
    {All, "ALL", "The application is granted all available OS capabilities"},
  )

  ::AWS::Core.define_aws_enum(::AWS::LambdaMicrovms::Chipset, Chipset,
    {Graviton, "GRAVITON", ""},
    {Intel, "INTEL", ""},
  )

  # Configuration for Amazon CloudWatch Logs logging.
  class CloudWatchLogging
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the CloudWatch Logs log group to send logs to.
    member log_group : ::String, "logGroup"

    # The name of the CloudWatch Logs log stream within the log group.
    member log_stream : ::String, "logStream"

    define_shape_methods
  end

  # Contains the location of the code artifact for a MicroVM image.
  module CodeArtifact
    module Readers
      define_variant_readers(
        {as_uri, Variants::Uri, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The URI of the code artifact in Amazon S3.
      class Uri
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_uri, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Uri | Unknown

    define_variant_factories(
      {uri, Uri, ::String},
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
                 when "uri" then Variants::Uri.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CodeArtifact",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CodeArtifact",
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
              in Variants::Uri then "uri"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LambdaMicrovms::CodeArtifact::Unknown"))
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
        pull.read_array { arr << ::AWS::LambdaMicrovms::CodeArtifact.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LambdaMicrovms::CodeArtifact.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LambdaMicrovms::CodeArtifact.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LambdaMicrovms::CodeArtifact.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The identifier of the resource that caused the conflict.
    member resource_id : ::String, "resourceId"

    # The type of the resource that caused the conflict.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Configuration for the CPU architecture of a MicroVM.
  class CpuConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CPU architecture.
    member architecture : (AWS::LambdaMicrovms::Architecture | ::String), "architecture", converter: AWS::LambdaMicrovms::Converters::Architecture, required: true

    define_shape_methods
  end

  class CreateMicrovmAuthTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the MicroVM to create an authentication token for.
    member microvm_identifier : ::String, "microvmIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "microvmIdentifier"}

    # **Required.**
    # The duration in minutes before the authentication token expires.
    # Maximum: 60 minutes.
    member expiration_in_minutes : ::Int32, "expirationInMinutes", required: true

    # **Required.**
    # The list of port specifications that the authentication token grants
    # access to on the MicroVM.
    member allowed_ports : ::Array(AWS::LambdaMicrovms::PortSpecification::Type), "allowedPorts", converter: AWS::LambdaMicrovms::PortSpecification::JSONArrayConverter, required: true

    define_shape_methods
  end

  class CreateMicrovmAuthTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A map containing the authentication token. Use the value at key
    # "X-aws-proxy-auth" as the header value when connecting to the MicroVM
    # endpoint.
    member auth_token : ::Hash(::String, ::String), "authToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " auth_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMicrovmImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Lambda-managed base MicroVM image to build upon. Use
    # ListManagedMicrovmImages to discover available base images.
    member base_image_arn : ::String, "baseImageArn", required: true

    # The specific version of the base MicroVM image to use.
    member base_image_version : ::String, "baseImageVersion"

    # **Required.**
    # The ARN of the IAM role assumed during the image build process. This
    # role must have permissions to access the code artifact and any
    # required resources.
    member build_role_arn : ::String, "buildRoleArn", required: true

    # A description of the MicroVM image.
    member description : ::String, "description"

    # **Required.**
    # The code artifact containing the application code and metadata for the
    # MicroVM image.
    member code_artifact : AWS::LambdaMicrovms::CodeArtifact::Type, "codeArtifact", converter: AWS::LambdaMicrovms::CodeArtifact, required: true

    # The logging configuration for build-time and runtime logs. Specify
    # {"cloudWatch": {"logGroup": "..."}} to stream logs to a custom
    # CloudWatch log group, or {"disabled": {}} to turn off logging.
    member logging : AWS::LambdaMicrovms::Logging::Type, "logging", converter: AWS::LambdaMicrovms::Logging

    # The list of egress network connectors available to the MicroVM at
    # image build time.
    member egress_network_connectors : ::Array(::String), "egressNetworkConnectors"

    # The list of supported CPU configurations for the MicroVM.
    member cpu_configurations : ::Array(AWS::LambdaMicrovms::CpuConfiguration), "cpuConfigurations"

    # The resource requirements for the MicroVM.
    member resources : ::Array(AWS::LambdaMicrovms::Resources), "resources"

    # Additional OS capabilities granted to the MicroVM runtime environment.
    member additional_os_capabilities : ::Array((AWS::LambdaMicrovms::Capability | ::String)), "additionalOsCapabilities", converter: ::JSON::ArrayConverter(AWS::LambdaMicrovms::Converters::Capability)

    member hooks : AWS::LambdaMicrovms::Hooks, "hooks"

    # Environment variables set in the MicroVM runtime environment.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The customer managed Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) key that encrypts the contents and metadata
    # of your MicroVM image version. You must have permission to use the
    # key. Specify the key in one of the following formats:
    #
    # - Key ARN
    # - Alias ARN
    #
    # If you don't specify a key, your MicroVM image version uses an Amazon
    # Web Services owned key.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # **Required.**
    # The name of the MicroVM image. Must be unique within the AWS account.
    member name : ::String, "name", required: true

    # A set of key-value pairs that you can attach to the resource. Use tags
    # to categorize resources for cost allocation, access control (ABAC),
    # and organization.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token, the operation returns the
    # successful response without performing any further actions.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " base_image_arn="
      @base_image_arn.inspect(io)
      io << ", base_image_version="
      @base_image_version.inspect(io)
      io << ", build_role_arn="
      @build_role_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", code_artifact="
      @code_artifact.inspect(io)
      io << ", logging="
      @logging.inspect(io)
      io << ", egress_network_connectors="
      @egress_network_connectors.inspect(io)
      io << ", cpu_configurations="
      @cpu_configurations.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", additional_os_capabilities="
      @additional_os_capabilities.inspect(io)
      io << ", hooks="
      @hooks.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateMicrovmImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the created MicroVM image.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The name of the MicroVM image.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the MicroVM image.
    member state : (AWS::LambdaMicrovms::MicrovmImageState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmImageState, required: true

    # **Required.**
    # The timestamp when the MicroVM image was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the base MicroVM image.
    member base_image_arn : ::String, "baseImageArn", required: true

    # **Required.**
    # The ARN of the IAM build role.
    member build_role_arn : ::String, "buildRoleArn", required: true

    # **Required.**
    # The code artifact containing the application code and metadata for the
    # MicroVM image.
    member code_artifact : AWS::LambdaMicrovms::CodeArtifact::Type, "codeArtifact", converter: AWS::LambdaMicrovms::CodeArtifact, required: true

    # **Required.**
    # The version of the MicroVM image.
    member image_version : ::String, "imageVersion", required: true

    # The latest active version of the MicroVM image.
    member latest_active_image_version : ::String, "latestActiveImageVersion"

    # The latest failed version of the MicroVM image, if any.
    member latest_failed_image_version : ::String, "latestFailedImageVersion"

    # The specific version of the base MicroVM image.
    member base_image_version : ::String, "baseImageVersion"

    # The description of the MicroVM image.
    member description : ::String, "description"

    # The logging configuration for build-time and runtime logs. Specify
    # {"cloudWatch": {"logGroup": "..."}} to stream logs to a custom
    # CloudWatch log group, or {"disabled": {}} to turn off logging.
    member logging : AWS::LambdaMicrovms::Logging::Type, "logging", converter: AWS::LambdaMicrovms::Logging

    # The list of egress network connectors available to the MicroVM at
    # image build time.
    member egress_network_connectors : ::Array(::String), "egressNetworkConnectors"

    # The list of supported CPU configurations for the MicroVM.
    member cpu_configurations : ::Array(AWS::LambdaMicrovms::CpuConfiguration), "cpuConfigurations"

    # The resource requirements for the MicroVM.
    member resources : ::Array(AWS::LambdaMicrovms::Resources), "resources"

    # Additional OS capabilities granted to the MicroVM runtime environment.
    member additional_os_capabilities : ::Array((AWS::LambdaMicrovms::Capability | ::String)), "additionalOsCapabilities", converter: ::JSON::ArrayConverter(AWS::LambdaMicrovms::Converters::Capability)

    member hooks : AWS::LambdaMicrovms::Hooks, "hooks"

    # Environment variables set in the MicroVM runtime environment.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The customer managed Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) key that encrypts the contents and metadata
    # of your MicroVM image version. If you don't specify a key, your
    # MicroVM image version uses an Amazon Web Services owned key.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # A set of key-value pairs that you can attach to the resource. Use tags
    # to categorize resources for cost allocation, access control (ABAC),
    # and organization.
    member tags : ::Hash(::String, ::String), "tags"

    # The timestamp when the MicroVM image was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " image_arn="
      @image_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", base_image_arn="
      @base_image_arn.inspect(io)
      io << ", build_role_arn="
      @build_role_arn.inspect(io)
      io << ", code_artifact="
      @code_artifact.inspect(io)
      io << ", image_version="
      @image_version.inspect(io)
      io << ", latest_active_image_version="
      @latest_active_image_version.inspect(io)
      io << ", latest_failed_image_version="
      @latest_failed_image_version.inspect(io)
      io << ", base_image_version="
      @base_image_version.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", logging="
      @logging.inspect(io)
      io << ", egress_network_connectors="
      @egress_network_connectors.inspect(io)
      io << ", cpu_configurations="
      @cpu_configurations.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", additional_os_capabilities="
      @additional_os_capabilities.inspect(io)
      io << ", hooks="
      @hooks.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class CreateMicrovmShellAuthTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the MicroVM to create a shell authentication token for.
    member microvm_identifier : ::String, "microvmIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "microvmIdentifier"}

    # **Required.**
    # The duration in minutes before the shell authentication token expires.
    member expiration_in_minutes : ::Int32, "expirationInMinutes", required: true

    define_shape_methods
  end

  class CreateMicrovmShellAuthTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The generated shell authentication token key-value pairs for accessing
    # the MicroVM.
    member auth_token : ::Hash(::String, ::String), "authToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " auth_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteMicrovmImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier (ARN or ID) of the MicroVM image to delete.
    member image_identifier : ::String, "imageIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "imageIdentifier"}

    define_shape_methods
  end

  class DeleteMicrovmImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the deleted MicroVM image.
    member image_identifier : ::String, "imageIdentifier", required: true

    # **Required.**
    # The current state of the MicroVM image after deletion.
    member state : (AWS::LambdaMicrovms::MicrovmImageState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmImageState, required: true

    define_shape_methods
  end

  class DeleteMicrovmImageVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier (ARN or ID) of the MicroVM image.
    member image_identifier : ::String, "imageIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "imageIdentifier"}

    # **Required.**
    # The version of the MicroVM image to delete.
    member image_version : ::String, "imageVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "imageVersion"}

    define_shape_methods
  end

  class DeleteMicrovmImageVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the MicroVM image.
    member image_identifier : ::String, "imageIdentifier", required: true

    # **Required.**
    # The version that was deleted.
    member image_version : ::String, "imageVersion", required: true

    # **Required.**
    # The current state of the MicroVM image version after deletion.
    member state : (AWS::LambdaMicrovms::MicrovmImageVersionState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmImageVersionState, required: true

    define_shape_methods
  end

  class GetMicrovmImageBuildRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier (ARN or ID) of the MicroVM image.
    member image_identifier : ::String, "imageIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "imageIdentifier"}

    # **Required.**
    # The version of the MicroVM image.
    member image_version : ::String, "imageVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "imageVersion"}

    # **Required.**
    # The unique identifier of the build to retrieve.
    member build_id : ::String, "buildId", ignore_serialize: true, required: true, http: {location: :label, wire: "buildId"}

    define_shape_methods
  end

  class GetMicrovmImageBuildResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the MicroVM image.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The version of the MicroVM image.
    member image_version : ::String, "imageVersion", required: true

    # **Required.**
    # The build request ID.
    member build_id : ::String, "buildId", required: true

    # **Required.**
    # The current state of the build.
    member build_state : (AWS::LambdaMicrovms::BuildState | ::String), "buildState", converter: AWS::LambdaMicrovms::Converters::BuildState, required: true

    # **Required.**
    # The target CPU architecture for the build. Supported value: ARM_64.
    member architecture : (AWS::LambdaMicrovms::Architecture | ::String), "architecture", converter: AWS::LambdaMicrovms::Converters::Architecture, required: true

    # **Required.**
    # The target chipset for the build.
    member chipset : (AWS::LambdaMicrovms::Chipset | ::String), "chipset", converter: AWS::LambdaMicrovms::Converters::Chipset, required: true

    # **Required.**
    # The target chipset generation for the build.
    member chipset_generation : ::String, "chipsetGeneration", required: true

    # **Required.**
    # The timestamp when the build was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason for the build state, if applicable.
    member state_reason : ::String, "stateReason"

    # The snapshot build details, including memory and disk snapshot sizes.
    member snapshot_build : AWS::LambdaMicrovms::SnapshotBuild, "snapshotBuild"

    define_shape_methods
  end

  class GetMicrovmImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier (ARN or ID) of the MicroVM image to retrieve.
    member image_identifier : ::String, "imageIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "imageIdentifier"}

    define_shape_methods
  end

  class GetMicrovmImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the MicroVM image.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The name of the MicroVM image.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the MicroVM image.
    member state : (AWS::LambdaMicrovms::MicrovmImageState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmImageState, required: true

    # **Required.**
    # The timestamp when the MicroVM image was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The latest active version of the MicroVM image.
    member latest_active_image_version : ::String, "latestActiveImageVersion"

    # The latest failed version of the MicroVM image, if any.
    member latest_failed_image_version : ::String, "latestFailedImageVersion"

    # A set of key-value pairs that you can attach to the resource. Use tags
    # to categorize resources for cost allocation, access control (ABAC),
    # and organization.
    member tags : ::Hash(::String, ::String), "tags"

    # The timestamp when the MicroVM image was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetMicrovmImageVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier (ARN or ID) of the MicroVM image.
    member image_identifier : ::String, "imageIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "imageIdentifier"}

    # **Required.**
    # The version of the MicroVM image to retrieve.
    member image_version : ::String, "imageVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "imageVersion"}

    define_shape_methods
  end

  class GetMicrovmImageVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the base MicroVM image used.
    member base_image_arn : ::String, "baseImageArn", required: true

    # **Required.**
    # The ARN of the IAM build role.
    member build_role_arn : ::String, "buildRoleArn", required: true

    # **Required.**
    # The code artifact for this version.
    member code_artifact : AWS::LambdaMicrovms::CodeArtifact::Type, "codeArtifact", converter: AWS::LambdaMicrovms::CodeArtifact, required: true

    # **Required.**
    # The ARN of the MicroVM image.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The version of the MicroVM image.
    member image_version : ::String, "imageVersion", required: true

    # **Required.**
    # The current state of the version.
    member state : (AWS::LambdaMicrovms::MicrovmImageVersionState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmImageVersionState, required: true

    # **Required.**
    # The availability status of the version: ACTIVE (can be used by
    # RunMicrovm) or INACTIVE (blocked from launching new MicroVMs).
    member status : (AWS::LambdaMicrovms::MicrovmImageVersionStatus | ::String), "status", converter: AWS::LambdaMicrovms::Converters::MicrovmImageVersionStatus, required: true

    # **Required.**
    # The timestamp when the version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The specific version of the base MicroVM image.
    member base_image_version : ::String, "baseImageVersion"

    # The description of the version.
    member description : ::String, "description"

    # The logging configuration for this version.
    member logging : AWS::LambdaMicrovms::Logging::Type, "logging", converter: AWS::LambdaMicrovms::Logging

    # The list of egress network connectors available to the MicroVM at
    # image build time.
    member egress_network_connectors : ::Array(::String), "egressNetworkConnectors"

    # The list of supported CPU configurations for the MicroVM.
    member cpu_configurations : ::Array(AWS::LambdaMicrovms::CpuConfiguration), "cpuConfigurations"

    # The resource requirements for the MicroVM.
    member resources : ::Array(AWS::LambdaMicrovms::Resources), "resources"

    # Additional OS capabilities granted to the MicroVM runtime environment.
    member additional_os_capabilities : ::Array((AWS::LambdaMicrovms::Capability | ::String)), "additionalOsCapabilities", converter: ::JSON::ArrayConverter(AWS::LambdaMicrovms::Converters::Capability)

    member hooks : AWS::LambdaMicrovms::Hooks, "hooks"

    # Environment variables set in the MicroVM runtime environment.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The customer managed Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) key that encrypts the contents and metadata
    # of your MicroVM image version. If you don't specify a key, your
    # MicroVM image version uses an Amazon Web Services owned key.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The timestamp when the version was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason for the current state. For example, one or more builds
    # failed.
    member state_reason : ::String, "stateReason"

    # Key-value pairs associated with the version.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " base_image_arn="
      @base_image_arn.inspect(io)
      io << ", build_role_arn="
      @build_role_arn.inspect(io)
      io << ", code_artifact="
      @code_artifact.inspect(io)
      io << ", image_arn="
      @image_arn.inspect(io)
      io << ", image_version="
      @image_version.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", base_image_version="
      @base_image_version.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", logging="
      @logging.inspect(io)
      io << ", egress_network_connectors="
      @egress_network_connectors.inspect(io)
      io << ", cpu_configurations="
      @cpu_configurations.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", additional_os_capabilities="
      @additional_os_capabilities.inspect(io)
      io << ", hooks="
      @hooks.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", state_reason="
      @state_reason.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetMicrovmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the MicroVM to retrieve.
    member microvm_identifier : ::String, "microvmIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "microvmIdentifier"}

    define_shape_methods
  end

  class GetMicrovmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the MicroVM.
    member microvm_id : ::String, "microvmId", required: true

    # **Required.**
    # The current lifecycle state of the MicroVM.
    member state : (AWS::LambdaMicrovms::MicrovmState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmState, required: true

    # **Required.**
    # The HTTPS endpoint URL for communicating with the MicroVM. Include a
    # valid authentication token in the X-aws-proxy-auth header when sending
    # requests.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The ARN of the MicroVM image used to run this MicroVM.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The version of the MicroVM image used to run this MicroVM.
    member image_version : ::String, "imageVersion", required: true

    # **Required.**
    # The maximum duration in seconds that the MicroVM can exist before
    # being terminated by the platform.
    member maximum_duration_in_seconds : ::Int32, "maximumDurationInSeconds", required: true

    # **Required.**
    # The timestamp when the MicroVM first started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ARN of the IAM execution role assumed by the MicroVM.
    member execution_role_arn : ::String, "executionRoleArn"

    # The idle policy configuration of the MicroVM, controlling auto-suspend
    # and auto-resume behavior.
    member idle_policy : AWS::LambdaMicrovms::IdlePolicy, "idlePolicy"

    # The timestamp when the MicroVM terminated.
    member terminated_at : ::Time, "terminatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason for why the MicroVM is in the current state.
    member state_reason : ::String, "stateReason"

    # The customer managed Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) key that encrypts your MicroVM configuration
    # at rest. If you don't specify a key, your MicroVM uses an Amazon Web
    # Services owned key.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The list of ingress network connectors configured for the MicroVM.
    member ingress_network_connectors : ::Array(::String), "ingressNetworkConnectors"

    # The list of egress network connectors available to the MicroVM at
    # runtime.
    member egress_network_connectors : ::Array(::String), "egressNetworkConnectors"

    define_shape_methods
  end

  # Whether invocation hooks are enabled or disabled on a MicroVm.
  ::AWS::Core.define_aws_enum(::AWS::LambdaMicrovms::HookState, HookState,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Lifecycle hook configuration for MicroVMs and MicroVM images.
  class Hooks
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The port number on which the hooks listener runs.
    member port : ::Int32, "port"

    # The lifecycle hooks for MicroVM events.
    member microvm_hooks : AWS::LambdaMicrovms::MicrovmHooks, "microvmHooks"

    # The hooks for MicroVM image build events.
    member microvm_image_hooks : AWS::LambdaMicrovms::MicrovmImageHooks, "microvmImageHooks"

    define_shape_methods
  end

  # Configuration that controls MicroVM auto-suspend and auto-resume
  # behavior. Idle time is measured by inbound traffic through the MicroVM
  # proxy endpoint — if no requests arrive within the configured duration,
  # the MicroVM is suspended.
  class IdlePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum time in seconds that a MicroVM can remain idle before it
    # is automatically suspended.
    member max_idle_duration_seconds : ::Int32, "maxIdleDurationSeconds", required: true

    # **Required.**
    # The maximum time in seconds that a MicroVM can remain suspended before
    # it is automatically terminated.
    member suspended_duration_seconds : ::Int32, "suspendedDurationSeconds", required: true

    # **Required.**
    # Indicates whether the MicroVM automatically resumes when it receives a
    # request while suspended.
    member auto_resume_enabled : ::Bool, "autoResumeEnabled", required: true

    define_shape_methods
  end

  struct InsufficientCapacityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # There is insufficient capacity to fulfill the request. Retry the request
  # later.
  class InsufficientCapacityException < ServiceError
    json_error InsufficientCapacityExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An internal server error occurred. Retry the request later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # One of the parameters in the request is not valid.
  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "message"
  end

  class ListManagedMicrovmImageVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from a previous call. Use this token to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The unique identifier (ARN or ID) of the managed MicroVM image to list
    # versions for.
    member image_identifier : ::String, "imageIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "imageIdentifier"}

    define_shape_methods
  end

  class ListManagedMicrovmImageVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of managed MicroVM image versions.
    member items : ::Array(AWS::LambdaMicrovms::ManagedMicrovmImageVersion), "items", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results. This value is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedMicrovmImagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from a previous call. Use this token to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListManagedMicrovmImagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of managed MicroVM images.
    member items : ::Array(AWS::LambdaMicrovms::ManagedMicrovmImageSummary), "items", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results. This value is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMicrovmImageBuildsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from a previous call. Use this token to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The unique identifier (ARN or ID) of the MicroVM image.
    member image_identifier : ::String, "imageIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "imageIdentifier"}

    # **Required.**
    # The version of the MicroVM image to list builds for.
    member image_version : ::String, "imageVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "imageVersion"}

    # Filters builds by target CPU architecture.
    member architecture : (AWS::LambdaMicrovms::Architecture | ::String), "architecture", converter: AWS::LambdaMicrovms::Converters::Architecture, ignore_serialize: true, http: {location: :query, wire: "architecture"}

    # Filters builds by target chipset.
    member chipset : (AWS::LambdaMicrovms::Chipset | ::String), "chipset", converter: AWS::LambdaMicrovms::Converters::Chipset, ignore_serialize: true, http: {location: :query, wire: "chipset"}

    # Filters builds by target chipset generation.
    member chipset_generation : ::String, "chipsetGeneration", ignore_serialize: true, http: {location: :query, wire: "chipsetGeneration"}

    define_shape_methods
  end

  class ListMicrovmImageBuildsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of MicroVM image builds.
    member items : ::Array(AWS::LambdaMicrovms::MicrovmImageBuildSummary), "items", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results. This value is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMicrovmImageVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from a previous call. Use this token to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The unique identifier (ARN or ID) of the MicroVM image to list
    # versions for.
    member image_identifier : ::String, "imageIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "imageIdentifier"}

    define_shape_methods
  end

  class ListMicrovmImageVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of MicroVM image versions.
    member items : ::Array(AWS::LambdaMicrovms::MicrovmImageVersionSummary), "items", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results. This value is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListMicrovmImagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from a previous call. Use this token to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters images whose name contains the specified string.
    member name_filter : ::String, "nameFilter", ignore_serialize: true, http: {location: :query, wire: "nameFilter"}

    define_shape_methods
  end

  class ListMicrovmImagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of MicroVM images.
    member items : ::Array(AWS::LambdaMicrovms::MicrovmImageSummary), "items", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results. This value is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMicrovmsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from a previous call. Use this token to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional filter to list only MicroVMs running the specified image.
    member image_identifier : ::String, "imageIdentifier", ignore_serialize: true, http: {location: :query, wire: "imageIdentifier"}

    # Optional filter to list only MicroVMs running the specified image
    # version.
    member image_version : ::String, "imageVersion", ignore_serialize: true, http: {location: :query, wire: "imageVersion"}

    define_shape_methods
  end

  class ListMicrovmsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of MicroVMs.
    member items : ::Array(AWS::LambdaMicrovms::MicrovmItem), "items", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results. This value is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to list tags for.
    member resource : ::String, "Resource", ignore_serialize: true, required: true, http: {location: :label, wire: "Resource"}

    define_shape_methods
  end

  class ListTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key-value pairs of tags associated with the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Configuration for MicroVM logging output. Specify exactly one: cloudWatch
  # to enable CloudWatch logging, or disabled to turn off logging.
  module Logging
    module Readers
      define_variant_readers(
        {as_disabled, Variants::Disabled, AWS::LambdaMicrovms::LoggingDisabled},
        {as_cloud_watch, Variants::CloudWatch, AWS::LambdaMicrovms::CloudWatchLogging},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies that logging is disabled.
      class Disabled
        getter value : AWS::LambdaMicrovms::LoggingDisabled

        def initialize(@value : AWS::LambdaMicrovms::LoggingDisabled)
        end

        include Readers
        override_variant_reader(as_disabled, AWS::LambdaMicrovms::LoggingDisabled)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LambdaMicrovms::LoggingDisabled.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for sending logs to Amazon CloudWatch Logs.
      class CloudWatch
        getter value : AWS::LambdaMicrovms::CloudWatchLogging

        def initialize(@value : AWS::LambdaMicrovms::CloudWatchLogging)
        end

        include Readers
        override_variant_reader(as_cloud_watch, AWS::LambdaMicrovms::CloudWatchLogging)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LambdaMicrovms::CloudWatchLogging.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Disabled | Variants::CloudWatch | Unknown

    define_variant_factories(
      {disabled, Disabled, AWS::LambdaMicrovms::LoggingDisabled},
      {cloud_watch, CloudWatch, AWS::LambdaMicrovms::CloudWatchLogging},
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
                 when "disabled"   then Variants::Disabled.new(pull)
                 when "cloudWatch" then Variants::CloudWatch.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Logging",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Logging",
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
              in Variants::Disabled   then "disabled"
              in Variants::CloudWatch then "cloudWatch"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LambdaMicrovms::Logging::Unknown"))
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
        pull.read_array { arr << ::AWS::LambdaMicrovms::Logging.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LambdaMicrovms::Logging.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LambdaMicrovms::Logging.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LambdaMicrovms::Logging.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies that logging is disabled for the MicroVM.
  class LoggingDisabled
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Contains summary information about a managed MicroVM image.
  class ManagedMicrovmImageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the managed MicroVM image.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The timestamp when the managed MicroVM image was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The timestamp when the managed MicroVM image was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains version information for a managed MicroVM image.
  class ManagedMicrovmImageVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the managed MicroVM image.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The version of the managed MicroVM image.
    member image_version : ::String, "imageVersion", required: true

    # **Required.**
    # The timestamp when the version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The lifecycle status of the managed MicroVM image version. Valid
    # values: AVAILABLE (the version is available for use) or DEPRECATED
    # (the version is deprecated; do not use it for new MicroVM images).
    member status : (AWS::LambdaMicrovms::ManagedMicrovmImageVersionStatus | ::String), "status", converter: AWS::LambdaMicrovms::Converters::ManagedMicrovmImageVersionStatus

    # CPU configurations supported by this managed base image version.
    member supported_cpu_configurations : ::Array(AWS::LambdaMicrovms::CpuConfiguration), "supportedCpuConfigurations"

    # The timestamp when the version was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The lifecycle status of a managed MicroVM image version.
  ::AWS::Core.define_aws_enum(::AWS::LambdaMicrovms::ManagedMicrovmImageVersionStatus, ManagedMicrovmImageVersionStatus,
    {Available, "AVAILABLE", "The version is available for use."},
    {Deprecated, "DEPRECATED", "The version is deprecated. Do not use this version for new MicroVM images.\nExisting MicroVM images that use this version will continue to function."},
    {Recalled, "RECALLED", ""},
  )

  # Configuration for lifecycle hooks invoked during MicroVM events such as
  # run, resume, suspend, and terminate.
  class MicrovmHooks
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The path of the hook invoked when the MicroVM starts running.
    member run : (AWS::LambdaMicrovms::HookState | ::String), "run", default: AWS::LambdaMicrovms::HookState::Disabled, converter: AWS::LambdaMicrovms::Converters::HookState

    # The maximum time in seconds for the run hook to complete.
    member run_timeout_in_seconds : ::Int32, "runTimeoutInSeconds", default: 1

    # The path of the hook invoked when the MicroVM resumes from a suspended
    # state.
    member resume : (AWS::LambdaMicrovms::HookState | ::String), "resume", default: AWS::LambdaMicrovms::HookState::Disabled, converter: AWS::LambdaMicrovms::Converters::HookState

    # The maximum time in seconds for the resume hook to complete.
    member resume_timeout_in_seconds : ::Int32, "resumeTimeoutInSeconds", default: 1

    # The path of the hook invoked when the MicroVM is suspended.
    member suspend : (AWS::LambdaMicrovms::HookState | ::String), "suspend", default: AWS::LambdaMicrovms::HookState::Disabled, converter: AWS::LambdaMicrovms::Converters::HookState

    # The maximum time in seconds for the suspend hook to complete.
    member suspend_timeout_in_seconds : ::Int32, "suspendTimeoutInSeconds", default: 1

    # The path of the hook invoked when the MicroVM is terminated.
    member terminate : (AWS::LambdaMicrovms::HookState | ::String), "terminate", default: AWS::LambdaMicrovms::HookState::Disabled, converter: AWS::LambdaMicrovms::Converters::HookState

    # The maximum time in seconds for the terminate hook to complete.
    member terminate_timeout_in_seconds : ::Int32, "terminateTimeoutInSeconds", default: 1

    define_shape_methods
  end

  # Contains summary information about a MicroVM image build.
  class MicrovmImageBuildSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the MicroVM image.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The version of the MicroVM image.
    member image_version : ::String, "imageVersion", required: true

    # **Required.**
    # The build request ID.
    member build_id : ::String, "buildId", required: true

    # **Required.**
    # The current state of the build.
    member build_state : (AWS::LambdaMicrovms::BuildState | ::String), "buildState", converter: AWS::LambdaMicrovms::Converters::BuildState, required: true

    # **Required.**
    # The target CPU architecture for the build. Supported value: ARM_64.
    member architecture : (AWS::LambdaMicrovms::Architecture | ::String), "architecture", converter: AWS::LambdaMicrovms::Converters::Architecture, required: true

    # **Required.**
    # The target chipset for the build.
    member chipset : (AWS::LambdaMicrovms::Chipset | ::String), "chipset", converter: AWS::LambdaMicrovms::Converters::Chipset, required: true

    # **Required.**
    # The target chipset generation for the build.
    member chipset_generation : ::String, "chipsetGeneration", required: true

    # **Required.**
    # The timestamp when the build was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason for the build state, if applicable.
    member state_reason : ::String, "stateReason"

    define_shape_methods
  end

  # Configuration for hooks invoked during MicroVM image build events such
  # as ready and validate.
  class MicrovmImageHooks
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The path of the hook invoked when the MicroVM image build is ready.
    member ready : (AWS::LambdaMicrovms::HookState | ::String), "ready", default: AWS::LambdaMicrovms::HookState::Disabled, converter: AWS::LambdaMicrovms::Converters::HookState

    # The maximum time in seconds for the ready hook to complete.
    member ready_timeout_in_seconds : ::Int32, "readyTimeoutInSeconds", default: 30

    # The path of the hook invoked to validate the MicroVM image build.
    member validate : (AWS::LambdaMicrovms::HookState | ::String), "validate", default: AWS::LambdaMicrovms::HookState::Disabled, converter: AWS::LambdaMicrovms::Converters::HookState, accessor: validate_v

    # The maximum time in seconds for the validate hook to complete.
    member validate_timeout_in_seconds : ::Int32, "validateTimeoutInSeconds", default: 30

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LambdaMicrovms::MicrovmImageState, MicrovmImageState,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {Updated, "UPDATED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  # Contains summary information about a MicroVM image.
  class MicrovmImageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the MicroVM image.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The name of the MicroVM image.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the MicroVM image.
    member state : (AWS::LambdaMicrovms::MicrovmImageState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmImageState, required: true

    # **Required.**
    # The timestamp when the MicroVM image was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The latest active version of the MicroVM image.
    member latest_active_image_version : ::String, "latestActiveImageVersion"

    # The latest failed version of the MicroVM image, if any.
    member latest_failed_image_version : ::String, "latestFailedImageVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LambdaMicrovms::MicrovmImageVersionState, MicrovmImageVersionState,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Successful, "SUCCESSFUL", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LambdaMicrovms::MicrovmImageVersionStatus, MicrovmImageVersionStatus,
    {Active, "ACTIVE", "Customer image version is active and can be used"},
    {Inactive, "INACTIVE", "Customer image version is inactive and should not be used"},
  )

  # Contains summary information about a version of a MicroVM image.
  class MicrovmImageVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the base MicroVM image used.
    member base_image_arn : ::String, "baseImageArn", required: true

    # **Required.**
    # The ARN of the IAM build role.
    member build_role_arn : ::String, "buildRoleArn", required: true

    # **Required.**
    # The code artifact for this version.
    member code_artifact : AWS::LambdaMicrovms::CodeArtifact::Type, "codeArtifact", converter: AWS::LambdaMicrovms::CodeArtifact, required: true

    # **Required.**
    # The ARN of the MicroVM image.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The version of the MicroVM image.
    member image_version : ::String, "imageVersion", required: true

    # **Required.**
    # The current state of the version.
    member state : (AWS::LambdaMicrovms::MicrovmImageVersionState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmImageVersionState, required: true

    # **Required.**
    # The availability status of the version: ACTIVE (can be used by
    # RunMicrovm) or INACTIVE (blocked from launching new MicroVMs).
    member status : (AWS::LambdaMicrovms::MicrovmImageVersionStatus | ::String), "status", converter: AWS::LambdaMicrovms::Converters::MicrovmImageVersionStatus, required: true

    # **Required.**
    # The timestamp when the version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The specific version of the base MicroVM image.
    member base_image_version : ::String, "baseImageVersion"

    # The description of the version.
    member description : ::String, "description"

    # The logging configuration for this version.
    member logging : AWS::LambdaMicrovms::Logging::Type, "logging", converter: AWS::LambdaMicrovms::Logging

    # The list of egress network connectors available to the MicroVM at
    # image build time.
    member egress_network_connectors : ::Array(::String), "egressNetworkConnectors"

    # The list of supported CPU configurations for the MicroVM.
    member cpu_configurations : ::Array(AWS::LambdaMicrovms::CpuConfiguration), "cpuConfigurations"

    # The resource requirements for the MicroVM.
    member resources : ::Array(AWS::LambdaMicrovms::Resources), "resources"

    # Additional OS capabilities granted to the MicroVM runtime environment.
    member additional_os_capabilities : ::Array((AWS::LambdaMicrovms::Capability | ::String)), "additionalOsCapabilities", converter: ::JSON::ArrayConverter(AWS::LambdaMicrovms::Converters::Capability)

    member hooks : AWS::LambdaMicrovms::Hooks, "hooks"

    # Environment variables set in the MicroVM runtime environment.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The customer managed Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) key that encrypts the contents and metadata
    # of your MicroVM image version. If you don't specify a key, your
    # MicroVM image version uses an Amazon Web Services owned key.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The timestamp when the version was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason for the current state. For example, one or more builds
    # failed.
    member state_reason : ::String, "stateReason"

    # Key-value pairs associated with the version.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " base_image_arn="
      @base_image_arn.inspect(io)
      io << ", build_role_arn="
      @build_role_arn.inspect(io)
      io << ", code_artifact="
      @code_artifact.inspect(io)
      io << ", image_arn="
      @image_arn.inspect(io)
      io << ", image_version="
      @image_version.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", base_image_version="
      @base_image_version.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", logging="
      @logging.inspect(io)
      io << ", egress_network_connectors="
      @egress_network_connectors.inspect(io)
      io << ", cpu_configurations="
      @cpu_configurations.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", additional_os_capabilities="
      @additional_os_capabilities.inspect(io)
      io << ", hooks="
      @hooks.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", state_reason="
      @state_reason.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains summary information about a MicroVM instance.
  class MicrovmItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the MicroVM.
    member microvm_id : ::String, "microvmId", required: true

    # **Required.**
    # The current lifecycle state of the MicroVM.
    member state : (AWS::LambdaMicrovms::MicrovmState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmState, required: true

    # **Required.**
    # The ARN of the MicroVM image used to run this MicroVM.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The version of the MicroVM image used to run this MicroVM.
    member image_version : ::String, "imageVersion", required: true

    # **Required.**
    # The timestamp when the MicroVM started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The lifecycle state of a MicroVm.
  ::AWS::Core.define_aws_enum(::AWS::LambdaMicrovms::MicrovmState, MicrovmState,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Suspending, "SUSPENDING", ""},
    {Suspended, "SUSPENDED", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
  )

  # Specifies a range of ports.
  class PortRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The starting port number of the range.
    member start_port : ::Int32, "startPort", required: true

    # **Required.**
    # The ending port number of the range.
    member end_port : ::Int32, "endPort", required: true

    define_shape_methods
  end

  # Specifies which ports are accessible on a MicroVM. Only one of the port
  # specification options can be set.
  module PortSpecification
    module Readers
      define_variant_readers(
        {as_port, Variants::Port, ::Int32},
        {as_range, Variants::Range_, AWS::LambdaMicrovms::PortRange},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A single port number.
      class Port
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_port, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A range of ports.
      class Range_
        getter value : AWS::LambdaMicrovms::PortRange

        def initialize(@value : AWS::LambdaMicrovms::PortRange)
        end

        include Readers
        override_variant_reader(as_range, AWS::LambdaMicrovms::PortRange)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LambdaMicrovms::PortRange.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates that all ports are accessible.
      class AllPorts
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end
    end

    alias Type = Variants::Port | Variants::Range_ | Variants::AllPorts | Unknown

    define_variant_factories(
      {port, Port, ::Int32},
      {range, Range_, AWS::LambdaMicrovms::PortRange},
      {all_ports, AllPorts, ::Nil},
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
                 when "port"     then Variants::Port.new(pull)
                 when "range"    then Variants::Range_.new(pull)
                 when "allPorts" then Variants::AllPorts.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PortSpecification",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PortSpecification",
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
              in Variants::Port     then "port"
              in Variants::Range_   then "range"
              in Variants::AllPorts then "allPorts"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LambdaMicrovms::PortSpecification::Unknown"))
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
        pull.read_array { arr << ::AWS::LambdaMicrovms::PortSpecification.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LambdaMicrovms::PortSpecification.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LambdaMicrovms::PortSpecification.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LambdaMicrovms::PortSpecification.to_json(__v, json) } }
        end
      end
    end
  end

  struct ResourceConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource already exists, or another operation is in progress.
  class ResourceConflictException < ServiceError
    json_error ResourceConflictExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The type of the resource that was not found.
    member resource_type : ::String, "resourceType"

    # The identifier of the resource that was not found.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Resource requirements for a MicroVM.
  class Resources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum amount of memory in MiB to allocate to the MicroVM.
    member minimum_memory_in_mi_b : ::Int32, "minimumMemoryInMiB", required: true

    define_shape_methods
  end

  class ResumeMicrovmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the MicroVM to resume.
    member microvm_identifier : ::String, "microvmIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "microvmIdentifier"}

    define_shape_methods
  end

  class ResumeMicrovmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RunMicrovmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of ingress network connectors to configure for the MicroVM.
    member ingress_network_connectors : ::Array(::String), "ingressNetworkConnectors"

    # The list of egress network connectors available to the MicroVM at
    # runtime.
    member egress_network_connectors : ::Array(::String), "egressNetworkConnectors"

    # **Required.**
    # The identifier (ARN or ID) of the MicroVM image to run.
    member image_identifier : ::String, "imageIdentifier", required: true

    # The version of the MicroVM image to run.
    member image_version : ::String, "imageVersion"

    # The ARN of the IAM role to be assumed by the MicroVM during execution.
    member execution_role_arn : ::String, "executionRoleArn"

    # Configuration to control auto-suspend and auto-resume behavior.
    member idle_policy : AWS::LambdaMicrovms::IdlePolicy, "idlePolicy"

    # The logging configuration for this MicroVM instance. Specify
    # {"cloudWatch": {"logGroup": "..."}} to stream application logs to a
    # custom CloudWatch log group, or {"disabled": {}} to turn off logging.
    member logging : AWS::LambdaMicrovms::Logging::Type, "logging", converter: AWS::LambdaMicrovms::Logging

    # The customer managed Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) key that encrypts your MicroVM configuration
    # at rest. To use this operation, you must have permission to use the
    # key. Specify the key ARN or the alias ARN.
    #
    # If you don't specify a key, your MicroVM uses an Amazon Web Services
    # owned key.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # Per-MicroVM initialization data delivered as the request body of the
    # /run lifecycle hook. Use to pass tenant-specific configuration such as
    # session IDs or secret references. Maximum: 16,384 bytes.
    member run_hook_payload : ::String, "runHookPayload"

    # The maximum duration in seconds that the MicroVM can exist before
    # being terminated by the platform. Valid range: 1–28,800 (8 hours).
    member maximum_duration_in_seconds : ::Int32, "maximumDurationInSeconds"

    # A unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ingress_network_connectors="
      @ingress_network_connectors.inspect(io)
      io << ", egress_network_connectors="
      @egress_network_connectors.inspect(io)
      io << ", image_identifier="
      @image_identifier.inspect(io)
      io << ", image_version="
      @image_version.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", idle_policy="
      @idle_policy.inspect(io)
      io << ", logging="
      @logging.inspect(io)
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ", run_hook_payload="
      io << "[REDACTED]"
      io << ", maximum_duration_in_seconds="
      @maximum_duration_in_seconds.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class RunMicrovmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the MicroVM.
    member microvm_id : ::String, "microvmId", required: true

    # **Required.**
    # The current lifecycle state of the MicroVM.
    member state : (AWS::LambdaMicrovms::MicrovmState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmState, required: true

    # **Required.**
    # The HTTPS endpoint URL for communicating with the MicroVM. Include a
    # valid authentication token in the X-aws-proxy-auth header when sending
    # requests.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The ARN of the MicroVM image used to run this MicroVM.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The version of the MicroVM image used to run this MicroVM.
    member image_version : ::String, "imageVersion", required: true

    # **Required.**
    # The maximum duration in seconds that the MicroVM can exist.
    member maximum_duration_in_seconds : ::Int32, "maximumDurationInSeconds", required: true

    # **Required.**
    # The timestamp when the MicroVM first started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ARN of the IAM execution role assumed by the MicroVM.
    member execution_role_arn : ::String, "executionRoleArn"

    # The idle policy configuration of the MicroVM.
    member idle_policy : AWS::LambdaMicrovms::IdlePolicy, "idlePolicy"

    # The timestamp when the MicroVM terminated.
    member terminated_at : ::Time, "terminatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason for why the MicroVM is in the current state.
    member state_reason : ::String, "stateReason"

    # The customer managed Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) key that encrypts your MicroVM configuration
    # at rest. If you don't specify a key, your MicroVM uses an Amazon Web
    # Services owned key.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The list of ingress network connectors configured for the MicroVM.
    member ingress_network_connectors : ::Array(::String), "ingressNetworkConnectors"

    # The list of egress network connectors available to the MicroVM at
    # runtime.
    member egress_network_connectors : ::Array(::String), "egressNetworkConnectors"

    define_shape_methods
  end

  struct ServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The AWS Lambda MicroVMs service encountered an internal error.
  class ServiceException < ServiceError
    json_error ServiceExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The identifier of the resource that exceeded the quota.
    member resource_id : ::String, "resourceId"

    # The type of the resource that exceeded the quota.
    member resource_type : ::String, "resourceType"

    # The service code of the exceeded service quota.
    member service_code : ::String, "serviceCode"

    # The quota code of the exceeded service quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # You have exceeded a service quota for Lambda MicroVMs.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Contains size information about a MicroVM image snapshot build.
  class SnapshotBuild
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The size of the memory snapshot in bytes.
    member memory_snapshot_size_in_bytes : ::Int64, "memorySnapshotSizeInBytes"

    # The size of the installed code in bytes.
    member code_install_size_in_bytes : ::Int64, "codeInstallSizeInBytes"

    # The size of the disk snapshot in bytes.
    member disk_snapshot_size_in_bytes : ::Int64, "diskSnapshotSizeInBytes"

    define_shape_methods
  end

  class SuspendMicrovmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the MicroVM to suspend.
    member microvm_identifier : ::String, "microvmIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "microvmIdentifier"}

    define_shape_methods
  end

  class SuspendMicrovmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to tag.
    member resource : ::String, "Resource", ignore_serialize: true, required: true, http: {location: :label, wire: "Resource"}

    # **Required.**
    # The key-value pairs of tags to add to the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TerminateMicrovmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the MicroVM to terminate.
    member microvm_identifier : ::String, "microvmIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "microvmIdentifier"}

    define_shape_methods
  end

  class TerminateMicrovmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "message"

    # The service code of the throttled service quota.
    member service_code : ::String, "serviceCode"

    # The quota code of the throttled service quota.
    member quota_code : ::String, "quotaCode"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling. Retry the request
  # later.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The request throughput limit was exceeded. Retry the request later.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to remove tags from.
    member resource : ::String, "Resource", ignore_serialize: true, required: true, http: {location: :label, wire: "Resource"}

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateMicrovmImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the base MicroVM image.
    member base_image_arn : ::String, "baseImageArn", required: true

    # The specific version of the base MicroVM image to use.
    member base_image_version : ::String, "baseImageVersion"

    # **Required.**
    # The ARN of the IAM build role.
    member build_role_arn : ::String, "buildRoleArn", required: true

    # The description of the MicroVM image.
    member description : ::String, "description"

    # **Required.**
    # The code artifact containing the application code and metadata for the
    # MicroVM image.
    member code_artifact : AWS::LambdaMicrovms::CodeArtifact::Type, "codeArtifact", converter: AWS::LambdaMicrovms::CodeArtifact, required: true

    # The logging configuration for build-time and runtime logs. Specify
    # {"cloudWatch": {"logGroup": "..."}} to stream logs to a custom
    # CloudWatch log group, or {"disabled": {}} to turn off logging.
    member logging : AWS::LambdaMicrovms::Logging::Type, "logging", converter: AWS::LambdaMicrovms::Logging

    # The list of egress network connectors available to the MicroVM at
    # image build time.
    member egress_network_connectors : ::Array(::String), "egressNetworkConnectors"

    # The list of supported CPU configurations for the MicroVM.
    member cpu_configurations : ::Array(AWS::LambdaMicrovms::CpuConfiguration), "cpuConfigurations"

    # The resource requirements for the MicroVM.
    member resources : ::Array(AWS::LambdaMicrovms::Resources), "resources"

    # Additional OS capabilities granted to the MicroVM runtime environment.
    member additional_os_capabilities : ::Array((AWS::LambdaMicrovms::Capability | ::String)), "additionalOsCapabilities", converter: ::JSON::ArrayConverter(AWS::LambdaMicrovms::Converters::Capability)

    member hooks : AWS::LambdaMicrovms::Hooks, "hooks"

    # Environment variables set in the MicroVM runtime environment.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The customer managed Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) key that encrypts the contents and metadata
    # of your MicroVM image version. You must have permission to use the
    # key. Specify the key in one of the following formats:
    #
    # - Key ARN
    # - Alias ARN
    #
    # If you don't specify a key, your MicroVM image version uses an Amazon
    # Web Services owned key.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # **Required.**
    # The unique identifier (ARN or ID) of the MicroVM image to update.
    member image_identifier : ::String, "imageIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "imageIdentifier"}

    # A unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " base_image_arn="
      @base_image_arn.inspect(io)
      io << ", base_image_version="
      @base_image_version.inspect(io)
      io << ", build_role_arn="
      @build_role_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", code_artifact="
      @code_artifact.inspect(io)
      io << ", logging="
      @logging.inspect(io)
      io << ", egress_network_connectors="
      @egress_network_connectors.inspect(io)
      io << ", cpu_configurations="
      @cpu_configurations.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", additional_os_capabilities="
      @additional_os_capabilities.inspect(io)
      io << ", hooks="
      @hooks.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ", image_identifier="
      @image_identifier.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdateMicrovmImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the MicroVM image.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The name of the MicroVM image.
    member name : ::String, "name", required: true

    # **Required.**
    # The current state of the MicroVM image.
    member state : (AWS::LambdaMicrovms::MicrovmImageState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmImageState, required: true

    # **Required.**
    # The timestamp when the MicroVM image was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the base MicroVM image.
    member base_image_arn : ::String, "baseImageArn", required: true

    # **Required.**
    # The ARN of the IAM build role.
    member build_role_arn : ::String, "buildRoleArn", required: true

    # **Required.**
    # The code artifact containing the application code and metadata for the
    # MicroVM image.
    member code_artifact : AWS::LambdaMicrovms::CodeArtifact::Type, "codeArtifact", converter: AWS::LambdaMicrovms::CodeArtifact, required: true

    # **Required.**
    # The timestamp when the MicroVM image was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The version of the MicroVM image.
    member image_version : ::String, "imageVersion", required: true

    # The latest active version of the MicroVM image.
    member latest_active_image_version : ::String, "latestActiveImageVersion"

    # The latest failed version of the MicroVM image, if any.
    member latest_failed_image_version : ::String, "latestFailedImageVersion"

    # The specific version of the base MicroVM image.
    member base_image_version : ::String, "baseImageVersion"

    # The description of the MicroVM image.
    member description : ::String, "description"

    # The logging configuration for build-time and runtime logs. Specify
    # {"cloudWatch": {"logGroup": "..."}} to stream logs to a custom
    # CloudWatch log group, or {"disabled": {}} to turn off logging.
    member logging : AWS::LambdaMicrovms::Logging::Type, "logging", converter: AWS::LambdaMicrovms::Logging

    # The list of egress network connectors available to the MicroVM at
    # image build time.
    member egress_network_connectors : ::Array(::String), "egressNetworkConnectors"

    # The list of supported CPU configurations for the MicroVM.
    member cpu_configurations : ::Array(AWS::LambdaMicrovms::CpuConfiguration), "cpuConfigurations"

    # The resource requirements for the MicroVM.
    member resources : ::Array(AWS::LambdaMicrovms::Resources), "resources"

    # Additional OS capabilities granted to the MicroVM runtime environment.
    member additional_os_capabilities : ::Array((AWS::LambdaMicrovms::Capability | ::String)), "additionalOsCapabilities", converter: ::JSON::ArrayConverter(AWS::LambdaMicrovms::Converters::Capability)

    member hooks : AWS::LambdaMicrovms::Hooks, "hooks"

    # Environment variables set in the MicroVM runtime environment.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The customer managed Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) key that encrypts the contents and metadata
    # of your MicroVM image version. If you don't specify a key, your
    # MicroVM image version uses an Amazon Web Services owned key.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " image_arn="
      @image_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", base_image_arn="
      @base_image_arn.inspect(io)
      io << ", build_role_arn="
      @build_role_arn.inspect(io)
      io << ", code_artifact="
      @code_artifact.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", image_version="
      @image_version.inspect(io)
      io << ", latest_active_image_version="
      @latest_active_image_version.inspect(io)
      io << ", latest_failed_image_version="
      @latest_failed_image_version.inspect(io)
      io << ", base_image_version="
      @base_image_version.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", logging="
      @logging.inspect(io)
      io << ", egress_network_connectors="
      @egress_network_connectors.inspect(io)
      io << ", cpu_configurations="
      @cpu_configurations.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", additional_os_capabilities="
      @additional_os_capabilities.inspect(io)
      io << ", hooks="
      @hooks.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ">"
    end
  end

  class UpdateMicrovmImageVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier (ARN or ID) of the MicroVM image.
    member image_identifier : ::String, "imageIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "imageIdentifier"}

    # **Required.**
    # The version of the MicroVM image to update.
    member image_version : ::String, "imageVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "imageVersion"}

    # **Required.**
    # The new status to set for the MicroVM image version.
    member status : (AWS::LambdaMicrovms::MicrovmImageVersionStatus | ::String), "status", converter: AWS::LambdaMicrovms::Converters::MicrovmImageVersionStatus, required: true

    define_shape_methods
  end

  class UpdateMicrovmImageVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the base MicroVM image used.
    member base_image_arn : ::String, "baseImageArn", required: true

    # **Required.**
    # The ARN of the IAM build role.
    member build_role_arn : ::String, "buildRoleArn", required: true

    # **Required.**
    # The code artifact for this version.
    member code_artifact : AWS::LambdaMicrovms::CodeArtifact::Type, "codeArtifact", converter: AWS::LambdaMicrovms::CodeArtifact, required: true

    # **Required.**
    # The ARN of the MicroVM image.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The version of the MicroVM image.
    member image_version : ::String, "imageVersion", required: true

    # **Required.**
    # The current state of the version.
    member state : (AWS::LambdaMicrovms::MicrovmImageVersionState | ::String), "state", converter: AWS::LambdaMicrovms::Converters::MicrovmImageVersionState, required: true

    # **Required.**
    # The availability status of the version: ACTIVE (can be used by
    # RunMicrovm) or INACTIVE (blocked from launching new MicroVMs).
    member status : (AWS::LambdaMicrovms::MicrovmImageVersionStatus | ::String), "status", converter: AWS::LambdaMicrovms::Converters::MicrovmImageVersionStatus, required: true

    # **Required.**
    # The timestamp when the version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The specific version of the base MicroVM image.
    member base_image_version : ::String, "baseImageVersion"

    # The description of the version.
    member description : ::String, "description"

    # The logging configuration for this version.
    member logging : AWS::LambdaMicrovms::Logging::Type, "logging", converter: AWS::LambdaMicrovms::Logging

    # The list of egress network connectors available to the MicroVM at
    # image build time.
    member egress_network_connectors : ::Array(::String), "egressNetworkConnectors"

    # The list of supported CPU configurations for the MicroVM.
    member cpu_configurations : ::Array(AWS::LambdaMicrovms::CpuConfiguration), "cpuConfigurations"

    # The resource requirements for the MicroVM.
    member resources : ::Array(AWS::LambdaMicrovms::Resources), "resources"

    # Additional OS capabilities granted to the MicroVM runtime environment.
    member additional_os_capabilities : ::Array((AWS::LambdaMicrovms::Capability | ::String)), "additionalOsCapabilities", converter: ::JSON::ArrayConverter(AWS::LambdaMicrovms::Converters::Capability)

    member hooks : AWS::LambdaMicrovms::Hooks, "hooks"

    # Environment variables set in the MicroVM runtime environment.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The customer managed Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) key that encrypts the contents and metadata
    # of your MicroVM image version. If you don't specify a key, your
    # MicroVM image version uses an Amazon Web Services owned key.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The timestamp when the version was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason for the current state. For example, one or more builds
    # failed.
    member state_reason : ::String, "stateReason"

    # Key-value pairs associated with the version.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " base_image_arn="
      @base_image_arn.inspect(io)
      io << ", build_role_arn="
      @build_role_arn.inspect(io)
      io << ", code_artifact="
      @code_artifact.inspect(io)
      io << ", image_arn="
      @image_arn.inspect(io)
      io << ", image_version="
      @image_version.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", base_image_version="
      @base_image_version.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", logging="
      @logging.inspect(io)
      io << ", egress_network_connectors="
      @egress_network_connectors.inspect(io)
      io << ", cpu_configurations="
      @cpu_configurations.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", additional_os_capabilities="
      @additional_os_capabilities.inspect(io)
      io << ", hooks="
      @hooks.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", state_reason="
      @state_reason.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input does not satisfy the constraints specified by the service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
