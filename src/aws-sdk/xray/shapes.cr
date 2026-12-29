require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::XRay
  # An alias for an edge.
  class Alias
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The canonical name of the alias.
    member name : ::String, "Name"

    # A list of names for the alias, including the canonical name.
    member names : ::Array(::String), "Names"

    # The type of the alias.
    member type_ : ::String, "Type"

    define_shape_methods
  end

  # Value of a segment annotation. Has one of three value types: Number,
  # Boolean, or String.
  module AnnotationValue
    module Readers
      define_variant_readers(
        {as_number_value, Variants::NumberValue, ::Float64},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_string_value, Variants::StringValue, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Value for a Number annotation.
      class NumberValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_number_value, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # Value for a Boolean annotation.
      class BooleanValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Value for a String annotation.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::NumberValue | Variants::BooleanValue | Variants::StringValue | Unknown

    define_variant_factories(
      {number_value, NumberValue, ::Float64},
      {boolean_value, BooleanValue, ::Bool},
      {string_value, StringValue, ::String},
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
                 when "NumberValue"  then Variants::NumberValue.new(pull)
                 when "BooleanValue" then Variants::BooleanValue.new(pull)
                 when "StringValue"  then Variants::StringValue.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AnnotationValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AnnotationValue",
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
              in Variants::NumberValue  then "NumberValue"
              in Variants::BooleanValue then "BooleanValue"
              in Variants::StringValue  then "StringValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("XRay::AnnotationValue::Unknown"))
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
        pull.read_array { arr << ::AWS::XRay::AnnotationValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::XRay::AnnotationValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::XRay::AnnotationValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::XRay::AnnotationValue.to_json(__v, json) } }
        end
      end
    end
  end

  # The service within the service graph that has anomalously high fault
  # rates.
  class AnomalousService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member service_id : AWS::XRay::ServiceId, "ServiceId"

    define_shape_methods
  end

  # A list of Availability Zones corresponding to the segments in a trace.
  class AvailabilityZoneDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a corresponding Availability Zone.
    member name : ::String, "Name"

    define_shape_methods
  end

  class BackendConnectionErrors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member timeout_count : ::Int32, "TimeoutCount"

    member connection_refused_count : ::Int32, "ConnectionRefusedCount"

    member http_code4_xx_count : ::Int32, "HTTPCode4XXCount"

    member http_code5_xx_count : ::Int32, "HTTPCode5XXCount"

    member unknown_host_count : ::Int32, "UnknownHostCount"

    member other_count : ::Int32, "OtherCount"

    define_shape_methods
  end

  class BatchGetTracesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the trace IDs of requests for which to retrieve segments.
    member trace_ids : ::Array(::String), "TraceIds", required: true

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class BatchGetTracesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Full traces for the specified requests.
    member traces : ::Array(AWS::XRay::Trace), "Traces"

    # Trace IDs of requests that haven't been processed.
    member unprocessed_trace_ids : ::Array(::String), "UnprocessedTraceIds"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class CancelTraceRetrievalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Retrieval token.
    member retrieval_token : ::String, "RetrievalToken", required: true

    define_shape_methods
  end

  class CancelTraceRetrievalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the settings for the CloudWatch Logs log groups that X-Ray
  # creates for Transaction Search.
  class CloudWatchLogsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of an AWS Key Management Service (AWS KMS) key that you create
    # and manage, in the same account and Region, used to encrypt the
    # `aws/spans` log group. Key IDs and alias ARNs are not supported.
    #
    # X-Ray applies the key only when it creates `aws/spans`. If the account
    # already has an `aws/spans` log group, X-Ray fails the request with an
    # `InvalidRequestException` and does not change the log group. To enable
    # Transaction Search with the existing log group as it is, call
    # `UpdateTraceSegmentDestination` again without `SpansLogGroupKmsKeyId`.
    # To set or change the key of the existing log group, use the CloudWatch
    # Logs `AssociateKmsKey` operation.
    #
    # You need `kms:DescribeKey` permission on the key, and the key policy
    # must allow CloudWatch Logs to use the key. For more information, see
    # [Encrypt log data in CloudWatch Logs using AWS Key Management
    # Service](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/encrypt-log-data-kms.html).
    member spans_log_group_kms_key_id : ::String, "SpansLogGroupKmsKeyId"

    define_shape_methods
  end

  class CreateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The case-sensitive name of the new group. Default is a reserved name
    # and names must be unique.
    member group_name : ::String, "GroupName", required: true

    # The filter expression defining criteria by which to group traces.
    member filter_expression : ::String, "FilterExpression"

    # The structure containing configurations related to insights.
    #
    # - The InsightsEnabled boolean can be set to true to enable insights
    #   for the new group or false to disable insights for the new group.
    # - The NotificationsEnabled boolean can be set to true to enable
    #   insights notifications for the new group. Notifications may only be
    #   enabled on a group with InsightsEnabled set to true.
    member insights_configuration : AWS::XRay::InsightsConfiguration, "InsightsConfiguration"

    # A map that contains one or more tag keys and tag values to attach to
    # an X-Ray group. For more information about ways to use tags, see
    # [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    #
    # The following restrictions apply to tags:
    #
    # - Maximum number of user-applied tags per resource: 50
    # - Maximum tag key length: 128 Unicode characters
    # - Maximum tag value length: 256 Unicode characters
    # - Valid values for key and value: a-z, A-Z, 0-9, space, and the
    #   following characters: _ . : / = + - and @
    # - Tag keys and values are case sensitive.
    # - Don't use `aws:` as a prefix for keys; it's reserved for Amazon Web
    #   Services use.
    member tags : ::Array(AWS::XRay::Tag), "Tags"

    define_shape_methods
  end

  class CreateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The group that was created. Contains the name of the group that was
    # created, the Amazon Resource Name (ARN) of the group that was
    # generated based on the group name, the filter expression, and the
    # insight configuration that was assigned to the group.
    member group : AWS::XRay::Group, "Group"

    define_shape_methods
  end

  class CreateSamplingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The rule definition.
    member sampling_rule : AWS::XRay::SamplingRule, "SamplingRule", required: true

    # A map that contains one or more tag keys and tag values to attach to
    # an X-Ray sampling rule. For more information about ways to use tags,
    # see [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    #
    # The following restrictions apply to tags:
    #
    # - Maximum number of user-applied tags per resource: 50
    # - Maximum tag key length: 128 Unicode characters
    # - Maximum tag value length: 256 Unicode characters
    # - Valid values for key and value: a-z, A-Z, 0-9, space, and the
    #   following characters: _ . : / = + - and @
    # - Tag keys and values are case sensitive.
    # - Don't use `aws:` as a prefix for keys; it's reserved for Amazon Web
    #   Services use.
    member tags : ::Array(AWS::XRay::Tag), "Tags"

    define_shape_methods
  end

  class CreateSamplingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The saved rule definition and metadata.
    member sampling_rule_record : AWS::XRay::SamplingRuleRecord, "SamplingRuleRecord"

    define_shape_methods
  end

  class DeleteGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The case-sensitive name of the group.
    member group_name : ::String, "GroupName"

    # The ARN of the group that was generated on creation.
    member group_arn : ::String, "GroupARN"

    define_shape_methods
  end

  class DeleteGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the resource policy to delete.
    member policy_name : ::String, "PolicyName", required: true

    # Specifies a specific policy revision to delete. Provide a
    # `PolicyRevisionId` to ensure an atomic delete operation. If the
    # provided revision id does not match the latest policy revision id, an
    # `InvalidPolicyRevisionIdException` exception is returned.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSamplingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the sampling rule. Specify a rule by either name or ARN,
    # but not both.
    member rule_name : ::String, "RuleName"

    # The ARN of the sampling rule. Specify a rule by either name or ARN,
    # but not both.
    member rule_arn : ::String, "RuleARN"

    define_shape_methods
  end

  class DeleteSamplingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deleted rule definition and metadata.
    member sampling_rule_record : AWS::XRay::SamplingRuleRecord, "SamplingRuleRecord"

    define_shape_methods
  end

  # Information about a connection between two services. An edge can be a
  # synchronous connection, such as typical call between client and service,
  # or an asynchronous link, such as a Lambda function which retrieves an
  # event from an SNS queue.
  class Edge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier of the edge. Unique within a service map.
    member reference_id : ::Int32, "ReferenceId"

    # The start time of the first segment on the edge.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the last segment on the edge.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Response statistics for segments on the edge.
    member summary_statistics : AWS::XRay::EdgeStatistics, "SummaryStatistics"

    # A histogram that maps the spread of client response times on an edge.
    # Only populated for synchronous edges.
    member response_time_histogram : ::Array(AWS::XRay::HistogramEntry), "ResponseTimeHistogram"

    # Aliases for the edge.
    member aliases : ::Array(AWS::XRay::Alias), "Aliases"

    # Describes an asynchronous connection, with a value of `link`.
    member edge_type : ::String, "EdgeType"

    # A histogram that maps the spread of event age when received by
    # consumers. Age is calculated each time an event is received. Only
    # populated when *EdgeType* is `link`.
    member received_event_age_histogram : ::Array(AWS::XRay::HistogramEntry), "ReceivedEventAgeHistogram"

    define_shape_methods
  end

  # Response statistics for an edge.
  class EdgeStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of requests that completed with a 2xx Success status code.
    member ok_count : ::Int64, "OkCount"

    # Information about requests that failed with a 4xx Client Error status
    # code.
    member error_statistics : AWS::XRay::ErrorStatistics, "ErrorStatistics"

    # Information about requests that failed with a 5xx Server Error status
    # code.
    member fault_statistics : AWS::XRay::FaultStatistics, "FaultStatistics"

    # The total number of completed requests.
    member total_count : ::Int64, "TotalCount"

    # The aggregate response time of completed requests.
    member total_response_time : ::Float64, "TotalResponseTime", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # A configuration document that specifies encryption configuration
  # settings.
  class EncryptionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the KMS key used for encryption, if applicable.
    member key_id : ::String, "KeyId"

    # The encryption status. While the status is `UPDATING`, X-Ray may
    # encrypt data with a combination of the new and old settings.
    member status : (AWS::XRay::EncryptionStatus | ::String), "Status", converter: AWS::XRay::Converters::EncryptionStatus

    # The type of encryption. Set to `KMS` for encryption with KMS keys. Set
    # to `NONE` for default encryption.
    member type_ : (AWS::XRay::EncryptionType | ::String), "Type", converter: AWS::XRay::Converters::EncryptionType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::XRay::EncryptionStatus, EncryptionStatus,
    {Updating, "UPDATING", ""},
    {Active, "ACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::XRay::EncryptionType, EncryptionType,
    {None, "NONE", ""},
    {Kms, "KMS", ""},
  )

  # The root cause of a trace summary error.
  class ErrorRootCause
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of services corresponding to an error. A service identifies a
    # segment and it contains a name, account ID, type, and inferred flag.
    member services : ::Array(AWS::XRay::ErrorRootCauseService), "Services"

    # A flag that denotes that the root cause impacts the trace client.
    member client_impacting : ::Bool, "ClientImpacting"

    define_shape_methods
  end

  # A collection of segments and corresponding subsegments associated to a
  # trace summary error.
  class ErrorRootCauseEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the entity.
    member name : ::String, "Name"

    # The types and messages of the exceptions.
    member exceptions : ::Array(AWS::XRay::RootCauseException), "Exceptions"

    # A flag that denotes a remote subsegment.
    member remote : ::Bool, "Remote"

    define_shape_methods
  end

  # A collection of fields identifying the services in a trace summary
  # error.
  class ErrorRootCauseService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service name.
    member name : ::String, "Name"

    # A collection of associated service names.
    member names : ::Array(::String), "Names"

    # The type associated to the service.
    member type_ : ::String, "Type"

    # The account ID associated to the service.
    member account_id : ::String, "AccountId"

    # The path of root cause entities found on the service.
    member entity_path : ::Array(AWS::XRay::ErrorRootCauseEntity), "EntityPath"

    # A Boolean value indicating if the service is inferred from the trace.
    member inferred : ::Bool, "Inferred"

    define_shape_methods
  end

  # Information about requests that failed with a 4xx Client Error status
  # code.
  class ErrorStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of requests that failed with a 429 throttling status code.
    member throttle_count : ::Int64, "ThrottleCount"

    # The number of requests that failed with untracked 4xx Client Error
    # status codes.
    member other_count : ::Int64, "OtherCount"

    # The total number of requests that failed with a 4xx Client Error
    # status code.
    member total_count : ::Int64, "TotalCount"

    define_shape_methods
  end

  # The root cause information for a trace summary fault.
  class FaultRootCause
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of corresponding services. A service identifies a segment and
    # it contains a name, account ID, type, and inferred flag.
    member services : ::Array(AWS::XRay::FaultRootCauseService), "Services"

    # A flag that denotes that the root cause impacts the trace client.
    member client_impacting : ::Bool, "ClientImpacting"

    define_shape_methods
  end

  # A collection of segments and corresponding subsegments associated to a
  # trace summary fault error.
  class FaultRootCauseEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the entity.
    member name : ::String, "Name"

    # The types and messages of the exceptions.
    member exceptions : ::Array(AWS::XRay::RootCauseException), "Exceptions"

    # A flag that denotes a remote subsegment.
    member remote : ::Bool, "Remote"

    define_shape_methods
  end

  # A collection of fields identifying the services in a trace summary
  # fault.
  class FaultRootCauseService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service name.
    member name : ::String, "Name"

    # A collection of associated service names.
    member names : ::Array(::String), "Names"

    # The type associated to the service.
    member type_ : ::String, "Type"

    # The account ID associated to the service.
    member account_id : ::String, "AccountId"

    # The path of root cause entities found on the service.
    member entity_path : ::Array(AWS::XRay::FaultRootCauseEntity), "EntityPath"

    # A Boolean value indicating if the service is inferred from the trace.
    member inferred : ::Bool, "Inferred"

    define_shape_methods
  end

  # Information about requests that failed with a 5xx Server Error status
  # code.
  class FaultStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of requests that failed with untracked 5xx Server Error
    # status codes.
    member other_count : ::Int64, "OtherCount"

    # The total number of requests that failed with a 5xx Server Error
    # status code.
    member total_count : ::Int64, "TotalCount"

    define_shape_methods
  end

  # The predicted high and low fault count. This is used to determine if a
  # service has become anomalous and if an insight should be created.
  class ForecastStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The upper limit of fault counts for a service.
    member fault_count_high : ::Int64, "FaultCountHigh"

    # The lower limit of fault counts for a service.
    member fault_count_low : ::Int64, "FaultCountLow"

    define_shape_methods
  end

  class GetEncryptionConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetEncryptionConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The encryption configuration document.
    member encryption_config : AWS::XRay::EncryptionConfig, "EncryptionConfig"

    define_shape_methods
  end

  class GetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The case-sensitive name of the group.
    member group_name : ::String, "GroupName"

    # The ARN of the group that was generated on creation.
    member group_arn : ::String, "GroupARN"

    define_shape_methods
  end

  class GetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The group that was requested. Contains the name of the group, the ARN
    # of the group, the filter expression, and the insight configuration
    # assigned to the group.
    member group : AWS::XRay::Group, "Group"

    define_shape_methods
  end

  class GetGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The collection of all active groups.
    member groups : ::Array(AWS::XRay::GroupSummary), "Groups"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetIndexingRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify the pagination token returned by a previous request to
    # retrieve the next page of indexes.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetIndexingRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieves all indexing rules.
    member indexing_rules : ::Array(AWS::XRay::IndexingRule), "IndexingRules"

    # Specify the pagination token returned by a previous request to
    # retrieve the next page of indexes.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetInsightEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The insight's unique identifier. Use the GetInsightSummaries action to
    # retrieve an InsightId.
    member insight_id : ::String, "InsightId", required: true

    # Used to retrieve at most the specified value of events.
    member max_results : ::Int32, "MaxResults"

    # Specify the pagination token returned by a previous request to
    # retrieve the next page of events.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetInsightEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A detailed description of the event. This includes the time of the
    # event, client and root cause impact statistics, and the top anomalous
    # service at the time of the event.
    member insight_events : ::Array(AWS::XRay::InsightEvent), "InsightEvents"

    # Use this token to retrieve the next page of insight events.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetInsightImpactGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The insight's unique identifier. Use the GetInsightSummaries action to
    # retrieve an InsightId.
    member insight_id : ::String, "InsightId", required: true

    # **Required.**
    # The estimated start time of the insight, in Unix time seconds. The
    # StartTime is inclusive of the value provided and can't be more than 30
    # days old.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The estimated end time of the insight, in Unix time seconds. The
    # EndTime is exclusive of the value provided. The time range between the
    # start time and end time can't be more than six hours.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Specify the pagination token returned by a previous request to
    # retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetInsightImpactGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The insight's unique identifier.
    member insight_id : ::String, "InsightId"

    # The provided start time.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The provided end time.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The time, in Unix seconds, at which the service graph started.
    member service_graph_start_time : ::Time, "ServiceGraphStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time, in Unix seconds, at which the service graph ended.
    member service_graph_end_time : ::Time, "ServiceGraphEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services instrumented services related to the insight.
    member services : ::Array(AWS::XRay::InsightImpactGraphService), "Services"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetInsightRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The insight's unique identifier. Use the GetInsightSummaries action to
    # retrieve an InsightId.
    member insight_id : ::String, "InsightId", required: true

    define_shape_methods
  end

  class GetInsightResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary information of an insight.
    member insight : AWS::XRay::Insight, "Insight"

    define_shape_methods
  end

  class GetInsightSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of insight states.
    member states : ::Array((AWS::XRay::InsightState | ::String)), "States", converter: ::JSON::ArrayConverter(AWS::XRay::Converters::InsightState)

    # The Amazon Resource Name (ARN) of the group. Required if the GroupName
    # isn't provided.
    member group_arn : ::String, "GroupARN"

    # The name of the group. Required if the GroupARN isn't provided.
    member group_name : ::String, "GroupName"

    # **Required.**
    # The beginning of the time frame in which the insights started. The
    # start time can't be more than 30 days old.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time frame in which the insights ended. The end time
    # can't be more than 30 days old.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The maximum number of results to display.
    member max_results : ::Int32, "MaxResults"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetInsightSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary of each insight within the group matching the provided
    # filters. The summary contains the InsightID, start and end time, the
    # root cause service, the root cause and client impact statistics, the
    # top anomalous services, and the status of the insight.
    member insight_summaries : ::Array(AWS::XRay::InsightSummary), "InsightSummaries"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetRetrievedTracesGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Retrieval token.
    member retrieval_token : ::String, "RetrievalToken", required: true

    # Specify the pagination token returned by a previous request to
    # retrieve the next page of indexes.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetRetrievedTracesGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status of the retrieval.
    member retrieval_status : (AWS::XRay::RetrievalStatus | ::String), "RetrievalStatus", converter: AWS::XRay::Converters::RetrievalStatus

    # Retrieved services.
    member services : ::Array(AWS::XRay::RetrievedService), "Services"

    # Specify the pagination token returned by a previous request to
    # retrieve the next page of indexes.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetSamplingRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetSamplingRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Rule definitions and metadata.
    member sampling_rule_records : ::Array(AWS::XRay::SamplingRuleRecord), "SamplingRuleRecords"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetSamplingStatisticSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetSamplingStatisticSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the number of requests instrumented for each
    # sampling rule.
    member sampling_statistic_summaries : ::Array(AWS::XRay::SamplingStatisticSummary), "SamplingStatisticSummaries"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetSamplingTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about rules that the service is using to sample requests.
    member sampling_statistics_documents : ::Array(AWS::XRay::SamplingStatisticsDocument), "SamplingStatisticsDocuments", required: true

    # Information about rules that the service is using to boost sampling
    # rate.
    member sampling_boost_statistics_documents : ::Array(AWS::XRay::SamplingBoostStatisticsDocument), "SamplingBoostStatisticsDocuments"

    define_shape_methods
  end

  class GetSamplingTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Updated rules that the service should use to sample requests.
    member sampling_target_documents : ::Array(AWS::XRay::SamplingTargetDocument), "SamplingTargetDocuments"

    # The last time a user changed the sampling rule configuration. If the
    # sampling rule configuration changed since the service last retrieved
    # it, the service should call
    # [GetSamplingRules](https://docs.aws.amazon.com/xray/latest/api/API_GetSamplingRules.html)
    # to get the latest version.
    member last_rule_modification : ::Time, "LastRuleModification", converter: AWS::JSON::EpochSecondsConverter

    # Information about
    # [SamplingStatisticsDocument](https://docs.aws.amazon.com/xray/latest/api/API_SamplingStatisticsDocument.html)
    # that X-Ray could not process.
    member unprocessed_statistics : ::Array(AWS::XRay::UnprocessedStatistics), "UnprocessedStatistics"

    # Information about
    # [SamplingBoostStatisticsDocument](https://docs.aws.amazon.com/xray/latest/api/API_SamplingBoostStatisticsDocument.html)
    # that X-Ray could not process.
    member unprocessed_boost_statistics : ::Array(AWS::XRay::UnprocessedStatistics), "UnprocessedBoostStatistics"

    define_shape_methods
  end

  class GetServiceGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time frame for which to generate a graph.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the timeframe for which to generate a graph.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of a group based on which you want to generate a graph.
    member group_name : ::String, "GroupName"

    # The Amazon Resource Name (ARN) of a group based on which you want to
    # generate a graph.
    member group_arn : ::String, "GroupARN"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetServiceGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start of the time frame for which the graph was generated.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time frame for which the graph was generated.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The services that have processed a traced request during the specified
    # time frame.
    member services : ::Array(AWS::XRay::Service), "Services"

    # A flag indicating whether the group's filter expression has been
    # consistent, or if the returned service graph may show traces from an
    # older version of the group's filter expression.
    member contains_old_group_versions : ::Bool, "ContainsOldGroupVersions", default: false

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetTimeSeriesServiceStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time frame for which to aggregate statistics.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time frame for which to aggregate statistics.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The case-sensitive name of the group for which to pull statistics
    # from.
    member group_name : ::String, "GroupName"

    # The Amazon Resource Name (ARN) of the group for which to pull
    # statistics from.
    member group_arn : ::String, "GroupARN"

    # A filter expression defining entities that will be aggregated for
    # statistics. Supports ID, service, and edge functions. If no selector
    # expression is specified, edge statistics are returned.
    member entity_selector_expression : ::String, "EntitySelectorExpression"

    # Aggregation period in seconds.
    member period : ::Int32, "Period"

    # The forecasted high and low fault count values. Forecast enabled
    # requests require the EntitySelectorExpression ID be provided.
    member forecast_statistics : ::Bool, "ForecastStatistics"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetTimeSeriesServiceStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The collection of statistics.
    member time_series_service_statistics : ::Array(AWS::XRay::TimeSeriesServiceStatistics), "TimeSeriesServiceStatistics"

    # A flag indicating whether or not a group's filter expression has been
    # consistent, or if a returned aggregation might show statistics from an
    # older version of the group's filter expression.
    member contains_old_group_versions : ::Bool, "ContainsOldGroupVersions", default: false

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetTraceGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Trace IDs of requests for which to generate a service graph.
    member trace_ids : ::Array(::String), "TraceIds", required: true

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetTraceGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The services that have processed one of the specified requests.
    member services : ::Array(AWS::XRay::Service), "Services"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetTraceSegmentDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetTraceSegmentDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieves the current destination.
    member destination : (AWS::XRay::TraceSegmentDestination | ::String), "Destination", converter: AWS::XRay::Converters::TraceSegmentDestination

    # Status of the retrieval.
    member status : (AWS::XRay::TraceSegmentDestinationStatus | ::String), "Status", converter: AWS::XRay::Converters::TraceSegmentDestinationStatus

    define_shape_methods
  end

  class GetTraceSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time frame for which to retrieve traces.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time frame for which to retrieve traces.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Query trace summaries by TraceId (trace start time), Event (trace
    # update time), or Service (trace segment end time).
    member time_range_type : (AWS::XRay::TimeRangeType | ::String), "TimeRangeType", converter: AWS::XRay::Converters::TimeRangeType

    # Set to `true` to get summaries for only a subset of available traces.
    member sampling : ::Bool, "Sampling"

    # A parameter to indicate whether to enable sampling on trace summaries.
    # Input parameters are Name and Value.
    member sampling_strategy : AWS::XRay::SamplingStrategy, "SamplingStrategy"

    # Specify a filter expression to retrieve trace summaries for services
    # or requests that meet certain requirements.
    member filter_expression : ::String, "FilterExpression"

    # Specify the pagination token returned by a previous request to
    # retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetTraceSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Trace IDs and annotations for traces that were found in the specified
    # time frame.
    member trace_summaries : ::Array(AWS::XRay::TraceSummary), "TraceSummaries"

    # The start time of this page of results.
    member approximate_time : ::Time, "ApproximateTime", converter: AWS::JSON::EpochSecondsConverter

    # The total number of traces processed, including traces that did not
    # match the specified filter expression.
    member traces_processed_count : ::Int64, "TracesProcessedCount"

    # If the requested time frame contained more than one page of results,
    # you can use this token to retrieve the next page. The first page
    # contains the most recent results, closest to the end of the time
    # frame.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The relation between two services.
  class GraphLink
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Relationship of a trace to the corresponding service.
    member reference_type : ::String, "ReferenceType"

    # Source trace of a link relationship.
    member source_trace_id : ::String, "SourceTraceId"

    # Destination traces of a link relationship.
    member destination_trace_ids : ::Array(::String), "DestinationTraceIds"

    define_shape_methods
  end

  # Details and metadata for a group.
  class Group
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique case-sensitive name of the group.
    member group_name : ::String, "GroupName"

    # The Amazon Resource Name (ARN) of the group generated based on the
    # GroupName.
    member group_arn : ::String, "GroupARN"

    # The filter expression defining the parameters to include traces.
    member filter_expression : ::String, "FilterExpression"

    # The structure containing configurations related to insights.
    #
    # - The InsightsEnabled boolean can be set to true to enable insights
    #   for the group or false to disable insights for the group.
    # - The NotificationsEnabled boolean can be set to true to enable
    #   insights notifications through Amazon EventBridge for the group.
    member insights_configuration : AWS::XRay::InsightsConfiguration, "InsightsConfiguration"

    define_shape_methods
  end

  # Details for a group without metadata.
  class GroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique case-sensitive name of the group.
    member group_name : ::String, "GroupName"

    # The ARN of the group generated based on the GroupName.
    member group_arn : ::String, "GroupARN"

    # The filter expression defining the parameters to include traces.
    member filter_expression : ::String, "FilterExpression"

    # The structure containing configurations related to insights.
    #
    # - The InsightsEnabled boolean can be set to true to enable insights
    #   for the group or false to disable insights for the group.
    # - The NotificationsEnabled boolean can be set to true to enable
    #   insights notifications. Notifications can only be enabled on a group
    #   with InsightsEnabled set to true.
    member insights_configuration : AWS::XRay::InsightsConfiguration, "InsightsConfiguration"

    define_shape_methods
  end

  # An entry in a histogram for a statistic. A histogram maps the range of
  # observed values on the X axis, and the prevalence of each value on the Y
  # axis.
  class HistogramEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value of the entry.
    member value : ::Float64, "Value", default: 0.0, converter: AWS::JSON::Float64Converter

    # The prevalence of the entry.
    member count : ::Int32, "Count", default: 0

    define_shape_methods
  end

  # Information about an HTTP request.
  class Http
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request URL.
    member http_url : ::String, "HttpURL"

    # The response status.
    member http_status : ::Int32, "HttpStatus"

    # The request method.
    member http_method : ::String, "HttpMethod"

    # The request's user agent string.
    member user_agent : ::String, "UserAgent"

    # The IP address of the requestor.
    member client_ip : ::String, "ClientIp"

    define_shape_methods
  end

  # Rule used to determine the server-side sampling rate for spans ingested
  # through the CloudWatchLogs destination and indexed by X-Ray.
  class IndexingRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the indexing rule.
    member name : ::String, "Name"

    # Displays when the rule was last modified, in Unix time seconds.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The indexing rule.
    member rule : AWS::XRay::IndexingRuleValue::Type, "Rule", converter: AWS::XRay::IndexingRuleValue

    define_shape_methods
  end

  # The indexing rule configuration.
  module IndexingRuleValue
    module Readers
      define_variant_readers(
        {as_probabilistic, Variants::Probabilistic, AWS::XRay::ProbabilisticRuleValue},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Indexing rule configuration that is used to probabilistically sample
      # traceIds.
      class Probabilistic
        getter value : AWS::XRay::ProbabilisticRuleValue

        def initialize(@value : AWS::XRay::ProbabilisticRuleValue)
        end

        include Readers
        override_variant_reader(as_probabilistic, AWS::XRay::ProbabilisticRuleValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::XRay::ProbabilisticRuleValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Probabilistic | Unknown

    define_variant_factories(
      {probabilistic, Probabilistic, AWS::XRay::ProbabilisticRuleValue},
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
                 when "Probabilistic" then Variants::Probabilistic.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IndexingRuleValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IndexingRuleValue",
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
              in Variants::Probabilistic then "Probabilistic"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("XRay::IndexingRuleValue::Unknown"))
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
        pull.read_array { arr << ::AWS::XRay::IndexingRuleValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::XRay::IndexingRuleValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::XRay::IndexingRuleValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::XRay::IndexingRuleValue.to_json(__v, json) } }
        end
      end
    end
  end

  # Update to an indexing rule.
  module IndexingRuleValueUpdate
    module Readers
      define_variant_readers(
        {as_probabilistic, Variants::Probabilistic, AWS::XRay::ProbabilisticRuleValueUpdate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Indexing rule configuration that is used to probabilistically sample
      # traceIds.
      class Probabilistic
        getter value : AWS::XRay::ProbabilisticRuleValueUpdate

        def initialize(@value : AWS::XRay::ProbabilisticRuleValueUpdate)
        end

        include Readers
        override_variant_reader(as_probabilistic, AWS::XRay::ProbabilisticRuleValueUpdate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::XRay::ProbabilisticRuleValueUpdate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Probabilistic | Unknown

    define_variant_factories(
      {probabilistic, Probabilistic, AWS::XRay::ProbabilisticRuleValueUpdate},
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
                 when "Probabilistic" then Variants::Probabilistic.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IndexingRuleValueUpdate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IndexingRuleValueUpdate",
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
              in Variants::Probabilistic then "Probabilistic"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("XRay::IndexingRuleValueUpdate::Unknown"))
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
        pull.read_array { arr << ::AWS::XRay::IndexingRuleValueUpdate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::XRay::IndexingRuleValueUpdate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::XRay::IndexingRuleValueUpdate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::XRay::IndexingRuleValueUpdate.to_json(__v, json) } }
        end
      end
    end
  end

  # When fault rates go outside of the expected range, X-Ray creates an
  # insight. Insights tracks emergent issues within your applications.
  class Insight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The insights unique identifier.
    member insight_id : ::String, "InsightId"

    # The Amazon Resource Name (ARN) of the group that the insight belongs
    # to.
    member group_arn : ::String, "GroupARN"

    # The name of the group that the insight belongs to.
    member group_name : ::String, "GroupName"

    member root_cause_service_id : AWS::XRay::ServiceId, "RootCauseServiceId"

    # The categories that label and describe the type of insight.
    member categories : ::Array((AWS::XRay::InsightCategory | ::String)), "Categories", converter: ::JSON::ArrayConverter(AWS::XRay::Converters::InsightCategory)

    # The current state of the insight.
    member state : (AWS::XRay::InsightState | ::String), "State", converter: AWS::XRay::Converters::InsightState

    # The time, in Unix seconds, at which the insight began.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time, in Unix seconds, at which the insight ended.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # A brief description of the insight.
    member summary : ::String, "Summary"

    # The impact statistics of the client side service. This includes the
    # number of requests to the client service and whether the requests were
    # faults or okay.
    member client_request_impact_statistics : AWS::XRay::RequestImpactStatistics, "ClientRequestImpactStatistics"

    # The impact statistics of the root cause service. This includes the
    # number of requests to the client service and whether the requests were
    # faults or okay.
    member root_cause_service_request_impact_statistics : AWS::XRay::RequestImpactStatistics, "RootCauseServiceRequestImpactStatistics"

    # The service within the insight that is most impacted by the incident.
    member top_anomalous_services : ::Array(AWS::XRay::AnomalousService), "TopAnomalousServices"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::XRay::InsightCategory, InsightCategory,
    {Fault, "FAULT", ""},
  )

  # X-Ray reevaluates insights periodically until they are resolved, and
  # records each intermediate state in an event. You can review incident
  # events in the Impact Timeline on the Inspect page in the X-Ray console.
  class InsightEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A brief description of the event.
    member summary : ::String, "Summary"

    # The time, in Unix seconds, at which the event was recorded.
    member event_time : ::Time, "EventTime", converter: AWS::JSON::EpochSecondsConverter

    # The impact statistics of the client side service. This includes the
    # number of requests to the client service and whether the requests were
    # faults or okay.
    member client_request_impact_statistics : AWS::XRay::RequestImpactStatistics, "ClientRequestImpactStatistics"

    # The impact statistics of the root cause service. This includes the
    # number of requests to the client service and whether the requests were
    # faults or okay.
    member root_cause_service_request_impact_statistics : AWS::XRay::RequestImpactStatistics, "RootCauseServiceRequestImpactStatistics"

    # The service during the event that is most impacted by the incident.
    member top_anomalous_services : ::Array(AWS::XRay::AnomalousService), "TopAnomalousServices"

    define_shape_methods
  end

  # The connection between two service in an insight impact graph.
  class InsightImpactGraphEdge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier of the edge. Unique within a service map.
    member reference_id : ::Int32, "ReferenceId"

    define_shape_methods
  end

  # Information about an application that processed requests, users that
  # made requests, or downstream services, resources, and applications that
  # an application used.
  class InsightImpactGraphService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier for the service. Unique within the service map.
    member reference_id : ::Int32, "ReferenceId"

    # Identifier for the service. Unique within the service map.
    #
    # - Amazon Web Services Resource - The type of an Amazon Web Services
    #   resource. For example, AWS::EC2::Instance for an application running
    #   on Amazon EC2 or AWS::DynamoDB::Table for an Amazon DynamoDB table
    #   that the application used.
    # - Amazon Web Services Service - The type of an Amazon Web Services
    #   service. For example, AWS::DynamoDB for downstream calls to Amazon
    #   DynamoDB that didn't target a specific table.
    # - Amazon Web Services Service - The type of an Amazon Web Services
    #   service. For example, AWS::DynamoDB for downstream calls to Amazon
    #   DynamoDB that didn't target a specific table.
    # - remote - A downstream service of indeterminate type.
    member type_ : ::String, "Type"

    # The canonical name of the service.
    member name : ::String, "Name"

    # A list of names for the service, including the canonical name.
    member names : ::Array(::String), "Names"

    # Identifier of the Amazon Web Services account in which the service
    # runs.
    member account_id : ::String, "AccountId"

    # Connections to downstream services.
    member edges : ::Array(AWS::XRay::InsightImpactGraphEdge), "Edges"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::XRay::InsightState, InsightState,
    {Active, "ACTIVE", ""},
    {Closed, "CLOSED", ""},
  )

  # Information that describes an insight.
  class InsightSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The insights unique identifier.
    member insight_id : ::String, "InsightId"

    # The Amazon Resource Name (ARN) of the group that the insight belongs
    # to.
    member group_arn : ::String, "GroupARN"

    # The name of the group that the insight belongs to.
    member group_name : ::String, "GroupName"

    member root_cause_service_id : AWS::XRay::ServiceId, "RootCauseServiceId"

    # Categories The categories that label and describe the type of insight.
    member categories : ::Array((AWS::XRay::InsightCategory | ::String)), "Categories", converter: ::JSON::ArrayConverter(AWS::XRay::Converters::InsightCategory)

    # The current state of the insight.
    member state : (AWS::XRay::InsightState | ::String), "State", converter: AWS::XRay::Converters::InsightState

    # The time, in Unix seconds, at which the insight began.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time, in Unix seconds, at which the insight ended.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # A brief description of the insight.
    member summary : ::String, "Summary"

    # The impact statistics of the client side service. This includes the
    # number of requests to the client service and whether the requests were
    # faults or okay.
    member client_request_impact_statistics : AWS::XRay::RequestImpactStatistics, "ClientRequestImpactStatistics"

    # The impact statistics of the root cause service. This includes the
    # number of requests to the client service and whether the requests were
    # faults or okay.
    member root_cause_service_request_impact_statistics : AWS::XRay::RequestImpactStatistics, "RootCauseServiceRequestImpactStatistics"

    # The service within the insight that is most impacted by the incident.
    member top_anomalous_services : ::Array(AWS::XRay::AnomalousService), "TopAnomalousServices"

    # The time, in Unix seconds, that the insight was last updated.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The structure containing configurations related to insights.
  class InsightsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Set the InsightsEnabled value to true to enable insights or false to
    # disable insights.
    member insights_enabled : ::Bool, "InsightsEnabled"

    # Set the NotificationsEnabled value to true to enable insights
    # notifications. Notifications can only be enabled on a group with
    # InsightsEnabled set to true.
    member notifications_enabled : ::Bool, "NotificationsEnabled"

    define_shape_methods
  end

  # A list of EC2 instance IDs corresponding to the segments in a trace.
  class InstanceIdDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a corresponding EC2 instance.
    member id : ::String, "Id"

    define_shape_methods
  end

  struct InvalidPolicyRevisionIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A policy revision id was provided which does not match the latest policy
  # revision. This exception is also if a policy revision id of 0 is
  # provided via `PutResourcePolicy` and a policy with the same name already
  # exists.
  class InvalidPolicyRevisionIdException < ServiceError
    json_error InvalidPolicyRevisionIdExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request is missing required parameters or has invalid parameters.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  class ListResourcePoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Not currently supported.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourcePoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of resource policies in the target Amazon Web Services
    # account.
    member resource_policies : ::Array(AWS::XRay::ResourcePolicy), "ResourcePolicies"

    # Pagination token. Not currently supported.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRetrievedTracesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Retrieval token.
    member retrieval_token : ::String, "RetrievalToken", required: true

    # Format of the requested traces.
    member trace_format : (AWS::XRay::TraceFormatType | ::String), "TraceFormat", converter: AWS::XRay::Converters::TraceFormatType

    # Specify the pagination token returned by a previous request to
    # retrieve the next page of indexes.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRetrievedTracesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status of the retrieval.
    member retrieval_status : (AWS::XRay::RetrievalStatus | ::String), "RetrievalStatus", converter: AWS::XRay::Converters::RetrievalStatus

    # Format of the requested traces.
    member trace_format : (AWS::XRay::TraceFormatType | ::String), "TraceFormat", converter: AWS::XRay::Converters::TraceFormatType

    # Full traces for the specified requests.
    member traces : ::Array(AWS::XRay::RetrievedTrace), "Traces"

    # Specify the pagination token returned by a previous request to
    # retrieve the next page of indexes.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Number (ARN) of an X-Ray group or sampling rule.
    member resource_arn : ::String, "ResourceARN", required: true

    # A pagination token. If multiple pages of results are returned, use the
    # `NextToken` value returned with the current page of results as the
    # value of this parameter to get the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags, as key and value pairs, that is associated with the
    # specified X-Ray group or sampling rule.
    member tags : ::Array(AWS::XRay::Tag), "Tags"

    # A pagination token. If multiple pages of results are returned, use the
    # `NextToken` value returned with the current page of results to get the
    # next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct LockoutPreventionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The provided resource policy would prevent the caller of this request
  # from calling PutResourcePolicy in the future.
  class LockoutPreventionException < ServiceError
    json_error LockoutPreventionExceptionPayload, message: message, message_key: "Message"
  end

  struct MalformedPolicyDocumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Invalid policy document provided in request.
  class MalformedPolicyDocumentException < ServiceError
    json_error MalformedPolicyDocumentExceptionPayload, message: message, message_key: "Message"
  end

  struct PolicyCountLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exceeded the maximum number of resource policies for a target Amazon Web
  # Services account.
  class PolicyCountLimitExceededException < ServiceError
    json_error PolicyCountLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct PolicySizeLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exceeded the maximum size for a resource policy.
  class PolicySizeLimitExceededException < ServiceError
    json_error PolicySizeLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # The indexing rule configuration for probabilistic sampling.
  class ProbabilisticRuleValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configured sampling percentage of traceIds. Note that sampling can be
    # subject to limits to ensure completeness of data.
    member desired_sampling_percentage : ::Float64, "DesiredSamplingPercentage", converter: AWS::JSON::Float64Converter, required: true

    # Applied sampling percentage of traceIds.
    member actual_sampling_percentage : ::Float64, "ActualSamplingPercentage", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Update to the indexing rule configuration for probabilistic sampling.
  class ProbabilisticRuleValueUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configured sampling percentage of traceIds. Note that sampling can be
    # subject to limits to ensure completeness of data.
    member desired_sampling_percentage : ::Float64, "DesiredSamplingPercentage", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  class PutEncryptionConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An Amazon Web Services KMS key in one of the following formats:
    #
    # - **Alias** - The name of the key. For example, `alias/MyKey`.
    # - **Key ID** - The KMS key ID of the key. For example,
    #   `ae4aa6d49-a4d8-9df9-a475-4ff6d7898456`. Amazon Web Services X-Ray
    #   does not support asymmetric KMS keys.
    # - **ARN** - The full Amazon Resource Name of the key ID or alias. For
    #   example,
    #   `arn:aws:kms:us-east-2:123456789012:key/ae4aa6d49-a4d8-9df9-a475-4ff6d7898456`.
    #   Use this format to specify a key in a different account.
    #
    # Omit this key if you set `Type` to `NONE`.
    member key_id : ::String, "KeyId"

    # **Required.**
    # The type of encryption. Set to `KMS` to use your own key for
    # encryption. Set to `NONE` for default encryption.
    member type_ : (AWS::XRay::EncryptionType | ::String), "Type", converter: AWS::XRay::Converters::EncryptionType, required: true

    define_shape_methods
  end

  class PutEncryptionConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new encryption configuration.
    member encryption_config : AWS::XRay::EncryptionConfig, "EncryptionConfig"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the resource policy. Must be unique within a specific
    # Amazon Web Services account.
    member policy_name : ::String, "PolicyName", required: true

    # **Required.**
    # The resource policy document, which can be up to 5kb in size.
    member policy_document : ::String, "PolicyDocument", required: true

    # Specifies a specific policy revision, to ensure an atomic create
    # operation. By default the resource policy is created if it does not
    # exist, or updated with an incremented revision id. The revision id is
    # unique to each policy in the account.
    #
    # If the policy revision id does not match the latest revision id, the
    # operation will fail with an `InvalidPolicyRevisionIdException`
    # exception. You can also provide a `PolicyRevisionId` of 0. In this
    # case, the operation will fail with an
    # `InvalidPolicyRevisionIdException` exception if a resource policy with
    # the same name already exists.
    member policy_revision_id : ::String, "PolicyRevisionId"

    # A flag to indicate whether to bypass the resource policy lockout
    # safety check.
    #
    # **Important:**
    #
    # Setting this value to true increases the risk that the policy becomes
    # unmanageable. Do not set this value to true indiscriminately.
    #
    # Use this parameter only when you include a policy in the request and
    # you intend to prevent the principal that is making the request from
    # making a subsequent `PutResourcePolicy` request.
    #
    # The default value is false.
    member bypass_policy_lockout_check : ::Bool, "BypassPolicyLockoutCheck"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource policy document, as provided in the
    # `PutResourcePolicyRequest`.
    member resource_policy : AWS::XRay::ResourcePolicy, "ResourcePolicy"

    define_shape_methods
  end

  class PutTelemetryRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member telemetry_records : ::Array(AWS::XRay::TelemetryRecord), "TelemetryRecords", required: true

    member ec2_instance_id : ::String, "EC2InstanceId"

    member hostname : ::String, "Hostname"

    member resource_arn : ::String, "ResourceARN"

    define_shape_methods
  end

  class PutTelemetryRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutTraceSegmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string containing a JSON document defining one or more segments or
    # subsegments.
    member trace_segment_documents : ::Array(::String), "TraceSegmentDocuments", required: true

    define_shape_methods
  end

  class PutTraceSegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Segments that failed processing.
    member unprocessed_trace_segments : ::Array(AWS::XRay::UnprocessedTraceSegment), "UnprocessedTraceSegments"

    define_shape_methods
  end

  # Statistics that describe how the incident has impacted a service.
  class RequestImpactStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of requests that have resulted in a fault,
    member fault_count : ::Int64, "FaultCount"

    # The number of successful requests.
    member ok_count : ::Int64, "OkCount"

    # The total number of requests to the service.
    member total_count : ::Int64, "TotalCount"

    define_shape_methods
  end

  # A list of resources ARNs corresponding to the segments in a trace.
  class ResourceARNDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of a corresponding resource.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # The resource was not found. Verify that the name or Amazon Resource Name
  # (ARN) of the resource is correct.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A resource policy grants one or more Amazon Web Services services and
  # accounts permissions to access X-Ray. Each resource policy is associated
  # with a specific Amazon Web Services account.
  class ResourcePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource policy. Must be unique within a specific
    # Amazon Web Services account.
    member policy_name : ::String, "PolicyName"

    # The resource policy document, which can be up to 5kb in size.
    member policy_document : ::String, "PolicyDocument"

    # Returns the current policy revision id for this policy name.
    member policy_revision_id : ::String, "PolicyRevisionId"

    # When the policy was last updated, in Unix time seconds.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The root cause information for a response time warning.
  class ResponseTimeRootCause
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of corresponding services. A service identifies a segment and
    # contains a name, account ID, type, and inferred flag.
    member services : ::Array(AWS::XRay::ResponseTimeRootCauseService), "Services"

    # A flag that denotes that the root cause impacts the trace client.
    member client_impacting : ::Bool, "ClientImpacting"

    define_shape_methods
  end

  # A collection of segments and corresponding subsegments associated to a
  # response time warning.
  class ResponseTimeRootCauseEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the entity.
    member name : ::String, "Name"

    # The type and messages of the exceptions.
    member coverage : ::Float64, "Coverage", converter: AWS::JSON::Float64Converter

    # A flag that denotes a remote subsegment.
    member remote : ::Bool, "Remote"

    define_shape_methods
  end

  # A collection of fields identifying the service in a response time
  # warning.
  class ResponseTimeRootCauseService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service name.
    member name : ::String, "Name"

    # A collection of associated service names.
    member names : ::Array(::String), "Names"

    # The type associated to the service.
    member type_ : ::String, "Type"

    # The account ID associated to the service.
    member account_id : ::String, "AccountId"

    # The path of root cause entities found on the service.
    member entity_path : ::Array(AWS::XRay::ResponseTimeRootCauseEntity), "EntityPath"

    # A Boolean value indicating if the service is inferred from the trace.
    member inferred : ::Bool, "Inferred"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::XRay::RetrievalStatus, RetrievalStatus,
    {Scheduled, "SCHEDULED", ""},
    {Running, "RUNNING", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
    {Timeout, "TIMEOUT", ""},
  )

  # Retrieved information about an application that processed requests,
  # users that made requests, or downstream services, resources, and
  # applications that an application used.
  class RetrievedService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member service : AWS::XRay::Service, "Service"

    # Relation between two 2 services.
    member links : ::Array(AWS::XRay::GraphLink), "Links"

    define_shape_methods
  end

  # Retrieved collection of spans with matching trace IDs.
  class RetrievedTrace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the span.
    member id : ::String, "Id"

    # The length of time in seconds between the start time of the root span
    # and the end time of the last span that completed.
    member duration : ::Float64, "Duration", converter: AWS::JSON::Float64Converter

    # Spans that comprise the trace.
    member spans : ::Array(AWS::XRay::Span), "Spans"

    define_shape_methods
  end

  # The exception associated with a root cause.
  class RootCauseException
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the exception.
    member name : ::String, "Name"

    # The message of the exception.
    member message : ::String, "Message"

    define_shape_methods
  end

  struct RuleLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have reached the maximum number of sampling rules.
  class RuleLimitExceededException < ServiceError
    json_error RuleLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Temporary boost sampling rate. X-Ray calculates sampling boost for each
  # service based on the recent sampling boost stats of all services that
  # called
  # [GetSamplingTargets](https://docs.aws.amazon.com/xray/latest/api/API_GetSamplingTargets.html).
  class SamplingBoost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The calculated sampling boost rate for this service
    member boost_rate : ::Float64, "BoostRate", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # When the sampling boost expires.
    member boost_rate_ttl : ::Time, "BoostRateTTL", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Request anomaly stats for a single rule from a service. Results are for
  # the last 10 seconds unless the service has been assigned a longer
  # reporting interval after a previous call to
  # [GetSamplingTargets](https://docs.aws.amazon.com/xray/latest/api/API_GetSamplingTargets.html).
  class SamplingBoostStatisticsDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the sampling rule.
    member rule_name : ::String, "RuleName", required: true

    # **Required.**
    # Matches the `name` that the service uses to identify itself in
    # segments.
    member service_name : ::String, "ServiceName", required: true

    # **Required.**
    # The current time.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The number of requests with anomaly.
    member anomaly_count : ::Int32, "AnomalyCount", default: 0, required: true

    # **Required.**
    # The number of requests that associated to the rule.
    member total_count : ::Int32, "TotalCount", default: 0, required: true

    # **Required.**
    # The number of requests with anomaly recorded.
    member sampled_anomaly_count : ::Int32, "SampledAnomalyCount", default: 0, required: true

    define_shape_methods
  end

  # Enable temporary sampling rate increases when you detect anomalies to
  # improve visibility.
  class SamplingRateBoost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines max temporary sampling rate to apply when a boost is
    # triggered. Calculated boost rate by X-Ray will be less than or equal
    # to this max rate.
    member max_rate : ::Float64, "MaxRate", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Sets the time window (in minutes) in which only one sampling rate
    # boost can be triggered. After a boost occurs, no further boosts are
    # allowed until the next window.
    member cooldown_window_minutes : ::Int32, "CooldownWindowMinutes", default: 0, required: true

    define_shape_methods
  end

  # A sampling rule that services use to decide whether to instrument a
  # request. Rule fields can match properties of the service, or properties
  # of a request. The service can ignore rules that don't match its
  # properties.
  class SamplingRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Matches the ARN of the Amazon Web Services resource on which the
    # service runs.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The priority of the sampling rule.
    member priority : ::Int32, "Priority", required: true

    # **Required.**
    # The percentage of matching requests to instrument, after the reservoir
    # is exhausted.
    member fixed_rate : ::Float64, "FixedRate", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # A fixed number of matching requests to instrument per second, prior to
    # applying the fixed rate. The reservoir is not used directly by
    # services, but applies to all services using the rule collectively.
    member reservoir_size : ::Int32, "ReservoirSize", default: 0, required: true

    # **Required.**
    # Matches the `name` that the service uses to identify itself in
    # segments.
    member service_name : ::String, "ServiceName", required: true

    # **Required.**
    # Matches the `origin` that the service uses to identify its type in
    # segments.
    member service_type : ::String, "ServiceType", required: true

    # **Required.**
    # Matches the hostname from a request URL.
    member host : ::String, "Host", required: true

    # **Required.**
    # Matches the HTTP method of a request.
    member http_method : ::String, "HTTPMethod", required: true

    # **Required.**
    # Matches the path from a request URL.
    member url_path : ::String, "URLPath", required: true

    # **Required.**
    # The version of the sampling rule format (`1`).
    member version : ::Int32, "Version", required: true

    # The name of the sampling rule. Specify a rule by either name or ARN,
    # but not both.
    member rule_name : ::String, "RuleName"

    # The ARN of the sampling rule. Specify a rule by either name or ARN,
    # but not both.
    member rule_arn : ::String, "RuleARN"

    # Matches attributes derived from the request.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # Specifies the multiplier applied to the base sampling rate. This boost
    # allows you to temporarily increase sampling without changing the
    # rule's configuration.
    member sampling_rate_boost : AWS::XRay::SamplingRateBoost, "SamplingRateBoost"

    define_shape_methods
  end

  # A
  # [SamplingRule](https://docs.aws.amazon.com/xray/latest/api/API_SamplingRule.html)
  # and its metadata.
  class SamplingRuleRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sampling rule.
    member sampling_rule : AWS::XRay::SamplingRule, "SamplingRule"

    # When the rule was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # When the rule was last modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A document specifying changes to a sampling rule's configuration.
  class SamplingRuleUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the sampling rule. Specify a rule by either name or ARN,
    # but not both.
    member rule_name : ::String, "RuleName"

    # The ARN of the sampling rule. Specify a rule by either name or ARN,
    # but not both.
    member rule_arn : ::String, "RuleARN"

    # Matches the ARN of the Amazon Web Services resource on which the
    # service runs.
    member resource_arn : ::String, "ResourceARN"

    # The priority of the sampling rule.
    member priority : ::Int32, "Priority"

    # The percentage of matching requests to instrument, after the reservoir
    # is exhausted.
    member fixed_rate : ::Float64, "FixedRate", converter: AWS::JSON::Float64Converter

    # A fixed number of matching requests to instrument per second, prior to
    # applying the fixed rate. The reservoir is not used directly by
    # services, but applies to all services using the rule collectively.
    member reservoir_size : ::Int32, "ReservoirSize"

    # Matches the hostname from a request URL.
    member host : ::String, "Host"

    # Matches the `name` that the service uses to identify itself in
    # segments.
    member service_name : ::String, "ServiceName"

    # Matches the `origin` that the service uses to identify its type in
    # segments.
    member service_type : ::String, "ServiceType"

    # Matches the HTTP method of a request.
    member http_method : ::String, "HTTPMethod"

    # Matches the path from a request URL.
    member url_path : ::String, "URLPath"

    # Matches attributes derived from the request.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # Specifies the multiplier applied to the base sampling rate. This boost
    # allows you to temporarily increase sampling without changing the
    # rule's configuration.
    member sampling_rate_boost : AWS::XRay::SamplingRateBoost, "SamplingRateBoost"

    define_shape_methods
  end

  # Aggregated request sampling data for a sampling rule across all services
  # for a 10-second window.
  class SamplingStatisticSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the sampling rule.
    member rule_name : ::String, "RuleName"

    # The start time of the reporting window.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The number of requests that matched the rule.
    member request_count : ::Int32, "RequestCount", default: 0

    # The number of requests recorded with borrowed reservoir quota.
    member borrow_count : ::Int32, "BorrowCount", default: 0

    # The number of requests recorded.
    member sampled_count : ::Int32, "SampledCount", default: 0

    define_shape_methods
  end

  # Request sampling results for a single rule from a service. Results are
  # for the last 10 seconds unless the service has been assigned a longer
  # reporting interval after a previous call to
  # [GetSamplingTargets](https://docs.aws.amazon.com/xray/latest/api/API_GetSamplingTargets.html).
  class SamplingStatisticsDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the sampling rule.
    member rule_name : ::String, "RuleName", required: true

    # **Required.**
    # A unique identifier for the service in hexadecimal.
    member client_id : ::String, "ClientID", required: true

    # **Required.**
    # The current time.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The number of requests that matched the rule.
    member request_count : ::Int32, "RequestCount", default: 0, required: true

    # **Required.**
    # The number of requests recorded.
    member sampled_count : ::Int32, "SampledCount", default: 0, required: true

    # The number of requests recorded with borrowed reservoir quota.
    member borrow_count : ::Int32, "BorrowCount", default: 0

    define_shape_methods
  end

  # The name and value of a sampling rule to apply to a trace summary.
  class SamplingStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of a sampling rule.
    member name : (AWS::XRay::SamplingStrategyName | ::String), "Name", converter: AWS::XRay::Converters::SamplingStrategyName

    # The value of a sampling rule.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::XRay::SamplingStrategyName, SamplingStrategyName,
    {PartialScan, "PartialScan", ""},
    {FixedRate, "FixedRate", ""},
  )

  # Temporary changes to a sampling rule configuration. To meet the global
  # sampling target for a rule, X-Ray calculates a new reservoir for each
  # service based on the recent sampling results of all services that called
  # [GetSamplingTargets](https://docs.aws.amazon.com/xray/latest/api/API_GetSamplingTargets.html).
  class SamplingTargetDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the sampling rule.
    member rule_name : ::String, "RuleName"

    # The percentage of matching requests to instrument, after the reservoir
    # is exhausted.
    member fixed_rate : ::Float64, "FixedRate", default: 0.0, converter: AWS::JSON::Float64Converter

    # The number of requests per second that X-Ray allocated for this
    # service.
    member reservoir_quota : ::Int32, "ReservoirQuota"

    # When the reservoir quota expires.
    member reservoir_quota_ttl : ::Time, "ReservoirQuotaTTL", converter: AWS::JSON::EpochSecondsConverter

    # The number of seconds for the service to wait before getting sampling
    # targets again.
    member interval : ::Int32, "Interval"

    # The sampling boost that X-Ray allocated for this service.
    member sampling_boost : AWS::XRay::SamplingBoost, "SamplingBoost"

    define_shape_methods
  end

  # A segment from a trace that has been ingested by the X-Ray service. The
  # segment can be compiled from documents uploaded with
  # [PutTraceSegments](https://docs.aws.amazon.com/xray/latest/api/API_PutTraceSegments.html),
  # or an `inferred` segment for a downstream service, generated from a
  # subsegment sent by the service that called it.
  #
  # For the full segment document schema, see [Amazon Web Services X-Ray
  # segment
  # documents](https://docs.aws.amazon.com/xray/latest/devguide/aws-xray-interface-api.html#xray-api-segmentdocuments)
  # in the *Amazon Web Services X-Ray Developer Guide*.
  class Segment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The segment's ID.
    member id : ::String, "Id"

    # The segment document.
    member document : ::String, "Document"

    define_shape_methods
  end

  # Information about an application that processed requests, users that
  # made requests, or downstream services, resources, and applications that
  # an application used.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier for the service. Unique within the service map.
    member reference_id : ::Int32, "ReferenceId"

    # The canonical name of the service.
    member name : ::String, "Name"

    # A list of names for the service, including the canonical name.
    member names : ::Array(::String), "Names"

    # Indicates that the service was the first service to process a request.
    member root : ::Bool, "Root"

    # Identifier of the Amazon Web Services account in which the service
    # runs.
    member account_id : ::String, "AccountId"

    # The type of service.
    #
    # - Amazon Web Services Resource - The type of an Amazon Web Services
    #   resource. For example, `AWS::EC2::Instance` for an application
    #   running on Amazon EC2 or `AWS::DynamoDB::Table` for an Amazon
    #   DynamoDB table that the application used.
    # - Amazon Web Services Service - The type of an Amazon Web Services
    #   service. For example, `AWS::DynamoDB` for downstream calls to Amazon
    #   DynamoDB that didn't target a specific table.
    # - `client` - Represents the clients that sent requests to a root
    #   service.
    # - `remote` - A downstream service of indeterminate type.
    member type_ : ::String, "Type"

    # The service's state.
    member state : ::String, "State"

    # The start time of the first segment that the service generated.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the last segment that the service generated.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Connections to downstream services.
    member edges : ::Array(AWS::XRay::Edge), "Edges"

    # Aggregated statistics for the service.
    member summary_statistics : AWS::XRay::ServiceStatistics, "SummaryStatistics"

    # A histogram that maps the spread of service durations.
    member duration_histogram : ::Array(AWS::XRay::HistogramEntry), "DurationHistogram"

    # A histogram that maps the spread of service response times.
    member response_time_histogram : ::Array(AWS::XRay::HistogramEntry), "ResponseTimeHistogram"

    define_shape_methods
  end

  class ServiceId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member name : ::String, "Name"

    member names : ::Array(::String), "Names"

    member account_id : ::String, "AccountId"

    member type_ : ::String, "Type"

    define_shape_methods
  end

  # Response statistics for a service.
  class ServiceStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of requests that completed with a 2xx Success status code.
    member ok_count : ::Int64, "OkCount"

    # Information about requests that failed with a 4xx Client Error status
    # code.
    member error_statistics : AWS::XRay::ErrorStatistics, "ErrorStatistics"

    # Information about requests that failed with a 5xx Server Error status
    # code.
    member fault_statistics : AWS::XRay::FaultStatistics, "FaultStatistics"

    # The total number of completed requests.
    member total_count : ::Int64, "TotalCount"

    # The aggregate response time of completed requests.
    member total_response_time : ::Float64, "TotalResponseTime", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # A span from a trace that has been ingested by the X-Ray service. A span
  # represents a unit of work or an operation performed by a service.
  class Span
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The span ID.
    member id : ::String, "Id"

    # The span document.
    member document : ::String, "Document"

    define_shape_methods
  end

  class StartTraceRetrievalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the trace IDs of the traces to be retrieved.
    member trace_ids : ::Array(::String), "TraceIds", required: true

    # **Required.**
    # The start of the time range to retrieve traces. The range is
    # inclusive, so the specified start time is included in the query.
    # Specified as epoch time, the number of seconds since January 1, 1970,
    # 00:00:00 UTC.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time range to retrieve traces. The range is inclusive,
    # so the specified end time is included in the query. Specified as epoch
    # time, the number of seconds since January 1, 1970, 00:00:00 UTC.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class StartTraceRetrievalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieval token.
    member retrieval_token : ::String, "RetrievalToken"

    define_shape_methods
  end

  # A map that contains tag keys and tag values to attach to an Amazon Web
  # Services X-Ray group or sampling rule. For more information about ways
  # to use tags, see [Tagging Amazon Web Services
  # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
  # in the *Amazon Web Services General Reference*.
  #
  # The following restrictions apply to tags:
  #
  # - Maximum number of user-applied tags per resource: 50
  # - Tag keys and values are case sensitive.
  # - Don't use `aws:` as a prefix for keys; it's reserved for Amazon Web
  #   Services use. You cannot edit or delete system tags.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A tag key, such as `Stage` or `Name`. A tag key cannot be empty. The
    # key can be a maximum of 128 characters, and can contain only Unicode
    # letters, numbers, or separators, or the following special characters:
    # `+ - = . _ : /`
    member key : ::String, "Key", required: true

    # **Required.**
    # An optional tag value, such as `Production` or `test-only`. The value
    # can be a maximum of 255 characters, and contain only Unicode letters,
    # numbers, or separators, or the following special characters: `+ - = .
    # _ : /`
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Number (ARN) of an X-Ray group or sampling rule.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A map that contains one or more tag keys and tag values to attach to
    # an X-Ray group or sampling rule. For more information about ways to
    # use tags, see [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    #
    # The following restrictions apply to tags:
    #
    # - Maximum number of user-applied tags per resource: 50
    # - Maximum tag key length: 128 Unicode characters
    # - Maximum tag value length: 256 Unicode characters
    # - Valid values for key and value: a-z, A-Z, 0-9, space, and the
    #   following characters: _ . : / = + - and @
    # - Tag keys and values are case sensitive.
    # - Don't use `aws:` as a prefix for keys; it's reserved for Amazon Web
    #   Services use. You cannot edit or delete system tags.
    member tags : ::Array(AWS::XRay::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TelemetryRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    member segments_received_count : ::Int32, "SegmentsReceivedCount"

    member segments_sent_count : ::Int32, "SegmentsSentCount"

    member segments_spillover_count : ::Int32, "SegmentsSpilloverCount"

    member segments_rejected_count : ::Int32, "SegmentsRejectedCount"

    member backend_connection_errors : AWS::XRay::BackendConnectionErrors, "BackendConnectionErrors"

    define_shape_methods
  end

  struct ThrottledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeds the maximum number of requests per second.
  class ThrottledException < ServiceError
    json_error ThrottledExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::XRay::TimeRangeType, TimeRangeType,
    {TraceId, "TraceId", ""},
    {Event, "Event", ""},
    {Service, "Service", ""},
  )

  # A list of TimeSeriesStatistic structures.
  class TimeSeriesServiceStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Timestamp of the window for which statistics are aggregated.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    member edge_summary_statistics : AWS::XRay::EdgeStatistics, "EdgeSummaryStatistics"

    member service_summary_statistics : AWS::XRay::ServiceStatistics, "ServiceSummaryStatistics"

    # The forecasted high and low fault count values.
    member service_forecast_statistics : AWS::XRay::ForecastStatistics, "ServiceForecastStatistics"

    # The response time histogram for the selected entities.
    member response_time_histogram : ::Array(AWS::XRay::HistogramEntry), "ResponseTimeHistogram"

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # You have exceeded the maximum number of tags you can apply to this
  # resource.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "Message"
  end

  # A collection of segment documents with matching trace IDs.
  class Trace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the request that generated the trace's
    # segments and subsegments.
    member id : ::String, "Id"

    # The length of time in seconds between the start time of the earliest
    # segment that started and the end time of the last segment that
    # completed.
    member duration : ::Float64, "Duration", converter: AWS::JSON::Float64Converter

    # LimitExceeded is set to true when the trace has exceeded the `Trace
    # document size` limit. For more information about this limit and other
    # X-Ray limits and quotas, see [Amazon Web Services X-Ray endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/xray.html).
    member limit_exceeded : ::Bool, "LimitExceeded"

    # Segment documents for the segments and subsegments that comprise the
    # trace.
    member segments : ::Array(AWS::XRay::Segment), "Segments"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::XRay::TraceFormatType, TraceFormatType,
    {Xray, "XRAY", ""},
    {Otel, "OTEL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::XRay::TraceSegmentDestination, TraceSegmentDestination,
    {XRay, "XRay", ""},
    {CloudWatchLogs, "CloudWatchLogs", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::XRay::TraceSegmentDestinationStatus, TraceSegmentDestinationStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
  )

  # Metadata generated from the segment documents in a trace.
  class TraceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the request that generated the trace's
    # segments and subsegments.
    member id : ::String, "Id"

    # The start time of a trace, based on the earliest trace segment start
    # time.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The length of time in seconds between the start time of the earliest
    # segment that started and the end time of the last segment that
    # completed.
    member duration : ::Float64, "Duration", converter: AWS::JSON::Float64Converter

    # The length of time in seconds between the start and end times of the
    # root segment. If the service performs work asynchronously, the
    # response time measures the time before the response is sent to the
    # user, while the duration measures the amount of time before the last
    # traced activity completes.
    member response_time : ::Float64, "ResponseTime", converter: AWS::JSON::Float64Converter

    # The root segment document has a 500 series error.
    member has_fault : ::Bool, "HasFault"

    # The root segment document has a 400 series error.
    member has_error : ::Bool, "HasError"

    # One or more of the segment documents has a 429 throttling error.
    member has_throttle : ::Bool, "HasThrottle"

    # One or more of the segment documents is in progress.
    member is_partial : ::Bool, "IsPartial"

    # Information about the HTTP request served by the trace.
    member http : AWS::XRay::Http, "Http"

    # Annotations from the trace's segment documents.
    member annotations : ::Hash(::String, ::Array(AWS::XRay::ValueWithServiceIds)), "Annotations"

    # Users from the trace's segment documents.
    member users : ::Array(AWS::XRay::TraceUser), "Users"

    # Service IDs from the trace's segment documents.
    member service_ids : ::Array(AWS::XRay::ServiceId), "ServiceIds"

    # A list of resource ARNs for any resource corresponding to the trace
    # segments.
    member resource_ar_ns : ::Array(AWS::XRay::ResourceARNDetail), "ResourceARNs"

    # A list of EC2 instance IDs for any instance corresponding to the trace
    # segments.
    member instance_ids : ::Array(AWS::XRay::InstanceIdDetail), "InstanceIds"

    # A list of Availability Zones for any zone corresponding to the trace
    # segments.
    member availability_zones : ::Array(AWS::XRay::AvailabilityZoneDetail), "AvailabilityZones"

    # The root of a trace.
    member entry_point : AWS::XRay::ServiceId, "EntryPoint"

    # A collection of FaultRootCause structures corresponding to the trace
    # segments.
    member fault_root_causes : ::Array(AWS::XRay::FaultRootCause), "FaultRootCauses"

    # A collection of ErrorRootCause structures corresponding to the trace
    # segments.
    member error_root_causes : ::Array(AWS::XRay::ErrorRootCause), "ErrorRootCauses"

    # A collection of ResponseTimeRootCause structures corresponding to the
    # trace segments.
    member response_time_root_causes : ::Array(AWS::XRay::ResponseTimeRootCause), "ResponseTimeRootCauses"

    # The revision number of a trace.
    member revision : ::Int32, "Revision", default: 0

    # The matched time stamp of a defined event.
    member matched_event_time : ::Time, "MatchedEventTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about a user recorded in segment documents.
  class TraceUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user's name.
    member user_name : ::String, "UserName"

    # Services that the user's request hit.
    member service_ids : ::Array(AWS::XRay::ServiceId), "ServiceIds"

    define_shape_methods
  end

  # Sampling statistics from a call to
  # [GetSamplingTargets](https://docs.aws.amazon.com/xray/latest/api/API_GetSamplingTargets.html)
  # that X-Ray could not process.
  class UnprocessedStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the sampling rule.
    member rule_name : ::String, "RuleName"

    # The error code.
    member error_code : ::String, "ErrorCode"

    # The error message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Information about a segment that failed processing.
  class UnprocessedTraceSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The segment's ID.
    member id : ::String, "Id"

    # The error that caused processing to fail.
    member error_code : ::String, "ErrorCode"

    # The error message.
    member message : ::String, "Message"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Number (ARN) of an X-Ray group or sampling rule.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # Keys for one or more tags that you want to remove from an X-Ray group
    # or sampling rule.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The case-sensitive name of the group.
    member group_name : ::String, "GroupName"

    # The ARN that was generated upon creation.
    member group_arn : ::String, "GroupARN"

    # The updated filter expression defining criteria by which to group
    # traces.
    member filter_expression : ::String, "FilterExpression"

    # The structure containing configurations related to insights.
    #
    # - The InsightsEnabled boolean can be set to true to enable insights
    #   for the group or false to disable insights for the group.
    # - The NotificationsEnabled boolean can be set to true to enable
    #   insights notifications for the group. Notifications can only be
    #   enabled on a group with InsightsEnabled set to true.
    member insights_configuration : AWS::XRay::InsightsConfiguration, "InsightsConfiguration"

    define_shape_methods
  end

  class UpdateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The group that was updated. Contains the name of the group that was
    # updated, the ARN of the group that was updated, the updated filter
    # expression, and the updated insight configuration assigned to the
    # group.
    member group : AWS::XRay::Group, "Group"

    define_shape_methods
  end

  class UpdateIndexingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the indexing rule to be updated.
    member name : ::String, "Name", required: true

    # **Required.**
    # Rule configuration to be updated.
    member rule : AWS::XRay::IndexingRuleValueUpdate::Type, "Rule", converter: AWS::XRay::IndexingRuleValueUpdate, required: true

    define_shape_methods
  end

  class UpdateIndexingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Updated indexing rule.
    member indexing_rule : AWS::XRay::IndexingRule, "IndexingRule"

    define_shape_methods
  end

  class UpdateSamplingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The rule and fields to change.
    member sampling_rule_update : AWS::XRay::SamplingRuleUpdate, "SamplingRuleUpdate", required: true

    define_shape_methods
  end

  class UpdateSamplingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated rule definition and metadata.
    member sampling_rule_record : AWS::XRay::SamplingRuleRecord, "SamplingRuleRecord"

    define_shape_methods
  end

  class UpdateTraceSegmentDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configured destination of trace segments.
    member destination : (AWS::XRay::TraceSegmentDestination | ::String), "Destination", converter: AWS::XRay::Converters::TraceSegmentDestination

    # Specifies settings for the CloudWatch Logs log groups that X-Ray
    # creates for Transaction Search. Specify this only when `Destination`
    # is `CloudWatchLogs`.
    member cloud_watch_logs_configuration : AWS::XRay::CloudWatchLogsConfiguration, "CloudWatchLogsConfiguration"

    define_shape_methods
  end

  class UpdateTraceSegmentDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The destination of the trace segments.
    member destination : (AWS::XRay::TraceSegmentDestination | ::String), "Destination", converter: AWS::XRay::Converters::TraceSegmentDestination

    # The status of the update.
    member status : (AWS::XRay::TraceSegmentDestinationStatus | ::String), "Status", converter: AWS::XRay::Converters::TraceSegmentDestinationStatus

    define_shape_methods
  end

  # Information about a segment annotation.
  class ValueWithServiceIds
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Values of the annotation.
    member annotation_value : AWS::XRay::AnnotationValue::Type, "AnnotationValue", converter: AWS::XRay::AnnotationValue

    # Services to which the annotation applies.
    member service_ids : ::Array(AWS::XRay::ServiceId), "ServiceIds"

    define_shape_methods
  end
end
