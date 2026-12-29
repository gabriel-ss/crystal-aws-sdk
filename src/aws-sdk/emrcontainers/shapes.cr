require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::EMRContainers
  ::AWS::Core.define_aws_enum(::AWS::EMRContainers::AllowAWSToRetainLogs, AllowAWSToRetainLogs,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains the authentication settings for a security configuration,
  # including Identity Center and IAM configuration options.
  class AuthenticationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IAM Identity Center configuration to use for authentication.
    member identity_center_configuration : AWS::EMRContainers::IdentityCenterConfiguration, "identityCenterConfiguration"

    # The IAM configuration to use for authentication.
    member iam_configuration : AWS::EMRContainers::IAMConfiguration, "iamConfiguration"

    define_shape_methods
  end

  # Authorization-related configuration inputs for the security
  # configuration.
  class AuthorizationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Lake Formation related configuration inputs for the security
    # configuration.
    member lake_formation_configuration : AWS::EMRContainers::LakeFormationConfiguration, "lakeFormationConfiguration"

    # Encryption-related configuration input for the security configuration.
    member encryption_configuration : AWS::EMRContainers::EncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods
  end

  class CancelJobRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the job run to cancel.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The ID of the virtual cluster for which the job run will be canceled.
    member virtual_cluster_id : ::String, "virtualClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualClusterId"}

    define_shape_methods
  end

  class CancelJobRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output contains the ID of the cancelled job run.
    member id : ::String, "id"

    # The output contains the virtual cluster ID for which the job run is
    # cancelled.
    member virtual_cluster_id : ::String, "virtualClusterId"

    define_shape_methods
  end

  # The entity representing certificate data generated for managed endpoint.
  class Certificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the certificate generated for managed endpoint.
    member certificate_arn : ::String, "certificateArn"

    # The base64 encoded PEM certificate data generated for managed
    # endpoint.
    member certificate_data : ::String, "certificateData"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRContainers::CertificateProviderType, CertificateProviderType,
    {Pem, "PEM", ""},
  )

  # A configuration for CloudWatch monitoring. You can configure your jobs
  # to send log information to CloudWatch Logs.
  class CloudWatchMonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the log group for log publishing.
    member log_group_name : ::String, "logGroupName", required: true

    # The specified name prefix for log streams.
    member log_stream_name_prefix : ::String, "logStreamNamePrefix"

    define_shape_methods
  end

  # A configuration specification to be used when provisioning virtual
  # clusters, which can include configurations for applications and software
  # bundled with Amazon EMR on EKS. A configuration consists of a
  # classification, properties, and optional nested configurations. A
  # classification refers to an application-specific configuration file.
  # Properties are the settings you want to change in that file.
  class Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The classification within a configuration.
    member classification : ::String, "classification", required: true

    # A set of properties specified within a configuration classification.
    member properties : ::Hash(::String, ::String), "properties"

    # A list of additional configurations to apply within a configuration
    # object.
    member configurations : ::Array(AWS::EMRContainers::Configuration), "configurations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " classification="
      @classification.inspect(io)
      io << ", properties="
      io << "[REDACTED]"
      io << ", configurations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A configuration specification to be used to override existing
  # configurations.
  class ConfigurationOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configurations for the application running by the job run.
    member application_configuration : ::Array(AWS::EMRContainers::Configuration), "applicationConfiguration"

    # The configurations for monitoring.
    member monitoring_configuration : AWS::EMRContainers::MonitoringConfiguration, "monitoringConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_configuration="
      io << "[REDACTED]"
      io << ", monitoring_configuration="
      @monitoring_configuration.inspect(io)
      io << ">"
    end
  end

  # The information about the container used for a job run or a managed
  # endpoint.
  module ContainerInfo
    module Readers
      define_variant_readers(
        {as_eks_info, Variants::EksInfo, AWS::EMRContainers::EksInfo},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The information about the Amazon EKS cluster.
      class EksInfo
        getter value : AWS::EMRContainers::EksInfo

        def initialize(@value : AWS::EMRContainers::EksInfo)
        end

        include Readers
        override_variant_reader(as_eks_info, AWS::EMRContainers::EksInfo)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::EMRContainers::EksInfo.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EksInfo | Unknown

    define_variant_factories(
      {eks_info, EksInfo, AWS::EMRContainers::EksInfo},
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
                 when "eksInfo" then Variants::EksInfo.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContainerInfo",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContainerInfo",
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
              in Variants::EksInfo then "eksInfo"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("EMRContainers::ContainerInfo::Unknown"))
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
        pull.read_array { arr << ::AWS::EMRContainers::ContainerInfo.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::EMRContainers::ContainerInfo.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::EMRContainers::ContainerInfo.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::EMRContainers::ContainerInfo.to_json(__v, json) } }
        end
      end
    end
  end

  # The settings for container log rotation.
  class ContainerLogRotationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file size at which to rotate logs. Minimum of 2KB, Maximum of 2GB.
    member rotation_size : ::String, "rotationSize", required: true

    # **Required.**
    # The number of files to keep in container after rotation.
    member max_files_to_keep : ::Int32, "maxFilesToKeep", required: true

    define_shape_methods
  end

  # The information about the container provider.
  class ContainerProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the container provider. Amazon EKS is the only supported
    # type as of now.
    member type_ : (AWS::EMRContainers::ContainerProviderType | ::String), "type", converter: AWS::EMRContainers::Converters::ContainerProviderType, required: true

    # **Required.**
    # The ID of the container cluster.
    member id : ::String, "id", required: true

    # The information about the container cluster.
    member info : AWS::EMRContainers::ContainerInfo::Type, "info", converter: AWS::EMRContainers::ContainerInfo

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRContainers::ContainerProviderType, ContainerProviderType,
    {Eks, "EKS", ""},
  )

  class CreateJobTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified name of the job template.
    member name : ::String, "name", required: true

    # **Required.**
    # The client token of the job template.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The job template data which holds values of StartJobRun API request.
    member job_template_data : AWS::EMRContainers::JobTemplateData, "jobTemplateData", required: true

    # The tags that are associated with the job template.
    member tags : ::Hash(::String, ::String), "tags"

    # The KMS key ARN used to encrypt the job template.
    member kms_key_arn : ::String, "kmsKeyArn"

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
      io << ", job_template_data="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ">"
    end
  end

  class CreateJobTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output display the created job template ID.
    member id : ::String, "id"

    # This output displays the name of the created job template.
    member name : ::String, "name"

    # This output display the ARN of the created job template.
    member arn : ::String, "arn"

    # This output displays the date and time when the job template was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateManagedEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the managed endpoint.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the virtual cluster for which a managed endpoint is created.
    member virtual_cluster_id : ::String, "virtualClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualClusterId"}

    # **Required.**
    # The type of the managed endpoint.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The Amazon EMR release version.
    member release_label : ::String, "releaseLabel", required: true

    # **Required.**
    # The ARN of the execution role.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Deprecated.** Customer provided certificate-arn is deprecated and
    # would be removed in future.
    #
    # The certificate ARN provided by users for the managed endpoint. This
    # field is under deprecation and will be removed in future releases.
    member certificate_arn : ::String, "certificateArn"

    # The configuration settings that will be used to override existing
    # configurations.
    member configuration_overrides : AWS::EMRContainers::ConfigurationOverrides, "configurationOverrides"

    # **Required.**
    # The client idempotency token for this create call.
    member client_token : ::String, "clientToken", required: true

    # The tags of the managed endpoint.
    member tags : ::Hash(::String, ::String), "tags"

    # The number of idle minutes before the managed endpoint session times
    # out.
    member session_idle_timeout_in_minutes : ::Int32, "sessionIdleTimeoutInMinutes"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", virtual_cluster_id="
      @virtual_cluster_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", release_label="
      @release_label.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", certificate_arn="
      @certificate_arn.inspect(io)
      io << ", configuration_overrides="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", session_idle_timeout_in_minutes="
      @session_idle_timeout_in_minutes.inspect(io)
      io << ">"
    end
  end

  class CreateManagedEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output contains the ID of the managed endpoint.
    member id : ::String, "id"

    # The output contains the name of the managed endpoint.
    member name : ::String, "name"

    # The output contains the ARN of the managed endpoint.
    member arn : ::String, "arn"

    # The output contains the ID of the virtual cluster.
    member virtual_cluster_id : ::String, "virtualClusterId"

    define_shape_methods
  end

  class CreateSecurityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The client idempotency token to use when creating the security
    # configuration.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The name of the security configuration.
    member name : ::String, "name", required: true

    # The container provider associated with the security configuration.
    member container_provider : AWS::EMRContainers::ContainerProvider, "containerProvider"

    # **Required.**
    # Security configuration input for the request.
    member security_configuration_data : AWS::EMRContainers::SecurityConfigurationData, "securityConfigurationData", required: true

    # The tags to add to the security configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSecurityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the security configuration.
    member id : ::String, "id"

    # The name of the security configuration.
    member name : ::String, "name"

    # The ARN (Amazon Resource Name) of the security configuration.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class CreateVirtualClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified name of the virtual cluster.
    member name : ::String, "name", required: true

    # **Required.**
    # The container provider of the virtual cluster.
    member container_provider : AWS::EMRContainers::ContainerProvider, "containerProvider", required: true

    # **Required.**
    # The client token of the virtual cluster.
    member client_token : ::String, "clientToken", required: true

    # The tags assigned to the virtual cluster.
    member tags : ::Hash(::String, ::String), "tags"

    # The ID of the security configuration.
    member security_configuration_id : ::String, "securityConfigurationId"

    # Indicates whether the virtual cluster has session support enabled.
    member session_enabled : ::Bool, "sessionEnabled"

    # The scheduler configuration (concurrency and queue limits) to apply to
    # the virtual cluster at creation time. If you omit this field, the
    # service applies a default limit of 	 1,000 concurrent job runs and
    # does not limit queue depth.
    member scheduler_configuration : AWS::EMRContainers::SchedulerConfiguration, "schedulerConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateVirtualClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output contains the virtual cluster ID.
    member id : ::String, "id"

    # This output contains the name of the virtual cluster.
    member name : ::String, "name"

    # This output contains the ARN of virtual cluster.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # The structure containing the session token being returned.
  module Credentials
    module Readers
      define_variant_readers(
        {as_token, Variants::Token, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The actual session token being returned.
      class Token
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_token, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Token | Unknown

    define_variant_factories(
      {token, Token, ::String},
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
                 when "token" then Variants::Token.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Credentials",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Credentials",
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
              in Variants::Token then "token"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("EMRContainers::Credentials::Unknown"))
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
        pull.read_array { arr << ::AWS::EMRContainers::Credentials.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::EMRContainers::Credentials.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::EMRContainers::Credentials.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::EMRContainers::Credentials.to_json(__v, json) } }
        end
      end
    end
  end

  class DeleteJobTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the job template that will be deleted.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteJobTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output contains the ID of the job template that was deleted.
    member id : ::String, "id"

    define_shape_methods
  end

  class DeleteManagedEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the managed endpoint.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The ID of the endpoint's virtual cluster.
    member virtual_cluster_id : ::String, "virtualClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualClusterId"}

    define_shape_methods
  end

  class DeleteManagedEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output displays the ID of the managed endpoint.
    member id : ::String, "id"

    # The output displays the ID of the endpoint's virtual cluster.
    member virtual_cluster_id : ::String, "virtualClusterId"

    define_shape_methods
  end

  class DeleteSecurityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the security configuration to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteSecurityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the deleted security configuration.
    member id : ::String, "id"

    define_shape_methods
  end

  class DeleteVirtualClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the virtual cluster that will be deleted.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteVirtualClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output contains the ID of the virtual cluster that will be
    # deleted.
    member id : ::String, "id"

    define_shape_methods
  end

  class DescribeJobRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the job run request.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The ID of the virtual cluster for which the job run is submitted.
    member virtual_cluster_id : ::String, "virtualClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualClusterId"}

    define_shape_methods
  end

  class DescribeJobRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output displays information about a job run.
    member job_run : AWS::EMRContainers::JobRun, "jobRun"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_run="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeJobTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the job template that will be described.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DescribeJobTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output displays information about the specified job template.
    member job_template : AWS::EMRContainers::JobTemplate, "jobTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeManagedEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This output displays ID of the managed endpoint.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The ID of the endpoint's virtual cluster.
    member virtual_cluster_id : ::String, "virtualClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualClusterId"}

    define_shape_methods
  end

  class DescribeManagedEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output displays information about a managed endpoint.
    member endpoint : AWS::EMRContainers::Endpoint, "endpoint"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeSecurityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the security configuration.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DescribeSecurityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the security configuration.
    member security_configuration : AWS::EMRContainers::SecurityConfiguration, "securityConfiguration"

    define_shape_methods
  end

  class DescribeVirtualClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the virtual cluster that will be described.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DescribeVirtualClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output displays information about the specified virtual cluster.
    member virtual_cluster : AWS::EMRContainers::VirtualCluster, "virtualCluster"

    define_shape_methods
  end

  struct EKSRequestThrottledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeded the Amazon EKS API operation limits.
  class EKSRequestThrottledException < ServiceError
    json_error EKSRequestThrottledExceptionPayload, message: message, message_key: "message"
  end

  # The information about the Amazon EKS cluster.
  class EksInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The namespaces of the Amazon EKS cluster.
    member namespace : ::String, "namespace"

    # The nodeLabel of the nodes where the resources of this virtual cluster
    # can get scheduled. It requires relevant scaling and policy engine
    # addons.
    member node_label : ::String, "nodeLabel"

    define_shape_methods
  end

  # Configurations related to encryption for the security configuration.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # In-transit encryption-related input for the security configuration.
    member in_transit_encryption_configuration : AWS::EMRContainers::InTransitEncryptionConfiguration, "inTransitEncryptionConfiguration"

    define_shape_methods
  end

  # This entity represents the endpoint that is managed by Amazon EMR on
  # EKS.
  class Endpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the endpoint.
    member id : ::String, "id"

    # The name of the endpoint.
    member name : ::String, "name"

    # The ARN of the endpoint.
    member arn : ::String, "arn"

    # The ID of the endpoint's virtual cluster.
    member virtual_cluster_id : ::String, "virtualClusterId"

    # The type of the endpoint.
    member type_ : ::String, "type"

    # The state of the endpoint.
    member state : (AWS::EMRContainers::EndpointState | ::String), "state", converter: AWS::EMRContainers::Converters::EndpointState

    # The EMR release version to be used for the endpoint.
    member release_label : ::String, "releaseLabel"

    # The execution role ARN of the endpoint.
    member execution_role_arn : ::String, "executionRoleArn"

    # **Deprecated.** Customer provided certificate-arn is deprecated and
    # would be removed in future.
    #
    # The certificate ARN of the endpoint. This field is under deprecation
    # and will be removed in future.
    member certificate_arn : ::String, "certificateArn"

    # The certificate generated by emr control plane on customer behalf to
    # secure the managed endpoint.
    member certificate_authority : AWS::EMRContainers::Certificate, "certificateAuthority"

    # The configuration settings that are used to override existing
    # configurations for endpoints.
    member configuration_overrides : AWS::EMRContainers::ConfigurationOverrides, "configurationOverrides"

    # The server URL of the endpoint.
    member server_url : ::String, "serverUrl"

    # The authentication proxy URL of the endpoint.
    member auth_proxy_url : ::String, "authProxyUrl"

    # The date and time when the endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The security group configuration of the endpoint.
    member security_group : ::String, "securityGroup"

    # The subnet IDs of the endpoint.
    member subnet_ids : ::Array(::String), "subnetIds"

    # Additional details of the endpoint state.
    member state_details : ::String, "stateDetails"

    # The reasons why the endpoint has failed.
    member failure_reason : (AWS::EMRContainers::FailureReason | ::String), "failureReason", converter: AWS::EMRContainers::Converters::FailureReason

    # The tags of the endpoint.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", virtual_cluster_id="
      @virtual_cluster_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", release_label="
      @release_label.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", certificate_arn="
      @certificate_arn.inspect(io)
      io << ", certificate_authority="
      @certificate_authority.inspect(io)
      io << ", configuration_overrides="
      io << "[REDACTED]"
      io << ", server_url="
      @server_url.inspect(io)
      io << ", auth_proxy_url="
      @auth_proxy_url.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", security_group="
      @security_group.inspect(io)
      io << ", subnet_ids="
      @subnet_ids.inspect(io)
      io << ", state_details="
      @state_details.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRContainers::EndpointState, EndpointState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
    {TerminatedWithErrors, "TERMINATED_WITH_ERRORS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EMRContainers::FailureReason, FailureReason,
    {InternalError, "INTERNAL_ERROR", ""},
    {UserError, "USER_ERROR", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
    {ClusterUnavailable, "CLUSTER_UNAVAILABLE", ""},
  )

  class GetManagedEndpointSessionCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the managed endpoint for which the request is submitted.
    member endpoint_identifier : ::String, "endpointIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "endpointIdentifier"}

    # **Required.**
    # The ARN of the Virtual Cluster which the Managed Endpoint belongs to.
    member virtual_cluster_identifier : ::String, "virtualClusterIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualClusterIdentifier"}

    # **Required.**
    # The IAM Execution Role ARN that will be used by the job run.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # Type of the token requested. Currently supported and default value of
    # this field is “TOKEN.”
    member credential_type : ::String, "credentialType", required: true

    # Duration in seconds for which the session token is valid. The default
    # duration is 15 minutes and the maximum is 12 hours.
    member duration_in_seconds : ::Int32, "durationInSeconds"

    # String identifier used to separate sections of the execution logs
    # uploaded to S3.
    member log_context : ::String, "logContext"

    # The client idempotency token of the job run request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class GetManagedEndpointSessionCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the session token returned.
    member id : ::String, "id"

    # The structure containing the session credentials.
    member credentials : AWS::EMRContainers::Credentials::Type, "credentials", converter: AWS::EMRContainers::Credentials

    # The session credentials that the operation returns.
    member endpoint_credentials : AWS::EMRContainers::Credentials::Type, "endpointCredentials", converter: AWS::EMRContainers::Credentials

    # The date and time when the session token will expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", credentials="
      io << "[REDACTED]"
      io << ", endpoint_credentials="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  # Contains the IAM settings for a security configuration, including the
  # system role used for authentication.
  class IAMConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the system role used by the security
    # configuration.
    member system_role : ::String, "systemRole"

    define_shape_methods
  end

  # Contains the IAM Identity Center settings for a security configuration,
  # including instance ARN, application assignment requirements, and
  # application ARN.
  class IdentityCenterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether Identity Center is enabled for the security
    # configuration.
    member enable_identity_center : ::Bool, "enableIdentityCenter"

    # Specifies whether user assignment is required for the Identity Center
    # application.
    member identity_center_application_assignment_required : ::Bool, "identityCenterApplicationAssignmentRequired"

    # The Amazon Resource Name (ARN) of the Identity Center instance.
    member identity_center_instance_arn : ::String, "identityCenterInstanceARN"

    # The Amazon Resource Name (ARN) of the Amazon EMR Identity Center
    # application.
    member emr_identity_center_application_arn : ::String, "emrIdentityCenterApplicationARN"

    define_shape_methods
  end

  # Configurations related to in-transit encryption for the security
  # configuration.
  class InTransitEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # TLS certificate-related configuration input for the security
    # configuration.
    member tls_certificate_configuration : AWS::EMRContainers::TLSCertificateConfiguration, "tlsCertificateConfiguration"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This is an internal server exception.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Specify the driver that the job runs on. Exactly one of the two
  # available job drivers is required, either sparkSqlJobDriver or
  # sparkSubmitJobDriver.
  class JobDriver
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The job driver parameters specified for spark submit.
    member spark_submit_job_driver : AWS::EMRContainers::SparkSubmitJobDriver, "sparkSubmitJobDriver"

    # The job driver for job type.
    member spark_sql_job_driver : AWS::EMRContainers::SparkSqlJobDriver, "sparkSqlJobDriver"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " spark_submit_job_driver="
      io << "[REDACTED]"
      io << ", spark_sql_job_driver="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # This entity describes a job run. A job run is a unit of work, such as a
  # Spark jar, PySpark script, or SparkSQL query, that you submit to Amazon
  # EMR on EKS.
  class JobRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the job run.
    member id : ::String, "id"

    # The name of the job run.
    member name : ::String, "name"

    # The ID of the job run's virtual cluster.
    member virtual_cluster_id : ::String, "virtualClusterId"

    # The ARN of job run.
    member arn : ::String, "arn"

    # The state of the job run.
    member state : (AWS::EMRContainers::JobRunState | ::String), "state", converter: AWS::EMRContainers::Converters::JobRunState

    # The client token used to start a job run.
    member client_token : ::String, "clientToken"

    # The execution role ARN of the job run.
    member execution_role_arn : ::String, "executionRoleArn"

    # The release version of Amazon EMR.
    member release_label : ::String, "releaseLabel"

    # The configuration settings that are used to override default
    # configuration.
    member configuration_overrides : AWS::EMRContainers::ConfigurationOverrides, "configurationOverrides"

    # Parameters of job driver for the job run.
    member job_driver : AWS::EMRContainers::JobDriver, "jobDriver"

    # The date and time when the job run was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The user who created the job run.
    member created_by : ::String, "createdBy"

    # The date and time when the job run has finished.
    member finished_at : ::Time, "finishedAt", converter: AWS::JSON::DateTimeStringConverter

    # Additional details of the job run state.
    member state_details : ::String, "stateDetails"

    # The reasons why the job run has failed.
    member failure_reason : (AWS::EMRContainers::FailureReason | ::String), "failureReason", converter: AWS::EMRContainers::Converters::FailureReason

    # The assigned tags of the job run.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration of the retry policy that the job runs on.
    member retry_policy_configuration : AWS::EMRContainers::RetryPolicyConfiguration, "retryPolicyConfiguration"

    # The current status of the retry policy executed on the job.
    member retry_policy_execution : AWS::EMRContainers::RetryPolicyExecution, "retryPolicyExecution"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", virtual_cluster_id="
      @virtual_cluster_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", release_label="
      @release_label.inspect(io)
      io << ", configuration_overrides="
      io << "[REDACTED]"
      io << ", job_driver="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", finished_at="
      @finished_at.inspect(io)
      io << ", state_details="
      @state_details.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", retry_policy_configuration="
      @retry_policy_configuration.inspect(io)
      io << ", retry_policy_execution="
      @retry_policy_execution.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRContainers::JobRunState, JobRunState,
    {Pending, "PENDING", ""},
    {Submitted, "SUBMITTED", ""},
    {Running, "RUNNING", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
    {CancelPending, "CANCEL_PENDING", ""},
    {Completed, "COMPLETED", ""},
  )

  # This entity describes a job template. Job template stores values of
  # StartJobRun API request in a template and can be used to start a job
  # run. Job template allows two use cases: avoid repeating recurring
  # StartJobRun API request values, enforcing certain values in StartJobRun
  # API request.
  class JobTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job template data which holds values of StartJobRun API request.
    member job_template_data : AWS::EMRContainers::JobTemplateData, "jobTemplateData", required: true

    # The name of the job template.
    member name : ::String, "name"

    # The ID of the job template.
    member id : ::String, "id"

    # The ARN of the job template.
    member arn : ::String, "arn"

    # The date and time when the job template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The user who created the job template.
    member created_by : ::String, "createdBy"

    # The tags assigned to the job template.
    member tags : ::Hash(::String, ::String), "tags"

    # The KMS key ARN used to encrypt the job template.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The error message in case the decryption of job template fails.
    member decryption_error : ::String, "decryptionError"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_template_data="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", decryption_error="
      @decryption_error.inspect(io)
      io << ">"
    end
  end

  # The values of StartJobRun API requests used in job runs started using
  # the job template.
  class JobTemplateData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The execution role ARN of the job run.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The release version of Amazon EMR.
    member release_label : ::String, "releaseLabel", required: true

    # **Required.**
    member job_driver : AWS::EMRContainers::JobDriver, "jobDriver", required: true

    # The configuration settings that are used to override defaults
    # configuration.
    member configuration_overrides : AWS::EMRContainers::ParametricConfigurationOverrides, "configurationOverrides"

    # The configuration of parameters existing in the job template.
    member parameter_configuration : ::Hash(::String, AWS::EMRContainers::TemplateParameterConfiguration), "parameterConfiguration"

    # The tags assigned to jobs started using the job template.
    member job_tags : ::Hash(::String, ::String), "jobTags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", release_label="
      @release_label.inspect(io)
      io << ", job_driver="
      io << "[REDACTED]"
      io << ", configuration_overrides="
      io << "[REDACTED]"
      io << ", parameter_configuration="
      @parameter_configuration.inspect(io)
      io << ", job_tags="
      @job_tags.inspect(io)
      io << ">"
    end
  end

  # Lake Formation related configuration inputs for the security
  # configuration.
  class LakeFormationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The session tag to authorize Amazon EMR on EKS for API calls to Lake
    # Formation.
    member authorized_session_tag_value : ::String, "authorizedSessionTagValue"

    # The namespace input of the system job.
    member secure_namespace_info : AWS::EMRContainers::SecureNamespaceInfo, "secureNamespaceInfo"

    # The query engine IAM role ARN that is tied to the secure Spark job.
    # The `QueryEngine` role assumes the `JobExecutionRole` to execute all
    # the Lake Formation calls.
    member query_engine_role_arn : ::String, "queryEngineRoleArn"

    define_shape_methods
  end

  class ListJobRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the virtual cluster for which to list the job run.
    member virtual_cluster_id : ::String, "virtualClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualClusterId"}

    # The date and time before which the job runs were submitted.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdBefore", format: "date-time"}

    # The date and time after which the job runs were submitted.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdAfter", format: "date-time"}

    # The name of the job run.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # The states of the job run.
    member states : ::Array((AWS::EMRContainers::JobRunState | ::String)), "states", converter: ::JSON::ArrayConverter(AWS::EMRContainers::Converters::JobRunState), ignore_serialize: true, http: {location: :query, wire: "states", list: true}

    # The maximum number of job runs that can be listed.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of job runs to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListJobRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output lists information about the specified job runs.
    member job_runs : ::Array(AWS::EMRContainers::JobRun), "jobRuns"

    # This output displays the token for the next set of job runs.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_runs="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListJobTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The date and time after which the job templates were created.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdAfter", format: "date-time"}

    # The date and time before which the job templates were created.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdBefore", format: "date-time"}

    # The maximum number of job templates that can be listed.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of job templates to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListJobTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output lists information about the specified job templates.
    member templates : ::Array(AWS::EMRContainers::JobTemplate), "templates"

    # This output displays the token for the next set of job templates.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " templates="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListManagedEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the virtual cluster.
    member virtual_cluster_id : ::String, "virtualClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualClusterId"}

    # The date and time before which the endpoints are created.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdBefore", format: "date-time"}

    # The date and time after which the endpoints are created.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdAfter", format: "date-time"}

    # The types of the managed endpoints.
    member types : ::Array(::String), "types", ignore_serialize: true, http: {location: :query, wire: "types", list: true}

    # The states of the managed endpoints.
    member states : ::Array((AWS::EMRContainers::EndpointState | ::String)), "states", converter: ::JSON::ArrayConverter(AWS::EMRContainers::Converters::EndpointState), ignore_serialize: true, http: {location: :query, wire: "states", list: true}

    # The maximum number of managed endpoints that can be listed.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of managed endpoints to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListManagedEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The managed endpoints to be listed.
    member endpoints : ::Array(AWS::EMRContainers::Endpoint), "endpoints"

    # The token for the next set of endpoints to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoints="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSecurityConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The date and time after which the security configuration was created.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdAfter", format: "date-time"}

    # The date and time before which the security configuration was created.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdBefore", format: "date-time"}

    # The maximum number of security configurations the operation can list.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of security configurations to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSecurityConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of returned security configurations.
    member security_configurations : ::Array(AWS::EMRContainers::SecurityConfiguration), "securityConfigurations"

    # The token for the next set of security configurations to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of tagged resources.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags assigned to resources.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListVirtualClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The container provider ID of the virtual cluster.
    member container_provider_id : ::String, "containerProviderId", ignore_serialize: true, http: {location: :query, wire: "containerProviderId"}

    # The container provider type of the virtual cluster. Amazon EKS is the
    # only supported type as of now.
    member container_provider_type : (AWS::EMRContainers::ContainerProviderType | ::String), "containerProviderType", converter: AWS::EMRContainers::Converters::ContainerProviderType, ignore_serialize: true, http: {location: :query, wire: "containerProviderType"}

    # The date and time after which the virtual clusters are created.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdAfter", format: "date-time"}

    # The date and time before which the virtual clusters are created.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdBefore", format: "date-time"}

    # The states of the requested virtual clusters.
    member states : ::Array((AWS::EMRContainers::VirtualClusterState | ::String)), "states", converter: ::JSON::ArrayConverter(AWS::EMRContainers::Converters::VirtualClusterState), ignore_serialize: true, http: {location: :query, wire: "states", list: true}

    # The maximum number of virtual clusters that can be listed.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of virtual clusters to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional Boolean that specifies whether the operation should return
    # the virtual clusters that have the access entry integration enabled or
    # disabled. If not specified, the operation returns all applicable
    # virtual clusters.
    member eks_access_entry_integrated : ::Bool, "eksAccessEntryIntegrated", ignore_serialize: true, http: {location: :query, wire: "eksAccessEntryIntegrated"}

    define_shape_methods
  end

  class ListVirtualClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output lists the specified virtual clusters.
    member virtual_clusters : ::Array(AWS::EMRContainers::VirtualCluster), "virtualClusters"

    # This output displays the token for the next set of virtual clusters.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The entity that provides configuration control over managed logs.
  class ManagedLogs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Determines whether Amazon Web Services can retain logs.
    member allow_aws_to_retain_logs : (AWS::EMRContainers::AllowAWSToRetainLogs | ::String), "allowAWSToRetainLogs", converter: AWS::EMRContainers::Converters::AllowAWSToRetainLogs

    # The Amazon resource name (ARN) of the encryption key for logs.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    define_shape_methods
  end

  # Configuration setting for monitoring.
  class MonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The entity that controls configuration for managed logs.
    member managed_logs : AWS::EMRContainers::ManagedLogs, "managedLogs"

    # Monitoring configurations for the persistent application UI.
    member persistent_app_ui : (AWS::EMRContainers::PersistentAppUI | ::String), "persistentAppUI", converter: AWS::EMRContainers::Converters::PersistentAppUI

    # Monitoring configurations for CloudWatch.
    member cloud_watch_monitoring_configuration : AWS::EMRContainers::CloudWatchMonitoringConfiguration, "cloudWatchMonitoringConfiguration"

    # Amazon S3 configuration for monitoring log publishing.
    member s3_monitoring_configuration : AWS::EMRContainers::S3MonitoringConfiguration, "s3MonitoringConfiguration"

    # Enable or disable container log rotation.
    member container_log_rotation_configuration : AWS::EMRContainers::ContainerLogRotationConfiguration, "containerLogRotationConfiguration"

    define_shape_methods
  end

  # A configuration for CloudWatch monitoring. You can configure your jobs
  # to send log information to CloudWatch Logs. This data type allows job
  # template parameters to be specified within.
  class ParametricCloudWatchMonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the log group for log publishing.
    member log_group_name : ::String, "logGroupName"

    # The specified name prefix for log streams.
    member log_stream_name_prefix : ::String, "logStreamNamePrefix"

    define_shape_methods
  end

  # A configuration specification to be used to override existing
  # configurations. This data type allows job template parameters to be
  # specified within.
  class ParametricConfigurationOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configurations for the application running by the job run.
    member application_configuration : ::Array(AWS::EMRContainers::Configuration), "applicationConfiguration"

    # The configurations for monitoring.
    member monitoring_configuration : AWS::EMRContainers::ParametricMonitoringConfiguration, "monitoringConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_configuration="
      io << "[REDACTED]"
      io << ", monitoring_configuration="
      @monitoring_configuration.inspect(io)
      io << ">"
    end
  end

  # Configuration setting for monitoring. This data type allows job template
  # parameters to be specified within.
  class ParametricMonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Monitoring configurations for the persistent application UI.
    member persistent_app_ui : ::String, "persistentAppUI"

    # Monitoring configurations for CloudWatch.
    member cloud_watch_monitoring_configuration : AWS::EMRContainers::ParametricCloudWatchMonitoringConfiguration, "cloudWatchMonitoringConfiguration"

    # Amazon S3 configuration for monitoring log publishing.
    member s3_monitoring_configuration : AWS::EMRContainers::ParametricS3MonitoringConfiguration, "s3MonitoringConfiguration"

    define_shape_methods
  end

  # Amazon S3 configuration for monitoring log publishing. You can configure
  # your jobs to send log information to Amazon S3. This data type allows
  # job template parameters to be specified within.
  class ParametricS3MonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon S3 destination URI for log publishing.
    member log_uri : ::String, "logUri"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRContainers::PersistentAppUI, PersistentAppUI,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct RequestThrottledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request throttled.
  class RequestThrottledException < ServiceError
    json_error RequestThrottledExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The configuration of the retry policy that the job runs on.
  class RetryPolicyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of attempts on the job's driver.
    member max_attempts : ::Int32, "maxAttempts", required: true

    define_shape_methods
  end

  # The current status of the retry policy executed on the job.
  class RetryPolicyExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current number of attempts made on the driver of the job.
    member current_attempt_count : ::Int32, "currentAttemptCount", required: true

    define_shape_methods
  end

  # Amazon S3 configuration for monitoring log publishing. You can configure
  # your jobs to send log information to Amazon S3.
  class S3MonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon S3 destination URI for log publishing.
    member log_uri : ::String, "logUri", required: true

    # The Amazon Resource Name (ARN) of the encryption key for logs.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    define_shape_methods
  end

  # The scheduler configuration for a virtual cluster on Amazon EMR on EKS.
  # It controls how many job runs can run concurrently and how many can wait
  # in the queue. If you omit this configuration, the service applies a
  # default limit of 1,000 concurrent job runs and does not limit queue
  # depth.
  class SchedulerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of job runs that can be in the `PENDING` or
    # `SUBMITTED` state at any time for the virtual cluster. When the queue
    # is full, the service rejects `StartJobRun` requests with a
    # `ValidationException`. If you omit this field, the service applies no
    # queue-depth limit.
    member max_in_queue_job_runs : ::Int32, "maxInQueueJobRuns"

    # The maximum number of job runs that can be in the `RUNNING` state at
    # any time for the virtual cluster. As running slots free up, queued job
    # runs start automatically. If you omit this field, the service applies
    # a default limit of 1,000 concurrent job runs to the virtual cluster.
    member max_concurrent_job_runs : ::Int32, "maxConcurrentJobRuns"

    define_shape_methods
  end

  # The current job-run counts for a virtual cluster, reflecting how much of
  # the configured scheduler capacity is in use.
  class SchedulerStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of job runs currently waiting in the queue (`PENDING` or
    # `SUBMITTED`) for the virtual cluster.
    member current_in_queue_job_runs : ::Int32, "currentInQueueJobRuns", default: 0

    # The number of job runs currently in the `RUNNING` state for the
    # virtual cluster.
    member current_concurrent_job_runs : ::Int32, "currentConcurrentJobRuns", default: 0

    define_shape_methods
  end

  # Namespace inputs for the system job.
  class SecureNamespaceInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the Amazon EKS cluster where Amazon EMR on EKS jobs run.
    member cluster_id : ::String, "clusterId"

    # The namespace of the Amazon EKS cluster where the system jobs run.
    member namespace : ::String, "namespace"

    define_shape_methods
  end

  # Inputs related to the security configuration. Security configurations in
  # Amazon EMR on EKS are templates for different security setups. You can
  # use security configurations to configure the Lake Formation integration
  # setup. You can also create a security configuration to re-use a security
  # setup each time you create a virtual cluster.
  class SecurityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the security configuration.
    member id : ::String, "id"

    # The name of the security configuration.
    member name : ::String, "name"

    # The ARN (Amazon Resource Name) of the security configuration.
    member arn : ::String, "arn"

    # The date and time that the job run was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The user who created the job run.
    member created_by : ::String, "createdBy"

    # Security configuration inputs for the request.
    member security_configuration_data : AWS::EMRContainers::SecurityConfigurationData, "securityConfigurationData"

    # The tags to assign to the security configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Configurations related to the security configuration for the request.
  class SecurityConfigurationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Authorization-related configuration input for the security
    # configuration.
    member authorization_configuration : AWS::EMRContainers::AuthorizationConfiguration, "authorizationConfiguration"

    # Authentication-related configuration input for the security
    # configuration.
    member authentication_configuration : AWS::EMRContainers::AuthenticationConfiguration, "authenticationConfiguration"

    define_shape_methods
  end

  # The job driver for job type.
  class SparkSqlJobDriver
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The SQL file to be executed.
    member entry_point : ::String, "entryPoint"

    # The Spark parameters to be included in the Spark SQL command.
    member spark_sql_parameters : ::String, "sparkSqlParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entry_point="
      io << "[REDACTED]"
      io << ", spark_sql_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The information about job driver for Spark submit.
  class SparkSubmitJobDriver
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entry point of job application.
    member entry_point : ::String, "entryPoint", required: true

    # The arguments for job application.
    member entry_point_arguments : ::Array(::String), "entryPointArguments"

    # The Spark submit parameters that are used for job runs.
    member spark_submit_parameters : ::String, "sparkSubmitParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entry_point="
      io << "[REDACTED]"
      io << ", entry_point_arguments="
      io << "[REDACTED]"
      io << ", spark_submit_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartJobRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the job run.
    member name : ::String, "name"

    # **Required.**
    # The virtual cluster ID for which the job run request is submitted.
    member virtual_cluster_id : ::String, "virtualClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "virtualClusterId"}

    # **Required.**
    # The client idempotency token of the job run request.
    member client_token : ::String, "clientToken", required: true

    # The execution role ARN for the job run.
    member execution_role_arn : ::String, "executionRoleArn"

    # The Amazon EMR release version to use for the job run.
    member release_label : ::String, "releaseLabel"

    # The job driver for the job run.
    member job_driver : AWS::EMRContainers::JobDriver, "jobDriver"

    # The configuration overrides for the job run.
    member configuration_overrides : AWS::EMRContainers::ConfigurationOverrides, "configurationOverrides"

    # The tags assigned to job runs.
    member tags : ::Hash(::String, ::String), "tags"

    # The job template ID to be used to start the job run.
    member job_template_id : ::String, "jobTemplateId"

    # The values of job template parameters to start a job run.
    member job_template_parameters : ::Hash(::String, ::String), "jobTemplateParameters"

    # The retry policy configuration for the job run.
    member retry_policy_configuration : AWS::EMRContainers::RetryPolicyConfiguration, "retryPolicyConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", virtual_cluster_id="
      @virtual_cluster_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", release_label="
      @release_label.inspect(io)
      io << ", job_driver="
      io << "[REDACTED]"
      io << ", configuration_overrides="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", job_template_id="
      @job_template_id.inspect(io)
      io << ", job_template_parameters="
      @job_template_parameters.inspect(io)
      io << ", retry_policy_configuration="
      @retry_policy_configuration.inspect(io)
      io << ">"
    end
  end

  class StartJobRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output displays the started job run ID.
    member id : ::String, "id"

    # This output displays the name of the started job run.
    member name : ::String, "name"

    # This output lists the ARN of job run.
    member arn : ::String, "arn"

    # This output displays the virtual cluster ID for which the job run was
    # submitted.
    member virtual_cluster_id : ::String, "virtualClusterId"

    define_shape_methods
  end

  # Configurations related to the TLS certificate for the security
  # configuration.
  class TLSCertificateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The TLS certificate type. Acceptable values: `PEM` or `Custom`.
    member certificate_provider_type : (AWS::EMRContainers::CertificateProviderType | ::String), "certificateProviderType", converter: AWS::EMRContainers::Converters::CertificateProviderType

    # Secrets Manager ARN that contains the public TLS certificate contents,
    # used for communication between the user job and the system job.
    member public_certificate_secret_arn : ::String, "publicCertificateSecretArn"

    # Secrets Manager ARN that contains the private TLS certificate
    # contents, used for communication between the user job and the system
    # job.
    member private_certificate_secret_arn : ::String, "privateCertificateSecretArn"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of resources.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags assigned to resources.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration of a job template parameter.
  class TemplateParameterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of the job template parameter. Allowed values are:
    # ‘STRING’, ‘NUMBER’.
    member type_ : (AWS::EMRContainers::TemplateParameterDataType | ::String), "type", converter: AWS::EMRContainers::Converters::TemplateParameterDataType

    # The default value for the job template parameter.
    member default_value : ::String, "defaultValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRContainers::TemplateParameterDataType, TemplateParameterDataType,
    {Number, "NUMBER", ""},
    {String, "STRING", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of resources.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys of the resources.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the parameters for a request to update a virtual cluster on
  # Amazon EMR on EKS.
  class UpdateVirtualClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the virtual cluster to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The scheduler configuration to apply to the virtual cluster. The new
    # configuration fully replaces the existing one. If you omit
    # `maxInQueueJobRuns`, the service removes 	 the queue-depth limit. If
    # you omit `maxConcurrentJobRuns`, the service applies 	 the default
    # limit of 1,000 concurrent job runs.
    member scheduler_configuration : AWS::EMRContainers::SchedulerConfiguration, "schedulerConfiguration"

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If this token matches a
    # previous request, the service ignores the request, but does not return
    # an error.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Contains the virtual cluster returned after a successful update request.
  class UpdateVirtualClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated virtual cluster.
    member virtual_cluster : AWS::EMRContainers::VirtualCluster, "virtualCluster"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There are invalid parameters in the client request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # This entity describes a virtual cluster. A virtual cluster is a
  # Kubernetes namespace that Amazon EMR is registered with. Amazon EMR uses
  # virtual clusters to run jobs and host endpoints. Multiple virtual
  # clusters can be backed by the same physical cluster. However, each
  # virtual cluster maps to one namespace on an Amazon EKS cluster. Virtual
  # clusters do not create any active resources that contribute to your bill
  # or that require lifecycle management outside the service.
  class VirtualCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the virtual cluster.
    member id : ::String, "id"

    # The name of the virtual cluster.
    member name : ::String, "name"

    # The ARN of the virtual cluster.
    member arn : ::String, "arn"

    # The state of the virtual cluster. Virtual clusters that are created
    # asynchronously start in `SUBMITTED` and move through `BOOTSTRAPPING`
    # to `RUNNING`. Valid values:
    #
    # - `SUBMITTED` - The service accepted the request to create the virtual
    #   cluster, and creation hasn't started yet.
    # - `BOOTSTRAPPING` - The service is provisioning the virtual cluster.
    # - `RUNNING` - The virtual cluster is ready.
    # - `TERMINATING` - The virtual cluster is being deleted, or is being
    #   cleaned up after its creation failed.
    # - `TERMINATED` - The virtual cluster is deleted. This is a terminal
    #   state.
    # - `TERMINATED_WITH_ERRORS` - The virtual cluster terminated with
    #   errors. This is a terminal state. For the cause, see `stateDetails`
    #   and `failureReason`.
    # - `ARRESTED` - The virtual cluster can't be used, and action is
    #   required before it can return to service.
    member state : (AWS::EMRContainers::VirtualClusterState | ::String), "state", converter: AWS::EMRContainers::Converters::VirtualClusterState

    # The container provider of the virtual cluster.
    member container_provider : AWS::EMRContainers::ContainerProvider, "containerProvider"

    # The date and time when the virtual cluster is created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The assigned tags of the virtual cluster.
    member tags : ::Hash(::String, ::String), "tags"

    # The ID of the security configuration.
    member security_configuration_id : ::String, "securityConfigurationId"

    # Specifies whether the virtual cluster has session support enabled.
    member session_enabled : ::Bool, "sessionEnabled"

    # The scheduler configuration (concurrency and queue limits) applied to
    # the virtual cluster. The service does not return this field when no
    # scheduler limits are configured.
    member scheduler_configuration : AWS::EMRContainers::SchedulerConfiguration, "schedulerConfiguration"

    # The current in-queue and concurrent job-run counts for the virtual
    # cluster.
    member scheduler_status : AWS::EMRContainers::SchedulerStatus, "schedulerStatus"

    # The details about the current state of the virtual cluster.
    member state_details : ::String, "stateDetails"

    # The reason for the virtual cluster to be in its current state.
    member failure_reason : (AWS::EMRContainers::FailureReason | ::String), "failureReason", converter: AWS::EMRContainers::Converters::FailureReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMRContainers::VirtualClusterState, VirtualClusterState,
    {Running, "RUNNING", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
    {Arrested, "ARRESTED", ""},
    {Submitted, "SUBMITTED", ""},
    {Bootstrapping, "BOOTSTRAPPING", ""},
    {TerminatedWithErrors, "TERMINATED_WITH_ERRORS", ""},
  )
end
