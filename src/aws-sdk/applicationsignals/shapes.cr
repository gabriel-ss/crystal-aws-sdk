require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ApplicationSignals
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that defines a filter for narrowing down results based on
  # specific attribute values. This can be used to filter services by
  # platform, environment, or other service characteristics.
  class AttributeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute to filter by, such as `Platform`,
    # `Environment`, or `BusinessUnit`.
    member attribute_filter_name : ::String, "AttributeFilterName", required: true

    # **Required.**
    # An array of values to match for the specified attribute. Services that
    # have any of these values for the attribute will be included in the
    # results.
    member attribute_filter_values : ::Array(::String), "AttributeFilterValues", required: true

    define_shape_methods
  end

  # A structure that contains information about an audit finding, which
  # represents an automated analysis result about service behavior,
  # performance issues, or potential problems identified through heuristic
  # algorithms.
  class AuditFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key attributes that identify the service or entity this audit
    # finding relates to. This is a string-to-string map that includes
    # fields like Type, Name, and Environment.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes", required: true

    # An array of auditor results that contain the specific findings,
    # descriptions, and severity levels identified by different auditing
    # algorithms.
    member auditor_results : ::Array(AWS::ApplicationSignals::AuditorResult), "AuditorResults"

    # The name of the operation associated with this audit finding, if the
    # finding is specific to a particular service operation.
    member operation : ::String, "Operation"

    # A structure containing metric data queries and time range information
    # that provides context for the audit finding through relevant
    # performance metrics.
    member metric_graph : AWS::ApplicationSignals::MetricGraph, "MetricGraph"

    # A structure containing nodes and edges that represent the dependency
    # relationships relevant to this audit finding, helping to understand
    # the context and potential impact.
    member dependency_graph : AWS::ApplicationSignals::DependencyGraph, "DependencyGraph"

    # The type of audit finding.
    member type_ : ::String, "Type"

    define_shape_methods
  end

  # A structure that specifies the target entity for audit analysis, such as
  # a `service`, `SLO`, `service_operation`, or `canary`.
  class AuditTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of entity being audited, such as `service`, `SLO`,
    # `service_operation`, or `canary`.
    member type_ : ::String, "Type", required: true

    # **Required.**
    # The specific data identifying the audit target entity.
    member data : AWS::ApplicationSignals::AuditTargetEntity::Type, "Data", converter: AWS::ApplicationSignals::AuditTargetEntity, required: true

    define_shape_methods
  end

  # A union structure that contains the specific entity information for
  # different types of audit targets.
  module AuditTargetEntity
    module Readers
      define_variant_readers(
        {as_service, Variants::Service, AWS::ApplicationSignals::ServiceEntity},
        {as_slo, Variants::Slo, AWS::ApplicationSignals::ServiceLevelObjectiveEntity},
        {as_service_operation, Variants::ServiceOperation, AWS::ApplicationSignals::ServiceOperationEntity},
        {as_canary, Variants::Canary, AWS::ApplicationSignals::CanaryEntity},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Service entity information when the audit target is a service.
      class Service
        getter value : AWS::ApplicationSignals::ServiceEntity

        def initialize(@value : AWS::ApplicationSignals::ServiceEntity)
        end

        include Readers
        override_variant_reader(as_service, AWS::ApplicationSignals::ServiceEntity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationSignals::ServiceEntity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # SLO entity information when the audit target is a service level
      # objective.
      class Slo
        getter value : AWS::ApplicationSignals::ServiceLevelObjectiveEntity

        def initialize(@value : AWS::ApplicationSignals::ServiceLevelObjectiveEntity)
        end

        include Readers
        override_variant_reader(as_slo, AWS::ApplicationSignals::ServiceLevelObjectiveEntity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationSignals::ServiceLevelObjectiveEntity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Service operation entity information when the audit target is a
      # specific service operation.
      class ServiceOperation
        getter value : AWS::ApplicationSignals::ServiceOperationEntity

        def initialize(@value : AWS::ApplicationSignals::ServiceOperationEntity)
        end

        include Readers
        override_variant_reader(as_service_operation, AWS::ApplicationSignals::ServiceOperationEntity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationSignals::ServiceOperationEntity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Canary entity information when the audit target is a CloudWatch
      # Synthetics canary.
      class Canary
        getter value : AWS::ApplicationSignals::CanaryEntity

        def initialize(@value : AWS::ApplicationSignals::CanaryEntity)
        end

        include Readers
        override_variant_reader(as_canary, AWS::ApplicationSignals::CanaryEntity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationSignals::CanaryEntity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Service | Variants::Slo | Variants::ServiceOperation | Variants::Canary | Unknown

    define_variant_factories(
      {service, Service, AWS::ApplicationSignals::ServiceEntity},
      {slo, Slo, AWS::ApplicationSignals::ServiceLevelObjectiveEntity},
      {service_operation, ServiceOperation, AWS::ApplicationSignals::ServiceOperationEntity},
      {canary, Canary, AWS::ApplicationSignals::CanaryEntity},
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
                 when "Service"          then Variants::Service.new(pull)
                 when "Slo"              then Variants::Slo.new(pull)
                 when "ServiceOperation" then Variants::ServiceOperation.new(pull)
                 when "Canary"           then Variants::Canary.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AuditTargetEntity",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AuditTargetEntity",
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
              in Variants::Service          then "Service"
              in Variants::Slo              then "Slo"
              in Variants::ServiceOperation then "ServiceOperation"
              in Variants::Canary           then "Canary"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ApplicationSignals::AuditTargetEntity::Unknown"))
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
        pull.read_array { arr << ::AWS::ApplicationSignals::AuditTargetEntity.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ApplicationSignals::AuditTargetEntity.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ApplicationSignals::AuditTargetEntity.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ApplicationSignals::AuditTargetEntity.to_json(__v, json) } }
        end
      end
    end
  end

  # A structure that contains the result of an automated audit analysis,
  # including the auditor name, description of findings, additional data,
  # and severity level.
  class AuditorResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the auditor algorithm that generated this result.
    member auditor : ::String, "Auditor"

    # A detailed description of the audit finding, explaining what was
    # observed and potential implications.
    member description : ::String, "Description"

    # This is a string-to-string map. It contains additional data about the
    # result of an automated audit analysis.
    member data : ::Hash(::String, ::String), "Data"

    # The severity level of this audit finding, indicating the importance
    # and potential impact of the issue.
    member severity : (AWS::ApplicationSignals::Severity | ::String), "Severity", converter: AWS::ApplicationSignals::Converters::Severity

    define_shape_methods
  end

  # Parameters for targeted delete by ARN list.
  class BatchDeleteByResourceArns
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of resource ARNs to delete.
    member resource_arns : ::Array(::String), "ResourceArns", required: true

    # **Required.**
    # Instrumentation type: BREAKPOINT or PROBE.
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    define_shape_methods
  end

  # Union type for batch delete target selection. Exactly one of the two modes
  # must be specified.
  module BatchDeleteDeletionTarget
    module Readers
      define_variant_readers(
        {as_scope, Variants::Scope, AWS::ApplicationSignals::BatchDeleteScope},
        {as_resource_arns, Variants::ResourceArns, AWS::ApplicationSignals::BatchDeleteByResourceArns},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Delete all configurations matching the specified scope.
      class Scope
        getter value : AWS::ApplicationSignals::BatchDeleteScope

        def initialize(@value : AWS::ApplicationSignals::BatchDeleteScope)
        end

        include Readers
        override_variant_reader(as_scope, AWS::ApplicationSignals::BatchDeleteScope)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationSignals::BatchDeleteScope.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Delete specific configurations by ARN list.
      class ResourceArns
        getter value : AWS::ApplicationSignals::BatchDeleteByResourceArns

        def initialize(@value : AWS::ApplicationSignals::BatchDeleteByResourceArns)
        end

        include Readers
        override_variant_reader(as_resource_arns, AWS::ApplicationSignals::BatchDeleteByResourceArns)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationSignals::BatchDeleteByResourceArns.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Scope | Variants::ResourceArns | Unknown

    define_variant_factories(
      {scope, Scope, AWS::ApplicationSignals::BatchDeleteScope},
      {resource_arns, ResourceArns, AWS::ApplicationSignals::BatchDeleteByResourceArns},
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
                 when "Scope"        then Variants::Scope.new(pull)
                 when "ResourceArns" then Variants::ResourceArns.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BatchDeleteDeletionTarget",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BatchDeleteDeletionTarget",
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
              in Variants::Scope        then "Scope"
              in Variants::ResourceArns then "ResourceArns"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ApplicationSignals::BatchDeleteDeletionTarget::Unknown"))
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
        pull.read_array { arr << ::AWS::ApplicationSignals::BatchDeleteDeletionTarget.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ApplicationSignals::BatchDeleteDeletionTarget.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ApplicationSignals::BatchDeleteDeletionTarget.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ApplicationSignals::BatchDeleteDeletionTarget.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents an error that occurred when attempting to delete a
  # configuration.
  class BatchDeleteError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the configuration that failed to delete.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Error code indicating the type of failure.
    member code : (AWS::ApplicationSignals::BatchDeleteErrorCode | ::String), "Code", converter: AWS::ApplicationSignals::Converters::BatchDeleteErrorCode, required: true

    # **Required.**
    # Descriptive error message.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  # Error codes for batch delete item-level failures.
  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::BatchDeleteErrorCode, BatchDeleteErrorCode,
    {ResourceNotFound, "ResourceNotFoundException", "Configuration already deleted or expired."},
    {AccessDenied, "AccessDeniedException", "Insufficient permissions to delete the configuration."},
    {InternalServiceError, "InternalServiceException", "Internal service error for this item."},
  )

  class BatchDeleteInstrumentationConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The deletion target - either bulk by scope or targeted by ARN list.
    member deletion_target : AWS::ApplicationSignals::BatchDeleteDeletionTarget::Type, "DeletionTarget", converter: AWS::ApplicationSignals::BatchDeleteDeletionTarget, required: true

    define_shape_methods
  end

  class BatchDeleteInstrumentationConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Number of configurations successfully deleted. When deleting by scope,
    # this is the total count of deleted items. When deleting by ARN list,
    # this equals the length of SuccessfulDeletions.
    member deleted_count : ::Int32, "DeletedCount", required: true

    # **Required.**
    # List of successfully deleted configurations. Deleting by scope
    # populates SignalType and LocationHash per item. Deleting by ARN list
    # populates ResourceArn per item.
    member successful_deletions : ::Array(AWS::ApplicationSignals::BatchDeleteSuccessfulDeletion), "SuccessfulDeletions", required: true

    # **Required.**
    # List of configurations that failed to delete.
    member errors : ::Array(AWS::ApplicationSignals::BatchDeleteError), "Errors", required: true

    define_shape_methods
  end

  # Scope parameters for bulk delete by scope.
  class BatchDeleteScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Service name for the instrumentation configurations.
    member service : ::String, "Service", required: true

    # **Required.**
    # Environment identifier for the instrumentation configurations.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # Instrumentation type: BREAKPOINT or PROBE.
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    define_shape_methods
  end

  # Represents a successfully deleted instrumentation configuration.
  class BatchDeleteSuccessfulDeletion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the deleted configuration (populated only when deleting by ARN
    # list).
    member resource_arn : ::String, "ResourceArn"

    # Signal type of the deleted configuration (populated only when deleting
    # by scope).
    member signal_type : ::String, "SignalType"

    # Location hash of the deleted configuration (populated only when
    # deleting by scope).
    member location_hash : ::String, "LocationHash"

    define_shape_methods
  end

  class BatchGetServiceLevelObjectiveBudgetReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The date and time that you want the report to be for. It is expressed
    # as the number of milliseconds since Jan 1, 1970 00:00:00 UTC.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An array containing the IDs of the service level objectives that you
    # want to include in the report.
    member slo_ids : ::Array(::String), "SloIds", required: true

    define_shape_methods
  end

  class BatchGetServiceLevelObjectiveBudgetReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time that the report is for. It is expressed as the
    # number of milliseconds since Jan 1, 1970 00:00:00 UTC.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An array of structures, where each structure is one budget report.
    member reports : ::Array(AWS::ApplicationSignals::ServiceLevelObjectiveBudgetReport), "Reports", required: true

    # **Required.**
    # An array of structures, where each structure includes an error
    # indicating that one of the requests in the array was not valid.
    member errors : ::Array(AWS::ApplicationSignals::ServiceLevelObjectiveBudgetReportError), "Errors", required: true

    define_shape_methods
  end

  # An array of structures, where each structure includes an error
  # indicating that one of the requests in the array was not valid.
  class BatchUpdateExclusionWindowsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SLO ID in the error.
    member slo_id : ::String, "SloId", required: true

    # **Required.**
    # The error code.
    member error_code : ::String, "ErrorCode", required: true

    # **Required.**
    # The error message.
    member error_message : ::String, "ErrorMessage", required: true

    define_shape_methods
  end

  class BatchUpdateExclusionWindowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of SLO IDs to add or remove exclusion windows from.
    member slo_ids : ::Array(::String), "SloIds", required: true

    # A list of exclusion windows to add to the specified SLOs. You can add
    # up to 10 exclusion windows per SLO.
    member add_exclusion_windows : ::Array(AWS::ApplicationSignals::ExclusionWindow), "AddExclusionWindows"

    # A list of exclusion windows to remove from the specified SLOs. The
    # window configuration must match an existing exclusion window.
    member remove_exclusion_windows : ::Array(AWS::ApplicationSignals::ExclusionWindow), "RemoveExclusionWindows"

    define_shape_methods
  end

  class BatchUpdateExclusionWindowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of SLO IDs that were successfully processed.
    member slo_ids : ::Array(::String), "SloIds", required: true

    # **Required.**
    # A list of errors that occurred while processing the request.
    member errors : ::Array(AWS::ApplicationSignals::BatchUpdateExclusionWindowsError), "Errors", required: true

    define_shape_methods
  end

  # This object defines the length of the look-back window used to calculate
  # one burn rate metric for this SLO. The burn rate measures how fast the
  # service is consuming the error budget, relative to the attainment goal
  # of the SLO. A burn rate of exactly 1 indicates that the SLO goal will be
  # met exactly.
  #
  # For example, if you specify 60 as the number of minutes in the look-back
  # window, the burn rate is calculated as the following:
  #
  # *burn rate = error rate over the look-back window / (100% - attainment
  # goal percentage)*
  #
  # For more information about burn rates, see [Calculate burn
  # rates](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-ServiceLevelObjectives.html#CloudWatch-ServiceLevelObjectives-burn).
  class BurnRateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of minutes to use as the look-back window.
    member look_back_window_minutes : ::Int32, "LookBackWindowMinutes", required: true

    define_shape_methods
  end

  # If the interval for this service level objective is a calendar interval,
  # this structure contains the interval specifications.
  class CalendarInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The date and time when you want the first interval to start. Be sure
    # to choose a time that configures the intervals the way that you want.
    # For example, if you want weekly intervals starting on Mondays at 6
    # a.m., be sure to specify a start time that is a Monday at 6 a.m.
    #
    # When used in a raw HTTP Query API, it is formatted as be epoch time in
    # seconds. For example: `1698778057`
    #
    # As soon as one calendar interval ends, another automatically begins.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies the calendar interval unit.
    member duration_unit : (AWS::ApplicationSignals::DurationUnit | ::String), "DurationUnit", converter: AWS::ApplicationSignals::Converters::DurationUnit, required: true

    # **Required.**
    # Specifies the duration of each calendar interval. For example, if
    # `Duration` is `1` and `DurationUnit` is `MONTH`, each interval is one
    # month, aligned with the calendar.
    member duration : ::Int32, "Duration", required: true

    define_shape_methods
  end

  # A structure that contains identifying information for a CloudWatch
  # Synthetics canary entity used in audit targeting.
  class CanaryEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the CloudWatch Synthetics canary.
    member canary_name : ::String, "CanaryName", required: true

    define_shape_methods
  end

  # A union that defines what data to capture when the instrumentation point
  # is hit. Specify `CodeCapture` for code-level capture settings.
  module CaptureConfiguration
    module Readers
      define_variant_readers(
        {as_code_capture, Variants::CodeCapture, AWS::ApplicationSignals::CodeCaptureConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Capture settings for code-level instrumentation, including arguments,
      # return values, stack traces, local variables, and safety limits.
      class CodeCapture
        getter value : AWS::ApplicationSignals::CodeCaptureConfiguration

        def initialize(@value : AWS::ApplicationSignals::CodeCaptureConfiguration)
        end

        include Readers
        override_variant_reader(as_code_capture, AWS::ApplicationSignals::CodeCaptureConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationSignals::CodeCaptureConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CodeCapture | Unknown

    define_variant_factories(
      {code_capture, CodeCapture, AWS::ApplicationSignals::CodeCaptureConfiguration},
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
                 when "CodeCapture" then Variants::CodeCapture.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CaptureConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CaptureConfiguration",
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
              in Variants::CodeCapture then "CodeCapture"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ApplicationSignals::CaptureConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::ApplicationSignals::CaptureConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ApplicationSignals::CaptureConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ApplicationSignals::CaptureConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ApplicationSignals::CaptureConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Guardrails that prevent instrumentation from impacting application
  # performance by limiting how much data is captured.
  class CaptureLimitsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of times the instrumentation point can be hit
    # before it is automatically disabled. Defaults to 100.
    member max_hits : ::Int32, "MaxHits"

    # The maximum length of captured string values in characters. Strings
    # longer than this are truncated. Defaults to 128.
    member max_string_length : ::Int32, "MaxStringLength"

    # The maximum number of items to capture from any collection to prevent
    # large payloads. Defaults to 10.
    member max_collection_width : ::Int32, "MaxCollectionWidth"

    # The maximum nesting depth to traverse inside collections. Defaults to
    # 3.
    member max_collection_depth : ::Int32, "MaxCollectionDepth"

    # The maximum number of stack frames to capture in stack traces.
    # Defaults to 2.
    member max_stack_frames : ::Int32, "MaxStackFrames"

    # The maximum total size, in bytes, of a captured stack trace. Defaults
    # to 1000.
    member max_stack_trace_size : ::Int32, "MaxStackTraceSize"

    # The maximum depth for nested object traversal when capturing
    # structured data. Defaults to 3.
    member max_object_depth : ::Int32, "MaxObjectDepth"

    # The maximum number of fields to capture for any object. Defaults to
    # 10.
    member max_fields_per_object : ::Int32, "MaxFieldsPerObject"

    define_shape_methods
  end

  # A structure that contains information about a change event that occurred
  # for a service, such as a deployment or configuration change.
  class ChangeEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when this change event occurred. When used in a raw HTTP
    # Query API, it is formatted as epoch time in seconds.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Web Services account ID where this change event occurred.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # The Amazon Web Services region where this change event occurred.
    member region : ::String, "Region", required: true

    # **Required.**
    # The entity (service or resource) that was affected by this change
    # event, including its key attributes.
    #
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    # - `AwsAccountId` specifies the account where this object is in.
    #
    # Below is an example of a service.
    #
    # `{ "Type": "Service", "Name": "visits-service", "Environment":
    # "petclinic-test" }`
    #
    # Below is an example of a resource.
    #
    # `{ "Type": "AWS::Resource", "ResourceType": "AWS::DynamoDB::Table",
    # "Identifier": "Customers" }`
    member entity : ::Hash(::String, ::String), "Entity", required: true

    # **Required.**
    # The type of change event that occurred, such as `DEPLOYMENT`.
    member change_event_type : (AWS::ApplicationSignals::ChangeEventType | ::String), "ChangeEventType", converter: AWS::ApplicationSignals::Converters::ChangeEventType, required: true

    # **Required.**
    # A unique identifier for this change event. For CloudTrail-based
    # events, this is the CloudTrail event id. For other events, this will
    # be `Unknown`.
    member event_id : ::String, "EventId", required: true

    # The name of the user who initiated this change event, if available.
    member user_name : ::String, "UserName"

    # The name or description of this change event.
    member event_name : ::String, "EventName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::ChangeEventType, ChangeEventType,
    {Deployment, "DEPLOYMENT", ""},
    {Configuration, "CONFIGURATION", ""},
  )

  # Defines what data to capture for code-level instrumentation, including
  # arguments, return values, stack traces, local variables, and safety
  # limits.
  class CodeCaptureConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Safety limits that bound what is captured, including hit counts,
    # string length, collection depth, and stack trace size.
    member capture_limits : AWS::ApplicationSignals::CaptureLimitsConfig, "CaptureLimits", required: true

    # The function arguments to capture. Omit to capture defaults, use an
    # empty list to capture none, use `["*"]` to capture all arguments, or
    # specify argument names to capture selectively (up to 10 entries).
    member capture_arguments : ::Array(::String), "CaptureArguments"

    # Whether to capture the return value. Defaults to false.
    member capture_return : ::Bool, "CaptureReturn"

    # Whether to capture a stack trace when the instrumentation point is
    # hit. Defaults to true.
    member capture_stack_trace : ::Bool, "CaptureStackTrace"

    # The local variables to capture by name. Omit or pass an empty list to
    # capture none. You can specify up to 20 names.
    member capture_locals : ::Array(::String), "CaptureLocals"

    define_shape_methods
  end

  # Identifies a code location to instrument, including the programming
  # language, code unit, class, method, file path, and optional line number.
  class CodeLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The programming language for this instrumentation point, such as Java,
    # Python, or JavaScript.
    member language : (AWS::ApplicationSignals::ProgrammingLanguage | ::String), "Language", converter: AWS::ApplicationSignals::Converters::ProgrammingLanguage, required: true

    # **Required.**
    # The source file path relative to the project or source root, such as
    # `src/payment/PaymentProcessor.java` or
    # `src/payment/PaymentProcessor.py`.
    member file_path : ::String, "FilePath", required: true

    # The package, module, or namespace that contains the target code, for
    # example `com.amazon.payment` or `payment_service`.
    member code_unit : ::String, "CodeUnit"

    # The class or type name that contains the method. This is required for
    # Java and optional for Python module-level functions.
    member class_name : ::String, "ClassName"

    # The method or function name to instrument, such as
    # `validateCreditCard` or `__init__`.
    member method_name : ::String, "MethodName"

    # The line number to instrument. Provide this to disambiguate overloaded
    # methods and to target a specific line when needed.
    member line_number : ::Int32, "LineNumber"

    define_shape_methods
  end

  # Identifies a single operation to include in a composite SLI for a
  # service-level SLO. Used as an element of the `Components` list in
  # `CompositeSliConfig`.
  module CompositeSliComponent
    module Readers
      define_variant_readers(
        {as_operation_name, Variants::OperationName, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The name of the operation to include in the composite SLI.
      class OperationName
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_operation_name, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OperationName | Unknown

    define_variant_factories(
      {operation_name, OperationName, ::String},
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
                 when "OperationName" then Variants::OperationName.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CompositeSliComponent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CompositeSliComponent",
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
              in Variants::OperationName then "OperationName"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ApplicationSignals::CompositeSliComponent::Unknown"))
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
        pull.read_array { arr << ::AWS::ApplicationSignals::CompositeSliComponent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ApplicationSignals::CompositeSliComponent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ApplicationSignals::CompositeSliComponent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ApplicationSignals::CompositeSliComponent.to_json(__v, json) } }
        end
      end
    end
  end

  # This structure contains the configuration for a composite service level
  # indicator (SLI) that aggregates metrics across multiple operations of a
  # service for service-level SLOs.
  class CompositeSliConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies how operations are selected for this service-level SLO.
    # Operations can be selected explicitly by listing them, by specifying a
    # prefix to match operation names, or by providing a regular expression
    # pattern.
    member selection_config : AWS::ApplicationSignals::SelectionConfig, "SelectionConfig", required: true

    # The list of operations included in this composite SLI. You must
    # specify between 2 and 20 components. Each component is a
    # `CompositeSliComponent` that identifies a single operation by its
    # `OperationName`.
    member components : ::Array(AWS::ApplicationSignals::CompositeSliComponent::Type), "Components", converter: AWS::ApplicationSignals::CompositeSliComponent::JSONArrayConverter

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # This operation attempted to create a resource that already exists.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::ConnectionType, ConnectionType,
    {Indirect, "INDIRECT", ""},
    {Direct, "DIRECT", ""},
  )

  class CreateInstrumentationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Type of instrumentation: BREAKPOINT (temporary) or PROBE (permanent)
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    # **Required.**
    # The name of the service to instrument. This should match the
    # `service.name` resource attribute reported by the application.
    member service : ::String, "Service", required: true

    # **Required.**
    # The environment that the service is running in, such as
    # `eks:cluster-prod/namespace` or `ec2:production`.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # The telemetry signal type to emit for this instrumentation. The
    # supported value is `SNAPSHOT`.
    member signal_type : (AWS::ApplicationSignals::DynamicInstrumentationSignalType | ::String), "SignalType", converter: AWS::ApplicationSignals::Converters::DynamicInstrumentationSignalType, required: true

    # **Required.**
    # The location where instrumentation should be applied. Specify a
    # `CodeLocation` for code-level instrumentation.
    member location : AWS::ApplicationSignals::Location::Type, "Location", converter: AWS::ApplicationSignals::Location, required: true

    # An optional short description (up to 50 characters) that explains the
    # purpose of this instrumentation.
    member description : ::String, "Description"

    # For BREAKPOINT: optional, defaults to 24 hours, must be between 5 min
    # and 24 hours. For PROBE: not supported. PROBE configurations are
    # permanent and persist until explicitly deleted.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # Client-side filters that target specific instances. Each object in the
    # array is AND-matched on its keys, and multiple objects are OR-matched
    # to decide where to apply the instrumentation.
    member attribute_filters : ::Array(::Hash(::String, ::String)), "AttributeFilters"

    # **Required.**
    # Specifies what to capture when the instrumentation point is hit.
    # Specify `CodeCapture` for code-level capture settings.
    member capture_configuration : AWS::ApplicationSignals::CaptureConfiguration::Type, "CaptureConfiguration", converter: AWS::ApplicationSignals::CaptureConfiguration, required: true

    # An optional list of key-value pairs to associate with the
    # instrumentation configuration. Tags can help you organize and
    # categorize your resources.
    member tags : ::Array(AWS::ApplicationSignals::Tag), "Tags"

    define_shape_methods
  end

  class CreateInstrumentationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of instrumentation that was created, echoed from the request.
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    # **Required.**
    # The service name for the instrumentation configuration, echoed from
    # the request.
    member service : ::String, "Service", required: true

    # **Required.**
    # The environment for the instrumentation configuration, echoed from the
    # request.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # The telemetry signal type for the instrumentation configuration,
    # echoed from the request.
    member signal_type : (AWS::ApplicationSignals::DynamicInstrumentationSignalType | ::String), "SignalType", converter: AWS::ApplicationSignals::Converters::DynamicInstrumentationSignalType, required: true

    # **Required.**
    # The location where instrumentation is applied, echoed from the
    # request.
    member location : AWS::ApplicationSignals::Location::Type, "Location", converter: AWS::ApplicationSignals::Location, required: true

    # **Required.**
    # A stable hash computed from the location that uniquely identifies this
    # instrumentation point within the service, environment, and signal
    # type.
    member location_hash : ::String, "LocationHash", required: true

    # **Required.**
    # The capture settings that were stored for this instrumentation
    # configuration.
    member capture_configuration : AWS::ApplicationSignals::CaptureConfiguration::Type, "CaptureConfiguration", converter: AWS::ApplicationSignals::CaptureConfiguration, required: true

    # **Required.**
    # The server-generated creation timestamp for this instrumentation
    # configuration.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # ARN for the created instrumentation configuration
    member arn : ::String, "ARN", required: true

    # The optional description that was stored with the instrumentation
    # configuration.
    member description : ::String, "Description"

    # The timestamp after which this configuration is no longer served to
    # clients. Present only for `BREAKPOINT` configurations; `PROBE`
    # configurations do not expire.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The attribute filters returned with the configuration so SDKs can
    # perform client-side targeting.
    member attribute_filters : ::Array(::Hash(::String, ::String)), "AttributeFilters"

    define_shape_methods
  end

  class CreateServiceLevelObjectiveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for this SLO.
    member name : ::String, "Name", required: true

    # An optional description for this SLO.
    member description : ::String, "Description"

    # If this SLO is a period-based SLO, this structure defines the
    # information about what performance metric this SLO will monitor.
    #
    # You can't specify both `RequestBasedSliConfig` and `SliConfig` in the
    # same operation.
    member sli_config : AWS::ApplicationSignals::ServiceLevelIndicatorConfig, "SliConfig"

    # If this SLO is a request-based SLO, this structure defines the
    # information about what performance metric this SLO will monitor.
    #
    # You can't specify both `RequestBasedSliConfig` and `SliConfig` in the
    # same operation.
    member request_based_sli_config : AWS::ApplicationSignals::RequestBasedServiceLevelIndicatorConfig, "RequestBasedSliConfig"

    # This structure contains the attributes that determine the goal of the
    # SLO.
    member goal : AWS::ApplicationSignals::Goal, "Goal"

    # A list of key-value pairs to associate with the SLO. You can associate
    # as many as 50 tags with an SLO. To be able to associate tags with the
    # SLO when you create the SLO, you must have the
    # `cloudwatch:TagResource` permission.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    member tags : ::Array(AWS::ApplicationSignals::Tag), "Tags"

    # Use this array to create *burn rates* for this SLO. Each burn rate is
    # a metric that indicates how fast the service is consuming the error
    # budget, relative to the attainment goal of the SLO.
    member burn_rate_configurations : ::Array(AWS::ApplicationSignals::BurnRateConfiguration), "BurnRateConfigurations"

    # Set this to `true` to create a recommended SLO out of the box. When
    # set to `true`, you don't need to specify the `MetricThreshold` or
    # `ComparisonOperator` in the `SliConfig` or `RequestBasedSliConfig`.
    # The default value is `false`.
    #
    # This is supported for SLOs on a service, service operation, or a
    # dependency.
    member create_recommended_slo : ::Bool, "CreateRecommendedSlo"

    # Indicates whether DevOps Agent will automatically investigate this SLO
    # when it is breached
    member auto_investigation_enabled : ::Bool, "AutoInvestigationEnabled"

    define_shape_methods
  end

  class CreateServiceLevelObjectiveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that contains information about the SLO that you just
    # created.
    member slo : AWS::ApplicationSignals::ServiceLevelObjective, "Slo", required: true

    define_shape_methods
  end

  class DeleteGroupingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteInstrumentationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Type of instrumentation configuration (BREAKPOINT or PROBE). Required
    # to identify the configuration to delete.
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    # **Required.**
    # Service name for the instrumentation configuration.
    member service : ::String, "Service", required: true

    # **Required.**
    # Environment name for the instrumentation configuration.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # Signal type for the instrumentation configuration.
    member signal_type : (AWS::ApplicationSignals::DynamicInstrumentationSignalType | ::String), "SignalType", converter: AWS::ApplicationSignals::Converters::DynamicInstrumentationSignalType, required: true

    # **Required.**
    # Location identifier - either full code location or a pre-computed
    # hash.
    member location_identifier : AWS::ApplicationSignals::LocationIdentifier::Type, "LocationIdentifier", converter: AWS::ApplicationSignals::LocationIdentifier, required: true

    define_shape_methods
  end

  class DeleteInstrumentationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The result of the delete request. The value is `DELETED` when the
    # configuration has been removed.
    member deletion_status : (AWS::ApplicationSignals::DynamicInstrumentationDeletionStatus | ::String), "DeletionStatus", converter: AWS::ApplicationSignals::Converters::DynamicInstrumentationDeletionStatus, required: true

    define_shape_methods
  end

  class DeleteServiceLevelObjectiveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN or name of the service level objective to delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteServiceLevelObjectiveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Identifies the dependency using the `DependencyKeyAttributes` and
  # `DependencyOperationName`.
  #
  # When creating a service dependency SLO, you must specify the
  # `KeyAttributes` of the service, and the `DependencyConfig` for the
  # dependency. You can specify the `OperationName` of the service, from
  # which it calls the dependency. Alternatively, you can exclude
  # `OperationName` and the SLO will monitor all of the service's operations
  # that call the dependency.
  class DependencyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member dependency_key_attributes : ::Hash(::String, ::String), "DependencyKeyAttributes", required: true

    # **Required.**
    # The name of the called operation in the dependency.
    member dependency_operation_name : ::String, "DependencyOperationName", required: true

    define_shape_methods
  end

  # A structure that represents the dependency relationships relevant to an
  # audit finding, containing nodes and edges that show how services and
  # resources are connected.
  class DependencyGraph
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of nodes representing the services, resources, or other
    # entities in the dependency graph.
    member nodes : ::Array(AWS::ApplicationSignals::Node), "Nodes"

    # An array of edges representing the connections and relationships
    # between the nodes in the dependency graph.
    member edges : ::Array(AWS::ApplicationSignals::Edge), "Edges"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::DetailLevel, DetailLevel,
    {Brief, "BRIEF", ""},
    {Detailed, "DETAILED", ""},
  )

  # A dimension is a name/value pair that is part of the identity of a
  # metric. Because dimensions are part of the unique identifier for a
  # metric, whenever you add a unique name/value pair to one of your
  # metrics, you are creating a new variation of that metric. For example,
  # many Amazon EC2 metrics publish `InstanceId` as a dimension name, and
  # the actual instance ID as the value for that dimension.
  #
  # You can assign up to 30 dimensions to a metric.
  class Dimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dimension. Dimension names must contain only ASCII
    # characters, must include at least one non-whitespace character, and
    # cannot start with a colon (`:`). ASCII control characters are not
    # supported as part of dimension names.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value of the dimension. Dimension values must contain only ASCII
    # characters and must include at least one non-whitespace character.
    # ASCII control characters are not supported as part of dimension
    # values.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::DurationUnit, DurationUnit,
    {Minute, "MINUTE", ""},
    {Hour, "HOUR", ""},
    {Day, "DAY", ""},
    {Month, "MONTH", ""},
  )

  # The status of a delete request for an instrumentation configuration. The
  # value is `DELETED` after a successful deletion.
  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::DynamicInstrumentationDeletionStatus, DynamicInstrumentationDeletionStatus,
    {Deleted, "DELETED", ""},
  )

  # The telemetry signal type for instrumentation.
  #
  # - `SNAPSHOT` - Captures a snapshot of the instrumentation point.
  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::DynamicInstrumentationSignalType, DynamicInstrumentationSignalType,
    {Snapshot, "SNAPSHOT", ""},
  )

  # A structure that represents a connection between two nodes in a
  # dependency graph, showing the relationship and characteristics of the
  # connection.
  class Edge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the source node in this edge connection.
    member source_node_id : ::String, "SourceNodeId"

    # The identifier of the destination node in this edge connection.
    member destination_node_id : ::String, "DestinationNodeId"

    # The duration or latency associated with this connection, if
    # applicable.
    member duration : ::Float64, "Duration", converter: AWS::JSON::Float64Converter

    # The type of connection between the nodes, indicating the nature of the
    # relationship.
    member connection_type : (AWS::ApplicationSignals::ConnectionType | ::String), "ConnectionType", converter: AWS::ApplicationSignals::Converters::ConnectionType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::EvaluationType, EvaluationType,
    {PeriodBased, "PeriodBased", ""},
    {RequestBased, "RequestBased", ""},
  )

  # The core SLO time window exclusion object that includes Window,
  # StartTime, RecurrenceRule, and Reason.
  class ExclusionWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SLO time window exclusion .
    member window : AWS::ApplicationSignals::Window, "Window", required: true

    # The start of the SLO time window exclusion. Defaults to current time
    # if not specified.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The recurrence rule for the SLO time window exclusion. Supports both
    # cron and rate expressions.
    member recurrence_rule : AWS::ApplicationSignals::RecurrenceRule, "RecurrenceRule"

    # A description explaining why this time period should be excluded from
    # SLO calculations.
    member reason : ::String, "Reason"

    define_shape_methods
  end

  class GetInstrumentationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Type of instrumentation configuration (BREAKPOINT or PROBE). Required
    # to identify the configuration to retrieve.
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    # **Required.**
    # Service name for the instrumentation configuration.
    member service : ::String, "Service", required: true

    # **Required.**
    # Environment name for the instrumentation configuration.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # Signal type for the instrumentation configuration.
    member signal_type : (AWS::ApplicationSignals::DynamicInstrumentationSignalType | ::String), "SignalType", converter: AWS::ApplicationSignals::Converters::DynamicInstrumentationSignalType, required: true

    # **Required.**
    # Location identifier - either full code location or a pre-computed
    # hash.
    member location_identifier : AWS::ApplicationSignals::LocationIdentifier::Type, "LocationIdentifier", converter: AWS::ApplicationSignals::LocationIdentifier, required: true

    define_shape_methods
  end

  class GetInstrumentationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The complete instrumentation configuration, including its location
    # hash, capture settings, filters, expiration, and creation time.
    member configuration : AWS::ApplicationSignals::InstrumentationConfiguration, "Configuration", required: true

    define_shape_methods
  end

  class GetInstrumentationConfigurationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Type of instrumentation configuration (BREAKPOINT or PROBE). Required
    # to identify the configuration to retrieve.
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    # **Required.**
    # Service name for the instrumentation configuration.
    member service : ::String, "Service", required: true

    # **Required.**
    # Environment name for the instrumentation configuration.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # Signal type for the instrumentation configuration.
    member signal_type : (AWS::ApplicationSignals::DynamicInstrumentationSignalType | ::String), "SignalType", converter: AWS::ApplicationSignals::Converters::DynamicInstrumentationSignalType, required: true

    # **Required.**
    # Location identifier - either full code location or a pre-computed
    # hash.
    member location_identifier : AWS::ApplicationSignals::LocationIdentifier::Type, "LocationIdentifier", converter: AWS::ApplicationSignals::LocationIdentifier, required: true

    # The single status to query for. If omitted, only `ACTIVE` status
    # events are returned.
    member status : (AWS::ApplicationSignals::InstrumentationConfigurationStatus | ::String), "Status", converter: AWS::ApplicationSignals::Converters::InstrumentationConfigurationStatus

    # The start of the time range to retrieve status events for. `StartTime`
    # and `EndTime` must both be provided together or both be omitted. When
    # both are omitted, the time range defaults to the last hour.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time range to retrieve status events for. `StartTime`
    # and `EndTime` must both be provided together or both be omitted. When
    # both are omitted, the time range defaults to the last hour.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of status events to return in one call. The default
    # is 60.
    member max_results : ::Int32, "MaxResults"

    # Use the token returned by a previous call to retrieve the next page of
    # status events.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetInstrumentationConfigurationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name echoed from the request.
    member service : ::String, "Service", required: true

    # **Required.**
    # The environment echoed from the request.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # The telemetry signal type echoed from the request.
    member signal_type : (AWS::ApplicationSignals::DynamicInstrumentationSignalType | ::String), "SignalType", converter: AWS::ApplicationSignals::Converters::DynamicInstrumentationSignalType, required: true

    # **Required.**
    # The code location echoed from the request.
    member location : AWS::ApplicationSignals::Location::Type, "Location", converter: AWS::ApplicationSignals::Location, required: true

    # **Required.**
    # The status that was queried. If not specified in the request, this is
    # `ACTIVE`.
    member status : (AWS::ApplicationSignals::InstrumentationConfigurationStatus | ::String), "Status", converter: AWS::ApplicationSignals::Converters::InstrumentationConfigurationStatus, required: true

    # **Required.**
    # The list of status events within the requested time window, sorted
    # with the most recent first. Error events include an error cause.
    member events : ::Array(AWS::ApplicationSignals::InstrumentationStatusEvent), "Events", required: true

    # Pagination token to continue retrieving status events.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time period to retrieve information about. When used
    # in a raw HTTP Query API, it is formatted as be epoch time in seconds.
    # For example: `1698778057`
    #
    # Your requested start time will be rounded to the nearest hour.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "StartTime"}

    # **Required.**
    # The end of the time period to retrieve information about. When used in
    # a raw HTTP Query API, it is formatted as be epoch time in seconds. For
    # example: `1698778057`
    #
    # Your requested start time will be rounded to the nearest hour.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "EndTime"}

    # **Required.**
    # Use this field to specify which service you want to retrieve
    # information for. You must specify at least the `Type`, `Name`, and
    # `Environment` attributes.
    #
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes", required: true

    define_shape_methods
  end

  class GetServiceLevelObjectiveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN or name of the SLO that you want to retrieve information
    # about. You can find the ARNs of SLOs by using the
    # [ListServiceLevelObjectives](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_ListServiceLevelObjectives.html)
    # operation.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetServiceLevelObjectiveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure containing the information about the SLO.
    member slo : AWS::ApplicationSignals::ServiceLevelObjective, "Slo", required: true

    define_shape_methods
  end

  class GetServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure containing information about the service.
    member service : AWS::ApplicationSignals::Service, "Service", required: true

    # **Required.**
    # The start time of the data included in the response. In a raw HTTP
    # Query API, it is formatted as be epoch time in seconds. For example:
    # `1698778057`.
    #
    # This displays the time that Application Signals used for the request.
    # It might not match your request exactly, because it was rounded to the
    # nearest hour.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time of the data included in the response. In a raw HTTP Query
    # API, it is formatted as be epoch time in seconds. For example:
    # `1698778057`.
    #
    # This displays the time that Application Signals used for the request.
    # It might not match your request exactly, because it was rounded to the
    # nearest hour.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An array of string-to-string maps that each contain information about
    # one log group associated with this service. Each string-to-string map
    # includes the following fields:
    #
    # - `"Type": "AWS::Resource"`
    # - `"ResourceType": "AWS::Logs::LogGroup"`
    # - `"Identifier": "name-of-log-group"`
    member log_group_references : ::Array(::Hash(::String, ::String)), "LogGroupReferences"

    define_shape_methods
  end

  # This structure contains the attributes that determine the goal of an
  # SLO. This includes the time period for evaluation and the attainment
  # threshold.
  class Goal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The time period used to evaluate the SLO. It can be either a calendar
    # interval or rolling interval.
    #
    # If you omit this parameter, a rolling interval of 7 days is used.
    member interval : AWS::ApplicationSignals::Interval::Type, "Interval", converter: AWS::ApplicationSignals::Interval

    # The threshold that determines if the goal is being met.
    #
    # If this is a period-based SLO, the attainment goal is the percentage
    # of good periods that meet the threshold requirements to the total
    # periods within the interval. For example, an attainment goal of 99.9%
    # means that within your interval, you are targeting 99.9% of the
    # periods to be in healthy state.
    #
    # If this is a request-based SLO, the attainment goal is the percentage
    # of requests that must be successful to meet the attainment goal.
    #
    # If you omit this parameter, 99 is used to represent 99% as the
    # attainment goal.
    member attainment_goal : ::Float64, "AttainmentGoal", converter: AWS::JSON::Float64Converter

    # The percentage of remaining budget over total budget that you want to
    # get warnings for. If you omit this parameter, the default of 50.0 is
    # used.
    member warning_threshold : ::Float64, "WarningThreshold", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # A structure that defines how services should be grouped based on
  # specific attributes. This includes the friendly name for the grouping,
  # the source keys to derive values from, and an optional default value.
  class GroupingAttributeDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The friendly name for this grouping attribute, such as `BusinessUnit`
    # or `Environment`. This name is used to identify the grouping in the
    # console and APIs.
    member grouping_name : ::String, "GroupingName", required: true

    # An array of source keys used to derive the grouping attribute value
    # from telemetry data, Amazon Web Services tags, or other sources. For
    # example, ["business_unit", "team"] would look for values in those
    # fields.
    member grouping_source_keys : ::Array(::String), "GroupingSourceKeys"

    # The default value to use for this grouping attribute when no value can
    # be derived from the source keys. This ensures all services have a
    # grouping value even if the source data is missing.
    member default_grouping_value : ::String, "DefaultGroupingValue"

    define_shape_methods
  end

  # A structure that contains the complete grouping configuration for an
  # account, including all defined grouping attributes and metadata about
  # when it was last updated.
  class GroupingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of grouping attribute definitions that specify how services
    # should be grouped based on various attributes and source keys.
    member grouping_attribute_definitions : ::Array(AWS::ApplicationSignals::GroupingAttributeDefinition), "GroupingAttributeDefinitions", required: true

    # **Required.**
    # The timestamp when this grouping configuration was last updated. When
    # used in a raw HTTP Query API, it is formatted as epoch time in
    # seconds.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The full instrumentation configuration, including the instrumentation
  # type, service, environment, signal type, location details, stable
  # location hash, capture settings, filters, expiration, creation time, and
  # ARN.
  class InstrumentationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of instrumentation for this configuration.
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    # **Required.**
    # The service that this instrumentation configuration targets.
    member service : ::String, "Service", required: true

    # **Required.**
    # The environment where the service is running.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # The telemetry signal type for this instrumentation configuration.
    member signal_type : (AWS::ApplicationSignals::DynamicInstrumentationSignalType | ::String), "SignalType", converter: AWS::ApplicationSignals::Converters::DynamicInstrumentationSignalType, required: true

    # **Required.**
    # The location where this instrumentation is applied.
    member location : AWS::ApplicationSignals::Location::Type, "Location", converter: AWS::ApplicationSignals::Location, required: true

    # **Required.**
    # The stable hash derived from the location that uniquely identifies
    # this instrumentation point within the service and environment.
    member location_hash : ::String, "LocationHash", required: true

    # **Required.**
    # The capture settings for this instrumentation configuration.
    member capture_configuration : AWS::ApplicationSignals::CaptureConfiguration::Type, "CaptureConfiguration", converter: AWS::ApplicationSignals::CaptureConfiguration, required: true

    # **Required.**
    # The timestamp when this instrumentation configuration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # ARN for the instrumentation configuration
    member arn : ::String, "ARN", required: true

    # An optional short description of the instrumentation configuration.
    member description : ::String, "Description"

    # The timestamp when this configuration expires.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # Client-side filters that determine which instances apply this
    # instrumentation.
    member attribute_filters : ::Array(::Hash(::String, ::String)), "AttributeFilters"

    define_shape_methods
  end

  # The status of an instrumentation configuration on a host.
  #
  # - `READY` - The configuration has been applied but has not been hit yet.
  # - `ERROR` - Applying the configuration failed; see the error cause.
  # - `ACTIVE` - The configuration has been hit and is capturing data.
  # - `DISABLED` - The configuration was disabled, for example because a
  #   limit was reached.
  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::InstrumentationConfigurationStatus, InstrumentationConfigurationStatus,
    {Ready, "READY", ""},
    {Error, "ERROR", ""},
    {Active, "ACTIVE", ""},
    {Disabled, "DISABLED", ""},
  )

  # The status of a single instrumentation configuration reported by an SDK
  # instance.
  class InstrumentationConfigurationStatusReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of instrumentation configuration being reported.
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    # **Required.**
    # The telemetry signal type for this instrumentation configuration.
    member signal_type : (AWS::ApplicationSignals::DynamicInstrumentationSignalType | ::String), "SignalType", converter: AWS::ApplicationSignals::Converters::DynamicInstrumentationSignalType, required: true

    # **Required.**
    # The stable hash of the instrumentation location that identifies the
    # configuration being reported.
    member location_hash : ::String, "LocationHash", required: true

    # **Required.**
    # The status of the instrumentation configuration: `READY`, `ERROR`,
    # `ACTIVE`, or `DISABLED`.
    member status : (AWS::ApplicationSignals::InstrumentationConfigurationStatus | ::String), "Status", converter: AWS::ApplicationSignals::Converters::InstrumentationConfigurationStatus, required: true

    # **Required.**
    # The timestamp when the status event occurred.
    member time : ::Time, "Time", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The error cause when the status is `ERROR`, such as the file or method
    # not being found.
    member error_cause : (AWS::ApplicationSignals::InstrumentationErrorCause | ::String), "ErrorCause", converter: AWS::ApplicationSignals::Converters::InstrumentationErrorCause

    define_shape_methods
  end

  # An instrumentation configuration that omits service and environment
  # because they are provided at a higher level, such as in a list response.
  class InstrumentationConfigurationWithoutServiceEnv
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of instrumentation for this configuration.
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    # **Required.**
    # The telemetry signal type for this instrumentation configuration.
    member signal_type : (AWS::ApplicationSignals::DynamicInstrumentationSignalType | ::String), "SignalType", converter: AWS::ApplicationSignals::Converters::DynamicInstrumentationSignalType, required: true

    # **Required.**
    # The location where this instrumentation is applied.
    member location : AWS::ApplicationSignals::Location::Type, "Location", converter: AWS::ApplicationSignals::Location, required: true

    # **Required.**
    # The stable hash derived from the location that identifies this
    # instrumentation point.
    member location_hash : ::String, "LocationHash", required: true

    # **Required.**
    # The capture settings for this instrumentation configuration.
    member capture_configuration : AWS::ApplicationSignals::CaptureConfiguration::Type, "CaptureConfiguration", converter: AWS::ApplicationSignals::CaptureConfiguration, required: true

    # **Required.**
    # The timestamp when this instrumentation configuration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # ARN for the instrumentation configuration
    member arn : ::String, "ARN", required: true

    # An optional short description of the instrumentation configuration.
    member description : ::String, "Description"

    # The timestamp when this configuration expires.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # Client-side filters that determine which instances apply this
    # instrumentation.
    member attribute_filters : ::Array(::Hash(::String, ::String)), "AttributeFilters"

    define_shape_methods
  end

  class InstrumentationConfigurationsPage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name associated with the returned configurations.
    member service : ::String, "Service", required: true

    # **Required.**
    # The environment associated with the returned configurations.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # Indicates whether there are configuration changes since the provided
    # `SyncedAt` timestamp.
    member changed : ::Bool, "Changed", required: true

    # **Required.**
    # The server timestamp to supply on the next sync call.
    member synced_at : ::Time, "SyncedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The suggested number of seconds to wait before the next sync request.
    # This is at least 60 seconds to prevent excessive polling.
    member sync_interval : ::Int32, "SyncInterval", required: true

    # The current set of active instrumentation configurations for the
    # service and environment. Items omit service and environment because
    # they are provided in the request.
    member latest_configurations : ::Array(AWS::ApplicationSignals::InstrumentationConfigurationWithoutServiceEnv), "LatestConfigurations"

    # Pagination token to continue listing configurations when more results
    # are available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The reason why applying an instrumentation configuration failed.
  #
  # - `FILE_NOT_FOUND` - The specified file or file location could not be
  #   located.
  # - `METHOD_NOT_FOUND` - The specified method or function does not exist.
  # - `LINE_NOT_EXECUTABLE` - The specified line does not contain executable
  #   code.
  # - `OVERLOADED_METHODS` - Multiple overloaded methods were found; provide
  #   a line number to disambiguate.
  # - `LANGUAGE_MISMATCH` - The language specified in the configuration does
  #   not match the service.
  # - `RUNTIME_ERROR` - A runtime error occurred while applying the
  #   instrumentation.
  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::InstrumentationErrorCause, InstrumentationErrorCause,
    {FileNotFound, "FILE_NOT_FOUND", ""},
    {MethodNotFound, "METHOD_NOT_FOUND", ""},
    {LineNotExecutable, "LINE_NOT_EXECUTABLE", ""},
    {OverloadedMethods, "OVERLOADED_METHODS", ""},
    {LanguageMismatch, "LANGUAGE_MISMATCH", ""},
    {RuntimeError, "RUNTIME_ERROR", ""},
  )

  # A status event for an instrumentation configuration returned by
  # `GetInstrumentationConfigurationStatus`. Events include the timestamp
  # and, for errors, an error cause.
  class InstrumentationStatusEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time when the status was reported, rounded to the nearest minute.
    member time : ::Time, "Time", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The error cause when the status is `ERROR`.
    member error_cause : (AWS::ApplicationSignals::InstrumentationErrorCause | ::String), "ErrorCause", converter: AWS::ApplicationSignals::Converters::InstrumentationErrorCause

    define_shape_methods
  end

  # Type of instrumentation configuration
  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::InstrumentationType, InstrumentationType,
    {Breakpoint, "BREAKPOINT", "Temporary instrumentation that expires automatically (default 24 hours)"},
    {Probe, "PROBE", "Permanent instrumentation that persists until explicitly deleted"},
  )

  # The time period used to evaluate the SLO. It can be either a calendar
  # interval or rolling interval.
  module Interval
    module Readers
      define_variant_readers(
        {as_rolling_interval, Variants::RollingInterval, AWS::ApplicationSignals::RollingInterval},
        {as_calendar_interval, Variants::CalendarInterval, AWS::ApplicationSignals::CalendarInterval},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # If the interval is a rolling interval, this structure contains the
      # interval specifications.
      class RollingInterval
        getter value : AWS::ApplicationSignals::RollingInterval

        def initialize(@value : AWS::ApplicationSignals::RollingInterval)
        end

        include Readers
        override_variant_reader(as_rolling_interval, AWS::ApplicationSignals::RollingInterval)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationSignals::RollingInterval.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # If the interval is a calendar interval, this structure contains the
      # interval specifications.
      class CalendarInterval
        getter value : AWS::ApplicationSignals::CalendarInterval

        def initialize(@value : AWS::ApplicationSignals::CalendarInterval)
        end

        include Readers
        override_variant_reader(as_calendar_interval, AWS::ApplicationSignals::CalendarInterval)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationSignals::CalendarInterval.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RollingInterval | Variants::CalendarInterval | Unknown

    define_variant_factories(
      {rolling_interval, RollingInterval, AWS::ApplicationSignals::RollingInterval},
      {calendar_interval, CalendarInterval, AWS::ApplicationSignals::CalendarInterval},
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
                 when "RollingInterval"  then Variants::RollingInterval.new(pull)
                 when "CalendarInterval" then Variants::CalendarInterval.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Interval",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Interval",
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
              in Variants::RollingInterval  then "RollingInterval"
              in Variants::CalendarInterval then "CalendarInterval"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ApplicationSignals::Interval::Unknown"))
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
        pull.read_array { arr << ::AWS::ApplicationSignals::Interval.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ApplicationSignals::Interval.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ApplicationSignals::Interval.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ApplicationSignals::Interval.to_json(__v, json) } }
        end
      end
    end
  end

  class ListAuditFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time period to retrieve audit findings for. When used
    # in a raw HTTP Query API, it is formatted as epoch time in seconds. For
    # example, `1698778057`
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "StartTime"}

    # **Required.**
    # The end of the time period to retrieve audit findings for. When used
    # in a raw HTTP Query API, it is formatted as epoch time in seconds. For
    # example, `1698778057`
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "EndTime"}

    # A list of auditor names to filter the findings by. Only findings
    # generated by the specified auditors will be returned.
    #
    # The following auditors are available for configuration:
    #
    # - `slo` - SloAuditor: Identifies SLO violations and detects breached
    #   thresholds during the Assessment phase.
    # - `operation_metric` - OperationMetricAuditor: Detects anomalies in
    #   service operation metrics from Application Signals RED metrics
    #   during the Assessment phase Anomaly detection is not supported for
    #   sparse metrics (those missing more than 80% of datapoints within the
    #   given time period).
    # - `service_quota` - ServiceQuotaAuditor: Monitors resource utilization
    #   against service quotas during the Assessment phase
    # - `trace` - TraceAuditor: Performs deep-dive analysis of distributed
    #   traces, correlating traces with breached SLOs or abnormal RED
    #   metrics during the Analysis phase
    # - `dependency_metric` - CriticalPathAuditor: Analyzes service
    #   dependency impacts and maps dependency relationships from
    #   Application Signals RED metrics during the Analysis phase
    # - `top_contributor` - TopContributorAuditor: Identifies
    #   infrastructure-level contributors to issues by analyzing EMF logs of
    #   Application Signals RED metrics during the Analysis phase
    # - `log` - LogAuditor: Extracts insights from application logs,
    #   categorizing error types and ranking severity by frequency during
    #   the Analysis phase
    # - `change_indicator` - ChangeIndicatorAuditor: Detects change events
    #   (deployments, configuration changes) that occurred within 10 minutes
    #   before and during a detected anomaly, and surfaces them as findings
    #   with deployment timestamps in the Analysis phase. When changes are
    #   detected, the `top_contributor` auditor skips its analysis to avoid
    #   redundancy.
    #
    # **Note:**
    #
    # `InitAuditor` and `Summarizer` auditors are not configurable as they
    # are automatically triggered during the audit process.
    member auditors : ::Array(::String), "Auditors"

    # **Required.**
    # A list of audit targets to filter the findings by. You can specify
    # services, SLOs, or service operations to limit the audit findings to
    # specific entities.
    member audit_targets : ::Array(AWS::ApplicationSignals::AuditTarget), "AuditTargets", required: true

    # The level of details of the audit findings. Supported values: `BRIEF`,
    # `DETAILED`.
    member detail_level : (AWS::ApplicationSignals::DetailLevel | ::String), "DetailLevel", converter: AWS::ApplicationSignals::Converters::DetailLevel

    # Include this value, if it was returned by the previous operation, to
    # get the next set of audit findings.
    member next_token : ::String, "NextToken"

    # The maximum number of audit findings to return in one operation. If
    # you omit this parameter, the default of 10 is used.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAuditFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures, where each structure contains information
    # about one audit finding, including the auditor results, severity, and
    # associated metric and dependency graphs.
    member audit_findings : ::Array(AWS::ApplicationSignals::AuditFinding), "AuditFindings", required: true

    # The start of the time period that the returned audit findings apply
    # to. When used in a raw HTTP Query API, it is formatted as epoch time
    # in seconds. For example, `1698778057`
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time period that the returned audit findings apply to.
    # When used in a raw HTTP Query API, it is formatted as epoch time in
    # seconds. For example, `1698778057`
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Include this value in your next use of this API to get the next set of
    # audit findings.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEntityEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entity for which to retrieve change events. This specifies the
    # service, resource, or other entity whose event history you want to
    # examine.
    #
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    # - `AwsAccountId` specifies the account where this object is in.
    #
    # Below is an example of a service.
    #
    # `{ "Type": "Service", "Name": "visits-service", "Environment":
    # "petclinic-test" }`
    #
    # Below is an example of a resource.
    #
    # `{ "Type": "AWS::Resource", "ResourceType": "AWS::DynamoDB::Table",
    # "Identifier": "Customers" }`
    member entity : ::Hash(::String, ::String), "Entity", required: true

    # **Required.**
    # The start of the time period to retrieve change events for. When used
    # in a raw HTTP Query API, it is formatted as epoch time in seconds. For
    # example: `1698778057`
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time period to retrieve change events for. When used in
    # a raw HTTP Query API, it is formatted as epoch time in seconds. For
    # example: `1698778057`
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The maximum number of change events to return in one operation. If you
    # omit this parameter, the default of 50 is used.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Include this value, if it was returned by the previous operation, to
    # get the next set of change events.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListEntityEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start of the time period that the returned change events apply to.
    # When used in a raw HTTP Query API, it is formatted as epoch time in
    # seconds. For example: `1698778057`
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time period that the returned change events apply to.
    # When used in a raw HTTP Query API, it is formatted as epoch time in
    # seconds. For example: `1698778057`
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An array of structures, where each structure contains information
    # about one change event that occurred for the specified entity during
    # the requested time period.
    member change_events : ::Array(AWS::ApplicationSignals::ChangeEvent), "ChangeEvents", required: true

    # Include this value in your next use of this API to get the next set of
    # change events.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGroupingAttributeDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include this value, if it was returned by the previous operation, to
    # get the next set of grouping attribute definitions.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The Amazon Web Services account ID to retrieve grouping attribute
    # definitions for. Use this when accessing grouping configurations from
    # a different account in cross-account monitoring scenarios.
    member aws_account_id : ::String, "AwsAccountId", ignore_serialize: true, http: {location: :query, wire: "AwsAccountId"}

    # If you are using this operation in a monitoring account, specify
    # `true` to include grouping attributes from source accounts in the
    # returned data.
    member include_linked_accounts : ::Bool, "IncludeLinkedAccounts", ignore_serialize: true, http: {location: :query, wire: "IncludeLinkedAccounts"}

    define_shape_methods
  end

  class ListGroupingAttributeDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures, where each structure contains information
    # about one grouping attribute definition, including the grouping name,
    # source keys, and default values.
    member grouping_attribute_definitions : ::Array(AWS::ApplicationSignals::GroupingAttributeDefinition), "GroupingAttributeDefinitions", required: true

    # The timestamp when the grouping configuration was last updated. When
    # used in a raw HTTP Query API, it is formatted as epoch time in
    # seconds.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Include this value in your next use of this API to get the next set of
    # grouping attribute definitions.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInstrumentationConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service to retrieve instrumentation configurations
    # for.
    member service : ::String, "Service", required: true

    # **Required.**
    # The environment that the service is running in.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # Type of instrumentation configuration (BREAKPOINT or PROBE). Required
    # to determine which backing store to query.
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    # The timestamp from the last successful sync. When provided, the
    # response returns `Changed` as `false` if nothing is new since this
    # time, or returns the latest configurations when changes exist.
    member synced_at : ::Time, "SyncedAt", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of configurations to return in one call. The
    # default is 50 and the maximum is 100.
    member max_results : ::Int32, "MaxResults"

    # Use the token returned by a previous call to retrieve the next page of
    # configurations.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceDependenciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time period to retrieve information about. When used
    # in a raw HTTP Query API, it is formatted as be epoch time in seconds.
    # For example: `1698778057`
    #
    # Your requested start time will be rounded to the nearest hour.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "StartTime"}

    # **Required.**
    # The end of the time period to retrieve information about. When used in
    # a raw HTTP Query API, it is formatted as be epoch time in seconds. For
    # example: `1698778057`
    #
    # Your requested end time will be rounded to the nearest hour.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "EndTime"}

    # **Required.**
    # Use this field to specify which service you want to retrieve
    # information for. You must specify at least the `Type`, `Name`, and
    # `Environment` attributes.
    #
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes", required: true

    # The maximum number of results to return in one operation. If you omit
    # this parameter, the default of 50 is used.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Include this value, if it was returned by the previous operation, to
    # get the next set of service dependencies.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListServiceDependenciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start of the time period that the returned information applies to.
    # When used in a raw HTTP Query API, it is formatted as be epoch time in
    # seconds. For example: `1698778057`
    #
    # This displays the time that Application Signals used for the request.
    # It might not match your request exactly, because it was rounded to the
    # nearest hour.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time period that the returned information applies to.
    # When used in a raw HTTP Query API, it is formatted as be epoch time in
    # seconds. For example: `1698778057`
    #
    # This displays the time that Application Signals used for the request.
    # It might not match your request exactly, because it was rounded to the
    # nearest hour.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An array, where each object in the array contains information about
    # one of the dependencies of this service.
    member service_dependencies : ::Array(AWS::ApplicationSignals::ServiceDependency), "ServiceDependencies", required: true

    # Include this value in your next use of this API to get next set of
    # service dependencies.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceDependentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time period to retrieve information about. When used
    # in a raw HTTP Query API, it is formatted as be epoch time in seconds.
    # For example: `1698778057`
    #
    # Your requested start time will be rounded to the nearest hour.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "StartTime"}

    # **Required.**
    # The end of the time period to retrieve information about. When used in
    # a raw HTTP Query API, it is formatted as be epoch time in seconds. For
    # example: `1698778057`
    #
    # Your requested start time will be rounded to the nearest hour.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "EndTime"}

    # **Required.**
    # Use this field to specify which service you want to retrieve
    # information for. You must specify at least the `Type`, `Name`, and
    # `Environment` attributes.
    #
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes", required: true

    # The maximum number of results to return in one operation. If you omit
    # this parameter, the default of 50 is used.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Include this value, if it was returned by the previous operation, to
    # get the next set of service dependents.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListServiceDependentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start of the time period that the returned information applies to.
    # When used in a raw HTTP Query API, it is formatted as be epoch time in
    # seconds. For example: `1698778057`
    #
    # This displays the time that Application Signals used for the request.
    # It might not match your request exactly, because it was rounded to the
    # nearest hour.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time period that the returned information applies to.
    # When used in a raw HTTP Query API, it is formatted as be epoch time in
    # seconds. For example: `1698778057`
    #
    # This displays the time that Application Signals used for the request.
    # It might not match your request exactly, because it was rounded to the
    # nearest hour.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An array, where each object in the array contains information about
    # one of the dependents of this service.
    member service_dependents : ::Array(AWS::ApplicationSignals::ServiceDependent), "ServiceDependents", required: true

    # Include this value in your next use of this API to get next set of
    # service dependents.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceLevelObjectiveExclusionWindowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the SLO to list exclusion windows for.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # The maximum number of results to return in one operation. If you omit
    # this parameter, the default of 50 is used.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Include this value, if it was returned by the previous operation, to
    # get the next set of service level objectives.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListServiceLevelObjectiveExclusionWindowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of exclusion windows configured for the SLO.
    member exclusion_windows : ::Array(AWS::ApplicationSignals::ExclusionWindow), "ExclusionWindows", required: true

    # Include this value, if it was returned by the previous operation, to
    # get the next set of service level objectives.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceLevelObjectivesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can use this optional field to specify which services you want to
    # retrieve SLO information for.
    #
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes"

    # The name of the operation that this SLO is associated with.
    member operation_name : ::String, "OperationName", ignore_serialize: true, http: {location: :query, wire: "OperationName"}

    # Identifies the dependency using the `DependencyKeyAttributes` and
    # `DependencyOperationName`.
    member dependency_config : AWS::ApplicationSignals::DependencyConfig, "DependencyConfig"

    # The maximum number of results to return in one operation. If you omit
    # this parameter, the default of 50 is used.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Include this value, if it was returned by the previous operation, to
    # get the next set of service level objectives.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # Use this optional field to only include SLOs with the specified metric
    # source types in the output. Supported types are:
    #
    # - Service operation
    # - Service dependency
    # - Service
    # - CloudWatch metric
    # - AppMonitor
    # - Canary
    member metric_source_types : ::Array((AWS::ApplicationSignals::MetricSourceType | ::String)), "MetricSourceTypes", converter: ::JSON::ArrayConverter(AWS::ApplicationSignals::Converters::MetricSourceType)

    # If you are using this operation in a monitoring account, specify
    # `true` to include SLO from source accounts in the returned data.
    #
    # When you are monitoring an account, you can use Amazon Web Services
    # account ID in `KeyAttribute` filter for service source account and
    # `SloOwnerawsaccountID` for SLO source account with
    # `IncludeLinkedAccounts` to filter the returned data to only a single
    # source account.
    member include_linked_accounts : ::Bool, "IncludeLinkedAccounts", ignore_serialize: true, http: {location: :query, wire: "IncludeLinkedAccounts"}

    # SLO's Amazon Web Services account ID.
    member slo_owner_aws_account_id : ::String, "SloOwnerAwsAccountId", ignore_serialize: true, http: {location: :query, wire: "SloOwnerAwsAccountId"}

    # Identifies the metric source to filter SLOs by.
    member metric_source : AWS::ApplicationSignals::MetricSource, "MetricSource"

    define_shape_methods
  end

  class ListServiceLevelObjectivesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures, where each structure contains information
    # about one SLO.
    member slo_summaries : ::Array(AWS::ApplicationSignals::ServiceLevelObjectiveSummary), "SloSummaries"

    # Include this value in your next use of this API to get next set of
    # service level objectives.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time period to retrieve information about. When used
    # in a raw HTTP Query API, it is formatted as be epoch time in seconds.
    # For example: `1698778057`
    #
    # Your requested start time will be rounded to the nearest hour.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "StartTime"}

    # **Required.**
    # The end of the time period to retrieve information about. When used in
    # a raw HTTP Query API, it is formatted as be epoch time in seconds. For
    # example: `1698778057`
    #
    # Your requested end time will be rounded to the nearest hour.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "EndTime"}

    # **Required.**
    # Use this field to specify which service you want to retrieve
    # information for. You must specify at least the `Type`, `Name`, and
    # `Environment` attributes.
    #
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes", required: true

    # The maximum number of results to return in one operation. If you omit
    # this parameter, the default of 50 is used.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Include this value, if it was returned by the previous operation, to
    # get the next set of service operations.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListServiceOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start of the time period that the returned information applies to.
    # When used in a raw HTTP Query API, it is formatted as be epoch time in
    # seconds. For example: `1698778057`
    #
    # This displays the time that Application Signals used for the request.
    # It might not match your request exactly, because it was rounded to the
    # nearest hour.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time period that the returned information applies to.
    # When used in a raw HTTP Query API, it is formatted as be epoch time in
    # seconds. For example: `1698778057`
    #
    # This displays the time that Application Signals used for the request.
    # It might not match your request exactly, because it was rounded to the
    # nearest hour.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An array of structures that each contain information about one
    # operation of this service.
    member service_operations : ::Array(AWS::ApplicationSignals::ServiceOperation), "ServiceOperations", required: true

    # Include this value in your next use of this API to get next set of
    # service operations.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceStatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time period to retrieve service state information
    # for. When used in a raw HTTP Query API, it is formatted as epoch time
    # in seconds. For example, `1698778057`.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time period to retrieve service state information for.
    # When used in a raw HTTP Query API, it is formatted as epoch time in
    # seconds. For example, `1698778057`.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The maximum number of service states to return in one operation. If
    # you omit this parameter, the default of 20 is used.
    member max_results : ::Int32, "MaxResults"

    # Include this value, if it was returned by the previous operation, to
    # get the next set of service states.
    member next_token : ::String, "NextToken"

    # If you are using this operation in a monitoring account, specify
    # `true` to include service states from source accounts in the returned
    # data.
    member include_linked_accounts : ::Bool, "IncludeLinkedAccounts"

    # The Amazon Web Services account ID to filter service states by. Use
    # this to limit results to services from a specific account.
    member aws_account_id : ::String, "AwsAccountId"

    # A list of attribute filters to narrow down the services. You can
    # filter by platform, environment, or other service attributes.
    member attribute_filters : ::Array(AWS::ApplicationSignals::AttributeFilter), "AttributeFilters"

    define_shape_methods
  end

  class ListServiceStatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start of the time period that the returned information applies to.
    # When used in a raw HTTP Query API, it is formatted as epoch time in
    # seconds. For example, `1698778057`.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time period that the returned information applies to.
    # When used in a raw HTTP Query API, it is formatted as epoch time in
    # seconds. For example, `1698778057`.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An array of structures, where each structure contains information
    # about the state of one service, including its latest change events
    # such as deployments.
    member service_states : ::Array(AWS::ApplicationSignals::ServiceState), "ServiceStates", required: true

    # Include this value in your next use of this API to get the next set of
    # service states.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time period to retrieve information about. When used
    # in a raw HTTP Query API, it is formatted as be epoch time in seconds.
    # For example: `1698778057`
    #
    # Your requested start time will be rounded to the nearest hour.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "StartTime"}

    # **Required.**
    # The end of the time period to retrieve information about. When used in
    # a raw HTTP Query API, it is formatted as be epoch time in seconds. For
    # example: `1698778057`
    #
    # Your requested start time will be rounded to the nearest hour.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "EndTime"}

    # The maximum number of results to return in one operation. If you omit
    # this parameter, the default of 50 is used.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Include this value, if it was returned by the previous operation, to
    # get the next set of services.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # If you are using this operation in a monitoring account, specify
    # `true` to include services from source accounts in the returned data.
    member include_linked_accounts : ::Bool, "IncludeLinkedAccounts", ignore_serialize: true, http: {location: :query, wire: "IncludeLinkedAccounts"}

    # Amazon Web Services Account ID.
    member aws_account_id : ::String, "AwsAccountId", ignore_serialize: true, http: {location: :query, wire: "AwsAccountId"}

    define_shape_methods
  end

  class ListServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start of the time period that the returned information applies to.
    # When used in a raw HTTP Query API, it is formatted as be epoch time in
    # seconds. For example: `1698778057`
    #
    # This displays the time that Application Signals used for the request.
    # It might not match your request exactly, because it was rounded to the
    # nearest hour.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time period that the returned information applies to.
    # When used in a raw HTTP Query API, it is formatted as be epoch time in
    # seconds. For example: `1698778057`
    #
    # This displays the time that Application Signals used for the request.
    # It might not match your request exactly, because it was rounded to the
    # nearest hour.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An array of structures, where each structure contains some information
    # about a service. To get complete information about a service, use
    # [GetService](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetService.html).
    member service_summaries : ::Array(AWS::ApplicationSignals::ServiceSummary), "ServiceSummaries", required: true

    # Include this value in your next use of this API to get next set of
    # services.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudWatch resource that you
    # want to view tags for.
    #
    # The ARN format of an Application Signals SLO is
    # `arn:aws:cloudwatch:Region:account-id:slo:slo-name`
    #
    # For more information about ARN format, see [Resource Types Defined by
    # Amazon
    # CloudWatch](https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazoncloudwatch.html#amazoncloudwatch-resources-for-iam-policies)
    # in the *Amazon Web Services General Reference*.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tag keys and values associated with the resource you
    # specified.
    member tags : ::Array(AWS::ApplicationSignals::Tag), "Tags"

    define_shape_methods
  end

  # A union that identifies the location to instrument. Specify a
  # `CodeLocation` for code-level instrumentation.
  module Location
    module Readers
      define_variant_readers(
        {as_code_location, Variants::CodeLocation, AWS::ApplicationSignals::CodeLocation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A code location for code-level instrumentation, including language,
      # code unit, class, method, file path, and optional line number.
      class CodeLocation
        getter value : AWS::ApplicationSignals::CodeLocation

        def initialize(@value : AWS::ApplicationSignals::CodeLocation)
        end

        include Readers
        override_variant_reader(as_code_location, AWS::ApplicationSignals::CodeLocation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationSignals::CodeLocation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CodeLocation | Unknown

    define_variant_factories(
      {code_location, CodeLocation, AWS::ApplicationSignals::CodeLocation},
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
                 when "CodeLocation" then Variants::CodeLocation.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Location",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Location",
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
              in Variants::CodeLocation then "CodeLocation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ApplicationSignals::Location::Unknown"))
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
        pull.read_array { arr << ::AWS::ApplicationSignals::Location.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ApplicationSignals::Location.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ApplicationSignals::Location.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ApplicationSignals::Location.to_json(__v, json) } }
        end
      end
    end
  end

  # Union type for identifying an instrumentation configuration by code
  # location or locationHash. Used in Get/Delete/GetStatus operations to allow
  # flexible identification.
  module LocationIdentifier
    module Readers
      define_variant_readers(
        {as_code_location, Variants::CodeLocation, AWS::ApplicationSignals::CodeLocation},
        {as_location_hash, Variants::LocationHash, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The full code location specification (will be hashed internally)
      class CodeLocation
        getter value : AWS::ApplicationSignals::CodeLocation

        def initialize(@value : AWS::ApplicationSignals::CodeLocation)
        end

        include Readers
        override_variant_reader(as_code_location, AWS::ApplicationSignals::CodeLocation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ApplicationSignals::CodeLocation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The pre-computed location hash (16-character hex string)
      class LocationHash
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_location_hash, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CodeLocation | Variants::LocationHash | Unknown

    define_variant_factories(
      {code_location, CodeLocation, AWS::ApplicationSignals::CodeLocation},
      {location_hash, LocationHash, ::String},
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
                 when "CodeLocation" then Variants::CodeLocation.new(pull)
                 when "LocationHash" then Variants::LocationHash.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "LocationIdentifier",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "LocationIdentifier",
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
              in Variants::CodeLocation then "CodeLocation"
              in Variants::LocationHash then "LocationHash"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ApplicationSignals::LocationIdentifier::Unknown"))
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
        pull.read_array { arr << ::AWS::ApplicationSignals::LocationIdentifier.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ApplicationSignals::LocationIdentifier.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ApplicationSignals::LocationIdentifier.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ApplicationSignals::LocationIdentifier.to_json(__v, json) } }
        end
      end
    end
  end

  # This structure defines the metric used for a service level indicator,
  # including the metric name, namespace, and dimensions
  class Metric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The namespace of the metric. For more information, see
    # [Namespaces](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Namespace).
    member namespace : ::String, "Namespace"

    # The name of the metric to use.
    member metric_name : ::String, "MetricName"

    # An array of one or more dimensions to use to define the metric that
    # you want to use. For more information, see
    # [Dimensions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Dimension).
    member dimensions : ::Array(AWS::ApplicationSignals::Dimension), "Dimensions"

    define_shape_methods
  end

  # Use this structure to define a metric or metric math expression that you
  # want to use as for a service level objective.
  #
  # Each `MetricDataQuery` in the `MetricDataQueries` array specifies either
  # a metric to retrieve, or a metric math expression to be performed on
  # retrieved metrics. A single `MetricDataQueries` array can include as
  # many as 20 `MetricDataQuery` structures in the array. The 20 structures
  # can include as many as 10 structures that contain a `MetricStat`
  # parameter to retrieve a metric, and as many as 10 structures that
  # contain the `Expression` parameter to perform a math expression. Of
  # those `Expression` structures, exactly one must have true as the value
  # for `ReturnData`. The result of this expression used for the SLO.
  #
  # For more information about metric math expressions, see [CloudWatchUse
  # metric
  # math](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/using-metric-math.html).
  #
  # Within each `MetricDataQuery` object, you must specify either
  # `Expression` or `MetricStat` but not both.
  class MetricDataQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A short name used to tie this object to the results in the response.
    # This `Id` must be unique within a `MetricDataQueries` array. If you
    # are performing math expressions on this set of data, this name
    # represents that data and can serve as a variable in the metric math
    # expression. The valid characters are letters, numbers, and underscore.
    # The first character must be a lowercase letter.
    member id : ::String, "Id", required: true

    # A metric to be used directly for the SLO, or to be used in the math
    # expression that will be used for the SLO.
    #
    # Within one `MetricDataQuery` object, you must specify either
    # `Expression` or `MetricStat` but not both.
    member metric_stat : AWS::ApplicationSignals::MetricStat, "MetricStat"

    # This field can contain a metric math expression to be performed on the
    # other metrics that you are retrieving within this `MetricDataQueries`
    # structure.
    #
    # A math expression can use the `Id` of the other metrics or queries to
    # refer to those metrics, and can also use the `Id` of other expressions
    # to use the result of those expressions. For more information about
    # metric math expressions, see [Metric Math Syntax and
    # Functions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/using-metric-math.html#metric-math-syntax)
    # in the *Amazon CloudWatch User Guide*.
    #
    # Within each `MetricDataQuery` object, you must specify either
    # `Expression` or `MetricStat` but not both.
    member expression : ::String, "Expression"

    # A human-readable label for this metric or expression. This is
    # especially useful if this is an expression, so that you know what the
    # value represents. If the metric or expression is shown in a CloudWatch
    # dashboard widget, the label is shown. If `Label` is omitted,
    # CloudWatch generates a default.
    #
    # You can put dynamic expressions into a label, so that it is more
    # descriptive. For more information, see [Using Dynamic
    # Labels](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/graph-dynamic-labels.html).
    member label : ::String, "Label"

    # Use this only if you are using a metric math expression for the SLO.
    # Specify `true` for `ReturnData` for only the one expression result to
    # use as the alarm. For all other metrics and expressions in the same
    # `CreateServiceLevelObjective` operation, specify `ReturnData` as
    # `false`.
    member return_data : ::Bool, "ReturnData"

    # The granularity, in seconds, of the returned data points for this
    # metric. For metrics with regular resolution, a period can be as short
    # as one minute (60 seconds) and must be a multiple of 60. For
    # high-resolution metrics that are collected at intervals of less than
    # one minute, the period can be 1, 5, 10, 30, 60, or any multiple of 60.
    # High-resolution metrics are those metrics stored by a `PutMetricData`
    # call that includes a `StorageResolution` of 1 second.
    #
    # If the `StartTime` parameter specifies a time stamp that is greater
    # than 3 hours ago, you must specify the period as follows or no data
    # points in that time range is returned:
    #
    # - Start time between 3 hours and 15 days ago - Use a multiple of 60
    #   seconds (1 minute).
    # - Start time between 15 and 63 days ago - Use a multiple of 300
    #   seconds (5 minutes).
    # - Start time greater than 63 days ago - Use a multiple of 3600 seconds
    #   (1 hour).
    member period : ::Int32, "Period"

    # The ID of the account where this metric is located. If you are
    # performing this operation in a monitoring account, use this to specify
    # which source account to retrieve this metric from.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  # A structure that contains metric data queries and time range information
  # that provides context for audit findings through relevant performance
  # metrics.
  class MetricGraph
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of metric data queries that define the metrics to be
    # retrieved and analyzed as part of the audit finding context.
    member metric_data_queries : ::Array(AWS::ApplicationSignals::MetricDataQuery), "MetricDataQueries"

    # The start time for the metric data included in this graph. When used
    # in a raw HTTP Query API, it is formatted as epoch time in seconds.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time for the metric data included in this graph. When used in
    # a raw HTTP Query API, it is formatted as epoch time in seconds.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # This structure contains information about one CloudWatch metric
  # associated with this entity discovered by Application Signals.
  class MetricReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the metric. For more information, see
    # [CloudWatchNamespaces](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Namespace).
    member namespace : ::String, "Namespace", required: true

    # **Required.**
    # Used to display the appropriate statistics in the CloudWatch console.
    member metric_type : ::String, "MetricType", required: true

    # **Required.**
    # The name of the metric.
    member metric_name : ::String, "MetricName", required: true

    # An array of one or more dimensions that further define the metric. For
    # more information, see
    # [CloudWatchDimensions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Dimension).
    member dimensions : ::Array(AWS::ApplicationSignals::Dimension), "Dimensions"

    # Amazon Web Services account ID.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  # Identifies the metric source for SLOs on resources other than
  # Application Signals services.
  class MetricSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Key attributes that identify the metric source.
    member metric_source_key_attributes : ::Hash(::String, ::String), "MetricSourceKeyAttributes", required: true

    # Additional attributes for the metric source.
    member metric_source_attributes : ::Hash(::String, ::String), "MetricSourceAttributes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::MetricSourceType, MetricSourceType,
    {ServiceOperation, "ServiceOperation", ""},
    {CloudwatchMetric, "CloudWatchMetric", ""},
    {ServiceDependency, "ServiceDependency", ""},
    {Appmonitor, "AppMonitor", ""},
    {Canary, "Canary", ""},
    {Service, "Service", ""},
  )

  # This structure defines the metric to be used as the service level
  # indicator, along with the statistics, period, and unit.
  class MetricStat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metric to use as the service level indicator, including the metric
    # name, namespace, and dimensions.
    member metric : AWS::ApplicationSignals::Metric, "Metric", required: true

    # **Required.**
    # The granularity, in seconds, to be used for the metric. For metrics
    # with regular resolution, a period can be as short as one minute (60
    # seconds) and must be a multiple of 60. For high-resolution metrics
    # that are collected at intervals of less than one minute, the period
    # can be 1, 5, 10, 30, 60, or any multiple of 60. High-resolution
    # metrics are those metrics stored by a `PutMetricData` call that
    # includes a `StorageResolution` of 1 second.
    member period : ::Int32, "Period", required: true

    # **Required.**
    # The statistic to use for comparison to the threshold. It can be any
    # CloudWatch statistic or extended statistic. For more information about
    # statistics, see [CloudWatch statistics
    # definitions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html).
    member stat : ::String, "Stat", required: true

    # If you omit `Unit` then all data that was collected with any unit is
    # returned, along with the corresponding units that were specified when
    # the data was reported to CloudWatch. If you specify a unit, the
    # operation returns only data that was collected with that unit
    # specified. If you specify a unit that does not match the data
    # collected, the results of the operation are null. CloudWatch does not
    # perform unit conversions.
    member unit : (AWS::ApplicationSignals::StandardUnit | ::String), "Unit", converter: AWS::ApplicationSignals::Converters::StandardUnit

    define_shape_methods
  end

  # This structure defines the metric that is used as the "good request" or
  # "bad request" value for a request-based SLO. This value observed for the
  # metric defined in `TotalRequestCountMetric` is divided by the number found
  # for `MonitoredRequestCountMetric` to determine the percentage of
  # successful requests that this SLO tracks.
  module MonitoredRequestCountMetricDataQueries
    module Readers
      define_variant_readers(
        {as_good_count_metric, Variants::GoodCountMetric, ::Array(AWS::ApplicationSignals::MetricDataQuery)},
        {as_bad_count_metric, Variants::BadCountMetric, ::Array(AWS::ApplicationSignals::MetricDataQuery)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # If you want to count "good requests" to determine the percentage of
      # successful requests for this request-based SLO, specify the metric to
      # use as "good requests" in this structure.
      class GoodCountMetric
        getter value : ::Array(AWS::ApplicationSignals::MetricDataQuery)

        def initialize(@value : ::Array(AWS::ApplicationSignals::MetricDataQuery))
        end

        include Readers
        override_variant_reader(as_good_count_metric, ::Array(AWS::ApplicationSignals::MetricDataQuery))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ApplicationSignals::MetricDataQuery
          pull.read_array { arr << AWS::ApplicationSignals::MetricDataQuery.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # If you want to count "bad requests" to determine the percentage of
      # successful requests for this request-based SLO, specify the metric to
      # use as "bad requests" in this structure.
      class BadCountMetric
        getter value : ::Array(AWS::ApplicationSignals::MetricDataQuery)

        def initialize(@value : ::Array(AWS::ApplicationSignals::MetricDataQuery))
        end

        include Readers
        override_variant_reader(as_bad_count_metric, ::Array(AWS::ApplicationSignals::MetricDataQuery))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ApplicationSignals::MetricDataQuery
          pull.read_array { arr << AWS::ApplicationSignals::MetricDataQuery.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GoodCountMetric | Variants::BadCountMetric | Unknown

    define_variant_factories(
      {good_count_metric, GoodCountMetric, ::Array(AWS::ApplicationSignals::MetricDataQuery)},
      {bad_count_metric, BadCountMetric, ::Array(AWS::ApplicationSignals::MetricDataQuery)},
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
                 when "GoodCountMetric" then Variants::GoodCountMetric.new(pull)
                 when "BadCountMetric"  then Variants::BadCountMetric.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MonitoredRequestCountMetricDataQueries",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MonitoredRequestCountMetricDataQueries",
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
              in Variants::GoodCountMetric then "GoodCountMetric"
              in Variants::BadCountMetric  then "BadCountMetric"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ApplicationSignals::MonitoredRequestCountMetricDataQueries::Unknown"))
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
        pull.read_array { arr << ::AWS::ApplicationSignals::MonitoredRequestCountMetricDataQueries.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ApplicationSignals::MonitoredRequestCountMetricDataQueries.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ApplicationSignals::MonitoredRequestCountMetricDataQueries.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ApplicationSignals::MonitoredRequestCountMetricDataQueries.to_json(__v, json) } }
        end
      end
    end
  end

  # A structure that represents a node in a dependency graph, containing
  # information about a service, resource, or other entity and its
  # characteristics.
  class Node
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key attributes that identify this node, including Type, Name, and
    # Environment information.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes", required: true

    # **Required.**
    # The name of the entity represented by this node.
    member name : ::String, "Name", required: true

    # **Required.**
    # A unique identifier for this node within the dependency graph.
    member node_id : ::String, "NodeId", required: true

    # The operation associated with this node, if applicable.
    member operation : ::String, "Operation"

    # The type of entity represented by this node, such as `Service` or
    # `Resource`.
    member type_ : ::String, "Type"

    # The duration or processing time associated with this node, if
    # applicable.
    member duration : ::Float64, "Duration", converter: AWS::JSON::Float64Converter

    # The status of the entity represented by this node.
    member status : ::String, "Status"

    define_shape_methods
  end

  # The programming language of the instrumentation point. Java, Python, and
  # JavaScript are currently supported.
  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::ProgrammingLanguage, ProgrammingLanguage,
    {Java, "Java", ""},
    {Python, "Python", ""},
    {Javascript, "Javascript", ""},
  )

  class PutGroupingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of grouping attribute definitions that specify how services
    # should be grouped. Each definition includes a friendly name, source
    # keys to derive the grouping value from, and an optional default value.
    member grouping_attribute_definitions : ::Array(AWS::ApplicationSignals::GroupingAttributeDefinition), "GroupingAttributeDefinitions", required: true

    define_shape_methods
  end

  class PutGroupingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure containing the updated grouping configuration, including
    # all grouping attribute definitions and the timestamp when it was last
    # updated.
    member grouping_configuration : AWS::ApplicationSignals::GroupingConfiguration, "GroupingConfiguration", required: true

    define_shape_methods
  end

  # The recurrence rule for the SLO time window exclusion .
  class RecurrenceRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A cron or rate expression that specifies the schedule for the
    # exclusion window.
    member expression : ::String, "Expression", required: true

    define_shape_methods
  end

  class ReportInstrumentationConfigurationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The service that the reported configurations belong to.
    member service : ::String, "Service", required: true

    # **Required.**
    # The environment that the service is running in.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # An array of configuration status reports (up to 100) that include the
    # instrumentation type, signal type, location hash, status, timestamp,
    # and optional error cause.
    member configurations : ::Array(AWS::ApplicationSignals::InstrumentationConfigurationStatusReport), "Configurations", required: true

    define_shape_methods
  end

  class ReportInstrumentationConfigurationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name echoed from the request.
    member service : ::String, "Service", required: true

    # **Required.**
    # The environment echoed from the request.
    member environment : ::String, "Environment", required: true

    # **Required.**
    # Status events that failed to be processed. Each entry includes the
    # configuration identifiers, status, timestamp, and a reason for the
    # failure.
    member unprocessed_status_events : ::Array(AWS::ApplicationSignals::UnprocessedStatusEvent), "UnprocessedStatusEvents", required: true

    define_shape_methods
  end

  # This structure contains information about the performance metric that a
  # request-based SLO monitors.
  class RequestBasedServiceLevelIndicator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that contains information about the metric that the SLO
    # monitors.
    member request_based_sli_metric : AWS::ApplicationSignals::RequestBasedServiceLevelIndicatorMetric, "RequestBasedSliMetric", required: true

    # This value is the threshold that the observed metric values of the SLI
    # metric are compared to.
    member metric_threshold : ::Float64, "MetricThreshold", converter: AWS::JSON::Float64Converter

    # The arithmetic operation used when comparing the specified metric to
    # the threshold.
    member comparison_operator : (AWS::ApplicationSignals::ServiceLevelIndicatorComparisonOperator | ::String), "ComparisonOperator", converter: AWS::ApplicationSignals::Converters::ServiceLevelIndicatorComparisonOperator

    define_shape_methods
  end

  # This structure specifies the information about the service and the
  # performance metric that a request-based SLO is to monitor.
  class RequestBasedServiceLevelIndicatorConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Use this structure to specify the metric to be used for the SLO.
    member request_based_sli_metric_config : AWS::ApplicationSignals::RequestBasedServiceLevelIndicatorMetricConfig, "RequestBasedSliMetricConfig", required: true

    # The value that the SLI metric is compared to. This parameter is
    # required if this SLO is tracking the `Latency` metric.
    member metric_threshold : ::Float64, "MetricThreshold", converter: AWS::JSON::Float64Converter

    # The arithmetic operation to use when comparing the specified metric to
    # the threshold. This parameter is required if this SLO is tracking the
    # `Latency` metric.
    member comparison_operator : (AWS::ApplicationSignals::ServiceLevelIndicatorComparisonOperator | ::String), "ComparisonOperator", converter: AWS::ApplicationSignals::Converters::ServiceLevelIndicatorComparisonOperator

    define_shape_methods
  end

  # This structure contains the information about the metric that is used
  # for a request-based SLO.
  class RequestBasedServiceLevelIndicatorMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This structure defines the metric that is used as the "total requests"
    # number for a request-based SLO. The number observed for this metric is
    # divided by the number of "good requests" or "bad requests" that is
    # observed for the metric defined in `MonitoredRequestCountMetric`.
    member total_request_count_metric : ::Array(AWS::ApplicationSignals::MetricDataQuery), "TotalRequestCountMetric", required: true

    # **Required.**
    # This structure defines the metric that is used as the "good request"
    # or "bad request" value for a request-based SLO. This value observed
    # for the metric defined in `TotalRequestCountMetric` is divided by the
    # number found for `MonitoredRequestCountMetric` to determine the
    # percentage of successful requests that this SLO tracks.
    member monitored_request_count_metric : AWS::ApplicationSignals::MonitoredRequestCountMetricDataQueries::Type, "MonitoredRequestCountMetric", converter: AWS::ApplicationSignals::MonitoredRequestCountMetricDataQueries, required: true

    # This is a string-to-string map that contains information about the
    # type of object that this SLO is related to. It can include the
    # following fields.
    #
    # - `Type` designates the type of object that this SLO is related to.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes"

    # If the SLO monitors a specific operation of the service, this field
    # displays that operation name.
    member operation_name : ::String, "OperationName"

    # If the SLO monitors either the `LATENCY` or `AVAILABILITY` metric that
    # Application Signals collects, this field displays which of those
    # metrics is used.
    member metric_type : (AWS::ApplicationSignals::ServiceLevelIndicatorMetricType | ::String), "MetricType", converter: AWS::ApplicationSignals::Converters::ServiceLevelIndicatorMetricType

    # Identifies the dependency using the `DependencyKeyAttributes` and
    # `DependencyOperationName`.
    member dependency_config : AWS::ApplicationSignals::DependencyConfig, "DependencyConfig"

    # Identifies the metric source for SLOs on resources other than
    # Application Signals services.
    member metric_source : AWS::ApplicationSignals::MetricSource, "MetricSource"

    # The composite SLI configuration for service-level SLOs that monitor
    # multiple operations of a service.
    member composite_sli_config : AWS::ApplicationSignals::CompositeSliConfig, "CompositeSliConfig"

    define_shape_methods
  end

  # Use this structure to specify the information for the metric that a
  # period-based SLO will monitor.
  class RequestBasedServiceLevelIndicatorMetricConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If this SLO is related to a metric collected by Application Signals,
    # you must use this field to specify which service the SLO metric is
    # related to. To do so, you must specify at least the `Type`, `Name`,
    # and `Environment` attributes.
    #
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes"

    # If the SLO is to monitor a specific operation of the service, use this
    # field to specify the name of that operation.
    member operation_name : ::String, "OperationName"

    # If the SLO is to monitor either the `LATENCY` or `AVAILABILITY` metric
    # that Application Signals collects, use this field to specify which of
    # those metrics is used.
    member metric_type : (AWS::ApplicationSignals::ServiceLevelIndicatorMetricType | ::String), "MetricType", converter: AWS::ApplicationSignals::Converters::ServiceLevelIndicatorMetricType

    # Use this structure to define the metric that you want to use as the
    # "total requests" number for a request-based SLO. This result will be
    # divided by the "good request" or "bad request" value defined in
    # `MonitoredRequestCountMetric`.
    member total_request_count_metric : ::Array(AWS::ApplicationSignals::MetricDataQuery), "TotalRequestCountMetric"

    # Use this structure to define the metric that you want to use as the
    # "good request" or "bad request" value for a request-based SLO. This
    # value observed for the metric defined in `TotalRequestCountMetric`
    # will be divided by the number found for `MonitoredRequestCountMetric`
    # to determine the percentage of successful requests that this SLO
    # tracks.
    member monitored_request_count_metric : AWS::ApplicationSignals::MonitoredRequestCountMetricDataQueries::Type, "MonitoredRequestCountMetric", converter: AWS::ApplicationSignals::MonitoredRequestCountMetricDataQueries

    # Identifies the dependency using the `DependencyKeyAttributes` and
    # `DependencyOperationName`.
    member dependency_config : AWS::ApplicationSignals::DependencyConfig, "DependencyConfig"

    # Identifies the metric source for SLOs on resources other than
    # Application Signals services.
    member metric_source : AWS::ApplicationSignals::MetricSource, "MetricSource"

    # The name of the metric for SLOs on resources other than Application
    # Signals services.
    member metric_name : ::String, "MetricName"

    # The composite SLI configuration for service-level SLOs that monitor
    # multiple operations of a service.
    member composite_sli_config : AWS::ApplicationSignals::CompositeSliConfig, "CompositeSliConfig"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource type is not valid.
    member resource_type : ::String, "ResourceType"

    # **Required.**
    # Can't find the resource id.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # Resource not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # If the interval for this SLO is a rolling interval, this structure
  # contains the interval specifications.
  class RollingInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the rolling interval unit.
    member duration_unit : (AWS::ApplicationSignals::DurationUnit | ::String), "DurationUnit", converter: AWS::ApplicationSignals::Converters::DurationUnit, required: true

    # **Required.**
    # Specifies the duration of each rolling interval. For example, if
    # `Duration` is `7` and `DurationUnit` is `DAY`, each rolling interval
    # is seven days.
    member duration : ::Int32, "Duration", required: true

    define_shape_methods
  end

  # Defines how operations are selected for a service-level SLO.
  class SelectionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member type_ : (AWS::ApplicationSignals::SelectionType | ::String), "Type", converter: AWS::ApplicationSignals::Converters::SelectionType, required: true

    # A prefix string or regular expression that specifies which operations
    # to include in a service-level SLO. When `SelectionType` is `PREFIX`,
    # this value is a prefix string that matches the beginning of operation
    # names. When `SelectionType` is `REGEX`, this value is a regular
    # expression that matches operation names.
    member pattern : ::String, "Pattern"

    define_shape_methods
  end

  # The strategy for selecting operations to include in a service-level SLO.
  #
  # - `EXPLICIT` — You provide a specific list of operations in the
  #   `Components` field of `CompositeSliConfig`.
  # - `PREFIX` — You provide a prefix string in the `Pattern` field of
  #   `SelectionConfig`, and all operations whose names start with the
  #   prefix are included.
  # - `REGEX` — You provide a regular expression in the `Pattern` field of
  #   `SelectionConfig`, and all operations whose names match the pattern
  #   are included.
  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::SelectionType, SelectionType,
    {Explicit, "EXPLICIT", ""},
    {Prefix, "PREFIX", ""},
    {Regex, "REGEX", ""},
  )

  # This structure contains information about one of your services that was
  # discovered by Application Signals.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes", required: true

    # **Required.**
    # An array of structures that each contain information about one metric
    # associated with this service.
    member metric_references : ::Array(AWS::ApplicationSignals::MetricReference), "MetricReferences", required: true

    # This structure contains one or more string-to-string maps that help
    # identify this service. It can include *platform attributes*,
    # *application attributes*, and *telemetry attributes*.
    #
    # Platform attributes contain information the service's platform.
    #
    # - `PlatformType` defines the hosted-in platform.
    # - `EKS.Cluster` is the name of the Amazon EKS cluster.
    # - `K8s.Cluster` is the name of the self-hosted Kubernetes cluster.
    # - `K8s.Namespace` is the name of the Kubernetes namespace in either
    #   Amazon EKS or Kubernetes clusters.
    # - `K8s.Workload` is the name of the Kubernetes workload in either
    #   Amazon EKS or Kubernetes clusters.
    # - `K8s.Node` is the name of the Kubernetes node in either Amazon EKS
    #   or Kubernetes clusters.
    # - `K8s.Pod` is the name of the Kubernetes pod in either Amazon EKS or
    #   Kubernetes clusters.
    # - `EC2.AutoScalingGroup` is the name of the Amazon EC2 Auto Scaling
    #   group.
    # - `EC2.InstanceId` is the ID of the Amazon EC2 instance.
    # - `Host` is the name of the host, for all platform types.
    #
    # Application attributes contain information about the application.
    #
    # - `AWS.Application` is the application's name in Amazon Web Services
    #   Service Catalog AppRegistry.
    # - `AWS.Application.ARN` is the application's ARN in Amazon Web
    #   Services Service Catalog AppRegistry.
    #
    # Telemetry attributes contain telemetry information.
    #
    # - `Telemetry.SDK` is the fingerprint of the OpenTelemetry SDK version
    #   for instrumented services.
    # - `Telemetry.Agent` is the fingerprint of the agent used to collect
    #   and send telemetry data.
    # - `Telemetry.Source` Specifies the point of application where the
    #   telemetry was collected or specifies what was used for the source of
    #   telemetry data.
    member attribute_maps : ::Array(::Hash(::String, ::String)), "AttributeMaps"

    # An array of service groups that this service belongs to, based on the
    # configured grouping attributes.
    member service_groups : ::Array(AWS::ApplicationSignals::ServiceGroup), "ServiceGroups"

    # An array of string-to-string maps that each contain information about
    # one log group associated with this service. Each string-to-string map
    # includes the following fields:
    #
    # - `"Type": "AWS::Resource"`
    # - `"ResourceType": "AWS::Logs::LogGroup"`
    # - `"Identifier": "name-of-log-group"`
    member log_group_references : ::Array(::Hash(::String, ::String)), "LogGroupReferences"

    define_shape_methods
  end

  # This structure contains information about one dependency of this
  # service.
  class ServiceDependency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the operation in this service that calls the dependency.
    member operation_name : ::String, "OperationName", required: true

    # **Required.**
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member dependency_key_attributes : ::Hash(::String, ::String), "DependencyKeyAttributes", required: true

    # **Required.**
    # The name of the called operation in the dependency.
    member dependency_operation_name : ::String, "DependencyOperationName", required: true

    # **Required.**
    # An array of structures that each contain information about one metric
    # associated with this service dependency that was discovered by
    # Application Signals.
    member metric_references : ::Array(AWS::ApplicationSignals::MetricReference), "MetricReferences", required: true

    define_shape_methods
  end

  # This structure contains information about a service dependent that was
  # discovered by Application Signals. A dependent is an entity that invoked
  # the specified service during the provided time range. Dependents include
  # other services, CloudWatch Synthetics canaries, and clients that are
  # instrumented with CloudWatch RUM app monitors.
  class ServiceDependent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member dependent_key_attributes : ::Hash(::String, ::String), "DependentKeyAttributes", required: true

    # **Required.**
    # An array of structures that each contain information about one metric
    # associated with this service dependent that was discovered by
    # Application Signals.
    member metric_references : ::Array(AWS::ApplicationSignals::MetricReference), "MetricReferences", required: true

    # If the invoked entity is an operation on an entity, the name of that
    # dependent operation is displayed here.
    member operation_name : ::String, "OperationName"

    # If the dependent invoker was a service that invoked it from an
    # operation, the name of that dependent operation is displayed here.
    member dependent_operation_name : ::String, "DependentOperationName"

    define_shape_methods
  end

  # A structure that contains identifying information for a service entity.
  class ServiceEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of the service entity.
    member type_ : ::String, "Type"

    # The name of the service.
    member name : ::String, "Name"

    # The environment where the service is deployed.
    member environment : ::String, "Environment"

    # The Amazon Web Services account ID where the service is located.
    # Provide this value only for cross-account access.
    member aws_account_id : ::String, "AwsAccountId"

    define_shape_methods
  end

  # A structure that represents a logical grouping of services based on
  # shared attributes such as business unit, environment, or entry point.
  class ServiceGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the grouping attribute, such as `BusinessUnit` or
    # `Environment`.
    member group_name : ::String, "GroupName", required: true

    # **Required.**
    # The value of the grouping attribute for this service, such as
    # `Payments` or `Production`.
    member group_value : ::String, "GroupValue", required: true

    # **Required.**
    # The source of the grouping attribute, such as `TAG`, `OTEL`, or
    # `DEFAULT`.
    member group_source : ::String, "GroupSource", required: true

    # **Required.**
    # A unique identifier for this grouping attribute value, used for
    # filtering and API operations.
    member group_identifier : ::String, "GroupIdentifier", required: true

    define_shape_methods
  end

  # This structure contains information about the performance metric that a
  # period-based SLO monitors.
  class ServiceLevelIndicator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that contains information about the metric that the SLO
    # monitors.
    member sli_metric : AWS::ApplicationSignals::ServiceLevelIndicatorMetric, "SliMetric", required: true

    # **Required.**
    # The value that the SLI metric is compared to.
    member metric_threshold : ::Float64, "MetricThreshold", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The arithmetic operation used when comparing the specified metric to
    # the threshold.
    member comparison_operator : (AWS::ApplicationSignals::ServiceLevelIndicatorComparisonOperator | ::String), "ComparisonOperator", converter: AWS::ApplicationSignals::Converters::ServiceLevelIndicatorComparisonOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::ServiceLevelIndicatorComparisonOperator, ServiceLevelIndicatorComparisonOperator,
    {GreaterThanOrEqualTo, "GreaterThanOrEqualTo", ""},
    {GreaterThan, "GreaterThan", ""},
    {LessThan, "LessThan", ""},
    {LessThanOrEqualTo, "LessThanOrEqualTo", ""},
  )

  # This structure specifies the information about the service and the
  # performance metric that a period-based SLO is to monitor.
  class ServiceLevelIndicatorConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Use this structure to specify the metric to be used for the SLO.
    member sli_metric_config : AWS::ApplicationSignals::ServiceLevelIndicatorMetricConfig, "SliMetricConfig", required: true

    # This parameter is used only when a request-based SLO tracks the
    # `Latency` metric. Specify the threshold value that the observed
    # `Latency` metric values are to be compared to.
    #
    # This is not required if `CreateRecommendedSlo` is set to `true`.
    member metric_threshold : ::Float64, "MetricThreshold", default: 0.0, converter: AWS::JSON::Float64Converter

    # The arithmetic operation to use when comparing the specified metric to
    # the threshold.
    #
    # This is not required if `CreateRecommendedSlo` is set to `true`.
    member comparison_operator : (AWS::ApplicationSignals::ServiceLevelIndicatorComparisonOperator | ::String), "ComparisonOperator", default: AWS::ApplicationSignals::ServiceLevelIndicatorComparisonOperator::LessThan, converter: AWS::ApplicationSignals::Converters::ServiceLevelIndicatorComparisonOperator

    define_shape_methods
  end

  # This structure contains the information about the metric that is used
  # for a period-based SLO.
  class ServiceLevelIndicatorMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # If this SLO monitors a CloudWatch metric or the result of a CloudWatch
    # metric math expression, this structure includes the information about
    # that metric or expression.
    member metric_data_queries : ::Array(AWS::ApplicationSignals::MetricDataQuery), "MetricDataQueries", required: true

    # This is a string-to-string map that contains information about the
    # type of object that this SLO is related to. It can include the
    # following fields.
    #
    # - `Type` designates the type of object that this SLO is related to.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes"

    # If the SLO monitors a specific operation of the service, this field
    # displays that operation name.
    member operation_name : ::String, "OperationName"

    # If the SLO monitors either the `LATENCY` or `AVAILABILITY` metric that
    # Application Signals collects, this field displays which of those
    # metrics is used.
    member metric_type : (AWS::ApplicationSignals::ServiceLevelIndicatorMetricType | ::String), "MetricType", converter: AWS::ApplicationSignals::Converters::ServiceLevelIndicatorMetricType

    # Identifies the dependency using the `DependencyKeyAttributes` and
    # `DependencyOperationName`.
    member dependency_config : AWS::ApplicationSignals::DependencyConfig, "DependencyConfig"

    # Identifies the metric source for SLOs on resources other than
    # Application Signals services.
    member metric_source : AWS::ApplicationSignals::MetricSource, "MetricSource"

    # The composite SLI configuration for service-level SLOs that monitor
    # multiple operations of a service.
    member composite_sli_config : AWS::ApplicationSignals::CompositeSliConfig, "CompositeSliConfig"

    define_shape_methods
  end

  # Use this structure to specify the information for the metric that a
  # period-based SLO will monitor.
  class ServiceLevelIndicatorMetricConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If this SLO is related to a metric collected by Application Signals,
    # you must use this field to specify which service the SLO metric is
    # related to. To do so, you must specify at least the `Type`, `Name`,
    # and `Environment` attributes.
    #
    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes"

    # If the SLO is to monitor a specific operation of the service, use this
    # field to specify the name of that operation.
    member operation_name : ::String, "OperationName"

    # If the SLO is to monitor either the `LATENCY` or `AVAILABILITY` metric
    # that Application Signals collects, use this field to specify which of
    # those metrics is used.
    member metric_type : (AWS::ApplicationSignals::ServiceLevelIndicatorMetricType | ::String), "MetricType", converter: AWS::ApplicationSignals::Converters::ServiceLevelIndicatorMetricType

    # The name of the CloudWatch metric to use for the SLO, when using a
    # custom metric rather than Application Signals standard metrics.
    member metric_name : ::String, "MetricName"

    # The statistic to use for comparison to the threshold. It can be any
    # CloudWatch statistic or extended statistic. For more information about
    # statistics, see [CloudWatch statistics
    # definitions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html).
    member statistic : ::String, "Statistic"

    # The number of seconds to use as the period for SLO evaluation. Your
    # application's performance is compared to the SLI during each period.
    # For each period, the application is determined to have either achieved
    # or not achieved the necessary performance.
    member period_seconds : ::Int32, "PeriodSeconds"

    # Identifies the metric source for SLOs on resources other than
    # Application Signals services.
    member metric_source : AWS::ApplicationSignals::MetricSource, "MetricSource"

    # If this SLO monitors a CloudWatch metric or the result of a CloudWatch
    # metric math expression, use this structure to specify that metric or
    # expression.
    member metric_data_queries : ::Array(AWS::ApplicationSignals::MetricDataQuery), "MetricDataQueries"

    # Identifies the dependency using the `DependencyKeyAttributes` and
    # `DependencyOperationName`.
    member dependency_config : AWS::ApplicationSignals::DependencyConfig, "DependencyConfig"

    # The composite SLI configuration for service-level SLOs that monitor
    # multiple operations of a service.
    member composite_sli_config : AWS::ApplicationSignals::CompositeSliConfig, "CompositeSliConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::ServiceLevelIndicatorMetricType, ServiceLevelIndicatorMetricType,
    {Latency, "LATENCY", ""},
    {Availability, "AVAILABILITY", ""},
  )

  # A structure containing information about one service level objective
  # (SLO) that has been created in Application Signals. Creating SLOs can
  # help you ensure your services are performing to the level that you
  # expect. SLOs help you set and track a specific target level for the
  # reliability and availability of your applications and services. Each SLO
  # uses a service level indicator (SLI), which is a key performance metric,
  # to calculate how much underperformance can be tolerated before the goal
  # that you set for the SLO is not achieved.
  class ServiceLevelObjective
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of this SLO.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of this SLO.
    member name : ::String, "Name", required: true

    # **Required.**
    # The date and time that this SLO was created. When used in a raw HTTP
    # Query API, it is formatted as `yyyy-MM-dd'T'HH:mm:ss`. For example,
    # `2019-07-01T23:59:59`.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time that this SLO was most recently updated. When used in a raw
    # HTTP Query API, it is formatted as `yyyy-MM-dd'T'HH:mm:ss`. For
    # example, `2019-07-01T23:59:59`.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    member goal : AWS::ApplicationSignals::Goal, "Goal", required: true

    # The description that you created for this SLO.
    member description : ::String, "Description"

    # A structure containing information about the performance metric that
    # this SLO monitors, if this is a period-based SLO.
    member sli : AWS::ApplicationSignals::ServiceLevelIndicator, "Sli"

    # A structure containing information about the performance metric that
    # this SLO monitors, if this is a request-based SLO.
    member request_based_sli : AWS::ApplicationSignals::RequestBasedServiceLevelIndicator, "RequestBasedSli"

    # Displays whether this is a period-based SLO or a request-based SLO.
    member evaluation_type : (AWS::ApplicationSignals::EvaluationType | ::String), "EvaluationType", converter: AWS::ApplicationSignals::Converters::EvaluationType

    # Each object in this array defines the length of the look-back window
    # used to calculate one burn rate metric for this SLO. The burn rate
    # measures how fast the service is consuming the error budget, relative
    # to the attainment goal of the SLO.
    member burn_rate_configurations : ::Array(AWS::ApplicationSignals::BurnRateConfiguration), "BurnRateConfigurations"

    # Displays the SLI metric source type for this SLO. Supported types are:
    #
    # - Service operation
    # - Service dependency
    # - Service
    # - CloudWatch metric
    # - AppMonitor
    # - Canary
    member metric_source_type : (AWS::ApplicationSignals::MetricSourceType | ::String), "MetricSourceType", converter: AWS::ApplicationSignals::Converters::MetricSourceType

    # Indicates whether DevOps Agent will automatically investigate this SLO
    # when it is breached
    member auto_investigation_enabled : ::Bool, "AutoInvestigationEnabled"

    define_shape_methods
  end

  # A structure containing an SLO budget report that you have requested.
  class ServiceLevelObjectiveBudgetReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the SLO that this report is for.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the SLO that this report is for.
    member name : ::String, "Name", required: true

    # **Required.**
    # The status of this SLO, as it relates to the error budget for the
    # entire time interval.
    #
    # - `OK` means that the SLO had remaining budget above the warning
    #   threshold, as of the time that you specified in `TimeStamp`.
    # - `WARNING` means that the SLO's remaining budget was below the
    #   warning threshold, as of the time that you specified in `TimeStamp`.
    # - `BREACHED` means that the SLO's budget was exhausted, as of the time
    #   that you specified in `TimeStamp`.
    # - `INSUFFICIENT_DATA` means that the specified start and end times
    #   were before the SLO was created, or that attainment data is missing.
    member budget_status : (AWS::ApplicationSignals::ServiceLevelObjectiveBudgetStatus | ::String), "BudgetStatus", converter: AWS::ApplicationSignals::Converters::ServiceLevelObjectiveBudgetStatus, required: true

    # Displays whether this budget report is for a period-based SLO or a
    # request-based SLO.
    member evaluation_type : (AWS::ApplicationSignals::EvaluationType | ::String), "EvaluationType", converter: AWS::ApplicationSignals::Converters::EvaluationType

    # A number between 0 and 100 that represents the success percentage of
    # your application compared to the goal set by the SLO.
    #
    # If this is a period-based SLO, the number is the percentage of time
    # periods that the service has attained the SLO's attainment goal, as of
    # the time of the request.
    #
    # If this is a request-based SLO, the number is the number of successful
    # requests divided by the number of total requests, multiplied by 100,
    # during the time range that you specified in your request.
    member attainment : ::Float64, "Attainment", converter: AWS::JSON::Float64Converter

    # The total number of seconds in the error budget for the interval. This
    # field is included only if the SLO is a period-based SLO.
    member total_budget_seconds : ::Int32, "TotalBudgetSeconds"

    # The budget amount remaining before the SLO status becomes `BREACHING`,
    # at the time specified in the `Timestemp` parameter of the request. If
    # this value is negative, then the SLO is already in `BREACHING` status.
    #
    # This field is included only if the SLO is a period-based SLO.
    member budget_seconds_remaining : ::Int32, "BudgetSecondsRemaining"

    # This field is displayed only for request-based SLOs. It displays the
    # total number of failed requests that can be tolerated during the time
    # range between the start of the interval and the time stamp supplied in
    # the budget report request. It is based on the total number of requests
    # that occurred, and the percentage specified in the attainment goal. If
    # the number of failed requests matches this number or is higher, then
    # this SLO is currently breaching.
    #
    # This number can go up and down between reports with different time
    # stamps, based on both how many total requests occur.
    member total_budget_requests : ::Int32, "TotalBudgetRequests"

    # This field is displayed only for request-based SLOs. It displays the
    # number of failed requests that can be tolerated before any more
    # successful requests occur, and still have the application meet its SLO
    # goal.
    #
    # This number can go up and down between different reports, based on
    # both how many successful requests and how many failed requests occur
    # in that time.
    member budget_requests_remaining : ::Int32, "BudgetRequestsRemaining"

    # A structure that contains information about the performance metric
    # that this SLO monitors.
    member sli : AWS::ApplicationSignals::ServiceLevelIndicator, "Sli"

    member request_based_sli : AWS::ApplicationSignals::RequestBasedServiceLevelIndicator, "RequestBasedSli"

    member goal : AWS::ApplicationSignals::Goal, "Goal"

    define_shape_methods
  end

  # A structure containing information about one error that occurred during
  # a
  # [BatchGetServiceLevelObjectiveBudgetReport](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_BatchGetServiceLevelObjectiveBudgetReport.html)
  # operation.
  class ServiceLevelObjectiveBudgetReportError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the SLO that this error is related to.
    member name : ::String, "Name", required: true

    # **Required.**
    # The ARN of the SLO that this error is related to.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The error code for this error.
    member error_code : ::String, "ErrorCode", required: true

    # **Required.**
    # The message for this error.
    member error_message : ::String, "ErrorMessage", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::ServiceLevelObjectiveBudgetStatus, ServiceLevelObjectiveBudgetStatus,
    {Ok, "OK", ""},
    {Warning, "WARNING", ""},
    {Breached, "BREACHED", ""},
    {InsufficientData, "INSUFFICIENT_DATA", ""},
  )

  # A structure that contains identifying information for a service level
  # objective entity.
  class ServiceLevelObjectiveEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the service level objective.
    member slo_name : ::String, "SloName"

    # The ARN of the service level objective. The SLO must be provided with
    # ARN for cross-account access.
    member slo_arn : ::String, "SloArn"

    define_shape_methods
  end

  # A structure that contains information about one service level objective
  # (SLO) created in Application Signals.
  class ServiceLevelObjectiveSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of this service level objective.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the service level objective.
    member name : ::String, "Name", required: true

    # This is a string-to-string map. It can include the following fields.
    #
    # - `Type` designates the type of object this service level objective is
    #   for.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes"

    # If this service level objective is specific to a single operation,
    # this field displays the name of that operation.
    member operation_name : ::String, "OperationName"

    # Identifies the dependency using the `DependencyKeyAttributes` and
    # `DependencyOperationName`.
    member dependency_config : AWS::ApplicationSignals::DependencyConfig, "DependencyConfig"

    # The date and time that this service level objective was created. It is
    # expressed as the number of milliseconds since Jan 1, 1970 00:00:00
    # UTC.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Displays whether this is a period-based SLO or a request-based SLO.
    member evaluation_type : (AWS::ApplicationSignals::EvaluationType | ::String), "EvaluationType", converter: AWS::ApplicationSignals::Converters::EvaluationType

    # Displays the SLI metric source type for this SLO. Supported types are:
    #
    # - Service operation
    # - Service dependency
    # - Service
    # - CloudWatch metric
    # - AppMonitor
    # - Canary
    member metric_source_type : (AWS::ApplicationSignals::MetricSourceType | ::String), "MetricSourceType", converter: AWS::ApplicationSignals::Converters::MetricSourceType

    # Identifies the metric source for SLOs on resources other than
    # Application Signals services.
    member metric_source : AWS::ApplicationSignals::MetricSource, "MetricSource"

    # The composite SLI configuration for service-level SLOs that monitor
    # multiple operations of a service.
    member composite_sli_config : AWS::ApplicationSignals::CompositeSliConfig, "CompositeSliConfig"

    define_shape_methods
  end

  # This structure contains information about an operation discovered by
  # Application Signals. An operation is a specific function performed by a
  # service that was discovered by Application Signals, and is often an API
  # that is called by an upstream dependent.
  class ServiceOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the operation, discovered by Application Signals.
    member name : ::String, "Name", required: true

    # **Required.**
    # An array of structures that each contain information about one metric
    # associated with this service operation that was discovered by
    # Application Signals.
    member metric_references : ::Array(AWS::ApplicationSignals::MetricReference), "MetricReferences", required: true

    define_shape_methods
  end

  # A structure that contains identifying information for a service
  # operation entity.
  class ServiceOperationEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The service entity that contains this operation.
    member service : AWS::ApplicationSignals::ServiceEntity, "Service"

    # The name of the operation.
    member operation : ::String, "Operation"

    # The type of metric associated with this service operation.
    member metric_type : ::String, "MetricType"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # This request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that contains information about the current state of a
  # service, including its latest change events such as deployments and
  # other state-changing activities.
  class ServiceState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key attributes that identify this service, including Type, Name,
    # and Environment information.
    member service : ::Hash(::String, ::String), "Service", required: true

    # **Required.**
    # An array containing the most recent change events for this service,
    # such as deployments, with information about when they occurred and who
    # initiated them.
    member latest_change_events : ::Array(AWS::ApplicationSignals::ChangeEvent), "LatestChangeEvents", required: true

    # The attribute filters that were applied when retrieving this service
    # state information.
    member attribute_filters : ::Array(AWS::ApplicationSignals::AttributeFilter), "AttributeFilters"

    define_shape_methods
  end

  # This structure contains information about one of your services that was
  # discovered by Application Signals
  class ServiceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This is a string-to-string map that help identify the objects
    # discovered by Application Signals. It can include the following
    # fields.
    #
    # - `Type` designates the type of object this is.
    # - `ResourceType` specifies the type of the resource. This field is
    #   used only when the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Name` specifies the name of the object. This is used only if the
    #   value of the `Type` field is `Service`, `RemoteService`, or
    #   `AWS::Service`.
    # - `Identifier` identifies the resource objects of this resource. This
    #   is used only if the value of the `Type` field is `Resource` or
    #   `AWS::Resource`.
    # - `Environment` specifies the location where this object is hosted, or
    #   what it belongs to.
    member key_attributes : ::Hash(::String, ::String), "KeyAttributes", required: true

    # **Required.**
    # An array of structures that each contain information about one metric
    # associated with this service.
    member metric_references : ::Array(AWS::ApplicationSignals::MetricReference), "MetricReferences", required: true

    # This structure contains one or more string-to-string maps that help
    # identify this service. It can include *platform attributes*,
    # *application attributes*, and *telemetry attributes*.
    #
    # Platform attributes contain information the service's platform.
    #
    # - `PlatformType` defines the hosted-in platform.
    # - `EKS.Cluster` is the name of the Amazon EKS cluster.
    # - `K8s.Cluster` is the name of the self-hosted Kubernetes cluster.
    # - `K8s.Namespace` is the name of the Kubernetes namespace in either
    #   Amazon EKS or Kubernetes clusters.
    # - `K8s.Workload` is the name of the Kubernetes workload in either
    #   Amazon EKS or Kubernetes clusters.
    # - `K8s.Node` is the name of the Kubernetes node in either Amazon EKS
    #   or Kubernetes clusters.
    # - `K8s.Pod` is the name of the Kubernetes pod in either Amazon EKS or
    #   Kubernetes clusters.
    # - `EC2.AutoScalingGroup` is the name of the Amazon EC2 Auto Scaling
    #   group.
    # - `EC2.InstanceId` is the ID of the Amazon EC2 instance.
    # - `Host` is the name of the host, for all platform types.
    #
    # Application attributes contain information about the application.
    #
    # - `AWS.Application` is the application's name in Amazon Web Services
    #   Service Catalog AppRegistry.
    # - `AWS.Application.ARN` is the application's ARN in Amazon Web
    #   Services Service Catalog AppRegistry.
    #
    # Telemetry attributes contain telemetry information.
    #
    # - `Telemetry.SDK` is the fingerprint of the OpenTelemetry SDK version
    #   for instrumented services.
    # - `Telemetry.Agent` is the fingerprint of the agent used to collect
    #   and send telemetry data.
    # - `Telemetry.Source` Specifies the point of application where the
    #   telemetry was collected or specifies what was used for the source of
    #   telemetry data.
    member attribute_maps : ::Array(::Hash(::String, ::String)), "AttributeMaps"

    # An array of service groups that this service belongs to, based on the
    # configured grouping attributes.
    member service_groups : ::Array(AWS::ApplicationSignals::ServiceGroup), "ServiceGroups"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::Severity, Severity,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::StandardUnit, StandardUnit,
    {Microseconds, "Microseconds", ""},
    {Milliseconds, "Milliseconds", ""},
    {Seconds, "Seconds", ""},
    {Bytes, "Bytes", ""},
    {Kilobytes, "Kilobytes", ""},
    {Megabytes, "Megabytes", ""},
    {Gigabytes, "Gigabytes", ""},
    {Terabytes, "Terabytes", ""},
    {Bits, "Bits", ""},
    {Kilobits, "Kilobits", ""},
    {Megabits, "Megabits", ""},
    {Gigabits, "Gigabits", ""},
    {Terabits, "Terabits", ""},
    {Percent, "Percent", ""},
    {Count, "Count", ""},
    {BytesSecond, "Bytes/Second", ""},
    {KilobytesSecond, "Kilobytes/Second", ""},
    {MegabytesSecond, "Megabytes/Second", ""},
    {GigabytesSecond, "Gigabytes/Second", ""},
    {TerabytesSecond, "Terabytes/Second", ""},
    {BitsSecond, "Bits/Second", ""},
    {KilobitsSecond, "Kilobits/Second", ""},
    {MegabitsSecond, "Megabits/Second", ""},
    {GigabitsSecond, "Gigabits/Second", ""},
    {TerabitsSecond, "Terabits/Second", ""},
    {CountSecond, "Count/Second", ""},
    {None, "None", ""},
  )

  class StartDiscoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class StartDiscoveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A key-value pair associated with a resource. Tags can help you organize
  # and categorize your resources.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string that you can use to assign a value. The combination of tag
    # keys and values can help you organize and categorize your resources.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value for the specified tag key.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudWatch resource that you
    # want to set tags for.
    #
    # The ARN format of an Application Signals SLO is
    # `arn:aws:cloudwatch:Region:account-id:slo:slo-name`
    #
    # For more information about ARN format, see [Resource Types Defined by
    # Amazon
    # CloudWatch](https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazoncloudwatch.html#amazoncloudwatch-resources-for-iam-policies)
    # in the *Amazon Web Services General Reference*.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The list of key-value pairs to associate with the alarm.
    member tags : ::Array(AWS::ApplicationSignals::Tag), "Tags", required: true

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

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was throttled because of quota limits.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # A status event that could not be processed by the service.
  class UnprocessedStatusEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of instrumentation configuration for the unprocessed status
    # event.
    member instrumentation_type : (AWS::ApplicationSignals::InstrumentationType | ::String), "InstrumentationType", converter: AWS::ApplicationSignals::Converters::InstrumentationType, required: true

    # **Required.**
    # The telemetry signal type for the unprocessed status event.
    member signal_type : (AWS::ApplicationSignals::DynamicInstrumentationSignalType | ::String), "SignalType", converter: AWS::ApplicationSignals::Converters::DynamicInstrumentationSignalType, required: true

    # **Required.**
    # The stable hash of the instrumentation location for the unprocessed
    # event.
    member location_hash : ::String, "LocationHash", required: true

    # **Required.**
    # The status that failed to be processed.
    member status : (AWS::ApplicationSignals::InstrumentationConfigurationStatus | ::String), "Status", converter: AWS::ApplicationSignals::Converters::InstrumentationConfigurationStatus, required: true

    # **Required.**
    # The timestamp of the status event that failed to be processed.
    member time : ::Time, "Time", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The reason why this status event could not be processed, such as
    # throttling or validation errors.
    member failed_reason : (AWS::ApplicationSignals::UnprocessedStatusEventFailureReason | ::String), "FailedReason", converter: AWS::ApplicationSignals::Converters::UnprocessedStatusEventFailureReason, required: true

    define_shape_methods
  end

  # The reason an instrumentation status event could not be processed.
  #
  # - `THROTTLED` - The request exceeded allowed throughput.
  # - `INTERNAL_ERROR` - An internal server error occurred while processing
  #   the event.
  # - `VALIDATION_ERROR` - The event failed validation.
  ::AWS::Core.define_aws_enum(::AWS::ApplicationSignals::UnprocessedStatusEventFailureReason, UnprocessedStatusEventFailureReason,
    {Throttled, "THROTTLED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudWatch resource that you
    # want to delete tags from.
    #
    # The ARN format of an Application Signals SLO is
    # `arn:aws:cloudwatch:Region:account-id:slo:slo-name`
    #
    # For more information about ARN format, see [Resource Types Defined by
    # Amazon
    # CloudWatch](https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazoncloudwatch.html#amazoncloudwatch-resources-for-iam-policies)
    # in the *Amazon Web Services General Reference*.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateServiceLevelObjectiveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or name of the service level objective
    # that you want to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # An optional description for the SLO.
    member description : ::String, "Description"

    # If this SLO is a period-based SLO, this structure defines the
    # information about what performance metric this SLO will monitor.
    member sli_config : AWS::ApplicationSignals::ServiceLevelIndicatorConfig, "SliConfig"

    # If this SLO is a request-based SLO, this structure defines the
    # information about what performance metric this SLO will monitor.
    #
    # You can't specify both `SliConfig` and `RequestBasedSliConfig` in the
    # same operation.
    member request_based_sli_config : AWS::ApplicationSignals::RequestBasedServiceLevelIndicatorConfig, "RequestBasedSliConfig"

    # A structure that contains the attributes that determine the goal of
    # the SLO. This includes the time period for evaluation and the
    # attainment threshold.
    member goal : AWS::ApplicationSignals::Goal, "Goal"

    # Use this array to create *burn rates* for this SLO. Each burn rate is
    # a metric that indicates how fast the service is consuming the error
    # budget, relative to the attainment goal of the SLO.
    member burn_rate_configurations : ::Array(AWS::ApplicationSignals::BurnRateConfiguration), "BurnRateConfigurations"

    # Indicates whether DevOps Agent will automatically investigate this SLO
    # when it is breached
    member auto_investigation_enabled : ::Bool, "AutoInvestigationEnabled"

    define_shape_methods
  end

  class UpdateServiceLevelObjectiveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that contains information about the SLO that you just
    # updated.
    member slo : AWS::ApplicationSignals::ServiceLevelObjective, "Slo", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The object that defines the time length of an exclusion window.
  class Window
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unit of time for the exclusion window duration. Valid values:
    # MINUTE, HOUR, DAY, MONTH.
    member duration_unit : (AWS::ApplicationSignals::DurationUnit | ::String), "DurationUnit", converter: AWS::ApplicationSignals::Converters::DurationUnit, required: true

    # **Required.**
    # The number of time units for the exclusion window length.
    member duration : ::Int32, "Duration", required: true

    define_shape_methods
  end
end
