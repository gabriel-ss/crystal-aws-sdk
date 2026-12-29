require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ConnectScheduling
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Information about the identity that performed an action on a time off
  # request: a Connect Customer user or an IAM or AWS STS identity. Exactly
  # one member is set.
  module ActorInfo
    module Readers
      define_variant_readers(
        {as_connect_user_arn, Variants::ConnectUserArn, ::String},
        {as_aws_identity_arn, Variants::AWSIdentityArn, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ARN of the Connect Customer user who performed the action.
      class ConnectUserArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_connect_user_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The IAM or AWS STS ARN of the identity that performed the action.
      # Present when that identity is not a Connect Customer user.
      class AWSIdentityArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_aws_identity_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ConnectUserArn | Variants::AWSIdentityArn | Unknown

    define_variant_factories(
      {connect_user_arn, ConnectUserArn, ::String},
      {aws_identity_arn, AWSIdentityArn, ::String},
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
                 when "ConnectUserArn" then Variants::ConnectUserArn.new(pull)
                 when "AWSIdentityArn" then Variants::AWSIdentityArn.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ActorInfo",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ActorInfo",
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
              in Variants::ConnectUserArn then "ConnectUserArn"
              in Variants::AWSIdentityArn then "AWSIdentityArn"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectScheduling::ActorInfo::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectScheduling::ActorInfo.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectScheduling::ActorInfo.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectScheduling::ActorInfo.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectScheduling::ActorInfo.to_json(__v, json) } }
        end
      end
    end
  end

  # Controls who approves a time off request. Use it on `CreateTimeOff`
  # only, because `ApproveTimeOff` already names its own decision.
  # `AWAIT_APPROVAL` waits for an `ApproveTimeOff` or `RejectTimeOff` call.
  # `AUTOMATIC` has Connect Customer decide the request.
  ::AWS::Core.define_aws_enum(::AWS::ConnectScheduling::ApprovalType, ApprovalType,
    {AwaitApproval, "AWAIT_APPROVAL", "The request is created in `AWAITING_APPROVAL` and rests there until an\nexplicit `ApproveTimeOff` or `RejectTimeOff` call decides it."},
    {Automatic, "AUTOMATIC", "Connect Customer decides the request itself, with no second decision call\nneeded. The request may be `PENDING` while that decision is processed,\nthen ends `APPROVED` or `REJECTED`. Does not bypass rule evaluation."},
  )

  # The request for `ApproveTimeOff`.
  class ApproveTimeOffRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Connect Customer instance. This can be the ID or
    # the ARN of the instance. You can [find the instance
    # ID](https://docs.aws.amazon.com/connect/latest/adminguide/find-instance-arn.html)
    # in the Amazon Resource Name (ARN) of the instance.
    member instance_id : ::String, "InstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InstanceId"}

    # **Required.**
    # The identifier of the user who the time off request belongs to. This
    # can be the ID or the ARN of the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # **Required.**
    # The unique identifier of the time off request to approve. If the time
    # off request doesn't belong to `UserId`, the operation returns
    # `ResourceNotFoundException`.
    member time_off_id : ::String, "TimeOffId", ignore_serialize: true, required: true, http: {location: :label, wire: "TimeOffId"}

    # A description recorded with the approval. `GetTimeOff` doesn't return
    # it.
    member description : ::String, "Description"

    # Controls what happens when a configured rule fails. `REJECT`, the
    # default, records an `ERROR` and leaves the request `REJECTED`.
    # `OVERRIDE` records a `WARNING` and approves the request, like the
    # *Override time off rules* option in the Connect Customer admin
    # website. `OVERRIDE` never waives `CONFLICTING_TIME_OFF_REQUEST`.
    member rule_failure_action : (AWS::ConnectScheduling::RuleFailureAction | ::String), "RuleFailureAction", converter: AWS::ConnectScheduling::Converters::RuleFailureAction

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", time_off_id="
      @time_off_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", rule_failure_action="
      @rule_failure_action.inspect(io)
      io << ">"
    end
  end

  # The response for `ApproveTimeOff`.
  class ApproveTimeOffResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request for `CancelTimeOff`.
  class CancelTimeOffRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Connect Customer instance. This can be the ID or
    # the ARN of the instance. You can [find the instance
    # ID](https://docs.aws.amazon.com/connect/latest/adminguide/find-instance-arn.html)
    # in the Amazon Resource Name (ARN) of the instance.
    member instance_id : ::String, "InstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InstanceId"}

    # **Required.**
    # The identifier of the user who the time off request belongs to. This
    # can be the ID or the ARN of the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # **Required.**
    # The unique identifier of the time off request to cancel. If the time
    # off request doesn't belong to `UserId`, the operation returns
    # `ResourceNotFoundException`.
    member time_off_id : ::String, "TimeOffId", ignore_serialize: true, required: true, http: {location: :label, wire: "TimeOffId"}

    # A description recorded with the cancellation. It replaces the
    # description of the time off request. If you omit it, the request's
    # description is removed.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", time_off_id="
      @time_off_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response for `CancelTimeOff`.
  class CancelTimeOffResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The identifier or ARN of the resource that is in conflict.
    member resource_id : ::String, "ResourceId"

    # The type of the resource that is in conflict.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The request could not be processed because of a conflict with the
  # current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # The request for `CreateTimeOff`.
  class CreateTimeOffRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Connect Customer instance. This can be the ID or
    # the ARN of the instance. You can [find the instance
    # ID](https://docs.aws.amazon.com/connect/latest/adminguide/find-instance-arn.html)
    # in the Amazon Resource Name (ARN) of the instance.
    member instance_id : ::String, "InstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InstanceId"}

    # **Required.**
    # The identifier of the user who the time off request is for. This can
    # be the ID or the ARN of the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # **Required.**
    # The identifier of the shift activity that defines the type of time off
    # being requested. This can be the ID or the ARN of the shift activity.
    # It must be a time off activity. Activities that aren't set as
    # *Requestable* are accepted.
    member shift_activity_id : ::String, "ShiftActivityId", required: true

    # **Required.**
    # The start of the time off window, inclusive. It must be no earlier
    # than one year before the current date. Connect Customer stores the
    # value as sent, to the millisecond.
    member start_at : ::Time, "StartAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time off window, exclusive. It must be after `StartAt`
    # and no later than 24 months after the current date. Connect Customer
    # stores the value as sent, to the millisecond.
    member end_at : ::Time, "EndAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description recorded on the time off request. If you omit it, the
    # request has no description.
    member description : ::String, "Description"

    # **Required.**
    # Controls who approves the request. `AWAIT_APPROVAL` waits for an
    # `ApproveTimeOff` or `RejectTimeOff` call. `AUTOMATIC` has Connect
    # Customer decide the request. For details, see `CreateTimeOff`.
    member approval_type : (AWS::ConnectScheduling::ApprovalType | ::String), "ApprovalType", converter: AWS::ConnectScheduling::Converters::ApprovalType, required: true

    # Controls what happens when a configured rule fails. `REJECT`, the
    # default, records an `ERROR` and ends the request `REJECTED`, unless
    # the whole window is in the past. `OVERRIDE` records a `WARNING` and
    # ends the request `APPROVED`, like the *Override time off rules* option
    # in the Connect Customer admin website. `OVERRIDE` requires
    # `AUTOMATIC`. With `AWAIT_APPROVAL`, `OVERRIDE` fails with
    # `ValidationException`. Set it on `ApproveTimeOff` instead. `OVERRIDE`
    # never waives `CONFLICTING_TIME_OFF_REQUEST`.
    member rule_failure_action : (AWS::ConnectScheduling::RuleFailureAction | ::String), "RuleFailureAction", converter: AWS::ConnectScheduling::Converters::RuleFailureAction

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If this token matches a
    # previous request, Connect Customer returns the result of that request
    # and doesn't create another time off request. If you don't provide a
    # token, the AWS SDK populates this field. If you reuse a client token
    # with a different request body, the request fails with
    # `ValidationException`. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", shift_activity_id="
      @shift_activity_id.inspect(io)
      io << ", start_at="
      @start_at.inspect(io)
      io << ", end_at="
      @end_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", approval_type="
      @approval_type.inspect(io)
      io << ", rule_failure_action="
      @rule_failure_action.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # The response for `CreateTimeOff`.
  class CreateTimeOffResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the time off request.
    member time_off_id : ::String, "TimeOffId", required: true

    define_shape_methods
  end

  # A length of time, expressed as a value and the unit it is counted in.
  class Duration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of units of time. You can use a negative value to report an
    # overdrawn balance. The value must be within 876,000 hours (100 years)
    # of zero: at most 52,560,000 `MINUTES`, 876,000 `HOURS`, or 36,500
    # `DAYS`.
    member value : ::Int32, "Value", required: true

    # **Required.**
    # The unit the value is counted in.
    member unit : (AWS::ConnectScheduling::DurationUnit | ::String), "Unit", converter: AWS::ConnectScheduling::Converters::DurationUnit, required: true

    define_shape_methods
  end

  # The unit a Duration value is counted in.
  ::AWS::Core.define_aws_enum(::AWS::ConnectScheduling::DurationUnit, DurationUnit,
    {Minutes, "MINUTES", ""},
    {Hours, "HOURS", ""},
    {Days, "DAYS", ""},
  )

  # The request for `GetTimeOff`.
  class GetTimeOffRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Connect Customer instance. This can be the ID or
    # the ARN of the instance. You can [find the instance
    # ID](https://docs.aws.amazon.com/connect/latest/adminguide/find-instance-arn.html)
    # in the Amazon Resource Name (ARN) of the instance.
    member instance_id : ::String, "InstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InstanceId"}

    # **Required.**
    # The identifier of the user who the time off request belongs to. This
    # can be the ID or the ARN of the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # **Required.**
    # The identifier of the time off request. If the time off request
    # doesn't belong to `UserId`, the operation returns
    # `ResourceNotFoundException`.
    member time_off_id : ::String, "TimeOffId", ignore_serialize: true, required: true, http: {location: :label, wire: "TimeOffId"}

    define_shape_methods
  end

  # The response for `GetTimeOff`.
  class GetTimeOffResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the time off request.
    member time_off_id : ::String, "TimeOffId", required: true

    # **Required.**
    # The identifier of the user the time off is for.
    member user_id : ::String, "UserId", required: true

    # **Required.**
    # The identifier of the shift activity for the time off request.
    member shift_activity_id : ::String, "ShiftActivityId", required: true

    # **Required.**
    # The start of the time off window, inclusive, as sent to
    # `CreateTimeOff`.
    member start_at : ::Time, "StartAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time off window, exclusive, as sent to `CreateTimeOff`.
    member end_at : ::Time, "EndAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the time off request.
    #
    # - `PENDING`: Connect Customer is processing a change to the request,
    #   which then changes to another status. An edit in the Connect
    #   Customer admin website can also make a request `PENDING`, so an
    #   `APPROVED` request can become `PENDING` and then end `APPROVED` or
    #   `REJECTED`.
    # - `AWAITING_APPROVAL`: the request is waiting for an `ApproveTimeOff`
    #   or `RejectTimeOff` call.
    member status : (AWS::ConnectScheduling::TimeOffStatus | ::String), "Status", converter: AWS::ConnectScheduling::Converters::TimeOffStatus, required: true

    # **Required.**
    # The identity that created the request. Immutable for the life of the
    # request.
    member created_by : AWS::ConnectScheduling::ActorInfo::Type, "CreatedBy", converter: AWS::ConnectScheduling::ActorInfo, required: true

    # **Required.**
    # The timestamp when the time off request was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the time off request was last modified.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the time off request. `CreateTimeOff` sets it, and
    # `CancelTimeOff` replaces or removes it. An edit in the Connect
    # Customer admin website can also change it. `GetTimeOff` doesn't return
    # descriptions sent with `ApproveTimeOff` or `RejectTimeOff`.
    member description : ::String, "Description"

    # Warnings or failures produced while processing the time off request.
    member validation_results : ::Array(AWS::ConnectScheduling::TimeOffValidationResult), "ValidationResults"

    # The identity that made the most recent `ApproveTimeOff`,
    # `RejectTimeOff`, or `CancelTimeOff` call on the request, or took the
    # same action in the Connect Customer admin website. Absent until one of
    # those actions is taken, including after Connect Customer decides an
    # `AUTOMATIC` request. `UpdatedAt` also changes when a `PENDING` request
    # changes to another status and for other edits, which don't set
    # `UpdatedBy`.
    member updated_by : AWS::ConnectScheduling::ActorInfo::Type, "UpdatedBy", converter: AWS::ConnectScheduling::ActorInfo

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " time_off_id="
      @time_off_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", shift_activity_id="
      @shift_activity_id.inspect(io)
      io << ", start_at="
      @start_at.inspect(io)
      io << ", end_at="
      @end_at.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", validation_results="
      @validation_results.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "Message"

    # The number of seconds to wait before retrying.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request processing failed because of an error or failure with the
  # service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message", http: true
  end

  # The request for `PutTimeOffBalance`.
  class PutTimeOffBalanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Connect Customer instance. This can be the ID or
    # the ARN of the instance. You can [find the instance
    # ID](https://docs.aws.amazon.com/connect/latest/adminguide/find-instance-arn.html)
    # in the Amazon Resource Name (ARN) of the instance.
    member instance_id : ::String, "InstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InstanceId"}

    # **Required.**
    # The identifier of the user whose balance is being updated. This can be
    # the ID or the ARN of the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # **Required.**
    # The identifier of the shift activity that the balance applies to. This
    # can be the ID or the ARN of the shift activity.
    member shift_activity_id : ::String, "ShiftActivityId", ignore_serialize: true, required: true, http: {location: :label, wire: "ShiftActivityId"}

    # **Required.**
    # The new time off balance for the user and activity. It replaces the
    # existing balance.
    member balance : AWS::ConnectScheduling::Duration, "Balance", required: true

    define_shape_methods
  end

  # The response for `PutTimeOffBalance`.
  class PutTimeOffBalanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request for `RejectTimeOff`.
  class RejectTimeOffRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Connect Customer instance. This can be the ID or
    # the ARN of the instance. You can [find the instance
    # ID](https://docs.aws.amazon.com/connect/latest/adminguide/find-instance-arn.html)
    # in the Amazon Resource Name (ARN) of the instance.
    member instance_id : ::String, "InstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InstanceId"}

    # **Required.**
    # The identifier of the user who the time off request belongs to. This
    # can be the ID or the ARN of the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # **Required.**
    # The unique identifier of the time off request to reject. If the time
    # off request doesn't belong to `UserId`, the operation returns
    # `ResourceNotFoundException`.
    member time_off_id : ::String, "TimeOffId", ignore_serialize: true, required: true, http: {location: :label, wire: "TimeOffId"}

    # A description recorded with the rejection, such as the reason.
    # `GetTimeOff` doesn't return it.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", time_off_id="
      @time_off_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response for `RejectTimeOff`.
  class RejectTimeOffResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The identifier or ARN of the resource that was not found.
    member resource_id : ::String, "ResourceId"

    # The type of the resource that was not found.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Controls what happens when a configured rule fails during rule
  # evaluation. `REJECT` records the failure as an `ERROR` and ends the
  # request `REJECTED`. `OVERRIDE` records it as a `WARNING` and ends the
  # request `APPROVED`.
  ::AWS::Core.define_aws_enum(::AWS::ConnectScheduling::RuleFailureAction, RuleFailureAction,
    {Reject, "REJECT", "The failed rule is recorded as an `ERROR` and the request ends `REJECTED`."},
    {Override, "OVERRIDE", "The failed rule is recorded as a `WARNING` instead and the request ends\n`APPROVED`. Overlap with another time off request for the user that is\n`APPROVED` or being approved (`CONFLICTING_TIME_OFF_REQUEST`) is always an\n`ERROR` and is never waived."},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The code of the quota that would be exceeded, for use with the Service
    # Quotas API.
    member quota_code : ::String, "QuotaCode"

    # The code of the service that owns the quota.
    member service_code : ::String, "ServiceCode"

    # The identifier or ARN of the resource whose quota would be exceeded.
    member resource_id : ::String, "ResourceId"

    # The type of the resource whose quota would be exceeded.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "Message"

    # The code of the quota that was throttled, for use with the Service
    # Quotas API.
    member quota_code : ::String, "QuotaCode"

    # The code of the service that owns the quota.
    member service_code : ::String, "ServiceCode"

    # The number of seconds to wait before retrying.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message", http: true
  end

  # The status of a time off request. `PENDING` means Connect Customer is
  # processing a change to the request. `AWAITING_APPROVAL` means the
  # request is waiting for a decision.
  ::AWS::Core.define_aws_enum(::AWS::ConnectScheduling::TimeOffStatus, TimeOffStatus,
    {Pending, "PENDING", "Connect Customer is processing a change to the request, such as a create,\napproval, rejection, or cancellation, or an edit in the Connect Customer\nadmin website. The request changes to another status when processing\ncompletes."},
    {Approved, "APPROVED", "The request passed rule evaluation, or a failed rule was overridden with\n`RuleFailureAction` `OVERRIDE`, and the time off is applied to the user's\nschedule."},
    {Rejected, "REJECTED", "The request was rejected, either explicitly or by a failed rule during\nrule evaluation."},
    {Cancelled, "CANCELLED", "The request is cancelled."},
    {AwaitingApproval, "AWAITING_APPROVAL", "The request is waiting for an `ApproveTimeOff` or `RejectTimeOff`\ndecision."},
  )

  # The specific reason for a time off validation result. New values may be
  # added over time, so treat an unrecognized value as a generic failure of
  # the severity reported with it.
  ::AWS::Core.define_aws_enum(::AWS::ConnectScheduling::TimeOffValidationCode, TimeOffValidationCode,
    {InsufficientUserTimeOffBalance, "INSUFFICIENT_USER_TIME_OFF_BALANCE", "The user's own time off balance for the requested activity is less than\nthe time this request deducts. Connect Customer deducts only working time\nin the request window, not the full window."},
    {InsufficientGroupTimeOffAllowance, "INSUFFICIENT_GROUP_TIME_OFF_ALLOWANCE", "The time off allowance shared by the user's forecast or demand group for\nthe requested activity is too low to cover this request."},
    {InsufficientStaffingGroupTimeOffAllowance, "INSUFFICIENT_STAFFING_GROUP_TIME_OFF_ALLOWANCE", "The daily time off allowance shared by the user's staffing group for the\nrequested activity is too low to cover this request."},
    {ConflictingTimeOffRequest, "CONFLICTING_TIME_OFF_REQUEST", "The requested period overlaps another time off request for the user that\nis `APPROVED` or being approved. On `CreateTimeOff` with `AUTOMATIC`,\noverlapping overtime and voluntary time off activities count too.\n`ApproveTimeOff` cancels them instead."},
  )

  # A warning or failure produced while processing the time off request.
  class TimeOffValidationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The severity of the validation result. `WARNING` is a breach of the
    # configured rules that is not enough to reject the request, either
    # because of the rules configuration or because the caller sent
    # `RuleFailureAction` `OVERRIDE`. `ERROR` is a reason the request was
    # rejected.
    member severity : (AWS::ConnectScheduling::TimeOffValidationSeverity | ::String), "Severity", converter: AWS::ConnectScheduling::Converters::TimeOffValidationSeverity, required: true

    # **Required.**
    # The specific reason for the validation result. New values may be
    # added, so treat an unrecognized value as a generic failure of the
    # reported severity.
    #
    # - `INSUFFICIENT_USER_TIME_OFF_BALANCE`: the user's time off balance
    #   for the activity is less than the time this request deducts. Connect
    #   Customer deducts only working time in the window. For details, see
    #   [How the system calculates time off
    #   deductions](https://docs.aws.amazon.com/connect/latest/adminguide/upload-timeoff-balance.html#how-system-calculates-time-off-deductions)
    #   in the *Connect Customer Administrator Guide*.
    # - `INSUFFICIENT_GROUP_TIME_OFF_ALLOWANCE`: the time off allowance of
    #   the user's forecast group or demand group for the activity is too
    #   low for this request.
    # - `INSUFFICIENT_STAFFING_GROUP_TIME_OFF_ALLOWANCE`: the daily time off
    #   allowance of the user's staffing group for the activity is too low
    #   for this request.
    # - `CONFLICTING_TIME_OFF_REQUEST`: the request overlaps another time
    #   off request for the user that is `APPROVED` or being approved.
    #   Requests in `AWAITING_APPROVAL` don't count. For `CreateTimeOff`
    #   with `AUTOMATIC`, overlapping overtime and voluntary time off also
    #   count.
    member code : (AWS::ConnectScheduling::TimeOffValidationCode | ::String), "Code", converter: AWS::ConnectScheduling::Converters::TimeOffValidationCode, required: true

    define_shape_methods
  end

  # The severity of a time off validation result.
  ::AWS::Core.define_aws_enum(::AWS::ConnectScheduling::TimeOffValidationSeverity, TimeOffValidationSeverity,
    {Warning, "WARNING", "This validation result is a breach of the configured rules that is not\nsufficient to reject the request, either due to rules configuration or\nbecause the caller sent `RuleFailureAction` `OVERRIDE`."},
    {Error, "ERROR", "This validation result is a reason the request was rejected."},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The reason the input failed validation. Branch on this value rather
    # than on the message wording.
    member reason : (AWS::ConnectScheduling::ValidationExceptionReason | ::String), "Reason", converter: AWS::ConnectScheduling::Converters::ValidationExceptionReason

    # The specific input fields that failed validation, when `Reason` is
    # `FIELD_VALIDATION_FAILED`.
    member field_list : ::Array(AWS::ConnectScheduling::ValidationExceptionField), "FieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # An input field that failed validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to the field that failed validation, using JSON pointer-style
    # dotted notation for nested members.
    member name : ::String, "Name", required: true

    # **Required.**
    # A message describing why the field failed validation.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  # The reason an input failed validation. New values may be added over
  # time, so treat an unrecognized value as a generic validation failure.
  ::AWS::Core.define_aws_enum(::AWS::ConnectScheduling::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", "The request referenced an operation that does not exist."},
    {CannotParse, "CANNOT_PARSE", "The request body could not be parsed."},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", "One or more input fields failed validation. See `FieldList`."},
    {Other, "OTHER", "The input is invalid for a reason not covered by the other values."},
  )
end
