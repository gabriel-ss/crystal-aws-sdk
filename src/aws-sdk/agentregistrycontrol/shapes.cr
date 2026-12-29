require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AgentRegistryControl
  # Descriptor that defines the content of an A2A (Agent-to-Agent) agent
  # card registry record. The content is validated against the A2A protocol
  # schema.
  class A2aAgentCardDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The A2A agent card content, serialized as descriptor payload data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    # The optional source configuration used to synchronize the A2A agent
    # card descriptor content.
    member source : AWS::AgentRegistryControl::DescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The caller is not authorized to perform the requested action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # A registry record descriptor for the AG-UI (Agent-User Interaction)
  # protocol.
  class AgUiDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member source : AWS::AgentRegistryControl::DescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::AgentCoreGatewayProtocolType, AgentCoreGatewayProtocolType,
    {Mcp, "MCP", ""},
  )

  # The source details for a registry record that was auto-detected from an
  # Amazon Bedrock AgentCore Gateway resource.
  class AgentCoreGatewaySourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The protocol type of the AgentCore Gateway resource that the registry
    # record was detected from, for example `MCP`.
    member protocol_type : (AWS::AgentRegistryControl::AgentCoreGatewayProtocolType | ::String), "protocolType", converter: AWS::AgentRegistryControl::Converters::AgentCoreGatewayProtocolType

    # The type of authorizer configured on the AgentCore Gateway resource
    # that the registry record was detected from.
    member authorizer_type : ::String, "authorizerType"

    member authorizer_configuration : AWS::AgentRegistryControl::AuthorizerConfiguration::Type, "authorizerConfiguration", converter: AWS::AgentRegistryControl::AuthorizerConfiguration

    # The workload identity details for the AgentCore Gateway resource.
    # Present when the gateway has a workload identity configured.
    member workload_identity_details : AWS::AgentRegistryControl::WorkloadIdentityDetails, "workloadIdentityDetails"

    # The Amazon Resource Name (ARN) of the IAM workload identity template
    # associated with the AgentCore Gateway resource. Present when the
    # gateway has a workload identity template configured. Otherwise, this
    # field is absent.
    member workload_identity_template_arn : ::String, "workloadIdentityTemplateArn"

    define_shape_methods
  end

  # The protocol configuration of an AgentCore Runtime resource that a
  # registry record was auto-detected from.
  class AgentCoreRuntimeProtocolConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The server protocol used by the AgentCore Runtime, such as `MCP`,
    # `HTTP`, `A2A`, or `AGUI`.
    member server_protocol : (AWS::AgentRegistryControl::AgentCoreRuntimeServerProtocol | ::String), "serverProtocol", converter: AWS::AgentRegistryControl::Converters::AgentCoreRuntimeServerProtocol

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::AgentCoreRuntimeServerProtocol, AgentCoreRuntimeServerProtocol,
    {Http, "HTTP", ""},
    {A2A, "A2A", ""},
    {Mcp, "MCP", ""},
    {Agui, "AGUI", ""},
  )

  # The source details for a registry record that was auto-detected from an
  # Amazon Bedrock AgentCore Runtime resource.
  class AgentCoreRuntimeSourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The protocol configuration of the AgentCore Runtime resource that the
    # registry record was detected from.
    member protocol_configuration : AWS::AgentRegistryControl::AgentCoreRuntimeProtocolConfiguration, "protocolConfiguration"

    member authorizer_configuration : AWS::AgentRegistryControl::AuthorizerConfiguration::Type, "authorizerConfiguration", converter: AWS::AgentRegistryControl::AuthorizerConfiguration

    # The workload identity details for the AgentCore Runtime resource.
    # Present when the runtime has a workload identity configured.
    member workload_identity_details : AWS::AgentRegistryControl::WorkloadIdentityDetails, "workloadIdentityDetails"

    # The Amazon Resource Name (ARN) of the IAM workload identity template
    # associated with the AgentCore Runtime resource. Present when the
    # runtime has a workload identity template configured. Otherwise, this
    # field is absent.
    member workload_identity_template_arn : ::String, "workloadIdentityTemplateArn"

    define_shape_methods
  end

  # Additional data associated with an agent skills definition descriptor:
  # the skill's SKILL.md and the source that the registry synchronizes the
  # skill from. A record synchronizes from one source at most, either
  # `skillMd.source` for SKILL.md only or `skillPackage.source` for the full
  # skill package. When the record has a skill package or a synchronized
  # source, the registry sets `skillMd.data` from the SKILL.md in that
  # package or source.
  class AgentSkillsAdditionalData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The markdown skill content associated with an agent skills definition.
    member skill_md : AWS::AgentRegistryControl::AgentSkillsMdDescriptor, "skillMd"

    # The source that the registry synchronizes the full skill package from.
    # The registry validates and stores the package, sets `skillMd.data`
    # from its SKILL.md, and returns the package in the `artifact` member of
    # `GetRegistryRecord`. You can't set both this source and
    # `skillMd.source`.
    member skill_package : AWS::AgentRegistryControl::AgentSkillsPackageDescriptor, "skillPackage"

    # The repository provider of the record's skill source. Set it to
    # `GITHUB` when `skillMd.source` or `skillPackage.source` is a GitHub
    # folder URL. The registry treats an `https://` source as a GitHub
    # source only when this member is set. Don't set it for an Amazon S3
    # source.
    member repository_provider : (AWS::AgentRegistryControl::AgentSkillsRepositoryProvider | ::String), "repositoryProvider", converter: AWS::AgentRegistryControl::Converters::AgentSkillsRepositoryProvider

    # The provider-specific settings of the record's skill source. For an
    # Amazon S3 source, `s3.bucketOwnerAccountId` specifies the account that
    # owns the source bucket.
    member source_configuration : AWS::AgentRegistryControl::AgentSkillsSourceConfiguration::Type, "sourceConfiguration", converter: AWS::AgentRegistryControl::AgentSkillsSourceConfiguration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " skill_md="
      io << "[REDACTED]"
      io << ", skill_package="
      io << "[REDACTED]"
      io << ", repository_provider="
      @repository_provider.inspect(io)
      io << ", source_configuration="
      @source_configuration.inspect(io)
      io << ">"
    end
  end

  # Descriptor that defines an agent skills registry record and its
  # associated content.
  class AgentSkillsDefinitionDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The agent skills definition content, serialized as descriptor payload
    # data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    # Additional data associated with the agent skills definition
    # descriptor.
    member additional_data : AWS::AgentRegistryControl::AgentSkillsAdditionalData, "additionalData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", additional_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Markdown-format descriptor containing an agent skills document.
  class AgentSkillsMdDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The agent skills markdown content, serialized as descriptor payload
    # data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    # The optional source of the skill's SKILL.md only. The registry
    # synchronizes the SKILL.md from this source into `data`. Specify an
    # `s3://` URL of a SKILL.md object, or a GitHub folder URL together with
    # `repositoryProvider` set to `GITHUB`. The registry rejects a new
    # `https://` URL without `repositoryProvider`, and you can't set both
    # this source and `skillPackage.source`.
    member source : AWS::AgentRegistryControl::DescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Descriptor that names the source that the registry synchronizes a full
  # skill package from. It holds only the source. The record's `artifact`
  # member returns the package that the registry reads from this source.
  class AgentSkillsPackageDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The source of the skill package. Specify an `s3://` URL of a ZIP
    # object, or a GitHub folder URL together with `repositoryProvider` set
    # to `GITHUB`. For a GitHub folder, the registry builds the package from
    # every file in the folder.
    member source : AWS::AgentRegistryControl::DescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The repository provider of a skill source. `GITHUB` covers GitHub.com,
  # GitHub Enterprise Cloud with data residency (`*.ghe.com`), and GitHub
  # Enterprise Server hosts that are reachable from the internet.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::AgentSkillsRepositoryProvider, AgentSkillsRepositoryProvider,
    {Github, "GITHUB", ""},
  )

  # The provider-specific settings of a skill source. Specify the member that
  # matches the source's provider, such as `s3` for an Amazon S3 source.
  module AgentSkillsSourceConfiguration
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::AgentRegistryControl::S3SourceConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The settings of an Amazon S3 source.
      class S3
        getter value : AWS::AgentRegistryControl::S3SourceConfiguration

        def initialize(@value : AWS::AgentRegistryControl::S3SourceConfiguration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::AgentRegistryControl::S3SourceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::S3SourceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Unknown

    define_variant_factories(
      {s3, S3, AWS::AgentRegistryControl::S3SourceConfiguration},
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
                 when "s3" then Variants::S3.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AgentSkillsSourceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgentSkillsSourceConfiguration",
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
              in Variants::S3 then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentRegistryControl::AgentSkillsSourceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentRegistryControl::AgentSkillsSourceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentRegistryControl::AgentSkillsSourceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentRegistryControl::AgentSkillsSourceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentRegistryControl::AgentSkillsSourceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration for the registry's record approval workflow. Controls
  # whether records submitted for approval require manual review before they
  # become approved and discoverable, or are auto-approved. When no
  # auto-approval rules are configured, submitted records require manual
  # review.
  class ApprovalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The rules that determine which registry records are automatically
    # approved on submission. When omitted or empty, submitted records
    # require manual review.
    member auto_approval_rules : ::Array((AWS::AgentRegistryControl::AutoApprovalRule | ::String)), "autoApprovalRules", converter: ::JSON::ArrayConverter(AWS::AgentRegistryControl::Converters::AutoApprovalRule)

    define_shape_methods
  end

  class AssociatePublisherRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the registry record to associate
    # with the publisher. The registry record must be `APPROVED`.
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the publisher to associate the
    # registry record with. The publisher must be `ACTIVE`.
    member publisher_arn : ::String, "publisherArn", required: true

    # An optional Domain Name System (DNS) label to place in front of the
    # publisher's domain in the public identifier. For example, `agents`
    # with the domain `example.com` produces the authority
    # `agents.example.com`. If you omit it, the public identifier uses the
    # publisher's domain. The label can contain letters, digits, and
    # hyphens, can't start or end with a hyphen, and can be up to 63
    # characters long.
    member subdomain : ::String, "subdomain"

    # An optional ordered list of categories to include in the public
    # identifier, after the domain. You can specify up to 8 categories. Each
    # category can be up to 64 characters long and can contain lowercase
    # letters, digits, periods (.), underscores (_), and hyphens (-).
    member categories : ::Array(::String), "categories"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same client token, the service returns the original
    # association instead of creating a new one.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The association between the registry record and the publisher, including
  # the record's public identifier. A retry with the original `clientToken`
  # returns the original association.
  class AssociatePublisherResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the associated registry record.
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The public identifier assigned to the registry record. It has the form
    # `urn:air:authority:[category/...]name[:kind]`:
    #
    # - `authority` - The publisher's domain, prefixed by the subdomain if
    #   you specified one, in lowercase.
    # - `category` - The categories that you specified, in order, each
    #   followed by `/`. Absent if you specified none.
    # - `name` - The registry record's name.
    # - `kind` - A suffix derived from the record type: `mcp` for `MCP`,
    #   `agent` for `AGENT` and `CUSTOM`, `skill` for `SKILL`, and `webbot`
    #   for `WEB_BOT`. Gateway records have no suffix.
    #
    # For example, `urn:air:example.com:finance-agent`,
    # `urn:air:agents.example.com:financial/money/finance-agent`, and
    # `urn:air:example.com:weather:mcp`.
    member public_identifier : ::String, "publicIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the publisher that the registry
    # record is associated with.
    member publisher : ::String, "publisher", required: true

    # **Required.**
    # The status of the association. A newly created association is
    # `PENDING_APPROVAL`. A retry with the original `clientToken` returns
    # the association's current status, which is one of the following:
    #
    # - `PENDING_APPROVAL` - The association is waiting for a curator to
    #   approve or reject it.
    # - `APPROVED` - A curator approved the association.
    # - `REJECTED` - A curator rejected the association.
    # - `SUSPENDED` - The association was approved but is suspended, for
    #   example because the publisher's domain could no longer be verified.
    #   `statusReason`, when present, describes why.
    member status : (AWS::AgentRegistryControl::AssociationStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::AssociationStatus, required: true

    # The reason for the association's current status. Present only when a
    # reason is available.
    member status_reason : ::String, "statusReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " record_arn="
      @record_arn.inspect(io)
      io << ", public_identifier="
      @public_identifier.inspect(io)
      io << ", publisher="
      @publisher.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A curator's decision on a publisher association: `APPROVED` or
  # `REJECTED`.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::AssociationApprovalStatus, AssociationApprovalStatus,
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
  )

  # The status of an association between a registry record and a publisher:
  #
  # - `PENDING_APPROVAL` - The association is waiting for a curator to
  #   approve or reject it.
  # - `APPROVED` - A curator approved the association.
  # - `REJECTED` - A curator rejected the association.
  # - `SUSPENDED` - The association was approved but is suspended, for
  #   example because the publisher's domain could no longer be verified.
  #   `statusReason`, when present, describes why.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::AssociationStatus, AssociationStatus,
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {Suspended, "SUSPENDED", ""},
  )

  # The authorization that a user must complete before a registry record can
  # synchronize from its source. Only `CreateRegistryRecord` and
  # `UpdateRegistryRecord` return it. `GetRegistryRecord` and
  # `ListRegistryRecords` never do.
  module AuthorizationData
    module Readers
      define_variant_readers(
        {as_oauth2, Variants::Oauth2, AWS::AgentRegistryControl::OAuth2AuthorizationData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The OAuth 2.0 authorization that a GitHub user must approve.
      class Oauth2
        getter value : AWS::AgentRegistryControl::OAuth2AuthorizationData

        def initialize(@value : AWS::AgentRegistryControl::OAuth2AuthorizationData)
        end

        include Readers
        override_variant_reader(as_oauth2, AWS::AgentRegistryControl::OAuth2AuthorizationData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::OAuth2AuthorizationData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Oauth2 | Unknown

    define_variant_factories(
      {oauth2, Oauth2, AWS::AgentRegistryControl::OAuth2AuthorizationData},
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
                 when "oauth2" then Variants::Oauth2.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AuthorizationData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AuthorizationData",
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
              in Variants::Oauth2 then "oauth2"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentRegistryControl::AuthorizationData::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentRegistryControl::AuthorizationData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentRegistryControl::AuthorizationData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentRegistryControl::AuthorizationData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentRegistryControl::AuthorizationData.to_json(__v, json) } }
        end
      end
    end
  end

  # The authorizer configuration for a registry. Exactly one member is set.
  module AuthorizerConfiguration
    module Readers
      define_variant_readers(
        {as_custom_jwt_authorizer, Variants::CustomJWTAuthorizer, AWS::AgentRegistryControl::CustomJWTAuthorizerConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for a custom JWT authorizer.
      class CustomJWTAuthorizer
        getter value : AWS::AgentRegistryControl::CustomJWTAuthorizerConfiguration

        def initialize(@value : AWS::AgentRegistryControl::CustomJWTAuthorizerConfiguration)
        end

        include Readers
        override_variant_reader(as_custom_jwt_authorizer, AWS::AgentRegistryControl::CustomJWTAuthorizerConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::CustomJWTAuthorizerConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CustomJWTAuthorizer | Unknown

    define_variant_factories(
      {custom_jwt_authorizer, CustomJWTAuthorizer, AWS::AgentRegistryControl::CustomJWTAuthorizerConfiguration},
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
                 when "customJWTAuthorizer" then Variants::CustomJWTAuthorizer.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AuthorizerConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AuthorizerConfiguration",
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
              in Variants::CustomJWTAuthorizer then "customJWTAuthorizer"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentRegistryControl::AuthorizerConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentRegistryControl::AuthorizerConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentRegistryControl::AuthorizerConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentRegistryControl::AuthorizerConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentRegistryControl::AuthorizerConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The value and match operator used to authorize a claim during JWT
  # validation.
  class AuthorizingClaimMatchValueType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expected value or values that the claim is compared against.
    member claim_match_value : AWS::AgentRegistryControl::ClaimMatchValueType::Type, "claimMatchValue", converter: AWS::AgentRegistryControl::ClaimMatchValueType, required: true

    # **Required.**
    # The operator used to compare the claim value against the expected
    # value.
    member claim_match_operator : (AWS::AgentRegistryControl::ClaimMatchOperatorType | ::String), "claimMatchOperator", converter: AWS::AgentRegistryControl::Converters::ClaimMatchOperatorType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::AutoApprovalRule, AutoApprovalRule,
    {ApproveAll, "APPROVE_ALL", ""},
  )

  # The auto-detection properties for a registry, including the requested
  # configuration and the current detection status. When auto-detection is
  # enabled and the scope preconditions are met, the registry is
  # automatically populated with discovered resources.
  class AutoDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The auto-detection settings that control how resources are discovered
    # for the registry.
    member configuration : AWS::AgentRegistryControl::AutoDetectionConfiguration, "configuration", required: true

    # **Required.**
    # The current auto-detection status. `ACTIVE` indicates that the
    # registry is actively being populated with detected resources.
    # `INACTIVE` indicates that the preconditions required at the configured
    # scope are not currently met.
    member status : (AWS::AgentRegistryControl::AutoDetectionStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::AutoDetectionStatus, required: true

    # A human-readable explanation of the current auto-detection status.
    # Typically populated when the status requires additional context.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # The customer-defined auto-detection settings for a registry.
  class AutoDetectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The registry detects resources from this source. Valid values are:
    #
    # - `ORGANIZATION` – Sources resources from the management account and
    #   all member accounts of an Amazon Web Services organization.
    # - `ACCOUNT` – Sources resources from only the Amazon Web Services
    #   account that owns the registry, and doesn't require an organization.
    member scope : (AWS::AgentRegistryControl::AutoDetectionScope | ::String), "scope", converter: AWS::AgentRegistryControl::Converters::AutoDetectionScope, required: true

    # **Required.**
    # Specifies whether auto-detection is requested for the registry.
    # Setting this to `true` is necessary but not sufficient for
    # auto-detection to become active; the preconditions of the configured
    # scope must also be met.
    member enabled : ::Bool, "enabled", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::AutoDetectionScope, AutoDetectionScope,
    {Organization, "ORGANIZATION", ""},
    {Account, "ACCOUNT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::AutoDetectionStatus, AutoDetectionStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # The category that describes a web bot's purpose. The categories follow
  # AWS WAF Bot Control bot categories. Valid values:
  #
  # - `advertising` - Bots used for advertising, such as third-party ad
  #   services that access a website programmatically.
  # - `archiver` - Bots that crawl the web and capture content to create
  #   archives.
  # - `content_fetcher` - Bots that visit a website on behalf of a user to
  #   fetch content, such as RSS feeds, or to verify content.
  # - `email_client` - Bots that check links in emails, such as those run by
  #   email providers to flag suspicious emails.
  # - `http_library` - Requests generated by the HTTP libraries of
  #   programming languages, such as API clients.
  # - `link_checker` - Bots that check for broken links.
  # - `miscellaneous` - Bots that don't match another category.
  # - `monitoring` - Bots that periodically access a website to monitor
  #   performance and uptime.
  # - `page_preview` - Bots that generate page and link previews when
  #   content is shared on messaging, social media, or collaboration tools.
  # - `scraping_framework` - Bots from web scraping frameworks that automate
  #   crawling and extracting website content.
  # - `search_engine` - Bots that crawl websites to index content for search
  #   engine results.
  # - `security` - Bots that scan web applications for vulnerabilities or
  #   perform security audits.
  # - `seo` - Bots that crawl a website to help improve its search engine
  #   rankings.
  # - `social_media` - Bots that social media platforms use to provide
  #   content summaries when users share content.
  # - `ai_training` - AI bots that collect content to train AI models.
  # - `ai_search` - AI bots that retrieve content to answer AI search
  #   queries.
  # - `ai_assistant` - AI bots that access content on behalf of a user's AI
  #   assistant or agent.
  # - `ai_content_optimization` - AI bots that analyze content to optimize
  #   it for AI-generated results.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::BotCategory, BotCategory,
    {Advertising, "advertising", ""},
    {Archiver, "archiver", ""},
    {ContentFetcher, "content_fetcher", ""},
    {EmailClient, "email_client", ""},
    {HttpLibrary, "http_library", ""},
    {LinkChecker, "link_checker", ""},
    {Miscellaneous, "miscellaneous", ""},
    {Monitoring, "monitoring", ""},
    {PagePreview, "page_preview", ""},
    {ScrapingFramework, "scraping_framework", ""},
    {SearchEngine, "search_engine", ""},
    {Security, "security", ""},
    {Seo, "seo", ""},
    {SocialMedia, "social_media", ""},
    {AiTraining, "ai_training", ""},
    {AiSearch, "ai_search", ""},
    {AiAssistant, "ai_assistant", ""},
    {AiContentOptimization, "ai_content_optimization", ""},
  )

  # The operator used to compare a claim value against the expected value
  # during JWT validation.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::ClaimMatchOperatorType, ClaimMatchOperatorType,
    {Equals, "EQUALS", ""},
    {Contains, "CONTAINS", ""},
    {ContainsAny, "CONTAINS_ANY", ""},
  )

  # The expected value used to match a claim. Exactly one member is set.
  module ClaimMatchValueType
    module Readers
      define_variant_readers(
        {as_match_value_string, Variants::MatchValueString, ::String},
        {as_match_value_string_list, Variants::MatchValueStringList, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A single string value to match the claim against.
      class MatchValueString
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_match_value_string, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of string values to match the claim against.
      class MatchValueStringList
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_match_value_string_list, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MatchValueString | Variants::MatchValueStringList | Unknown

    define_variant_factories(
      {match_value_string, MatchValueString, ::String},
      {match_value_string_list, MatchValueStringList, ::Array(::String)},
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
                 when "matchValueString"     then Variants::MatchValueString.new(pull)
                 when "matchValueStringList" then Variants::MatchValueStringList.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ClaimMatchValueType",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ClaimMatchValueType",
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
              in Variants::MatchValueString     then "matchValueString"
              in Variants::MatchValueStringList then "matchValueStringList"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentRegistryControl::ClaimMatchValueType::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentRegistryControl::ClaimMatchValueType.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentRegistryControl::ClaimMatchValueType.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentRegistryControl::ClaimMatchValueType.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentRegistryControl::ClaimMatchValueType.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreatePublisherRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain that the publisher represents.
    member value : AWS::AgentRegistryControl::Identifier::Type, "value", converter: AWS::AgentRegistryControl::Identifier, required: true

    # The tags to attach to the publisher. Each tag is a key-value pair. You
    # can attach up to 50 tags.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same client token, the service returns the existing publisher
    # instead of creating a new one.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The new publisher, in `ACTION_REQUIRED`, with the `domainChallenge` to
  # publish as a DNS TXT record. A retry with the original `clientToken`
  # returns the existing publisher.
  class CreatePublisherResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain that the publisher represents.
    member value : AWS::AgentRegistryControl::Identifier::Type, "value", converter: AWS::AgentRegistryControl::Identifier, required: true

    # **Required.**
    # The domain verification status of the publisher. A newly created
    # publisher is `ACTION_REQUIRED`. A retry with the original
    # `clientToken` returns the publisher's current status.
    member status : (AWS::AgentRegistryControl::VerificationStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::VerificationStatus, required: true

    # **Required.**
    # The date and time that the publisher was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the publisher was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the publisher.
    member publisher_arn : ::String, "publisherArn", required: true

    # The type of the publisher's identifier. `DOMAIN` is the only supported
    # value.
    member identifier_type : (AWS::AgentRegistryControl::IdentifierType | ::String), "identifierType", default: AWS::AgentRegistryControl::IdentifierType::Domain, converter: AWS::AgentRegistryControl::Converters::IdentifierType

    # The reason for the publisher's current status. Present only when a
    # reason is available.
    member status_reason : ::String, "statusReason"

    # The Domain Name System (DNS) TXT record to create to prove that you
    # control the publisher's domain. While the publisher is
    # `ACTION_REQUIRED`, create a TXT record with this `recordName` and
    # `recordValue`. After the registry finds the record, the publisher
    # becomes `ACTIVE`. You can then associate registry records with it by
    # calling `AssociatePublisher`.
    member domain_challenge : AWS::AgentRegistryControl::DomainChallenge, "domainChallenge"

    # The tags attached to the publisher.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      @value.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", publisher_arn="
      @publisher_arn.inspect(io)
      io << ", identifier_type="
      @identifier_type.inspect(io)
      io << ", status_reason="
      io << "[REDACTED]"
      io << ", domain_challenge="
      @domain_challenge.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateRegistryRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry in which to create the record (ARN or
    # ID)
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    # **Required.**
    # The name of the registry record
    member name : ::String, "name", required: true

    # The human-readable display name of the registry record
    member display_name : ::String, "displayName"

    # The description of the registry record
    member description : ::String, "description"

    # **Required.**
    # The type of the registry record, which determines the descriptor
    # format
    member record_type : (AWS::AgentRegistryControl::RecordType | ::String), "recordType", converter: AWS::AgentRegistryControl::Converters::RecordType, required: true

    # The typed descriptor content for the registry record
    member descriptors : AWS::AgentRegistryControl::Descriptors, "descriptors"

    # The skill package to store with the record, for a record of type
    # `SKILL` with an `agentSkillsDefinition` descriptor. The registry
    # validates the package after the operation returns and sets
    # `skillMd.data` from the package's SKILL.md. A request that uploads a
    # package can't also set a skill source or send new `skillMd.data`.
    member artifact : AWS::AgentRegistryControl::RegistryRecordArtifactUpload, "artifact"

    # The version of the registry record
    member record_version : ::String, "recordVersion"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. The Amazon Web Services
    # SDKs and the Amazon Web Services CLI generate one for you. If you call
    # the API directly, you must provide one. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # original record instead of creating a new one.
    member client_token : ::String, "clientToken"

    # The provenance lineage entries for the registry record. This field is
    # reserved for the Amazon Web Services Agent Registry auto-detection
    # service principal. Requests that include this field from other callers
    # are rejected.
    member provenance : ::Array(AWS::AgentRegistryControl::Provenance), "provenance"

    # The custom metadata for the record. Values are strings or JSON
    # booleans.
    member custom_metadata : ::AWS::Document, "customMetadata"

    # Tags to associate with the registry record
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_id="
      @registry_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", record_type="
      @record_type.inspect(io)
      io << ", descriptors="
      io << "[REDACTED]"
      io << ", artifact="
      io << "[REDACTED]"
      io << ", record_version="
      @record_version.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", provenance="
      @provenance.inspect(io)
      io << ", custom_metadata="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Response structure for creating a registry record
  class CreateRegistryRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the created registry record
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The status of the registry record. `CREATING` means that the
    # asynchronous workflow is in progress. `CREATE_PENDING_AUTH` means that
    # the record waits for a GitHub user to authorize access before it
    # synchronizes from its GitHub source. For the authorization link, see
    # `authorizationData`.
    member status : (AWS::AgentRegistryControl::RegistryRecordStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::RegistryRecordStatus, required: true

    # The authorization that a GitHub user must complete before the record's
    # synchronization starts. Present only in this response, and only while
    # the status is `CREATE_PENDING_AUTH`. If the status is
    # `CREATE_PENDING_AUTH` but this member is absent, call
    # `UpdateRegistryRecord` with `triggerSynchronization` to get a new
    # authorization link.
    member authorization_data : AWS::AgentRegistryControl::AuthorizationData::Type, "authorizationData", converter: AWS::AgentRegistryControl::AuthorizationData

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " record_arn="
      @record_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", authorization_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Request structure for creating a registry
  class CreateRegistryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the registry
    member name : ::String, "name", required: true

    # The description of the registry
    member description : ::String, "description"

    # The optional server-side encryption configuration for the registry.
    # When you provide this field, the specified customer-managed Amazon Web
    # Services KMS key encrypts the registry's content. Omit this field to
    # use an Amazon Web Services-owned encryption key. You cannot change the
    # encryption configuration after registry creation.
    member encryption_configuration : AWS::AgentRegistryControl::EncryptionConfiguration, "encryptionConfiguration"

    # Discovery configuration for the registry
    member discovery_configuration : AWS::AgentRegistryControl::DiscoveryConfiguration, "discoveryConfiguration"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. The Amazon Web Services
    # SDKs and the Amazon Web Services CLI generate one for you. If you call
    # the API directly, you must provide one. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # original registry instead of creating a new one.
    member client_token : ::String, "clientToken"

    # Tags to associate with the registry
    member tags : ::Hash(::String, ::String), "tags"

    # Approval configuration for registry records
    member approval_configuration : AWS::AgentRegistryControl::ApprovalConfiguration, "approvalConfiguration"

    # The optional custom metadata schema configuration for the registry.
    # When provided, registry records can carry structured metadata
    # validated against this schema.
    member custom_metadata_schema_configuration : AWS::AgentRegistryControl::CustomMetadataSchemaConfiguration, "customMetadataSchemaConfiguration"

    # The optional auto-detection configuration for the registry. When
    # provided, the registry is automatically populated with resources
    # discovered according to the configuration. Omit this field for
    # registries whose records are managed exclusively through the Agent
    # Registry Control API.
    member auto_detection_configuration : AWS::AgentRegistryControl::AutoDetectionConfiguration, "autoDetectionConfiguration"

    # The registry's record visibility configuration, as a stringified JSON
    # object. It controls which records each caller can discover. To use
    # this field, you must also have the
    # `agent-registry:PutRecordVisibilityConfiguration` permission on
    # `registry/*`.
    member record_visibility_configuration : ::String, "recordVisibilityConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", discovery_configuration="
      @discovery_configuration.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", approval_configuration="
      @approval_configuration.inspect(io)
      io << ", custom_metadata_schema_configuration="
      io << "[REDACTED]"
      io << ", auto_detection_configuration="
      @auto_detection_configuration.inspect(io)
      io << ", record_visibility_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Response structure for creating a registry
  class CreateRegistryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the created registry
    member registry_arn : ::String, "registryArn", required: true

    define_shape_methods
  end

  # The record visibility configuration in force for a registry.
  class CurrentRecordVisibilityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration document, as a stringified JSON object.
    member document : ::String, "document", required: true

    # **Required.**
    # The revision of the configuration. Pass it as `revision` in a `put` or
    # `delete` to apply the change only if the configuration hasn't changed
    # since you read it.
    member revision : ::String, "revision", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document="
      io << "[REDACTED]"
      io << ", revision="
      @revision.inspect(io)
      io << ">"
    end
  end

  # A validation rule applied to a single claim of an inbound JWT.
  class CustomClaimValidationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the claim in the inbound token to validate.
    member inbound_token_claim_name : ::String, "inboundTokenClaimName", required: true

    # **Required.**
    # The value type of the claim in the inbound token, either a string or
    # an array of strings.
    member inbound_token_claim_value_type : (AWS::AgentRegistryControl::InboundTokenClaimValueType | ::String), "inboundTokenClaimValueType", converter: AWS::AgentRegistryControl::Converters::InboundTokenClaimValueType, required: true

    # **Required.**
    # The value and match operator used to authorize the claim.
    member authorizing_claim_match_value : AWS::AgentRegistryControl::AuthorizingClaimMatchValueType, "authorizingClaimMatchValue", required: true

    define_shape_methods
  end

  # Custom descriptor for user-defined content
  class CustomDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The custom descriptor content, serialized as descriptor payload data.
    member data : ::String, "data"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for a custom JWT authorizer that validates inbound bearer
  # tokens against an OpenID Connect identity provider.
  class CustomJWTAuthorizerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The OpenID Connect discovery or OAuth 2.0 authorization server
    # metadata URL used to retrieve the identity provider's metadata and
    # signing keys.
    member discovery_url : ::String, "discoveryUrl", required: true

    # The audience values accepted during JWT validation. A token is
    # rejected if none of its audience claims match.
    member allowed_audience : ::Array(::String), "allowedAudience"

    # The client identifiers accepted during JWT validation. A token is
    # rejected if it was not issued to one of these clients.
    member allowed_clients : ::Array(::String), "allowedClients"

    # The scopes accepted during JWT validation. A token is rejected if it
    # does not carry one of these scopes.
    member allowed_scopes : ::Array(::String), "allowedScopes"

    # Additional custom claim validations applied to the inbound JWT.
    member custom_claims : ::Array(AWS::AgentRegistryControl::CustomClaimValidationType), "customClaims"

    # The private endpoint used to reach the identity provider's discovery
    # URL over a private network path.
    member private_endpoint : AWS::AgentRegistryControl::PrivateEndpoint::Type, "privateEndpoint", converter: AWS::AgentRegistryControl::PrivateEndpoint

    # Per-domain private endpoint overrides that route specific identity
    # provider domains through distinct private endpoints.
    member private_endpoint_overrides : ::Array(AWS::AgentRegistryControl::PrivateEndpointOverride), "privateEndpointOverrides"

    define_shape_methods
  end

  # Indicates whether a registry record's custom metadata conforms to the
  # registry's current schema. `COMPLIANT` means all required fields are
  # present and all values match their declared types. `NON_COMPLIANT` means
  # the metadata does not satisfy the current schema, for example because
  # the schema was updated after the record was last modified.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::CustomMetadataSchemaComplianceStatus, CustomMetadataSchemaComplianceStatus,
    {Compliant, "COMPLIANT", ""},
    {NonCompliant, "NON_COMPLIANT", ""},
  )

  # The custom metadata fields that records in the registry can carry.
  # `defaultSchema` defines the common attributes for every record type, and
  # `recordTypeSchemaOverrides` adds fields for individual record types.
  class CustomMetadataSchemaConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A JSON Schema with the common attributes: fields that records of every
    # record type can carry.
    member default_schema : ::String, "defaultSchema"

    # The fields for individual record types. Records of a record type can
    # carry the common attributes defined in `defaultSchema` plus that
    # record type's fields.
    member record_type_schema_overrides : ::Array(AWS::AgentRegistryControl::RecordTypeSchemaOverride), "recordTypeSchemaOverrides"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " default_schema="
      io << "[REDACTED]"
      io << ", record_type_schema_overrides="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeletePublisherRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the publisher to delete.
    member publisher_arn : ::String, "publisherArn", ignore_serialize: true, required: true, http: {location: :label, wire: "publisherArn"}

    define_shape_methods
  end

  class DeleteRegistryRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry containing the record (ARN or ID)
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    # **Required.**
    # The identifier of the registry record to delete (ARN or ID)
    member record_id : ::String, "recordId", ignore_serialize: true, required: true, http: {location: :label, wire: "recordId"}

    define_shape_methods
  end

  # Response structure for deleting a registry record
  class DeleteRegistryRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Request structure for deleting a registry
  class DeleteRegistryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry to delete (ARN or ID)
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    define_shape_methods
  end

  # Response structure for deleting a registry
  class DeleteRegistryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Current status of the registry, set to DELETING when deletion is
    # initiated
    member status : (AWS::AgentRegistryControl::RegistryStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::RegistryStatus, required: true

    define_shape_methods
  end

  struct DependencyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A service that the request depends on returned an error or was
  # unavailable. Retry the request.
  class DependencyException < ServiceError
    json_error DependencyExceptionPayload, message: message, message_key: "message"
  end

  # The source configuration that defines where descriptor content is
  # retrieved from.
  class DescriptorSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # URL-based descriptor source, populated when descriptor content is
    # synchronized from a URL.
    member from_url : AWS::AgentRegistryControl::DescriptorSourceFromUrl, "fromUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " from_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # URL-based descriptor source configuration, with credential provider
  # configurations for authenticated URL retrieval.
  class DescriptorSourceFromUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL from which the descriptor content is retrieved. For an agent
    # skill source, specify an `s3://` URL of an object in a bucket in the
    # same Amazon Web Services Region as the registry. For a GitHub skill
    # source, specify a GitHub folder URL in the form
    # `https://host/owner/repo/tree/branch-or-tag/path`. Other descriptor
    # sources use `https://` URLs.
    member url : ::String, "url", required: true

    # The credential providers used to authenticate when fetching descriptor
    # content from the source URL.
    member credential_provider_configurations : ::Array(AWS::AgentRegistryControl::RegistryRecordCredentialProviderConfiguration), "credentialProviderConfigurations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " url="
      @url.inspect(io)
      io << ", credential_provider_configurations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The typed set of descriptors for a registry record. Exactly one
  # descriptor field is populated based on the record type.
  class Descriptors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The MCP server descriptor, populated when the record type is MCP.
    member mcp_server : AWS::AgentRegistryControl::McpServerDescriptor, "mcpServer"

    # The A2A agent card descriptor, populated when the record type is
    # AGENT.
    member a2a_agent_card : AWS::AgentRegistryControl::A2aAgentCardDescriptor, "a2aAgentCard"

    # The agent skills definition descriptor, populated when the record type
    # is SKILL.
    member agent_skills_definition : AWS::AgentRegistryControl::AgentSkillsDefinitionDescriptor, "agentSkillsDefinition"

    # The custom descriptor, populated when the record type is CUSTOM.
    member custom : AWS::AgentRegistryControl::CustomDescriptor, "custom"

    # The HTTP descriptor, populated for records detected from an HTTP
    # protocol source.
    member http : AWS::AgentRegistryControl::HttpDescriptor, "http"

    # The AG-UI descriptor, populated for records detected from an AG-UI
    # protocol source.
    member agui : AWS::AgentRegistryControl::AgUiDescriptor, "agui"

    # The signature agent card descriptor, populated when the record type is
    # WEB_BOT.
    member signature_agent_card : AWS::AgentRegistryControl::SignatureAgentCardDescriptor, "signatureAgentCard"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mcp_server="
      io << "[REDACTED]"
      io << ", a2a_agent_card="
      io << "[REDACTED]"
      io << ", agent_skills_definition="
      io << "[REDACTED]"
      io << ", custom="
      io << "[REDACTED]"
      io << ", http="
      io << "[REDACTED]"
      io << ", agui="
      io << "[REDACTED]"
      io << ", signature_agent_card="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The source details for a registry record that was auto-detected from an
  # Amazon Web Services DevOps Agent agent space.
  class DevOpsAgentAgentSpaceSourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The timestamp when you created the agent space in Amazon Web Services
    # DevOps Agent. This differs from the creation time of the registry
    # record.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when you last updated the agent space in Amazon Web
    # Services DevOps Agent. This differs from the last update time of the
    # registry record.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class DisassociatePublisherRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the registry record to disassociate
    # from its publisher.
    member record_arn : ::String, "recordArn", ignore_serialize: true, required: true, http: {location: :label, wire: "recordArn"}

    define_shape_methods
  end

  # Discovery configuration for the registry. Controls how consumers are
  # authorized to search the registry and invoke its MCP endpoint.
  class DiscoveryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The authorizer configuration for the registry. Required when
    # authorizerType is CUSTOM_JWT.
    member authorizer_configuration : AWS::AgentRegistryControl::AuthorizerConfiguration::Type, "authorizerConfiguration", converter: AWS::AgentRegistryControl::AuthorizerConfiguration

    # The type of authorizer that controls how consumers access the
    # registry's search and MCP invoke operations.
    member authorizer_type : (AWS::AgentRegistryControl::RegistryAuthorizerType | ::String), "authorizerType", converter: AWS::AgentRegistryControl::Converters::RegistryAuthorizerType

    define_shape_methods
  end

  # The Domain Name System (DNS) TXT record that you create to prove that
  # you control a publisher's domain.
  class DomainChallenge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DNS TXT record to create, such as
    # `_acme-challenge.example.com`.
    member record_name : ::String, "recordName", required: true

    # **Required.**
    # The value to publish in the DNS TXT record. A new value is issued each
    # time verification restarts, and earlier values no longer verify the
    # domain.
    member record_value : ::String, "recordValue", required: true

    define_shape_methods
  end

  # The source details for a registry record that was auto-detected from an
  # Amazon Elastic Kubernetes Service (Amazon EKS) Deployment.
  class EksDeploymentSourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Elastic Kubernetes
    # Service (Amazon EKS) cluster that runs the Deployment.
    member cluster_arn : ::String, "clusterArn", required: true

    # **Required.**
    # The Kubernetes namespace of the Deployment.
    member namespace : ::String, "namespace", required: true

    # **Required.**
    # The name of the Kubernetes Deployment.
    member deployment_name : ::String, "deploymentName", required: true

    # **Required.**
    # The value of the `agent-registry.amazonaws.com/workload-type` label on
    # the Deployment. The registry record type is derived from this value.
    member workload_type : ::String, "workloadType", required: true

    # The Kubernetes service account that the Deployment's pods run as.
    # Absent when the pod template does not set one, in which case the pods
    # run as the namespace's default service account.
    member service_account_name : ::String, "serviceAccountName"

    # The Amazon Resource Name (ARN) of the IAM workload identity template
    # of the Amazon EKS Pod Identity association for the Deployment's
    # service account. Absent when the service account has no association,
    # the association has no template, or its workload identity is disabled.
    member workload_identity_template_arn : ::String, "workloadIdentityTemplateArn"

    define_shape_methods
  end

  # The server-side encryption configuration for a registry. Specifies a
  # customer-managed Amazon Web Services KMS key used to encrypt the
  # registry's content.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the customer-managed Amazon Web
    # Services KMS key used to encrypt the registry's content. The key must
    # be a symmetric encryption key in the same Amazon Web Services account
    # and Region as the registry.
    member kms_key_arn : ::String, "kmsKeyArn", required: true

    define_shape_methods
  end

  # The IP address type used by a private endpoint.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::EndpointIpAddressType, EndpointIpAddressType,
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
  )

  class GetPublisherRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the publisher to get.
    member publisher_arn : ::String, "publisherArn", ignore_serialize: true, required: true, http: {location: :label, wire: "publisherArn"}

    define_shape_methods
  end

  class GetRegistryRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry containing the record (ARN or ID)
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    # **Required.**
    # The identifier of the registry record to retrieve (ARN or ID)
    member record_id : ::String, "recordId", ignore_serialize: true, required: true, http: {location: :label, wire: "recordId"}

    define_shape_methods
  end

  # Response structure for retrieving a registry record
  class GetRegistryRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the parent registry that owns the
    # record.
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the registry record.
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The unique identifier of the registry record.
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The name of the registry record. Names are unique within a registry.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the registry record, such as MCP, AGENT, SKILL, or CUSTOM.
    member record_type : (AWS::AgentRegistryControl::RecordType | ::String), "recordType", converter: AWS::AgentRegistryControl::Converters::RecordType, required: true

    # **Required.**
    # The lifecycle status of the registry record.
    member status : (AWS::AgentRegistryControl::RegistryRecordStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::RegistryRecordStatus, required: true

    # **Required.**
    # The timestamp when the registry record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the registry record was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The human-readable display name of the registry record.
    member display_name : ::String, "displayName"

    # A description of the registry record.
    member description : ::String, "description"

    # The typed descriptors that define the content of the registry record.
    # For a skill record with a skill package or a synchronized source,
    # `skillMd.data` contains the SKILL.md that the registry took from the
    # package or the source.
    member descriptors : AWS::AgentRegistryControl::Descriptors, "descriptors"

    # The version identifier of the registry record.
    member record_version : ::String, "recordVersion"

    # The reason for the current status. Typically populated when the status
    # indicates a failure state.
    member status_reason : ::String, "statusReason"

    # The provenance lineage entries for the registry record. Populated for
    # records created by auto-detection; each entry identifies the upstream
    # source that the record was detected from.
    member provenance : ::Array(AWS::AgentRegistryControl::Provenance), "provenance"

    # Specifies whether the registry record was created by auto-detection.
    # `true` indicates the record was automatically created by the service
    # based on the registry's auto-detection configuration; `false`
    # indicates the record was created through a control-plane API call.
    member created_by_auto_detection : ::Bool, "createdByAutoDetection"

    # The ID of the Amazon Web Services account that created the registry
    # record.
    member created_by : ::String, "createdBy"

    # The custom metadata attached to this registry record. Values are
    # strings (maximum 128 characters) or booleans.
    member custom_metadata : ::AWS::Document, "customMetadata"

    # Indicates whether this record's custom metadata conforms to the
    # registry's current schema. This status is computed at read time
    # against the latest schema.
    member custom_metadata_schema_compliance_status : (AWS::AgentRegistryControl::CustomMetadataSchemaComplianceStatus | ::String), "customMetadataSchemaComplianceStatus", converter: AWS::AgentRegistryControl::Converters::CustomMetadataSchemaComplianceStatus

    # The quarantine status of the workload that the record describes.
    # Absent when the workload is not quarantined.
    member quarantine_status : (AWS::AgentRegistryControl::QuarantineStatus | ::String), "quarantineStatus", converter: AWS::AgentRegistryControl::Converters::QuarantineStatus

    # The Amazon Web Services account ID that quarantined the workload.
    member quarantined_by : ::String, "quarantinedBy"

    # The timestamp when the workload was quarantined.
    member quarantined_at : ::Time, "quarantinedAt", converter: AWS::JSON::DateTimeStringConverter

    # The reason that the account in `quarantinedBy` gave for the
    # quarantine.
    member quarantine_reason : ::String, "quarantineReason"

    # The association between the registry record and a publisher. Present
    # only when the registry record is associated with a publisher.
    member publisher_association : AWS::AgentRegistryControl::RegistryRecordPublisherAssociation, "publisherAssociation"

    # The skill package of the record's latest revision, including a
    # revision in `DRAFT` or `PENDING_APPROVAL` status, as a download URL
    # and a SHA-256 checksum. While an update of the record is in progress
    # or after it fails, this is the last package that passed validation,
    # unless the update switches between an uploaded package and a
    # synchronized one: then it is absent until the update succeeds. Absent
    # while the record is being created or after its creation fails, and
    # when the record has no package, for example when its content is inline
    # or it synchronizes only SKILL.md.
    member artifact : AWS::AgentRegistryControl::RegistryRecordArtifactDownload, "artifact"

    # The source that the registry last synchronized the record's skill
    # content from, including when the registry read the source and which
    # version it read. Absent until the first successful synchronization,
    # and after an update replaces the synchronized content, for example
    # with an uploaded package. A failed synchronization leaves this member
    # unchanged. After you change the source, this member shows the previous
    # source until the registry successfully synchronizes from the new
    # source.
    member synchronized_source : AWS::AgentRegistryControl::RegistryRecordSynchronizedSource::Type, "synchronizedSource", converter: AWS::AgentRegistryControl::RegistryRecordSynchronizedSource

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_arn="
      @registry_arn.inspect(io)
      io << ", record_arn="
      @record_arn.inspect(io)
      io << ", record_id="
      @record_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", record_type="
      @record_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", descriptors="
      io << "[REDACTED]"
      io << ", record_version="
      @record_version.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", provenance="
      @provenance.inspect(io)
      io << ", created_by_auto_detection="
      @created_by_auto_detection.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", custom_metadata="
      io << "[REDACTED]"
      io << ", custom_metadata_schema_compliance_status="
      @custom_metadata_schema_compliance_status.inspect(io)
      io << ", quarantine_status="
      @quarantine_status.inspect(io)
      io << ", quarantined_by="
      @quarantined_by.inspect(io)
      io << ", quarantined_at="
      @quarantined_at.inspect(io)
      io << ", quarantine_reason="
      io << "[REDACTED]"
      io << ", publisher_association="
      io << "[REDACTED]"
      io << ", artifact="
      io << "[REDACTED]"
      io << ", synchronized_source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Request structure for getting a registry
  class GetRegistryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry to retrieve (ARN or ID)
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    define_shape_methods
  end

  # Response structure for getting a registry
  class GetRegistryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the registry
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the registry
    member registry_id : ::String, "registryId", required: true

    # **Required.**
    # The ARN of the registry
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # Current status of the registry
    member status : (AWS::AgentRegistryControl::RegistryStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::RegistryStatus, required: true

    # **Required.**
    # The timestamp when the registry was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the registry was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the registry
    member description : ::String, "description"

    # Discovery configuration for the registry
    member discovery_configuration : AWS::AgentRegistryControl::DiscoveryConfiguration, "discoveryConfiguration"

    # The server-side encryption configuration for the registry. Appears
    # only when a customer-managed Amazon Web Services KMS key encrypts the
    # registry.
    member encryption_configuration : AWS::AgentRegistryControl::EncryptionConfiguration, "encryptionConfiguration"

    # Approval configuration for registry records
    member approval_configuration : AWS::AgentRegistryControl::ApprovalConfiguration, "approvalConfiguration"

    # The custom metadata schema configuration for this registry, if one has
    # been defined.
    member custom_metadata_schema_configuration : AWS::AgentRegistryControl::CustomMetadataSchemaConfiguration, "customMetadataSchemaConfiguration"

    # The reason for the current status. Typically populated when the status
    # indicates a failure state.
    member status_reason : ::String, "statusReason"

    # The registry's auto-detection properties, including the requested
    # configuration and the current detection status. Present only when
    # auto-detection was configured for the registry.
    member auto_detection : AWS::AgentRegistryControl::AutoDetection, "autoDetection"

    # The registry's record visibility configuration and any pending change.
    # Only the registry owner's account receives this member. Absent when
    # the registry has no configuration and no pending change.
    member record_visibility_configuration_state : AWS::AgentRegistryControl::RecordVisibilityConfigurationState, "recordVisibilityConfigurationState"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", registry_id="
      @registry_id.inspect(io)
      io << ", registry_arn="
      @registry_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", discovery_configuration="
      @discovery_configuration.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", approval_configuration="
      @approval_configuration.inspect(io)
      io << ", custom_metadata_schema_configuration="
      io << "[REDACTED]"
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", auto_detection="
      @auto_detection.inspect(io)
      io << ", record_visibility_configuration_state="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A GitHub source that a skill record's content was synchronized from, and
  # the commit that the registry read.
  class GitHubSynchronizedSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source URL that the registry read.
    member url : ::String, "url", required: true

    # **Required.**
    # The timestamp when the registry read the source.
    member synchronized_at : ::Time, "synchronizedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The commit that the source's branch or tag pointed to when the
    # registry read it.
    member commit_id : ::String, "commitId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " url="
      io << "[REDACTED]"
      io << ", synchronized_at="
      @synchronized_at.inspect(io)
      io << ", commit_id="
      @commit_id.inspect(io)
      io << ">"
    end
  end

  # A registry record descriptor for the HTTP protocol. This descriptor is
  # source-only: its content is synchronized from the configured source URL
  # rather than supplied inline.
  class HttpDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member source : AWS::AgentRegistryControl::DescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Identifies a publisher by one of the supported identifier types. A domain
  # name is the only supported type.
  module Identifier
    module Readers
      define_variant_readers(
        {as_domain, Variants::Domain, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The fully qualified domain name of the publisher, such as
      # `example.com`. The name must have at least two labels and can be up to
      # 253 characters long. Domain names aren't case sensitive.
      class Domain
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_domain, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Domain | Unknown

    define_variant_factories(
      {domain, Domain, ::String},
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
                 when "domain" then Variants::Domain.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Identifier",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Identifier",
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
              in Variants::Domain then "domain"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentRegistryControl::Identifier::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentRegistryControl::Identifier.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentRegistryControl::Identifier.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentRegistryControl::Identifier.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentRegistryControl::Identifier.to_json(__v, json) } }
        end
      end
    end
  end

  # The type of a publisher's identifier. `DOMAIN` is the only supported
  # value.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::IdentifierType, IdentifierType,
    {Domain, "DOMAIN", ""},
  )

  # The value type of a claim in an inbound JWT.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::InboundTokenClaimValueType, InboundTokenClaimValueType,
    {String, "STRING", ""},
    {StringArray, "STRING_ARRAY", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed due to an unexpected internal error; the caller may
  # retry.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListPublisherAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of a publisher. If you specify it, only
    # the associations for this publisher are returned.
    member publisher_arn : ::String, "publisherArn", ignore_serialize: true, http: {location: :query, wire: "publisherArn"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. Use the value returned in the
    # previous response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPublisherAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The publisher associations on this page of results.
    member items : ::Array(AWS::AgentRegistryControl::PublisherAssociation), "items", required: true

    # The token to use to get the next page of results. Absent when there
    # are no more results.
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

  class ListPublishersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. Use the value returned in the
    # previous response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPublishersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summaries of the publishers on this page of results.
    member items : ::Array(AWS::AgentRegistryControl::PublisherSummary), "items", required: true

    # The token to use to get the next page of results. Absent when there
    # are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for listing registries
  class ListRegistriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of results to return
    member max_results : ::Int32, "maxResults"

    # Token for pagination
    member next_token : ::String, "nextToken"

    # Filters to apply to the registry list
    member filters : ::Array(AWS::AgentRegistryControl::RegistryFilter), "filters"

    define_shape_methods
  end

  # Response structure for listing registries
  class ListRegistriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of registry summaries
    member registries : ::Array(AWS::AgentRegistryControl::RegistrySummary), "registries", required: true

    # Token for next page of results
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListRegistryRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry to list records from (ARN or ID)
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    # Maximum number of records to return
    member max_results : ::Int32, "maxResults"

    # Token for pagination
    member next_token : ::String, "nextToken"

    # Filters to apply to the registry record list
    member filters : ::Array(AWS::AgentRegistryControl::RegistryRecordFilter), "filters"

    define_shape_methods
  end

  # Response structure for listing registry records
  class ListRegistryRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of registry record summaries
    member registry_records : ::Array(AWS::AgentRegistryControl::RegistryRecordSummary), "registryRecords", required: true

    # Token for next page of results
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_records="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to list tags for.
    # Supported resources include registries and registry records.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags currently associated with the resource, as a map of tag keys
    # to tag values.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A service-managed private endpoint provisioned within a customer VPC.
  class ManagedVpcResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the VPC in which the private endpoint is
    # provisioned.
    member vpc_identifier : ::String, "vpcIdentifier", required: true

    # **Required.**
    # The identifiers of the subnets in which the private endpoint network
    # interfaces are placed.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The IP address type used by the private endpoint, either IPV4 or IPV6.
    member endpoint_ip_address_type : (AWS::AgentRegistryControl::EndpointIpAddressType | ::String), "endpointIpAddressType", converter: AWS::AgentRegistryControl::Converters::EndpointIpAddressType, required: true

    # The identifiers of the security groups associated with the private
    # endpoint network interfaces.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The tags applied to the service-managed VPC resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The routing domain used to resolve traffic through the private
    # endpoint.
    member routing_domain : ::String, "routingDomain"

    define_shape_methods
  end

  # Additional data for an MCP server descriptor
  class McpServerAdditionalData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The MCP tools descriptor that defines the tools exposed by the MCP
    # server.
    member tools : AWS::AgentRegistryControl::McpToolsDescriptor, "tools"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tools="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Descriptor that defines the content of an MCP (Model Context Protocol)
  # server registry record, including the server definition and its tool
  # definitions. The content is validated against the MCP protocol schema.
  class McpServerDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The MCP server descriptor content, serialized as descriptor payload
    # data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    # Additional data associated with the MCP server descriptor, such as
    # tool definitions.
    member additional_data : AWS::AgentRegistryControl::McpServerAdditionalData, "additionalData"

    # The optional source configuration used to synchronize the MCP server
    # descriptor content.
    member source : AWS::AgentRegistryControl::DescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", additional_data="
      io << "[REDACTED]"
      io << ", source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # MCP tools descriptor containing tool definitions
  class McpToolsDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The MCP tools descriptor content, serialized as descriptor payload
    # data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ">"
    end
  end

  # An OAuth 2.0 authorization that waits for a user's approval. The user
  # opens `authorizationUrl` and approves access on GitHub. Amazon Bedrock
  # AgentCore Identity then redirects the browser to the source's
  # `returnUrl`. There, your application completes the authorization by
  # calling the AgentCore Identity `CompleteResourceTokenAuth` operation
  # with `userId`. If the source has no `returnUrl`, the user returns to the
  # Amazon Web Services Agent Registry console, which completes the
  # authorization. After the authorization completes, the registry
  # synchronizes the record without another request. If the user doesn't
  # approve access before `expiresAt`, the record moves to `CREATE_FAILED`
  # or `UPDATE_FAILED`. To start again, call `UpdateRegistryRecord` with
  # `triggerSynchronization`.
  class OAuth2AuthorizationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL that the user opens to approve access. The link is valid for
    # up to 10 minutes. Treat it as sensitive and give it only to the user
    # who approves access.
    member authorization_url : ::String, "authorizationUrl", required: true

    # The AgentCore Identity user ID that the authorization is for. Store it
    # with your signed-in user and pass it as `userIdentifier.userId` when
    # your application calls `CompleteResourceTokenAuth`.
    member user_id : ::String, "userId"

    # The identifier of this authorization attempt.
    member authorization_attempt_id : ::String, "authorizationAttemptId"

    # The timestamp when the authorization link expires, 10 minutes after
    # the authorization started. A request that joins an authorization in
    # progress gets less time, and the link might stop working shortly
    # before this time.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authorization_url="
      io << "[REDACTED]"
      io << ", user_id="
      io << "[REDACTED]"
      io << ", authorization_attempt_id="
      @authorization_attempt_id.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  # A record visibility configuration change that hasn't taken effect yet.
  class PendingRecordVisibilityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of change.
    member change : (AWS::AgentRegistryControl::RecordVisibilityConfigurationChange | ::String), "change", converter: AWS::AgentRegistryControl::Converters::RecordVisibilityConfigurationChange, required: true

    # The configuration document to apply, as a stringified JSON object.
    # Present only for a `PUT` change.
    member document : ::String, "document"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " change="
      @change.inspect(io)
      io << ", document="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A private network endpoint used to reach a resource over a private path.
  # Exactly one member is set.
  module PrivateEndpoint
    module Readers
      define_variant_readers(
        {as_self_managed_lattice_resource, Variants::SelfManagedLatticeResource, AWS::AgentRegistryControl::SelfManagedLatticeResource::Type},
        {as_managed_vpc_resource, Variants::ManagedVpcResource, AWS::AgentRegistryControl::ManagedVpcResource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A private endpoint backed by a self-managed VPC Lattice resource
      # configuration.
      class SelfManagedLatticeResource
        getter value : AWS::AgentRegistryControl::SelfManagedLatticeResource::Type

        def initialize(@value : AWS::AgentRegistryControl::SelfManagedLatticeResource::Type)
        end

        include Readers
        override_variant_reader(as_self_managed_lattice_resource, AWS::AgentRegistryControl::SelfManagedLatticeResource::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::SelfManagedLatticeResource.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::AgentRegistryControl::SelfManagedLatticeResource.to_json(value, json)
        end
      end

      # A private endpoint backed by a service-managed VPC resource.
      class ManagedVpcResource
        getter value : AWS::AgentRegistryControl::ManagedVpcResource

        def initialize(@value : AWS::AgentRegistryControl::ManagedVpcResource)
        end

        include Readers
        override_variant_reader(as_managed_vpc_resource, AWS::AgentRegistryControl::ManagedVpcResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::ManagedVpcResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SelfManagedLatticeResource | Variants::ManagedVpcResource | Unknown

    define_variant_factories(
      {self_managed_lattice_resource, SelfManagedLatticeResource, AWS::AgentRegistryControl::SelfManagedLatticeResource::Type},
      {managed_vpc_resource, ManagedVpcResource, AWS::AgentRegistryControl::ManagedVpcResource},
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
                 when "selfManagedLatticeResource" then Variants::SelfManagedLatticeResource.new(pull)
                 when "managedVpcResource"         then Variants::ManagedVpcResource.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrivateEndpoint",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrivateEndpoint",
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
              in Variants::SelfManagedLatticeResource then "selfManagedLatticeResource"
              in Variants::ManagedVpcResource         then "managedVpcResource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentRegistryControl::PrivateEndpoint::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentRegistryControl::PrivateEndpoint.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentRegistryControl::PrivateEndpoint.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentRegistryControl::PrivateEndpoint.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentRegistryControl::PrivateEndpoint.to_json(__v, json) } }
        end
      end
    end
  end

  # A mapping of a domain to the private endpoint used to reach it.
  class PrivateEndpointOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name to which this private endpoint override applies.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The private endpoint used to reach the specified domain.
    member private_endpoint : AWS::AgentRegistryControl::PrivateEndpoint::Type, "privateEndpoint", converter: AWS::AgentRegistryControl::PrivateEndpoint, required: true

    define_shape_methods
  end

  # A provenance entry that describes the lineage of a registry record.
  # Records that were auto-detected by Amazon Web Services Agent Registry
  # carry a provenance entry that links the record back to its upstream
  # source.
  class Provenance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The relationship between the registry record and its upstream source.
    # `DETECTED_FROM` indicates that the record was auto-detected from the
    # source resource.
    member relation : (AWS::AgentRegistryControl::ProvenanceRelation | ::String), "relation", converter: AWS::AgentRegistryControl::Converters::ProvenanceRelation, required: true

    # **Required.**
    # The identifier of the upstream source that the registry record was
    # detected from.
    member source_id : ::String, "sourceId", required: true

    # The type of the upstream source that the registry record was detected
    # from.
    member source_type : (AWS::AgentRegistryControl::SourceType | ::String), "sourceType", converter: AWS::AgentRegistryControl::Converters::SourceType

    # Additional details about the upstream source that the registry record
    # was detected from, such as the AgentCore Gateway or Runtime
    # configuration. The populated member corresponds to the source type.
    member source_details : AWS::AgentRegistryControl::SourceDetails::Type, "sourceDetails", converter: AWS::AgentRegistryControl::SourceDetails

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::ProvenanceRelation, ProvenanceRelation,
    {DetectedFrom, "DETECTED_FROM", ""},
  )

  # A condensed provenance entry surfaced in list results. Contains the
  # source identity of a lineage entry without the source details returned
  # by `GetRegistryRecord`.
  class ProvenanceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The relationship between the registry record and its upstream source.
    # `DETECTED_FROM` indicates that the record was auto-detected from the
    # source resource.
    member relation : (AWS::AgentRegistryControl::ProvenanceRelation | ::String), "relation", converter: AWS::AgentRegistryControl::Converters::ProvenanceRelation, required: true

    # **Required.**
    # The identifier of the upstream source that the registry record was
    # detected from.
    member source_id : ::String, "sourceId", required: true

    # The type of the upstream source that the registry record was detected
    # from.
    member source_type : (AWS::AgentRegistryControl::SourceType | ::String), "sourceType", converter: AWS::AgentRegistryControl::Converters::SourceType

    define_shape_methods
  end

  # A publisher, including its verification status and the DNS challenge for
  # its domain.
  class Publisher
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain that the publisher represents.
    member value : AWS::AgentRegistryControl::Identifier::Type, "value", converter: AWS::AgentRegistryControl::Identifier, required: true

    # **Required.**
    # The domain verification status of the publisher:
    #
    # - `ACTION_REQUIRED` - The registry is waiting to find the DNS TXT
    #   record described by `domainChallenge`.
    # - `ACTIVE` - The domain is verified. You can associate registry
    #   records with the publisher.
    # - `SUSPENDED` - The domain was verified, but a later check found the
    #   TXT record missing or changed. The publisher returns to `ACTIVE`
    #   when the record is found again, and becomes `FAILED` if the record
    #   stays missing. If you can't restore the record, call
    #   `ValidatePublisher` to restart verification with a new challenge.
    # - `FAILED` - Verification didn't succeed, for example because the TXT
    #   record wasn't found in time or another account verified the domain
    #   first. Call `ValidatePublisher` to try again.
    # - `DELETING` - A delete is in progress. You can't associate registry
    #   records with the publisher.
    member status : (AWS::AgentRegistryControl::VerificationStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::VerificationStatus, required: true

    # **Required.**
    # The date and time that the publisher was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the publisher was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the publisher.
    member publisher_arn : ::String, "publisherArn", required: true

    # The type of the publisher's identifier. `DOMAIN` is the only supported
    # value.
    member identifier_type : (AWS::AgentRegistryControl::IdentifierType | ::String), "identifierType", default: AWS::AgentRegistryControl::IdentifierType::Domain, converter: AWS::AgentRegistryControl::Converters::IdentifierType

    # The reason for the publisher's current status, such as why
    # verification failed. Present only when a reason is available.
    member status_reason : ::String, "statusReason"

    # The DNS TXT record to create to verify that you control the
    # publisher's domain.
    member domain_challenge : AWS::AgentRegistryControl::DomainChallenge, "domainChallenge"

    # The tags attached to the publisher.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      @value.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", publisher_arn="
      @publisher_arn.inspect(io)
      io << ", identifier_type="
      @identifier_type.inspect(io)
      io << ", status_reason="
      io << "[REDACTED]"
      io << ", domain_challenge="
      @domain_challenge.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # An association between a registry record and a publisher, including the
  # public identifier assigned to the registry record.
  class PublisherAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the associated registry record.
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The public identifier assigned to the registry record. It has the form
    # `urn:air:authority:[category/...]name[:kind]`:
    #
    # - `authority` - The publisher's domain, prefixed by the subdomain if
    #   you specified one, in lowercase.
    # - `category` - The categories that you specified, in order, each
    #   followed by `/`. Absent if you specified none.
    # - `name` - The registry record's name.
    # - `kind` - A suffix derived from the record type: `mcp` for `MCP`,
    #   `agent` for `AGENT` and `CUSTOM`, `skill` for `SKILL`, and `webbot`
    #   for `WEB_BOT`. Gateway records have no suffix.
    #
    # For example, `urn:air:example.com:finance-agent`,
    # `urn:air:agents.example.com:financial/money/finance-agent`, and
    # `urn:air:example.com:weather:mcp`.
    member public_identifier : ::String, "publicIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the publisher that the registry
    # record is associated with.
    member publisher : ::String, "publisher", required: true

    # **Required.**
    # The status of the association is one of the following:
    #
    # - `PENDING_APPROVAL` - The association is waiting for a curator to
    #   approve or reject it.
    # - `APPROVED` - A curator approved the association.
    # - `REJECTED` - A curator rejected the association.
    # - `SUSPENDED` - The association was approved but is suspended, for
    #   example because the publisher's domain could no longer be verified.
    #   `statusReason`, when present, describes why.
    member status : (AWS::AgentRegistryControl::AssociationStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::AssociationStatus, required: true

    # The reason for the association's current status, such as why it is
    # suspended. Present only when a reason is available.
    member status_reason : ::String, "statusReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " record_arn="
      @record_arn.inspect(io)
      io << ", public_identifier="
      @public_identifier.inspect(io)
      io << ", publisher="
      @publisher.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary information about a publisher.
  class PublisherSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain that the publisher represents.
    member value : AWS::AgentRegistryControl::Identifier::Type, "value", converter: AWS::AgentRegistryControl::Identifier, required: true

    # **Required.**
    # The domain verification status of the publisher. Only an `ACTIVE`
    # publisher accepts new registry record associations. The status is one
    # of the following:
    #
    # - `ACTION_REQUIRED` - The registry is waiting to find the Domain Name
    #   System (DNS) TXT record described by the publisher's
    #   `domainChallenge`, which `GetPublisher` returns.
    # - `ACTIVE` - The domain is verified. You can associate registry
    #   records with the publisher.
    # - `SUSPENDED` - The domain was verified, but a later check found the
    #   TXT record missing or changed. The publisher returns to `ACTIVE`
    #   when the record is found again, and becomes `FAILED` if the record
    #   stays missing. If you can't restore the record, call
    #   `ValidatePublisher` to restart verification with a new challenge.
    # - `FAILED` - Verification didn't succeed, for example because the TXT
    #   record wasn't found in time or another account verified the domain
    #   first. Call `ValidatePublisher` to try again.
    # - `DELETING` - A delete is in progress. You can't associate registry
    #   records with the publisher.
    member status : (AWS::AgentRegistryControl::VerificationStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::VerificationStatus, required: true

    # **Required.**
    # The date and time that the publisher was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the publisher.
    member publisher_arn : ::String, "publisherArn", required: true

    # The type of the publisher's identifier. `DOMAIN` is the only supported
    # value.
    member identifier_type : (AWS::AgentRegistryControl::IdentifierType | ::String), "identifierType", default: AWS::AgentRegistryControl::IdentifierType::Domain, converter: AWS::AgentRegistryControl::Converters::IdentifierType

    # The number of registry records associated with the publisher, in any
    # association status. Absent when the count isn't available.
    member association_count : ::Int32, "associationCount"

    # The number of the publisher's associations that are
    # `PENDING_APPROVAL`. Absent when the count isn't available.
    member pending_association_approval_count : ::Int32, "pendingAssociationApprovalCount"

    define_shape_methods
  end

  class QuarantineRegisteredWorkloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry. You can specify:
    #
    # - The registry ARN.
    # - The registry ID.
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    # **Required.**
    # The identifier of the registry record. You can specify:
    #
    # - The registry record ARN.
    # - The registry record ID.
    member record_id : ::String, "recordId", ignore_serialize: true, required: true, http: {location: :label, wire: "recordId"}

    # **Required.**
    # The reason for quarantining the workload.
    member reason : ::String, "reason", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_id="
      @registry_id.inspect(io)
      io << ", record_id="
      @record_id.inspect(io)
      io << ", reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class QuarantineRegisteredWorkloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the registry.
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # The ARN of the registry record.
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The ID of the registry record.
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The quarantine status of the record. Because the operation is
    # asynchronous, this is `QUARANTINING`.
    member quarantine_status : (AWS::AgentRegistryControl::QuarantineStatus | ::String), "quarantineStatus", converter: AWS::AgentRegistryControl::Converters::QuarantineStatus, required: true

    # **Required.**
    # The reason you provided for the quarantine.
    member reason : ::String, "reason", required: true

    # **Required.**
    # The timestamp when you requested the quarantine.
    member quarantine_requested_at : ::Time, "quarantineRequestedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_arn="
      @registry_arn.inspect(io)
      io << ", record_arn="
      @record_arn.inspect(io)
      io << ", record_id="
      @record_id.inspect(io)
      io << ", quarantine_status="
      @quarantine_status.inspect(io)
      io << ", reason="
      io << "[REDACTED]"
      io << ", quarantine_requested_at="
      @quarantine_requested_at.inspect(io)
      io << ">"
    end
  end

  # The quarantine status of the workload that a registry record describes.
  # Valid values are:
  #
  # - `QUARANTINING`: The quarantine is in progress. Call
  #   `GetRegistryRecord` until the status is `QUARANTINED`.
  # - `QUARANTINED`: The service denies invocations of the workload and has
  #   stopped its active sessions.
  # - `UNQUARANTINING`: The service is lifting the quarantine. When it
  #   finishes, the record no longer has a quarantine status.
  #
  # A record without a quarantine status is not quarantined.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::QuarantineStatus, QuarantineStatus,
    {Quarantining, "QUARANTINING", ""},
    {Quarantined, "QUARANTINED", ""},
    {Unquarantining, "UNQUARANTINING", ""},
  )

  # The source details for a registry record that was auto-detected from an
  # Amazon Quick agent.
  class QuickAgentSourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The timestamp when you created the agent in Amazon Quick. This differs
    # from the creation time of the registry record.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when you last updated the agent in Amazon Quick. This
    # differs from the last update time of the registry record.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Record type enum for registry record classification
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::RecordType, RecordType,
    {Mcp, "MCP", ""},
    {Agent, "AGENT", ""},
    {Custom, "CUSTOM", ""},
    {Skill, "SKILL", ""},
    {Gateway, "GATEWAY", ""},
    {WebBot, "WEB_BOT", ""},
  )

  # The custom metadata fields for one record type, in addition to the
  # common attributes defined in `defaultSchema`.
  class RecordTypeSchemaOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The record type these fields apply to.
    member record_type : (AWS::AgentRegistryControl::RecordType | ::String), "recordType", converter: AWS::AgentRegistryControl::Converters::RecordType, required: true

    # **Required.**
    # A JSON Schema with the fields for this record type.
    member schema : ::String, "schema", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " record_type="
      @record_type.inspect(io)
      io << ", schema="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The type of a pending record visibility configuration change. It can be
  # one of the following values:
  #
  # - `PUT` – Adds a configuration or replaces the whole existing
  #   configuration.
  # - `DELETE` – Removes the configuration.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::RecordVisibilityConfigurationChange, RecordVisibilityConfigurationChange,
    {Put, "PUT", ""},
    {Delete, "DELETE", ""},
  )

  # Removes a registry's record visibility configuration.
  class RecordVisibilityConfigurationDelete
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `recordVisibilityConfigurationState.current.revision` value from
    # your last read of the registry. If it doesn't match the configuration
    # in force, the request fails with a `ConflictException`. `NO_CONFIG` on
    # a delete fails with a `ValidationException`. Omit the revision to
    # remove the configuration unconditionally.
    member revision : ::String, "revision"

    define_shape_methods
  end

  # Adds a record visibility configuration or replaces the whole existing
  # configuration.
  class RecordVisibilityConfigurationPut
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration document, as a stringified JSON object.
    member document : ::String, "document", required: true

    # The `recordVisibilityConfigurationState.current.revision` value from
    # your last read of the registry, or `NO_CONFIG` to put the
    # configuration only if the registry has none. If the precondition isn't
    # met, the request fails with a `ConflictException`. Omit the revision
    # to put the configuration unconditionally.
    member revision : ::String, "revision"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document="
      io << "[REDACTED]"
      io << ", revision="
      @revision.inspect(io)
      io << ">"
    end
  end

  # A registry's record visibility configuration: the configuration in force
  # and any change that hasn't taken effect yet.
  class RecordVisibilityConfigurationState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration in force. Absent when the registry has no
    # configuration.
    member current : AWS::AgentRegistryControl::CurrentRecordVisibilityConfiguration, "current"

    # The change that hasn't taken effect yet. While the registry is
    # `UPDATE_FAILED` with this change pending, an `UpdateRegistry` request
    # without `recordVisibilityConfiguration` fails with a
    # `ConflictException`.
    member pending : AWS::AgentRegistryControl::PendingRecordVisibilityConfiguration, "pending"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " current="
      io << "[REDACTED]"
      io << ", pending="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A change to a registry's record visibility configuration. Specify exactly
  # one of the following members:
  #
  # - `put` – Adds a configuration or replaces the whole existing
  #   configuration.
  # - `delete` – Removes the configuration.
  module RecordVisibilityConfigurationUpdate
    module Readers
      define_variant_readers(
        {as_put, Variants::Put, AWS::AgentRegistryControl::RecordVisibilityConfigurationPut},
        {as_delete, Variants::Delete, AWS::AgentRegistryControl::RecordVisibilityConfigurationDelete},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Adds a record visibility configuration or replaces the whole existing
      # configuration.
      class Put
        getter value : AWS::AgentRegistryControl::RecordVisibilityConfigurationPut

        def initialize(@value : AWS::AgentRegistryControl::RecordVisibilityConfigurationPut)
        end

        include Readers
        override_variant_reader(as_put, AWS::AgentRegistryControl::RecordVisibilityConfigurationPut)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::RecordVisibilityConfigurationPut.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Removes the record visibility configuration.
      class Delete
        getter value : AWS::AgentRegistryControl::RecordVisibilityConfigurationDelete

        def initialize(@value : AWS::AgentRegistryControl::RecordVisibilityConfigurationDelete)
        end

        include Readers
        override_variant_reader(as_delete, AWS::AgentRegistryControl::RecordVisibilityConfigurationDelete)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::RecordVisibilityConfigurationDelete.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Put | Variants::Delete | Unknown

    define_variant_factories(
      {put, Put, AWS::AgentRegistryControl::RecordVisibilityConfigurationPut},
      {delete, Delete, AWS::AgentRegistryControl::RecordVisibilityConfigurationDelete},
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
                 when "put"    then Variants::Put.new(pull)
                 when "delete" then Variants::Delete.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RecordVisibilityConfigurationUpdate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RecordVisibilityConfigurationUpdate",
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
              in Variants::Put    then "put"
              in Variants::Delete then "delete"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentRegistryControl::RecordVisibilityConfigurationUpdate::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentRegistryControl::RecordVisibilityConfigurationUpdate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentRegistryControl::RecordVisibilityConfigurationUpdate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentRegistryControl::RecordVisibilityConfigurationUpdate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentRegistryControl::RecordVisibilityConfigurationUpdate.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::RegistryAuthorizerType, RegistryAuthorizerType,
    {CustomJwt, "CUSTOM_JWT", ""},
    {AwsIam, "AWS_IAM", ""},
  )

  # A single filter applied to a ListRegistries request.
  class RegistryFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute to filter on
    member name : (AWS::AgentRegistryControl::RegistryFilterName | ::String), "name", converter: AWS::AgentRegistryControl::Converters::RegistryFilterName, required: true

    # **Required.**
    # The values to match for the attribute
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::RegistryFilterName, RegistryFilterName,
    {Status, "status", ""},
    {DiscoveryConfigurationAuthorizerType, "discoveryConfiguration.authorizerType", ""},
  )

  # The skill package of a registry record, as a short-lived download URL
  # and the package's SHA-256 checksum. Responses never include the package
  # bytes.
  class RegistryRecordArtifactDownload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SHA-256 checksum of the package, as 64 lowercase hexadecimal
    # characters. The download response carries no signature that you can
    # check, so compare the checksum of the file that you download with this
    # value before you use the package.
    member sha256 : ::String, "sha256"

    # A presigned Amazon S3 URL that downloads the package. The URL is valid
    # for up to 5 minutes, and the response doesn't include its expiry time.
    # To get a new URL, call the operation again. Anyone who has the URL can
    # download the package until it expires, so don't log, store, or share
    # it.
    member download_url : ::String, "downloadUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sha256="
      @sha256.inspect(io)
      io << ", download_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A skill package to upload with a registry record: a ZIP archive of a
  # skill that follows the Agent Skills specification. The registry
  # validates the package asynchronously, stores it, and sets `skillMd.data`
  # from the package's SKILL.md.
  class RegistryRecordArtifactUpload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ZIP archive of the skill package, up to 5 MiB (5,242,880 bytes).
    # In a JSON request, the content is base64-encoded. The Amazon Web
    # Services SDKs encode it for you.
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter, required: true

    # The optional SHA-256 checksum of the ZIP archive, as 64 lowercase
    # hexadecimal characters, computed over the archive's bytes rather than
    # its base64 text. If it doesn't match the content, the request fails
    # with a `ValidationException`.
    member sha256 : ::String, "sha256"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", sha256="
      @sha256.inspect(io)
      io << ">"
    end
  end

  # A credential provider configuration that specifies how to authenticate
  # when fetching descriptor content from a registry record's source URL.
  class RegistryRecordCredentialProviderConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of credential provider.
    member credential_provider_type : (AWS::AgentRegistryControl::RegistryRecordCredentialProviderType | ::String), "credentialProviderType", converter: AWS::AgentRegistryControl::Converters::RegistryRecordCredentialProviderType, required: true

    # **Required.**
    # The credential provider details corresponding to the specified
    # credential provider type.
    member credential_provider : AWS::AgentRegistryControl::RegistryRecordCredentialProviderUnion::Type, "credentialProvider", converter: AWS::AgentRegistryControl::RegistryRecordCredentialProviderUnion, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credential_provider_type="
      @credential_provider_type.inspect(io)
      io << ", credential_provider="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::RegistryRecordCredentialProviderType, RegistryRecordCredentialProviderType,
    {Oauth, "OAUTH", ""},
    {Iam, "IAM", ""},
  )

  # The credential provider details for a registry record. Exactly one member
  # is populated, matching the configured credential provider type.
  module RegistryRecordCredentialProviderUnion
    module Readers
      define_variant_readers(
        {as_oauth_credential_provider, Variants::OauthCredentialProvider, AWS::AgentRegistryControl::RegistryRecordOAuthCredentialProvider},
        {as_iam_credential_provider, Variants::IamCredentialProvider, AWS::AgentRegistryControl::RegistryRecordIamCredentialProvider},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The OAuth 2.0 credential provider details.
      class OauthCredentialProvider
        getter value : AWS::AgentRegistryControl::RegistryRecordOAuthCredentialProvider

        def initialize(@value : AWS::AgentRegistryControl::RegistryRecordOAuthCredentialProvider)
        end

        include Readers
        override_variant_reader(as_oauth_credential_provider, AWS::AgentRegistryControl::RegistryRecordOAuthCredentialProvider)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::RegistryRecordOAuthCredentialProvider.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The IAM role credential provider details.
      class IamCredentialProvider
        getter value : AWS::AgentRegistryControl::RegistryRecordIamCredentialProvider

        def initialize(@value : AWS::AgentRegistryControl::RegistryRecordIamCredentialProvider)
        end

        include Readers
        override_variant_reader(as_iam_credential_provider, AWS::AgentRegistryControl::RegistryRecordIamCredentialProvider)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::RegistryRecordIamCredentialProvider.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OauthCredentialProvider | Variants::IamCredentialProvider | Unknown

    define_variant_factories(
      {oauth_credential_provider, OauthCredentialProvider, AWS::AgentRegistryControl::RegistryRecordOAuthCredentialProvider},
      {iam_credential_provider, IamCredentialProvider, AWS::AgentRegistryControl::RegistryRecordIamCredentialProvider},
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
                 when "oauthCredentialProvider" then Variants::OauthCredentialProvider.new(pull)
                 when "iamCredentialProvider"   then Variants::IamCredentialProvider.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RegistryRecordCredentialProviderUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RegistryRecordCredentialProviderUnion",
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
              in Variants::OauthCredentialProvider then "oauthCredentialProvider"
              in Variants::IamCredentialProvider   then "iamCredentialProvider"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentRegistryControl::RegistryRecordCredentialProviderUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentRegistryControl::RegistryRecordCredentialProviderUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentRegistryControl::RegistryRecordCredentialProviderUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentRegistryControl::RegistryRecordCredentialProviderUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentRegistryControl::RegistryRecordCredentialProviderUnion.to_json(__v, json) } }
        end
      end
    end
  end

  # A single filter applied to a ListRegistryRecords request.
  class RegistryRecordFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute to filter on
    member name : (AWS::AgentRegistryControl::RegistryRecordFilterName | ::String), "name", converter: AWS::AgentRegistryControl::Converters::RegistryRecordFilterName, required: true

    # **Required.**
    # The values to match for the attribute
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::RegistryRecordFilterName, RegistryRecordFilterName,
    {Name, "name", ""},
    {Status, "status", ""},
    {RecordType, "recordType", ""},
  )

  # The configuration for an IAM role credential provider that signs
  # requests to a registry record's source with Amazon Web Services
  # Signature Version 4 (SigV4). For an Amazon S3 skill source (an `s3://`
  # URL), Amazon Web Services Agent Registry assumes the role to read the
  # object. The role must be in your Amazon Web Services account.
  class RegistryRecordIamCredentialProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the IAM role to assume for request
    # signing.
    member role_arn : ::String, "roleArn"

    # The service name to use for request signing, such as execute-api. For
    # an Amazon S3 skill source, omit it or set it to `s3`.
    member service : ::String, "service"

    # The Amazon Web Services Region to use for request signing. If not
    # specified, the Region is derived from the source URL hostname, falling
    # back to the Region of the registry. For an Amazon S3 skill source,
    # omit it or set it to the Region of the registry.
    member region : ::String, "region"

    define_shape_methods
  end

  # The configuration for an OAuth 2.0 credential provider that
  # authenticates requests to a registry record's source.
  class RegistryRecordOAuthCredentialProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the OAuth 2.0 credential provider
    # resource in Amazon Bedrock AgentCore Identity.
    member provider_arn : ::String, "providerArn", required: true

    # The OAuth 2.0 grant type used to obtain access tokens. A GitHub skill
    # source requires `AUTHORIZATION_CODE`. Other sources, such as MCP
    # server and A2A agent card sources, use `CLIENT_CREDENTIALS`. A GitHub
    # source takes exactly one OAuth credential provider, in the registry's
    # Amazon Web Services account and Region. Only an IAM role or IAM user
    # in the account that owns the registry can set, synchronize, or
    # reauthorize it, and the caller needs
    # `bedrock-agentcore:GetWorkloadAccessTokenForUserId` and
    # `bedrock-agentcore:GetResourceOauth2Token` on the registry's workload
    # identity, `registry-` followed by the registry ID.
    member grant_type : (AWS::AgentRegistryControl::RegistryRecordOAuthGrantType | ::String), "grantType", converter: AWS::AgentRegistryControl::Converters::RegistryRecordOAuthGrantType

    # The OAuth 2.0 scopes to request when obtaining access tokens.
    member scopes : ::Array(::String), "scopes"

    # Additional parameters to include in the OAuth 2.0 token request.
    member custom_parameters : ::Hash(::String, ::String), "customParameters"

    # The URL that the user's browser returns to after the user approves
    # access on GitHub, for the `AUTHORIZATION_CODE` grant. There, your
    # application completes the authorization by calling the Amazon Bedrock
    # AgentCore Identity `CompleteResourceTokenAuth` operation with the
    # `userId` from `authorizationData`. If you omit it, the user returns to
    # the Amazon Web Services Agent Registry console, which completes the
    # authorization when the user is signed in as the IAM principal that
    # made the request. A request that joins an authorization already in
    # progress uses the return URL of the request that started it.
    member return_url : ::String, "returnUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " provider_arn="
      @provider_arn.inspect(io)
      io << ", grant_type="
      @grant_type.inspect(io)
      io << ", scopes="
      @scopes.inspect(io)
      io << ", custom_parameters="
      io << "[REDACTED]"
      io << ", return_url="
      @return_url.inspect(io)
      io << ">"
    end
  end

  # The OAuth 2.0 grant type that a credential provider uses to obtain
  # access tokens. `CLIENT_CREDENTIALS` obtains tokens for the client
  # application itself and is the grant for sources such as MCP server and
  # A2A agent card sources. `AUTHORIZATION_CODE` obtains tokens with a
  # user's approval and is required for GitHub skill sources. A GitHub user
  # approves access once. Later requests from the same IAM principal for the
  # same registry, host, credential provider, scopes, and custom parameters
  # reuse that approval.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::RegistryRecordOAuthGrantType, RegistryRecordOAuthGrantType,
    {ClientCredentials, "CLIENT_CREDENTIALS", ""},
    {AuthorizationCode, "AUTHORIZATION_CODE", ""},
  )

  # The association between a registry record and a publisher.
  class RegistryRecordPublisherAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The public identifier assigned to the registry record. It has the form
    # `urn:air:authority:[category/...]name[:kind]`:
    #
    # - `authority` - The publisher's domain, prefixed by the subdomain if
    #   you specified one, in lowercase.
    # - `category` - The categories that you specified, in order, each
    #   followed by `/`. Absent if you specified none.
    # - `name` - The registry record's name.
    # - `kind` - A suffix derived from the record type: `mcp` for `MCP`,
    #   `agent` for `AGENT` and `CUSTOM`, `skill` for `SKILL`, and `webbot`
    #   for `WEB_BOT`. Gateway records have no suffix.
    #
    # For example, `urn:air:example.com:finance-agent`,
    # `urn:air:agents.example.com:financial/money/finance-agent`, and
    # `urn:air:example.com:weather:mcp`.
    member public_identifier : ::String, "publicIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the publisher that the registry
    # record is associated with.
    member publisher_arn : ::String, "publisherArn", required: true

    # **Required.**
    # The status of the association.
    member status : (AWS::AgentRegistryControl::AssociationStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::AssociationStatus, required: true

    # The reason for the association's current status, such as why it is
    # suspended. Present only when a reason is available.
    member status_reason : ::String, "statusReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " public_identifier="
      @public_identifier.inspect(io)
      io << ", publisher_arn="
      @publisher_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The lifecycle status of a registry record. A record is `DRAFT` before it
  # is submitted, `PENDING_APPROVAL` while it awaits curator review, and
  # `APPROVED` after it is approved and discoverable. Rejecting a newer
  # revision keeps the last approved revision discoverable. A `DEPRECATED`
  # record isn't discoverable. `CREATING`, `UPDATING`, `CREATE_FAILED`, and
  # `UPDATE_FAILED` reflect an asynchronous change that is in progress or
  # has failed. `CREATE_PENDING_AUTH` and `UPDATE_PENDING_AUTH` mean that
  # the record waits for a GitHub user to authorize access before it
  # synchronizes from its GitHub source.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::RegistryRecordStatus, RegistryRecordStatus,
    {Draft, "DRAFT", ""},
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {Deprecated, "DEPRECATED", ""},
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {CreatePendingAuth, "CREATE_PENDING_AUTH", ""},
    {UpdatePendingAuth, "UPDATE_PENDING_AUTH", ""},
  )

  # A summary of a registry record returned by list operations. Contains
  # identifying and lifecycle fields but omits descriptor content.
  class RegistryRecordSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the parent registry that owns the
    # record.
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the registry record.
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The unique identifier of the registry record.
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The name of the registry record. Names are unique within a registry.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the registry record, such as MCP, AGENT, SKILL, or CUSTOM.
    member record_type : (AWS::AgentRegistryControl::RecordType | ::String), "recordType", converter: AWS::AgentRegistryControl::Converters::RecordType, required: true

    # **Required.**
    # The version identifier of the registry record.
    member record_version : ::String, "recordVersion", required: true

    # **Required.**
    # The lifecycle status of the registry record.
    member status : (AWS::AgentRegistryControl::RegistryRecordStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::RegistryRecordStatus, required: true

    # **Required.**
    # The timestamp when the registry record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the registry record was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The human-readable display name of the registry record.
    member display_name : ::String, "displayName"

    # A description of the registry record.
    member description : ::String, "description"

    # Specifies whether the registry record was created by auto-detection.
    # `true` indicates the record was automatically created by the service
    # based on the registry's auto-detection configuration; `false`
    # indicates the record was created through a control-plane API call.
    member created_by_auto_detection : ::Bool, "createdByAutoDetection"

    # The ID of the Amazon Web Services account that created the registry
    # record.
    member created_by : ::String, "createdBy"

    # The condensed provenance lineage for the registry record. Each entry
    # contains the source relation, source identifier, and source type of an
    # auto-detection lineage entry. Populated for records created by
    # auto-detection.
    member provenance_summary_list : ::Array(AWS::AgentRegistryControl::ProvenanceSummary), "provenanceSummaryList"

    # The association between the registry record and a publisher. Present
    # only when the registry record is associated with a publisher.
    member publisher_association : AWS::AgentRegistryControl::RegistryRecordPublisherAssociation, "publisherAssociation"

    # Indicates whether this record's custom metadata conforms to the
    # registry's current schema.
    member custom_metadata_schema_compliance_status : (AWS::AgentRegistryControl::CustomMetadataSchemaComplianceStatus | ::String), "customMetadataSchemaComplianceStatus", converter: AWS::AgentRegistryControl::Converters::CustomMetadataSchemaComplianceStatus

    # The quarantine status of the workload that the record describes.
    # Absent when the workload is not quarantined.
    member quarantine_status : (AWS::AgentRegistryControl::QuarantineStatus | ::String), "quarantineStatus", converter: AWS::AgentRegistryControl::Converters::QuarantineStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_arn="
      @registry_arn.inspect(io)
      io << ", record_arn="
      @record_arn.inspect(io)
      io << ", record_id="
      @record_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", record_type="
      @record_type.inspect(io)
      io << ", record_version="
      @record_version.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_by_auto_detection="
      @created_by_auto_detection.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", provenance_summary_list="
      @provenance_summary_list.inspect(io)
      io << ", publisher_association="
      io << "[REDACTED]"
      io << ", custom_metadata_schema_compliance_status="
      @custom_metadata_schema_compliance_status.inspect(io)
      io << ", quarantine_status="
      @quarantine_status.inspect(io)
      io << ">"
    end
  end

  # The source that a skill record's content was last synchronized from.
  # Exactly one member is set, for the source's provider.
  module RegistryRecordSynchronizedSource
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::AgentRegistryControl::S3SynchronizedSource},
        {as_git_hub, Variants::GitHub, AWS::AgentRegistryControl::GitHubSynchronizedSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon S3 source that the registry read.
      class S3
        getter value : AWS::AgentRegistryControl::S3SynchronizedSource

        def initialize(@value : AWS::AgentRegistryControl::S3SynchronizedSource)
        end

        include Readers
        override_variant_reader(as_s3, AWS::AgentRegistryControl::S3SynchronizedSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::S3SynchronizedSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The GitHub source that the registry read.
      class GitHub
        getter value : AWS::AgentRegistryControl::GitHubSynchronizedSource

        def initialize(@value : AWS::AgentRegistryControl::GitHubSynchronizedSource)
        end

        include Readers
        override_variant_reader(as_git_hub, AWS::AgentRegistryControl::GitHubSynchronizedSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::GitHubSynchronizedSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Variants::GitHub | Unknown

    define_variant_factories(
      {s3, S3, AWS::AgentRegistryControl::S3SynchronizedSource},
      {git_hub, GitHub, AWS::AgentRegistryControl::GitHubSynchronizedSource},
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
                 when "s3"     then Variants::S3.new(pull)
                 when "gitHub" then Variants::GitHub.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RegistryRecordSynchronizedSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RegistryRecordSynchronizedSource",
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
              in Variants::S3     then "s3"
              in Variants::GitHub then "gitHub"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentRegistryControl::RegistryRecordSynchronizedSource::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentRegistryControl::RegistryRecordSynchronizedSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentRegistryControl::RegistryRecordSynchronizedSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentRegistryControl::RegistryRecordSynchronizedSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentRegistryControl::RegistryRecordSynchronizedSource.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::RegistryStatus, RegistryStatus,
    {Creating, "CREATING", ""},
    {Ready, "READY", ""},
    {Updating, "UPDATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Registry summary for list operations
  class RegistrySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Registry name
    member name : ::String, "name", required: true

    # **Required.**
    # Unique registry identifier
    member registry_id : ::String, "registryId", required: true

    # **Required.**
    # Registry Amazon Resource Name
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # Current status of the registry
    member status : (AWS::AgentRegistryControl::RegistryStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::RegistryStatus, required: true

    # **Required.**
    # The timestamp when the registry was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the registry was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Registry description
    member description : ::String, "description"

    # Discovery configuration for the registry
    member discovery_configuration : AWS::AgentRegistryControl::DiscoveryConfiguration, "discoveryConfiguration"

    # The reason for the current status. Typically populated when the status
    # indicates a failure state.
    member status_reason : ::String, "statusReason"

    # The registry's auto-detection properties, including the requested
    # configuration and the current detection status. Present only when
    # auto-detection was configured for the registry.
    member auto_detection : AWS::AgentRegistryControl::AutoDetection, "autoDetection"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", registry_id="
      @registry_id.inspect(io)
      io << ", registry_arn="
      @registry_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", discovery_configuration="
      @discovery_configuration.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", auto_detection="
      @auto_detection.inspect(io)
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The settings of a source that the registry reads from Amazon S3.
  class S3SourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the Amazon Web Services account that owns the source bucket.
    # The registry checks that the bucket belongs to this account each time
    # it reads the source. If you omit it for a source that uses an IAM
    # role, the registry expects the bucket to be in the role's account. If
    # you omit it for a source that has no credential provider, which the
    # registry reads as a public object, the request fails with a
    # `ValidationException`.
    member bucket_owner_account_id : ::String, "bucketOwnerAccountId"

    define_shape_methods
  end

  # An Amazon S3 source that a skill record's content was synchronized from,
  # and the object version that the registry read. At most one of
  # `versionId` and `eTag` is set.
  class S3SynchronizedSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source URL that the registry read.
    member url : ::String, "url", required: true

    # **Required.**
    # The timestamp when the registry read the source.
    member synchronized_at : ::Time, "synchronizedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The version ID of the object that the registry read. Absent when the
    # bucket isn't versioned.
    member version_id : ::String, "versionId"

    # The entity tag (ETag) of the object that the registry read, without
    # quotes, when the object has no version ID. Not recorded for a SKILL.md
    # source on a registry that is encrypted with a customer managed key.
    member e_tag : ::String, "eTag"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " url="
      io << "[REDACTED]"
      io << ", synchronized_at="
      @synchronized_at.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", e_tag="
      @e_tag.inspect(io)
      io << ">"
    end
  end

  # A self-managed private endpoint backed by a VPC Lattice resource
  # configuration. Exactly one member is set.
  module SelfManagedLatticeResource
    module Readers
      define_variant_readers(
        {as_resource_configuration_identifier, Variants::ResourceConfigurationIdentifier, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The identifier of the VPC Lattice resource configuration, specified as
      # a resource configuration ID or ARN.
      class ResourceConfigurationIdentifier
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_resource_configuration_identifier, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ResourceConfigurationIdentifier | Unknown

    define_variant_factories(
      {resource_configuration_identifier, ResourceConfigurationIdentifier, ::String},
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
                 when "resourceConfigurationIdentifier" then Variants::ResourceConfigurationIdentifier.new(pull)
                 else                                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SelfManagedLatticeResource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SelfManagedLatticeResource",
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
              in Variants::ResourceConfigurationIdentifier then "resourceConfigurationIdentifier"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentRegistryControl::SelfManagedLatticeResource::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentRegistryControl::SelfManagedLatticeResource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentRegistryControl::SelfManagedLatticeResource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentRegistryControl::SelfManagedLatticeResource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentRegistryControl::SelfManagedLatticeResource.to_json(__v, json) } }
        end
      end
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request would exceed a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The additional data for a signature agent card descriptor, such as the
  # bot category of the web bot.
  class SignatureAgentCardAdditionalData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The bot category that describes the purpose of the web bot identified
    # by the signature agent card descriptor.
    member category : (AWS::AgentRegistryControl::BotCategory | ::String), "category", converter: AWS::AgentRegistryControl::Converters::BotCategory

    define_shape_methods
  end

  # Descriptor that defines the content of a signature agent card, which
  # identifies a web bot and references the JSON Web Key Set used to verify
  # its HTTP message signatures.
  class SignatureAgentCardDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The signature agent card content, serialized as descriptor payload
    # data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    # The optional source configuration used to synchronize the signature
    # agent card descriptor content.
    member source : AWS::AgentRegistryControl::DescriptorSource, "source"

    # Additional data associated with the signature agent card descriptor,
    # such as the bot category.
    member additional_data : AWS::AgentRegistryControl::SignatureAgentCardAdditionalData, "additionalData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", additional_data="
      @additional_data.inspect(io)
      io << ">"
    end
  end

  # The details about the upstream source from which a registry record was
  # detected. Exactly one member is populated, corresponding to the source
  # type.
  module SourceDetails
    module Readers
      define_variant_readers(
        {as_agentcore_runtime, Variants::AgentcoreRuntime, AWS::AgentRegistryControl::AgentCoreRuntimeSourceDetails},
        {as_agentcore_gateway, Variants::AgentcoreGateway, AWS::AgentRegistryControl::AgentCoreGatewaySourceDetails},
        {as_quick_agent, Variants::QuickAgent, AWS::AgentRegistryControl::QuickAgentSourceDetails},
        {as_devops_agent_agent_space, Variants::DevopsAgentAgentSpace, AWS::AgentRegistryControl::DevOpsAgentAgentSpaceSourceDetails},
        {as_eks_deployment, Variants::EksDeployment, AWS::AgentRegistryControl::EksDeploymentSourceDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The source details for a registry record that was auto-detected from
      # an Amazon Bedrock AgentCore Runtime resource. Populated when the
      # source type is `AWS::BedrockAgentCore::Runtime`.
      class AgentcoreRuntime
        getter value : AWS::AgentRegistryControl::AgentCoreRuntimeSourceDetails

        def initialize(@value : AWS::AgentRegistryControl::AgentCoreRuntimeSourceDetails)
        end

        include Readers
        override_variant_reader(as_agentcore_runtime, AWS::AgentRegistryControl::AgentCoreRuntimeSourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::AgentCoreRuntimeSourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The source details for a registry record that was auto-detected from
      # an Amazon Bedrock AgentCore Gateway resource. Populated when the
      # source type is `AWS::BedrockAgentCore::Gateway`.
      class AgentcoreGateway
        getter value : AWS::AgentRegistryControl::AgentCoreGatewaySourceDetails

        def initialize(@value : AWS::AgentRegistryControl::AgentCoreGatewaySourceDetails)
        end

        include Readers
        override_variant_reader(as_agentcore_gateway, AWS::AgentRegistryControl::AgentCoreGatewaySourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::AgentCoreGatewaySourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The source details for a registry record that was auto-detected from
      # an Amazon Quick agent. Populated when the source type is
      # `AWS::QuickSight::Agent`.
      class QuickAgent
        getter value : AWS::AgentRegistryControl::QuickAgentSourceDetails

        def initialize(@value : AWS::AgentRegistryControl::QuickAgentSourceDetails)
        end

        include Readers
        override_variant_reader(as_quick_agent, AWS::AgentRegistryControl::QuickAgentSourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::QuickAgentSourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The source details for a registry record that was auto-detected from
      # an Amazon Web Services DevOps Agent agent space. Populated when the
      # source type is `AWS::DevOpsAgent::AgentSpace`.
      class DevopsAgentAgentSpace
        getter value : AWS::AgentRegistryControl::DevOpsAgentAgentSpaceSourceDetails

        def initialize(@value : AWS::AgentRegistryControl::DevOpsAgentAgentSpaceSourceDetails)
        end

        include Readers
        override_variant_reader(as_devops_agent_agent_space, AWS::AgentRegistryControl::DevOpsAgentAgentSpaceSourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::DevOpsAgentAgentSpaceSourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The source details for a registry record that was auto-detected from
      # an Amazon Elastic Kubernetes Service (Amazon EKS) Deployment.
      # Populated when the source type is `AWS::EKS::Deployment`.
      class EksDeployment
        getter value : AWS::AgentRegistryControl::EksDeploymentSourceDetails

        def initialize(@value : AWS::AgentRegistryControl::EksDeploymentSourceDetails)
        end

        include Readers
        override_variant_reader(as_eks_deployment, AWS::AgentRegistryControl::EksDeploymentSourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AgentRegistryControl::EksDeploymentSourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AgentcoreRuntime | Variants::AgentcoreGateway | Variants::QuickAgent | Variants::DevopsAgentAgentSpace | Variants::EksDeployment | Unknown

    define_variant_factories(
      {agentcore_runtime, AgentcoreRuntime, AWS::AgentRegistryControl::AgentCoreRuntimeSourceDetails},
      {agentcore_gateway, AgentcoreGateway, AWS::AgentRegistryControl::AgentCoreGatewaySourceDetails},
      {quick_agent, QuickAgent, AWS::AgentRegistryControl::QuickAgentSourceDetails},
      {devops_agent_agent_space, DevopsAgentAgentSpace, AWS::AgentRegistryControl::DevOpsAgentAgentSpaceSourceDetails},
      {eks_deployment, EksDeployment, AWS::AgentRegistryControl::EksDeploymentSourceDetails},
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
                 when "agentcoreRuntime"      then Variants::AgentcoreRuntime.new(pull)
                 when "agentcoreGateway"      then Variants::AgentcoreGateway.new(pull)
                 when "quickAgent"            then Variants::QuickAgent.new(pull)
                 when "devopsAgentAgentSpace" then Variants::DevopsAgentAgentSpace.new(pull)
                 when "eksDeployment"         then Variants::EksDeployment.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SourceDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SourceDetails",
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
              in Variants::AgentcoreRuntime      then "agentcoreRuntime"
              in Variants::AgentcoreGateway      then "agentcoreGateway"
              in Variants::QuickAgent            then "quickAgent"
              in Variants::DevopsAgentAgentSpace then "devopsAgentAgentSpace"
              in Variants::EksDeployment         then "eksDeployment"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentRegistryControl::SourceDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentRegistryControl::SourceDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentRegistryControl::SourceDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentRegistryControl::SourceDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentRegistryControl::SourceDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::SourceType, SourceType,
    {AwsBedrockAgentcoreRuntime, "AWS::BedrockAgentCore::Runtime", ""},
    {AwsBedrockAgentcoreGateway, "AWS::BedrockAgentCore::Gateway", ""},
    {AwsQuickAgent, "AWS::QuickSight::Agent", ""},
    {AwsDevopsagentAgentspace, "AWS::DevOpsAgent::AgentSpace", ""},
    {AwsEksDeployment, "AWS::EKS::Deployment", ""},
  )

  class SubmitRegistryRecordForApprovalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry containing the record (ARN or ID)
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    # **Required.**
    # The identifier of the registry record to submit for approval (ARN or
    # ID)
    member record_id : ::String, "recordId", ignore_serialize: true, required: true, http: {location: :label, wire: "recordId"}

    define_shape_methods
  end

  # Response structure for submitting a registry record for approval
  class SubmitRegistryRecordForApprovalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the registry
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # The ARN of the registry record
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The ID of the registry record
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The resulting status of the registry record
    member status : (AWS::AgentRegistryControl::RegistryRecordStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::RegistryRecordStatus, required: true

    # **Required.**
    # The timestamp when the record was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag. Supported
    # resources include registries and registry records.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to apply to the resource, as a map of tag keys to tag values.
    # Tag keys must be unique within the request.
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

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling; the caller may retry
  # after a delay.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UnquarantineRegisteredWorkloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry. You can specify:
    #
    # - The registry ARN.
    # - The registry ID.
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    # **Required.**
    # The identifier of the registry record. You can specify:
    #
    # - The registry record ARN.
    # - The registry record ID.
    member record_id : ::String, "recordId", ignore_serialize: true, required: true, http: {location: :label, wire: "recordId"}

    define_shape_methods
  end

  class UnquarantineRegisteredWorkloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the registry.
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # The ARN of the registry record.
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The ID of the registry record.
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The quarantine status of the record. Because the operation is
    # asynchronous, this is `UNQUARANTINING`.
    member quarantine_status : (AWS::AgentRegistryControl::QuarantineStatus | ::String), "quarantineStatus", converter: AWS::AgentRegistryControl::Converters::QuarantineStatus, required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    # Supported resources include registries and registry records.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags to remove from the resource. Tags with keys not
    # included in this list remain on the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePublisherAssociationApprovalStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the registry record whose publisher
    # association you're deciding on.
    member record_arn : ::String, "recordArn", ignore_serialize: true, required: true, http: {location: :label, wire: "recordArn"}

    # **Required.**
    # The decision on the association: `APPROVED` or `REJECTED`.
    member approval_status : (AWS::AgentRegistryControl::AssociationApprovalStatus | ::String), "approvalStatus", converter: AWS::AgentRegistryControl::Converters::AssociationApprovalStatus, required: true

    # **Required.**
    # The reason for the decision. Can be an empty string, and can be up to
    # 255 characters long.
    member approval_status_reason : ::String, "approvalStatusReason", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " record_arn="
      @record_arn.inspect(io)
      io << ", approval_status="
      @approval_status.inspect(io)
      io << ", approval_status_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdatePublisherAssociationApprovalStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRegistryRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry containing the record (ARN or ID)
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    # **Required.**
    # The identifier of the registry record to update (ARN or ID)
    member record_id : ::String, "recordId", ignore_serialize: true, required: true, http: {location: :label, wire: "recordId"}

    # The updated name of the registry record. Omit to leave the name
    # unchanged.
    member name : ::String, "name"

    # The updated display name of the registry record. Omit to leave the
    # display name unchanged; provide an empty wrapper to unset it.
    member display_name : AWS::AgentRegistryControl::UpdatedDisplayName, "displayName"

    # The updated description of the registry record. Omit to leave the
    # description unchanged; provide an empty wrapper to unset it.
    member description : AWS::AgentRegistryControl::UpdatedDescription, "description"

    # The updated type of the registry record. Omit to leave the record type
    # unchanged.
    member record_type : (AWS::AgentRegistryControl::RecordType | ::String), "recordType", converter: AWS::AgentRegistryControl::Converters::RecordType

    # The updated typed descriptor content for the registry record. Omit to
    # leave the descriptors unchanged.
    member descriptors : AWS::AgentRegistryControl::UpdatedDescriptors, "descriptors"

    # The change to the record's uploaded skill package. Omit it to keep the
    # current package, specify an empty object to remove an uploaded
    # package, or specify `optionalValue` to upload a new package. An empty
    # object doesn't remove a package that the record synchronizes from a
    # source. To stop that synchronization, remove `skillPackage`. A request
    # that changes `skillMd.data` replaces the record's package with that
    # text, even if you omit this member.
    member artifact : AWS::AgentRegistryControl::UpdatedRegistryRecordArtifact, "artifact"

    # The updated version of the registry record. Omit to leave the version
    # unchanged.
    member record_version : ::String, "recordVersion"

    # The updated custom metadata for the registry record. Values can be
    # strings (maximum 128 characters) or native JSON booleans (`true` or
    # `false`). Omit to leave the existing metadata unchanged. Supply the
    # wrapper with a full replacement set to update, or with a null value to
    # clear all metadata.
    member custom_metadata : AWS::AgentRegistryControl::UpdatedCustomMetadataMap, "customMetadata"

    # Specifies whether to synchronize the record's descriptor content from
    # its source. For a skill record, the registry reads the stored
    # `skillMd.source` or `skillPackage.source` again, because it doesn't
    # watch the source for changes. For a GitHub source, the operation also
    # returns a new authorization link when one is needed. An update that
    # sets a different skill source starts a synchronization even if you
    # omit this member.
    member trigger_synchronization : ::Bool, "triggerSynchronization"

    # Specifies whether to ask a GitHub user to authorize access again, even
    # when the current authorization still works, for example to use a
    # different GitHub account. You can use it only together with
    # `triggerSynchronization`, for a GitHub source whose credential
    # provider uses the `AUTHORIZATION_CODE` grant. The new authorization
    # also replaces the one that the same IAM principal's other records in
    # the registry use for the same host, credential provider, scopes, and
    # custom parameters.
    member force_authentication : ::Bool, "forceAuthentication"

    # The provenance lineage re-assertion for the registry record. This
    # field is reserved for the Amazon Web Services Agent Registry
    # auto-detection service principal. Requests that include this field
    # from other callers are rejected. The source identity of an existing
    # lineage is immutable; a re-assertion may only refresh the source
    # details.
    member provenance : ::Array(AWS::AgentRegistryControl::Provenance), "provenance"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_id="
      @registry_id.inspect(io)
      io << ", record_id="
      @record_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", record_type="
      @record_type.inspect(io)
      io << ", descriptors="
      io << "[REDACTED]"
      io << ", artifact="
      io << "[REDACTED]"
      io << ", record_version="
      @record_version.inspect(io)
      io << ", custom_metadata="
      io << "[REDACTED]"
      io << ", trigger_synchronization="
      @trigger_synchronization.inspect(io)
      io << ", force_authentication="
      @force_authentication.inspect(io)
      io << ", provenance="
      @provenance.inspect(io)
      io << ">"
    end
  end

  # Response structure for updating a registry record
  class UpdateRegistryRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the parent registry that owns the
    # record.
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the registry record.
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The unique identifier of the registry record.
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The name of the registry record. Names are unique within a registry.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the registry record, such as MCP, AGENT, SKILL, or CUSTOM.
    member record_type : (AWS::AgentRegistryControl::RecordType | ::String), "recordType", converter: AWS::AgentRegistryControl::Converters::RecordType, required: true

    # **Required.**
    # The lifecycle status of the registry record. `UPDATE_PENDING_AUTH`
    # means that the update waits for a GitHub user to authorize access
    # before the record synchronizes from its GitHub source. For the
    # authorization link, see `authorizationData`.
    member status : (AWS::AgentRegistryControl::RegistryRecordStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::RegistryRecordStatus, required: true

    # **Required.**
    # The timestamp when the registry record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the registry record was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The human-readable display name of the registry record.
    member display_name : ::String, "displayName"

    # A description of the registry record.
    member description : ::String, "description"

    # The typed descriptors that define the content of the registry record.
    member descriptors : AWS::AgentRegistryControl::Descriptors, "descriptors"

    # The version identifier of the registry record.
    member record_version : ::String, "recordVersion"

    # The reason for the current status. Typically populated when the status
    # indicates a failure state.
    member status_reason : ::String, "statusReason"

    # The provenance lineage entries for the registry record. Populated for
    # records created by auto-detection; each entry identifies the upstream
    # source that the record was detected from.
    member provenance : ::Array(AWS::AgentRegistryControl::Provenance), "provenance"

    # Specifies whether the registry record was created by auto-detection.
    # `true` indicates the record was automatically created by the service
    # based on the registry's auto-detection configuration; `false`
    # indicates the record was created through a control-plane API call.
    member created_by_auto_detection : ::Bool, "createdByAutoDetection"

    # The ID of the Amazon Web Services account that created the registry
    # record.
    member created_by : ::String, "createdBy"

    # The custom metadata attached to this registry record. Values are
    # strings (maximum 128 characters) or booleans.
    member custom_metadata : ::AWS::Document, "customMetadata"

    # Indicates whether this record's custom metadata conforms to the
    # registry's current schema. This status is computed at read time
    # against the latest schema.
    member custom_metadata_schema_compliance_status : (AWS::AgentRegistryControl::CustomMetadataSchemaComplianceStatus | ::String), "customMetadataSchemaComplianceStatus", converter: AWS::AgentRegistryControl::Converters::CustomMetadataSchemaComplianceStatus

    # The quarantine status of the workload that the record describes.
    # Absent when the workload is not quarantined.
    member quarantine_status : (AWS::AgentRegistryControl::QuarantineStatus | ::String), "quarantineStatus", converter: AWS::AgentRegistryControl::Converters::QuarantineStatus

    # The Amazon Web Services account ID that quarantined the workload.
    member quarantined_by : ::String, "quarantinedBy"

    # The timestamp when the workload was quarantined.
    member quarantined_at : ::Time, "quarantinedAt", converter: AWS::JSON::DateTimeStringConverter

    # The reason that the account in `quarantinedBy` gave for the
    # quarantine.
    member quarantine_reason : ::String, "quarantineReason"

    # The authorization that a GitHub user must complete before the record's
    # synchronization starts. Present only in this response, and only while
    # the status is `UPDATE_PENDING_AUTH`. If the status is
    # `UPDATE_PENDING_AUTH` but this member is absent, call
    # `UpdateRegistryRecord` again with `triggerSynchronization` to get a
    # new authorization link.
    member authorization_data : AWS::AgentRegistryControl::AuthorizationData::Type, "authorizationData", converter: AWS::AgentRegistryControl::AuthorizationData

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_arn="
      @registry_arn.inspect(io)
      io << ", record_arn="
      @record_arn.inspect(io)
      io << ", record_id="
      @record_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", record_type="
      @record_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", descriptors="
      io << "[REDACTED]"
      io << ", record_version="
      @record_version.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", provenance="
      @provenance.inspect(io)
      io << ", created_by_auto_detection="
      @created_by_auto_detection.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", custom_metadata="
      io << "[REDACTED]"
      io << ", custom_metadata_schema_compliance_status="
      @custom_metadata_schema_compliance_status.inspect(io)
      io << ", quarantine_status="
      @quarantine_status.inspect(io)
      io << ", quarantined_by="
      @quarantined_by.inspect(io)
      io << ", quarantined_at="
      @quarantined_at.inspect(io)
      io << ", quarantine_reason="
      io << "[REDACTED]"
      io << ", authorization_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRegistryRecordStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry containing the record (ARN or ID)
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    # **Required.**
    # The identifier of the registry record to update the status of (ARN or
    # ID)
    member record_id : ::String, "recordId", ignore_serialize: true, required: true, http: {location: :label, wire: "recordId"}

    # **Required.**
    # The target status for the registry record
    member status : (AWS::AgentRegistryControl::RegistryRecordStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::RegistryRecordStatus, required: true

    # **Required.**
    # The reason for the status change, for example why the record was
    # approved, rejected, or deprecated
    member status_reason : ::String, "statusReason", required: true

    define_shape_methods
  end

  # Response structure for updating a registry record status
  class UpdateRegistryRecordStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the registry
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # The ARN of the registry record
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The ID of the registry record
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The resulting status of the registry record
    member status : (AWS::AgentRegistryControl::RegistryRecordStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::RegistryRecordStatus, required: true

    # **Required.**
    # The reason for the status change
    member status_reason : ::String, "statusReason", required: true

    # **Required.**
    # The timestamp when the record was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Request structure for updating a registry
  class UpdateRegistryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry to update (ARN or ID)
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    # The updated name of the registry
    member name : ::String, "name"

    # The updated description of the registry
    member description : AWS::AgentRegistryControl::UpdatedDescription, "description"

    # The updated discovery configuration. Changing the discovery
    # authorization can break existing consumers that rely on the previous
    # authorization type.
    member discovery_configuration : AWS::AgentRegistryControl::UpdatedDiscoveryConfiguration, "discoveryConfiguration"

    # The updated approval configuration. The change applies only to records
    # that move to PENDING_APPROVAL after the update; records already in
    # PENDING_APPROVAL are unaffected.
    member approval_configuration : AWS::AgentRegistryControl::UpdatedApprovalConfiguration, "approvalConfiguration"

    # The new custom metadata schema configuration, which replaces the
    # current one. You can add fields and allowed values, but you can't
    # remove a field or an allowed value, or change a field's type.
    member custom_metadata_schema_configuration : AWS::AgentRegistryControl::UpdatedCustomMetadataSchemaConfiguration, "customMetadataSchemaConfiguration"

    # The updated auto-detection configuration for the registry, with PATCH
    # semantics. Omit this field to leave the current configuration
    # unchanged. Supply an empty wrapper to unset it. Supply `optionalValue`
    # to replace it.
    member auto_detection_configuration : AWS::AgentRegistryControl::UpdatedAutoDetectionConfiguration, "autoDetectionConfiguration"

    # The change to the registry's record visibility configuration. Omit
    # this field to leave the configuration unchanged, unless a failed
    # update left a `pending` change. To use this field, you must also have
    # the `agent-registry:PutRecordVisibilityConfiguration` permission on
    # the registry.
    member record_visibility_configuration : AWS::AgentRegistryControl::RecordVisibilityConfigurationUpdate::Type, "recordVisibilityConfiguration", converter: AWS::AgentRegistryControl::RecordVisibilityConfigurationUpdate

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_id="
      @registry_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", discovery_configuration="
      @discovery_configuration.inspect(io)
      io << ", approval_configuration="
      @approval_configuration.inspect(io)
      io << ", custom_metadata_schema_configuration="
      io << "[REDACTED]"
      io << ", auto_detection_configuration="
      @auto_detection_configuration.inspect(io)
      io << ", record_visibility_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Response structure for updating a registry
  class UpdateRegistryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the registry
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the registry
    member registry_id : ::String, "registryId", required: true

    # **Required.**
    # The ARN of the registry
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # Current status of the registry
    member status : (AWS::AgentRegistryControl::RegistryStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::RegistryStatus, required: true

    # **Required.**
    # The timestamp when the registry was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the registry was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the registry
    member description : ::String, "description"

    # Discovery configuration for the registry
    member discovery_configuration : AWS::AgentRegistryControl::DiscoveryConfiguration, "discoveryConfiguration"

    # The server-side encryption configuration for the registry. Appears
    # only when a customer-managed Amazon Web Services KMS key encrypts the
    # registry.
    member encryption_configuration : AWS::AgentRegistryControl::EncryptionConfiguration, "encryptionConfiguration"

    # Approval configuration for registry records
    member approval_configuration : AWS::AgentRegistryControl::ApprovalConfiguration, "approvalConfiguration"

    # The custom metadata schema configuration for this registry, if one has
    # been defined.
    member custom_metadata_schema_configuration : AWS::AgentRegistryControl::CustomMetadataSchemaConfiguration, "customMetadataSchemaConfiguration"

    # The reason for the current status. Typically populated when the status
    # indicates a failure state.
    member status_reason : ::String, "statusReason"

    # The registry's auto-detection properties, including the requested
    # configuration and the current detection status. Present only when
    # auto-detection was configured for the registry.
    member auto_detection : AWS::AgentRegistryControl::AutoDetection, "autoDetection"

    # The registry's record visibility configuration and any pending change,
    # as this update leaves them. Absent when the registry has no
    # configuration and no pending change.
    member record_visibility_configuration_state : AWS::AgentRegistryControl::RecordVisibilityConfigurationState, "recordVisibilityConfigurationState"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", registry_id="
      @registry_id.inspect(io)
      io << ", registry_arn="
      @registry_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", discovery_configuration="
      @discovery_configuration.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", approval_configuration="
      @approval_configuration.inspect(io)
      io << ", custom_metadata_schema_configuration="
      io << "[REDACTED]"
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", auto_detection="
      @auto_detection.inspect(io)
      io << ", record_visibility_configuration_state="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The A2A agent card descriptor patch wrapper. Omit to leave the
  # descriptor unchanged; supply an empty object to remove it; supply
  # optionalValue to patch its fields.
  class UpdatedA2aAgentCardDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedA2aAgentCardDescriptorFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of A2A agent card descriptor fields that can be individually
  # updated.
  class UpdatedA2aAgentCardDescriptorFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the descriptor's data field.
    member data : AWS::AgentRegistryControl::UpdatedDescriptorData, "data"

    # The patch for the descriptor's data schema version field.
    member data_schema_version : AWS::AgentRegistryControl::UpdatedDataSchemaVersion, "dataSchemaVersion"

    # The patch for the descriptor's source field.
    member source : AWS::AgentRegistryControl::UpdatedDescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The AG-UI descriptor patch wrapper. Omit to leave the descriptor
  # unchanged; supply an empty object to remove it; supply optionalValue to
  # patch its fields.
  class UpdatedAgUiDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedAgUiDescriptorFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of AG-UI descriptor fields that can be individually updated.
  class UpdatedAgUiDescriptorFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the descriptor's source field.
    member source : AWS::AgentRegistryControl::UpdatedDescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The agent skills additional-data patch wrapper. Omit to leave the
  # additional data unchanged; supply an empty object to remove it; supply
  # optionalValue to patch its fields.
  class UpdatedAgentSkillsAdditionalData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedAgentSkillsAdditionalDataFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of agent skills additional-data fields that can be individually
  # updated.
  class UpdatedAgentSkillsAdditionalDataFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the agent skills markdown descriptor field.
    member skill_md : AWS::AgentRegistryControl::UpdatedAgentSkillsMdDescriptor, "skillMd"

    # The patch for the skill package source field.
    member skill_package : AWS::AgentRegistryControl::UpdatedAgentSkillsPackageDescriptor, "skillPackage"

    # The patch for the repository provider field.
    member repository_provider : AWS::AgentRegistryControl::UpdatedAgentSkillsRepositoryProvider, "repositoryProvider"

    # The patch for the source configuration field.
    member source_configuration : AWS::AgentRegistryControl::UpdatedAgentSkillsSourceConfiguration, "sourceConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " skill_md="
      io << "[REDACTED]"
      io << ", skill_package="
      io << "[REDACTED]"
      io << ", repository_provider="
      @repository_provider.inspect(io)
      io << ", source_configuration="
      @source_configuration.inspect(io)
      io << ">"
    end
  end

  # The agent skills definition descriptor patch wrapper. Omit to leave the
  # descriptor unchanged; supply an empty object to remove it; supply
  # optionalValue to patch its fields.
  class UpdatedAgentSkillsDefinitionDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedAgentSkillsDefinitionDescriptorFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of agent skills definition descriptor fields that can be
  # individually updated.
  class UpdatedAgentSkillsDefinitionDescriptorFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the descriptor's data field.
    member data : AWS::AgentRegistryControl::UpdatedDescriptorData, "data"

    # The patch for the descriptor's data schema version field.
    member data_schema_version : AWS::AgentRegistryControl::UpdatedDataSchemaVersion, "dataSchemaVersion"

    # The patch for the descriptor's additional data field.
    member additional_data : AWS::AgentRegistryControl::UpdatedAgentSkillsAdditionalData, "additionalData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", additional_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The agent skills markdown descriptor patch wrapper. Omit to leave the
  # descriptor unchanged; supply an empty object to remove it; supply
  # optionalValue to patch its fields.
  class UpdatedAgentSkillsMdDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedAgentSkillsMdDescriptorFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of agent skills markdown descriptor fields that can be
  # individually updated.
  class UpdatedAgentSkillsMdDescriptorFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the descriptor's data field.
    member data : AWS::AgentRegistryControl::UpdatedDescriptorData, "data"

    # The patch for the descriptor's data schema version field.
    member data_schema_version : AWS::AgentRegistryControl::UpdatedDataSchemaVersion, "dataSchemaVersion"

    # The patch for the descriptor's source field.
    member source : AWS::AgentRegistryControl::UpdatedDescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The skill package source patch wrapper. Omit to leave the source
  # unchanged; supply an empty object to remove it and stop synchronizing
  # the package; supply optionalValue to replace it.
  class UpdatedAgentSkillsPackageDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::AgentSkillsPackageDescriptor, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The repository provider patch wrapper. Omit to leave the repository
  # provider unchanged; supply an empty object to remove it; supply
  # optionalValue to set it. When you remove it, also remove or replace the
  # GitHub source in the same request.
  class UpdatedAgentSkillsRepositoryProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : (AWS::AgentRegistryControl::AgentSkillsRepositoryProvider | ::String), "optionalValue", converter: AWS::AgentRegistryControl::Converters::AgentSkillsRepositoryProvider

    define_shape_methods
  end

  # The source configuration patch wrapper. Omit to leave the configuration
  # unchanged; supply an empty object to remove it; supply optionalValue to
  # replace it. When you move an Amazon S3 source to another bucket, the
  # record keeps its configuration. In the same request, specify the new
  # bucket's owner, or specify an empty object so that the registry expects
  # the bucket in the role's account.
  class UpdatedAgentSkillsSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::AgentSkillsSourceConfiguration::Type, "optionalValue", converter: AWS::AgentRegistryControl::AgentSkillsSourceConfiguration

    define_shape_methods
  end

  # A wrapper for updating the approval configuration of a registry. Include
  # this wrapper to replace the approval configuration with the specified
  # value; omit it to leave the approval configuration unchanged.
  class UpdatedApprovalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::ApprovalConfiguration, "optionalValue"

    define_shape_methods
  end

  # Wrapper for updating an optional authorizer configuration with PATCH
  # semantics.
  class UpdatedAuthorizerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The new authorizer configuration to set. Omit to leave the existing
    # configuration unchanged.
    member optional_value : AWS::AgentRegistryControl::AuthorizerConfiguration::Type, "optionalValue", converter: AWS::AgentRegistryControl::AuthorizerConfiguration

    define_shape_methods
  end

  # A wrapper for updating the auto-detection configuration of a registry
  # with PATCH semantics. Include this wrapper to replace the auto-detection
  # configuration with the specified value. Omit it to leave the
  # auto-detection configuration unchanged. To clear the configuration,
  # include the wrapper with a null `optionalValue`.
  class UpdatedAutoDetectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::AutoDetectionConfiguration, "optionalValue"

    define_shape_methods
  end

  # Leaf patch wrapper for a bot category. Omit to leave unchanged; supply
  # an empty object to unset; supply optionalValue to set.
  class UpdatedBotCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : (AWS::AgentRegistryControl::BotCategory | ::String), "optionalValue", converter: AWS::AgentRegistryControl::Converters::BotCategory

    define_shape_methods
  end

  # The custom descriptor patch wrapper. Omit to leave the descriptor
  # unchanged; supply an empty object to remove it; supply optionalValue to
  # patch its fields.
  class UpdatedCustomDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedCustomDescriptorFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of custom descriptor fields that can be individually updated.
  class UpdatedCustomDescriptorFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the descriptor's data field.
    member data : AWS::AgentRegistryControl::UpdatedDescriptorData, "data"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The custom metadata patch wrapper. Omit to leave the existing metadata
  # unchanged; supply with a null value to clear all metadata; supply with
  # key-value pairs to replace the existing metadata.
  class UpdatedCustomMetadataMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : ::AWS::Document, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The custom metadata schema configuration patch wrapper. Omit to leave
  # the existing schema unchanged.
  class UpdatedCustomMetadataSchemaConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::CustomMetadataSchemaConfiguration, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Leaf patch wrapper for a descriptor's data schema version. Omit to leave
  # unchanged; supply an empty object to unset; supply optionalValue to set.
  class UpdatedDataSchemaVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : ::String, "optionalValue"

    define_shape_methods
  end

  # Wrapper for updating an optional Description field with PATCH semantics
  class UpdatedDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : ::String, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Leaf patch wrapper for descriptor data. Omit to leave unchanged; supply
  # an empty object to unset; supply optionalValue to set.
  class UpdatedDescriptorData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : ::String, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Leaf patch wrapper for a descriptor's source configuration. Omit to
  # leave unchanged; supply an empty object to unset; supply optionalValue
  # to set.
  class UpdatedDescriptorSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::DescriptorSource, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The top-level descriptors patch wrapper used in UpdateRegistryRecord.
  # Omit to leave the current descriptors unchanged; supply an empty object
  # to clear them; supply optionalValue to apply a per-field patch.
  class UpdatedDescriptors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedDescriptorsFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The patchable descriptor fields applied during an UpdateRegistryRecord
  # call. Each field is independently patchable.
  class UpdatedDescriptorsFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the MCP server descriptor.
    member mcp_server : AWS::AgentRegistryControl::UpdatedMcpServerDescriptor, "mcpServer"

    # The patch for the A2A agent card descriptor.
    member a2a_agent_card : AWS::AgentRegistryControl::UpdatedA2aAgentCardDescriptor, "a2aAgentCard"

    # The patch for the agent skills definition descriptor.
    member agent_skills_definition : AWS::AgentRegistryControl::UpdatedAgentSkillsDefinitionDescriptor, "agentSkillsDefinition"

    # The patch for the custom descriptor.
    member custom : AWS::AgentRegistryControl::UpdatedCustomDescriptor, "custom"

    # The patch for the HTTP descriptor.
    member http : AWS::AgentRegistryControl::UpdatedHttpDescriptor, "http"

    # The patch for the AG-UI descriptor.
    member agui : AWS::AgentRegistryControl::UpdatedAgUiDescriptor, "agui"

    # The patch for the signature agent card descriptor.
    member signature_agent_card : AWS::AgentRegistryControl::UpdatedSignatureAgentCardDescriptor, "signatureAgentCard"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mcp_server="
      io << "[REDACTED]"
      io << ", a2a_agent_card="
      io << "[REDACTED]"
      io << ", agent_skills_definition="
      io << "[REDACTED]"
      io << ", custom="
      io << "[REDACTED]"
      io << ", http="
      io << "[REDACTED]"
      io << ", agui="
      io << "[REDACTED]"
      io << ", signature_agent_card="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The discovery configuration fields to update on a registry. Omit this
  # structure to leave the discovery configuration unchanged.
  class UpdatedDiscoveryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Authorization configuration for the registry, with PATCH semantics
    member authorizer_configuration : AWS::AgentRegistryControl::UpdatedAuthorizerConfiguration, "authorizerConfiguration"

    define_shape_methods
  end

  # Leaf patch wrapper for a registry record's display name. Omit to leave
  # unchanged; supply an empty object to unset; supply optionalValue to set.
  class UpdatedDisplayName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : ::String, "optionalValue"

    define_shape_methods
  end

  # The HTTP descriptor patch wrapper. Omit to leave the descriptor
  # unchanged; supply an empty object to remove it; supply optionalValue to
  # patch its fields.
  class UpdatedHttpDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedHttpDescriptorFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of HTTP descriptor fields that can be individually updated.
  class UpdatedHttpDescriptorFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the descriptor's source field.
    member source : AWS::AgentRegistryControl::UpdatedDescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The MCP server additional-data patch wrapper. Omit to leave the
  # additional data unchanged; supply an empty object to remove it; supply
  # optionalValue to patch its fields.
  class UpdatedMcpServerAdditionalData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedMcpServerAdditionalDataFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of MCP server additional-data fields that can be individually
  # updated.
  class UpdatedMcpServerAdditionalDataFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the MCP tools descriptor field.
    member tools : AWS::AgentRegistryControl::UpdatedMcpToolsDescriptor, "tools"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tools="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The MCP server descriptor patch wrapper. Omit to leave the descriptor
  # unchanged; supply an empty object to remove it; supply optionalValue to
  # patch its fields.
  class UpdatedMcpServerDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedMcpServerDescriptorFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of MCP server descriptor fields that can be individually
  # updated.
  class UpdatedMcpServerDescriptorFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the descriptor's data field.
    member data : AWS::AgentRegistryControl::UpdatedDescriptorData, "data"

    # The patch for the descriptor's data schema version field.
    member data_schema_version : AWS::AgentRegistryControl::UpdatedDataSchemaVersion, "dataSchemaVersion"

    # The patch for the descriptor's source field.
    member source : AWS::AgentRegistryControl::UpdatedDescriptorSource, "source"

    # The patch for the descriptor's additional data field.
    member additional_data : AWS::AgentRegistryControl::UpdatedMcpServerAdditionalData, "additionalData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", additional_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The MCP tools descriptor patch wrapper. Omit to leave the tools
  # descriptor unchanged; supply an empty object to remove it; supply
  # optionalValue to patch its fields.
  class UpdatedMcpToolsDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedMcpToolsDescriptorFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of MCP tools descriptor fields that can be individually updated.
  class UpdatedMcpToolsDescriptorFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the descriptor's data field.
    member data : AWS::AgentRegistryControl::UpdatedDescriptorData, "data"

    # The patch for the descriptor's data schema version field.
    member data_schema_version : AWS::AgentRegistryControl::UpdatedDataSchemaVersion, "dataSchemaVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ">"
    end
  end

  # The skill package patch wrapper. Omit to leave the package unchanged;
  # supply an empty object to remove an uploaded package; supply
  # optionalValue to upload a new package.
  class UpdatedRegistryRecordArtifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The skill package to upload. It replaces the record's current package
    # or its synchronized content.
    member optional_value : AWS::AgentRegistryControl::RegistryRecordArtifactUpload, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The signature agent card additional-data patch wrapper. Omit to leave
  # the additional data unchanged; supply an empty object to remove it;
  # supply optionalValue to patch its fields.
  class UpdatedSignatureAgentCardAdditionalData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedSignatureAgentCardAdditionalDataFields, "optionalValue"

    define_shape_methods
  end

  # The set of signature agent card additional-data fields that can be
  # individually updated.
  class UpdatedSignatureAgentCardAdditionalDataFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the bot category field.
    member category : AWS::AgentRegistryControl::UpdatedBotCategory, "category"

    define_shape_methods
  end

  # The signature agent card descriptor patch wrapper. Omit to leave the
  # descriptor unchanged; supply an empty object to remove it; supply
  # optionalValue to patch its fields.
  class UpdatedSignatureAgentCardDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to set for this field. Omit the wrapper to leave the field
    # unchanged.
    member optional_value : AWS::AgentRegistryControl::UpdatedSignatureAgentCardDescriptorFields, "optionalValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optional_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of signature agent card descriptor fields that can be
  # individually updated.
  class UpdatedSignatureAgentCardDescriptorFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patch for the descriptor's data field.
    member data : AWS::AgentRegistryControl::UpdatedDescriptorData, "data"

    # The patch for the descriptor's data schema version field.
    member data_schema_version : AWS::AgentRegistryControl::UpdatedDataSchemaVersion, "dataSchemaVersion"

    # The patch for the descriptor's source field.
    member source : AWS::AgentRegistryControl::UpdatedDescriptorSource, "source"

    # The patch for the descriptor's additional data field.
    member additional_data : AWS::AgentRegistryControl::UpdatedSignatureAgentCardAdditionalData, "additionalData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", additional_data="
      @additional_data.inspect(io)
      io << ">"
    end
  end

  class ValidatePublisherRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the publisher to verify again.
    member publisher_arn : ::String, "publisherArn", ignore_serialize: true, required: true, http: {location: :label, wire: "publisherArn"}

    define_shape_methods
  end

  # The publisher after verification restarts, in `ACTION_REQUIRED` with a
  # new `domainChallenge`.
  class ValidatePublisherResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain that the publisher represents.
    member value : AWS::AgentRegistryControl::Identifier::Type, "value", converter: AWS::AgentRegistryControl::Identifier, required: true

    # **Required.**
    # The domain verification status of the publisher. After verification
    # restarts, the status is `ACTION_REQUIRED`.
    member status : (AWS::AgentRegistryControl::VerificationStatus | ::String), "status", converter: AWS::AgentRegistryControl::Converters::VerificationStatus, required: true

    # **Required.**
    # The date and time that the publisher was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the publisher was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the publisher.
    member publisher_arn : ::String, "publisherArn", required: true

    # The type of the publisher's identifier. `DOMAIN` is the only supported
    # value.
    member identifier_type : (AWS::AgentRegistryControl::IdentifierType | ::String), "identifierType", default: AWS::AgentRegistryControl::IdentifierType::Domain, converter: AWS::AgentRegistryControl::Converters::IdentifierType

    # The reason for the publisher's current status. Present only when a
    # reason is available.
    member status_reason : ::String, "statusReason"

    # The new DNS TXT record to create to verify that you control the
    # publisher's domain.
    member domain_challenge : AWS::AgentRegistryControl::DomainChallenge, "domainChallenge"

    # The tags attached to the publisher.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      @value.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", publisher_arn="
      @publisher_arn.inspect(io)
      io << ", identifier_type="
      @identifier_type.inspect(io)
      io << ", status_reason="
      io << "[REDACTED]"
      io << ", domain_challenge="
      @domain_challenge.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason the request failed validation.
    member reason : (AWS::AgentRegistryControl::ValidationExceptionReason | ::String), "reason", converter: AWS::AgentRegistryControl::Converters::ValidationExceptionReason

    # The list of input fields that failed validation.
    member field_list : ::Array(AWS::AgentRegistryControl::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request failed validation of one or more input fields.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes a single input field that failed validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::ValidationExceptionReason, ValidationExceptionReason,
    {CannotParse, "CannotParse", ""},
    {FieldValidationFailed, "FieldValidationFailed", ""},
    {IdempotentParameterMismatchException, "IdempotentParameterMismatchException", ""},
    {RootEventInOtherSession, "EventInOtherSession", ""},
    {ResourceConflict, "ResourceConflict", ""},
    {UnsupportedInRegion, "UnsupportedInRegion", ""},
  )

  # The domain verification status of a publisher:
  #
  # - `ACTION_REQUIRED` - The registry is waiting to find the DNS TXT record
  #   described by `domainChallenge`.
  # - `ACTIVE` - The domain is verified. You can associate registry records
  #   with the publisher.
  # - `SUSPENDED` - The domain was verified, but a later check found the TXT
  #   record missing or changed. The publisher returns to `ACTIVE` when the
  #   record is found again, and becomes `FAILED` if the record stays
  #   missing. If you can't restore the record, call `ValidatePublisher` to
  #   restart verification with a new challenge.
  # - `FAILED` - Verification didn't succeed, for example because the TXT
  #   record wasn't found in time or another account verified the domain
  #   first. Call `ValidatePublisher` to try again.
  # - `DELETING` - A delete is in progress. You can't associate registry
  #   records with the publisher.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistryControl::VerificationStatus, VerificationStatus,
    {ActionRequired, "ACTION_REQUIRED", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
    {Suspended, "SUSPENDED", ""},
    {Deleting, "DELETING", "A delete is in progress."},
  )

  # The workload identity details associated with a source resource. Present
  # on the source details of a provenance entry when the upstream resource
  # has a workload identity configured.
  class WorkloadIdentityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity associated
    # with the source resource.
    member workload_identity_arn : ::String, "workloadIdentityArn", required: true

    define_shape_methods
  end
end
