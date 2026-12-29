require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::HealthLake
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Access is denied. Your account is not authorized to perform this
  # operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::AgentErrorType, AgentErrorType,
    {InternalServerException, "InternalServerException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {ValidationException, "ValidationException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
    {ThrottlingException, "ThrottlingException", ""},
  )

  # Represents a message sent to the agent during chat-based profile
  # customization.
  class AgentInputMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The text of your message to the agent.
    member body : ::String, "Body", required: true

    # **Required.**
    # The type of input message, which determines how the agent processes
    # your request. Valid values:
    #
    # - `normal`: A regular message to the agent.
    # - `confirmation_response`: A response to a confirmation request from
    #   the agent.
    member type_ : (AWS::HealthLake::AgentInputMessageType | ::String), "Type", converter: AWS::HealthLake::Converters::AgentInputMessageType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::AgentInputMessageType, AgentInputMessageType,
    {Normal, "normal", ""},
    {UserConfirmationResponse, "confirmation_response", ""},
  )

  # Represents the response stream type from the agent during chat-based
  # profile customization.
  module AgentOutputMessageStream
    module Readers
      define_variant_readers(
        {as_text_message_event, Variants::TextMessageEvent, AWS::HealthLake::TextMessageEvent},
        {as_progress_event, Variants::ProgressEvent, AWS::HealthLake::ProgressEvent},
        {as_heartbeat_event, Variants::HeartbeatEvent, AWS::HealthLake::HeartbeatEvent},
        {as_error_event, Variants::ErrorEvent, AWS::HealthLake::ErrorEvent},
        {as_end_of_output_event, Variants::EndOfOutputEvent, AWS::HealthLake::EndOfOutputEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An incremental text update from the agent.
      class TextMessageEvent
        getter value : AWS::HealthLake::TextMessageEvent

        def initialize(@value : AWS::HealthLake::TextMessageEvent)
        end

        include Readers
        override_variant_reader(as_text_message_event, AWS::HealthLake::TextMessageEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::HealthLake::TextMessageEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An incremental progress update from the agent.
      class ProgressEvent
        getter value : AWS::HealthLake::ProgressEvent

        def initialize(@value : AWS::HealthLake::ProgressEvent)
        end

        include Readers
        override_variant_reader(as_progress_event, AWS::HealthLake::ProgressEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::HealthLake::ProgressEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Periodically emitted event to keep the connection alive.
      class HeartbeatEvent
        getter value : AWS::HealthLake::HeartbeatEvent

        def initialize(@value : AWS::HealthLake::HeartbeatEvent)
        end

        include Readers
        override_variant_reader(as_heartbeat_event, AWS::HealthLake::HeartbeatEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::HealthLake::HeartbeatEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An exception encountered while serving the request.
      class ErrorEvent
        getter value : AWS::HealthLake::ErrorEvent

        def initialize(@value : AWS::HealthLake::ErrorEvent)
        end

        include Readers
        override_variant_reader(as_error_event, AWS::HealthLake::ErrorEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::HealthLake::ErrorEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The final event in the response stream from the agent during
      # chat-based profile customization. The caller can assume that the
      # stream has ended upon receiving this event.
      class EndOfOutputEvent
        getter value : AWS::HealthLake::EndOfOutputEvent

        def initialize(@value : AWS::HealthLake::EndOfOutputEvent)
        end

        include Readers
        override_variant_reader(as_end_of_output_event, AWS::HealthLake::EndOfOutputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::HealthLake::EndOfOutputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TextMessageEvent | Variants::ProgressEvent | Variants::HeartbeatEvent | Variants::ErrorEvent | Variants::EndOfOutputEvent | Unknown

    define_variant_factories(
      {text_message_event, TextMessageEvent, AWS::HealthLake::TextMessageEvent},
      {progress_event, ProgressEvent, AWS::HealthLake::ProgressEvent},
      {heartbeat_event, HeartbeatEvent, AWS::HealthLake::HeartbeatEvent},
      {error_event, ErrorEvent, AWS::HealthLake::ErrorEvent},
      {end_of_output_event, EndOfOutputEvent, AWS::HealthLake::EndOfOutputEvent},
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
                 when "TextMessageEvent" then Variants::TextMessageEvent.new(pull)
                 when "ProgressEvent"    then Variants::ProgressEvent.new(pull)
                 when "HeartbeatEvent"   then Variants::HeartbeatEvent.new(pull)
                 when "ErrorEvent"       then Variants::ErrorEvent.new(pull)
                 when "EndOfOutputEvent" then Variants::EndOfOutputEvent.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AgentOutputMessageStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgentOutputMessageStream",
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
              in Variants::TextMessageEvent then "TextMessageEvent"
              in Variants::ProgressEvent    then "ProgressEvent"
              in Variants::HeartbeatEvent   then "HeartbeatEvent"
              in Variants::ErrorEvent       then "ErrorEvent"
              in Variants::EndOfOutputEvent then "EndOfOutputEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("HealthLake::AgentOutputMessageStream::Unknown"))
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
        pull.read_array { arr << ::AWS::HealthLake::AgentOutputMessageStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::HealthLake::AgentOutputMessageStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::HealthLake::AgentOutputMessageStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::HealthLake::AgentOutputMessageStream.to_json(__v, json) } }
        end
      end
    end
  end

  # The analytics configuration for a data store.
  class AnalyticsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the analytics configuration.
    member status : (AWS::HealthLake::AnalyticsStatus | ::String), "Status", converter: AWS::HealthLake::Converters::AnalyticsStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::AnalyticsStatus, AnalyticsStatus,
    {Enabled, "ENABLED", ""},
    {Enabling, "ENABLING", ""},
    {Disabled, "DISABLED", ""},
    {Disabling, "DISABLING", ""},
    {Pausing, "PAUSING", ""},
    {Paused, "PAUSED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::AuthorizationStrategy, AuthorizationStrategy,
    {Smartv1, "SMART_ON_FHIR_V1", ""},
    {SmartOnFhir, "SMART_ON_FHIR", ""},
    {AwsAuth, "AWS_AUTH", ""},
  )

  # The backup configuration for the data store. Backup is in preview and is
  # available only to allowlisted accounts.
  class BackupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The backup status of the data store.
    member status : (AWS::HealthLake::BackupStatus | ::String), "Status", converter: AWS::HealthLake::Converters::BackupStatus

    # The type of backup.
    member backup_type : (AWS::HealthLake::BackupType | ::String), "BackupType", converter: AWS::HealthLake::Converters::BackupType

    # The number of days backup data is retained.
    member retention_period_in_days : ::Int32, "RetentionPeriodInDays"

    # Specifies whether tags are included in backups.
    member backup_tags_enabled : ::Bool, "BackupTagsEnabled", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::BackupStatus, BackupStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::BackupType, BackupType,
    {Continuous, "CONTINUOUS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::CmkType, CmkType,
    {CmCmk, "CUSTOMER_MANAGED_KMS_KEY", ""},
    {AoCmk, "AWS_OWNED_KMS_KEY", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The data store is in a transition state and the user requested action
  # cannot be performed.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Configuration for continuous backup (point-in-time) restore. Restore is
  # in preview and is available only to allowlisted accounts.
  class ContinuousBackupRestoreConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The point in time to restore the data store to, specified as a UTC
    # timestamp.
    member restore_point_time : ::Time, "RestorePointTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The request parameters for the `CreateDataTransformationProfile`
  # operation.
  class CreateDataTransformationProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source data format that this profile converts from (Consolidated
    # Clinical Document Architecture (C-CDA) or Comma-separated values
    # (CSV)).
    member source_format : (AWS::HealthLake::SourceFormat | ::String), "SourceFormat", converter: AWS::HealthLake::Converters::SourceFormat, required: true

    # **Required.**
    # The source for the initial profile content. Specify a built-in starter
    # profile, an existing profile version to clone, raw profile content for
    # CI/CD workflows, or a sample data file in Amazon S3.
    member source : AWS::HealthLake::CreateDataTransformationProfileSource::Type, "Source", converter: AWS::HealthLake::CreateDataTransformationProfileSource, required: true

    # The Amazon Web Services Key Management Service (Amazon Web Services
    # KMS) key identifier used to encrypt the profile content at rest.
    member kms_key_id : ::String, "KmsKeyId"

    # A human-readable description of the profile's purpose.
    member profile_description : ::String, "ProfileDescription"

    # **Required.**
    # A name for the data transformation profile.
    member profile_name : ::String, "ProfileName", required: true

    # The tags to associate with the profile at creation time.
    member tags : ::Hash(::String, ::String), "Tags"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_format="
      @source_format.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", profile_description="
      @profile_description.inspect(io)
      io << ", profile_name="
      @profile_name.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # The response from the `CreateDataTransformationProfile` operation.
  class CreateDataTransformationProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The version number of the newly created profile. The starting version
    # is always 0, which indicates the profile is in DRAFT state.
    member version : ::Int32, "Version", required: true

    # **Required.**
    # The source data format of the profile.
    member source_format : (AWS::HealthLake::SourceFormat | ::String), "SourceFormat", converter: AWS::HealthLake::Converters::SourceFormat, required: true

    # **Required.**
    # The target output format. Always `FHIR_R4`.
    member target_format : (AWS::HealthLake::TargetFormat | ::String), "TargetFormat", converter: AWS::HealthLake::Converters::TargetFormat, required: true

    # **Required.**
    # The name of the created profile.
    member profile_name : ::String, "ProfileName", required: true

    # **Required.**
    # The timestamp when the profile was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The source for initial content when creating a data transformation
  # profile. Specify exactly one variant: a built-in starter profile, an
  # existing profile version to clone, raw profile content, or a sample data
  # file.
  module CreateDataTransformationProfileSource
    module Readers
      define_variant_readers(
        {as_starter_profile, Variants::StarterProfile, AWS::HealthLake::StarterProfileSource},
        {as_existing_versioned_profile_id, Variants::ExistingVersionedProfileId, AWS::HealthLake::ExistingVersionedProfileSource},
        {as_profile_mapping, Variants::ProfileMapping, AWS::HealthLake::ProfileMappingSource},
        {as_sample_data, Variants::SampleData, AWS::HealthLake::SampleDataSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Creates the profile from a built-in starter profile. Valid only when
      # the source format is Consolidated Clinical Document Architecture
      # (C-CDA).
      class StarterProfile
        getter value : AWS::HealthLake::StarterProfileSource

        def initialize(@value : AWS::HealthLake::StarterProfileSource)
        end

        include Readers
        override_variant_reader(as_starter_profile, AWS::HealthLake::StarterProfileSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::HealthLake::StarterProfileSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Creates the profile by cloning an existing profile at a specific
      # version.
      class ExistingVersionedProfileId
        getter value : AWS::HealthLake::ExistingVersionedProfileSource

        def initialize(@value : AWS::HealthLake::ExistingVersionedProfileSource)
        end

        include Readers
        override_variant_reader(as_existing_versioned_profile_id, AWS::HealthLake::ExistingVersionedProfileSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::HealthLake::ExistingVersionedProfileSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Creates the profile from raw profile content that you provide
      # directly. Use this variant for continuous integration and continuous
      # delivery (CI/CD) workflows.
      class ProfileMapping
        getter value : AWS::HealthLake::ProfileMappingSource

        def initialize(@value : AWS::HealthLake::ProfileMappingSource)
        end

        include Readers
        override_variant_reader(as_profile_mapping, AWS::HealthLake::ProfileMappingSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::HealthLake::ProfileMappingSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Creates the profile from a sample data file stored in Amazon S3. Valid
      # only when the source format is Comma-separated values (CSV).
      class SampleData
        getter value : AWS::HealthLake::SampleDataSource

        def initialize(@value : AWS::HealthLake::SampleDataSource)
        end

        include Readers
        override_variant_reader(as_sample_data, AWS::HealthLake::SampleDataSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::HealthLake::SampleDataSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StarterProfile | Variants::ExistingVersionedProfileId | Variants::ProfileMapping | Variants::SampleData | Unknown

    define_variant_factories(
      {starter_profile, StarterProfile, AWS::HealthLake::StarterProfileSource},
      {existing_versioned_profile_id, ExistingVersionedProfileId, AWS::HealthLake::ExistingVersionedProfileSource},
      {profile_mapping, ProfileMapping, AWS::HealthLake::ProfileMappingSource},
      {sample_data, SampleData, AWS::HealthLake::SampleDataSource},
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
                 when "StarterProfile"             then Variants::StarterProfile.new(pull)
                 when "ExistingVersionedProfileId" then Variants::ExistingVersionedProfileId.new(pull)
                 when "ProfileMapping"             then Variants::ProfileMapping.new(pull)
                 when "SampleData"                 then Variants::SampleData.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CreateDataTransformationProfileSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CreateDataTransformationProfileSource",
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
              in Variants::StarterProfile             then "StarterProfile"
              in Variants::ExistingVersionedProfileId then "ExistingVersionedProfileId"
              in Variants::ProfileMapping             then "ProfileMapping"
              in Variants::SampleData                 then "SampleData"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("HealthLake::CreateDataTransformationProfileSource::Unknown"))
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
        pull.read_array { arr << ::AWS::HealthLake::CreateDataTransformationProfileSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::HealthLake::CreateDataTransformationProfileSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::HealthLake::CreateDataTransformationProfileSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::HealthLake::CreateDataTransformationProfileSource.to_json(__v, json) } }
        end
      end
    end
  end

  class CreateFHIRDatastoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data store name (user-generated).
    member datastore_name : ::String, "DatastoreName"

    # **Required.**
    # The FHIR release version supported by the data store. Current support
    # is for version `R4`.
    member datastore_type_version : (AWS::HealthLake::FHIRVersion | ::String), "DatastoreTypeVersion", converter: AWS::HealthLake::Converters::FHIRVersion, required: true

    # The server-side encryption key configuration for a customer-provided
    # encryption key specified for creating a data store.
    member sse_configuration : AWS::HealthLake::SseConfiguration, "SseConfiguration"

    # An optional parameter to preload (import) open source Synthea FHIR
    # data upon creation of the data store.
    member preload_data_config : AWS::HealthLake::PreloadDataConfig, "PreloadDataConfig"

    # An optional user-provided token to ensure API idempotency.
    member client_token : ::String, "ClientToken"

    # The resource tags applied to a data store when it is created.
    member tags : ::Array(AWS::HealthLake::Tag), "Tags"

    # The identity provider configuration to use for the data store.
    member identity_provider_configuration : AWS::HealthLake::IdentityProviderConfiguration, "IdentityProviderConfiguration"

    # The analytics configuration for the data store.
    member analytics_configuration : AWS::HealthLake::AnalyticsConfiguration, "AnalyticsConfiguration"

    # The natural language processing (NLP) configuration for the data
    # store.
    member nlp_configuration : AWS::HealthLake::NlpConfiguration, "NlpConfiguration"

    # The profile configuration for the data store.
    member profile_configuration : AWS::HealthLake::ProfileConfiguration, "ProfileConfiguration"

    # The backup configuration for the data store. Backup is in preview and
    # is available only to allowlisted accounts.
    member backup_configuration : AWS::HealthLake::BackupConfiguration, "BackupConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFHIRDatastoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "DatastoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the data store.
    member datastore_arn : ::String, "DatastoreArn", required: true

    # **Required.**
    # The data store status.
    member datastore_status : (AWS::HealthLake::DatastoreStatus | ::String), "DatastoreStatus", converter: AWS::HealthLake::Converters::DatastoreStatus, required: true

    # **Required.**
    # The Amazon Web Services endpoint created for the data store.
    member datastore_endpoint : ::String, "DatastoreEndpoint", required: true

    define_shape_methods
  end

  # Contains summary information about a data transformation profile. To
  # retrieve profile content, call `GetDataTransformationProfile`.
  class DataTransformationProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The latest version number of the profile.
    member version : ::Int32, "Version", required: true

    # **Required.**
    # The source data format that this profile converts from.
    member source_format : (AWS::HealthLake::SourceFormat | ::String), "SourceFormat", converter: AWS::HealthLake::Converters::SourceFormat, required: true

    # **Required.**
    # The target output format of the profile.
    member target_format : (AWS::HealthLake::TargetFormat | ::String), "TargetFormat", converter: AWS::HealthLake::Converters::TargetFormat, required: true

    # The name of the profile.
    member profile_name : ::String, "ProfileName"

    # A description of the profile's purpose.
    member profile_description : ::String, "ProfileDescription"

    # The timestamp when the profile was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains summary information about a specific version of a data
  # transformation profile. To retrieve profile content, call
  # `GetDataTransformationProfile`.
  class DataTransformationProfileVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The version number.
    member version : ::Int32, "Version", required: true

    # **Required.**
    # The source data format that this profile converts from.
    member source_format : (AWS::HealthLake::SourceFormat | ::String), "SourceFormat", converter: AWS::HealthLake::Converters::SourceFormat, required: true

    # **Required.**
    # The target output format of the profile.
    member target_format : (AWS::HealthLake::TargetFormat | ::String), "TargetFormat", converter: AWS::HealthLake::Converters::TargetFormat, required: true

    # The name of the profile.
    member profile_name : ::String, "ProfileName"

    # A description of what changed in this version.
    member change_description : ::String, "ChangeDescription"

    # The timestamp when this version was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The Amazon S3 output configuration for a data transformation job,
  # including the output location and encryption settings.
  class DataTransformationS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 URI where HealthLake writes the converted output files.
    member s3_uri : ::String, "S3Uri", required: true

    # **Required.**
    # The Amazon Web Services Key Management Service (Amazon Web Services
    # KMS) key identifier used to encrypt the transformation job output
    # written to Amazon S3.
    member kms_key_id : ::String, "KmsKeyId", required: true

    define_shape_methods
  end

  # The backup status information for the data store. Backup is in preview
  # and is available only to allowlisted accounts.
  class DatastoreBackupStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The backup configuration for the data store.
    member configuration : AWS::HealthLake::BackupConfiguration, "Configuration"

    # The time backup was enabled on the data store.
    member backup_enabled_at : ::Time, "BackupEnabledAt", converter: AWS::JSON::EpochSecondsConverter

    # The earliest point in time the data store can be restored to.
    member earliest_restore_point : ::Time, "EarliestRestorePoint", converter: AWS::JSON::EpochSecondsConverter

    # The latest point in time the data store can be restored to.
    member latest_restore_point : ::Time, "LatestRestorePoint", converter: AWS::JSON::EpochSecondsConverter

    # The time the retained backup data is scheduled for permanent deletion.
    member scheduled_permanent_deletion_time : ::Time, "ScheduledPermanentDeletionTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The filters applied to a data store query.
  class DatastoreFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filter data store results by name.
    member datastore_name : ::String, "DatastoreName"

    # Filter data store results by status.
    member datastore_status : (AWS::HealthLake::DatastoreStatus | ::String), "DatastoreStatus", converter: AWS::HealthLake::Converters::DatastoreStatus

    # Filter to set cutoff dates for records. All data stores created before
    # the specified date are included in the results.
    member created_before : ::Time, "CreatedBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filter to set cutoff dates for records. All data stores created after
    # the specified date are included in the results.
    member created_after : ::Time, "CreatedAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The data store properties.
  class DatastoreProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "DatastoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) used in the creation of the data store.
    member datastore_arn : ::String, "DatastoreArn", required: true

    # **Required.**
    # The data store status.
    member datastore_status : (AWS::HealthLake::DatastoreStatus | ::String), "DatastoreStatus", converter: AWS::HealthLake::Converters::DatastoreStatus, required: true

    # **Required.**
    # The FHIR release version supported by the data store. Current support
    # is for version `R4`.
    member datastore_type_version : (AWS::HealthLake::FHIRVersion | ::String), "DatastoreTypeVersion", converter: AWS::HealthLake::Converters::FHIRVersion, required: true

    # **Required.**
    # The Amazon Web Services endpoint for the data store.
    member datastore_endpoint : ::String, "DatastoreEndpoint", required: true

    # The data store name.
    member datastore_name : ::String, "DatastoreName"

    # The time the data store was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The server-side encryption key configuration for a customer provided
    # encryption key.
    member sse_configuration : AWS::HealthLake::SseConfiguration, "SseConfiguration"

    # The preloaded Synthea data configuration for the data store.
    member preload_data_config : AWS::HealthLake::PreloadDataConfig, "PreloadDataConfig"

    # The identity provider selected during data store creation.
    member identity_provider_configuration : AWS::HealthLake::IdentityProviderConfiguration, "IdentityProviderConfiguration"

    # The error cause for the current data store operation.
    member error_cause : AWS::HealthLake::ErrorCause, "ErrorCause"

    # The natural language processing (NLP) configuration for the data
    # store.
    member nlp_configuration : AWS::HealthLake::NlpConfiguration, "NlpConfiguration"

    # The analytics configuration for the data store.
    member analytics_configuration : AWS::HealthLake::AnalyticsConfiguration, "AnalyticsConfiguration"

    # The profile configuration for the data store.
    member profile_configuration : AWS::HealthLake::ProfileConfiguration, "ProfileConfiguration"

    # The backup status information for the data store. Backup is in preview
    # and is available only to allowlisted accounts.
    member backup_status_info : AWS::HealthLake::DatastoreBackupStatus, "BackupStatusInfo"

    define_shape_methods
  end

  # The status of a data store.
  ::AWS::Core.define_aws_enum(::AWS::HealthLake::DatastoreStatus, DatastoreStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # The request parameters for the `DeleteDataTransformationProfile`
  # operation.
  class DeleteDataTransformationProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the profile to delete.
    member profile_id : ::String, "ProfileId", required: true

    define_shape_methods
  end

  # The response from the `DeleteDataTransformationProfile` operation.
  class DeleteDataTransformationProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deleted profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The timestamp when the profile was deleted.
    member deletion_time : ::Time, "DeletionTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the deleted profile.
    member profile_name : ::String, "ProfileName"

    define_shape_methods
  end

  class DeleteFHIRDatastoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services-generated identifier for the data store to be
    # deleted.
    member datastore_id : ::String, "DatastoreId", required: true

    define_shape_methods
  end

  class DeleteFHIRDatastoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services-generated ID for the deleted data store.
    member datastore_id : ::String, "DatastoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that grants access permission to
    # HealthLake.
    member datastore_arn : ::String, "DatastoreArn", required: true

    # **Required.**
    # The data store status.
    member datastore_status : (AWS::HealthLake::DatastoreStatus | ::String), "DatastoreStatus", converter: AWS::HealthLake::Converters::DatastoreStatus, required: true

    # **Required.**
    # The Amazon Web Services endpoint of the data store to be deleted.
    member datastore_endpoint : ::String, "DatastoreEndpoint", required: true

    define_shape_methods
  end

  # The request parameters for the `DescribeDataTransformationJob`
  # operation.
  class DescribeDataTransformationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the data transformation job to describe.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  # The response from the `DescribeDataTransformationJob` operation.
  class DescribeDataTransformationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The properties of the data transformation job, including status,
    # configuration, and progress information.
    member transformation_job_properties : AWS::HealthLake::TransformationJobProperties, "TransformationJobProperties", required: true

    define_shape_methods
  end

  class DescribeFHIRDatastoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "DatastoreId", required: true

    define_shape_methods
  end

  class DescribeFHIRDatastoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store properties.
    member datastore_properties : AWS::HealthLake::DatastoreProperties, "DatastoreProperties", required: true

    define_shape_methods
  end

  class DescribeFHIRExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier from which FHIR data is being exported from.
    member datastore_id : ::String, "DatastoreId", required: true

    # **Required.**
    # The export job identifier.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeFHIRExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The export job properties.
    member export_job_properties : AWS::HealthLake::ExportJobProperties, "ExportJobProperties", required: true

    define_shape_methods
  end

  class DescribeFHIRImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "DatastoreId", required: true

    # **Required.**
    # The import job identifier.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeFHIRImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The import job properties.
    member import_job_properties : AWS::HealthLake::ImportJobProperties, "ImportJobProperties", required: true

    define_shape_methods
  end

  # Contains the final response event from the agent, including the response
  # message, response options, and conversation ID.
  class EndOfOutputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The final response message from the agent.
    member final_response_message : ::String, "FinalResponseMessage", required: true

    # The response options that you can use to easily answer follow-up
    # questions from the agent.
    member options : ::Array(::String), "Options"

    # The conversation ID of the request. You can use this ID to continue
    # the profile mapping based on this request's context at a later time.
    member conversation_id : ::String, "ConversationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " final_response_message="
      io << "[REDACTED]"
      io << ", options="
      io << "[REDACTED]"
      io << ", conversation_id="
      @conversation_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::ErrorCategory, ErrorCategory,
    {RetryableError, "RETRYABLE_ERROR", ""},
    {NonRetryableError, "NON_RETRYABLE_ERROR", ""},
  )

  # The error information for `CreateFHIRDatastore` and
  # `DeleteFHIRDatastore` actions.
  class ErrorCause
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message text for `ErrorCause`.
    member error_message : ::String, "ErrorMessage"

    # The error category for `ErrorCause`.
    member error_category : (AWS::HealthLake::ErrorCategory | ::String), "ErrorCategory", converter: AWS::HealthLake::Converters::ErrorCategory

    define_shape_methods
  end

  # The type of an event that returns an exception encountered while serving
  # the request.
  class ErrorEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the exception.
    member error : (AWS::HealthLake::AgentErrorType | ::String), "Error", converter: AWS::HealthLake::Converters::AgentErrorType, required: true

    # **Required.**
    # The exception message.
    member message : ::String, "Message", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      @error.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Identifies an existing data transformation profile and version to clone
  # when creating a new profile.
  class ExistingVersionedProfileSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the existing profile to clone from.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The version number of the existing profile to clone from.
    member version : ::Int32, "Version", required: true

    define_shape_methods
  end

  # The properties of a FHIR export job.
  class ExportJobProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The export job identifier.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The export job status.
    member job_status : (AWS::HealthLake::JobStatus | ::String), "JobStatus", converter: AWS::HealthLake::Converters::JobStatus, required: true

    # **Required.**
    # The time the export job was initiated.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The data store identifier from which files are being exported.
    member datastore_id : ::String, "DatastoreId", required: true

    # **Required.**
    # The output data configuration supplied when the export job was
    # created.
    member output_data_config : AWS::HealthLake::OutputDataConfig::Type, "OutputDataConfig", converter: AWS::HealthLake::OutputDataConfig, required: true

    # The export job name.
    member job_name : ::String, "JobName"

    # The time the export job completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) used during the initiation of the
    # export job.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # An explanation of any errors that might have occurred during the
    # export job.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The FHIR version supported by the data store.
  ::AWS::Core.define_aws_enum(::AWS::HealthLake::FHIRVersion, FHIRVersion,
    {R4, "R4", ""},
  )

  struct FailedDependencyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # A dependent service failed to fulfill the request.
  class FailedDependencyException < ServiceError
    json_error FailedDependencyExceptionPayload, message: message, message_key: "Message"
  end

  # The request parameters for the `GetDataTransformationProfile` operation.
  class GetDataTransformationProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the profile to retrieve.
    member profile_id : ::String, "ProfileId", required: true

    # The version number to retrieve. Specify 0 to retrieve the DRAFT
    # version. If you omit this parameter, the service returns the latest
    # published version.
    member profile_version : ::Int32, "ProfileVersion"

    define_shape_methods
  end

  # The response from the `GetDataTransformationProfile` operation.
  class GetDataTransformationProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The version number of the retrieved profile.
    member version : ::Int32, "Version", required: true

    # **Required.**
    # The source data format of the profile.
    member source_format : (AWS::HealthLake::SourceFormat | ::String), "SourceFormat", converter: AWS::HealthLake::Converters::SourceFormat, required: true

    # **Required.**
    # The target output format of the profile.
    member target_format : (AWS::HealthLake::TargetFormat | ::String), "TargetFormat", converter: AWS::HealthLake::Converters::TargetFormat, required: true

    # **Required.**
    # The profile content as a map of file paths to content strings.
    member profile_mapping : ::Hash(::String, ::String), "ProfileMapping", required: true

    # **Required.**
    # The timestamp when this version was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the profile.
    member profile_name : ::String, "ProfileName"

    # The description of the profile.
    member profile_description : ::String, "ProfileDescription"

    # A description of what changed in this version.
    member change_description : ::String, "ChangeDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", source_format="
      @source_format.inspect(io)
      io << ", target_format="
      @target_format.inspect(io)
      io << ", profile_mapping="
      io << "[REDACTED]"
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", profile_name="
      @profile_name.inspect(io)
      io << ", profile_description="
      @profile_description.inspect(io)
      io << ", change_description="
      @change_description.inspect(io)
      io << ">"
    end
  end

  # The type for a periodically emitted event to keep the connection alive.
  class HeartbeatEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The identity provider configuration selected when the data store was
  # created.
  class IdentityProviderConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The authorization strategy selected when the HealthLake data store is
    # created.
    #
    # **Note:**
    #
    # HealthLake provides support for both SMART on FHIR V1 and V2 as
    # described below.
    #
    # - `SMART_ON_FHIR_V1` – Support for only SMART on FHIR V1, which
    #   includes `read` (read/search) and `write` (create/update/delete)
    #   permissions.
    # - `SMART_ON_FHIR` – Support for both SMART on FHIR V1 and V2, which
    #   includes `create`, `read`, `update`, `delete`, and `search`
    #   permissions.
    # - `Amazon Web Services_AUTH` – The default HealthLake authorization
    #   strategy; not affiliated with SMART on FHIR.
    member authorization_strategy : (AWS::HealthLake::AuthorizationStrategy | ::String), "AuthorizationStrategy", converter: AWS::HealthLake::Converters::AuthorizationStrategy, required: true

    # The parameter to enable SMART on FHIR fine-grained authorization for
    # the data store.
    member fine_grained_authorization_enabled : ::Bool, "FineGrainedAuthorizationEnabled", default: false

    # The JSON metadata elements to use in your identity provider
    # configuration. Required elements are listed based on the launch
    # specification of the SMART application. For more information on all
    # possible elements, see
    # [Metadata](https://build.fhir.org/ig/HL7/smart-app-launch/conformance.html#metadata)
    # in SMART's App Launch specification.
    #
    # `authorization_endpoint`: The URL to the OAuth2 authorization
    # endpoint.
    #
    # `grant_types_supported`: An array of grant types that are supported at
    # the token endpoint. You must provide at least one grant type option.
    # Valid options are `authorization_code` and `client_credentials`.
    #
    # `token_endpoint`: The URL to the OAuth2 token endpoint.
    #
    # `capabilities`: An array of strings of the SMART capabilities that the
    # authorization server supports.
    #
    # `code_challenge_methods_supported`: An array of strings of supported
    # PKCE code challenge methods. You must include the `S256` method in the
    # array of PKCE code challenge methods.
    member metadata : ::String, "Metadata"

    # The Amazon Resource Name (ARN) of the Lambda function to use to decode
    # the access token created by the authorization server.
    member idp_lambda_arn : ::String, "IdpLambdaArn"

    define_shape_methods
  end

  # The import job properties.
  class ImportJobProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The import job identifier.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The import job status.
    member job_status : (AWS::HealthLake::JobStatus | ::String), "JobStatus", converter: AWS::HealthLake::Converters::JobStatus, required: true

    # **Required.**
    # The time the import job was submitted for processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "DatastoreId", required: true

    # **Required.**
    # The input data configuration supplied when the import job was created.
    member input_data_config : AWS::HealthLake::InputDataConfig::Type, "InputDataConfig", converter: AWS::HealthLake::InputDataConfig, required: true

    # The import job name.
    member job_name : ::String, "JobName"

    # The time the import job was completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    member job_output_data_config : AWS::HealthLake::OutputDataConfig::Type, "JobOutputDataConfig", converter: AWS::HealthLake::OutputDataConfig

    # Displays the progress of the import job, including total resources
    # scanned, total resources imported, and total size of data imported.
    member job_progress_report : AWS::HealthLake::JobProgressReport, "JobProgressReport"

    # The Amazon Resource Name (ARN) that grants HealthLake access to the
    # input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # An explanation of any errors that might have occurred during the FHIR
    # import job.
    member message : ::String, "Message"

    # The validation level of the import job.
    member validation_level : (AWS::HealthLake::ValidationLevel | ::String), "ValidationLevel", converter: AWS::HealthLake::Converters::ValidationLevel

    define_shape_methods
  end

  # The import job input properties.
  module InputDataConfig
    module Readers
      define_variant_readers(
        {as_s3_uri, Variants::S3Uri, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The `S3Uri` is the user-specified Amazon S3 location of the FHIR data
      # to be imported into HealthLake.
      class S3Uri
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_uri, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Uri | Unknown

    define_variant_factories(
      {s3_uri, S3Uri, ::String},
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
                 when "S3Uri" then Variants::S3Uri.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InputDataConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InputDataConfig",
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
              in Variants::S3Uri then "S3Uri"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("HealthLake::InputDataConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::HealthLake::InputDataConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::HealthLake::InputDataConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::HealthLake::InputDataConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::HealthLake::InputDataConfig.to_json(__v, json) } }
        end
      end
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An unknown internal error occurred in the service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # The progress report for the import job.
  class JobProgressReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of files scanned from the Amazon S3 input bucket.
    member total_number_of_scanned_files : ::Int64, "TotalNumberOfScannedFiles"

    # The size (in MB) of files scanned from the Amazon S3 input bucket.
    member total_size_of_scanned_files_in_mb : ::Float64, "TotalSizeOfScannedFilesInMB", converter: AWS::JSON::Float64Converter

    # The number of files imported.
    member total_number_of_imported_files : ::Int64, "TotalNumberOfImportedFiles"

    # The number of resources scanned from the Amazon S3 input bucket.
    member total_number_of_resources_scanned : ::Int64, "TotalNumberOfResourcesScanned"

    # The number of resources imported.
    member total_number_of_resources_imported : ::Int64, "TotalNumberOfResourcesImported"

    # The number of resources that failed due to customer error.
    member total_number_of_resources_with_customer_error : ::Int64, "TotalNumberOfResourcesWithCustomerError"

    # The number of files that failed to be read from the Amazon S3 input
    # bucket due to customer error.
    member total_number_of_files_read_with_customer_error : ::Int64, "TotalNumberOfFilesReadWithCustomerError"

    # The number of non-FHIR files scanned from the Amazon S3 input bucket.
    member total_number_of_scanned_non_fhir_files : ::Int64, "TotalNumberOfScannedNonFhirFiles"

    # The size (in MB) of non-FHIR files scanned from the Amazon S3 input
    # bucket.
    member total_size_of_scanned_non_fhir_files_in_mb : ::Float64, "TotalSizeOfScannedNonFhirFilesInMB", converter: AWS::JSON::Float64Converter

    # The number of non-FHIR files imported.
    member total_number_of_imported_non_fhir_files : ::Int64, "TotalNumberOfImportedNonFhirFiles"

    # The number of non-FHIR resources scanned from the Amazon S3 input
    # bucket.
    member total_number_of_non_fhir_resources_scanned : ::Int64, "TotalNumberOfNonFhirResourcesScanned"

    # The number of non-FHIR resources imported.
    member total_number_of_non_fhir_resources_imported : ::Int64, "TotalNumberOfNonFhirResourcesImported"

    # The number of non-FHIR resources that failed due to customer error.
    member total_number_of_non_fhir_resources_with_customer_error : ::Int64, "TotalNumberOfNonFhirResourcesWithCustomerError"

    # The number of non-FHIR files that failed to be read from the Amazon S3
    # input bucket due to customer error.
    member total_number_of_non_fhir_files_read_with_customer_error : ::Int64, "TotalNumberOfNonFhirFilesReadWithCustomerError"

    # The transaction rate the import job is processed at.
    member throughput : ::Float64, "Throughput", converter: AWS::JSON::Float64Converter

    # Number of CCDA files successfully transformed during the import's
    # transformation phase. Populated only for import jobs that use the
    # two-Step-Function (transformation + ingestion) flow; null for legacy
    # single-SF imports and for pure FHIR imports that skip transformation.
    member total_files_converted : ::Int64, "TotalFilesConverted"

    # Number of FHIR resources produced by the transformation phase.
    # Populated only for import jobs that use the two-Step-Function flow;
    # null for legacy single-SF imports and for pure FHIR imports.
    member total_resources_generated : ::Int64, "TotalResourcesGenerated"

    define_shape_methods
  end

  # The status of a job.
  ::AWS::Core.define_aws_enum(::AWS::HealthLake::JobStatus, JobStatus,
    {Submitted, "SUBMITTED", ""},
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {CancelSubmitted, "CANCEL_SUBMITTED", ""},
    {CancelInProgress, "CANCEL_IN_PROGRESS", ""},
    {CancelCompleted, "CANCEL_COMPLETED", ""},
    {CancelFailed, "CANCEL_FAILED", ""},
  )

  # The customer-managed-key (CMK) used when creating a data store. If a
  # customer-owned key is not specified, an Amazon Web Services-owned key is
  # used for encryption.
  class KmsEncryptionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of customer-managed-key (CMK) used for encryption.
    member cmk_type : (AWS::HealthLake::CmkType | ::String), "CmkType", converter: AWS::HealthLake::Converters::CmkType, required: true

    # The Key Management Service (KMS) encryption key id/alias used to
    # encrypt the data store contents at rest.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  # The request parameters for the `ListDataTransformationJobs` operation.
  class ListDataTransformationJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of jobs to return per page. If you don't specify a
    # value, the service returns up to 100 results.
    member max_results : ::Int32, "MaxResults"

    # The pagination token from a previous response. Pass this value to
    # retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # Filters the results to include only jobs with the specified status.
    member job_status : (AWS::HealthLake::TransformationJobStatus | ::String), "JobStatus", converter: AWS::HealthLake::Converters::TransformationJobStatus

    # Filters the results to include only jobs with the specified name.
    member job_name : ::String, "JobName"

    # Filters the results to include only jobs submitted at or after this
    # timestamp.
    member submitted_after : ::Time, "SubmittedAfter", converter: AWS::JSON::EpochSecondsConverter

    # Filters the results to include only jobs submitted at or before this
    # timestamp.
    member submitted_before : ::Time, "SubmittedBefore", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The response from the `ListDataTransformationJobs` operation.
  class ListDataTransformationJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of data transformation job summaries.
    member items : ::Array(AWS::HealthLake::TransformationJobSummary), "Items", required: true

    # The pagination token to use in the next request. If this value is
    # `null`, there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The request parameters for the `ListDataTransformationProfileVersions`
  # operation.
  class ListDataTransformationProfileVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the profile whose versions to list.
    member profile_id : ::String, "ProfileId", required: true

    # The maximum number of profile versions to return per page. If you
    # don't specify a value, the service returns up to 100 results.
    member max_results : ::Int32, "MaxResults"

    # The pagination token from a previous response. Pass this value to
    # retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The response from the `ListDataTransformationProfileVersions` operation.
  class ListDataTransformationProfileVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of data transformation profile version summaries.
    member items : ::Array(AWS::HealthLake::DataTransformationProfileVersionSummary), "Items", required: true

    # The pagination token to use in the next request. If this value is
    # `null`, there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The request parameters for the `ListDataTransformationProfiles`
  # operation.
  class ListDataTransformationProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Filters the results by source data format.
    member source_format : (AWS::HealthLake::SourceFormat | ::String), "SourceFormat", converter: AWS::HealthLake::Converters::SourceFormat, required: true

    # The maximum number of profiles to return per page. If you don't
    # specify a value, the service returns up to 100 results.
    member max_results : ::Int32, "MaxResults"

    # The pagination token from a previous response. Pass this value to
    # retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The response from the `ListDataTransformationProfiles` operation.
  class ListDataTransformationProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of data transformation profile summaries.
    member items : ::Array(AWS::HealthLake::DataTransformationProfileSummary), "Items", required: true

    # The pagination token to use in the next request. If this value is
    # `null`, there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFHIRDatastoresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List all filters associated with a FHIR data store request.
    member filter : AWS::HealthLake::DatastoreFilter, "Filter"

    # The token used to retrieve the next page of data stores when results
    # are paginated.
    member next_token : ::String, "NextToken"

    # The maximum number of data stores returned on a page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListFHIRDatastoresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The properties associated with all listed data stores.
    member datastore_properties_list : ::Array(AWS::HealthLake::DatastoreProperties), "DatastorePropertiesList", required: true

    # The pagination token used to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFHIRExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Limits the response to the export job with the specified data store
    # ID.
    member datastore_id : ::String, "DatastoreId", required: true

    # A pagination token used to identify the next page of results to
    # return.
    member next_token : ::String, "NextToken"

    # Limits the number of results returned for a ListFHIRExportJobs to a
    # maximum quantity specified by the user.
    member max_results : ::Int32, "MaxResults"

    # Limits the response to the export job with the specified job name.
    member job_name : ::String, "JobName"

    # Limits the response to export jobs with the specified job status.
    member job_status : (AWS::HealthLake::JobStatus | ::String), "JobStatus", converter: AWS::HealthLake::Converters::JobStatus

    # Limits the response to FHIR export jobs submitted before a user-
    # specified date.
    member submitted_before : ::Time, "SubmittedBefore", converter: AWS::JSON::EpochSecondsConverter

    # Limits the response to FHIR export jobs submitted after a
    # user-specified date.
    member submitted_after : ::Time, "SubmittedAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ListFHIRExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The properties of listed FHIR export jobs.
    member export_job_properties_list : ::Array(AWS::HealthLake::ExportJobProperties), "ExportJobPropertiesList", required: true

    # The pagination token used to identify the next page of results to
    # return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFHIRImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Limits the response to the import job with the specified data store
    # ID.
    member datastore_id : ::String, "DatastoreId", required: true

    # The pagination token used to identify the next page of results to
    # return.
    member next_token : ::String, "NextToken"

    # Limits the number of results returned for `ListFHIRImportJobs` to a
    # maximum quantity specified by the user.
    member max_results : ::Int32, "MaxResults"

    # Limits the response to the import job with the specified job name.
    member job_name : ::String, "JobName"

    # Limits the response to the import job with the specified job status.
    member job_status : (AWS::HealthLake::JobStatus | ::String), "JobStatus", converter: AWS::HealthLake::Converters::JobStatus

    # Limits the response to FHIR import jobs submitted before a user-
    # specified date.
    member submitted_before : ::Time, "SubmittedBefore", converter: AWS::JSON::EpochSecondsConverter

    # Limits the response to FHIR import jobs submitted after a
    # user-specified date.
    member submitted_after : ::Time, "SubmittedAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ListFHIRImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The properties for listed import jobs.
    member import_job_properties_list : ::Array(AWS::HealthLake::ImportJobProperties), "ImportJobPropertiesList", required: true

    # The pagination token used to identify the next page of results to
    # return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the data store to which tags are
    # being added.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of tags associated with a data store.
    member tags : ::Array(AWS::HealthLake::Tag), "Tags"

    define_shape_methods
  end

  # The natural language processing (NLP) configuration for a data store.
  class NlpConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the NLP configuration.
    member status : (AWS::HealthLake::NlpStatus | ::String), "Status", converter: AWS::HealthLake::Converters::NlpStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::NlpStatus, NlpStatus,
    {Enabled, "ENABLED", ""},
    {Enabling, "ENABLING", ""},
    {Disabled, "DISABLED", ""},
    {Disabling, "DISABLING", ""},
  )

  # The output data configuration supplied when the export job was created.
  module OutputDataConfig
    module Readers
      define_variant_readers(
        {as_s3_configuration, Variants::S3Configuration, AWS::HealthLake::S3Configuration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The output data configuration supplied when the export job was
      # created.
      class S3Configuration
        getter value : AWS::HealthLake::S3Configuration

        def initialize(@value : AWS::HealthLake::S3Configuration)
        end

        include Readers
        override_variant_reader(as_s3_configuration, AWS::HealthLake::S3Configuration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::HealthLake::S3Configuration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Configuration | Unknown

    define_variant_factories(
      {s3_configuration, S3Configuration, AWS::HealthLake::S3Configuration},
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
                 when "S3Configuration" then Variants::S3Configuration.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OutputDataConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OutputDataConfig",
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
              in Variants::S3Configuration then "S3Configuration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("HealthLake::OutputDataConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::HealthLake::OutputDataConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::HealthLake::OutputDataConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::HealthLake::OutputDataConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::HealthLake::OutputDataConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The input properties for the preloaded (Synthea) data store.
  class PreloadDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of preloaded data. Only Synthea preloaded data is supported.
    member preload_data_type : (AWS::HealthLake::PreloadDataType | ::String), "PreloadDataType", converter: AWS::HealthLake::Converters::PreloadDataType, required: true

    define_shape_methods
  end

  # The type of preloaded data.
  ::AWS::Core.define_aws_enum(::AWS::HealthLake::PreloadDataType, PreloadDataType,
    {Synthea, "SYNTHEA", ""},
  )

  # The profile configuration for a data store.
  class ProfileConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of default profiles for the data store.
    member default_profiles : ::Array(::String), "DefaultProfiles"

    define_shape_methods
  end

  # Contains raw content to use as the source when creating a data
  # transformation profile directly from a mapping.
  class ProfileMappingSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content as a map of file paths to profile strings.
    member profile_mapping : ::Hash(::String, ::String), "ProfileMapping", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_mapping="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The type for an incremental progress update from the agent.
  class ProgressEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An incremental progress update message by the agent
    member message : ::String, "Message", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request parameters for the `PublishDataTransformationProfile`
  # operation.
  class PublishDataTransformationProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the profile to publish.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The source data format of the profile.
    member source_format : (AWS::HealthLake::SourceFormat | ::String), "SourceFormat", converter: AWS::HealthLake::Converters::SourceFormat, required: true

    # The version number of a previously published version to republish as
    # the new latest version. Use this parameter for rollback scenarios. If
    # you omit this parameter, the service publishes the current DRAFT
    # version.
    member from_existing_version : ::Int32, "FromExistingVersion"

    # A description of what changed or why this version is being published.
    member change_description : ::String, "ChangeDescription"

    define_shape_methods
  end

  # The response from the `PublishDataTransformationProfile` operation.
  class PublishDataTransformationProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the published profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The new version number that was created.
    member version : ::Int32, "Version", required: true

    # **Required.**
    # The source data format of the profile.
    member source_format : (AWS::HealthLake::SourceFormat | ::String), "SourceFormat", converter: AWS::HealthLake::Converters::SourceFormat, required: true

    # **Required.**
    # The target output format of the profile.
    member target_format : (AWS::HealthLake::TargetFormat | ::String), "TargetFormat", converter: AWS::HealthLake::Converters::TargetFormat, required: true

    # **Required.**
    # The timestamp when the profile was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the published profile.
    member profile_name : ::String, "ProfileName"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested data store was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Specifies the type and parameters for the restore operation. Restore is in
  # preview and is available only to allowlisted accounts.
  module RestoreConfiguration
    module Readers
      define_variant_readers(
        {as_continuous_backup_restore_configuration, Variants::ContinuousBackupRestoreConfiguration, AWS::HealthLake::ContinuousBackupRestoreConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for restoring from continuous backup to a specific point
      # in time.
      class ContinuousBackupRestoreConfiguration
        getter value : AWS::HealthLake::ContinuousBackupRestoreConfiguration

        def initialize(@value : AWS::HealthLake::ContinuousBackupRestoreConfiguration)
        end

        include Readers
        override_variant_reader(as_continuous_backup_restore_configuration, AWS::HealthLake::ContinuousBackupRestoreConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::HealthLake::ContinuousBackupRestoreConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ContinuousBackupRestoreConfiguration | Unknown

    define_variant_factories(
      {continuous_backup_restore_configuration, ContinuousBackupRestoreConfiguration, AWS::HealthLake::ContinuousBackupRestoreConfiguration},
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
                 when "ContinuousBackupRestoreConfiguration" then Variants::ContinuousBackupRestoreConfiguration.new(pull)
                 else                                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RestoreConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RestoreConfiguration",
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
              in Variants::ContinuousBackupRestoreConfiguration then "ContinuousBackupRestoreConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("HealthLake::RestoreConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::HealthLake::RestoreConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::HealthLake::RestoreConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::HealthLake::RestoreConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::HealthLake::RestoreConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class RestoreFHIRDatastoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the source data store to restore from.
    member source_datastore_id : ::String, "SourceDatastoreId", required: true

    # **Required.**
    # The restore configuration specifying the type and parameters for the
    # restore.
    member restore_configuration : AWS::HealthLake::RestoreConfiguration::Type, "RestoreConfiguration", converter: AWS::HealthLake::RestoreConfiguration, required: true

    # The name for the restored data store.
    member datastore_name : ::String, "DatastoreName"

    # The server-side encryption key configuration for the restored data
    # store.
    member sse_configuration : AWS::HealthLake::SseConfiguration, "SseConfiguration"

    # An optional user-provided token to ensure API idempotency of the
    # restore.
    member client_token : ::String, "ClientToken"

    # The resource tags applied to the restored data store.
    member tags : ::Array(AWS::HealthLake::Tag), "Tags"

    # The identity provider configuration for the restored data store.
    member identity_provider_configuration : AWS::HealthLake::IdentityProviderConfiguration, "IdentityProviderConfiguration"

    # The analytics configuration for the restored data store.
    member analytics_configuration : AWS::HealthLake::AnalyticsConfiguration, "AnalyticsConfiguration"

    # The NLP configuration for the restored data store.
    member nlp_configuration : AWS::HealthLake::NlpConfiguration, "NlpConfiguration"

    # The profile configuration for the restored data store.
    member profile_configuration : AWS::HealthLake::ProfileConfiguration, "ProfileConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RestoreFHIRDatastoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The restored data store identifier.
    member datastore_id : ::String, "DatastoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the restored data store.
    member datastore_arn : ::String, "DatastoreArn", required: true

    # **Required.**
    # The restored data store status.
    member datastore_status : (AWS::HealthLake::DatastoreStatus | ::String), "DatastoreStatus", converter: AWS::HealthLake::Converters::DatastoreStatus, required: true

    # **Required.**
    # The AWS endpoint for the restored data store.
    member datastore_endpoint : ::String, "DatastoreEndpoint", required: true

    define_shape_methods
  end

  # The configuration of the Amazon S3 bucket for either an import or export
  # job. This includes assigning access permissions.
  class S3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `S3Uri` is the user-specified Amazon S3 location of the FHIR data
    # to be imported into HealthLake.
    member s3_uri : ::String, "S3Uri", required: true

    # **Required.**
    # The Key Management Service (KMS) key ID used to access the Amazon S3
    # bucket.
    member kms_key_id : ::String, "KmsKeyId", required: true

    define_shape_methods
  end

  # Identifies a sample data file in Amazon S3 to use as the source when
  # creating a data transformation profile. Valid only when the source
  # format is Comma-separated values (CSV).
  class SampleDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 URI of the sample data file.
    member s3_uri : ::String, "S3Uri", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeds the service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::SourceFormat, SourceFormat,
    {Ccda, "CCDA", ""},
    {Csv, "CSV", ""},
  )

  # The server-side encryption key configuration for a customer-provided
  # encryption key.
  class SseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Key Management Service (KMS) encryption configuration used to
    # provide details for data encryption.
    member kms_encryption_config : AWS::HealthLake::KmsEncryptionConfig, "KmsEncryptionConfig", required: true

    define_shape_methods
  end

  # The request parameters for the `StartDataTransformationJob` operation.
  class StartDataTransformationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 location and format of the source files to transform.
    member input_data_config : AWS::HealthLake::TransformationInputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # The Amazon S3 output location and Amazon Web Services Key Management
    # Service (Amazon Web Services KMS) encryption configuration.
    member output_data_config : AWS::HealthLake::TransformationOutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Identity and
    # Access Management (IAM) role that HealthLake assumes to read from and
    # write to the specified Amazon S3 locations.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # **Required.**
    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "ClientToken", required: true

    # A descriptive name for the data transformation job.
    member job_name : ::String, "JobName"

    # **Required.**
    # The unique identifier of the data transformation profile to use for
    # conversion.
    member profile_id : ::String, "ProfileId", required: true

    # Specifies whether drift detection is enabled for this job. When
    # enabled, HealthLake writes a drift report to the output Amazon S3
    # location alongside the converted files.
    member drift_detection_enabled : ::Bool, "DriftDetectionEnabled"

    # Specifies whether FHIR R4 Provenance resource generation is enabled
    # for this transformation job. When provenance is enabled, the service
    # also generates related DocumentReference and Device resources. If you
    # don't specify a value, the default is `true`. To disable provenance
    # output, set this parameter to `false`.
    member provenance_enabled : ::Bool, "ProvenanceEnabled"

    define_shape_methods
  end

  # The response from the `StartDataTransformationJob` operation.
  class StartDataTransformationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier assigned to the data transformation job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The initial status of the data transformation job.
    member job_status : (AWS::HealthLake::TransformationJobStatus | ::String), "JobStatus", converter: AWS::HealthLake::Converters::TransformationJobStatus, required: true

    define_shape_methods
  end

  class StartFHIRExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The export job name.
    member job_name : ::String, "JobName"

    # **Required.**
    # The output data configuration supplied when the export job was
    # started.
    member output_data_config : AWS::HealthLake::OutputDataConfig::Type, "OutputDataConfig", converter: AWS::HealthLake::OutputDataConfig, required: true

    # **Required.**
    # The data store identifier from which files are being exported.
    member datastore_id : ::String, "DatastoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) used during initiation of the export
    # job.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # An optional user provided token used for ensuring API idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartFHIRExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The export job identifier.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The export job status.
    member job_status : (AWS::HealthLake::JobStatus | ::String), "JobStatus", converter: AWS::HealthLake::Converters::JobStatus, required: true

    # The data store identifier from which files are being exported.
    member datastore_id : ::String, "DatastoreId"

    define_shape_methods
  end

  class StartFHIRImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The import job name.
    member job_name : ::String, "JobName"

    # **Required.**
    # The input properties for the import job request.
    member input_data_config : AWS::HealthLake::InputDataConfig::Type, "InputDataConfig", converter: AWS::HealthLake::InputDataConfig, required: true

    # **Required.**
    member job_output_data_config : AWS::HealthLake::OutputDataConfig::Type, "JobOutputDataConfig", converter: AWS::HealthLake::OutputDataConfig, required: true

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "DatastoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that grants access permission to
    # HealthLake.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The optional user-provided token used for ensuring API idempotency.
    member client_token : ::String, "ClientToken"

    # The validation level of the import job.
    member validation_level : (AWS::HealthLake::ValidationLevel | ::String), "ValidationLevel", converter: AWS::HealthLake::Converters::ValidationLevel

    # The data transformation profile identifier to use for the import job.
    member profile_id : ::String, "ProfileId"

    # The input format of the data to be imported.
    member input_format : ::String, "InputFormat"

    # Specifies whether to enable drift detection for the import job.
    member drift_detection_enabled : ::Bool, "DriftDetectionEnabled"

    # Specifies whether to enable provenance for the import job.
    member provenance_enabled : ::Bool, "ProvenanceEnabled"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartFHIRImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The import job identifier.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The import job status.
    member job_status : (AWS::HealthLake::JobStatus | ::String), "JobStatus", converter: AWS::HealthLake::Converters::JobStatus, required: true

    # The data store identifier.
    member datastore_id : ::String, "DatastoreId"

    define_shape_methods
  end

  # Identifies a built-in starter profile to use as the source when creating
  # a data transformation profile. Valid only when the source format is
  # Consolidated Clinical Document Architecture (C-CDA).
  class StarterProfileSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the built-in starter profile.
    member starter_profile_name : ::String, "StarterProfileName", required: true

    define_shape_methods
  end

  # A label consisting of a user-defined key and value. The form for tags is
  # {"Key", "Value"}
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key portion of a tag. Tag keys are case sensitive.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value portion of a tag. Tag values are case-sensitive.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that grants access to the data store
    # tags are being added to.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The user-specified key and value pair tags being added to a data
    # store.
    member tags : ::Array(AWS::HealthLake::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::TargetFormat, TargetFormat,
    {FhirR4, "FHIR_R4", ""},
  )

  # The type for an incremental text update from the agent.
  class TextMessageEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An incremental text update from the agent.
    member message : ::String, "Message", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The user has exceeded their maximum number of allowed calls to the given
  # API.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # The Amazon S3 location and source format configuration for input data in
  # a transformation job.
  class TransformationInputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 URI of the input data to transform.
    member s3_uri : ::String, "S3Uri", required: true

    # The format of the source data files (C-CDA or CSV).
    member source_format : (AWS::HealthLake::SourceFormat | ::String), "SourceFormat", converter: AWS::HealthLake::Converters::SourceFormat

    define_shape_methods
  end

  # Contains progress metrics for a data transformation job, including
  # counts of files scanned, converted, and failed.
  class TransformationJobProgressReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of source files scanned by the job.
    member total_files_scanned : ::Int64, "TotalFilesScanned", required: true

    # **Required.**
    # The total number of source files successfully converted.
    member total_files_converted : ::Int64, "TotalFilesConverted", required: true

    # **Required.**
    # The total number of source files that failed conversion.
    member total_files_failed : ::Int64, "TotalFilesFailed", required: true

    # **Required.**
    # The total number of FHIR R4 resources generated across all converted
    # files.
    member total_resources_generated : ::Int64, "TotalResourcesGenerated", required: true

    define_shape_methods
  end

  # Contains the properties of a data transformation job, including its
  # status, configuration, and progress information. You retrieve this
  # structure by calling `DescribeDataTransformationJob`.
  class TransformationJobProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the data transformation job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The current status of the data transformation job.
    member job_status : (AWS::HealthLake::TransformationJobStatus | ::String), "JobStatus", converter: AWS::HealthLake::Converters::TransformationJobStatus, required: true

    # **Required.**
    # The Amazon S3 location and format of the source files for this job.
    member input_data_config : AWS::HealthLake::TransformationInputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # The Amazon S3 location and encryption configuration for the converted
    # output.
    member output_data_config : AWS::HealthLake::TransformationOutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Identity and
    # Access Management (IAM) role that grants HealthLake access to the
    # specified Amazon S3 locations. HealthLake assumes this role to read
    # input files and write output files.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # **Required.**
    # The timestamp when the job was submitted.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the data transformation job.
    member job_name : ::String, "JobName"

    # The unique identifier of the data transformation profile used for this
    # job.
    member profile_id : ::String, "ProfileId"

    # The name of the data transformation profile used for this job.
    member profile_name : ::String, "ProfileName"

    # The version number of the data transformation profile used for this
    # job.
    member profile_version : ::Int32, "ProfileVersion"

    # The timestamp when the job completed or failed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether drift detection is enabled for this job. When
    # enabled, HealthLake writes a drift report to the output Amazon S3
    # location alongside the converted files.
    member drift_detection_enabled : ::Bool, "DriftDetectionEnabled"

    # Specifies whether FHIR R4 Provenance resource generation is enabled
    # for this transformation job. When provenance is enabled, the service
    # also generates related DocumentReference and Device resources.
    member provenance_enabled : ::Bool, "ProvenanceEnabled"

    # An informational message about the job, such as an error description
    # if the job failed.
    member message : ::String, "Message"

    # The progress report for the data transformation job, including counts
    # of files processed and resources generated.
    member job_progress_report : AWS::HealthLake::TransformationJobProgressReport, "JobProgressReport"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::HealthLake::TransformationJobStatus, TransformationJobStatus,
    {Submitted, "SUBMITTED", ""},
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", ""},
    {Failed, "FAILED", ""},
  )

  # Contains summary information about a data transformation job. To
  # retrieve full job details, call `DescribeDataTransformationJob`.
  class TransformationJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The current status of the job.
    member job_status : (AWS::HealthLake::TransformationJobStatus | ::String), "JobStatus", converter: AWS::HealthLake::Converters::TransformationJobStatus, required: true

    # **Required.**
    # The timestamp when the job was submitted.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the job.
    member job_name : ::String, "JobName"

    # The timestamp when the job completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The source data format for this job.
    member source_format : (AWS::HealthLake::SourceFormat | ::String), "SourceFormat", converter: AWS::HealthLake::Converters::SourceFormat

    define_shape_methods
  end

  # The Amazon S3 output location and encryption configuration for a
  # transformation job.
  class TransformationOutputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 output location and Amazon Web Services Key Management
    # Service (Amazon Web Services KMS) encryption configuration.
    member s3_configuration : AWS::HealthLake::DataTransformationS3Configuration, "S3Configuration", required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the data store from which tags are
    # being removed.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The keys for the tags to be removed from the data store.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request parameters for the `UpdateDataTransformationProfile`
  # operation.
  class UpdateDataTransformationProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the profile to update.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The new profile content for the DRAFT version. This is a full
    # replacement of all profile files.
    member profile_mapping : ::Hash(::String, ::String), "ProfileMapping", required: true

    # A description of what changed in this update.
    member change_description : ::String, "ChangeDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", profile_mapping="
      io << "[REDACTED]"
      io << ", change_description="
      @change_description.inspect(io)
      io << ">"
    end
  end

  # The response from the `UpdateDataTransformationProfile` operation.
  class UpdateDataTransformationProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The source data format of the profile.
    member source_format : (AWS::HealthLake::SourceFormat | ::String), "SourceFormat", converter: AWS::HealthLake::Converters::SourceFormat, required: true

    # **Required.**
    # The target output format of the profile.
    member target_format : (AWS::HealthLake::TargetFormat | ::String), "TargetFormat", converter: AWS::HealthLake::Converters::TargetFormat, required: true

    # **Required.**
    # The timestamp when the profile was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the updated profile.
    member profile_name : ::String, "ProfileName"

    define_shape_methods
  end

  class UpdateFHIRDatastoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "DatastoreId", required: true

    # The data store name.
    member datastore_name : ::String, "DatastoreName"

    # The analytics configuration for the data store.
    member analytics_configuration : AWS::HealthLake::AnalyticsConfiguration, "AnalyticsConfiguration"

    # The natural language processing (NLP) configuration for the data
    # store.
    member nlp_configuration : AWS::HealthLake::NlpConfiguration, "NlpConfiguration"

    # The profile configuration for the data store.
    member profile_configuration : AWS::HealthLake::ProfileConfiguration, "ProfileConfiguration"

    # The identity provider configuration for the data store.
    member identity_provider_configuration : AWS::HealthLake::IdentityProviderConfiguration, "IdentityProviderConfiguration"

    # The backup configuration for the data store. Backup is in preview and
    # is available only to allowlisted accounts.
    member backup_configuration : AWS::HealthLake::BackupConfiguration, "BackupConfiguration"

    define_shape_methods
  end

  class UpdateFHIRDatastoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store properties.
    member datastore_properties : AWS::HealthLake::DatastoreProperties, "DatastoreProperties", required: true

    define_shape_methods
  end

  # The request parameters for the `UpdateProfileWithAgent` operation.
  class UpdateProfileWithAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the profile to update via the agent.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The message to send to the agent.
    member input_message : AWS::HealthLake::AgentInputMessage, "InputMessage", required: true

    # The conversation identifier for multi-turn interactions. Omit to start
    # a new conversation.
    member conversation_id : ::String, "ConversationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", input_message="
      io << "[REDACTED]"
      io << ", conversation_id="
      @conversation_id.inspect(io)
      io << ">"
    end
  end

  # The response from the `UpdateProfileWithAgent` operation.
  class UpdateProfileWithAgentResponse
    include ::JSON::Serializable

    # **Required.**
    # The streaming response from the agent.
    @[::JSON::Field(key: "AgentResponse", ignore: true)]
    @agent_response : ::AWS::Core::EventStream::EventStream(AWS::HealthLake::AgentOutputMessageStream::Type)? = nil
    define_field_accessors(agent_response, ::AWS::Core::EventStream::EventStream(AWS::HealthLake::AgentOutputMessageStream::Type))

    def initialize(
      @agent_response : ::AWS::Core::EventStream::EventStream(AWS::HealthLake::AgentOutputMessageStream::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_awsjson_event_stream_response(response : ::HTTP::Client::Response, initial_payload : ::Bytes, event_stream : ::AWS::Core::EventStream::EventStream(AWS::HealthLake::AgentOutputMessageStream::Type)) : self
      result = initial_payload.empty? ? new : from_json(::String.new(initial_payload))
      result.agent_response = event_stream
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The user input parameter was invalid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # The level of FHIR validation to apply.
  ::AWS::Core.define_aws_enum(::AWS::HealthLake::ValidationLevel, ValidationLevel,
    {Strict, "strict", ""},
    {StructureOnly, "structure-only", ""},
    {Minimal, "minimal", ""},
  )
end
