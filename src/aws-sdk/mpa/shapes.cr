require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MPA
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message for the `AccessDeniedException` error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action. Check your
  # permissions, and try again.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MPA::ActionCompletionStrategy, ActionCompletionStrategy,
    {AutoCompletionUponApproval, "AUTO_COMPLETION_UPON_APPROVAL", ""},
  )

  # Additional security requirements applied to a session or invitation
  #
  # - `APPROVER_VERIFICATION_REQUIRED`: Approvers will be required to
  #   perform an MFA challenge to vote
  ::AWS::Core.define_aws_enum(::AWS::MPA::AdditionalSecurityRequirement, AdditionalSecurityRequirement,
    {ApproverVerificationRequired, "APPROVER_VERIFICATION_REQUIRED", ""},
  )

  # Strategy for how an approval team grants approval.
  module ApprovalStrategy
    module Readers
      define_variant_readers(
        {as_mof_n, Variants::MofN, AWS::MPA::MofNApprovalStrategy},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Minimum number of approvals (M) required for a total number of
      # approvers (N).
      class MofN
        getter value : AWS::MPA::MofNApprovalStrategy

        def initialize(@value : AWS::MPA::MofNApprovalStrategy)
        end

        include Readers
        override_variant_reader(as_mof_n, AWS::MPA::MofNApprovalStrategy)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MPA::MofNApprovalStrategy.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MofN | Unknown

    define_variant_factories(
      {mof_n, MofN, AWS::MPA::MofNApprovalStrategy},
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
                 when "MofN" then Variants::MofN.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ApprovalStrategy",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ApprovalStrategy",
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
              in Variants::MofN then "MofN"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MPA::ApprovalStrategy::Unknown"))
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
        pull.read_array { arr << ::AWS::MPA::ApprovalStrategy.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MPA::ApprovalStrategy.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MPA::ApprovalStrategy.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MPA::ApprovalStrategy.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains details for how an approval team grants approval.
  module ApprovalStrategyResponse
    module Readers
      define_variant_readers(
        {as_mof_n, Variants::MofN, AWS::MPA::MofNApprovalStrategy},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Minimum number of approvals (M) required for a total number of
      # approvers (N).
      class MofN
        getter value : AWS::MPA::MofNApprovalStrategy

        def initialize(@value : AWS::MPA::MofNApprovalStrategy)
        end

        include Readers
        override_variant_reader(as_mof_n, AWS::MPA::MofNApprovalStrategy)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MPA::MofNApprovalStrategy.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MofN | Unknown

    define_variant_factories(
      {mof_n, MofN, AWS::MPA::MofNApprovalStrategy},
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
                 when "MofN" then Variants::MofN.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ApprovalStrategyResponse",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ApprovalStrategyResponse",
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
              in Variants::MofN then "MofN"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MPA::ApprovalStrategyResponse::Unknown"))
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
        pull.read_array { arr << ::AWS::MPA::ApprovalStrategyResponse.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MPA::ApprovalStrategyResponse.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MPA::ApprovalStrategyResponse.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MPA::ApprovalStrategyResponse.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains details for an approver.
  class ApprovalTeamRequestApprover
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID for the user.
    member primary_identity_id : ::String, "PrimaryIdentityId", required: true

    # **Required.**
    # Amazon Resource Name (ARN) for the identity source. The identity
    # source manages the user authentication for approvers.
    member primary_identity_source_arn : ::String, "PrimaryIdentitySourceArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MPA::ApprovalTeamStatus, ApprovalTeamStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Pending, "PENDING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MPA::ApprovalTeamStatusCode, ApprovalTeamStatusCode,
    {Validating, "VALIDATING", ""},
    {PendingActivation, "PENDING_ACTIVATION", ""},
    {FailedValidation, "FAILED_VALIDATION", ""},
    {FailedActivation, "FAILED_ACTIVATION", ""},
    {UpdatePendingApproval, "UPDATE_PENDING_APPROVAL", ""},
    {UpdatePendingActivation, "UPDATE_PENDING_ACTIVATION", ""},
    {UpdateFailedApproval, "UPDATE_FAILED_APPROVAL", ""},
    {UpdateFailedActivation, "UPDATE_FAILED_ACTIVATION", ""},
    {UpdateFailedValidation, "UPDATE_FAILED_VALIDATION", ""},
    {DeletePendingLocking, "DELETE_PENDING_LOCKING", ""},
    {DeletePendingApproval, "DELETE_PENDING_APPROVAL", ""},
    {DeleteFailedApproval, "DELETE_FAILED_APPROVAL", ""},
    {DeleteFailedValidation, "DELETE_FAILED_VALIDATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MPA::ApproverLastActivity, ApproverLastActivity,
    {Voted, "VOTED", ""},
    {Baselined, "BASELINED", ""},
    {RespondedToInvitation, "RESPONDED_TO_INVITATION", ""},
  )

  class CancelSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the session.
    member session_arn : ::String, "SessionArn", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionArn"}

    define_shape_methods
  end

  class CancelSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message for the `ConflictException` error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request cannot be completed because it conflicts with the current
  # state of a resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateApprovalTeamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # populates this field.
    #
    # **Note:**
    #
    # **What is idempotency?**
    #
    # When you make a mutating API request, the request typically returns a
    # result before the operation's asynchronous workflows have completed.
    # Operations might also time out or encounter other server issues before
    # they complete, even though the request has already returned a result.
    # This could make it difficult to determine whether the request
    # succeeded or not, and could lead to multiple retries to ensure that
    # the operation completes successfully. However, if the original request
    # and the subsequent retries are successful, the operation is completed
    # multiple times. This means that you might create more resources than
    # you intended.
    #
    # *Idempotency* ensures that an API request completes no more than one
    # time. With an idempotent request, if the original request completes
    # successfully, any subsequent retries complete successfully without
    # performing any further actions.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # An `ApprovalStrategy` object. Contains details for how the team grants
    # approval.
    member approval_strategy : AWS::MPA::ApprovalStrategy::Type, "ApprovalStrategy", converter: AWS::MPA::ApprovalStrategy, required: true

    # **Required.**
    # An array of `ApprovalTeamRequesterApprovers` objects. Contains details
    # for the approvers in the team.
    member approvers : ::Array(AWS::MPA::ApprovalTeamRequestApprover), "Approvers", required: true

    # **Required.**
    # Description for the team.
    member description : ::String, "Description", required: true

    # **Required.**
    # An array of `PolicyReference` objects. Contains a list of policies
    # that define the permissions for team resources.
    member policies : ::Array(AWS::MPA::PolicyReference), "Policies", required: true

    # **Required.**
    # Name of the team.
    member name : ::String, "Name", required: true

    # Tags you want to attach to the team.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", approval_strategy="
      @approval_strategy.inspect(io)
      io << ", approvers="
      @approvers.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", policies="
      @policies.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateApprovalTeamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Timestamp when the team was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter

    # Amazon Resource Name (ARN) for the team that was created.
    member arn : ::String, "Arn"

    # Name of the team that was created.
    member name : ::String, "Name"

    # Version ID for the team that was created. When a team is updated, the
    # version ID changes.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  class CreateIdentitySourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A `IdentitySourceParameters` object. Contains details for the resource
    # that provides identities to the identity source. For example, an IAM
    # Identity Center instance.
    member identity_source_parameters : AWS::MPA::IdentitySourceParameters, "IdentitySourceParameters", required: true

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # populates this field.
    #
    # **Note:**
    #
    # **What is idempotency?**
    #
    # When you make a mutating API request, the request typically returns a
    # result before the operation's asynchronous workflows have completed.
    # Operations might also time out or encounter other server issues before
    # they complete, even though the request has already returned a result.
    # This could make it difficult to determine whether the request
    # succeeded or not, and could lead to multiple retries to ensure that
    # the operation completes successfully. However, if the original request
    # and the subsequent retries are successful, the operation is completed
    # multiple times. This means that you might create more resources than
    # you intended.
    #
    # *Idempotency* ensures that an API request completes no more than one
    # time. With an idempotent request, if the original request completes
    # successfully, any subsequent retries complete successfully without
    # performing any further actions.
    member client_token : ::String, "ClientToken"

    # Tag you want to attach to the identity source.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_source_parameters="
      @identity_source_parameters.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateIdentitySourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of resource that provided identities to the identity source.
    # For example, an IAM Identity Center instance.
    member identity_source_type : (AWS::MPA::IdentitySourceType | ::String), "IdentitySourceType", converter: AWS::MPA::Converters::IdentitySourceType

    # Amazon Resource Name (ARN) for the identity source that was created.
    member identity_source_arn : ::String, "IdentitySourceArn"

    # Timestamp when the identity source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class DeleteIdentitySourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for identity source.
    member identity_source_arn : ::String, "IdentitySourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentitySourceArn"}

    define_shape_methods
  end

  class DeleteInactiveApprovalTeamVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amaazon Resource Name (ARN) for the team.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # **Required.**
    # Version ID for the team.
    member version_id : ::String, "VersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionId"}

    define_shape_methods
  end

  class DeleteInactiveApprovalTeamVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains details about a service that prevented an approval team from
  # being deleted.
  class DeletionFailureDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the service that prevented the team from being deleted.
    member service_name : ::String, "ServiceName"

    define_shape_methods
  end

  # Contains the filter to apply to requests. You can specify up to 10
  # filters for a request.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of the filter to use.
    #
    # **Note:**
    #
    # **Supported filters**
    #
    # The supported filters for ListSessions are: `ActionName`,
    # `SessionStatus`, and `InitationTime`.
    member field_name : (AWS::MPA::FilterField | ::String), "FieldName", converter: AWS::MPA::Converters::FilterField

    # Operator to use for filtering.
    #
    # - `EQ`: Equal to the specified value
    # - `NE`: Not equal to the specified value
    # - `GT`: Greater than the specified value
    # - `LT`: Less than the specified value
    # - `GTE`: Greater than or equal to the specified value
    # - `LTE`: Less than or equal to the specified value
    # - `CONTAINS`: Contains the specified value
    # - `NOT_CONTAINS`: Does not contain the specified value
    # - `BETWEEN`: Between two values, inclusive of the specified values.
    #
    # **Note:**
    #
    # **Supported operators for each filter**:
    #
    # - `ActionName`: `EQ` | `NE` | `CONTAINS` | `NOT_CONTAINS`
    # - `SessionStatus`: `EQ` | `NE`
    # - `InitiationTime`: `GT` | `LT` | `GTE` | `LTE` | `BETWEEN`
    member operator : (AWS::MPA::Operator | ::String), "Operator", converter: AWS::MPA::Converters::Operator

    # Value to use for filtering. For the `BETWEEN` operator, specify values
    # in the format `a AND b` (`AND` is case-insensitive).
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MPA::FilterField, FilterField,
    {ActionName, "ActionName", ""},
    {ApprovalTeamName, "ApprovalTeamName", ""},
    {VotingTime, "VotingTime", ""},
    {Vote, "Vote", ""},
    {SessionStatus, "SessionStatus", ""},
    {InitiationTime, "InitiationTime", ""},
  )

  class GetApprovalTeamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the team.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetApprovalTeamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Timestamp when the team was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter

    # An `ApprovalStrategyResponse` object. Contains details for how the
    # team grants approval.
    member approval_strategy : AWS::MPA::ApprovalStrategyResponse::Type, "ApprovalStrategy", converter: AWS::MPA::ApprovalStrategyResponse

    # Total number of approvers in the team.
    member number_of_approvers : ::Int32, "NumberOfApprovers"

    # An array of `GetApprovalTeamResponseApprover` objects. Contains
    # details for the approvers in the team.
    member approvers : ::Array(AWS::MPA::GetApprovalTeamResponseApprover), "Approvers"

    # Amazon Resource Name (ARN) for the team.
    member arn : ::String, "Arn"

    # Description for the team.
    member description : ::String, "Description"

    # Name of the approval team.
    member name : ::String, "Name"

    # Status for the team. For more information, see [Team
    # health](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-health.html)
    # in the *Multi-party approval User Guide*.
    member status : (AWS::MPA::ApprovalTeamStatus | ::String), "Status", converter: AWS::MPA::Converters::ApprovalTeamStatus

    # Status code for the approval team. For more information, see [Team
    # health](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-health.html)
    # in the *Multi-party approval User Guide*.
    member status_code : (AWS::MPA::ApprovalTeamStatusCode | ::String), "StatusCode", converter: AWS::MPA::Converters::ApprovalTeamStatusCode

    # Message describing the status for the team.
    member status_message : ::String, "StatusMessage"

    # Amazon Resource Name (ARN) for the session.
    member update_session_arn : ::String, "UpdateSessionArn"

    # Version ID for the team.
    member version_id : ::String, "VersionId"

    # An array of `PolicyReference` objects. Contains a list of policies
    # that define the permissions for team resources.
    member policies : ::Array(AWS::MPA::PolicyReference), "Policies"

    # Timestamp when the team was last updated.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::DateTimeStringConverter

    # A `PendingUpdate` object. Contains details for the pending updates for
    # the team, if applicable.
    member pending_update : AWS::MPA::PendingUpdate, "PendingUpdate"

    # An array of `DeletionFailureDetail` objects. Contains details about
    # the services that prevented the team from being deleted. Returned only
    # when the team's status code is `DELETE_FAILED_VALIDATION`.
    member deletion_failure_details : ::Array(AWS::MPA::DeletionFailureDetail), "DeletionFailureDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " creation_time="
      @creation_time.inspect(io)
      io << ", approval_strategy="
      @approval_strategy.inspect(io)
      io << ", number_of_approvers="
      @number_of_approvers.inspect(io)
      io << ", approvers="
      @approvers.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_code="
      @status_code.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", update_session_arn="
      @update_session_arn.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", policies="
      @policies.inspect(io)
      io << ", last_update_time="
      @last_update_time.inspect(io)
      io << ", pending_update="
      @pending_update.inspect(io)
      io << ", deletion_failure_details="
      @deletion_failure_details.inspect(io)
      io << ">"
    end
  end

  # Contains details for an approver.
  class GetApprovalTeamResponseApprover
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID for the approver.
    member approver_id : ::String, "ApproverId"

    # Timestamp when the approver responded to an approval team invitation.
    member response_time : ::Time, "ResponseTime", converter: AWS::JSON::DateTimeStringConverter

    # ID for the user.
    member primary_identity_id : ::String, "PrimaryIdentityId"

    # Amazon Resource Name (ARN) for the identity source. The identity
    # source manages the user authentication for approvers.
    member primary_identity_source_arn : ::String, "PrimaryIdentitySourceArn"

    # Status for the identity source. For example, if an approver has
    # accepted a team invitation with a user authentication method managed
    # by the identity source.
    member primary_identity_status : (AWS::MPA::IdentityStatus | ::String), "PrimaryIdentityStatus", converter: AWS::MPA::Converters::IdentityStatus

    # Last Activity performed by the approver.
    member last_activity : (AWS::MPA::ApproverLastActivity | ::String), "LastActivity", converter: AWS::MPA::Converters::ApproverLastActivity

    # Timestamp when the approver last responded to an operation or
    # invitation request.
    member last_activity_time : ::Time, "LastActivityTime", converter: AWS::JSON::DateTimeStringConverter

    # Amazon Resource Name (ARN) for the pending baseline session.
    member pending_baseline_session_arn : ::String, "PendingBaselineSessionArn"

    # Multi-factor authentication configuration for the approver
    member mfa_methods : ::Array(AWS::MPA::MfaMethod), "MfaMethods"

    define_shape_methods
  end

  class GetIdentitySourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the identity source.
    member identity_source_arn : ::String, "IdentitySourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentitySourceArn"}

    define_shape_methods
  end

  class GetIdentitySourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of resource that provided identities to the identity source.
    # For example, an IAM Identity Center instance.
    member identity_source_type : (AWS::MPA::IdentitySourceType | ::String), "IdentitySourceType", converter: AWS::MPA::Converters::IdentitySourceType

    # A `IdentitySourceParameters` object. Contains details for the resource
    # that provides identities to the identity source. For example, an IAM
    # Identity Center instance.
    member identity_source_parameters : AWS::MPA::IdentitySourceParametersForGet::Type, "IdentitySourceParameters", converter: AWS::MPA::IdentitySourceParametersForGet

    # Amazon Resource Name (ARN) for the identity source.
    member identity_source_arn : ::String, "IdentitySourceArn"

    # Timestamp when the identity source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter

    # Status for the identity source. For example, if the identity source is
    # `ACTIVE`.
    member status : (AWS::MPA::IdentitySourceStatus | ::String), "Status", converter: AWS::MPA::Converters::IdentitySourceStatus

    # Status code of the identity source.
    member status_code : (AWS::MPA::IdentitySourceStatusCode | ::String), "StatusCode", converter: AWS::MPA::Converters::IdentitySourceStatusCode

    # Message describing the status for the identity source.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  class GetPolicyVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the policy.
    member policy_version_arn : ::String, "PolicyVersionArn", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyVersionArn"}

    define_shape_methods
  end

  class GetPolicyVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A `PolicyVersion` object. Contains details for the version of the
    # policy. Policies define the permissions for team resources.
    member policy_version : AWS::MPA::PolicyVersion, "PolicyVersion", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_version="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Name of the policy.
    member policy_name : ::String, "PolicyName", required: true

    # **Required.**
    # The type of policy.
    member policy_type : (AWS::MPA::PolicyType | ::String), "PolicyType", converter: AWS::MPA::Converters::PolicyType, required: true

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) for the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The type of policy
    member policy_type : (AWS::MPA::PolicyType | ::String), "PolicyType", converter: AWS::MPA::Converters::PolicyType, required: true

    # **Required.**
    # Name of the policy.
    member policy_name : ::String, "PolicyName", required: true

    # **Required.**
    # Document that contains the contents for the policy.
    member policy_document : ::String, "PolicyDocument", required: true

    # Amazon Resource Name (ARN) for the policy version.
    member policy_version_arn : ::String, "PolicyVersionArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", policy_type="
      @policy_type.inspect(io)
      io << ", policy_name="
      @policy_name.inspect(io)
      io << ", policy_document="
      io << "[REDACTED]"
      io << ", policy_version_arn="
      @policy_version_arn.inspect(io)
      io << ">"
    end
  end

  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the session.
    member session_arn : ::String, "SessionArn", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionArn"}

    define_shape_methods
  end

  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) for the session.
    member session_arn : ::String, "SessionArn"

    # Amazon Resource Name (ARN) for the approval team.
    member approval_team_arn : ::String, "ApprovalTeamArn"

    # Name of the approval team.
    member approval_team_name : ::String, "ApprovalTeamName"

    # Amazon Resource Name (ARN) for the protected operation.
    member protected_resource_arn : ::String, "ProtectedResourceArn"

    # An `ApprovalStrategyResponse` object. Contains details for how the
    # team grants approval
    member approval_strategy : AWS::MPA::ApprovalStrategyResponse::Type, "ApprovalStrategy", converter: AWS::MPA::ApprovalStrategyResponse

    # Total number of approvers in the session.
    member number_of_approvers : ::Int32, "NumberOfApprovers"

    # Timestamp when the session was initiated.
    member initiation_time : ::Time, "InitiationTime", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the session will expire.
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the session completed.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::DateTimeStringConverter

    # Description for the session.
    member description : ::String, "Description"

    # Metadata for the session.
    member metadata : ::Hash(::String, ::String), "Metadata"

    # Status for the session. For example, if the team has approved the
    # requested operation.
    member status : (AWS::MPA::SessionStatus | ::String), "Status", converter: AWS::MPA::Converters::SessionStatus

    # Status code of the session.
    member status_code : (AWS::MPA::SessionStatusCode | ::String), "StatusCode", converter: AWS::MPA::Converters::SessionStatusCode

    # Message describing the status for session.
    member status_message : ::String, "StatusMessage"

    # Status for the protected operation. For example, if the operation is
    # `PENDING`.
    member execution_status : (AWS::MPA::SessionExecutionStatus | ::String), "ExecutionStatus", converter: AWS::MPA::Converters::SessionExecutionStatus

    # Name of the protected operation.
    member action_name : ::String, "ActionName"

    # [Service
    # principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#principal-services)
    # for the service associated with the protected operation.
    member requester_service_principal : ::String, "RequesterServicePrincipal"

    # [IAM
    # principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/intro-structure.html#intro-structure-request)
    # that made the operation request.
    member requester_principal_arn : ::String, "RequesterPrincipalArn"

    # ID for the account that made the operation request.
    member requester_account_id : ::String, "RequesterAccountId"

    # Amazon Web Services Region where the operation request originated.
    member requester_region : ::String, "RequesterRegion"

    # Message from the account that made the operation request
    member requester_comment : ::String, "RequesterComment"

    # Strategy for executing the protected operation.
    # `AUTO_COMPLETION_UPON_APPROVAL` means the operation is automatically
    # executed using the requester's permissions, if approved.
    member action_completion_strategy : (AWS::MPA::ActionCompletionStrategy | ::String), "ActionCompletionStrategy", converter: AWS::MPA::Converters::ActionCompletionStrategy

    # An array of `GetSessionResponseApproverResponse` objects. Contains
    # details for approver responses in the session.
    member approver_responses : ::Array(AWS::MPA::GetSessionResponseApproverResponse), "ApproverResponses"

    # A list of `AdditionalSecurityRequirement` applied to the session.
    member additional_security_requirements : ::Array((AWS::MPA::AdditionalSecurityRequirement | ::String)), "AdditionalSecurityRequirements", converter: ::JSON::ArrayConverter(AWS::MPA::Converters::AdditionalSecurityRequirement)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_arn="
      @session_arn.inspect(io)
      io << ", approval_team_arn="
      @approval_team_arn.inspect(io)
      io << ", approval_team_name="
      @approval_team_name.inspect(io)
      io << ", protected_resource_arn="
      @protected_resource_arn.inspect(io)
      io << ", approval_strategy="
      @approval_strategy.inspect(io)
      io << ", number_of_approvers="
      @number_of_approvers.inspect(io)
      io << ", initiation_time="
      @initiation_time.inspect(io)
      io << ", expiration_time="
      @expiration_time.inspect(io)
      io << ", completion_time="
      @completion_time.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", status_code="
      @status_code.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", execution_status="
      @execution_status.inspect(io)
      io << ", action_name="
      @action_name.inspect(io)
      io << ", requester_service_principal="
      @requester_service_principal.inspect(io)
      io << ", requester_principal_arn="
      @requester_principal_arn.inspect(io)
      io << ", requester_account_id="
      @requester_account_id.inspect(io)
      io << ", requester_region="
      @requester_region.inspect(io)
      io << ", requester_comment="
      io << "[REDACTED]"
      io << ", action_completion_strategy="
      @action_completion_strategy.inspect(io)
      io << ", approver_responses="
      @approver_responses.inspect(io)
      io << ", additional_security_requirements="
      @additional_security_requirements.inspect(io)
      io << ">"
    end
  end

  # Contains details for an approver response in an approval session.
  class GetSessionResponseApproverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID for the approver.
    member approver_id : ::String, "ApproverId"

    # Amazon Resource Name (ARN) for the identity source. The identity
    # source manages the user authentication for approvers.
    member identity_source_arn : ::String, "IdentitySourceArn"

    # ID for the identity source. The identity source manages the user
    # authentication for approvers.
    member identity_id : ::String, "IdentityId"

    # Response to the operation request.
    member response : (AWS::MPA::SessionResponse | ::String), "Response", converter: AWS::MPA::Converters::SessionResponse

    # Timestamp when a approver responded to the operation request.
    member response_time : ::Time, "ResponseTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # IAM Identity Center credentials. For more information see, [IAM Identity
  # Center](http://aws.amazon.com/identity-center/) .
  class IamIdentityCenter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the IAM Identity Center instance.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # Amazon Web Services Region where the IAM Identity Center instance is
    # located.
    member region : ::String, "Region", required: true

    define_shape_methods
  end

  # IAM Identity Center credentials. For more information see, [IAM Identity
  # Center](http://aws.amazon.com/identity-center/) .
  class IamIdentityCenterForGet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) for the IAM Identity Center instance.
    member instance_arn : ::String, "InstanceArn"

    # URL for the approval portal associated with the IAM Identity Center
    # instance.
    member approval_portal_url : ::String, "ApprovalPortalUrl"

    # Amazon Web Services Region where the IAM Identity Center instance is
    # located.
    member region : ::String, "Region"

    define_shape_methods
  end

  # IAM Identity Center credentials. For more information see, [IAM Identity
  # Center](http://aws.amazon.com/identity-center/) .
  class IamIdentityCenterForList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) for the IAM Identity Center instance.
    member instance_arn : ::String, "InstanceArn"

    # URL for the approval portal associated with the IAM Identity Center
    # instance.
    member approval_portal_url : ::String, "ApprovalPortalUrl"

    # Amazon Web Services Region where the IAM Identity Center instance is
    # located.
    member region : ::String, "Region"

    define_shape_methods
  end

  # Contains details for an identity source. For more information, see
  # [Identity
  # source](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-concepts.html)
  # in the *Multi-party approval User Guide*.
  class IdentitySourceForList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of resource that provided identities to the identity source.
    # For example, an IAM Identity Center instance.
    member identity_source_type : (AWS::MPA::IdentitySourceType | ::String), "IdentitySourceType", converter: AWS::MPA::Converters::IdentitySourceType

    # A `IdentitySourceParametersForList` object. Contains details for the
    # resource that provides identities to the identity source. For example,
    # an IAM Identity Center instance.
    member identity_source_parameters : AWS::MPA::IdentitySourceParametersForList::Type, "IdentitySourceParameters", converter: AWS::MPA::IdentitySourceParametersForList

    # Amazon Resource Name (ARN) for the identity source.
    member identity_source_arn : ::String, "IdentitySourceArn"

    # Timestamp when the identity source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter

    # Status for the identity source. For example, if the identity source is
    # `ACTIVE`.
    member status : (AWS::MPA::IdentitySourceStatus | ::String), "Status", converter: AWS::MPA::Converters::IdentitySourceStatus

    # Status code of the identity source.
    member status_code : (AWS::MPA::IdentitySourceStatusCode | ::String), "StatusCode", converter: AWS::MPA::Converters::IdentitySourceStatusCode

    # Message describing the status for the identity source.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  # Contains details for the resource that provides identities to the
  # identity source. For example, an IAM Identity Center instance.
  class IdentitySourceParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # IAM Identity Center credentials.
    member iam_identity_center : AWS::MPA::IamIdentityCenter, "IamIdentityCenter"

    define_shape_methods
  end

  # Contains details for the resource that provides identities to the identity
  # source. For example, an IAM Identity Center instance. For more
  # information, see [Identity
  # source](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-concepts.html)
  # in the *Multi-party approval User Guide*.
  module IdentitySourceParametersForGet
    module Readers
      define_variant_readers(
        {as_iam_identity_center, Variants::IamIdentityCenter, AWS::MPA::IamIdentityCenterForGet},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # IAM Identity Center credentials.
      class IamIdentityCenter
        getter value : AWS::MPA::IamIdentityCenterForGet

        def initialize(@value : AWS::MPA::IamIdentityCenterForGet)
        end

        include Readers
        override_variant_reader(as_iam_identity_center, AWS::MPA::IamIdentityCenterForGet)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MPA::IamIdentityCenterForGet.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IamIdentityCenter | Unknown

    define_variant_factories(
      {iam_identity_center, IamIdentityCenter, AWS::MPA::IamIdentityCenterForGet},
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
                 when "IamIdentityCenter" then Variants::IamIdentityCenter.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdentitySourceParametersForGet",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdentitySourceParametersForGet",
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
              in Variants::IamIdentityCenter then "IamIdentityCenter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MPA::IdentitySourceParametersForGet::Unknown"))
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
        pull.read_array { arr << ::AWS::MPA::IdentitySourceParametersForGet.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MPA::IdentitySourceParametersForGet.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MPA::IdentitySourceParametersForGet.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MPA::IdentitySourceParametersForGet.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains details for the resource that provides identities to the identity
  # source. For example, an IAM Identity Center instance. For more
  # information, see [Identity
  # source](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-concepts.html)
  # in the *Multi-party approval User Guide*.
  module IdentitySourceParametersForList
    module Readers
      define_variant_readers(
        {as_iam_identity_center, Variants::IamIdentityCenter, AWS::MPA::IamIdentityCenterForList},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # IAM Identity Center credentials.
      class IamIdentityCenter
        getter value : AWS::MPA::IamIdentityCenterForList

        def initialize(@value : AWS::MPA::IamIdentityCenterForList)
        end

        include Readers
        override_variant_reader(as_iam_identity_center, AWS::MPA::IamIdentityCenterForList)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MPA::IamIdentityCenterForList.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IamIdentityCenter | Unknown

    define_variant_factories(
      {iam_identity_center, IamIdentityCenter, AWS::MPA::IamIdentityCenterForList},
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
                 when "IamIdentityCenter" then Variants::IamIdentityCenter.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdentitySourceParametersForList",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdentitySourceParametersForList",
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
              in Variants::IamIdentityCenter then "IamIdentityCenter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MPA::IdentitySourceParametersForList::Unknown"))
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
        pull.read_array { arr << ::AWS::MPA::IdentitySourceParametersForList.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MPA::IdentitySourceParametersForList.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MPA::IdentitySourceParametersForList.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MPA::IdentitySourceParametersForList.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MPA::IdentitySourceStatus, IdentitySourceStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MPA::IdentitySourceStatusCode, IdentitySourceStatusCode,
    {AccessDenied, "ACCESS_DENIED", ""},
    {DeletionFailed, "DELETION_FAILED", ""},
    {IdcInstanceNotFound, "IDC_INSTANCE_NOT_FOUND", ""},
    {IdcInstanceNotValid, "IDC_INSTANCE_NOT_VALID", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MPA::IdentitySourceType, IdentitySourceType,
    {IamIdentityCenter, "IAM_IDENTITY_CENTER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MPA::IdentityStatus, IdentityStatus,
    {Pending, "PENDING", ""},
    {Accepted, "ACCEPTED", ""},
    {Rejected, "REJECTED", ""},
    {Invalid, "INVALID", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message for the `InternalServerException` error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The service encountered an internal error. Try your request again. If
  # the problem persists, contact Amazon Web Services Support.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message for the `InvalidParameterException` error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request contains an invalid parameter value.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "Message"
  end

  class ListApprovalTeamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListApprovalTeamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken"

    # An array of `ListApprovalTeamsResponseApprovalTeam` objects. Contains
    # details for approval teams.
    member approval_teams : ::Array(AWS::MPA::ListApprovalTeamsResponseApprovalTeam), "ApprovalTeams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", approval_teams="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details for an approval team
  class ListApprovalTeamsResponseApprovalTeam
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Timestamp when the team was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter

    # An `ApprovalStrategyResponse` object. Contains details for how an
    # approval team grants approval.
    member approval_strategy : AWS::MPA::ApprovalStrategyResponse::Type, "ApprovalStrategy", converter: AWS::MPA::ApprovalStrategyResponse

    # Total number of approvers in the team.
    member number_of_approvers : ::Int32, "NumberOfApprovers"

    # Amazon Resource Name (ARN) for the team.
    member arn : ::String, "Arn"

    # Name of the team.
    member name : ::String, "Name"

    # Description for the team.
    member description : ::String, "Description"

    # Status for the team. For more information, see [Team
    # health](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-health.html)
    # in the *Multi-party approval User Guide*.
    member status : (AWS::MPA::ApprovalTeamStatus | ::String), "Status", converter: AWS::MPA::Converters::ApprovalTeamStatus

    # Status code for the team. For more information, see [Team
    # health](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-health.html)
    # in the *Multi-party approval User Guide*.
    member status_code : (AWS::MPA::ApprovalTeamStatusCode | ::String), "StatusCode", converter: AWS::MPA::Converters::ApprovalTeamStatusCode

    # Message describing the status for the team.
    member status_message : ::String, "StatusMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " creation_time="
      @creation_time.inspect(io)
      io << ", approval_strategy="
      @approval_strategy.inspect(io)
      io << ", number_of_approvers="
      @number_of_approvers.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", status_code="
      @status_code.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ">"
    end
  end

  class ListIdentitySourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListIdentitySourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken"

    # A `IdentitySources`. Contains details for identity sources.
    member identity_sources : ::Array(AWS::MPA::IdentitySourceForList), "IdentitySources"

    define_shape_methods
  end

  class ListPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken"

    # An array of `Policy` objects. Contains a list of policies that define
    # the permissions for team resources.
    member policies : ::Array(AWS::MPA::Policy), "Policies"

    define_shape_methods
  end

  class ListPolicyVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # Amazon Resource Name (ARN) for the policy.
    member policy_arn : ::String, "PolicyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyArn"}

    define_shape_methods
  end

  class ListPolicyVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken"

    # An array of `PolicyVersionSummary` objects. Contains details for the
    # version of the policies that define the permissions for team
    # resources.
    member policy_versions : ::Array(AWS::MPA::PolicyVersionSummary), "PolicyVersions"

    define_shape_methods
  end

  class ListResourcePoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListResourcePoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken"

    # An array of `ListResourcePoliciesResponseResourcePolicy` objects.
    # Contains details about the policy for the resource.
    member resource_policies : ::Array(AWS::MPA::ListResourcePoliciesResponseResourcePolicy), "ResourcePolicies"

    define_shape_methods
  end

  # Contains details about a policy for a resource.
  class ListResourcePoliciesResponseResourcePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) for policy.
    member policy_arn : ::String, "PolicyArn"

    # The type of policy.
    member policy_type : (AWS::MPA::PolicyType | ::String), "PolicyType", converter: AWS::MPA::Converters::PolicyType

    # Name of the policy.
    member policy_name : ::String, "PolicyName"

    define_shape_methods
  end

  class ListSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the approval team.
    member approval_team_arn : ::String, "ApprovalTeamArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApprovalTeamArn"}

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken"

    # An array of `Filter` objects. Contains the filter to apply when
    # listing sessions.
    member filters : ::Array(AWS::MPA::Filter), "Filters"

    define_shape_methods
  end

  class ListSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a next call to the operation to get more output. You can
    # repeat this until the `NextToken` response element returns `null`.
    member next_token : ::String, "NextToken"

    # An array of `ListSessionsResponseSession` objects. Contains details
    # for the sessions.
    member sessions : ::Array(AWS::MPA::ListSessionsResponseSession), "Sessions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", sessions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details for an approval session. For more information, see
  # [Session](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-health.html)
  # in the *Multi-party approval User Guide*
  class ListSessionsResponseSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) for the session.
    member session_arn : ::String, "SessionArn"

    # Name of the approval team.
    member approval_team_name : ::String, "ApprovalTeamName"

    # Amazon Resource Name (ARN) for the approval team.
    member approval_team_arn : ::String, "ApprovalTeamArn"

    # Timestamp when the session was initiated.
    member initiation_time : ::Time, "InitiationTime", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the session was expire.
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the session was completed.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::DateTimeStringConverter

    # Description for the team.
    member description : ::String, "Description"

    # Name of the protected operation.
    member action_name : ::String, "ActionName"

    # Amazon Resource Name (ARN) for the protected operation.
    member protected_resource_arn : ::String, "ProtectedResourceArn"

    # [Service
    # principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#principal-services)
    # for the service associated with the protected operation.
    member requester_service_principal : ::String, "RequesterServicePrincipal"

    # [IAM
    # principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/intro-structure.html#intro-structure-request)
    # that made the operation request.
    member requester_principal_arn : ::String, "RequesterPrincipalArn"

    # Amazon Web Services Region where the operation request originated.
    member requester_region : ::String, "RequesterRegion"

    # ID for the account that made the operation request.
    member requester_account_id : ::String, "RequesterAccountId"

    # Status for the protected operation. For example, if the operation is
    # `PENDING`.
    member status : (AWS::MPA::SessionStatus | ::String), "Status", converter: AWS::MPA::Converters::SessionStatus

    # Status code of the session.
    member status_code : (AWS::MPA::SessionStatusCode | ::String), "StatusCode", converter: AWS::MPA::Converters::SessionStatusCode

    # Message describing the status for session.
    member status_message : ::String, "StatusMessage"

    # Strategy for executing the protected operation.
    # `AUTO_COMPLETION_UPON_APPROVAL` means the operation is executed
    # automatically using the requester's permissions, if approved.
    member action_completion_strategy : (AWS::MPA::ActionCompletionStrategy | ::String), "ActionCompletionStrategy", converter: AWS::MPA::Converters::ActionCompletionStrategy

    # A list of `AdditionalSecurityRequirement` applied to the session.
    member additional_security_requirements : ::Array((AWS::MPA::AdditionalSecurityRequirement | ::String)), "AdditionalSecurityRequirements", converter: ::JSON::ArrayConverter(AWS::MPA::Converters::AdditionalSecurityRequirement)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_arn="
      @session_arn.inspect(io)
      io << ", approval_team_name="
      @approval_team_name.inspect(io)
      io << ", approval_team_arn="
      @approval_team_arn.inspect(io)
      io << ", initiation_time="
      @initiation_time.inspect(io)
      io << ", expiration_time="
      @expiration_time.inspect(io)
      io << ", completion_time="
      @completion_time.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", action_name="
      @action_name.inspect(io)
      io << ", protected_resource_arn="
      @protected_resource_arn.inspect(io)
      io << ", requester_service_principal="
      @requester_service_principal.inspect(io)
      io << ", requester_principal_arn="
      @requester_principal_arn.inspect(io)
      io << ", requester_region="
      @requester_region.inspect(io)
      io << ", requester_account_id="
      @requester_account_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_code="
      @status_code.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", action_completion_strategy="
      @action_completion_strategy.inspect(io)
      io << ", additional_security_requirements="
      @additional_security_requirements.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Tags attached to the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # MFA configuration and sycnronization status for an approver
  class MfaMethod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of MFA configuration used by the approver
    member type_ : (AWS::MPA::MfaType | ::String), "Type", converter: AWS::MPA::Converters::MfaType, required: true

    # **Required.**
    # Indicates if the approver's MFA device is in-sync with the Identity
    # Source
    member sync_status : (AWS::MPA::MfaSyncStatus | ::String), "SyncStatus", converter: AWS::MPA::Converters::MfaSyncStatus, required: true

    define_shape_methods
  end

  # Indicates if the approver's MFA device is in-sync with the Identity
  # Source
  #
  # - `IN_SYNC`: The approver's MFA device is in-sync with the Identity
  #   Source
  # - `OUT_OF_SYNC`: The approver's MFA device is out-of-sync with the
  #   Identity Source
  ::AWS::Core.define_aws_enum(::AWS::MPA::MfaSyncStatus, MfaSyncStatus,
    {InSync, "IN_SYNC", ""},
    {OutOfSync, "OUT_OF_SYNC", ""},
  )

  # The type of MFA device used by the approver
  #
  # - `EMAIL_OTP`: The approver will receive emailed one-time passwords to
  #   their primary email
  ::AWS::Core.define_aws_enum(::AWS::MPA::MfaType, MfaType,
    {EmailOtp, "EMAIL_OTP", ""},
  )

  # Strategy for how an approval team grants approval.
  class MofNApprovalStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Minimum number of approvals (M) required for a total number of
    # approvers (N).
    member min_approvals_required : ::Int32, "MinApprovalsRequired", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MPA::Operator, Operator,
    {Equals, "EQ", ""},
    {NotEquals, "NE", ""},
    {GreaterThan, "GT", ""},
    {LessThan, "LT", ""},
    {GreaterThanOrEqualTo, "GTE", ""},
    {LessThanOrEqualTo, "LTE", ""},
    {Contains, "CONTAINS", ""},
    {DoesNotContain, "NOT_CONTAINS", ""},
    {Between, "BETWEEN", ""},
  )

  # Contains details for the pending updates for an approval team, if
  # applicable.
  class PendingUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Version ID for the team.
    member version_id : ::String, "VersionId"

    # Description for the team.
    member description : ::String, "Description"

    # An `ApprovalStrategyResponse` object. Contains details for how the
    # team grants approval.
    member approval_strategy : AWS::MPA::ApprovalStrategyResponse::Type, "ApprovalStrategy", converter: AWS::MPA::ApprovalStrategyResponse

    # Total number of approvers in the team.
    member number_of_approvers : ::Int32, "NumberOfApprovers"

    # Status for the team. For more information, see [Team
    # health](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-health.html)
    # in the *Multi-party approval User Guide*.
    member status : (AWS::MPA::ApprovalTeamStatus | ::String), "Status", converter: AWS::MPA::Converters::ApprovalTeamStatus

    # Status code for the update. For more information, see [Team
    # health](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-health.html)
    # in the *Multi-party approval User Guide*.
    member status_code : (AWS::MPA::ApprovalTeamStatusCode | ::String), "StatusCode", converter: AWS::MPA::Converters::ApprovalTeamStatusCode

    # Message describing the status for the team.
    member status_message : ::String, "StatusMessage"

    # An array of `GetApprovalTeamResponseApprover` objects. Contains
    # details for the approvers in the team.
    member approvers : ::Array(AWS::MPA::GetApprovalTeamResponseApprover), "Approvers"

    # Timestamp when the update request was initiated.
    member update_initiation_time : ::Time, "UpdateInitiationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains details for a policy. Policies define what operations a team
  # that define the permissions for team resources.
  class Policy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) for the policy.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Determines if the specified policy is the default for the team.
    member default_version : ::Int32, "DefaultVersion", required: true

    # **Required.**
    # The type of policy.
    member policy_type : (AWS::MPA::PolicyType | ::String), "PolicyType", converter: AWS::MPA::Converters::PolicyType, required: true

    # **Required.**
    # Name of the policy.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Contains the Amazon Resource Name (ARN) for a policy. Policies define
  # what operations a team that define the permissions for team resources.
  class PolicyReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the policy.
    member policy_arn : ::String, "PolicyArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MPA::PolicyStatus, PolicyStatus,
    {Attachable, "ATTACHABLE", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MPA::PolicyType, PolicyType,
    {AwsManaged, "AWS_MANAGED", ""},
    {AwsRam, "AWS_RAM", ""},
  )

  # Contains details for the version of a policy. Policies define what
  # operations a team that define the permissions for team resources.
  class PolicyVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) for the team.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Amazon Resource Name (ARN) for the policy.
    member policy_arn : ::String, "PolicyArn", required: true

    # **Required.**
    # Verison ID
    member version_id : ::Int32, "VersionId", required: true

    # **Required.**
    # The type of policy.
    member policy_type : (AWS::MPA::PolicyType | ::String), "PolicyType", converter: AWS::MPA::Converters::PolicyType, required: true

    # **Required.**
    # Determines if the specified policy is the default for the team.
    member is_default : ::Bool, "IsDefault", required: true

    # **Required.**
    # Name of the policy.
    member name : ::String, "Name", required: true

    # **Required.**
    # Status for the policy. For example, if the policy is
    # [attachable](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_groups_manage_attach-policy.html)
    # or
    # [deprecated](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_managed-deprecated.html).
    member status : (AWS::MPA::PolicyStatus | ::String), "Status", converter: AWS::MPA::Converters::PolicyStatus, required: true

    # **Required.**
    # Timestamp when the policy was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Timestamp when the policy was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Document that contains the policy contents.
    member document : ::String, "Document", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", policy_arn="
      @policy_arn.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", policy_type="
      @policy_type.inspect(io)
      io << ", is_default="
      @is_default.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", document="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details for the version of a policy. Policies define what
  # operations a team that define the permissions for team resources.
  class PolicyVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) for the team.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Amazon Resource Name (ARN) for the policy.
    member policy_arn : ::String, "PolicyArn", required: true

    # **Required.**
    # Version ID for the policy.
    member version_id : ::Int32, "VersionId", required: true

    # **Required.**
    # The type of policy.
    member policy_type : (AWS::MPA::PolicyType | ::String), "PolicyType", converter: AWS::MPA::Converters::PolicyType, required: true

    # **Required.**
    # Determines if the specified policy is the default for the team.
    member is_default : ::Bool, "IsDefault", required: true

    # **Required.**
    # Name of the policy
    member name : ::String, "Name", required: true

    # **Required.**
    # Status for the policy. For example, if the policy is
    # [attachable](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_groups_manage_attach-policy.html)
    # or
    # [deprecated](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_managed-deprecated.html).
    member status : (AWS::MPA::PolicyStatus | ::String), "Status", converter: AWS::MPA::Converters::PolicyStatus, required: true

    # **Required.**
    # Timestamp when the policy was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Timestamp when the policy was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message for the `ResourceNotFoundException` error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource doesn't exist. Check the resource ID, and try
  # again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message for the `ServiceQuotaExceededException` error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeds the service quota for your account. Request a quota
  # increase or reduce your request size.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MPA::SessionExecutionStatus, SessionExecutionStatus,
    {Executed, "EXECUTED", ""},
    {Failed, "FAILED", ""},
    {Pending, "PENDING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MPA::SessionResponse, SessionResponse,
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {NoResponse, "NO_RESPONSE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MPA::SessionStatus, SessionStatus,
    {Pending, "PENDING", ""},
    {Cancelled, "CANCELLED", ""},
    {Approved, "APPROVED", ""},
    {Failed, "FAILED", ""},
    {Creating, "CREATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MPA::SessionStatusCode, SessionStatusCode,
    {Rejected, "REJECTED", ""},
    {Expired, "EXPIRED", ""},
    {ConfigurationChanged, "CONFIGURATION_CHANGED", ""},
    {AllApproversInSession, "ALL_APPROVERS_IN_SESSION", ""},
  )

  class StartActiveApprovalTeamDeletionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Number of days between when the team approves the delete request and
    # when the team is deleted.
    member pending_window_days : ::Int32, "PendingWindowDays"

    # **Required.**
    # Amazon Resource Name (ARN) for the team.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class StartActiveApprovalTeamDeletionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Timestamp when the deletion process is scheduled to complete.
    member deletion_completion_time : ::Time, "DeletionCompletionTime", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the deletion process was initiated.
    member deletion_start_time : ::Time, "DeletionStartTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class StartApprovalTeamBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the approval team.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # Array of approver IDs.
    member approver_ids : ::Array(::String), "ApproverIds"

    define_shape_methods
  end

  class StartApprovalTeamBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) for the session.
    member baseline_session_arn : ::String, "BaselineSessionArn"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the resource you want to tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Tags that you have added to the specified resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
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
    # Message for the `ThrottlingException` error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message for the `TooManyTagsException` error.
    member message : ::String, "Message"

    # Name of the resource for the `TooManyTagsException` error.
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # The request exceeds the maximum number of tags allowed for this
  # resource. Remove some tags, and try again.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the resource you want to untag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Array of tag key-value pairs that you want to untag.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Actions that can be taken when updating an approval team
  #
  # - `SYNCHRONIZE_MFA_DEVICES`: Synchronize MFA devices for all approvers
  #   on the team
  ::AWS::Core.define_aws_enum(::AWS::MPA::UpdateAction, UpdateAction,
    {SynchronizeMfaDevices, "SYNCHRONIZE_MFA_DEVICES", ""},
  )

  class UpdateApprovalTeamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An `ApprovalStrategy` object. Contains details for how the team grants
    # approval.
    member approval_strategy : AWS::MPA::ApprovalStrategy::Type, "ApprovalStrategy", converter: AWS::MPA::ApprovalStrategy

    # An array of `ApprovalTeamRequestApprover` objects. Contains details
    # for the approvers in the team.
    member approvers : ::Array(AWS::MPA::ApprovalTeamRequestApprover), "Approvers"

    # Description for the team.
    member description : ::String, "Description"

    # **Required.**
    # Amazon Resource Name (ARN) for the team.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # A list of `UpdateAction` to perform when updating the team.
    member update_actions : ::Array((AWS::MPA::UpdateAction | ::String)), "UpdateActions", converter: ::JSON::ArrayConverter(AWS::MPA::Converters::UpdateAction)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " approval_strategy="
      @approval_strategy.inspect(io)
      io << ", approvers="
      @approvers.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", arn="
      @arn.inspect(io)
      io << ", update_actions="
      @update_actions.inspect(io)
      io << ">"
    end
  end

  class UpdateApprovalTeamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Version ID for the team that was created. When an approval team is
    # updated, the version ID changes.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message for the `ValidationException` error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
