require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ConnectCampaigns
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message", http: true
  end

  # Agentless Dialer config
  class AgentlessDialerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member dialing_capacity : ::Float64, "dialingCapacity", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Answering Machine Detection config
  class AnswerMachineDetectionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enable or disable answering machine detection
    member enable_answer_machine_detection : ::Bool, "enableAnswerMachineDetection", required: true

    # Enable or disable await answer machine prompt
    member await_answer_machine_prompt : ::Bool, "awaitAnswerMachinePrompt"

    define_shape_methods
  end

  # An Amazon Connect campaign.
  class Campaign
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member id : ::String, "id", required: true

    # **Required.**
    member arn : ::String, "arn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", required: true

    # **Required.**
    member dialer_config : AWS::ConnectCampaigns::DialerConfig::Type, "dialerConfig", converter: AWS::ConnectCampaigns::DialerConfig, required: true

    # **Required.**
    member outbound_call_config : AWS::ConnectCampaigns::OutboundCallConfig, "outboundCallConfig", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Filter model by type
  class CampaignFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member instance_id_filter : AWS::ConnectCampaigns::InstanceIdFilter, "instanceIdFilter"

    define_shape_methods
  end

  # State of a campaign
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaigns::CampaignState, CampaignState,
    {Initialized, "Initialized", "Campaign is in initialized state"},
    {Running, "Running", "Campaign is in running state"},
    {Paused, "Paused", "Campaign is in paused state"},
    {Stopped, "Stopped", "Campaign is in stopped state"},
    {Failed, "Failed", "Campaign is in failed state"},
  )

  # An Amazon Connect campaign summary.
  class CampaignSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member id : ::String, "id", required: true

    # **Required.**
    member arn : ::String, "arn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message", http: true
  end

  # The request for Create Campaign API.
  class CreateCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", required: true

    # **Required.**
    member dialer_config : AWS::ConnectCampaigns::DialerConfig::Type, "dialerConfig", converter: AWS::ConnectCampaigns::DialerConfig, required: true

    # **Required.**
    member outbound_call_config : AWS::ConnectCampaigns::OutboundCallConfig, "outboundCallConfig", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The response for Create Campaign API
  class CreateCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member id : ::String, "id"

    member arn : ::String, "arn"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # DeleteCampaignRequest
  class DeleteCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # DeleteCampaignRequest
  class DeleteConnectInstanceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    define_shape_methods
  end

  # The request for DeleteInstanceOnboardingJob API.
  class DeleteInstanceOnboardingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    define_shape_methods
  end

  # DescribeCampaignRequests
  class DescribeCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # DescribeCampaignResponse
  class DescribeCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member campaign : AWS::ConnectCampaigns::Campaign, "campaign"

    define_shape_methods
  end

  # A dial request for a campaign.
  class DialRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    member phone_number : ::String, "phoneNumber", required: true

    # **Required.**
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member attributes : ::Hash(::String, ::String), "attributes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", phone_number="
      io << "[REDACTED]"
      io << ", expiration_time="
      @expiration_time.inspect(io)
      io << ", attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The possible types of dialer config parameters
  module DialerConfig
    module Readers
      define_variant_readers(
        {as_progressive_dialer_config, Variants::ProgressiveDialerConfig, AWS::ConnectCampaigns::ProgressiveDialerConfig},
        {as_predictive_dialer_config, Variants::PredictiveDialerConfig, AWS::ConnectCampaigns::PredictiveDialerConfig},
        {as_agentless_dialer_config, Variants::AgentlessDialerConfig, AWS::ConnectCampaigns::AgentlessDialerConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class ProgressiveDialerConfig
        getter value : AWS::ConnectCampaigns::ProgressiveDialerConfig

        def initialize(@value : AWS::ConnectCampaigns::ProgressiveDialerConfig)
        end

        include Readers
        override_variant_reader(as_progressive_dialer_config, AWS::ConnectCampaigns::ProgressiveDialerConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaigns::ProgressiveDialerConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class PredictiveDialerConfig
        getter value : AWS::ConnectCampaigns::PredictiveDialerConfig

        def initialize(@value : AWS::ConnectCampaigns::PredictiveDialerConfig)
        end

        include Readers
        override_variant_reader(as_predictive_dialer_config, AWS::ConnectCampaigns::PredictiveDialerConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaigns::PredictiveDialerConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class AgentlessDialerConfig
        getter value : AWS::ConnectCampaigns::AgentlessDialerConfig

        def initialize(@value : AWS::ConnectCampaigns::AgentlessDialerConfig)
        end

        include Readers
        override_variant_reader(as_agentless_dialer_config, AWS::ConnectCampaigns::AgentlessDialerConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaigns::AgentlessDialerConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ProgressiveDialerConfig | Variants::PredictiveDialerConfig | Variants::AgentlessDialerConfig | Unknown

    define_variant_factories(
      {progressive_dialer_config, ProgressiveDialerConfig, AWS::ConnectCampaigns::ProgressiveDialerConfig},
      {predictive_dialer_config, PredictiveDialerConfig, AWS::ConnectCampaigns::PredictiveDialerConfig},
      {agentless_dialer_config, AgentlessDialerConfig, AWS::ConnectCampaigns::AgentlessDialerConfig},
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
                 when "progressiveDialerConfig" then Variants::ProgressiveDialerConfig.new(pull)
                 when "predictiveDialerConfig"  then Variants::PredictiveDialerConfig.new(pull)
                 when "agentlessDialerConfig"   then Variants::AgentlessDialerConfig.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DialerConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DialerConfig",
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
              in Variants::ProgressiveDialerConfig then "progressiveDialerConfig"
              in Variants::PredictiveDialerConfig  then "predictiveDialerConfig"
              in Variants::AgentlessDialerConfig   then "agentlessDialerConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaigns::DialerConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaigns::DialerConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaigns::DialerConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaigns::DialerConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaigns::DialerConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Encryption config for Connect Instance. Note that sensitive data will
  # always be encrypted. If disabled, service will perform encryption with
  # its own key. If enabled, a KMS key id needs to be provided and KMS
  # charges will apply. KMS is only type supported
  class EncryptionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member enabled : ::Bool, "enabled", default: false, required: true

    member encryption_type : (AWS::ConnectCampaigns::EncryptionType | ::String), "encryptionType", converter: AWS::ConnectCampaigns::Converters::EncryptionType

    member key_arn : ::String, "keyArn"

    define_shape_methods
  end

  # Server-side encryption type.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaigns::EncryptionType, EncryptionType,
    {Kms, "KMS", ""},
  )

  # Failed response of campaign state
  class FailedCampaignStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member campaign_id : ::String, "campaignId"

    member failure_code : (AWS::ConnectCampaigns::GetCampaignStateBatchFailureCode | ::String), "failureCode", converter: AWS::ConnectCampaigns::Converters::GetCampaignStateBatchFailureCode

    define_shape_methods
  end

  # A failed request identified by the unique client token.
  class FailedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_token : ::String, "clientToken"

    member id : ::String, "id"

    member failure_code : (AWS::ConnectCampaigns::FailureCode | ::String), "failureCode", converter: AWS::ConnectCampaigns::Converters::FailureCode

    define_shape_methods
  end

  # A predefined code indicating the error that caused the failure.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaigns::FailureCode, FailureCode,
    {InvalidInput, "InvalidInput", "The request failed to satisfy the constraints specified by the service"},
    {RequestThrottled, "RequestThrottled", "Request throttled due to large number of pending dial requests"},
    {UnknownError, "UnknownError", "Unexpected error during processing of request"},
  )

  # A predefined code indicating the error that caused the failure in
  # getting state of campaigns
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaigns::GetCampaignStateBatchFailureCode, GetCampaignStateBatchFailureCode,
    {ResourceNotFound, "ResourceNotFound", "The specified resource was not found"},
    {UnknownError, "UnknownError", "Unexpected error during processing of request"},
  )

  # GetCampaignStateBatchRequest
  class GetCampaignStateBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member campaign_ids : ::Array(::String), "campaignIds", required: true

    define_shape_methods
  end

  # GetCampaignStateBatchResponse
  class GetCampaignStateBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member successful_requests : ::Array(AWS::ConnectCampaigns::SuccessfulCampaignStateResponse), "successfulRequests"

    member failed_requests : ::Array(AWS::ConnectCampaigns::FailedCampaignStateResponse), "failedRequests"

    define_shape_methods
  end

  # GetCampaignStateRequest
  class GetCampaignStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # GetCampaignStateResponse
  class GetCampaignStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member state : (AWS::ConnectCampaigns::CampaignState | ::String), "state", converter: AWS::ConnectCampaigns::Converters::CampaignState

    define_shape_methods
  end

  # GetConnectInstanceConfigRequest
  class GetConnectInstanceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    define_shape_methods
  end

  # GetConnectInstanceConfigResponse
  class GetConnectInstanceConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member connect_instance_config : AWS::ConnectCampaigns::InstanceConfig, "connectInstanceConfig"

    define_shape_methods
  end

  # GetInstanceOnboardingJobStatusRequest
  class GetInstanceOnboardingJobStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    define_shape_methods
  end

  # GetInstanceOnboardingJobStatusResponse
  class GetInstanceOnboardingJobStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member connect_instance_onboarding_job_status : AWS::ConnectCampaigns::InstanceOnboardingJobStatus, "connectInstanceOnboardingJobStatus"

    define_shape_methods
  end

  # Instance config object
  class InstanceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", required: true

    # **Required.**
    member service_linked_role_arn : ::String, "serviceLinkedRoleArn", required: true

    # **Required.**
    member encryption_config : AWS::ConnectCampaigns::EncryptionConfig, "encryptionConfig", required: true

    define_shape_methods
  end

  # Connect instance identifier filter
  class InstanceIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member value : ::String, "value", required: true

    # **Required.**
    member operator : (AWS::ConnectCampaigns::InstanceIdFilterOperator | ::String), "operator", converter: AWS::ConnectCampaigns::Converters::InstanceIdFilterOperator, required: true

    define_shape_methods
  end

  # Operators for Connect instance identifier filter
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaigns::InstanceIdFilterOperator, InstanceIdFilterOperator,
    {Eq, "Eq", "Equals operator"},
  )

  # Enumeration of the possible failure codes for instance onboarding job
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaigns::InstanceOnboardingJobFailureCode, InstanceOnboardingJobFailureCode,
    {EventBridgeAccessDenied, "EVENT_BRIDGE_ACCESS_DENIED", ""},
    {EventBridgeManagedRuleLimitExceeded, "EVENT_BRIDGE_MANAGED_RULE_LIMIT_EXCEEDED", ""},
    {IamAccessDenied, "IAM_ACCESS_DENIED", ""},
    {KmsAccessDenied, "KMS_ACCESS_DENIED", ""},
    {KmsKeyNotFound, "KMS_KEY_NOT_FOUND", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
  )

  # Instance onboarding job status object
  class InstanceOnboardingJobStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", required: true

    # **Required.**
    member status : (AWS::ConnectCampaigns::InstanceOnboardingJobStatusCode | ::String), "status", converter: AWS::ConnectCampaigns::Converters::InstanceOnboardingJobStatusCode, required: true

    member failure_code : (AWS::ConnectCampaigns::InstanceOnboardingJobFailureCode | ::String), "failureCode", converter: AWS::ConnectCampaigns::Converters::InstanceOnboardingJobFailureCode

    define_shape_methods
  end

  # Enumeration of the possible states for instance onboarding job
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaigns::InstanceOnboardingJobStatusCode, InstanceOnboardingJobStatusCode,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # Request processing failed because of an error or failure with the
  # service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  struct InvalidCampaignStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::ConnectCampaigns::CampaignState | ::String), "state", converter: AWS::ConnectCampaigns::Converters::CampaignState

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the campaign.
  class InvalidCampaignStateException < ServiceError
    json_error InvalidCampaignStateExceptionPayload, message: message, message_key: "message", http: true
  end

  struct InvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state.
  class InvalidStateException < ServiceError
    json_error InvalidStateExceptionPayload, message: message, message_key: "message", http: true
  end

  # ListCampaignsRequest
  class ListCampaignsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "maxResults"

    member next_token : ::String, "nextToken"

    member filters : AWS::ConnectCampaigns::CampaignFilters, "filters"

    define_shape_methods
  end

  # ListCampaignsResponse
  class ListCampaignsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "nextToken"

    member campaign_summary_list : ::Array(AWS::ConnectCampaigns::CampaignSummary), "campaignSummaryList"

    define_shape_methods
  end

  # ListTagsForResource
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  # ListTagsForResponse
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The configuration used for outbound calls.
  class OutboundCallConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_contact_flow_id : ::String, "connectContactFlowId", required: true

    member connect_source_phone_number : ::String, "connectSourcePhoneNumber"

    member connect_queue_id : ::String, "connectQueueId"

    member answer_machine_detection_config : AWS::ConnectCampaigns::AnswerMachineDetectionConfig, "answerMachineDetectionConfig"

    define_shape_methods
  end

  # PauseCampaignRequest
  class PauseCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # Predictive Dialer config
  class PredictiveDialerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member bandwidth_allocation : ::Float64, "bandwidthAllocation", converter: AWS::JSON::Float64Converter, required: true

    member dialing_capacity : ::Float64, "dialingCapacity", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Progressive Dialer config
  class ProgressiveDialerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member bandwidth_allocation : ::Float64, "bandwidthAllocation", converter: AWS::JSON::Float64Converter, required: true

    member dialing_capacity : ::Float64, "dialingCapacity", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # PutDialRequestBatchRequest
  class PutDialRequestBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member dial_requests : ::Array(AWS::ConnectCampaigns::DialRequest), "dialRequests", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", dial_requests="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # PutDialRequestBatchResponse
  class PutDialRequestBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member successful_requests : ::Array(AWS::ConnectCampaigns::SuccessfulRequest), "successfulRequests"

    member failed_requests : ::Array(AWS::ConnectCampaigns::FailedRequest), "failedRequests"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message", http: true
  end

  # ResumeCampaignRequest
  class ResumeCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # Request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message", http: true
  end

  # StartCampaignRequest
  class StartCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # The request for StartInstanceOnboardingJob API.
  class StartInstanceOnboardingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    # **Required.**
    member encryption_config : AWS::ConnectCampaigns::EncryptionConfig, "encryptionConfig", required: true

    define_shape_methods
  end

  # The response for StartInstanceOnboardingJob API.
  class StartInstanceOnboardingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member connect_instance_onboarding_job_status : AWS::ConnectCampaigns::InstanceOnboardingJobStatus, "connectInstanceOnboardingJobStatus"

    define_shape_methods
  end

  # StopCampaignRequest
  class StopCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # Successful response of campaign state
  class SuccessfulCampaignStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member campaign_id : ::String, "campaignId"

    member state : (AWS::ConnectCampaigns::CampaignState | ::String), "state", converter: AWS::ConnectCampaigns::Converters::CampaignState

    define_shape_methods
  end

  # A successful request identified by the unique client token.
  class SuccessfulRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_token : ::String, "clientToken"

    member id : ::String, "id"

    define_shape_methods
  end

  # TagResourceRequest
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  # UntagResourceRequest
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # UpdateCampaignDialerConfigRequest
  class UpdateCampaignDialerConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member dialer_config : AWS::ConnectCampaigns::DialerConfig::Type, "dialerConfig", converter: AWS::ConnectCampaigns::DialerConfig, required: true

    define_shape_methods
  end

  # UpdateCampaignNameRequest
  class UpdateCampaignNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # UpdateCampaignOutboundCallConfigRequest
  class UpdateCampaignOutboundCallConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    member connect_contact_flow_id : ::String, "connectContactFlowId"

    member connect_source_phone_number : ::String, "connectSourcePhoneNumber"

    member answer_machine_detection_config : AWS::ConnectCampaigns::AnswerMachineDetectionConfig, "answerMachineDetectionConfig"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message", http: true
  end
end
