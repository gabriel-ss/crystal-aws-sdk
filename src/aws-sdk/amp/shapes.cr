require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Amp
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The details of an alert manager definition. It is the configuration for
  # the alert manager, including information about receivers for routing
  # alerts.
  class AlertManagerDefinitionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that displays the current status of the alert manager
    # definition..
    member status : AWS::Amp::AlertManagerDefinitionStatus, "status", required: true

    # **Required.**
    # The actual alert manager definition.
    #
    # For details about the alert manager definition, see
    # [AlertManagedDefinitionData](https://docs.aws.amazon.com/prometheus/latest/APIReference/yaml-AlertManagerDefinitionData.html).
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The date and time that the alert manager definition was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the alert manager definition was most recently
    # changed.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The status of the alert manager.
  class AlertManagerDefinitionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the alert manager.
    member status_code : (AWS::Amp::AlertManagerDefinitionStatusCode | ::String), "statusCode", converter: AWS::Amp::Converters::AlertManagerDefinitionStatusCode, required: true

    # If there is a failure, the reason for the failure.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # State of an `AlertManagerDefinition`.
  ::AWS::Core.define_aws_enum(::AWS::Amp::AlertManagerDefinitionStatusCode, AlertManagerDefinitionStatusCode,
    {Creating, "CREATING", "Definition is being created. Update/Deletion is disallowed until\ndefinition is ACTIVE and workspace status is ACTIVE."},
    {Active, "ACTIVE", "Definition has been created/updated. Update/Deletion is disallowed until\ndefinition is ACTIVE and workspace status is ACTIVE."},
    {Updating, "UPDATING", "Definition is being updated. Update/Deletion is disallowed until\ndefinition is ACTIVE and workspace status is ACTIVE."},
    {Deleting, "DELETING", "Definition is being deleting. Update/Deletion is disallowed until\ndefinition is ACTIVE and workspace status is ACTIVE."},
    {CreationFailed, "CREATION_FAILED", "Definition creation failed."},
    {UpdateFailed, "UPDATE_FAILED", "Definition update failed."},
  )

  # The `AmpConfiguration` structure defines the Amazon Managed Service for
  # Prometheus instance a scraper should send metrics to.
  class AmpConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the Amazon Managed Service for Prometheus workspace.
    member workspace_arn : ::String, "workspaceArn", required: true

    define_shape_methods
  end

  # The configuration for the anomaly detection algorithm.
  module AnomalyDetectorConfiguration
    module Readers
      define_variant_readers(
        {as_random_cut_forest, Variants::RandomCutForest, AWS::Amp::RandomCutForestConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Random Cut Forest algorithm configuration for anomaly detection.
      class RandomCutForest
        getter value : AWS::Amp::RandomCutForestConfiguration

        def initialize(@value : AWS::Amp::RandomCutForestConfiguration)
        end

        include Readers
        override_variant_reader(as_random_cut_forest, AWS::Amp::RandomCutForestConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Amp::RandomCutForestConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RandomCutForest | Unknown

    define_variant_factories(
      {random_cut_forest, RandomCutForest, AWS::Amp::RandomCutForestConfiguration},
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
                 when "randomCutForest" then Variants::RandomCutForest.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AnomalyDetectorConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AnomalyDetectorConfiguration",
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
              in Variants::RandomCutForest then "randomCutForest"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Amp::AnomalyDetectorConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Amp::AnomalyDetectorConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Amp::AnomalyDetectorConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Amp::AnomalyDetectorConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Amp::AnomalyDetectorConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Detailed information about an anomaly detector.
  class AnomalyDetectorDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the anomaly detector.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the anomaly detector.
    member anomaly_detector_id : ::String, "anomalyDetectorId", required: true

    # **Required.**
    # The user-friendly name of the anomaly detector.
    member alias_ : ::String, "alias", required: true

    # **Required.**
    # The current status of the anomaly detector.
    member status : AWS::Amp::AnomalyDetectorStatus, "status", required: true

    # **Required.**
    # The timestamp when the anomaly detector was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the anomaly detector was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The frequency, in seconds, at which the anomaly detector evaluates
    # metrics.
    member evaluation_interval_in_seconds : ::Int32, "evaluationIntervalInSeconds"

    # The action taken when data is missing during evaluation.
    member missing_data_action : AWS::Amp::AnomalyDetectorMissingDataAction::Type, "missingDataAction", converter: AWS::Amp::AnomalyDetectorMissingDataAction

    # The algorithm configuration of the anomaly detector.
    member configuration : AWS::Amp::AnomalyDetectorConfiguration::Type, "configuration", converter: AWS::Amp::AnomalyDetectorConfiguration

    # The Amazon Managed Service for Prometheus metric labels associated
    # with the anomaly detector.
    member labels : ::Hash(::String, ::String), "labels"

    # The tags applied to the anomaly detector.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Specifies the action to take when data is missing during anomaly detection
  # evaluation.
  module AnomalyDetectorMissingDataAction
    module Readers
      define_variant_readers(
        {as_mark_as_anomaly, Variants::MarkAsAnomaly, ::Bool},
        {as_skip, Variants::Skip, ::Bool},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Marks missing data points as anomalies.
      class MarkAsAnomaly
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_mark_as_anomaly, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Skips evaluation when data is missing.
      class Skip
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_skip, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MarkAsAnomaly | Variants::Skip | Unknown

    define_variant_factories(
      {mark_as_anomaly, MarkAsAnomaly, ::Bool},
      {skip, Skip, ::Bool},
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
                 when "markAsAnomaly" then Variants::MarkAsAnomaly.new(pull)
                 when "skip"          then Variants::Skip.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AnomalyDetectorMissingDataAction",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AnomalyDetectorMissingDataAction",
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
              in Variants::MarkAsAnomaly then "markAsAnomaly"
              in Variants::Skip          then "skip"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Amp::AnomalyDetectorMissingDataAction::Unknown"))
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
        pull.read_array { arr << ::AWS::Amp::AnomalyDetectorMissingDataAction.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Amp::AnomalyDetectorMissingDataAction.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Amp::AnomalyDetectorMissingDataAction.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Amp::AnomalyDetectorMissingDataAction.to_json(__v, json) } }
        end
      end
    end
  end

  # The status information of an anomaly detector.
  class AnomalyDetectorStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status code of the anomaly detector.
    member status_code : (AWS::Amp::AnomalyDetectorStatusCode | ::String), "statusCode", converter: AWS::Amp::Converters::AnomalyDetectorStatusCode, required: true

    # A description of the current status of the anomaly detector.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amp::AnomalyDetectorStatusCode, AnomalyDetectorStatusCode,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {CreationFailed, "CREATION_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {DeletionFailed, "DELETION_FAILED", ""},
  )

  # Summary information about an anomaly detector for list operations.
  class AnomalyDetectorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the anomaly detector.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the anomaly detector.
    member anomaly_detector_id : ::String, "anomalyDetectorId", required: true

    # **Required.**
    # The user-friendly name of the anomaly detector.
    member alias_ : ::String, "alias", required: true

    # **Required.**
    # The current status of the anomaly detector.
    member status : AWS::Amp::AnomalyDetectorStatus, "status", required: true

    # **Required.**
    # The timestamp when the anomaly detector was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the anomaly detector was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tags applied to the anomaly detector.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The configuration identifies the CloudWatch dataset used as a scraper
  # destination.
  class CloudWatchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudWatch dataset. To use the
    # default dataset, specify `arn:aws:cloudwatch:::dataset/default`.
    member dataset_arn : ::String, "datasetArn", required: true

    define_shape_methods
  end

  # Configuration details for logging to CloudWatch Logs.
  class CloudWatchLogDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the CloudWatch log group to which the vended log data will
    # be published. This log group must exist prior to calling this
    # operation.
    member log_group_arn : ::String, "logGroupArn", required: true

    define_shape_methods
  end

  # Configuration settings for a scraper component.
  class ComponentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration options for the scraper component.
    member options : ::Hash(::String, ::String), "options"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    # **Required.**
    # Identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Type of the resource affected.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request would cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Represents the input of a `CreateAlertManagerDefinition` operation.
  class CreateAlertManagerDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to add the alert manager definition to.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The alert manager definition to add. A base64-encoded version of the
    # YAML alert manager definition file.
    #
    # For details about the alert manager definition, see
    # [AlertManagedDefinitionData](https://docs.aws.amazon.com/prometheus/latest/APIReference/yaml-AlertManagerDefinitionData.html).
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, required: true

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the output of a `CreateAlertManagerDefinition` operation.
  class CreateAlertManagerDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that displays the current status of the alert manager
    # definition.
    member status : AWS::Amp::AlertManagerDefinitionStatus, "status", required: true

    define_shape_methods
  end

  class CreateAnomalyDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the workspace where the anomaly detector will be
    # created.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # A user-friendly name for the anomaly detector.
    member alias_ : ::String, "alias", required: true

    # The frequency, in seconds, at which the anomaly detector evaluates
    # metrics. The default value is 60 seconds.
    member evaluation_interval_in_seconds : ::Int32, "evaluationIntervalInSeconds"

    # Specifies the action to take when data is missing during evaluation.
    member missing_data_action : AWS::Amp::AnomalyDetectorMissingDataAction::Type, "missingDataAction", converter: AWS::Amp::AnomalyDetectorMissingDataAction

    # **Required.**
    # The algorithm configuration for the anomaly detector.
    member configuration : AWS::Amp::AnomalyDetectorConfiguration::Type, "configuration", converter: AWS::Amp::AnomalyDetectorConfiguration, required: true

    # The Amazon Managed Service for Prometheus metric labels to associate
    # with the anomaly detector.
    member labels : ::Hash(::String, ::String), "labels"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # The metadata to apply to the anomaly detector to assist with
    # categorization and organization.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAnomalyDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created anomaly detector.
    member anomaly_detector_id : ::String, "anomalyDetectorId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created anomaly detector.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status information of the created anomaly detector.
    member status : AWS::Amp::AnomalyDetectorStatus, "status", required: true

    # The tags applied to the created anomaly detector.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Represents the input of a `CreateLoggingConfiguration` operation.
  class CreateLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to create the logging configuration for.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ARN of the CloudWatch log group to which the vended log data will
    # be published. This log group must exist prior to calling this
    # operation.
    member log_group_arn : ::String, "logGroupArn", required: true

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the output of a `CreateLoggingConfiguration` operation.
  class CreateLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that displays the current status of the logging
    # configuration.
    member status : AWS::Amp::LoggingConfigurationStatus, "status", required: true

    define_shape_methods
  end

  class CreateQueryLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace for which to create the query logging
    # configuration.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The destinations where query logs will be sent. Only CloudWatch Logs
    # destination is supported. The list must contain exactly one element.
    member destinations : ::Array(AWS::Amp::LoggingDestination), "destinations", required: true

    # (Optional) A unique, case-sensitive identifier that you can provide to
    # ensure the idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateQueryLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the query logging configuration.
    member status : AWS::Amp::QueryLoggingConfigurationStatus, "status", required: true

    define_shape_methods
  end

  # Represents the input of a `CreateRuleGroupsNamespace` operation.
  class CreateRuleGroupsNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to add the rule groups namespace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The name for the new rule groups namespace.
    member name : ::String, "name", required: true

    # **Required.**
    # The rules file to use in the new namespace.
    #
    # Contains the base64-encoded version of the YAML rules file.
    #
    # For details about the rule groups namespace structure, see
    # [RuleGroupsNamespaceData](https://docs.aws.amazon.com/prometheus/latest/APIReference/yaml-RuleGroupsNamespaceData.html).
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, required: true

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken"

    # The list of tag keys and values to associate with the rule groups
    # namespace.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the output of a `CreateRuleGroupsNamespace` operation.
  class CreateRuleGroupsNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the new rule groups namespace.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the new rule groups namespace.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A structure that returns the current status of the rule groups
    # namespace.
    member status : AWS::Amp::RuleGroupsNamespaceStatus, "status", required: true

    # The list of tag keys and values that are associated with the
    # namespace.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Represents the input of a `CreateScraper` operation.
  class CreateScraperRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # (optional) An alias to associate with the scraper. This is for your
    # use, and does not need to be unique.
    member alias_ : ::String, "alias"

    # **Required.**
    # The configuration file to use in the new scraper. For more
    # information, see [Scraper
    # configuration](https://docs.aws.amazon.com/prometheus/latest/userguide/AMP-collector-how-to.html#AMP-collector-configuration)
    # in the *Amazon Managed Service for Prometheus User Guide*.
    member scrape_configuration : AWS::Amp::ScrapeConfiguration::Type, "scrapeConfiguration", converter: AWS::Amp::ScrapeConfiguration, required: true

    # **Required.**
    # The Amazon EKS or Amazon Web Services cluster from which the scraper
    # will collect metrics.
    member source : AWS::Amp::Source::Type, "source", converter: AWS::Amp::Source, required: true

    # **Required.**
    # The destination where the scraper sends the collected metrics. Valid
    # destinations are Amazon Managed Service for Prometheus workspaces and
    # CloudWatch datasets.
    member destination : AWS::Amp::Destination::Type, "destination", converter: AWS::Amp::Destination, required: true

    # Use this structure to enable cross-account access, so that you can use
    # a target account to access Prometheus metrics from source accounts.
    member role_configuration : AWS::Amp::RoleConfiguration, "roleConfiguration"

    # (Optional) A unique, case-sensitive identifier that you can provide to
    # ensure the idempotency of the request.
    member client_token : ::String, "clientToken"

    # (Optional) The list of tag keys and values to associate with the
    # scraper.
    member tags : ::Hash(::String, ::String), "tags"

    # The exporter configurations for the scraper. You can configure at most
    # one exporter, for either an Amazon OpenSearch Service domain or an
    # Amazon MSK cluster. If you don't specify a value, the scraper is
    # created without an exporter configuration.
    member exporters : ::Array(AWS::Amp::ExporterConfiguration::Type), "exporters", converter: AWS::Amp::ExporterConfiguration::JSONArrayConverter

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the output of a `CreateScraper` operation.
  class CreateScraperResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the new scraper.
    member scraper_id : ::String, "scraperId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the new scraper.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A structure that displays the current status of the scraper.
    member status : AWS::Amp::ScraperStatus, "status", required: true

    # The list of tag keys and values that are associated with the scraper.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Represents the input of a `CreateWorkspace` operation.
  class CreateWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An alias that you assign to this workspace to help you identify it. It
    # does not need to be unique.
    #
    # Blank spaces at the beginning or end of the alias that you specify
    # will be trimmed from the value used.
    member alias_ : ::String, "alias"

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken"

    # The list of tag keys and values to associate with the workspace.
    member tags : ::Hash(::String, ::String), "tags"

    # (optional) The ARN for a customer managed KMS key to use for
    # encrypting data within your workspace. For more information about
    # using your own key in your workspace, see [Encryption at
    # rest](https://docs.aws.amazon.com/prometheus/latest/userguide/encryption-at-rest-Amazon-Service-Prometheus.html)
    # in the *Amazon Managed Service for Prometheus User Guide*.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the output of a `CreateWorkspace` operation.
  class CreateWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the new workspace.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # The ARN for the new workspace.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The current status of the new workspace. Immediately after you create
    # the workspace, the status is usually `CREATING`.
    member status : AWS::Amp::WorkspaceStatus, "status", required: true

    # The list of tag keys and values that are associated with the
    # workspace.
    member tags : ::Hash(::String, ::String), "tags"

    # (optional) If the workspace was created with a customer managed KMS
    # key, the ARN for the key used.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # Represents the input of a `DeleteAlertManagerDefinition` operation.
  class DeleteAlertManagerDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to delete the alert manager definition from.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAnomalyDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the workspace containing the anomaly detector to
    # delete.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The identifier of the anomaly detector to delete.
    member anomaly_detector_id : ::String, "anomalyDetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "anomalyDetectorId"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the input of a `DeleteLoggingConfiguration` operation.
  class DeleteLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace containing the logging configuration to
    # delete.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteQueryLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace from which to delete the query logging
    # configuration.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # (Optional) A unique, case-sensitive identifier that you can provide to
    # ensure the idempotency of the request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace from which to delete the resource-based
    # policy.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # request is safe to retry (idempotent).
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    # The revision ID of the policy to delete. Use this parameter to ensure
    # that you are deleting the correct version of the policy.
    member revision_id : ::String, "revisionId", ignore_serialize: true, http: {location: :query, wire: "revisionId"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the input of a `DeleteRuleGroupsNamespace` operation.
  class DeleteRuleGroupsNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace containing the rule groups namespace and
    # definition to delete.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The name of the rule groups namespace to delete.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteScraperLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the scraper whose logging configuration will be deleted.
    member scraper_id : ::String, "scraperId", ignore_serialize: true, required: true, http: {location: :label, wire: "scraperId"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # request is processed exactly once.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the input of a `DeleteScraper` operation.
  class DeleteScraperRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the scraper to delete.
    member scraper_id : ::String, "scraperId", ignore_serialize: true, required: true, http: {location: :label, wire: "scraperId"}

    # (Optional) A unique, case-sensitive identifier that you can provide to
    # ensure the idempotency of the request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the output of a `DeleteScraper` operation.
  class DeleteScraperResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the scraper to delete.
    member scraper_id : ::String, "scraperId", required: true

    # **Required.**
    # The current status of the scraper.
    member status : AWS::Amp::ScraperStatus, "status", required: true

    define_shape_methods
  end

  # Represents the input of a `DeleteWorkspace` operation.
  class DeleteWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to delete.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the input of a `DescribeAlertManagerDefinition` operation.
  class DescribeAlertManagerDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to retrieve the alert manager definition from.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  # Represents the output of a `DescribeAlertManagerDefinition` operation.
  class DescribeAlertManagerDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The alert manager definition.
    member alert_manager_definition : AWS::Amp::AlertManagerDefinitionDescription, "alertManagerDefinition", required: true

    define_shape_methods
  end

  class DescribeAnomalyDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the workspace containing the anomaly detector.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The identifier of the anomaly detector to describe.
    member anomaly_detector_id : ::String, "anomalyDetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "anomalyDetectorId"}

    define_shape_methods
  end

  class DescribeAnomalyDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed information about the anomaly detector.
    member anomaly_detector : AWS::Amp::AnomalyDetectorDescription, "anomalyDetector", required: true

    define_shape_methods
  end

  # Represents the input of a `DescribeLoggingConfiguration` operation.
  class DescribeLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to describe the logging configuration for.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  # Represents the output of a `DescribeLoggingConfiguration` operation.
  class DescribeLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that displays the information about the logging
    # configuration.
    member logging_configuration : AWS::Amp::LoggingConfigurationMetadata, "loggingConfiguration", required: true

    define_shape_methods
  end

  class DescribeQueryLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace for which to retrieve the query logging
    # configuration.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class DescribeQueryLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed information about the query logging configuration for the
    # specified workspace.
    member query_logging_configuration : AWS::Amp::QueryLoggingConfigurationMetadata, "queryLoggingConfiguration", required: true

    define_shape_methods
  end

  class DescribeResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to describe the resource-based policy for.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class DescribeResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON policy document for the resource-based policy attached to the
    # workspace.
    member policy_document : ::String, "policyDocument", required: true

    # **Required.**
    # The current status of the resource-based policy.
    member policy_status : (AWS::Amp::WorkspacePolicyStatusCode | ::String), "policyStatus", converter: AWS::Amp::Converters::WorkspacePolicyStatusCode, required: true

    # **Required.**
    # The revision ID of the current resource-based policy.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  # Represents the input of a `DescribeRuleGroupsNamespace` operation.
  class DescribeRuleGroupsNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace containing the rule groups namespace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The name of the rule groups namespace that you want information for.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # Represents the output of a `DescribeRuleGroupsNamespace` operation.
  class DescribeRuleGroupsNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The information about the rule groups namespace.
    member rule_groups_namespace : AWS::Amp::RuleGroupsNamespaceDescription, "ruleGroupsNamespace", required: true

    define_shape_methods
  end

  class DescribeScraperLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the scraper whose logging configuration will be described.
    member scraper_id : ::String, "scraperId", ignore_serialize: true, required: true, http: {location: :label, wire: "scraperId"}

    define_shape_methods
  end

  class DescribeScraperLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the scraper logging configuration.
    member status : AWS::Amp::ScraperLoggingConfigurationStatus, "status", required: true

    # **Required.**
    # The ID of the scraper.
    member scraper_id : ::String, "scraperId", required: true

    # **Required.**
    # The destination where scraper logs are sent.
    member logging_destination : AWS::Amp::ScraperLoggingDestination::Type, "loggingDestination", converter: AWS::Amp::ScraperLoggingDestination, required: true

    # **Required.**
    # The list of scraper components configured for logging.
    member scraper_components : ::Array(AWS::Amp::ScraperComponent), "scraperComponents", required: true

    # **Required.**
    # The date and time when the logging configuration was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Represents the input of a `DescribeScraper` operation.
  class DescribeScraperRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the scraper to describe.
    member scraper_id : ::String, "scraperId", ignore_serialize: true, required: true, http: {location: :label, wire: "scraperId"}

    define_shape_methods
  end

  # Represents the output of a `DescribeScraper` operation.
  class DescribeScraperResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the scraper.
    member scraper : AWS::Amp::ScraperDescription, "scraper", required: true

    define_shape_methods
  end

  class DescribeWorkspaceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that you want to retrieve information for. To
    # find the IDs of your workspaces, use the
    # [ListWorkspaces](https://docs.aws.amazon.com/prometheus/latest/APIReference/API_ListWorkspaces.htm)
    # operation.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class DescribeWorkspaceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This structure contains the information about the workspace
    # configuration.
    member workspace_configuration : AWS::Amp::WorkspaceConfigurationDescription, "workspaceConfiguration", required: true

    define_shape_methods
  end

  # Represents the input of a `DescribeWorkspace` operation.
  class DescribeWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to describe.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  # Represents the output of a `DescribeWorkspace` operation.
  class DescribeWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that contains details about the workspace.
    member workspace : AWS::Amp::WorkspaceDescription, "workspace", required: true

    define_shape_methods
  end

  # Where to send the metrics from a scraper.
  module Destination
    module Readers
      define_variant_readers(
        {as_amp_configuration, Variants::AmpConfiguration, AWS::Amp::AmpConfiguration},
        {as_cloud_watch_configuration, Variants::CloudWatchConfiguration, AWS::Amp::CloudWatchConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon Managed Service for Prometheus workspace to send metrics
      # to.
      class AmpConfiguration
        getter value : AWS::Amp::AmpConfiguration

        def initialize(@value : AWS::Amp::AmpConfiguration)
        end

        include Readers
        override_variant_reader(as_amp_configuration, AWS::Amp::AmpConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Amp::AmpConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The CloudWatch dataset to send metrics to.
      class CloudWatchConfiguration
        getter value : AWS::Amp::CloudWatchConfiguration

        def initialize(@value : AWS::Amp::CloudWatchConfiguration)
        end

        include Readers
        override_variant_reader(as_cloud_watch_configuration, AWS::Amp::CloudWatchConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Amp::CloudWatchConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AmpConfiguration | Variants::CloudWatchConfiguration | Unknown

    define_variant_factories(
      {amp_configuration, AmpConfiguration, AWS::Amp::AmpConfiguration},
      {cloud_watch_configuration, CloudWatchConfiguration, AWS::Amp::CloudWatchConfiguration},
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
                 when "ampConfiguration"        then Variants::AmpConfiguration.new(pull)
                 when "cloudWatchConfiguration" then Variants::CloudWatchConfiguration.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Destination",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Destination",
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
              in Variants::AmpConfiguration        then "ampConfiguration"
              in Variants::CloudWatchConfiguration then "cloudWatchConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Amp::Destination::Unknown"))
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
        pull.read_array { arr << ::AWS::Amp::Destination.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Amp::Destination.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Amp::Destination.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Amp::Destination.to_json(__v, json) } }
        end
      end
    end
  end

  # The `EksConfiguration` structure describes the connection to the Amazon
  # EKS cluster from which a scraper collects metrics.
  class EksConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the Amazon EKS cluster.
    member cluster_arn : ::String, "clusterArn", required: true

    # **Required.**
    # A list of subnet IDs for the Amazon EKS cluster VPC configuration.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # A list of the security group IDs for the Amazon EKS cluster VPC
    # configuration.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    define_shape_methods
  end

  # Contains the configuration for an exporter managed by the scraper.
  module ExporterConfiguration
    module Readers
      define_variant_readers(
        {as_open_search_configuration, Variants::OpenSearchConfiguration, AWS::Amp::OpenSearchExporterConfiguration},
        {as_kafka_configuration, Variants::KafkaConfiguration, AWS::Amp::KafkaExporterConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration that the scraper uses to export metrics to an Amazon
      # OpenSearch Service domain.
      class OpenSearchConfiguration
        getter value : AWS::Amp::OpenSearchExporterConfiguration

        def initialize(@value : AWS::Amp::OpenSearchExporterConfiguration)
        end

        include Readers
        override_variant_reader(as_open_search_configuration, AWS::Amp::OpenSearchExporterConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Amp::OpenSearchExporterConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration that the scraper uses to collect metrics from an
      # Amazon MSK cluster through a managed Kafka exporter.
      class KafkaConfiguration
        getter value : AWS::Amp::KafkaExporterConfiguration

        def initialize(@value : AWS::Amp::KafkaExporterConfiguration)
        end

        include Readers
        override_variant_reader(as_kafka_configuration, AWS::Amp::KafkaExporterConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Amp::KafkaExporterConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OpenSearchConfiguration | Variants::KafkaConfiguration | Unknown

    define_variant_factories(
      {open_search_configuration, OpenSearchConfiguration, AWS::Amp::OpenSearchExporterConfiguration},
      {kafka_configuration, KafkaConfiguration, AWS::Amp::KafkaExporterConfiguration},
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
                 when "openSearchConfiguration" then Variants::OpenSearchConfiguration.new(pull)
                 when "kafkaConfiguration"      then Variants::KafkaConfiguration.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ExporterConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ExporterConfiguration",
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
              in Variants::OpenSearchConfiguration then "openSearchConfiguration"
              in Variants::KafkaConfiguration      then "kafkaConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Amp::ExporterConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Amp::ExporterConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Amp::ExporterConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Amp::ExporterConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Amp::ExporterConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents the input of a `GetDefaultScraperConfiguration` operation.
  class GetDefaultScraperConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Represents the output of a `GetDefaultScraperConfiguration` operation.
  class GetDefaultScraperConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration file. Base 64 encoded. For more information, see
    # [Scraper
    # configuration](https://docs.aws.amazon.com/prometheus/latest/userguide/AMP-collector-how-to.html#AMP-collector-configuration)in
    # the *Amazon Managed Service for Prometheus User Guide*.
    member configuration : ::Bytes, "configuration", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # Configuration for threshold settings that determine when values near
  # expected values should be ignored during anomaly detection.
  module IgnoreNearExpected
    module Readers
      define_variant_readers(
        {as_amount, Variants::Amount, ::Float64},
        {as_ratio, Variants::Ratio, ::Float64},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The absolute amount by which values can differ from expected values
      # before being considered anomalous.
      class Amount
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_amount, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # The ratio by which values can differ from expected values before being
      # considered anomalous.
      class Ratio
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_ratio, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Amount | Variants::Ratio | Unknown

    define_variant_factories(
      {amount, Amount, ::Float64},
      {ratio, Ratio, ::Float64},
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
                 when "amount" then Variants::Amount.new(pull)
                 when "ratio"  then Variants::Ratio.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IgnoreNearExpected",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IgnoreNearExpected",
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
              in Variants::Amount then "amount"
              in Variants::Ratio  then "ratio"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Amp::IgnoreNearExpected::Unknown"))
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
        pull.read_array { arr << ::AWS::Amp::IgnoreNearExpected.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Amp::IgnoreNearExpected.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Amp::IgnoreNearExpected.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Amp::IgnoreNearExpected.to_json(__v, json) } }
        end
      end
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    # Advice to clients on when the call can be safely retried.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An unexpected error occurred during the processing of the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  # The configuration for collecting broker, topic, and consumer-group
  # metrics from an Amazon MSK cluster through a managed Kafka exporter. The
  # cluster must be active, have IAM authentication enabled, and be in the
  # same account and Region as the scraper. Provisioned clusters with
  # Standard brokers are supported. MSK Serverless clusters are not
  # supported.
  #
  # Use a VPC source that can connect to the cluster's IAM bootstrap
  # brokers. The exporter authenticates with the scraper's service-linked
  # role. Metrics can be sent to an Amazon Managed Service for Prometheus
  # workspace or a CloudWatch dataset.
  #
  # You must have an Amazon MSK cluster policy that grants the scraper's
  # service-linked role access to the cluster. Without this policy, the
  # scraper collects no Kafka metrics. For the required actions and example
  # policies, see [Grant the scraper access to the
  # cluster](https://docs.aws.amazon.com/prometheus/latest/userguide/prom-msk-kafka-exporter.html#prom-msk-kafka-exporter-access)
  # in the *Amazon Managed Service for Prometheus User Guide*.
  class KafkaExporterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon MSK cluster.
    member cluster_arn : ::String, "clusterArn", required: true

    # An anchored RE2 regular expression that selects the Kafka topics to
    # monitor. The expression must start with `^` and end with `$`. If
    # omitted, the default is `^.*$`, which selects all topics.
    member topic_filter : ::String, "topicFilter"

    # An anchored RE2 regular expression that selects the Kafka consumer
    # groups to monitor. The expression must start with `^` and end with
    # `$`. If omitted, the default is `^.*$`, which selects all consumer
    # groups.
    member consumer_group_filter : ::String, "consumerGroupFilter"

    define_shape_methods
  end

  # This structure defines one label set used to enforce active time series
  # limits for the workspace, and defines the limit for that label set.
  #
  # A label set is a unique combination of label-value pairs. Use them to
  # control time series limits and to monitor usage by specific label
  # groups. Example label sets might be `team:finance` or `env:prod`
  class LimitsPerLabelSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This structure contains the information about the limits that apply to
    # time series that match this label set.
    member limits : AWS::Amp::LimitsPerLabelSetEntry, "limits", required: true

    # **Required.**
    # This defines one label set that will have an enforced active time
    # series limit.
    #
    # Label values accept ASCII characters and must contain at least one
    # character that isn't whitespace. ASCII control characters are not
    # accepted. If the label name is metric name label `__name__`, then the
    # *metric* part of the name must conform to the following pattern:
    # `[a-zA-Z_:][a-zA-Z0-9_:]*`
    member label_set : ::Hash(::String, ::String), "labelSet", required: true

    define_shape_methods
  end

  # This structure contains the information about the limits that apply to
  # time series that match one label set.
  class LimitsPerLabelSetEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of active series that can be ingested that match
    # this label set.
    #
    # Setting this to 0 causes no label set limit to be enforced, but it
    # does cause Amazon Managed Service for Prometheus to vend label set
    # metrics to CloudWatch
    member max_series : ::Int64, "maxSeries"

    define_shape_methods
  end

  class ListAnomalyDetectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the workspace containing the anomaly detectors to
    # list.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # Filters the results to anomaly detectors with the specified alias.
    member alias_ : ::String, "alias", ignore_serialize: true, http: {location: :query, wire: "alias"}

    # The maximum number of results to return in a single call. Valid range
    # is 1 to 1000.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token to continue retrieving results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAnomalyDetectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of anomaly detectors in the workspace.
    member anomaly_detectors : ::Array(AWS::Amp::AnomalyDetectorSummary), "anomalyDetectors", required: true

    # The pagination token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListRuleGroupsNamespaces` operation.
  class ListRuleGroupsNamespacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace containing the rule groups namespaces.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # Use this parameter to filter the rule groups namespaces that are
    # returned. Only the namespaces with names that begin with the value
    # that you specify are returned.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # The token for the next set of items to return. You receive this token
    # from a previous call, and use it to get the next page of results. The
    # other parameters must be the same as the initial call.
    #
    # For example, if your initial request has `maxResults` of 10, and there
    # are 12 rule groups namespaces to return, then your initial request
    # will return 10 and a `nextToken`. Using the next token in a subsequent
    # call will return the remaining 2 namespaces.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. The default is 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Represents the output of a `ListRuleGroupsNamespaces` operation.
  class ListRuleGroupsNamespacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The returned list of rule groups namespaces.
    member rule_groups_namespaces : ::Array(AWS::Amp::RuleGroupsNamespaceSummary), "ruleGroupsNamespaces", required: true

    # A token indicating that there are more results to retrieve. You can
    # use this token as part of your next `ListRuleGroupsNamespaces` request
    # to retrieve those results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListScrapers` operation.
  class ListScrapersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # (Optional) A list of key-value pairs to filter the list of scrapers
    # returned. Keys include `status`, `sourceArn`, `destinationArn`, and
    # `alias`.
    #
    # Filters on the same key are `OR`'d together, and filters on different
    # keys are `AND`'d together. For example,
    # `status=ACTIVE&status=CREATING&alias=Test`, will return all scrapers
    # that have the alias Test, and are either in status ACTIVE or CREATING.
    #
    # To find all active scrapers that are sending metrics to a specific
    # Amazon Managed Service for Prometheus workspace, you would use the ARN
    # of the workspace in a query:
    #
    # `status=ACTIVE&destinationArn=arn:aws:aps:us-east-1:123456789012:workspace/ws-example1-1234-abcd-56ef-123456789012`
    #
    # If this is included, it filters the results to only the scrapers that
    # match the filter.
    member filters : ::Hash(::String, ::Array(::String)), "filters", ignore_serialize: true, http: {location: :query_params, list_values: true}

    # (Optional) The token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional) The maximum number of scrapers to return in one
    # `ListScrapers` operation. The range is 1-1000.
    #
    # If you omit this parameter, the default of 100 is used.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Represents the output of a `ListScrapers` operation.
  class ListScrapersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `ScraperSummary` structures giving information about
    # scrapers in the account that match the filters provided.
    member scrapers : ::Array(AWS::Amp::ScraperSummary), "scrapers", required: true

    # A token indicating that there are more results to retrieve. You can
    # use this token as part of your next `ListScrapers` operation to
    # retrieve those results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to list tages for. Must be a workspace,
    # scraper, or rule groups namespace resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tag keys and values associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Represents the input of a `ListWorkspaces` operation.
  class ListWorkspacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of items to return. You receive this token
    # from a previous call, and use it to get the next page of results. The
    # other parameters must be the same as the initial call.
    #
    # For example, if your initial request has `maxResults` of 10, and there
    # are 12 workspaces to return, then your initial request will return 10
    # and a `nextToken`. Using the next token in a subsequent call will
    # return the remaining 2 workspaces.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # If this is included, it filters the results to only the workspaces
    # with names that start with the value that you specify here.
    #
    # Amazon Managed Service for Prometheus will automatically strip any
    # blank spaces from the beginning and end of the alias that you specify.
    member alias_ : ::String, "alias", ignore_serialize: true, http: {location: :query, wire: "alias"}

    # The maximum number of workspaces to return per request. The default is
    # 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Represents the output of a `ListWorkspaces` operation.
  class ListWorkspacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `WorkspaceSummary` structures containing information about
    # the workspaces requested.
    member workspaces : ::Array(AWS::Amp::WorkspaceSummary), "workspaces", required: true

    # A token indicating that there are more results to retrieve. You can
    # use this token as part of your next `ListWorkspaces` request to
    # retrieve those results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains information about the current rules and alerting logging
  # configuration for the workspace.
  #
  # **Note:**
  #
  # These logging configurations are only for rules and alerting logs.
  class LoggingConfigurationMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the logging configuration.
    member status : AWS::Amp::LoggingConfigurationStatus, "status", required: true

    # **Required.**
    # The ID of the workspace the logging configuration is for.
    member workspace : ::String, "workspace", required: true

    # **Required.**
    # The ARN of the CloudWatch log group to which the vended log data will
    # be published.
    member log_group_arn : ::String, "logGroupArn", required: true

    # **Required.**
    # The date and time that the logging configuration was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the logging configuration was most recently
    # changed.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The status of the logging configuration.
  class LoggingConfigurationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the current rules and alerting logging
    # configuration.
    #
    # **Note:**
    #
    # These logging configurations are only for rules and alerting logs.
    member status_code : (AWS::Amp::LoggingConfigurationStatusCode | ::String), "statusCode", converter: AWS::Amp::Converters::LoggingConfigurationStatusCode, required: true

    # If failed, the reason for the failure.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # State of a logging configuration.
  ::AWS::Core.define_aws_enum(::AWS::Amp::LoggingConfigurationStatusCode, LoggingConfigurationStatusCode,
    {Creating, "CREATING", "Logging configuration is being created. Update/Deletion is disallowed\nuntil logging configuration is ACTIVE and workspace status is ACTIVE."},
    {Active, "ACTIVE", "Logging configuration has been created/updated. Update/Deletion is\ndisallowed until logging configuration is ACTIVE and workspace status is\nACTIVE."},
    {Updating, "UPDATING", "Logging configuration is being updated. Update/Deletion is disallowed\nuntil logging configuration is ACTIVE and workspace status is ACTIVE."},
    {Deleting, "DELETING", "Logging configuration is being deleting. Update/Deletion is disallowed\nuntil logging configuration is ACTIVE and workspace status is ACTIVE."},
    {CreationFailed, "CREATION_FAILED", "Logging configuration creation failed."},
    {UpdateFailed, "UPDATE_FAILED", "Logging configuration update failed."},
  )

  # Defines a destination and its associated filtering criteria for query
  # logging.
  class LoggingDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration details for logging to CloudWatch Logs.
    member cloud_watch_logs : AWS::Amp::CloudWatchLogDestination, "cloudWatchLogs", required: true

    # **Required.**
    # Filtering criteria that determine which queries are logged.
    member filters : AWS::Amp::LoggingFilter, "filters", required: true

    define_shape_methods
  end

  # Filtering criteria that determine which queries are logged.
  class LoggingFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Query Samples Processed (QSP) threshold above which queries will
    # be logged. Queries processing more samples than this threshold will be
    # captured in logs.
    member qsp_threshold : ::Int64, "qspThreshold", required: true

    define_shape_methods
  end

  # The configuration for exporting metrics to an Amazon OpenSearch Service
  # domain.
  class OpenSearchExporterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon OpenSearch Service
    # domain.
    member domain_arn : ::String, "domainArn", required: true

    define_shape_methods
  end

  # Represents the input of a `PutAlertManagerDefinition` operation.
  class PutAlertManagerDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to update the alert manager definition in.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The alert manager definition to use. A base64-encoded version of the
    # YAML alert manager definition file.
    #
    # For details about the alert manager definition, see
    # [AlertManagedDefinitionData](https://docs.aws.amazon.com/prometheus/latest/APIReference/yaml-AlertManagerDefinitionData.html).
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, required: true

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the output of a `PutAlertManagerDefinition` operation.
  class PutAlertManagerDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that returns the current status of the alert manager
    # definition.
    member status : AWS::Amp::AlertManagerDefinitionStatus, "status", required: true

    define_shape_methods
  end

  class PutAnomalyDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the workspace containing the anomaly detector to
    # update.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The identifier of the anomaly detector to update.
    member anomaly_detector_id : ::String, "anomalyDetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "anomalyDetectorId"}

    # The frequency, in seconds, at which the anomaly detector evaluates
    # metrics.
    member evaluation_interval_in_seconds : ::Int32, "evaluationIntervalInSeconds"

    # Specifies the action to take when data is missing during evaluation.
    member missing_data_action : AWS::Amp::AnomalyDetectorMissingDataAction::Type, "missingDataAction", converter: AWS::Amp::AnomalyDetectorMissingDataAction

    # **Required.**
    # The algorithm configuration for the anomaly detector.
    member configuration : AWS::Amp::AnomalyDetectorConfiguration::Type, "configuration", converter: AWS::Amp::AnomalyDetectorConfiguration, required: true

    # The Amazon Managed Service for Prometheus metric labels to associate
    # with the anomaly detector.
    member labels : ::Hash(::String, ::String), "labels"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutAnomalyDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated anomaly detector.
    member anomaly_detector_id : ::String, "anomalyDetectorId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated anomaly detector.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status information of the updated anomaly detector.
    member status : AWS::Amp::AnomalyDetectorStatus, "status", required: true

    # The tags applied to the updated anomaly detector.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to attach the resource-based policy to.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The JSON policy document to use as the resource-based policy. This
    # policy defines the permissions that other AWS accounts or services
    # have to access your workspace.
    member policy_document : ::String, "policyDocument", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # request is safe to retry (idempotent).
    member client_token : ::String, "clientToken"

    # The revision ID of the policy to update. Use this parameter to ensure
    # that you are updating the correct version of the policy. If you don't
    # specify a revision ID, the policy is updated regardless of its current
    # revision.
    #
    # For the first **PUT** request on a workspace that doesn't have an
    # existing resource policy, you can specify `NO_POLICY` as the revision
    # ID.
    member revision_id : ::String, "revisionId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the resource-based policy.
    member policy_status : (AWS::Amp::WorkspacePolicyStatusCode | ::String), "policyStatus", converter: AWS::Amp::Converters::WorkspacePolicyStatusCode, required: true

    # **Required.**
    # The revision ID of the newly created or updated resource-based policy.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  # Represents the input of a `PutRuleGroupsNamespace` operation.
  class PutRuleGroupsNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace where you are updating the rule groups
    # namespace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The name of the rule groups namespace that you are updating.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The new rules file to use in the namespace. A base64-encoded version
    # of the YAML rule groups file.
    #
    # For details about the rule groups namespace structure, see
    # [RuleGroupsNamespaceData](https://docs.aws.amazon.com/prometheus/latest/APIReference/yaml-RuleGroupsNamespaceData.html).
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, required: true

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the output of a `PutRuleGroupsNamespace` operation.
  class PutRuleGroupsNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule groups namespace that was updated.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the rule groups namespace.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A structure that includes the current status of the rule groups
    # namespace.
    member status : AWS::Amp::RuleGroupsNamespaceStatus, "status", required: true

    # The list of tag keys and values that are associated with the
    # namespace.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The metadata for a query logging configuration.
  class QueryLoggingConfigurationMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the query logging configuration.
    member status : AWS::Amp::QueryLoggingConfigurationStatus, "status", required: true

    # **Required.**
    # The ID of the workspace associated with this query logging
    # configuration.
    member workspace : ::String, "workspace", required: true

    # **Required.**
    # The configured destinations for the query logging configuration.
    member destinations : ::Array(AWS::Amp::LoggingDestination), "destinations", required: true

    # **Required.**
    # The date and time when the query logging configuration was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the query logging configuration was last
    # modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The status information for a query logging configuration.
  class QueryLoggingConfigurationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the query logging configuration.
    member status_code : (AWS::Amp::QueryLoggingConfigurationStatusCode | ::String), "statusCode", converter: AWS::Amp::Converters::QueryLoggingConfigurationStatusCode, required: true

    # If there is a failure, the reason for the failure.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amp::QueryLoggingConfigurationStatusCode, QueryLoggingConfigurationStatusCode,
    {Creating, "CREATING", "Query logging configuration is being created."},
    {Active, "ACTIVE", "Query logging configuration is active."},
    {Updating, "UPDATING", "Query logging configuration is being updated."},
    {Deleting, "DELETING", "Query logging configuration is being deleted."},
    {CreationFailed, "CREATION_FAILED", "Query logging configuration creation failed."},
    {UpdateFailed, "UPDATE_FAILED", "Query logging configuration update failed."},
  )

  # Configuration for the Random Cut Forest algorithm used for anomaly
  # detection in time-series data.
  class RandomCutForestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Prometheus query used to retrieve the time-series data for anomaly
    # detection.
    #
    # **Important:**
    #
    # Random Cut Forest queries must be wrapped by a supported PromQL
    # aggregation operator. For more information, see [Aggregation
    # operators](https://prometheus.io/docs/prometheus/latest/querying/operators/#aggregation-operators)
    # on the *Prometheus docs* website.
    #
    # **Supported PromQL aggregation operators**: `avg`, `count`, `group`,
    # `max`, `min`, `quantile`, `stddev`, `stdvar`, and `sum`.
    member query : ::String, "query", required: true

    # The number of consecutive data points used to create a shingle for the
    # Random Cut Forest algorithm. The default number is 8 consecutive data
    # points.
    member shingle_size : ::Int32, "shingleSize", default: 8

    # The number of data points sampled from the input stream for the Random
    # Cut Forest algorithm. The default number is 256 consecutive data
    # points.
    member sample_size : ::Int32, "sampleSize", default: 256

    # Configuration for ignoring values that are near expected values from
    # above during anomaly detection.
    member ignore_near_expected_from_above : AWS::Amp::IgnoreNearExpected::Type, "ignoreNearExpectedFromAbove", converter: AWS::Amp::IgnoreNearExpected

    # Configuration for ignoring values that are near expected values from
    # below during anomaly detection.
    member ignore_near_expected_from_below : AWS::Amp::IgnoreNearExpected::Type, "ignoreNearExpectedFromBelow", converter: AWS::Amp::IgnoreNearExpected

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    # **Required.**
    # Identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Type of the resource affected.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request references a resources that doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Use this structure to enable cross-account access, so that you can use a
  # target account to access Prometheus metrics from source accounts.
  class RoleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the role used in the source account
    # to enable cross-account scraping. For information about the contents
    # of this policy, see [Cross-account
    # setup](https://docs.aws.amazon.com/prometheus/latest/userguide/AMP-collector-how-to.html#cross-account-remote-write).
    member source_role_arn : ::String, "sourceRoleArn"

    # The Amazon Resource Name (ARN) of the role used in the target account
    # to enable cross-account scraping. For information about the contents
    # of this policy, see [Cross-account
    # setup](https://docs.aws.amazon.com/prometheus/latest/userguide/AMP-collector-how-to.html#cross-account-remote-write).
    member target_role_arn : ::String, "targetRoleArn"

    define_shape_methods
  end

  # The details about one rule groups namespace.
  class RuleGroupsNamespaceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the rule groups namespace. For example,
    # `arn:aws:aps::123456789012:rulegroupsnamespace/ws-example1-1234-abcd-5678-ef90abcd1234/rulesfile1`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the rule groups namespace.
    member name : ::String, "name", required: true

    # **Required.**
    # The current status of the rule groups namespace.
    member status : AWS::Amp::RuleGroupsNamespaceStatus, "status", required: true

    # **Required.**
    # The rule groups file used in the namespace.
    #
    # For details about the rule groups namespace structure, see
    # [RuleGroupsNamespaceData](https://docs.aws.amazon.com/prometheus/latest/APIReference/yaml-RuleGroupsNamespaceData.html).
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The date and time that the rule groups namespace was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the rule groups namespace was most recently
    # changed.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The list of tag keys and values that are associated with the rule
    # groups namespace.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The status information about a rule groups namespace.
  class RuleGroupsNamespaceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the namespace.
    member status_code : (AWS::Amp::RuleGroupsNamespaceStatusCode | ::String), "statusCode", converter: AWS::Amp::Converters::RuleGroupsNamespaceStatusCode, required: true

    # The reason for the failure, if any.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # State of a namespace.
  ::AWS::Core.define_aws_enum(::AWS::Amp::RuleGroupsNamespaceStatusCode, RuleGroupsNamespaceStatusCode,
    {Creating, "CREATING", "Namespace is being created. Update/Deletion is disallowed until namespace\nis ACTIVE and workspace status is ACTIVE."},
    {Active, "ACTIVE", "Namespace has been created/updated. Update/Deletion is disallowed until\nnamespace is ACTIVE and workspace status is ACTIVE."},
    {Updating, "UPDATING", "Namespace is being updated. Update/Deletion is disallowed until namespace\nis ACTIVE and workspace status is ACTIVE."},
    {Deleting, "DELETING", "Namespace is being deleting. Update/Deletion is disallowed until namespace\nis ACTIVE and workspace status is ACTIVE."},
    {CreationFailed, "CREATION_FAILED", "Namespace creation failed."},
    {UpdateFailed, "UPDATE_FAILED", "Namespace update failed."},
  )

  # The high-level information about a rule groups namespace. To retrieve
  # more information, use `DescribeRuleGroupsNamespace`.
  class RuleGroupsNamespaceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the rule groups namespace.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the rule groups namespace.
    member name : ::String, "name", required: true

    # **Required.**
    # A structure that displays the current status of the rule groups
    # namespace.
    member status : AWS::Amp::RuleGroupsNamespaceStatus, "status", required: true

    # **Required.**
    # The date and time that the rule groups namespace was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the rule groups namespace was most recently
    # changed.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The list of tag keys and values that are associated with the rule
    # groups namespace.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A scrape configuration for a scraper, base 64 encoded. For more
  # information, see [Scraper
  # configuration](https://docs.aws.amazon.com/prometheus/latest/userguide/AMP-collector-how-to.html#AMP-collector-configuration)
  # in the *Amazon Managed Service for Prometheus User Guide*.
  module ScrapeConfiguration
    module Readers
      define_variant_readers(
        {as_configuration_blob, Variants::ConfigurationBlob, ::Bytes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The base 64 encoded scrape configuration file.
      class ConfigurationBlob
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_configuration_blob, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::ConfigurationBlob | Unknown

    define_variant_factories(
      {configuration_blob, ConfigurationBlob, ::Bytes},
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
                 when "configurationBlob" then Variants::ConfigurationBlob.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ScrapeConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ScrapeConfiguration",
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
              in Variants::ConfigurationBlob then "configurationBlob"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Amp::ScrapeConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Amp::ScrapeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Amp::ScrapeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Amp::ScrapeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Amp::ScrapeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # A component of a Amazon Managed Service for Prometheus scraper that can
  # be configured for logging.
  class ScraperComponent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the scraper component.
    member type_ : (AWS::Amp::ScraperComponentType | ::String), "type", converter: AWS::Amp::Converters::ScraperComponentType, required: true

    # The configuration settings for the scraper component.
    member config : AWS::Amp::ComponentConfig, "config"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amp::ScraperComponentType, ScraperComponentType,
    {ServiceDiscovery, "SERVICE_DISCOVERY", "Scraper service discoverer component"},
    {Collector, "COLLECTOR", "Scraper collector component"},
    {Exporter, "EXPORTER", "Scraper exporter component"},
  )

  # The `ScraperDescription` structure contains the full details about one
  # scraper in your account.
  class ScraperDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the scraper. For example,
    # `s-example1-1234-abcd-5678-ef9012abcd34`.
    member scraper_id : ::String, "scraperId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scraper. For example,
    # `arn:aws:aps::123456798012:scraper/s-example1-1234-abcd-5678-ef9012abcd34`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that provides
    # permissions for the scraper to discover and collect metrics on your
    # behalf.
    #
    # For example,
    # `arn:aws:iam::123456789012:role/service-role/AmazonGrafanaServiceRole-12example`.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # A structure that contains the current status of the scraper.
    member status : AWS::Amp::ScraperStatus, "status", required: true

    # **Required.**
    # The date and time that the scraper was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the scraper was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The configuration in use by the scraper.
    member scrape_configuration : AWS::Amp::ScrapeConfiguration::Type, "scrapeConfiguration", converter: AWS::Amp::ScrapeConfiguration, required: true

    # **Required.**
    # The Amazon EKS cluster from which the scraper collects metrics.
    member source : AWS::Amp::Source::Type, "source", converter: AWS::Amp::Source, required: true

    # **Required.**
    # The destination where the scraper sends metrics. Valid destinations
    # are Amazon Managed Service for Prometheus workspaces and CloudWatch
    # datasets.
    member destination : AWS::Amp::Destination::Type, "destination", converter: AWS::Amp::Destination, required: true

    # (Optional) A name associated with the scraper.
    member alias_ : ::String, "alias"

    # (Optional) The list of tag keys and values associated with the
    # scraper.
    member tags : ::Hash(::String, ::String), "tags"

    # If there is a failure, the reason for the failure.
    member status_reason : ::String, "statusReason"

    # This structure displays information about the IAM roles used for
    # cross-account scraping configuration.
    member role_configuration : AWS::Amp::RoleConfiguration, "roleConfiguration"

    # The exporter configurations for the scraper, if configured. The list
    # contains at most one configuration, for either an Amazon OpenSearch
    # Service domain or an Amazon MSK cluster.
    member exporters : ::Array(AWS::Amp::ExporterConfiguration::Type), "exporters", converter: AWS::Amp::ExporterConfiguration::JSONArrayConverter

    define_shape_methods
  end

  # The status of a scraper logging configuration.
  class ScraperLoggingConfigurationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status code of the scraper logging configuration.
    member status_code : (AWS::Amp::ScraperLoggingConfigurationStatusCode | ::String), "statusCode", converter: AWS::Amp::Converters::ScraperLoggingConfigurationStatusCode, required: true

    # The reason for the current status of the scraper logging
    # configuration.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amp::ScraperLoggingConfigurationStatusCode, ScraperLoggingConfigurationStatusCode,
    {Creating, "CREATING", "Scraper logging configuration is being created."},
    {Active, "ACTIVE", "Scraper logging configuration is active."},
    {Updating, "UPDATING", "Scraper logging configuration is being updated."},
    {Deleting, "DELETING", "Scraper logging configuration is being deleted."},
    {CreationFailed, "CREATION_FAILED", "Scraper logging configuration creation failed."},
    {UpdateFailed, "UPDATE_FAILED", "Scraper logging configuration update failed."},
  )

  # The destination where scraper logs are sent.
  module ScraperLoggingDestination
    module Readers
      define_variant_readers(
        {as_cloud_watch_logs, Variants::CloudWatchLogs, AWS::Amp::CloudWatchLogDestination},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The CloudWatch Logs configuration for the scraper logging destination.
      class CloudWatchLogs
        getter value : AWS::Amp::CloudWatchLogDestination

        def initialize(@value : AWS::Amp::CloudWatchLogDestination)
        end

        include Readers
        override_variant_reader(as_cloud_watch_logs, AWS::Amp::CloudWatchLogDestination)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Amp::CloudWatchLogDestination.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CloudWatchLogs | Unknown

    define_variant_factories(
      {cloud_watch_logs, CloudWatchLogs, AWS::Amp::CloudWatchLogDestination},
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
                 when "cloudWatchLogs" then Variants::CloudWatchLogs.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ScraperLoggingDestination",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ScraperLoggingDestination",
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
              in Variants::CloudWatchLogs then "cloudWatchLogs"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Amp::ScraperLoggingDestination::Unknown"))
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
        pull.read_array { arr << ::AWS::Amp::ScraperLoggingDestination.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Amp::ScraperLoggingDestination.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Amp::ScraperLoggingDestination.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Amp::ScraperLoggingDestination.to_json(__v, json) } }
        end
      end
    end
  end

  # The `ScraperStatus` structure contains status information about the
  # scraper.
  class ScraperStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the scraper.
    member status_code : (AWS::Amp::ScraperStatusCode | ::String), "statusCode", converter: AWS::Amp::Converters::ScraperStatusCode, required: true

    define_shape_methods
  end

  # State of a scraper.
  ::AWS::Core.define_aws_enum(::AWS::Amp::ScraperStatusCode, ScraperStatusCode,
    {Creating, "CREATING", "Scraper is being created. Deletion is disallowed until status is ACTIVE."},
    {Updating, "UPDATING", "Scraper is being updated. Deletion is disallowed until status is ACTIVE."},
    {Active, "ACTIVE", "Scraper has been created and is usable."},
    {Deleting, "DELETING", "Scraper is being deleted. Deletions are allowed only when status is\nACTIVE."},
    {CreationFailed, "CREATION_FAILED", "Scraper creation failed."},
    {UpdateFailed, "UPDATE_FAILED", "Scraper update failed."},
    {DeletionFailed, "DELETION_FAILED", "Scraper deletion failed."},
  )

  # The `ScraperSummary` structure contains a summary of the details about
  # one scraper in your account.
  class ScraperSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the scraper.
    member scraper_id : ::String, "scraperId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scraper.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that provides
    # permissions for the scraper to discover and collect metrics on your
    # behalf.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # A structure that contains the current status of the scraper.
    member status : AWS::Amp::ScraperStatus, "status", required: true

    # **Required.**
    # The date and time that the scraper was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the scraper was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon EKS cluster from which the scraper collects metrics.
    member source : AWS::Amp::Source::Type, "source", converter: AWS::Amp::Source, required: true

    # **Required.**
    # The destination where the scraper sends metrics. Valid destinations
    # are Amazon Managed Service for Prometheus workspaces and CloudWatch
    # datasets.
    member destination : AWS::Amp::Destination::Type, "destination", converter: AWS::Amp::Destination, required: true

    # (Optional) A name associated with the scraper.
    member alias_ : ::String, "alias"

    # (Optional) The list of tag keys and values associated with the
    # scraper.
    member tags : ::Hash(::String, ::String), "tags"

    # If there is a failure, the reason for the failure.
    member status_reason : ::String, "statusReason"

    # This structure displays information about the IAM roles used for
    # cross-account scraping configuration.
    member role_configuration : AWS::Amp::RoleConfiguration, "roleConfiguration"

    # The exporter configurations for the scraper, if configured. The list
    # contains at most one configuration, for either an Amazon OpenSearch
    # Service domain or an Amazon MSK cluster.
    member exporters : ::Array(AWS::Amp::ExporterConfiguration::Type), "exporters", converter: AWS::Amp::ExporterConfiguration::JSONArrayConverter

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    # **Required.**
    # Identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Type of the resource affected.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # Service quotas code for the originating service.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # Service quotas code of the originating quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # Completing the request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The source of collected metrics for a scraper.
  module Source
    module Readers
      define_variant_readers(
        {as_eks_configuration, Variants::EksConfiguration, AWS::Amp::EksConfiguration},
        {as_vpc_configuration, Variants::VpcConfiguration, AWS::Amp::VpcConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon EKS cluster from which a scraper collects metrics.
      class EksConfiguration
        getter value : AWS::Amp::EksConfiguration

        def initialize(@value : AWS::Amp::EksConfiguration)
        end

        include Readers
        override_variant_reader(as_eks_configuration, AWS::Amp::EksConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Amp::EksConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon VPC configuration for the Prometheus collector when
      # connecting to Amazon MSK clusters. This configuration enables secure,
      # private network connectivity between the collector and your Amazon MSK
      # cluster within your Amazon VPC.
      class VpcConfiguration
        getter value : AWS::Amp::VpcConfiguration

        def initialize(@value : AWS::Amp::VpcConfiguration)
        end

        include Readers
        override_variant_reader(as_vpc_configuration, AWS::Amp::VpcConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Amp::VpcConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EksConfiguration | Variants::VpcConfiguration | Unknown

    define_variant_factories(
      {eks_configuration, EksConfiguration, AWS::Amp::EksConfiguration},
      {vpc_configuration, VpcConfiguration, AWS::Amp::VpcConfiguration},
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
                 when "eksConfiguration" then Variants::EksConfiguration.new(pull)
                 when "vpcConfiguration" then Variants::VpcConfiguration.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Source",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Source",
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
              in Variants::EksConfiguration then "eksConfiguration"
              in Variants::VpcConfiguration then "vpcConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Amp::Source::Unknown"))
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
        pull.read_array { arr << ::AWS::Amp::Source.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Amp::Source.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Amp::Source.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Amp::Source.to_json(__v, json) } }
        end
      end
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to apply tags to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tag keys and values to associate with the resource.
    #
    # Keys must not begin with `aws:`.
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
    # Description of the error.
    member message : ::String, "message"

    # Service quotas code for the originating service.
    member service_code : ::String, "serviceCode"

    # Service quotas code for the originating quota.
    member quota_code : ::String, "quotaCode"

    # Advice to clients on when the call can be safely retried.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource from which to remove a tag.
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

  # Represents the input of an `UpdateLoggingConfiguration` operation.
  class UpdateLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to update the logging configuration for.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ARN of the CloudWatch log group to which the vended log data will
    # be published.
    member log_group_arn : ::String, "logGroupArn", required: true

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the output of an `UpdateLoggingConfiguration` operation.
  class UpdateLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that contains the current status of the logging
    # configuration.
    member status : AWS::Amp::LoggingConfigurationStatus, "status", required: true

    define_shape_methods
  end

  class UpdateQueryLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace for which to update the query logging
    # configuration.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The destinations where query logs will be sent. Only CloudWatch Logs
    # destination is supported. The list must contain exactly one element.
    member destinations : ::Array(AWS::Amp::LoggingDestination), "destinations", required: true

    # (Optional) A unique, case-sensitive identifier that you can provide to
    # ensure the idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateQueryLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the query logging configuration.
    member status : AWS::Amp::QueryLoggingConfigurationStatus, "status", required: true

    define_shape_methods
  end

  class UpdateScraperLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the scraper whose logging configuration will be updated.
    member scraper_id : ::String, "scraperId", ignore_serialize: true, required: true, http: {location: :label, wire: "scraperId"}

    # **Required.**
    # The destination where scraper logs will be sent.
    member logging_destination : AWS::Amp::ScraperLoggingDestination::Type, "loggingDestination", converter: AWS::Amp::ScraperLoggingDestination, required: true

    # The list of scraper components to configure for logging.
    member scraper_components : ::Array(AWS::Amp::ScraperComponent), "scraperComponents"

    define_shape_methods
  end

  class UpdateScraperLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the updated scraper logging configuration.
    member status : AWS::Amp::ScraperLoggingConfigurationStatus, "status", required: true

    define_shape_methods
  end

  class UpdateScraperRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the scraper to update.
    member scraper_id : ::String, "scraperId", ignore_serialize: true, required: true, http: {location: :label, wire: "scraperId"}

    # The new alias of the scraper.
    member alias_ : ::String, "alias"

    # Contains the base-64 encoded YAML configuration for the scraper.
    #
    # **Note:**
    #
    # For more information about configuring a scraper, see [Using an Amazon
    # Web Services managed
    # collector](https://docs.aws.amazon.com/prometheus/latest/userguide/AMP-collector-how-to.html)
    # in the *Amazon Managed Service for Prometheus User Guide*.
    member scrape_configuration : AWS::Amp::ScrapeConfiguration::Type, "scrapeConfiguration", converter: AWS::Amp::ScrapeConfiguration

    # The new destination where the scraper sends metrics. Valid
    # destinations are Amazon Managed Service for Prometheus workspaces and
    # CloudWatch datasets.
    member destination : AWS::Amp::Destination::Type, "destination", converter: AWS::Amp::Destination

    # Use this structure to enable cross-account access, so that you can use
    # a target account to access Prometheus metrics from source accounts.
    member role_configuration : AWS::Amp::RoleConfiguration, "roleConfiguration"

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken"

    # The exporter configurations for the scraper. You can configure at most
    # one exporter, for either an Amazon OpenSearch Service domain or an
    # Amazon MSK cluster. If you don't specify a value, the existing
    # exporter configuration remains unchanged. Specify an empty list to
    # remove the exporter.
    member exporters : ::Array(AWS::Amp::ExporterConfiguration::Type), "exporters", converter: AWS::Amp::ExporterConfiguration::JSONArrayConverter

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateScraperResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the updated scraper.
    member scraper_id : ::String, "scraperId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated scraper.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A structure that displays the current status of the scraper.
    member status : AWS::Amp::ScraperStatus, "status", required: true

    # The list of tag keys and values that are associated with the scraper.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Represents the input of an `UpdateWorkspaceAlias` operation.
  class UpdateWorkspaceAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to update.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # The new alias for the workspace. It does not need to be unique.
    #
    # Amazon Managed Service for Prometheus will automatically strip any
    # blank spaces from the beginning and end of the alias that you specify.
    member alias_ : ::String, "alias"

    # A unique identifier that you can provide to ensure the idempotency of
    # the request. Case-sensitive.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateWorkspaceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that you want to update. To find the IDs of
    # your workspaces, use the
    # [ListWorkspaces](https://docs.aws.amazon.com/prometheus/latest/APIReference/API_ListWorkspaces.htm)
    # operation.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # You can include a token in your operation to make it an idempotent
    # opeartion.
    member client_token : ::String, "clientToken"

    # This is an array of structures, where each structure defines a label
    # set for the workspace, and defines the active time series limit for
    # each of those label sets. Each label name in a label set must be
    # unique.
    member limits_per_label_set : ::Array(AWS::Amp::LimitsPerLabelSet), "limitsPerLabelSet"

    # Specifies how many days that metrics will be retained in the
    # workspace.
    member retention_period_in_days : ::Int32, "retentionPeriodInDays"

    # Specifies the time window in seconds for accepting out of order
    # samples. Out of order samples older than this window are rejected.
    member out_of_order_time_window_in_seconds : ::Int32, "outOfOrderTimeWindowInSeconds"

    # Specifies the duration in seconds to offset rule evaluation queries
    # into the past. This allows ingested samples to be available before
    # rule evaluation.
    member rule_query_offset_in_seconds : ::Int32, "ruleQueryOffsetInSeconds"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateWorkspaceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the workspace configuration.
    member status : AWS::Amp::WorkspaceConfigurationStatus, "status", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    # **Required.**
    # Reason the request failed validation.
    member reason : (AWS::Amp::ValidationExceptionReason | ::String), "reason", converter: AWS::Amp::Converters::ValidationExceptionReason

    # The field that caused the error, if applicable.
    member field_list : ::Array(AWS::Amp::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Information about a field passed into a request that resulted in an
  # exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that caused an exception.
    member name : ::String, "name", required: true

    # **Required.**
    # A message describing why the field caused an exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Possible reasons a request failed validation.
  ::AWS::Core.define_aws_enum(::AWS::Amp::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )

  # The Amazon VPC configuration that specifies the network settings for a
  # Prometheus collector to securely connect to Amazon MSK clusters. This
  # configuration includes the security groups and subnets that control
  # network access and placement for the collector.
  class VpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The security group IDs that control network access for the Prometheus
    # collector. These security groups must allow the collector to
    # communicate with your Amazon MSK cluster on the required ports.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # The subnet IDs where the Prometheus collector will be deployed. The
    # subnets must be in the same Amazon VPC as your Amazon MSK cluster and
    # have network connectivity to the cluster.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    define_shape_methods
  end

  # This structure contains the description of the workspace configuration.
  class WorkspaceConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This structure displays the current status of the workspace
    # configuration, and might also contain a reason for that status.
    member status : AWS::Amp::WorkspaceConfigurationStatus, "status", required: true

    # This is an array of structures, where each structure displays one
    # label sets for the workspace and the limits for that label set.
    member limits_per_label_set : ::Array(AWS::Amp::LimitsPerLabelSet), "limitsPerLabelSet"

    # This field displays how many days that metrics are retained in the
    # workspace.
    member retention_period_in_days : ::Int32, "retentionPeriodInDays"

    # This field displays the out of order time window in seconds for
    # accepting out of order samples.
    member out_of_order_time_window_in_seconds : ::Int32, "outOfOrderTimeWindowInSeconds"

    # This field displays the duration in seconds that rule evaluation
    # queries are offset into the past.
    member rule_query_offset_in_seconds : ::Int32, "ruleQueryOffsetInSeconds"

    define_shape_methods
  end

  # This structure displays the current status of the workspace
  # configuration, and might also contain a reason for that status.
  class WorkspaceConfigurationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the workspace configuration.
    member status_code : (AWS::Amp::WorkspaceConfigurationStatusCode | ::String), "statusCode", converter: AWS::Amp::Converters::WorkspaceConfigurationStatusCode, required: true

    # The reason for the current status, if a reason is available.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amp::WorkspaceConfigurationStatusCode, WorkspaceConfigurationStatusCode,
    {Active, "ACTIVE", "Workspace configuration has been updated. Update is disallowed until\nworkspace configuration is ACTIVE and workspace status is ACTIVE."},
    {Updating, "UPDATING", "Workspace configuration is being updated. Update is disallowed until\nworkspace configuration is ACTIVE and workspace status is ACTIVE."},
    {UpdateFailed, "UPDATE_FAILED", "Workspace configuration update failed."},
  )

  # The full details about one Amazon Managed Service for Prometheus
  # workspace in your account.
  class WorkspaceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the workspace. For example,
    # `ws-example1-1234-abcd-5678-ef90abcd1234`.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # The ARN of the workspace. For example,
    # `arn:aws:aps::123456789012:workspace/ws-example1-1234-abcd-5678-ef90abcd1234`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The current status of the workspace.
    member status : AWS::Amp::WorkspaceStatus, "status", required: true

    # **Required.**
    # The date and time that the workspace was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The alias that is assigned to this workspace to help identify it. It
    # does not need to be unique.
    member alias_ : ::String, "alias"

    # The Prometheus endpoint available for this workspace. For example,
    # `https://aps-workspaces..amazonaws.com/workspaces/ws-example1-1234-abcd-5678-ef90abcd1234/api/v1/`.
    member prometheus_endpoint : ::String, "prometheusEndpoint"

    # The list of tag keys and values that are associated with the
    # workspace.
    member tags : ::Hash(::String, ::String), "tags"

    # (optional) If the workspace was created with a customer managed KMS
    # key, the ARN for the key used.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amp::WorkspacePolicyStatusCode, WorkspacePolicyStatusCode,
    {Creating, "CREATING", "Resource-based Policy is being created. Update/Deletion is disallowed\nuntil Resource-based Policy is ACTIVE and Workspace is ACTIVE."},
    {Active, "ACTIVE", "Resource-based Policy has been created/updated. Update/Deletion is\ndisallowed until Resource-based Policy is ACTIVE and Workspace is ACTIVE."},
    {Updating, "UPDATING", "Resource-based Policy is being updated. Update/Deletion is disallowed\nuntil Resource-based Policy is ACTIVE and Workspace is ACTIVE."},
    {Deleting, "DELETING", "Resource-based Policy is being deleting. Update/Deletion is disallowed\nuntil Resource-based Policy is ACTIVE and Workspace is ACTIVE."},
  )

  # The status of the workspace.
  class WorkspaceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the workspace.
    member status_code : (AWS::Amp::WorkspaceStatusCode | ::String), "statusCode", converter: AWS::Amp::Converters::WorkspaceStatusCode, required: true

    define_shape_methods
  end

  # State of a workspace.
  ::AWS::Core.define_aws_enum(::AWS::Amp::WorkspaceStatusCode, WorkspaceStatusCode,
    {Creating, "CREATING", "Workspace is being created. Deletion is disallowed until status is ACTIVE."},
    {Active, "ACTIVE", "Workspace has been created and is usable."},
    {Updating, "UPDATING", "Workspace is being updated. Updates are allowed only when status is\nACTIVE."},
    {Deleting, "DELETING", "Workspace is being deleted. Deletions are allowed only when status is\nACTIVE."},
    {CreationFailed, "CREATION_FAILED", "Workspace creation failed. Refer to WorkspaceStatus.failureReason for more\ndetails."},
  )

  # The information about one Amazon Managed Service for Prometheus
  # workspace in your account.
  class WorkspaceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the workspace.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # The ARN of the workspace.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The current status of the workspace.
    member status : AWS::Amp::WorkspaceStatus, "status", required: true

    # **Required.**
    # The date and time that the workspace was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The alias that is assigned to this workspace to help identify it. It
    # does not need to be unique.
    member alias_ : ::String, "alias"

    # The list of tag keys and values that are associated with the
    # workspace.
    member tags : ::Hash(::String, ::String), "tags"

    # (optional) If the workspace was created with a customer managed KMS
    # key, the ARN for the key used.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end
end
