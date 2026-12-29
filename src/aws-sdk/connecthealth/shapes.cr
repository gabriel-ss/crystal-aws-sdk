require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ConnectHealth
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This error is thrown when the client does not supply proper credentials
  # to the API.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class ActivateSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of the Subscription.
    member subscription_id : ::String, "subscriptionId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriptionId"}

    define_shape_methods
  end

  class ActivateSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member subscription : AWS::ConnectHealth::SubscriptionDescription, "subscription"

    define_shape_methods
  end

  # An empty structure. Set `allSections` to this structure to keep every
  # standard section of the base template without listing the sections by
  # name.
  class AllBaseSections
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Details about a generated artifact including location and status
  class ArtifactDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member output_location : ::String, "outputLocation"

    # The generation status of the artifact
    member status : (AWS::ConnectHealth::PostStreamArtifactGenerationStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::PostStreamArtifactGenerationStatus

    # The reason for failure if the artifact generation failed
    member failure_reason : ::String, "failureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::BaseSectionName, BaseSectionName,
    {ChiefComplaint, "CHIEF_COMPLAINT", ""},
    {HistoryOfPresentIllness, "HISTORY_OF_PRESENT_ILLNESS", ""},
    {ReviewOfSystems, "REVIEW_OF_SYSTEMS", ""},
    {PastMedicalHistory, "PAST_MEDICAL_HISTORY", ""},
    {PastFamilyHistory, "PAST_FAMILY_HISTORY", ""},
    {PastSocialHistory, "PAST_SOCIAL_HISTORY", ""},
    {PhysicalExamination, "PHYSICAL_EXAMINATION", ""},
    {DiagnosticTesting, "DIAGNOSTIC_TESTING", ""},
    {Assessment, "ASSESSMENT", ""},
    {Plan, "PLAN", ""},
    {Data, "DATA", ""},
    {Goal, "GOAL", ""},
    {Progress, "PROGRESS", ""},
    {Intervention, "INTERVENTION", ""},
    {Response, "RESPONSE", ""},
    {Situation, "SITUATION", ""},
    {Behavior, "BEHAVIOR", ""},
    {Subjective, "SUBJECTIVE", ""},
    {Objective, "OBJECTIVE", ""},
  )

  # The standard sections of the base template to keep in the note. Specify
  # exactly one of `allSections` or `sectionNames`. Neither member has a
  # default. If you omit `baseSectionsToInclude`, the note contains only the
  # sections that `templateInstructions` define.
  module BaseSectionSelection
    module Readers
      define_variant_readers(
        {as_all_sections, Variants::AllSections, AWS::ConnectHealth::AllBaseSections},
        {as_section_names, Variants::SectionNames, ::Array((AWS::ConnectHealth::BaseSectionName | ::String))},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies that the note keeps every standard section of the base
      # template.
      class AllSections
        getter value : AWS::ConnectHealth::AllBaseSections

        def initialize(@value : AWS::ConnectHealth::AllBaseSections)
        end

        include Readers
        override_variant_reader(as_all_sections, AWS::ConnectHealth::AllBaseSections)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::AllBaseSections.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The standard sections of the base template to keep in the note. The
      # note leaves out the standard sections that you don't list. Specify 1
      # to 50 names, with no duplicates. Names are case sensitive.
      #
      # Each name must be a standard section of `HISTORY_AND_PHYSICAL`:
      # `CHIEF_COMPLAINT`, `HISTORY_OF_PRESENT_ILLNESS`, `REVIEW_OF_SYSTEMS`,
      # `PAST_MEDICAL_HISTORY`, `PAST_FAMILY_HISTORY`, `PAST_SOCIAL_HISTORY`,
      # `PHYSICAL_EXAMINATION`, `DIAGNOSTIC_TESTING`, `ASSESSMENT`, or `PLAN`.
      class SectionNames
        getter value : ::Array((AWS::ConnectHealth::BaseSectionName | ::String))

        def initialize(@value : ::Array((AWS::ConnectHealth::BaseSectionName | ::String)))
        end

        include Readers
        override_variant_reader(as_section_names, ::Array((AWS::ConnectHealth::BaseSectionName | ::String)))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of (AWS::ConnectHealth::BaseSectionName | ::String)
          pull.read_array { arr << AWS::ConnectHealth::Converters::BaseSectionName.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::ConnectHealth::Converters::BaseSectionName).to_json(value, json)
        end
      end
    end

    alias Type = Variants::AllSections | Variants::SectionNames | Unknown

    define_variant_factories(
      {all_sections, AllSections, AWS::ConnectHealth::AllBaseSections},
      {section_names, SectionNames, ::Array((AWS::ConnectHealth::BaseSectionName | ::String))},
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
                 when "allSections"  then Variants::AllSections.new(pull)
                 when "sectionNames" then Variants::SectionNames.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BaseSectionSelection",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BaseSectionSelection",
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
              in Variants::AllSections  then "allSections"
              in Variants::SectionNames then "sectionNames"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectHealth::BaseSectionSelection::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectHealth::BaseSectionSelection.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectHealth::BaseSectionSelection.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectHealth::BaseSectionSelection.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectHealth::BaseSectionSelection.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the sections of a note template checklist and the discussion
  # status of each section.
  class Checklist
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the checklist. For a managed note template, this
    # value is the template type, such as `HISTORY_AND_PHYSICAL`. For a
    # custom note template, this value is `CUSTOM_` followed by the template
    # base, such as `CUSTOM_GIRPP`.
    member checklist_id : ::String, "checklistId", required: true

    # **Required.**
    # The checklist items in template order. The list contains one item for
    # each checklist section, including sections that have not been
    # discussed.
    member items : ::Array(AWS::ConnectHealth::ChecklistItem), "items", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " checklist_id="
      @checklist_id.inspect(io)
      io << ", items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains a checklist item and its discussion status.
  class ChecklistItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key that uniquely identifies the item within the checklist. For a
    # managed note template, this value is a service-defined section key,
    # such as `CHIEF_COMPLAINT`. For a custom note template, this value is
    # the `sectionHeader` of the section that you defined.
    member item_key : ::String, "itemKey", required: true

    # **Required.**
    # The discussion status of the checklist item. The following values are
    # valid:
    #
    # - `DISCUSSED`: The conversation has covered the item.
    # - `PARTIALLY_DISCUSSED`: The conversation has covered part of the
    #   item.
    # - `NOT_DISCUSSED`: The conversation has not covered the item.
    #
    # The status usually progresses toward `DISCUSSED`, but it can return to
    # `NOT_DISCUSSED` if a speaker retracts a statement.
    member status : (AWS::ConnectHealth::ChecklistItemStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::ChecklistItemStatus, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " item_key="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::ChecklistItemStatus, ChecklistItemStatus,
    {Discussed, "DISCUSSED", ""},
    {PartiallyDiscussed, "PARTIALLY_DISCUSSED", ""},
    {NotDiscussed, "NOT_DISCUSSED", ""},
  )

  # Results of clinical note generation including note, transcript, and
  # summary
  class ClinicalNoteGenerationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the generated clinical note
    member note_result : AWS::ConnectHealth::ArtifactDetails, "noteResult"

    # Details about the generated transcript
    member transcript_result : AWS::ConnectHealth::ArtifactDetails, "transcriptResult"

    # Details about the generated after visit summary
    member after_visit_summary_result : AWS::ConnectHealth::ArtifactDetails, "afterVisitSummaryResult"

    define_shape_methods
  end

  # Settings for generating clinical notes from the audio stream
  class ClinicalNoteGenerationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Settings for the note template to use
    member note_template_settings : AWS::ConnectHealth::NoteTemplateSettings::Type, "noteTemplateSettings", converter: AWS::ConnectHealth::NoteTemplateSettings, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " note_template_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Response containing settings for clinical note generation
  class ClinicalNoteGenerationSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Settings for the note template used
    member note_template_settings : AWS::ConnectHealth::NoteTemplateSettingsResponse::Type, "noteTemplateSettings", converter: AWS::ConnectHealth::NoteTemplateSettingsResponse

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This error is thrown when a resource update is no longer valid due to
  # assumptions about initial state changing.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A name for the dataset.
    member name : ::String, "name", required: true

    # **Required.**
    # The configuration of the dataset. The member that you set determines
    # the dataset type. You can't change the configuration after you create
    # the dataset.
    member config : AWS::ConnectHealth::DatasetConfig::Type, "config", converter: AWS::ConnectHealth::DatasetConfig, required: true

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the operation returns the dataset that the first request
    # created. If you reuse a clientToken with different parameters, the
    # request fails with ConflictException. Use a new clientToken for a
    # request with different parameters.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The type of the dataset, determined by the configuration that you
    # provided.
    member type_ : (AWS::ConnectHealth::DatasetType | ::String), "type", converter: AWS::ConnectHealth::Converters::DatasetType, required: true

    # **Required.**
    # The status of the dataset. A new dataset has the status CREATING.
    member status : (AWS::ConnectHealth::DatasetStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::DatasetStatus, required: true

    # **Required.**
    # The date and time that the dataset was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class CreateDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the new Domain.
    member name : ::String, "name", required: true

    # The ARN of the KMS key to use for encrypting data in this Domain.
    member kms_key_arn : ::String, "kmsKeyArn"

    # Configuration for the Domain web application. Optional, but if
    # provided all fields are required.
    member web_app_setup_configuration : AWS::ConnectHealth::CreateWebAppConfiguration, "webAppSetupConfiguration"

    # Tags to associate with the Domain.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    member arn : ::String, "arn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member status : (AWS::ConnectHealth::DomainStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::DomainStatus, required: true

    # **Required.**
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    member kms_key_arn : ::String, "kmsKeyArn"

    member encryption_context : AWS::ConnectHealth::EncryptionContext, "encryptionContext"

    member web_app_url : ::String, "webAppUrl"

    member web_app_configuration : AWS::ConnectHealth::WebAppConfiguration, "webAppConfiguration"

    define_shape_methods
  end

  class CreateSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    define_shape_methods
  end

  class CreateSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    member subscription_id : ::String, "subscriptionId", required: true

    # **Required.**
    member arn : ::String, "arn", required: true

    # **Required.**
    member status : (AWS::ConnectHealth::SubscriptionStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::SubscriptionStatus, required: true

    # **Required.**
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    member activated_at : ::Time, "activatedAt", converter: AWS::JSON::EpochSecondsConverter

    member deactivated_at : ::Time, "deactivatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Input configuration for creating a web application. Used only in
  # CreateDomain operation input.
  class CreateWebAppConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the IAM role used for EHR operations.
    member ehr_role : ::String, "ehrRole", required: true

    # **Required.**
    # The Identity Center instance ID to use for creating the application.
    member idc_instance_id : ::String, "idcInstanceId", required: true

    # **Required.**
    # The AWS region where Identity Center is configured.
    member idc_region : ::String, "idcRegion", required: true

    define_shape_methods
  end

  # Configuration for using a custom note template with specific
  # instructions
  class CustomTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The base template type to customize
    member template_type : (AWS::ConnectHealth::CustomTemplateBase | ::String), "templateType", converter: AWS::ConnectHealth::Converters::CustomTemplateBase, required: true

    # Custom instructions for each section of the template. If you provide
    # instructions, specify 1 to 20. If you omit them, you must set
    # `baseSectionsToInclude`, and the note contains only the standard
    # sections that you keep.
    #
    # Without `baseSectionsToInclude`, the note contains exactly the
    # sections that these instructions define.
    #
    # With `baseSectionsToInclude`, an instruction whose `sectionHeader` is
    # the name of a standard section that you keep rewrites that section. An
    # instruction with any other header adds a section to the note. The
    # service rejects a header that names a standard section that you don't
    # keep. It also rejects a header that matches a standard section name
    # except for case or underscores, for example `plan` or
    # `HistoryOfPresentIllness`. Section headers must be unique.
    member template_instructions : ::Array(AWS::ConnectHealth::TemplateSectionInstruction), "templateInstructions", default: ::Array(AWS::ConnectHealth::TemplateSectionInstruction).new

    # Additive template customization is in preview release for Amazon
    # Connect Health and is subject to change. To request access to this
    # feature, contact your AWS account team.
    #
    # The standard sections of the base template (`templateType`) to keep in
    # the note. The service generates the sections that you keep as it does
    # for the base template, so you only need to provide instructions for
    # the sections that you add or rewrite. You can use this only when
    # `templateType` is `HISTORY_AND_PHYSICAL`.
    member base_sections_to_include : AWS::ConnectHealth::BaseSectionSelection::Type, "baseSectionsToInclude", converter: AWS::ConnectHealth::BaseSectionSelection

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_type="
      @template_type.inspect(io)
      io << ", template_instructions="
      io << "[REDACTED]"
      io << ", base_sections_to_include="
      @base_sections_to_include.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::CustomTemplateBase, CustomTemplateBase,
    {HistoryAndPhysical, "HISTORY_AND_PHYSICAL", ""},
    {Girpp, "GIRPP", ""},
    {Dap, "DAP", ""},
    {Sirp, "SIRP", ""},
    {Birp, "BIRP", ""},
    {BehavioralSoap, "BEHAVIORAL_SOAP", ""},
  )

  # Response containing custom template information
  class CustomTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The base template type that was customized
    member template_type : (AWS::ConnectHealth::CustomTemplateBase | ::String), "templateType", converter: AWS::ConnectHealth::Converters::CustomTemplateBase

    define_shape_methods
  end

  # The results of building a Dataset, by dataset type.
  module DatasetArtifacts
    module Readers
      define_variant_readers(
        {as_medical_coding, Variants::MedicalCoding, AWS::ConnectHealth::MedicalCodingDatasetArtifacts},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The results of building a medical coding dataset.
      class MedicalCoding
        getter value : AWS::ConnectHealth::MedicalCodingDatasetArtifacts

        def initialize(@value : AWS::ConnectHealth::MedicalCodingDatasetArtifacts)
        end

        include Readers
        override_variant_reader(as_medical_coding, AWS::ConnectHealth::MedicalCodingDatasetArtifacts)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::MedicalCodingDatasetArtifacts.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MedicalCoding | Unknown

    define_variant_factories(
      {medical_coding, MedicalCoding, AWS::ConnectHealth::MedicalCodingDatasetArtifacts},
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
                 when "medicalCoding" then Variants::MedicalCoding.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DatasetArtifacts",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DatasetArtifacts",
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
              in Variants::MedicalCoding then "medicalCoding"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectHealth::DatasetArtifacts::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectHealth::DatasetArtifacts.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectHealth::DatasetArtifacts.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectHealth::DatasetArtifacts.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectHealth::DatasetArtifacts.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration of a Dataset. Set one member, which determines the
  # dataset type.
  module DatasetConfig
    module Readers
      define_variant_readers(
        {as_medical_coding, Variants::MedicalCoding, AWS::ConnectHealth::MedicalCodingDatasetConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration of a medical coding dataset, which tailors medical
      # coding jobs to your coded examples.
      class MedicalCoding
        getter value : AWS::ConnectHealth::MedicalCodingDatasetConfig

        def initialize(@value : AWS::ConnectHealth::MedicalCodingDatasetConfig)
        end

        include Readers
        override_variant_reader(as_medical_coding, AWS::ConnectHealth::MedicalCodingDatasetConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::MedicalCodingDatasetConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MedicalCoding | Unknown

    define_variant_factories(
      {medical_coding, MedicalCoding, AWS::ConnectHealth::MedicalCodingDatasetConfig},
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
                 when "medicalCoding" then Variants::MedicalCoding.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DatasetConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DatasetConfig",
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
              in Variants::MedicalCoding then "medicalCoding"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectHealth::DatasetConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectHealth::DatasetConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectHealth::DatasetConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectHealth::DatasetConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectHealth::DatasetConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Lifecycle status of a Dataset. CREATING -> ACTIVE | CREATE_FAILED;
  # ACTIVE | CREATE_FAILED | DELETE_FAILED -> DELETING -> DELETED |
  # DELETE_FAILED.
  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::DatasetStatus, DatasetStatus,
    {Creating, "CREATING", "The dataset is being built."},
    {Active, "ACTIVE", "The dataset is ready and can be referenced by feature requests."},
    {CreateFailed, "CREATE_FAILED", "Building the dataset failed. Nothing usable was built; delete the dataset\nto free its quota slot. See statusDetails."},
    {Deleting, "DELETING", "The dataset and its provisioned resources are being deleted."},
    {DeleteFailed, "DELETE_FAILED", "Deleting the dataset failed partway, so some provisioned resources may\nremain. Call DeleteDataset again to finish. See statusDetails."},
    {Deleted, "DELETED", "The dataset and its provisioned resources have been deleted. Not returned\nby GetDataset or ListDatasets."},
  )

  # Summary information about a Dataset.
  class DatasetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The name of the dataset.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the dataset.
    member type_ : (AWS::ConnectHealth::DatasetType | ::String), "type", converter: AWS::ConnectHealth::Converters::DatasetType, required: true

    # **Required.**
    # The status of the dataset.
    member status : (AWS::ConnectHealth::DatasetStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::DatasetStatus, required: true

    # **Required.**
    # The date and time that the dataset was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the dataset was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Details about the status of the dataset, such as the reason that it
    # failed to build or delete.
    member status_details : ::String, "statusDetails"

    define_shape_methods
  end

  # The Amazon Connect Health feature a Dataset is for. Set by the service
  # from the DatasetConfig member supplied at create: medicalCoding ->
  # MEDICAL_CODING.
  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::DatasetType, DatasetType,
    {MedicalCoding, "MEDICAL_CODING", "Coded examples used to tailor medical coding."},
  )

  class DeactivateSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of the Subscription.
    member subscription_id : ::String, "subscriptionId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriptionId"}

    define_shape_methods
  end

  class DeactivateSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member subscription : AWS::ConnectHealth::SubscriptionDescription, "subscription"

    define_shape_methods
  end

  class DeleteDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of the dataset to delete.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    define_shape_methods
  end

  class DeleteDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The status of the dataset. After Amazon Connect Health accepts the
    # request, the status is DELETING.
    member status : (AWS::ConnectHealth::DatasetStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::DatasetStatus, required: true

    define_shape_methods
  end

  class DeleteDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the Domain to delete
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    define_shape_methods
  end

  class DeleteDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The id of the Domain requested for deletion
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The ARN of the Domain that was requested for deletion
    member arn : ::String, "arn", required: true

    # **Required.**
    # Current status of Domain
    member status : (AWS::ConnectHealth::DomainStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::DomainStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::DomainStatus, DomainStatus,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Summary information about a Domain.
  class DomainSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Domain.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    member arn : ::String, "arn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member status : (AWS::ConnectHealth::DomainStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::DomainStatus, required: true

    # **Required.**
    # The timestamp when the Domain was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Context information about the clinical encounter
  class EncounterContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unstructured context information in markdown format. The service uses
    # this field for two purposes:
    #
    # - Clinical documentation: You can include background not spoken aloud
    #   during the visit, such as the reason for the visit, active problems,
    #   current medications, and allergies. After the session, the service
    #   uses this context together with the transcript to generate the
    #   clinical documentation.
    # - Real-time periodontal charting: You can include a periodontal exam
    #   setup block, described below, to specify which teeth are missing and
    #   the charting order. The block can share this field with other
    #   context.
    #
    # Real-time extraction is in preview release for Amazon Connect Health
    # and is subject to change. To request access to this feature, contact
    # your AWS account team.
    #
    # If the session includes a periodontal exam, you can include a
    # periodontal exam setup block in this field. The block tells the
    # service which teeth are missing and the order in which the clinician
    # charts the mouth. With that information, the service charts dictated
    # values that don't name a tooth at the correct position. The block is
    # optional. Without it, the service assumes that all 32 teeth are
    # present and charts them in the `quadrant_by_quadrant` order.
    #
    # The block starts with a line that contains only `[PERIO_EXAM_SETUP
    # v1]` and ends with a line that contains only `[/PERIO_EXAM_SETUP]`.
    # These two lines must appear exactly as shown. Keys and values are not
    # case sensitive, and every key is optional.
    #
    # Each line between the two marker lines contains one of the following
    # keys, followed by a colon and a value:
    #
    # - `numbering`: The tooth numbering system, for example `numbering:
    #   universal`. The only valid value is `universal`, which is the
    #   default.
    # - `route`: The order in which the clinician charts the mouth, for
    #   example `route: quadrant_by_quadrant`. The default is
    #   `quadrant_by_quadrant`. For the valid values, see the next list.
    # - `missing_teeth`: A comma-separated list of the teeth that are
    #   missing, by tooth number from 1 to 32, for example `missing_teeth:
    #   1,16,17,32`. These teeth appear in the periodontal chart with
    #   `missing` set to `true`, and the service skips them when it charts
    #   dictated values. By default, no teeth are missing.
    #
    # The `route` key accepts the following values, in which you can
    # separate words with underscores, hyphens, or spaces:
    #
    # - `quadrant_by_quadrant`: One quadrant at a time, in the order teeth 1
    #   to 8, 9 to 16, 17 to 24, and 25 to 32. In each quadrant, the buccal
    #   surfaces in ascending tooth order, then the lingual surfaces in
    #   descending order.
    # - `arch_buccal_then_lingual`: The upper arch (teeth 1 to 16), then the
    #   lower arch (teeth 17 to 32). In each arch, the buccal surfaces in
    #   ascending tooth order, then the lingual surfaces in descending
    #   order.
    # - `reverse_start_upper_left`: The upper arch, then the lower arch. In
    #   each arch, the buccal surfaces in descending tooth order, then the
    #   lingual surfaces in ascending order.
    # - `all_buccal_then_all_lingual`: The buccal surfaces of all teeth from
    #   1 to 32, then the lingual surfaces from 32 to 1.
    # - `sextant_serpentine`: One sextant at a time, in the order teeth 1 to
    #   5, 6 to 11, 12 to 16, 17 to 21, 22 to 27, and 28 to 32. In each
    #   sextant, the buccal surfaces, then the lingual surfaces, with the
    #   direction reversed from one sextant to the next.
    #
    # The block, including the marker lines, can contain up to 1,024
    # characters. The service ignores a longer block. If this field contains
    # more than one block, the service uses only the first. If the service
    # can't read the block, for example because it contains a value that
    # isn't valid, it charts the session as if the block were absent and
    # adds a review item with the reason `SESSION_ISSUE` to the first
    # periodontal chart event.
    member unstructured_context : ::String, "unstructuredContext"

    # Structured patient and encounter context for medical code generation.
    member medical_coding_context : AWS::ConnectHealth::MedicalCodingContext, "medicalCodingContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " unstructured_context="
      io << "[REDACTED]"
      io << ", medical_coding_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::EncounterType, EncounterType,
    {Telehealth, "TELEHEALTH", ""},
    {InPerson, "IN_PERSON", ""},
  )

  # Encryption context for a Domain.
  class EncryptionContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of encryption key used.
    member encryption_type : (AWS::ConnectHealth::EncryptionType | ::String), "encryptionType", converter: AWS::ConnectHealth::Converters::EncryptionType, required: true

    # The ARN of the KMS key. Only present when encryptionType is
    # CUSTOMER_MANAGED_KEY.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::EncryptionType, EncryptionType,
    {AwsOwnedKey, "AWS_OWNED_KEY", ""},
    {CustomerManagedKey, "CUSTOMER_MANAGED_KEY", ""},
  )

  # FHIR server configuration for input data source
  class FHIRServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # FHIR server endpoint URL for accessing patient data.
    member fhir_endpoint : ::String, "fhirEndpoint", required: true

    # OAuth token for authenticating with the FHIR server.
    member oauth_token : ::String, "oauthToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fhir_endpoint="
      @fhir_endpoint.inspect(io)
      io << ", oauth_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::FeedbackArtifactType, FeedbackArtifactType,
    {ClinicalDoc, "CLINICAL_DOC", ""},
    {MedicalCodes, "MEDICAL_CODES", ""},
  )

  class GetDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    define_shape_methods
  end

  class GetDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The name of the dataset.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the dataset.
    member type_ : (AWS::ConnectHealth::DatasetType | ::String), "type", converter: AWS::ConnectHealth::Converters::DatasetType, required: true

    # **Required.**
    # The configuration that you provided when you created the dataset.
    member config : AWS::ConnectHealth::DatasetConfig::Type, "config", converter: AWS::ConnectHealth::DatasetConfig, required: true

    # **Required.**
    # The status of the dataset.
    member status : (AWS::ConnectHealth::DatasetStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::DatasetStatus, required: true

    # **Required.**
    # The date and time that the dataset was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the dataset was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Details about the status of the dataset, such as the reason that it
    # failed to build or delete.
    member status_details : ::String, "statusDetails"

    # The results of building the dataset, such as medical coding evaluation
    # scores. Available after Amazon Connect Health builds the dataset.
    member artifacts : AWS::ConnectHealth::DatasetArtifacts::Type, "artifacts", converter: AWS::ConnectHealth::DatasetArtifacts

    define_shape_methods
  end

  class GetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the Domain to get
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    define_shape_methods
  end

  class GetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    member arn : ::String, "arn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member status : (AWS::ConnectHealth::DomainStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::DomainStatus, required: true

    # **Required.**
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    member kms_key_arn : ::String, "kmsKeyArn"

    member encryption_context : AWS::ConnectHealth::EncryptionContext, "encryptionContext"

    member web_app_url : ::String, "webAppUrl"

    member web_app_configuration : AWS::ConnectHealth::WebAppConfiguration, "webAppConfiguration"

    # Tags associated with the Domain
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetMedicalCodingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of the medical coding job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class GetMedicalCodingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the medical coding job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the medical coding job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The status of the medical coding job.
    member job_status : (AWS::ConnectHealth::JobStatus | ::String), "jobStatus", converter: AWS::ConnectHealth::Converters::JobStatus, required: true

    # **Required.**
    # The clinical text that the medical coding job codes.
    member text : ::String, "text", required: true

    # **Required.**
    # The output configuration that you provided for the job.
    member output_data_config : AWS::ConnectHealth::MedicalCodingOutputDataConfig, "outputDataConfig", required: true

    # The date and time that the medical coding job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the medical coding job was last updated.
    member updated_time : ::Time, "updatedTime", converter: AWS::JSON::DateTimeStringConverter

    # The patient context that you provided for the job.
    member patient_context : AWS::ConnectHealth::MedicalCodesPatientContext, "patientContext"

    # The encounter context that you provided for the job.
    member encounter_context : AWS::ConnectHealth::MedicalCodesEncounterContext, "encounterContext"

    # The unique identifier of the dataset that the job codes against. Not
    # returned if the job uses the general medical coding knowledge base.
    member dataset_id : ::String, "datasetId"

    # The location of the job results. Returned when the job succeeds.
    member medical_coding_output : AWS::ConnectHealth::MedicalCodingOutput, "medicalCodingOutput"

    # Details about the status of the job, such as the reason that it
    # failed.
    member status_details : ::String, "statusDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", job_arn="
      @job_arn.inspect(io)
      io << ", job_status="
      @job_status.inspect(io)
      io << ", text="
      io << "[REDACTED]"
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", updated_time="
      @updated_time.inspect(io)
      io << ", patient_context="
      io << "[REDACTED]"
      io << ", encounter_context="
      io << "[REDACTED]"
      io << ", dataset_id="
      @dataset_id.inspect(io)
      io << ", medical_coding_output="
      @medical_coding_output.inspect(io)
      io << ", status_details="
      @status_details.inspect(io)
      io << ">"
    end
  end

  class GetMedicalScribeListeningSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Session identifier
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The Domain identifier
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The Subscription identifier
    member subscription_id : ::String, "subscriptionId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriptionId"}

    define_shape_methods
  end

  class GetMedicalScribeListeningSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the Medical Scribe listening session
    member medical_scribe_listening_session_details : AWS::ConnectHealth::MedicalScribeListeningSessionDetails, "medicalScribeListeningSessionDetails"

    define_shape_methods
  end

  class GetPatientInsightsJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class GetPatientInsightsJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member job_id : ::String, "jobId", required: true

    # **Required.**
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    member job_status : (AWS::ConnectHealth::JobStatus | ::String), "jobStatus", converter: AWS::ConnectHealth::Converters::JobStatus, required: true

    # **Required.**
    member patient_context : AWS::ConnectHealth::PatientInsightsPatientContext, "patientContext", required: true

    # **Required.**
    member insights_context : AWS::ConnectHealth::InsightsContext, "insightsContext", required: true

    # **Required.**
    member encounter_context : AWS::ConnectHealth::PatientInsightsEncounterContext, "encounterContext", required: true

    # **Required.**
    member user_context : AWS::ConnectHealth::UserContext, "userContext", required: true

    # **Required.**
    member input_data_config : AWS::ConnectHealth::InputDataConfig, "inputDataConfig", required: true

    # **Required.**
    member output_data_config : AWS::ConnectHealth::OutputDataConfig, "outputDataConfig", required: true

    # Date and time the patient insights job was submitted.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # Date and time the patient insights job was last updated.
    member updated_time : ::Time, "updatedTime", converter: AWS::JSON::DateTimeStringConverter

    member insights_output : AWS::ConnectHealth::InsightsOutput, "insightsOutput"

    # Contains information about the status of a job.
    member status_details : ::String, "statusDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", job_arn="
      @job_arn.inspect(io)
      io << ", job_status="
      @job_status.inspect(io)
      io << ", patient_context="
      io << "[REDACTED]"
      io << ", insights_context="
      @insights_context.inspect(io)
      io << ", encounter_context="
      io << "[REDACTED]"
      io << ", user_context="
      io << "[REDACTED]"
      io << ", input_data_config="
      io << "[REDACTED]"
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", updated_time="
      @updated_time.inspect(io)
      io << ", insights_output="
      @insights_output.inspect(io)
      io << ", status_details="
      @status_details.inspect(io)
      io << ">"
    end
  end

  class GetSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of the Subscription.
    member subscription_id : ::String, "subscriptionId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriptionId"}

    define_shape_methods
  end

  class GetSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member subscription : AWS::ConnectHealth::SubscriptionDescription, "subscription"

    define_shape_methods
  end

  # Configuration details for input patient data
  class InputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # FHIR server configuration to retrieve patient data.
    member fhir_server : AWS::ConnectHealth::FHIRServer, "fhirServer"

    # List of S3 sources containing patient data.
    member s3_sources : ::Array(AWS::ConnectHealth::S3Source), "s3Sources"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fhir_server="
      io << "[REDACTED]"
      io << ", s3_sources="
      @s3_sources.inspect(io)
      io << ">"
    end
  end

  # Details for insights that user wants to generate
  class InsightsContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member insights_type : (AWS::ConnectHealth::InsightsType | ::String), "insightsType", converter: AWS::ConnectHealth::Converters::InsightsType, required: true

    define_shape_methods
  end

  # Output of patient insights job
  class InsightsOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::InsightsType, InsightsType,
    {PreVisit, "PRE_VISIT", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This error is thrown when a transient error causes our API to fail.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::JobStatus, JobStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  class ListDatasetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # Returns only datasets of this type.
    member type_ : (AWS::ConnectHealth::DatasetType | ::String), "type", converter: AWS::ConnectHealth::Converters::DatasetType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # The token for the next page of results, from a previous ListDatasets
    # response. If you don't specify a value, the operation returns the
    # first page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of datasets to return in one page. The default is
    # 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDatasetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of dataset summaries.
    member items : ::Array(AWS::ConnectHealth::DatasetSummary), "items", required: true

    # The token for the next page of results. Not returned if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter by Domain status.
    member status : (AWS::ConnectHealth::DomainStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::DomainStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # Maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Token for pagination.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of Domains.
    member domains : ::Array(AWS::ConnectHealth::DomainSummary), "domains", required: true

    # Token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # Maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Token for pagination.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of Subscriptions.
    member subscriptions : ::Array(AWS::ConnectHealth::SubscriptionDescription), "subscriptions", required: true

    # Token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to list tags for
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the resource
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::ManagedNoteTemplate, ManagedNoteTemplate,
    {HistoryAndPhysical, "HISTORY_AND_PHYSICAL", ""},
    {Girpp, "GIRPP", ""},
    {Dap, "DAP", ""},
    {Sirp, "SIRP", ""},
    {Birp, "BIRP", ""},
    {BehavioralSoap, "BEHAVIORAL_SOAP", ""},
    {PhysicalSoap, "PHYSICAL_SOAP", ""},
  )

  # Configuration for using a managed note template
  class ManagedTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of managed template to use
    member template_type : (AWS::ConnectHealth::ManagedNoteTemplate | ::String), "templateType", converter: AWS::ConnectHealth::Converters::ManagedNoteTemplate, required: true

    define_shape_methods
  end

  # Response containing managed template information
  class ManagedTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of managed template used
    member template_type : (AWS::ConnectHealth::ManagedNoteTemplate | ::String), "templateType", converter: AWS::ConnectHealth::Converters::ManagedNoteTemplate

    define_shape_methods
  end

  # Results of medical code generation, including the medical codes and the
  # medical coding job.
  class MedicalCodeGenerationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the generated medical codes. If the status is SKIPPED,
    # medical codes weren't generated, for example because the clinical note
    # wasn't generated or had no content.
    member medical_codes_result : AWS::ConnectHealth::ArtifactDetails, "medicalCodesResult"

    # The identifier of the medical coding job that generated the medical
    # codes. To submit feedback on the medical codes, use this value as the
    # artifactSourceId, with the artifactType MEDICAL_CODES, in
    # SubmitFeedback.
    member job_id : ::String, "jobId"

    define_shape_methods
  end

  # Settings for generating medical codes from the clinical note after the
  # session ends. Medical code generation is in preview release and is
  # subject to change. Medical code generation is available in the US East
  # (N. Virginia) and US West (Oregon) AWS Regions.
  class MedicalCodeGenerationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to generate medical codes for the session. If you
    # set this to true, the service generates medical codes from the
    # clinical note after the session ends, using your permissions for
    # medical coding, the output Amazon S3 location, and the AWS KMS key.
    # You can set this to true only in a Region where medical code
    # generation is available. To provide a medicalCodingContext, you must
    # set this to true.
    member enabled : ::Bool, "enabled", required: true

    define_shape_methods
  end

  # Response containing settings for medical code generation.
  class MedicalCodeGenerationSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether medical code generation was requested for the
    # session.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # Encounter context for a medical coding job. All fields are optional.
  class MedicalCodesEncounterContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of the encounter, either in person or telehealth.
    member encounter_type : (AWS::ConnectHealth::EncounterType | ::String), "encounterType", converter: AWS::ConnectHealth::Converters::EncounterType

    # The reason for the encounter. The reason can contain letters, numbers,
    # spaces, periods, commas, and hyphens, and can't contain only spaces.
    member encounter_reason : ::String, "encounterReason"

    # Specifies whether the encounter took place outside regular business
    # hours.
    member after_hours : ::Bool, "afterHours"

    # The date of the encounter, in YYYY-MM-DD format. The date can't be
    # more than one day after the current date in UTC.
    member encounter_date : ::String, "encounterDate"

    # The duration of the encounter, in minutes, from 1 to 1440.
    member encounter_duration_minutes : ::Int32, "encounterDurationMinutes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " encounter_type="
      @encounter_type.inspect(io)
      io << ", encounter_reason="
      io << "[REDACTED]"
      io << ", after_hours="
      @after_hours.inspect(io)
      io << ", encounter_date="
      io << "[REDACTED]"
      io << ", encounter_duration_minutes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Patient context for a medical coding job. All fields are optional.
  class MedicalCodesPatientContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The sex of the patient.
    member sex : (AWS::ConnectHealth::Sex | ::String), "sex", converter: AWS::ConnectHealth::Converters::Sex

    # The status of the patient, either new or established.
    member status : (AWS::ConnectHealth::PatientStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::PatientStatus

    # The date of birth of the patient, in YYYY-MM-DD format. The date can't
    # be after the current date in UTC.
    member date_of_birth : ::String, "dateOfBirth"

    # The insurance of the patient.
    member insurance : ::String, "insurance"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sex="
      io << "[REDACTED]"
      io << ", status="
      io << "[REDACTED]"
      io << ", date_of_birth="
      io << "[REDACTED]"
      io << ", insurance="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Patient and encounter context for medical code generation. Providing
  # this information can improve the accuracy of the medical codes. To
  # provide it, you must also set enabled to true in
  # medicalCodeGenerationSettings. All fields are optional. The service
  # generates medical codes without any field that you leave out.
  class MedicalCodingContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The sex of the patient.
    member sex : (AWS::ConnectHealth::Sex | ::String), "sex", converter: AWS::ConnectHealth::Converters::Sex

    # The status of the patient, either new or established.
    member status : (AWS::ConnectHealth::PatientStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::PatientStatus

    # The date of birth of the patient, in YYYY-MM-DD format. The date can't
    # be after the current date in UTC.
    member date_of_birth : ::String, "dateOfBirth"

    # The type of the encounter, either in person or telehealth.
    member encounter_type : (AWS::ConnectHealth::EncounterType | ::String), "encounterType", converter: AWS::ConnectHealth::Converters::EncounterType

    # The reason for the encounter. The reason can contain letters, numbers,
    # spaces, periods, commas, and hyphens, and can't contain only spaces.
    member encounter_reason : ::String, "encounterReason"

    # Specifies whether the encounter took place outside regular business
    # hours.
    member after_hours : ::Bool, "afterHours"

    # The date of the encounter, in YYYY-MM-DD format. The date can't be
    # more than one day after the current date in UTC.
    member encounter_date : ::String, "encounterDate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sex="
      io << "[REDACTED]"
      io << ", status="
      io << "[REDACTED]"
      io << ", date_of_birth="
      io << "[REDACTED]"
      io << ", encounter_type="
      @encounter_type.inspect(io)
      io << ", encounter_reason="
      io << "[REDACTED]"
      io << ", after_hours="
      @after_hours.inspect(io)
      io << ", encounter_date="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The results of building a medical coding dataset.
  class MedicalCodingDatasetArtifacts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 location, under the s3OutputPath of the dataset, of the
    # evaluation scores for the dataset.
    member evaluation_s3_uri : ::String, "evaluationS3Uri"

    define_shape_methods
  end

  # The configuration of a medical coding dataset. Amazon Connect Health
  # uses the coded examples that are in the input location when you create
  # the dataset, and writes evaluation scores to the output location, with
  # your permissions. Later changes to the input location don't change the
  # dataset.
  class MedicalCodingDatasetConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 location of your coded examples. You need s3:GetObject
    # and s3:ListBucket permissions for it, and kms:Decrypt if you encrypt
    # it with an AWS KMS key.
    member s3_input_path : ::String, "s3InputPath", required: true

    # **Required.**
    # The Amazon S3 location where Amazon Connect Health writes the
    # evaluation scores for the dataset. You need s3:PutObject permission
    # for it, and kms:GenerateDataKey if you encrypt it with an AWS KMS key.
    member s3_output_path : ::String, "s3OutputPath", required: true

    define_shape_methods
  end

  # The location of the results of a medical coding job.
  class MedicalCodingOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 location of the medical codes that the job generated.
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  # The output configuration for a medical coding job.
  class MedicalCodingOutputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 location where Amazon Connect Health writes the results
    # of the job.
    member s3_output_path : ::String, "s3OutputPath", required: true

    define_shape_methods
  end

  # An event containing audio data for the Medical Scribe stream
  class MedicalScribeAudioEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The audio data chunk
    member audio_chunk : ::Bytes, "audioChunk", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # An event containing raw binary audio data for the Medical Scribe stream.
  # The audio is sent as a raw binary payload rather than as a
  # base64-encoded value.
  class MedicalScribeBinaryAudioEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The raw binary audio data chunk
    member audio_chunk : ::Bytes, "audioChunk", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # Defines a channel in the audio stream
  class MedicalScribeChannelDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The channel identifier
    member channel_id : ::Int32, "channelId", required: true

    # **Required.**
    # The role of the participant on this channel
    member participant_role : (AWS::ConnectHealth::MedicalScribeParticipantRole | ::String), "participantRole", converter: AWS::ConnectHealth::Converters::MedicalScribeParticipantRole, required: true

    define_shape_methods
  end

  # Real-time extraction is in preview release for Amazon Connect Health and
  # is subject to change. To request access to this feature, contact your
  # AWS account team.
  #
  # The session's checklist as of this point in the session. Each event
  # carries every item with its current status, not only the items that
  # changed.
  class MedicalScribeChecklistEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of this snapshot. Versions increase within a session and
    # can skip values. Keep the snapshot with the highest version and ignore
    # any event whose version is not higher, including after you reconnect
    # to the session. Versions of checklist events and periodontal chart
    # events are independent.
    member snapshot_version : ::Int64, "snapshotVersion", required: true

    # **Required.**
    # The checklists for the session. The list is empty when no checklist is
    # active.
    member checklists : ::Array(AWS::ConnectHealth::Checklist), "checklists", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " snapshot_version="
      @snapshot_version.inspect(io)
      io << ", checklists="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An event containing configuration for the Medical Scribe session
  class MedicalScribeConfigurationEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Settings for actions to perform after the stream ends
    member post_stream_action_settings : AWS::ConnectHealth::MedicalScribePostStreamActionSettings, "postStreamActionSettings", required: true

    # Channel definitions for the audio stream
    member channel_definitions : ::Array(AWS::ConnectHealth::MedicalScribeChannelDefinition), "channelDefinitions"

    # Context information about the clinical encounter
    member encounter_context : AWS::ConnectHealth::EncounterContext, "encounterContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " post_stream_action_settings="
      io << "[REDACTED]"
      io << ", channel_definitions="
      @channel_definitions.inspect(io)
      io << ", encounter_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input stream for Medical Scribe containing audio and configuration events
  module MedicalScribeInputStream
    module Readers
      define_variant_readers(
        {as_audio_event, Variants::AudioEvent, AWS::ConnectHealth::MedicalScribeAudioEvent},
        {as_binary_audio_event, Variants::BinaryAudioEvent, AWS::ConnectHealth::MedicalScribeBinaryAudioEvent},
        {as_session_control_event, Variants::SessionControlEvent, AWS::ConnectHealth::MedicalScribeSessionControlEvent},
        {as_configuration_event, Variants::ConfigurationEvent, AWS::ConnectHealth::MedicalScribeConfigurationEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class AudioEvent
        getter value : AWS::ConnectHealth::MedicalScribeAudioEvent

        def initialize(@value : AWS::ConnectHealth::MedicalScribeAudioEvent)
        end

        include Readers
        override_variant_reader(as_audio_event, AWS::ConnectHealth::MedicalScribeAudioEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::MedicalScribeAudioEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An event containing raw binary audio data for the Medical Scribe
      # stream. The audio is sent as a raw binary payload rather than as a
      # base64-encoded value.
      class BinaryAudioEvent
        getter value : AWS::ConnectHealth::MedicalScribeBinaryAudioEvent

        def initialize(@value : AWS::ConnectHealth::MedicalScribeBinaryAudioEvent)
        end

        include Readers
        override_variant_reader(as_binary_audio_event, AWS::ConnectHealth::MedicalScribeBinaryAudioEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::MedicalScribeBinaryAudioEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class SessionControlEvent
        getter value : AWS::ConnectHealth::MedicalScribeSessionControlEvent

        def initialize(@value : AWS::ConnectHealth::MedicalScribeSessionControlEvent)
        end

        include Readers
        override_variant_reader(as_session_control_event, AWS::ConnectHealth::MedicalScribeSessionControlEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::MedicalScribeSessionControlEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ConfigurationEvent
        getter value : AWS::ConnectHealth::MedicalScribeConfigurationEvent

        def initialize(@value : AWS::ConnectHealth::MedicalScribeConfigurationEvent)
        end

        include Readers
        override_variant_reader(as_configuration_event, AWS::ConnectHealth::MedicalScribeConfigurationEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::MedicalScribeConfigurationEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AudioEvent | Variants::BinaryAudioEvent | Variants::SessionControlEvent | Variants::ConfigurationEvent | Unknown

    define_variant_factories(
      {audio_event, AudioEvent, AWS::ConnectHealth::MedicalScribeAudioEvent},
      {binary_audio_event, BinaryAudioEvent, AWS::ConnectHealth::MedicalScribeBinaryAudioEvent},
      {session_control_event, SessionControlEvent, AWS::ConnectHealth::MedicalScribeSessionControlEvent},
      {configuration_event, ConfigurationEvent, AWS::ConnectHealth::MedicalScribeConfigurationEvent},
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
                 when "audioEvent"          then Variants::AudioEvent.new(pull)
                 when "binaryAudioEvent"    then Variants::BinaryAudioEvent.new(pull)
                 when "sessionControlEvent" then Variants::SessionControlEvent.new(pull)
                 when "configurationEvent"  then Variants::ConfigurationEvent.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MedicalScribeInputStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MedicalScribeInputStream",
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
              in Variants::AudioEvent          then "audioEvent"
              in Variants::BinaryAudioEvent    then "binaryAudioEvent"
              in Variants::SessionControlEvent then "sessionControlEvent"
              in Variants::ConfigurationEvent  then "configurationEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectHealth::MedicalScribeInputStream::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectHealth::MedicalScribeInputStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectHealth::MedicalScribeInputStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectHealth::MedicalScribeInputStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectHealth::MedicalScribeInputStream.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::MedicalScribeLanguageCode, MedicalScribeLanguageCode,
    {EnUs, "en-US", ""},
    {Multi, "multi", ""},
  )

  # Detailed information about a Medical Scribe listening session
  class MedicalScribeListeningSessionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Session identifier
    member session_id : ::String, "sessionId"

    # The Domain identifier
    member domain_id : ::String, "domainId"

    # The Subscription identifier
    member subscription_id : ::String, "subscriptionId"

    # The Language Code for the audio in the session
    member language_code : (AWS::ConnectHealth::MedicalScribeLanguageCode | ::String), "languageCode", converter: AWS::ConnectHealth::Converters::MedicalScribeLanguageCode

    # The sample rate of the input audio
    member media_sample_rate_hertz : ::Int32, "mediaSampleRateHertz"

    # The encoding for the input audio
    member media_encoding : (AWS::ConnectHealth::MedicalScribeMediaEncoding | ::String), "mediaEncoding", converter: AWS::ConnectHealth::Converters::MedicalScribeMediaEncoding

    # Channel definitions for the audio stream
    member channel_definitions : ::Array(AWS::ConnectHealth::MedicalScribeChannelDefinition), "channelDefinitions"

    # Settings for post-stream actions
    member post_stream_action_settings : AWS::ConnectHealth::MedicalScribePostStreamActionSettingsResponse, "postStreamActionSettings"

    # Results of post-stream actions
    member post_stream_action_result : AWS::ConnectHealth::MedicalScribePostStreamActionsResult, "postStreamActionResult"

    # Indicates whether encounter context was provided
    member encounter_context_provided : ::Bool, "encounterContextProvided"

    # Indicates whether medical coding context was provided.
    member medical_coding_context_provided : ::Bool, "medicalCodingContextProvided"

    # The current status of the stream
    member stream_status : (AWS::ConnectHealth::MedicalScribeStreamStatus | ::String), "streamStatus", converter: AWS::ConnectHealth::Converters::MedicalScribeStreamStatus

    # The timestamp when the stream was created
    member stream_creation_time : ::Time, "streamCreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the stream ended
    member stream_end_time : ::Time, "streamEndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::MedicalScribeMediaEncoding, MedicalScribeMediaEncoding,
    {Pcm, "pcm", ""},
    {Flac, "flac", ""},
  )

  # The output stream of a listening session. It carries transcript events,
  # periodontal chart events, checklist events, and errors.
  module MedicalScribeOutputStream
    module Readers
      define_variant_readers(
        {as_transcript_event, Variants::TranscriptEvent, AWS::ConnectHealth::MedicalScribeTranscriptEvent},
        {as_internal_failure_exception, Variants::InternalFailureException, AWS::ConnectHealth::InternalServerException},
        {as_validation_exception, Variants::ValidationException, AWS::ConnectHealth::ValidationException},
        {as_periodontal_chart_event, Variants::PeriodontalChartEvent, AWS::ConnectHealth::MedicalScribePeriodontalChartEvent},
        {as_checklist_event, Variants::ChecklistEvent, AWS::ConnectHealth::MedicalScribeChecklistEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class TranscriptEvent
        getter value : AWS::ConnectHealth::MedicalScribeTranscriptEvent

        def initialize(@value : AWS::ConnectHealth::MedicalScribeTranscriptEvent)
        end

        include Readers
        override_variant_reader(as_transcript_event, AWS::ConnectHealth::MedicalScribeTranscriptEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::MedicalScribeTranscriptEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class InternalFailureException
        getter value : AWS::ConnectHealth::InternalServerException

        def initialize(@value : AWS::ConnectHealth::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_failure_exception, AWS::ConnectHealth::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ValidationException
        getter value : AWS::ConnectHealth::ValidationException

        def initialize(@value : AWS::ConnectHealth::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::ConnectHealth::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Real-time extraction is in preview release for Amazon Connect Health
      # and is subject to change. To request access to this feature, contact
      # your AWS account team.
      #
      # A snapshot of the periodontal chart. Amazon Connect Health sends this
      # event only when real-time extraction is enabled for the account and
      # periodontal charting is dictated during the session.
      class PeriodontalChartEvent
        getter value : AWS::ConnectHealth::MedicalScribePeriodontalChartEvent

        def initialize(@value : AWS::ConnectHealth::MedicalScribePeriodontalChartEvent)
        end

        include Readers
        override_variant_reader(as_periodontal_chart_event, AWS::ConnectHealth::MedicalScribePeriodontalChartEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::MedicalScribePeriodontalChartEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Real-time extraction is in preview release for Amazon Connect Health
      # and is subject to change. To request access to this feature, contact
      # your AWS account team.
      #
      # A snapshot of the session's checklist. Amazon Connect Health sends
      # this event only when real-time extraction is enabled for the account
      # and the session uses a supported note template.
      class ChecklistEvent
        getter value : AWS::ConnectHealth::MedicalScribeChecklistEvent

        def initialize(@value : AWS::ConnectHealth::MedicalScribeChecklistEvent)
        end

        include Readers
        override_variant_reader(as_checklist_event, AWS::ConnectHealth::MedicalScribeChecklistEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::MedicalScribeChecklistEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TranscriptEvent | Variants::InternalFailureException | Variants::ValidationException | Variants::PeriodontalChartEvent | Variants::ChecklistEvent | Unknown

    define_variant_factories(
      {transcript_event, TranscriptEvent, AWS::ConnectHealth::MedicalScribeTranscriptEvent},
      {internal_failure_exception, InternalFailureException, AWS::ConnectHealth::InternalServerException},
      {validation_exception, ValidationException, AWS::ConnectHealth::ValidationException},
      {periodontal_chart_event, PeriodontalChartEvent, AWS::ConnectHealth::MedicalScribePeriodontalChartEvent},
      {checklist_event, ChecklistEvent, AWS::ConnectHealth::MedicalScribeChecklistEvent},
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
                 when "transcriptEvent"          then Variants::TranscriptEvent.new(pull)
                 when "internalFailureException" then Variants::InternalFailureException.new(pull)
                 when "validationException"      then Variants::ValidationException.new(pull)
                 when "periodontalChartEvent"    then Variants::PeriodontalChartEvent.new(pull)
                 when "checklistEvent"           then Variants::ChecklistEvent.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MedicalScribeOutputStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MedicalScribeOutputStream",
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
              in Variants::TranscriptEvent          then "transcriptEvent"
              in Variants::InternalFailureException then "internalFailureException"
              in Variants::ValidationException      then "validationException"
              in Variants::PeriodontalChartEvent    then "periodontalChartEvent"
              in Variants::ChecklistEvent           then "checklistEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectHealth::MedicalScribeOutputStream::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectHealth::MedicalScribeOutputStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectHealth::MedicalScribeOutputStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectHealth::MedicalScribeOutputStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectHealth::MedicalScribeOutputStream.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::MedicalScribeParticipantRole, MedicalScribeParticipantRole,
    {Patient, "PATIENT", ""},
    {Clinician, "CLINICIAN", ""},
  )

  # Real-time extraction is in preview release for Amazon Connect Health and
  # is subject to change. To request access to this feature, contact your
  # AWS account team.
  #
  # The periodontal chart as of this point in the session. Each event
  # carries every tooth charted so far, not only the teeth that changed.
  class MedicalScribePeriodontalChartEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of this snapshot. Versions increase within a session and
    # can skip values. Keep the snapshot with the highest version and ignore
    # any event whose version is not higher, including after you reconnect
    # to the session. Versions of checklist events and periodontal chart
    # events are independent.
    member snapshot_version : ::Int64, "snapshotVersion", required: true

    # **Required.**
    # The teeth that have a recorded value or are marked missing, in
    # ascending `toothNumber` order.
    member teeth : ::Array(AWS::ConnectHealth::PeriodontalTooth), "teeth", required: true

    # Items that need the clinician's confirmation.
    member review_items : ::Array(AWS::ConnectHealth::PeriodontalReview), "reviewItems"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " snapshot_version="
      @snapshot_version.inspect(io)
      io << ", teeth="
      io << "[REDACTED]"
      io << ", review_items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Settings for actions to perform after the audio stream ends
  class MedicalScribePostStreamActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member output_s3_uri : ::String, "outputS3Uri", required: true

    # **Required.**
    # Settings for clinical note generation
    member clinical_note_generation_settings : AWS::ConnectHealth::ClinicalNoteGenerationSettings, "clinicalNoteGenerationSettings", required: true

    # Settings for medical code generation. Medical code generation is in
    # preview release and is subject to change.
    member medical_code_generation_settings : AWS::ConnectHealth::MedicalCodeGenerationSettings, "medicalCodeGenerationSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " output_s3_uri="
      @output_s3_uri.inspect(io)
      io << ", clinical_note_generation_settings="
      io << "[REDACTED]"
      io << ", medical_code_generation_settings="
      @medical_code_generation_settings.inspect(io)
      io << ">"
    end
  end

  # Response containing settings for post-stream actions
  class MedicalScribePostStreamActionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member output_s3_uri : ::String, "outputS3Uri", required: true

    # **Required.**
    # Settings for clinical note generation
    member clinical_note_generation_settings : AWS::ConnectHealth::ClinicalNoteGenerationSettingsResponse, "clinicalNoteGenerationSettings", required: true

    # Settings for medical code generation. Returned only if you specified
    # medicalCodeGenerationSettings when you started the session.
    member medical_code_generation_settings : AWS::ConnectHealth::MedicalCodeGenerationSettingsResponse, "medicalCodeGenerationSettings"

    define_shape_methods
  end

  # Results of post-stream actions performed after the audio stream ended
  class MedicalScribePostStreamActionsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Results of clinical note generation
    member clinical_note_generation_result : AWS::ConnectHealth::ClinicalNoteGenerationResult, "clinicalNoteGenerationResult"

    # Results of medical code generation. Returned if medical code
    # generation runs for the session. Not returned if you set enabled to
    # false in medicalCodeGenerationSettings.
    member medical_code_generation_result : AWS::ConnectHealth::MedicalCodeGenerationResult, "medicalCodeGenerationResult"

    define_shape_methods
  end

  # An event for controlling the Medical Scribe session
  class MedicalScribeSessionControlEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of session control event
    member type_ : (AWS::ConnectHealth::MedicalScribeSessionControlEventType | ::String), "type", converter: AWS::ConnectHealth::Converters::MedicalScribeSessionControlEventType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::MedicalScribeSessionControlEventType, MedicalScribeSessionControlEventType,
    {EndOfSession, "END_OF_SESSION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::MedicalScribeStreamStatus, MedicalScribeStreamStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Paused, "PAUSED", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # An event containing transcript data from the Medical Scribe stream
  class MedicalScribeTranscriptEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A segment of the transcript
    member transcript_segment : AWS::ConnectHealth::MedicalScribeTranscriptSegment, "transcriptSegment"

    define_shape_methods
  end

  # A segment of transcript text with timing and channel information
  class MedicalScribeTranscriptSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for this segment
    member segment_id : ::String, "segmentId"

    # The offset from audio start when the audio for this segment begins
    member audio_begin_offset : ::Float64, "audioBeginOffset", converter: AWS::JSON::Float64Converter

    # The offset from audio start when the audio for this segment ends
    member audio_end_offset : ::Float64, "audioEndOffset", converter: AWS::JSON::Float64Converter

    # Indicates whether this is a partial or final transcript
    member is_partial : ::Bool, "isPartial"

    # The channel identifier for this segment
    member channel_id : ::String, "channelId"

    # The transcript text content
    member content : ::String, "content"

    define_shape_methods
  end

  # Settings for the note template to use for clinical note generation
  module NoteTemplateSettings
    module Readers
      define_variant_readers(
        {as_managed_template, Variants::ManagedTemplate, AWS::ConnectHealth::ManagedTemplate},
        {as_custom_template, Variants::CustomTemplate, AWS::ConnectHealth::CustomTemplate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class ManagedTemplate
        getter value : AWS::ConnectHealth::ManagedTemplate

        def initialize(@value : AWS::ConnectHealth::ManagedTemplate)
        end

        include Readers
        override_variant_reader(as_managed_template, AWS::ConnectHealth::ManagedTemplate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::ManagedTemplate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class CustomTemplate
        getter value : AWS::ConnectHealth::CustomTemplate

        def initialize(@value : AWS::ConnectHealth::CustomTemplate)
        end

        include Readers
        override_variant_reader(as_custom_template, AWS::ConnectHealth::CustomTemplate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::CustomTemplate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ManagedTemplate | Variants::CustomTemplate | Unknown

    define_variant_factories(
      {managed_template, ManagedTemplate, AWS::ConnectHealth::ManagedTemplate},
      {custom_template, CustomTemplate, AWS::ConnectHealth::CustomTemplate},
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
                 when "managedTemplate" then Variants::ManagedTemplate.new(pull)
                 when "customTemplate"  then Variants::CustomTemplate.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NoteTemplateSettings",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NoteTemplateSettings",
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
              in Variants::ManagedTemplate then "managedTemplate"
              in Variants::CustomTemplate  then "customTemplate"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectHealth::NoteTemplateSettings::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectHealth::NoteTemplateSettings.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectHealth::NoteTemplateSettings.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectHealth::NoteTemplateSettings.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectHealth::NoteTemplateSettings.to_json(__v, json) } }
        end
      end
    end
  end

  # Response containing note template settings
  module NoteTemplateSettingsResponse
    module Readers
      define_variant_readers(
        {as_managed_template, Variants::ManagedTemplate, AWS::ConnectHealth::ManagedTemplateResponse},
        {as_custom_template, Variants::CustomTemplate, AWS::ConnectHealth::CustomTemplateResponse},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class ManagedTemplate
        getter value : AWS::ConnectHealth::ManagedTemplateResponse

        def initialize(@value : AWS::ConnectHealth::ManagedTemplateResponse)
        end

        include Readers
        override_variant_reader(as_managed_template, AWS::ConnectHealth::ManagedTemplateResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::ManagedTemplateResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class CustomTemplate
        getter value : AWS::ConnectHealth::CustomTemplateResponse

        def initialize(@value : AWS::ConnectHealth::CustomTemplateResponse)
        end

        include Readers
        override_variant_reader(as_custom_template, AWS::ConnectHealth::CustomTemplateResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectHealth::CustomTemplateResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ManagedTemplate | Variants::CustomTemplate | Unknown

    define_variant_factories(
      {managed_template, ManagedTemplate, AWS::ConnectHealth::ManagedTemplateResponse},
      {custom_template, CustomTemplate, AWS::ConnectHealth::CustomTemplateResponse},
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
                 when "managedTemplate" then Variants::ManagedTemplate.new(pull)
                 when "customTemplate"  then Variants::CustomTemplate.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NoteTemplateSettingsResponse",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NoteTemplateSettingsResponse",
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
              in Variants::ManagedTemplate then "managedTemplate"
              in Variants::CustomTemplate  then "customTemplate"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectHealth::NoteTemplateSettingsResponse::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectHealth::NoteTemplateSettingsResponse.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectHealth::NoteTemplateSettingsResponse.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectHealth::NoteTemplateSettingsResponse.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectHealth::NoteTemplateSettingsResponse.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration details for insights output.
  class OutputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # S3 URI where the insights output will be stored.
    member s3_output_path : ::String, "s3OutputPath", required: true

    define_shape_methods
  end

  # Details for an encounter
  class PatientInsightsEncounterContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Chief complaint for the visit
    member encounter_reason : ::String, "encounterReason", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " encounter_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details for a patient
  class PatientInsightsPatientContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of the patient
    member patient_id : ::String, "patientId", required: true

    # Date of birth of the patient.
    member date_of_birth : ::String, "dateOfBirth"

    # Pronouns preferred by the patient.
    member pronouns : (AWS::ConnectHealth::Pronouns | ::String), "pronouns", converter: AWS::ConnectHealth::Converters::Pronouns

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " patient_id="
      io << "[REDACTED]"
      io << ", date_of_birth="
      io << "[REDACTED]"
      io << ", pronouns="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::PatientStatus, PatientStatus,
    {New, "NEW", ""},
    {Established, "ESTABLISHED", ""},
  )

  # An item of the periodontal chart that needs the clinician's
  # confirmation.
  class PeriodontalReview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason for review. The following values are valid:
    #
    # - `SITE_NOT_CHARTED`: One or more sites have no reading.
    # - `VALUE_NOT_CHARTED`: A dictated value or charting instruction was
    #   not charted, for example because the value was out of range or not
    #   valid at its position.
    # - `READING_COUNT_MISMATCH`: The number of dictated values did not
    #   match the number of open sites. The values were charted as dictated.
    # - `LINE_UNCLEAR`: A line of dictation could not be interpreted and was
    #   not charted.
    # - `TOOTH_UNCLEAR`: A line of dictation did not identify the tooth and
    #   was not charted.
    # - `MISSING_TOOTH_CONFLICT`: The dictation conflicts with a tooth
    #   marked as missing.
    # - `MEASUREMENT_NOT_CHARTED`: The dictation included a measurement that
    #   the chart does not record, such as plaque, calculus, or the
    #   mucogingival junction.
    # - `SESSION_ISSUE`: The exam setup could not be used and all teeth were
    #   assumed to be present, or the earlier chart could not be restored
    #   and charting restarted.
    member reason : (AWS::ConnectHealth::PeriodontalReviewReason | ::String), "reason", converter: AWS::ConnectHealth::Converters::PeriodontalReviewReason, required: true

    # The tooth that the item refers to.
    member tooth_number : ::Int32, "toothNumber"

    # The probing sites of that tooth that the item refers to.
    member sites : ::Array((AWS::ConnectHealth::PeriodontalSiteName | ::String)), "sites", converter: ::JSON::ArrayConverter(AWS::ConnectHealth::Converters::PeriodontalSiteName)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " reason="
      io << "[REDACTED]"
      io << ", tooth_number="
      io << "[REDACTED]"
      io << ", sites="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::PeriodontalReviewReason, PeriodontalReviewReason,
    {SiteNotCharted, "SITE_NOT_CHARTED", ""},
    {ValueNotCharted, "VALUE_NOT_CHARTED", ""},
    {ReadingCountMismatch, "READING_COUNT_MISMATCH", ""},
    {LineUnclear, "LINE_UNCLEAR", ""},
    {ToothUnclear, "TOOTH_UNCLEAR", ""},
    {MissingToothConflict, "MISSING_TOOTH_CONFLICT", ""},
    {MeasurementNotCharted, "MEASUREMENT_NOT_CHARTED", ""},
    {SessionIssue, "SESSION_ISSUE", ""},
  )

  # The measurements at one probing site of a tooth.
  class PeriodontalSite
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The probing site. The following values are valid:
    #
    # - `DB`: Distobuccal.
    # - `B`: Buccal.
    # - `MB`: Mesiobuccal.
    # - `DL`: Distolingual.
    # - `L`: Lingual.
    # - `ML`: Mesiolingual.
    member site : (AWS::ConnectHealth::PeriodontalSiteName | ::String), "site", converter: AWS::ConnectHealth::Converters::PeriodontalSiteName, required: true

    # The probing depth, in millimeters. The value ranges from 0 to 15.
    member probing_depth : ::Int32, "probingDepth"

    # The gingival recession, in millimeters. The value ranges from -5 to
    # 15. For example, `-1` represents "plus one."
    member recession : ::Int32, "recession"

    # Specifies whether the site bled during probing.
    member bleeding : ::Bool, "bleeding"

    # Specifies whether suppuration was present at the site.
    member suppuration : ::Bool, "suppuration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " site="
      io << "[REDACTED]"
      io << ", probing_depth="
      io << "[REDACTED]"
      io << ", recession="
      io << "[REDACTED]"
      io << ", bleeding="
      io << "[REDACTED]"
      io << ", suppuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::PeriodontalSiteName, PeriodontalSiteName,
    {Distobuccal, "DB", ""},
    {Buccal, "B", ""},
    {Mesiobuccal, "MB", ""},
    {Distolingual, "DL", ""},
    {Lingual, "L", ""},
    {Mesiolingual, "ML", ""},
  )

  # The chart for one tooth.
  class PeriodontalTooth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tooth number in the Universal Numbering System. The value ranges
    # from 1 to 32.
    member tooth_number : ::Int32, "toothNumber", required: true

    # **Required.**
    # Specifies whether the tooth is missing.
    member missing : ::Bool, "missing", required: true

    # The tooth mobility grade. The value ranges from 0 to 3.
    member mobility : ::Int32, "mobility"

    # The furcation involvement class. The value ranges from 0 to 3.
    member furcation : ::Int32, "furcation"

    # The probing sites that have a recorded measurement, in the order `MB`,
    # `B`, `DB`, `ML`, `L`, `DL`.
    member sites : ::Array(AWS::ConnectHealth::PeriodontalSite), "sites"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tooth_number="
      io << "[REDACTED]"
      io << ", missing="
      io << "[REDACTED]"
      io << ", mobility="
      io << "[REDACTED]"
      io << ", furcation="
      io << "[REDACTED]"
      io << ", sites="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::PostStreamArtifactGenerationStatus, PostStreamArtifactGenerationStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
    {Pending, "PENDING", ""},
    {Skipped, "SKIPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::Pronouns, Pronouns,
    {HeHim, "HE_HIM", ""},
    {SheHer, "SHE_HER", ""},
    {TheyThem, "THEY_THEM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::ProviderRole, ProviderRole,
    {Clinician, "CLINICIAN", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This error is thrown when the requested resource is not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # S3 uri for input data source
  class S3Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 URI.
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::Sex, Sex,
    {Male, "MALE", ""},
    {Female, "FEMALE", ""},
    {NonBinary, "NON_BINARY", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::Specialty, Specialty,
    {PrimaryCare, "PRIMARY_CARE", ""},
  )

  class StartMedicalCodingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The clinical text to generate medical codes for, such as a clinical
    # note.
    member text : ::String, "text", required: true

    # Patient context for the job. Providing this information can improve
    # the accuracy of the medical codes.
    member patient_context : AWS::ConnectHealth::MedicalCodesPatientContext, "patientContext"

    # Encounter context for the job. Providing this information can improve
    # the accuracy of the medical codes.
    member encounter_context : AWS::ConnectHealth::MedicalCodesEncounterContext, "encounterContext"

    # **Required.**
    # The output configuration for the job.
    member output_data_config : AWS::ConnectHealth::MedicalCodingOutputDataConfig, "outputDataConfig", required: true

    # The unique identifier of an ACTIVE medical coding dataset in the
    # Domain to code against. If you don't specify a dataset, the job uses
    # the general medical coding knowledge base.
    member dataset_id : ::String, "datasetId"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", text="
      io << "[REDACTED]"
      io << ", patient_context="
      io << "[REDACTED]"
      io << ", encounter_context="
      io << "[REDACTED]"
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", dataset_id="
      @dataset_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class StartMedicalCodingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the medical coding job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The unique identifier of the medical coding job.
    member job_id : ::String, "jobId", required: true

    # The date and time that the medical coding job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class StartMedicalScribeListeningSessionRequest
    include ::JSON::Serializable

    # **Required.**
    # The Session identifier
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # **Required.**
    # The Domain identifier
    @[::JSON::Field(key: "domainId", ignore_serialize: true)]
    @domain_id : ::String? = nil
    define_field_accessors(domain_id, ::String)

    # **Required.**
    # The Subscription identifier
    @[::JSON::Field(key: "subscriptionId", ignore_serialize: true)]
    @subscription_id : ::String? = nil
    define_field_accessors(subscription_id, ::String)

    # **Required.**
    # The Language Code for the audio in the session
    @[::JSON::Field(key: "languageCode", ignore_serialize: true, converter: AWS::ConnectHealth::Converters::MedicalScribeLanguageCode)]
    @language_code : (AWS::ConnectHealth::MedicalScribeLanguageCode | ::String)? = nil
    define_field_accessors(language_code, (AWS::ConnectHealth::MedicalScribeLanguageCode | ::String))

    # **Required.**
    # The sample rate of the input audio
    @[::JSON::Field(key: "mediaSampleRateHertz", ignore_serialize: true)]
    @media_sample_rate_hertz : ::Int32? = nil
    define_field_accessors(media_sample_rate_hertz, ::Int32)

    # **Required.**
    # The encoding for the input audio
    @[::JSON::Field(key: "mediaEncoding", ignore_serialize: true, converter: AWS::ConnectHealth::Converters::MedicalScribeMediaEncoding)]
    @media_encoding : (AWS::ConnectHealth::MedicalScribeMediaEncoding | ::String)? = nil
    define_field_accessors(media_encoding, (AWS::ConnectHealth::MedicalScribeMediaEncoding | ::String))

    @[::JSON::Field(key: "inputStream", ignore: true)]
    @input_stream : ::AWS::Core::EventStream::EventStream(AWS::ConnectHealth::MedicalScribeInputStream::Type)? = nil
    define_field_accessors(input_stream, ::AWS::Core::EventStream::EventStream(AWS::ConnectHealth::MedicalScribeInputStream::Type))

    def initialize(
      @session_id : ::String? = nil,
      @domain_id : ::String? = nil,
      @subscription_id : ::String? = nil,
      @language_code : (AWS::ConnectHealth::MedicalScribeLanguageCode | ::String)? = nil,
      @media_sample_rate_hertz : ::Int32? = nil,
      @media_encoding : (AWS::ConnectHealth::MedicalScribeMediaEncoding | ::String)? = nil,
      @input_stream : ::AWS::Core::EventStream::EventStream(AWS::ConnectHealth::MedicalScribeInputStream::Type)? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __session_id = @session_id
      headers.add("x-amzn-medscribe-session-id", AWS::Core::HttpField.to_header(__session_id)) unless __session_id.nil?
      __domain_id = @domain_id
      headers.add("x-amzn-medscribe-domain-id", AWS::Core::HttpField.to_header(__domain_id)) unless __domain_id.nil?
      __subscription_id = @subscription_id
      headers.add("x-amzn-medscribe-subscription-id", AWS::Core::HttpField.to_header(__subscription_id)) unless __subscription_id.nil?
      __language_code = @language_code
      headers.add("x-amzn-medscribe-language-code", AWS::Core::HttpField.to_header(__language_code)) unless __language_code.nil?
      __media_sample_rate_hertz = @media_sample_rate_hertz
      headers.add("x-amzn-medscribe-sample-rate", AWS::Core::HttpField.to_header(__media_sample_rate_hertz)) unless __media_sample_rate_hertz.nil?
      __media_encoding = @media_encoding
      headers.add("x-amzn-medscribe-media-encoding", AWS::Core::HttpField.to_header(__media_encoding)) unless __media_encoding.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalScribeListeningSessionRequest", "session_id") if @session_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalScribeListeningSessionRequest", "domain_id") if @domain_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalScribeListeningSessionRequest", "subscription_id") if @subscription_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalScribeListeningSessionRequest", "language_code") if @language_code.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalScribeListeningSessionRequest", "media_sample_rate_hertz") if @media_sample_rate_hertz.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalScribeListeningSessionRequest", "media_encoding") if @media_encoding.nil?
      @input_stream.try do |__v0|
        __v0.try do |__u1|
          case __u1
          when AWS::ConnectHealth::MedicalScribeInputStream::Variants::AudioEvent
            __u1.value.validate!
          when AWS::ConnectHealth::MedicalScribeInputStream::Variants::BinaryAudioEvent
            __u1.value.validate!
          when AWS::ConnectHealth::MedicalScribeInputStream::Variants::SessionControlEvent
            __u1.value.validate!
          when AWS::ConnectHealth::MedicalScribeInputStream::Variants::ConfigurationEvent
            __u1.value.validate!
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-session-id"]?, ::String)
      result.domain_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-domain-id"]?, ::String)
      result.subscription_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-subscription-id"]?, ::String)
      result.language_code = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-language-code"]?, (AWS::ConnectHealth::MedicalScribeLanguageCode | ::String))
      result.media_sample_rate_hertz = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-sample-rate"]?, ::Int32)
      result.media_encoding = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-media-encoding"]?, (AWS::ConnectHealth::MedicalScribeMediaEncoding | ::String))
      result.input_stream = (payload_body = response.body) && !payload_body.empty? ? AWS::ConnectHealth::MedicalScribeInputStream.from_json(payload_body) : nil
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", domain_id="
      @domain_id.inspect(io)
      io << ", subscription_id="
      @subscription_id.inspect(io)
      io << ", language_code="
      @language_code.inspect(io)
      io << ", media_sample_rate_hertz="
      @media_sample_rate_hertz.inspect(io)
      io << ", media_encoding="
      @media_encoding.inspect(io)
      io << ", input_stream="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartMedicalScribeListeningSessionResponse
    include ::JSON::Serializable

    # The Session identifier
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # The Domain identifier
    @[::JSON::Field(key: "domainId", ignore_serialize: true)]
    @domain_id : ::String? = nil
    define_field_accessors(domain_id, ::String)

    # The Subscription identifier
    @[::JSON::Field(key: "subscriptionId", ignore_serialize: true)]
    @subscription_id : ::String? = nil
    define_field_accessors(subscription_id, ::String)

    # The Request identifier
    @[::JSON::Field(key: "requestId", ignore_serialize: true)]
    @request_id : ::String? = nil
    define_field_accessors(request_id, ::String)

    # The Language Code for the audio in the session
    @[::JSON::Field(key: "languageCode", ignore_serialize: true, converter: AWS::ConnectHealth::Converters::MedicalScribeLanguageCode)]
    @language_code : (AWS::ConnectHealth::MedicalScribeLanguageCode | ::String)? = nil
    define_field_accessors(language_code, (AWS::ConnectHealth::MedicalScribeLanguageCode | ::String))

    # The sample rate of the input audio
    @[::JSON::Field(key: "mediaSampleRateHertz", ignore_serialize: true)]
    @media_sample_rate_hertz : ::Int32? = nil
    define_field_accessors(media_sample_rate_hertz, ::Int32)

    # The encoding for the input audio
    @[::JSON::Field(key: "mediaEncoding", ignore_serialize: true, converter: AWS::ConnectHealth::Converters::MedicalScribeMediaEncoding)]
    @media_encoding : (AWS::ConnectHealth::MedicalScribeMediaEncoding | ::String)? = nil
    define_field_accessors(media_encoding, (AWS::ConnectHealth::MedicalScribeMediaEncoding | ::String))

    # The output stream that contains transcript events, periodontal chart
    # events, checklist events, and errors.
    @[::JSON::Field(key: "responseStream", ignore: true)]
    @response_stream : ::AWS::Core::EventStream::EventStream(AWS::ConnectHealth::MedicalScribeOutputStream::Type)? = nil
    define_field_accessors(response_stream, ::AWS::Core::EventStream::EventStream(AWS::ConnectHealth::MedicalScribeOutputStream::Type))

    def initialize(
      @session_id : ::String? = nil,
      @domain_id : ::String? = nil,
      @subscription_id : ::String? = nil,
      @request_id : ::String? = nil,
      @language_code : (AWS::ConnectHealth::MedicalScribeLanguageCode | ::String)? = nil,
      @media_sample_rate_hertz : ::Int32? = nil,
      @media_encoding : (AWS::ConnectHealth::MedicalScribeMediaEncoding | ::String)? = nil,
      @response_stream : ::AWS::Core::EventStream::EventStream(AWS::ConnectHealth::MedicalScribeOutputStream::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::ConnectHealth::MedicalScribeOutputStream::Type)) : self
      result = new
      result.response_stream = event_stream
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-session-id"]?, ::String)
      result.domain_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-domain-id"]?, ::String)
      result.subscription_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-subscription-id"]?, ::String)
      result.request_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-request-id"]?, ::String)
      result.language_code = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-language-code"]?, (AWS::ConnectHealth::MedicalScribeLanguageCode | ::String))
      result.media_sample_rate_hertz = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-sample-rate"]?, ::Int32)
      result.media_encoding = AWS::Core::HttpField.from_header(response.headers["x-amzn-medscribe-media-encoding"]?, (AWS::ConnectHealth::MedicalScribeMediaEncoding | ::String))
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", domain_id="
      @domain_id.inspect(io)
      io << ", subscription_id="
      @subscription_id.inspect(io)
      io << ", request_id="
      @request_id.inspect(io)
      io << ", language_code="
      @language_code.inspect(io)
      io << ", media_sample_rate_hertz="
      @media_sample_rate_hertz.inspect(io)
      io << ", media_encoding="
      @media_encoding.inspect(io)
      io << ", response_stream="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartPatientInsightsJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    member patient_context : AWS::ConnectHealth::PatientInsightsPatientContext, "patientContext", required: true

    # **Required.**
    member insights_context : AWS::ConnectHealth::InsightsContext, "insightsContext", required: true

    # **Required.**
    member encounter_context : AWS::ConnectHealth::PatientInsightsEncounterContext, "encounterContext", required: true

    # **Required.**
    member user_context : AWS::ConnectHealth::UserContext, "userContext", required: true

    # **Required.**
    member input_data_config : AWS::ConnectHealth::InputDataConfig, "inputDataConfig", required: true

    # **Required.**
    member output_data_config : AWS::ConnectHealth::OutputDataConfig, "outputDataConfig", required: true

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", patient_context="
      io << "[REDACTED]"
      io << ", insights_context="
      @insights_context.inspect(io)
      io << ", encounter_context="
      io << "[REDACTED]"
      io << ", user_context="
      io << "[REDACTED]"
      io << ", input_data_config="
      io << "[REDACTED]"
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class StartPatientInsightsJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    member job_id : ::String, "jobId", required: true

    # Date and time the patient insights job was submitted.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class SubmitFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the parent Domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The identifier of the artifact source. For a clinical document, this
    # is the session ID. For a set of medical codes, this is the medical
    # coding job ID.
    member artifact_source_id : ::String, "artifactSourceId", required: true

    # The unique identifier of the Subscription.
    member subscription_id : ::String, "subscriptionId"

    # **Required.**
    # The type of artifact that you submit feedback for. The following
    # values are valid:
    #
    # - CLINICAL_DOC is the clinical document generated for an ambient
    #   documentation session.
    # - MEDICAL_CODES is the set of medical codes generated by a medical
    #   coding job.
    member artifact_type : (AWS::ConnectHealth::FeedbackArtifactType | ::String), "artifactType", converter: AWS::ConnectHealth::Converters::FeedbackArtifactType, required: true

    # **Required.**
    # The Amazon Simple Storage Service (Amazon S3) URI of the final
    # artifact that the clinician signed.
    member signed_artifact_s3_uri : ::String, "signedArtifactS3Uri", required: true

    # The Amazon S3 URI of the clinical document or set of medical codes
    # that Amazon Connect Health generated.
    member generated_artifact_s3_uri : ::String, "generatedArtifactS3Uri"

    # Optional comments about the feedback.
    member comments : ::String, "comments"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If this token matches a
    # previous request, the service ignores the request but does not return
    # an error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", artifact_source_id="
      @artifact_source_id.inspect(io)
      io << ", subscription_id="
      @subscription_id.inspect(io)
      io << ", artifact_type="
      @artifact_type.inspect(io)
      io << ", signed_artifact_s3_uri="
      @signed_artifact_s3_uri.inspect(io)
      io << ", generated_artifact_s3_uri="
      @generated_artifact_s3_uri.inspect(io)
      io << ", comments="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class SubmitFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Complete subscription resource data.
  class SubscriptionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    member subscription_id : ::String, "subscriptionId", required: true

    # **Required.**
    member arn : ::String, "arn", required: true

    # **Required.**
    member status : (AWS::ConnectHealth::SubscriptionStatus | ::String), "status", converter: AWS::ConnectHealth::Converters::SubscriptionStatus, required: true

    # **Required.**
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    member activated_at : ::Time, "activatedAt", converter: AWS::JSON::EpochSecondsConverter

    member deactivated_at : ::Time, "deactivatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectHealth::SubscriptionStatus, SubscriptionStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to tag
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to add to the resource
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # Instructions for generating a specific section of a clinical note
  class TemplateSectionInstruction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The header for this section of the template
    member section_header : ::String, "sectionHeader", required: true

    # **Required.**
    # The instruction for generating this section
    member section_instruction : ::String, "sectionInstruction", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " section_header="
      io << "[REDACTED]"
      io << ", section_instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This error is thrown when the client exceeds the allowed request rate.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to untag
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys to remove from the resource
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # Details for user initiating insights job
  class UserContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member role : (AWS::ConnectHealth::ProviderRole | ::String), "role", converter: AWS::ConnectHealth::Converters::ProviderRole, required: true

    # **Required.**
    # Unique identifier of the user
    member user_id : ::String, "userId", required: true

    member specialty : (AWS::ConnectHealth::Specialty | ::String), "specialty", converter: AWS::ConnectHealth::Converters::Specialty

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role="
      @role.inspect(io)
      io << ", user_id="
      io << "[REDACTED]"
      io << ", specialty="
      @specialty.inspect(io)
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This error is thrown when the client supplies invalid input to the API.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Configuration for the Domain web application, including Identity Center
  # settings. If provided, all fields are required.
  class WebAppConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the IAM role used for EHR operations.
    member ehr_role : ::String, "ehrRole", required: true

    # **Required.**
    # The Identity Center application ID associated with this Domain.
    member idc_application_id : ::String, "idcApplicationId", required: true

    # **Required.**
    # The AWS region where Identity Center is configured.
    member idc_region : ::String, "idcRegion", required: true

    define_shape_methods
  end
end
