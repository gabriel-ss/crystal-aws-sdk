require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Wisdom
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

  # Configuration information for Amazon AppIntegrations to automatically
  # ingest content.
  class AppIntegrationsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the AppIntegrations DataIntegration
    # to use for ingesting content.
    #
    # - For
    #   [Salesforce](https://developer.salesforce.com/docs/atlas.en-us.knowledge_dev.meta/knowledge_dev/sforce_api_objects_knowledge__kav.htm),
    #   your AppIntegrations DataIntegration must have an
    #   ObjectConfiguration if objectFields is not provided, including at
    #   least `Id`, `ArticleNumber`, `VersionNumber`, `Title`,
    #   `PublishStatus`, and `IsDeleted` as source fields.
    # - For
    #   [ServiceNow](https://developer.servicenow.com/dev.do#!/reference/api/rome/rest/knowledge-management-api),
    #   your AppIntegrations DataIntegration must have an
    #   ObjectConfiguration if objectFields is not provided, including at
    #   least `number`, `short_description`, `sys_mod_count`,
    #   `workflow_state`, and `active` as source fields.
    # - For
    #   [Zendesk](https://developer.zendesk.com/api-reference/help_center/help-center-api/articles/),
    #   your AppIntegrations DataIntegration must have an
    #   ObjectConfiguration if `objectFields` is not provided, including at
    #   least `id`, `title`, `updated_at`, and `draft` as source fields.
    # - For
    #   [SharePoint](https://learn.microsoft.com/en-us/sharepoint/dev/sp-add-ins/sharepoint-net-server-csom-jsom-and-rest-api-index),
    #   your AppIntegrations DataIntegration must have a FileConfiguration,
    #   including only file extensions that are among `docx`, `pdf`, `html`,
    #   `htm`, and `txt`.
    # - For [Amazon S3](https://aws.amazon.com/s3/), the ObjectConfiguration
    #   and FileConfiguration of your AppIntegrations DataIntegration must
    #   be null. The `SourceURI` of your DataIntegration must use the
    #   following format: `s3://your_s3_bucket_name`. The bucket policy of
    #   the corresponding S3 bucket must allow the Amazon Web Services
    #   principal `app-integrations.amazonaws.com` to perform
    #   `s3:ListBucket`, `s3:GetObject`, and `s3:GetBucketLocation` against
    #   the bucket.
    member app_integration_arn : ::String, "appIntegrationArn", required: true

    # The fields from the source that are made available to your agents in
    # Wisdom. Optional if ObjectConfiguration is included in the provided
    # DataIntegration.
    #
    # - For
    #   [Salesforce](https://developer.salesforce.com/docs/atlas.en-us.knowledge_dev.meta/knowledge_dev/sforce_api_objects_knowledge__kav.htm),
    #   you must include at least `Id`, `ArticleNumber`, `VersionNumber`,
    #   `Title`, `PublishStatus`, and `IsDeleted`.
    # - For
    #   [ServiceNow](https://developer.servicenow.com/dev.do#!/reference/api/rome/rest/knowledge-management-api),
    #   you must include at least `number`, `short_description`,
    #   `sys_mod_count`, `workflow_state`, and `active`.
    # - For
    #   [Zendesk](https://developer.zendesk.com/api-reference/help_center/help-center-api/articles/),
    #   you must include at least `id`, `title`, `updated_at`, and `draft`.
    #
    # Make sure to include additional fields. These fields are indexed and
    # used to source recommendations.
    member object_fields : ::Array(::String), "objectFields"

    define_shape_methods
  end

  # Information about the assistant association.
  class AssistantAssociationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the assistant association.
    member assistant_association_id : ::String, "assistantAssociationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the assistant association.
    member assistant_association_arn : ::String, "assistantAssociationArn", required: true

    # **Required.**
    # The identifier of the Wisdom assistant.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Wisdom assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The type of association.
    member association_type : (AWS::Wisdom::AssociationType | ::String), "associationType", converter: AWS::Wisdom::Converters::AssociationType, required: true

    # **Required.**
    # A union type that currently has a single argument, the knowledge base
    # ID.
    member association_data : AWS::Wisdom::AssistantAssociationOutputData::Type, "associationData", converter: AWS::Wisdom::AssistantAssociationOutputData, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The data that is input into Wisdom as a result of the assistant
  # association.
  module AssistantAssociationInputData
    module Readers
      define_variant_readers(
        {as_knowledge_base_id, Variants::KnowledgeBaseId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The identifier of the knowledge base. This should not be a
      # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
      # resource to it.
      class KnowledgeBaseId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_knowledge_base_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::KnowledgeBaseId | Unknown

    define_variant_factories(
      {knowledge_base_id, KnowledgeBaseId, ::String},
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
                 when "knowledgeBaseId" then Variants::KnowledgeBaseId.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AssistantAssociationInputData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AssistantAssociationInputData",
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
              in Variants::KnowledgeBaseId then "knowledgeBaseId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Wisdom::AssistantAssociationInputData::Unknown"))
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
        pull.read_array { arr << ::AWS::Wisdom::AssistantAssociationInputData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Wisdom::AssistantAssociationInputData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Wisdom::AssistantAssociationInputData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Wisdom::AssistantAssociationInputData.to_json(__v, json) } }
        end
      end
    end
  end

  # The data that is output as a result of the assistant association.
  module AssistantAssociationOutputData
    module Readers
      define_variant_readers(
        {as_knowledge_base_association, Variants::KnowledgeBaseAssociation, AWS::Wisdom::KnowledgeBaseAssociationData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The knowledge base where output data is sent.
      class KnowledgeBaseAssociation
        getter value : AWS::Wisdom::KnowledgeBaseAssociationData

        def initialize(@value : AWS::Wisdom::KnowledgeBaseAssociationData)
        end

        include Readers
        override_variant_reader(as_knowledge_base_association, AWS::Wisdom::KnowledgeBaseAssociationData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Wisdom::KnowledgeBaseAssociationData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::KnowledgeBaseAssociation | Unknown

    define_variant_factories(
      {knowledge_base_association, KnowledgeBaseAssociation, AWS::Wisdom::KnowledgeBaseAssociationData},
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
                 when "knowledgeBaseAssociation" then Variants::KnowledgeBaseAssociation.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AssistantAssociationOutputData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AssistantAssociationOutputData",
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
              in Variants::KnowledgeBaseAssociation then "knowledgeBaseAssociation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Wisdom::AssistantAssociationOutputData::Unknown"))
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
        pull.read_array { arr << ::AWS::Wisdom::AssistantAssociationOutputData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Wisdom::AssistantAssociationOutputData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Wisdom::AssistantAssociationOutputData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Wisdom::AssistantAssociationOutputData.to_json(__v, json) } }
        end
      end
    end
  end

  # Summary information about the assistant association.
  class AssistantAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the assistant association.
    member assistant_association_id : ::String, "assistantAssociationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the assistant association.
    member assistant_association_arn : ::String, "assistantAssociationArn", required: true

    # **Required.**
    # The identifier of the Wisdom assistant.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Wisdom assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The type of association.
    member association_type : (AWS::Wisdom::AssociationType | ::String), "associationType", converter: AWS::Wisdom::Converters::AssociationType, required: true

    # **Required.**
    # The association data.
    member association_data : AWS::Wisdom::AssistantAssociationOutputData::Type, "associationData", converter: AWS::Wisdom::AssistantAssociationOutputData, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The assistant data.
  class AssistantData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Wisdom assistant.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Wisdom assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The name.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of assistant.
    member type_ : (AWS::Wisdom::AssistantType | ::String), "type", converter: AWS::Wisdom::Converters::AssistantType, required: true

    # **Required.**
    # The status of the assistant.
    member status : (AWS::Wisdom::AssistantStatus | ::String), "status", converter: AWS::Wisdom::Converters::AssistantStatus, required: true

    # The description.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # This KMS key must have a policy that allows `kms:CreateGrant`,
    # `kms:DescribeKey`, and `kms:Decrypt/kms:GenerateDataKey` permissions
    # to the IAM identity using the key to invoke Wisdom. To use Wisdom with
    # chat, the key policy must also allow `kms:Decrypt`,
    # `kms:GenerateDataKey*`, and `kms:DescribeKey` permissions to the
    # `connect.amazonaws.com` service principal.
    #
    # For more information about setting up a customer managed key for
    # Wisdom, see [Enable Amazon Connect Wisdom for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-wisdom.html).
    member server_side_encryption_configuration : AWS::Wisdom::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # The configuration information for the Wisdom assistant integration.
    member integration_configuration : AWS::Wisdom::AssistantIntegrationConfiguration, "integrationConfiguration"

    define_shape_methods
  end

  # The configuration information for the Wisdom assistant integration.
  class AssistantIntegrationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the integrated Amazon SNS topic used
    # for streaming chat messages.
    member topic_integration_arn : ::String, "topicIntegrationArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::AssistantStatus, AssistantStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  # Summary information about the assistant.
  class AssistantSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Wisdom assistant.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Wisdom assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The name of the assistant.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the assistant.
    member type_ : (AWS::Wisdom::AssistantType | ::String), "type", converter: AWS::Wisdom::Converters::AssistantType, required: true

    # **Required.**
    # The status of the assistant.
    member status : (AWS::Wisdom::AssistantStatus | ::String), "status", converter: AWS::Wisdom::Converters::AssistantStatus, required: true

    # The description of the assistant.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # This KMS key must have a policy that allows `kms:CreateGrant`,
    # `kms:DescribeKey`, and `kms:Decrypt/kms:GenerateDataKey` permissions
    # to the IAM identity using the key to invoke Wisdom. To use Wisdom with
    # chat, the key policy must also allow `kms:Decrypt`,
    # `kms:GenerateDataKey*`, and `kms:DescribeKey` permissions to the
    # `connect.amazonaws.com` service principal.
    #
    # For more information about setting up a customer managed key for
    # Wisdom, see [Enable Amazon Connect Wisdom for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-wisdom.html).
    member server_side_encryption_configuration : AWS::Wisdom::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # The configuration information for the Wisdom assistant integration.
    member integration_configuration : AWS::Wisdom::AssistantIntegrationConfiguration, "integrationConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::AssistantType, AssistantType,
    {Agent, "AGENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::AssociationType, AssociationType,
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
  )

  # The configuration information of the external data source.
  module Configuration
    module Readers
      define_variant_readers(
        {as_connect_configuration, Variants::ConnectConfiguration, AWS::Wisdom::ConnectConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration information of the Amazon Connect data source.
      class ConnectConfiguration
        getter value : AWS::Wisdom::ConnectConfiguration

        def initialize(@value : AWS::Wisdom::ConnectConfiguration)
        end

        include Readers
        override_variant_reader(as_connect_configuration, AWS::Wisdom::ConnectConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Wisdom::ConnectConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ConnectConfiguration | Unknown

    define_variant_factories(
      {connect_configuration, ConnectConfiguration, AWS::Wisdom::ConnectConfiguration},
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
                 when "connectConfiguration" then Variants::ConnectConfiguration.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Configuration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Configuration",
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
              in Variants::ConnectConfiguration then "connectConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Wisdom::Configuration::Unknown"))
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
        pull.read_array { arr << ::AWS::Wisdom::Configuration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Wisdom::Configuration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Wisdom::Configuration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Wisdom::Configuration.to_json(__v, json) } }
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

  # The request could not be processed because of conflict in the current
  # state of the resource. For example, if you're using a `Create` API (such
  # as `CreateAssistant`) that accepts name, a conflicting resource (usually
  # with the same name) is being created or mutated.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The configuration information of the Amazon Connect data source.
  class ConnectConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier of the Amazon Connect instance. You can find the
    # instanceId in the ARN of the instance.
    member instance_id : ::String, "instanceId"

    define_shape_methods
  end

  # Information about the content.
  class ContentData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the content.
    member content_arn : ::String, "contentArn", required: true

    # **Required.**
    # The identifier of the content.
    member content_id : ::String, "contentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the content.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier of the content revision.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The title of the content.
    member title : ::String, "title", required: true

    # **Required.**
    # The media type of the content.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The status of the content.
    member status : (AWS::Wisdom::ContentStatus | ::String), "status", converter: AWS::Wisdom::Converters::ContentStatus, required: true

    # **Required.**
    # A key/value map to store attributes without affecting tagging or
    # recommendations. For example, when synchronizing data between an
    # external system and Wisdom, you can store an external version
    # identifier as metadata to utilize for determining drift.
    member metadata : ::Hash(::String, ::String), "metadata", required: true

    # **Required.**
    # The URL of the content.
    member url : ::String, "url", required: true

    # **Required.**
    # The expiration time of the URL as an epoch timestamp.
    member url_expiry : ::Time, "urlExpiry", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The URI of the content.
    member link_out_uri : ::String, "linkOutUri"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_arn="
      @content_arn.inspect(io)
      io << ", content_id="
      @content_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ", url="
      io << "[REDACTED]"
      io << ", url_expiry="
      @url_expiry.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", link_out_uri="
      @link_out_uri.inspect(io)
      io << ">"
    end
  end

  # Reference information about the content.
  class ContentReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn"

    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it.
    member knowledge_base_id : ::String, "knowledgeBaseId"

    # The Amazon Resource Name (ARN) of the content.
    member content_arn : ::String, "contentArn"

    # The identifier of the content.
    member content_id : ::String, "contentId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::ContentStatus, ContentStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Summary information about the content.
  class ContentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the content.
    member content_arn : ::String, "contentArn", required: true

    # **Required.**
    # The identifier of the content.
    member content_id : ::String, "contentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the content.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier of the revision of the content.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The title of the content.
    member title : ::String, "title", required: true

    # **Required.**
    # The media type of the content.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The status of the content.
    member status : (AWS::Wisdom::ContentStatus | ::String), "status", converter: AWS::Wisdom::Converters::ContentStatus, required: true

    # **Required.**
    # A key/value map to store attributes without affecting tagging or
    # recommendations. For example, when synchronizing data between an
    # external system and Wisdom, you can store an external version
    # identifier as metadata to utilize for determining drift.
    member metadata : ::Hash(::String, ::String), "metadata", required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateAssistantAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The type of association.
    member association_type : (AWS::Wisdom::AssociationType | ::String), "associationType", converter: AWS::Wisdom::Converters::AssociationType, required: true

    # **Required.**
    # The identifier of the associated resource.
    member association : AWS::Wisdom::AssistantAssociationInputData::Type, "association", converter: AWS::Wisdom::AssistantAssociationInputData, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAssistantAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assistant association.
    member assistant_association : AWS::Wisdom::AssistantAssociationData, "assistantAssociation"

    define_shape_methods
  end

  class CreateAssistantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the assistant.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of assistant.
    member type_ : (AWS::Wisdom::AssistantType | ::String), "type", converter: AWS::Wisdom::Converters::AssistantType, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The description of the assistant.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # The customer managed key must have a policy that allows
    # `kms:CreateGrant`, `kms:DescribeKey`, and
    # `kms:Decrypt/kms:GenerateDataKey` permissions to the IAM identity
    # using the key to invoke Wisdom. To use Wisdom with chat, the key
    # policy must also allow `kms:Decrypt`, `kms:GenerateDataKey*`, and
    # `kms:DescribeKey` permissions to the `connect.amazonaws.com` service
    # principal.
    #
    # For more information about setting up a customer managed key for
    # Wisdom, see [Enable Amazon Connect Wisdom for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-wisdom.html).
    member server_side_encryption_configuration : AWS::Wisdom::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAssistantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the assistant.
    member assistant : AWS::Wisdom::AssistantData, "assistant"

    define_shape_methods
  end

  class CreateContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The name of the content. Each piece of content in a knowledge base
    # must have a unique name. You can retrieve a piece of content using
    # only its knowledge base and its name with the
    # [SearchContent](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_SearchContent.html)
    # API.
    member name : ::String, "name", required: true

    # **Required.**
    # A pointer to the uploaded asset. This value is returned by
    # [StartContentUpload](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_StartContentUpload.html).
    member upload_id : ::String, "uploadId", required: true

    # The title of the content. If not set, the title is equal to the name.
    member title : ::String, "title"

    # The URI you want to use for the article. If the knowledge base has a
    # templateUri, setting this argument overrides it for this piece of
    # content.
    member override_link_out_uri : ::String, "overrideLinkOutUri"

    # A key/value map to store attributes without affecting tagging or
    # recommendations. For example, when synchronizing data between an
    # external system and Wisdom, you can store an external version
    # identifier as metadata to utilize for determining drift.
    member metadata : ::Hash(::String, ::String), "metadata"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content.
    member content : AWS::Wisdom::ContentData, "content"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the knowledge base.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of knowledge base. Only CUSTOM knowledge bases allow you to
    # upload your own content. EXTERNAL knowledge bases support integrations
    # with third-party systems whose content is synchronized automatically.
    member knowledge_base_type : (AWS::Wisdom::KnowledgeBaseType | ::String), "knowledgeBaseType", converter: AWS::Wisdom::Converters::KnowledgeBaseType, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The source of the knowledge base content. Only set this argument for
    # EXTERNAL knowledge bases.
    member source_configuration : AWS::Wisdom::SourceConfiguration::Type, "sourceConfiguration", converter: AWS::Wisdom::SourceConfiguration

    # Information about how to render the content.
    member rendering_configuration : AWS::Wisdom::RenderingConfiguration, "renderingConfiguration"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # This KMS key must have a policy that allows `kms:CreateGrant`,
    # `kms:DescribeKey`, and `kms:Decrypt/kms:GenerateDataKey` permissions
    # to the IAM identity using the key to invoke Wisdom.
    #
    # For more information about setting up a customer managed key for
    # Wisdom, see [Enable Amazon Connect Wisdom for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-wisdom.html).
    member server_side_encryption_configuration : AWS::Wisdom::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # The description.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The knowledge base.
    member knowledge_base : AWS::Wisdom::KnowledgeBaseData, "knowledgeBase"

    define_shape_methods
  end

  class CreateQuickResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The name of the quick response.
    member name : ::String, "name", required: true

    # **Required.**
    # The content of the quick response.
    member content : AWS::Wisdom::QuickResponseDataProvider::Type, "content", converter: AWS::Wisdom::QuickResponseDataProvider, required: true

    # The media type of the quick response content.
    #
    # - Use `application/x.quickresponse;format=plain` for a quick response
    #   written in plain text.
    # - Use `application/x.quickresponse;format=markdown` for a quick
    #   response written in richtext.
    member content_type : ::String, "contentType"

    # The configuration information of the user groups that the quick
    # response is accessible to.
    member grouping_configuration : AWS::Wisdom::GroupingConfiguration, "groupingConfiguration"

    # The description of the quick response.
    member description : ::String, "description"

    # The shortcut key of the quick response. The value should be unique
    # across the knowledge base.
    member shortcut_key : ::String, "shortcutKey"

    # Whether the quick response is active.
    member is_active : ::Bool, "isActive"

    # The Amazon Connect channels this quick response applies to.
    member channels : ::Array(::String), "channels"

    # The language code value for the language in which the quick response
    # is written. The supported language codes include `de_DE`, `en_US`,
    # `es_ES`, `fr_FR`, `id_ID`, `it_IT`, `ja_JP`, `ko_KR`, `pt_BR`,
    # `zh_CN`, `zh_TW`
    member language : ::String, "language"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", shortcut_key="
      @shortcut_key.inspect(io)
      io << ", is_active="
      @is_active.inspect(io)
      io << ", channels="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateQuickResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The quick response.
    member quick_response : AWS::Wisdom::QuickResponseData, "quickResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The name of the session.
    member name : ::String, "name", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The description.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session.
    member session : AWS::Wisdom::SessionData, "session"

    define_shape_methods
  end

  class DeleteAssistantAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the assistant association. Can be either the ID or
    # the ARN. URLs cannot contain the ARN.
    member assistant_association_id : ::String, "assistantAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantAssociationId"}

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    define_shape_methods
  end

  class DeleteAssistantAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAssistantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    define_shape_methods
  end

  class DeleteAssistantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the content. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    define_shape_methods
  end

  class DeleteContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the import job to be deleted.
    member import_job_id : ::String, "importJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "importJobId"}

    define_shape_methods
  end

  class DeleteImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The knowledge base to delete content from. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class DeleteKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteQuickResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The knowledge base from which the quick response is deleted. The
    # identifier of the knowledge base. This should not be a QUICK_RESPONSES
    # type knowledge base if you're storing Wisdom Content resource to it.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the quick response to delete.
    member quick_response_id : ::String, "quickResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "quickResponseId"}

    define_shape_methods
  end

  class DeleteQuickResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The document.
  class Document
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A reference to the content resource.
    member content_reference : AWS::Wisdom::ContentReference, "contentReference", required: true

    # The title of the document.
    member title : AWS::Wisdom::DocumentText, "title"

    # The excerpt from the document.
    member excerpt : AWS::Wisdom::DocumentText, "excerpt"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_reference="
      @content_reference.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", excerpt="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The text of the document.
  class DocumentText
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Text in the document.
    member text : ::String, "text"

    # Highlights in the document text.
    member highlights : ::Array(AWS::Wisdom::Highlight), "highlights"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", highlights="
      @highlights.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::ExternalSource, ExternalSource,
    {AmazonConnect, "AMAZON_CONNECT", ""},
  )

  # The configuration information of the external data source.
  class ExternalSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the external data source.
    member source : (AWS::Wisdom::ExternalSource | ::String), "source", converter: AWS::Wisdom::Converters::ExternalSource, required: true

    # **Required.**
    # The configuration information of the external data source.
    member configuration : AWS::Wisdom::Configuration::Type, "configuration", converter: AWS::Wisdom::Configuration, required: true

    define_shape_methods
  end

  # A search filter.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The field on which to filter.
    member field : (AWS::Wisdom::FilterField | ::String), "field", converter: AWS::Wisdom::Converters::FilterField, required: true

    # **Required.**
    # The operator to use for comparing the field’s value with the
    # provided value.
    member operator : (AWS::Wisdom::FilterOperator | ::String), "operator", converter: AWS::Wisdom::Converters::FilterOperator, required: true

    # **Required.**
    # The desired field value on which to filter.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::FilterField, FilterField,
    {Name, "NAME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::FilterOperator, FilterOperator,
    {Equals, "EQUALS", ""},
  )

  class GetAssistantAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the assistant association. Can be either the ID or
    # the ARN. URLs cannot contain the ARN.
    member assistant_association_id : ::String, "assistantAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantAssociationId"}

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    define_shape_methods
  end

  class GetAssistantAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assistant association.
    member assistant_association : AWS::Wisdom::AssistantAssociationData, "assistantAssociation"

    define_shape_methods
  end

  class GetAssistantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    define_shape_methods
  end

  class GetAssistantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the assistant.
    member assistant : AWS::Wisdom::AssistantData, "assistant"

    define_shape_methods
  end

  class GetContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the content. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content.
    member content : AWS::Wisdom::ContentData, "content"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetContentSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the content. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetContentSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content summary.
    member content_summary : AWS::Wisdom::ContentSummary, "contentSummary"

    define_shape_methods
  end

  class GetImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the import job to retrieve.
    member import_job_id : ::String, "importJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "importJobId"}

    # **Required.**
    # The identifier of the knowledge base that the import job belongs to.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The import job.
    member import_job : AWS::Wisdom::ImportJobData, "importJob"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " import_job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The knowledge base.
    member knowledge_base : AWS::Wisdom::KnowledgeBaseData, "knowledgeBase"

    define_shape_methods
  end

  class GetQuickResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the quick response.
    member quick_response_id : ::String, "quickResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "quickResponseId"}

    # **Required.**
    # The identifier of the knowledge base. This should be a QUICK_RESPONSES
    # type knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetQuickResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The quick response.
    member quick_response : AWS::Wisdom::QuickResponseData, "quickResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the session. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The duration (in seconds) for which the call waits for a
    # recommendation to be made available before returning. If a
    # recommendation is available, the call returns sooner than
    # `WaitTimeSeconds`. If no messages are available and the wait time
    # expires, the call returns successfully with an empty list.
    member wait_time_seconds : ::Int32, "waitTimeSeconds", ignore_serialize: true, http: {location: :query, wire: "waitTimeSeconds"}

    define_shape_methods
  end

  class GetRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The recommendations.
    member recommendations : ::Array(AWS::Wisdom::RecommendationData), "recommendations", required: true

    # The triggers corresponding to recommendations.
    member triggers : ::Array(AWS::Wisdom::RecommendationTrigger), "triggers"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendations="
      io << "[REDACTED]"
      io << ", triggers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the session. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session.
    member session : AWS::Wisdom::SessionData, "session"

    define_shape_methods
  end

  # The configuration information of the grouping of Wisdom users.
  class GroupingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The criteria used for grouping Wisdom users.
    #
    # The following is the list of supported criteria values.
    #
    # - `RoutingProfileArn`: Grouping the users by their [Amazon Connect
    #   routing profile
    #   ARN](https://docs.aws.amazon.com/connect/latest/APIReference/API_RoutingProfile.html).
    #   User should have
    #   [SearchRoutingProfile](https://docs.aws.amazon.com/connect/latest/APIReference/API_SearchRoutingProfiles.html)
    #   and
    #   [DescribeRoutingProfile](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeRoutingProfile.html)
    #   permissions when setting criteria to this value.
    member criteria : ::String, "criteria"

    # The list of values that define different groups of Wisdom users.
    #
    # - When setting `criteria` to `RoutingProfileArn`, you need to provide
    #   a list of ARNs of [Amazon Connect routing
    #   profiles](https://docs.aws.amazon.com/connect/latest/APIReference/API_RoutingProfile.html)
    #   as values of this parameter.
    member values : ::Array(::String), "values"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " criteria="
      io << "[REDACTED]"
      io << ", values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Offset specification to describe highlighting of document excerpts for
  # rendering search results and recommendations.
  class Highlight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The offset for the start of the highlight.
    member begin_offset_inclusive : ::Int32, "beginOffsetInclusive", default: 0

    # The offset for the end of the highlight.
    member end_offset_exclusive : ::Int32, "endOffsetExclusive", default: 0

    define_shape_methods
  end

  # Summary information about the import job.
  class ImportJobData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the import job.
    member import_job_id : ::String, "importJobId", required: true

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # A pointer to the uploaded asset. This value is returned by
    # [StartContentUpload](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_StartContentUpload.html).
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The type of the import job.
    member import_job_type : (AWS::Wisdom::ImportJobType | ::String), "importJobType", converter: AWS::Wisdom::Converters::ImportJobType, required: true

    # **Required.**
    # The status of the import job.
    member status : (AWS::Wisdom::ImportJobStatus | ::String), "status", converter: AWS::Wisdom::Converters::ImportJobStatus, required: true

    # **Required.**
    # The download link to the resource file that is uploaded to the import
    # job.
    member url : ::String, "url", required: true

    # **Required.**
    # The expiration time of the URL as an epoch timestamp.
    member url_expiry : ::Time, "urlExpiry", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the import job was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the import job data was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The link to donwload the information of resource data that failed to
    # be imported.
    member failed_record_report : ::String, "failedRecordReport"

    # The metadata fields of the imported Wisdom resources.
    member metadata : ::Hash(::String, ::String), "metadata"

    member external_source_configuration : AWS::Wisdom::ExternalSourceConfiguration, "externalSourceConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " import_job_id="
      @import_job_id.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", upload_id="
      @upload_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", import_job_type="
      @import_job_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", url="
      io << "[REDACTED]"
      io << ", url_expiry="
      @url_expiry.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", failed_record_report="
      io << "[REDACTED]"
      io << ", metadata="
      @metadata.inspect(io)
      io << ", external_source_configuration="
      @external_source_configuration.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::ImportJobStatus, ImportJobStatus,
    {StartInProgress, "START_IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Complete, "COMPLETE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  # Summary information about the import job.
  class ImportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the import job.
    member import_job_id : ::String, "importJobId", required: true

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # A pointer to the uploaded asset. This value is returned by
    # [StartContentUpload](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_StartContentUpload.html).
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The type of import job.
    member import_job_type : (AWS::Wisdom::ImportJobType | ::String), "importJobType", converter: AWS::Wisdom::Converters::ImportJobType, required: true

    # **Required.**
    # The status of the import job.
    member status : (AWS::Wisdom::ImportJobStatus | ::String), "status", converter: AWS::Wisdom::Converters::ImportJobStatus, required: true

    # **Required.**
    # The timestamp when the import job was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the import job was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The metadata fields of the imported Wisdom resources.
    member metadata : ::Hash(::String, ::String), "metadata"

    # The configuration information of the external source that the resource
    # data are imported from.
    member external_source_configuration : AWS::Wisdom::ExternalSourceConfiguration, "externalSourceConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::ImportJobType, ImportJobType,
    {QuickResponses, "QUICK_RESPONSES", ""},
  )

  # Association information about the knowledge base.
  class KnowledgeBaseAssociationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it.
    member knowledge_base_id : ::String, "knowledgeBaseId"

    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn"

    define_shape_methods
  end

  # Information about the knowledge base.
  class KnowledgeBaseData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The name of the knowledge base.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of knowledge base.
    member knowledge_base_type : (AWS::Wisdom::KnowledgeBaseType | ::String), "knowledgeBaseType", converter: AWS::Wisdom::Converters::KnowledgeBaseType, required: true

    # **Required.**
    # The status of the knowledge base.
    member status : (AWS::Wisdom::KnowledgeBaseStatus | ::String), "status", converter: AWS::Wisdom::Converters::KnowledgeBaseStatus, required: true

    # An epoch timestamp indicating the most recent content modification
    # inside the knowledge base. If no content exists in a knowledge base,
    # this value is unset.
    member last_content_modification_time : ::Time, "lastContentModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # Source configuration information about the knowledge base.
    member source_configuration : AWS::Wisdom::SourceConfiguration::Type, "sourceConfiguration", converter: AWS::Wisdom::SourceConfiguration

    # Information about how to render the content.
    member rendering_configuration : AWS::Wisdom::RenderingConfiguration, "renderingConfiguration"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # This KMS key must have a policy that allows `kms:CreateGrant`,
    # `kms:DescribeKey`, and `kms:Decrypt/kms:GenerateDataKey` permissions
    # to the IAM identity using the key to invoke Wisdom.
    #
    # For more information about setting up a customer managed key for
    # Wisdom, see [Enable Amazon Connect Wisdom for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-wisdom.html).
    member server_side_encryption_configuration : AWS::Wisdom::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # The description.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::KnowledgeBaseStatus, KnowledgeBaseStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  # Summary information about the knowledge base.
  class KnowledgeBaseSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The name of the knowledge base.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of knowledge base.
    member knowledge_base_type : (AWS::Wisdom::KnowledgeBaseType | ::String), "knowledgeBaseType", converter: AWS::Wisdom::Converters::KnowledgeBaseType, required: true

    # **Required.**
    # The status of the knowledge base summary.
    member status : (AWS::Wisdom::KnowledgeBaseStatus | ::String), "status", converter: AWS::Wisdom::Converters::KnowledgeBaseStatus, required: true

    # Configuration information about the external data source.
    member source_configuration : AWS::Wisdom::SourceConfiguration::Type, "sourceConfiguration", converter: AWS::Wisdom::SourceConfiguration

    # Information about how to render the content.
    member rendering_configuration : AWS::Wisdom::RenderingConfiguration, "renderingConfiguration"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # This KMS key must have a policy that allows `kms:CreateGrant`,
    # `kms:DescribeKey`, `kms:Decrypt/kms:GenerateDataKey` permissions to
    # the IAM identity using the key to invoke Wisdom.
    #
    # For more information about setting up a customer managed key for
    # Wisdom, see [Enable Amazon Connect Wisdom for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-wisdom.html).
    member server_side_encryption_configuration : AWS::Wisdom::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # The description of the knowledge base.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::KnowledgeBaseType, KnowledgeBaseType,
    {External, "EXTERNAL", ""},
    {Custom, "CUSTOM", ""},
    {QuickResponses, "QUICK_RESPONSES", ""},
  )

  class ListAssistantAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssistantAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about assistant associations.
    member assistant_association_summaries : ::Array(AWS::Wisdom::AssistantAssociationSummary), "assistantAssociationSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssistantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssistantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the assistants.
    member assistant_summaries : ::Array(AWS::Wisdom::AssistantSummary), "assistantSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListContentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListContentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the content.
    member content_summaries : ::Array(AWS::Wisdom::ContentSummary), "contentSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class ListImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about the import jobs.
    member import_job_summaries : ::Array(AWS::Wisdom::ImportJobSummary), "importJobSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListKnowledgeBasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListKnowledgeBasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the knowledge bases.
    member knowledge_base_summaries : ::Array(AWS::Wisdom::KnowledgeBaseSummary), "knowledgeBaseSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQuickResponsesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class ListQuickResponsesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about the quick responses.
    member quick_response_summaries : ::Array(AWS::Wisdom::QuickResponseSummary), "quickResponseSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response_summaries="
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
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # An error occurred when creating a recommendation.
  class NotifyRecommendationsReceivedError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the recommendation that is in error.
    member recommendation_id : ::String, "recommendationId"

    # A recommendation is causing an error.
    member message : ::String, "message"

    define_shape_methods
  end

  class NotifyRecommendationsReceivedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the session. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The identifiers of the recommendations.
    member recommendation_ids : ::Array(::String), "recommendationIds", required: true

    define_shape_methods
  end

  class NotifyRecommendationsReceivedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifiers of the recommendations.
    member recommendation_ids : ::Array(::String), "recommendationIds"

    # The identifiers of recommendations that are causing errors.
    member errors : ::Array(AWS::Wisdom::NotifyRecommendationsReceivedError), "errors"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::Order, Order,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  struct PreconditionFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided `revisionId` does not match, indicating the content has
  # been modified since it was last read.
  class PreconditionFailedException < ServiceError
    json_error PreconditionFailedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::Priority, Priority,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  class QueryAssistantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The text to search for.
    member query_text : ::String, "queryText", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assistant_id="
      @assistant_id.inspect(io)
      io << ", query_text="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class QueryAssistantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the query.
    member results : ::Array(AWS::Wisdom::ResultData), "results", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " results="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Data associated with the QUERY RecommendationTriggerType.
  class QueryRecommendationTriggerData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text associated with the recommendation trigger.
    member text : ::String, "text"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The container quick response content.
  module QuickResponseContentProvider
    module Readers
      define_variant_readers(
        {as_content, Variants::Content, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content of the quick response.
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

    alias Type = Variants::Content | Unknown

    define_variant_factories(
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
                 when "content" then Variants::Content.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "QuickResponseContentProvider",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "QuickResponseContentProvider",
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
              in Variants::Content then "content"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Wisdom::QuickResponseContentProvider::Unknown"))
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
        pull.read_array { arr << ::AWS::Wisdom::QuickResponseContentProvider.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Wisdom::QuickResponseContentProvider.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Wisdom::QuickResponseContentProvider.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Wisdom::QuickResponseContentProvider.to_json(__v, json) } }
        end
      end
    end
  end

  # The content of the quick response stored in different media types.
  class QuickResponseContents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member plain_text : AWS::Wisdom::QuickResponseContentProvider::Type, "plainText", converter: AWS::Wisdom::QuickResponseContentProvider

    member markdown : AWS::Wisdom::QuickResponseContentProvider::Type, "markdown", converter: AWS::Wisdom::QuickResponseContentProvider

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plain_text="
      io << "[REDACTED]"
      io << ", markdown="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about the quick response.
  class QuickResponseData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the quick response.
    member quick_response_arn : ::String, "quickResponseArn", required: true

    # **Required.**
    # The identifier of the quick response.
    member quick_response_id : ::String, "quickResponseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the quick response.
    member name : ::String, "name", required: true

    # **Required.**
    # The media type of the quick response content.
    #
    # - Use `application/x.quickresponse;format=plain` for quick response
    #   written in plain text.
    # - Use `application/x.quickresponse;format=markdown` for quick response
    #   written in richtext.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The status of the quick response data.
    member status : (AWS::Wisdom::QuickResponseStatus | ::String), "status", converter: AWS::Wisdom::Converters::QuickResponseStatus, required: true

    # **Required.**
    # The timestamp when the quick response was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the quick response data was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The contents of the quick response.
    member contents : AWS::Wisdom::QuickResponseContents, "contents"

    # The description of the quick response.
    member description : ::String, "description"

    # The configuration information of the user groups that the quick
    # response is accessible to.
    member grouping_configuration : AWS::Wisdom::GroupingConfiguration, "groupingConfiguration"

    # The shortcut key of the quick response. The value should be unique
    # across the knowledge base.
    member shortcut_key : ::String, "shortcutKey"

    # The Amazon Resource Name (ARN) of the user who last updated the quick
    # response data.
    member last_modified_by : ::String, "lastModifiedBy"

    # Whether the quick response is active.
    member is_active : ::Bool, "isActive"

    # The Amazon Connect contact channels this quick response applies to.
    # The supported contact channel types include `Chat`.
    member channels : ::Array(::String), "channels"

    # The language code value for the language in which the quick response
    # is written.
    member language : ::String, "language"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response_arn="
      @quick_response_arn.inspect(io)
      io << ", quick_response_id="
      @quick_response_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", contents="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", shortcut_key="
      @shortcut_key.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", is_active="
      @is_active.inspect(io)
      io << ", channels="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The container of quick response data.
  module QuickResponseDataProvider
    module Readers
      define_variant_readers(
        {as_content, Variants::Content, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content of the quick response.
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

    alias Type = Variants::Content | Unknown

    define_variant_factories(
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
                 when "content" then Variants::Content.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "QuickResponseDataProvider",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "QuickResponseDataProvider",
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
              in Variants::Content then "content"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Wisdom::QuickResponseDataProvider::Unknown"))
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
        pull.read_array { arr << ::AWS::Wisdom::QuickResponseDataProvider.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Wisdom::QuickResponseDataProvider.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Wisdom::QuickResponseDataProvider.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Wisdom::QuickResponseDataProvider.to_json(__v, json) } }
        end
      end
    end
  end

  # The quick response fields to filter the quick response query results by.
  #
  # The following is the list of supported field names.
  #
  # - name
  # - description
  # - shortcutKey
  # - isActive
  # - channels
  # - language
  # - contentType
  # - createdTime
  # - lastModifiedTime
  # - lastModifiedBy
  # - groupingConfiguration.criteria
  # - groupingConfiguration.values
  class QuickResponseFilterField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute field to filter the quick responses by.
    member name : ::String, "name", required: true

    # **Required.**
    # The operator to use for filtering.
    member operator : (AWS::Wisdom::QuickResponseFilterOperator | ::String), "operator", converter: AWS::Wisdom::Converters::QuickResponseFilterOperator, required: true

    # The values of attribute field to filter the quick response by.
    member values : ::Array(::String), "values"

    # Whether to treat null value as a match for the attribute field.
    member include_no_existence : ::Bool, "includeNoExistence"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::QuickResponseFilterOperator, QuickResponseFilterOperator,
    {Equals, "EQUALS", ""},
    {Prefix, "PREFIX", ""},
  )

  # The quick response fields to order the quick response query results by.
  #
  # The following is the list of supported field names.
  #
  # - name
  # - description
  # - shortcutKey
  # - isActive
  # - channels
  # - language
  # - contentType
  # - createdTime
  # - lastModifiedTime
  # - lastModifiedBy
  # - groupingConfiguration.criteria
  # - groupingConfiguration.values
  class QuickResponseOrderField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute to order the quick response query results
    # by.
    member name : ::String, "name", required: true

    # The order at which the quick responses are sorted by.
    member order : (AWS::Wisdom::Order | ::String), "order", converter: AWS::Wisdom::Converters::Order

    define_shape_methods
  end

  # The quick response fields to query quick responses by.
  #
  # The following is the list of supported field names.
  #
  # - content
  # - name
  # - description
  # - shortcutKey
  class QuickResponseQueryField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute to query the quick responses by.
    member name : ::String, "name", required: true

    # **Required.**
    # The values of the attribute to query the quick responses by.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The operator to use for matching attribute field values in the query.
    member operator : (AWS::Wisdom::QuickResponseQueryOperator | ::String), "operator", converter: AWS::Wisdom::Converters::QuickResponseQueryOperator, required: true

    # Whether the query expects only exact matches on the attribute field
    # values. The results of the query will only include exact matches if
    # this parameter is set to false.
    member allow_fuzziness : ::Bool, "allowFuzziness"

    # The importance of the attribute field when calculating query result
    # relevancy scores. The value set for this parameter affects the
    # ordering of search results.
    member priority : (AWS::Wisdom::Priority | ::String), "priority", converter: AWS::Wisdom::Converters::Priority

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::QuickResponseQueryOperator, QuickResponseQueryOperator,
    {Contains, "CONTAINS", ""},
    {ContainsAndPrefix, "CONTAINS_AND_PREFIX", ""},
  )

  # Information about the import job.
  class QuickResponseSearchExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The quick response query expressions.
    member queries : ::Array(AWS::Wisdom::QuickResponseQueryField), "queries"

    # The configuration of filtering rules applied to quick response query
    # results.
    member filters : ::Array(AWS::Wisdom::QuickResponseFilterField), "filters"

    # The quick response attribute fields on which the query results are
    # ordered.
    member order_on_field : AWS::Wisdom::QuickResponseOrderField, "orderOnField"

    define_shape_methods
  end

  # The result of quick response search.
  class QuickResponseSearchResultData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the quick response.
    member quick_response_arn : ::String, "quickResponseArn", required: true

    # **Required.**
    # The identifier of the quick response.
    member quick_response_id : ::String, "quickResponseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the quick response.
    member name : ::String, "name", required: true

    # **Required.**
    # The media type of the quick response content.
    #
    # - Use `application/x.quickresponse;format=plain` for quick response
    #   written in plain text.
    # - Use `application/x.quickresponse;format=markdown` for quick response
    #   written in richtext.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The resource status of the quick response.
    member status : (AWS::Wisdom::QuickResponseStatus | ::String), "status", converter: AWS::Wisdom::Converters::QuickResponseStatus, required: true

    # **Required.**
    # The contents of the quick response.
    member contents : AWS::Wisdom::QuickResponseContents, "contents", required: true

    # **Required.**
    # The timestamp when the quick response was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the quick response search result data was last
    # modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Whether the quick response is active.
    member is_active : ::Bool, "isActive", required: true

    # The description of the quick response.
    member description : ::String, "description"

    # The configuration information of the user groups that the quick
    # response is accessible to.
    member grouping_configuration : AWS::Wisdom::GroupingConfiguration, "groupingConfiguration"

    # The shortcut key of the quick response. The value should be unique
    # across the knowledge base.
    member shortcut_key : ::String, "shortcutKey"

    # The Amazon Resource Name (ARN) of the user who last updated the quick
    # response search result data.
    member last_modified_by : ::String, "lastModifiedBy"

    # The Amazon Connect contact channels this quick response applies to.
    # The supported contact channel types include `Chat`.
    member channels : ::Array(::String), "channels"

    # The language code value for the language in which the quick response
    # is written.
    member language : ::String, "language"

    # The user defined contact attributes that are not resolved when the
    # search result is returned.
    member attributes_not_interpolated : ::Array(::String), "attributesNotInterpolated"

    # The user defined contact attributes that are resolved when the search
    # result is returned.
    member attributes_interpolated : ::Array(::String), "attributesInterpolated"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response_arn="
      @quick_response_arn.inspect(io)
      io << ", quick_response_id="
      @quick_response_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", contents="
      io << "[REDACTED]"
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", is_active="
      @is_active.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", shortcut_key="
      @shortcut_key.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", channels="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", attributes_not_interpolated="
      io << "[REDACTED]"
      io << ", attributes_interpolated="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::QuickResponseStatus, QuickResponseStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Created, "CREATED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # The summary information about the quick response.
  class QuickResponseSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the quick response.
    member quick_response_arn : ::String, "quickResponseArn", required: true

    # **Required.**
    # The identifier of the quick response.
    member quick_response_id : ::String, "quickResponseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the quick response.
    member name : ::String, "name", required: true

    # **Required.**
    # The media type of the quick response content.
    #
    # - Use `application/x.quickresponse;format=plain` for quick response
    #   written in plain text.
    # - Use `application/x.quickresponse;format=markdown` for quick response
    #   written in richtext.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The resource status of the quick response.
    member status : (AWS::Wisdom::QuickResponseStatus | ::String), "status", converter: AWS::Wisdom::Converters::QuickResponseStatus, required: true

    # **Required.**
    # The timestamp when the quick response was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the quick response summary was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the quick response.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the user who last updated the quick
    # response data.
    member last_modified_by : ::String, "lastModifiedBy"

    # Whether the quick response is active.
    member is_active : ::Bool, "isActive"

    # The Amazon Connect contact channels this quick response applies to.
    # The supported contact channel types include `Chat`.
    member channels : ::Array(::String), "channels"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response_arn="
      @quick_response_arn.inspect(io)
      io << ", quick_response_id="
      @quick_response_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", is_active="
      @is_active.inspect(io)
      io << ", channels="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Information about the recommendation.
  class RecommendationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the recommendation.
    member recommendation_id : ::String, "recommendationId", required: true

    # **Required.**
    # The recommended document.
    member document : AWS::Wisdom::Document, "document", required: true

    # The relevance score of the recommendation.
    member relevance_score : ::Float64, "relevanceScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # The relevance level of the recommendation.
    member relevance_level : (AWS::Wisdom::RelevanceLevel | ::String), "relevanceLevel", converter: AWS::Wisdom::Converters::RelevanceLevel

    # The type of recommendation.
    member type_ : (AWS::Wisdom::RecommendationType | ::String), "type", converter: AWS::Wisdom::Converters::RecommendationType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation_id="
      @recommendation_id.inspect(io)
      io << ", document="
      io << "[REDACTED]"
      io << ", relevance_score="
      @relevance_score.inspect(io)
      io << ", relevance_level="
      @relevance_level.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::RecommendationSourceType, RecommendationSourceType,
    {IssueDetection, "ISSUE_DETECTION", ""},
    {RuleEvaluation, "RULE_EVALUATION", ""},
    {Other, "OTHER", ""},
  )

  # A recommendation trigger provides context on the event that produced the
  # referenced recommendations. Recommendations are only referenced in
  # `recommendationIds` by a single RecommendationTrigger.
  class RecommendationTrigger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the recommendation trigger.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of recommendation trigger.
    member type_ : (AWS::Wisdom::RecommendationTriggerType | ::String), "type", converter: AWS::Wisdom::Converters::RecommendationTriggerType, required: true

    # **Required.**
    # The source of the recommendation trigger.
    #
    # - ISSUE_DETECTION: The corresponding recommendations were triggered by
    #   a Contact Lens issue.
    # - RULE_EVALUATION: The corresponding recommendations were triggered by
    #   a Contact Lens rule.
    member source : (AWS::Wisdom::RecommendationSourceType | ::String), "source", converter: AWS::Wisdom::Converters::RecommendationSourceType, required: true

    # **Required.**
    # A union type containing information related to the trigger.
    member data : AWS::Wisdom::RecommendationTriggerData::Type, "data", converter: AWS::Wisdom::RecommendationTriggerData, required: true

    # **Required.**
    # The identifiers of the recommendations.
    member recommendation_ids : ::Array(::String), "recommendationIds", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ", recommendation_ids="
      @recommendation_ids.inspect(io)
      io << ">"
    end
  end

  # A union type containing information related to the trigger.
  module RecommendationTriggerData
    module Readers
      define_variant_readers(
        {as_query, Variants::Query, AWS::Wisdom::QueryRecommendationTriggerData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Data associated with the QUERY RecommendationTriggerType.
      class Query
        getter value : AWS::Wisdom::QueryRecommendationTriggerData

        def initialize(@value : AWS::Wisdom::QueryRecommendationTriggerData)
        end

        include Readers
        override_variant_reader(as_query, AWS::Wisdom::QueryRecommendationTriggerData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Wisdom::QueryRecommendationTriggerData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Query | Unknown

    define_variant_factories(
      {query, Query, AWS::Wisdom::QueryRecommendationTriggerData},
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
                 when "query" then Variants::Query.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RecommendationTriggerData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RecommendationTriggerData",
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
              in Variants::Query then "query"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Wisdom::RecommendationTriggerData::Unknown"))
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
        pull.read_array { arr << ::AWS::Wisdom::RecommendationTriggerData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Wisdom::RecommendationTriggerData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Wisdom::RecommendationTriggerData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Wisdom::RecommendationTriggerData.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::RecommendationTriggerType, RecommendationTriggerType,
    {Query, "QUERY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::RecommendationType, RecommendationType,
    {KnowledgeContent, "KNOWLEDGE_CONTENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Wisdom::RelevanceLevel, RelevanceLevel,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  class RemoveKnowledgeBaseTemplateUriRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class RemoveKnowledgeBaseTemplateUriResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about how to render the content.
  class RenderingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A URI template containing exactly one variable in
    # `${variableName}`format. This can only be set for `EXTERNAL` knowledge
    # bases. For Salesforce, ServiceNow, and Zendesk, the variable must be
    # one of the following:
    #
    # - Salesforce: `Id`, `ArticleNumber`, `VersionNumber`, `Title`,
    #   `PublishStatus`, or `IsDeleted`
    # - ServiceNow: `number`, `short_description`, `sys_mod_count`,
    #   `workflow_state`, or `active`
    # - Zendesk: `id`, `title`, `updated_at`, or `draft`
    #
    # The variable is replaced with the actual value for a piece of content
    # when calling
    # [GetContent](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_GetContent.html).
    member template_uri : ::String, "templateUri"

    define_shape_methods
  end

  struct RequestTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request reached the service more than 15 minutes after the date
  # stamp on the request or more than 15 minutes after the request
  # expiration date (such as for pre-signed URLs), or the date stamp on the
  # request is more than 15 minutes in the future.
  class RequestTimeoutException < ServiceError
    json_error RequestTimeoutExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The specified resource name.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Information about the result.
  class ResultData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the result data.
    member result_id : ::String, "resultId", required: true

    # **Required.**
    # The document.
    member document : AWS::Wisdom::Document, "document", required: true

    # The relevance score of the results.
    member relevance_score : ::Float64, "relevanceScore", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result_id="
      @result_id.inspect(io)
      io << ", document="
      io << "[REDACTED]"
      io << ", relevance_score="
      @relevance_score.inspect(io)
      io << ">"
    end
  end

  class SearchContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The search expression to filter results.
    member search_expression : AWS::Wisdom::SearchExpression, "searchExpression", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class SearchContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about the content.
    member content_summaries : ::Array(AWS::Wisdom::ContentSummary), "contentSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The search expression.
  class SearchExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The search expression filters.
    member filters : ::Array(AWS::Wisdom::Filter), "filters", required: true

    define_shape_methods
  end

  class SearchQuickResponsesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should be a QUICK_RESPONSES
    # type knowledge base. Can be either the ID or the ARN. URLs cannot
    # contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The search expression for querying the quick response.
    member search_expression : AWS::Wisdom::QuickResponseSearchExpression, "searchExpression", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The [user-defined Amazon Connect contact
    # attributes](https://docs.aws.amazon.com/connect/latest/adminguide/connect-attrib-list.html#user-defined-attributes)
    # to be resolved when search results are returned.
    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", search_expression="
      @search_expression.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchQuickResponsesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the quick response search.
    member results : ::Array(AWS::Wisdom::QuickResponseSearchResultData), "results", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " results="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class SearchSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Wisdom assistant. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The search expression to filter results.
    member search_expression : AWS::Wisdom::SearchExpression, "searchExpression", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class SearchSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about the sessions.
    member session_summaries : ::Array(AWS::Wisdom::SessionSummary), "sessionSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The configuration information for the customer managed key used for
  # encryption.
  class ServerSideEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The customer managed key used for encryption. For more information
    # about setting up a customer managed key for Wisdom, see [Enable Amazon
    # Connect Wisdom for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-wisdom.html).
    # For information about valid ID values, see [Key identifiers
    # (KeyId)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id).
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You've exceeded your service quota. To perform the requested action,
  # remove some of the relevant resources, or use service quotas to request
  # a service quota increase.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Information about the session.
  class SessionData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the session.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The identifier of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The name of the session.
    member name : ::String, "name", required: true

    # The description of the session.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration information for the session integration.
    member integration_configuration : AWS::Wisdom::SessionIntegrationConfiguration, "integrationConfiguration"

    define_shape_methods
  end

  # The configuration information for the session integration.
  class SessionIntegrationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the integrated Amazon SNS topic used
    # for streaming chat messages.
    member topic_integration_arn : ::String, "topicIntegrationArn"

    define_shape_methods
  end

  # Summary information about the session.
  class SessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the session.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The identifier of the Wisdom assistant.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Wisdom assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    define_shape_methods
  end

  # Configuration information about the external data source.
  module SourceConfiguration
    module Readers
      define_variant_readers(
        {as_app_integrations, Variants::AppIntegrations, AWS::Wisdom::AppIntegrationsConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration information for Amazon AppIntegrations to automatically
      # ingest content.
      class AppIntegrations
        getter value : AWS::Wisdom::AppIntegrationsConfiguration

        def initialize(@value : AWS::Wisdom::AppIntegrationsConfiguration)
        end

        include Readers
        override_variant_reader(as_app_integrations, AWS::Wisdom::AppIntegrationsConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Wisdom::AppIntegrationsConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AppIntegrations | Unknown

    define_variant_factories(
      {app_integrations, AppIntegrations, AWS::Wisdom::AppIntegrationsConfiguration},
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
                 when "appIntegrations" then Variants::AppIntegrations.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SourceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SourceConfiguration",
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
              in Variants::AppIntegrations then "appIntegrations"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Wisdom::SourceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Wisdom::SourceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Wisdom::SourceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Wisdom::SourceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Wisdom::SourceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class StartContentUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The type of content to upload.
    member content_type : ::String, "contentType", required: true

    # The expected expiration time of the generated presigned URL, specified
    # in minutes.
    member presigned_url_time_to_live : ::Int32, "presignedUrlTimeToLive"

    define_shape_methods
  end

  class StartContentUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the upload.
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The URL of the upload.
    member url : ::String, "url", required: true

    # **Required.**
    # The expiration time of the URL as an epoch timestamp.
    member url_expiry : ::Time, "urlExpiry", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The headers to include in the upload.
    member headers_to_include : ::Hash(::String, ::String), "headersToInclude", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " upload_id="
      @upload_id.inspect(io)
      io << ", url="
      io << "[REDACTED]"
      io << ", url_expiry="
      @url_expiry.inspect(io)
      io << ", headers_to_include="
      @headers_to_include.inspect(io)
      io << ">"
    end
  end

  class StartImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    #
    # - For importing Wisdom quick responses, this should be a
    #   `QUICK_RESPONSES` type knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The type of the import job.
    #
    # - For importing quick response resource, set the value to
    #   `QUICK_RESPONSES`.
    member import_job_type : (AWS::Wisdom::ImportJobType | ::String), "importJobType", converter: AWS::Wisdom::Converters::ImportJobType, required: true

    # **Required.**
    # A pointer to the uploaded asset. This value is returned by
    # [StartContentUpload](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_StartContentUpload.html).
    member upload_id : ::String, "uploadId", required: true

    # The tags used to organize, track, or control access for this resource.
    member client_token : ::String, "clientToken"

    # The metadata fields of the imported Wisdom resources.
    member metadata : ::Hash(::String, ::String), "metadata"

    # The configuration information of the external source that the resource
    # data are imported from.
    member external_source_configuration : AWS::Wisdom::ExternalSourceConfiguration, "externalSourceConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The import job.
    member import_job : AWS::Wisdom::ImportJobData, "importJob"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " import_job="
      io << "[REDACTED]"
      io << ">"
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
    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The specified resource name.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # Amazon Connect Wisdom throws this exception if you have too many tags in
  # your tag set.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the content. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    # The `revisionId` of the content resource to update, taken from an
    # earlier call to `GetContent`, `GetContentSummary`, `SearchContent`, or
    # `ListContents`. If included, this argument acts as an optimistic lock
    # to ensure content was not modified since it was last read. If it has
    # been modified, this API throws a `PreconditionFailedException`.
    member revision_id : ::String, "revisionId"

    # The title of the content.
    member title : ::String, "title"

    # The URI for the article. If the knowledge base has a templateUri,
    # setting this argument overrides it for this piece of content. To
    # remove an existing `overrideLinkOurUri`, exclude this argument and set
    # `removeOverrideLinkOutUri` to true.
    member override_link_out_uri : ::String, "overrideLinkOutUri"

    # Unset the existing `overrideLinkOutUri` if it exists.
    member remove_override_link_out_uri : ::Bool, "removeOverrideLinkOutUri"

    # A key/value map to store attributes without affecting tagging or
    # recommendations. For example, when synchronizing data between an
    # external system and Wisdom, you can store an external version
    # identifier as metadata to utilize for determining drift.
    member metadata : ::Hash(::String, ::String), "metadata"

    # A pointer to the uploaded asset. This value is returned by
    # [StartContentUpload](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_StartContentUpload.html).
    member upload_id : ::String, "uploadId"

    define_shape_methods
  end

  class UpdateContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content.
    member content : AWS::Wisdom::ContentData, "content"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateKnowledgeBaseTemplateUriRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The template URI to update.
    member template_uri : ::String, "templateUri", required: true

    define_shape_methods
  end

  class UpdateKnowledgeBaseTemplateUriResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The knowledge base to update.
    member knowledge_base : AWS::Wisdom::KnowledgeBaseData, "knowledgeBase"

    define_shape_methods
  end

  class UpdateQuickResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base if you're storing Wisdom Content
    # resource to it. Can be either the ID or the ARN. URLs cannot contain
    # the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the quick response.
    member quick_response_id : ::String, "quickResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "quickResponseId"}

    # The name of the quick response.
    member name : ::String, "name"

    # The updated content of the quick response.
    member content : AWS::Wisdom::QuickResponseDataProvider::Type, "content", converter: AWS::Wisdom::QuickResponseDataProvider

    # The media type of the quick response content.
    #
    # - Use `application/x.quickresponse;format=plain` for quick response
    #   written in plain text.
    # - Use `application/x.quickresponse;format=markdown` for quick response
    #   written in richtext.
    member content_type : ::String, "contentType"

    # The updated grouping configuration of the quick response.
    member grouping_configuration : AWS::Wisdom::GroupingConfiguration, "groupingConfiguration"

    # Whether to remove the grouping configuration of the quick response.
    member remove_grouping_configuration : ::Bool, "removeGroupingConfiguration"

    # The updated description of the quick response.
    member description : ::String, "description"

    # Whether to remove the description from the quick response.
    member remove_description : ::Bool, "removeDescription"

    # The shortcut key of the quick response. The value should be unique
    # across the knowledge base.
    member shortcut_key : ::String, "shortcutKey"

    # Whether to remove the shortcut key of the quick response.
    member remove_shortcut_key : ::Bool, "removeShortcutKey"

    # Whether the quick response is active.
    member is_active : ::Bool, "isActive"

    # The Amazon Connect contact channels this quick response applies to.
    # The supported contact channel types include `Chat`.
    member channels : ::Array(::String), "channels"

    # The language code value for the language in which the quick response
    # is written. The supported language codes include `de_DE`, `en_US`,
    # `es_ES`, `fr_FR`, `id_ID`, `it_IT`, `ja_JP`, `ko_KR`, `pt_BR`,
    # `zh_CN`, `zh_TW`
    member language : ::String, "language"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", quick_response_id="
      @quick_response_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", remove_grouping_configuration="
      @remove_grouping_configuration.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", remove_description="
      @remove_description.inspect(io)
      io << ", shortcut_key="
      @shortcut_key.inspect(io)
      io << ", remove_shortcut_key="
      @remove_shortcut_key.inspect(io)
      io << ", is_active="
      @is_active.inspect(io)
      io << ", channels="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ">"
    end
  end

  class UpdateQuickResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The quick response.
    member quick_response : AWS::Wisdom::QuickResponseData, "quickResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by a service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
