require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::KiroAdmin
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # A category of assignment.
  #
  # - `SUBSCRIPTION` - A user or group subscribed to a Kiro tier.
  # - `CREDIT_POOL` - A user or group in your account's credit pool.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::AssignmentCategory, AssignmentCategory,
    {Subscription, "SUBSCRIPTION", "A user or group subscribed to a Kiro tier."},
    {CreditPool, "CREDIT_POOL", "A user or group in your account's credit pool."},
  )

  # A user or group assigned to a Kiro subscription tier or to the credit
  # pool.
  class AssignmentSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the user or group.
    member principal_id : ::String, "principalId", required: true

    # **Required.**
    # Whether `principalId` is a user or a group.
    member principal_type : (AWS::KiroAdmin::PrincipalType | ::String), "principalType", converter: AWS::KiroAdmin::Converters::PrincipalType, required: true

    # **Required.**
    # The subscription tier the user or group is assigned to, or
    # `CREDIT_POOL`.
    member subscription_type : (AWS::KiroAdmin::SubscriptionType | ::String), "subscriptionType", converter: AWS::KiroAdmin::Converters::SubscriptionType, required: true

    # The date and time when the assignment was created. Absent for credit
    # pool assignments and for subscriptions that have no recorded creation
    # time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the subscription ends. Present only for a
    # cancelled subscription, which is removed after this time. Absent for
    # active subscriptions and for credit pool assignments.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The subscription tier the user or group is scheduled to change to, at
    # `scheduledChangeAt`. Absent when no change is scheduled, when the new
    # tier is not a Kiro subscription tier, and for credit pool assignments.
    member scheduled_subscription_type : (AWS::KiroAdmin::SubscriptionType | ::String), "scheduledSubscriptionType", converter: AWS::KiroAdmin::Converters::SubscriptionType

    # The date and time when the scheduled tier change takes effect. Present
    # only together with `scheduledSubscriptionType`, so absent for credit
    # pool assignments.
    member scheduled_change_at : ::Time, "scheduledChangeAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The type of a CreateAssignment request.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::AssignmentType, AssignmentType,
    {AssignPrincipal, "ASSIGN_PRINCIPAL", "Subscribes a user or group, or adds them to the credit pool."},
    {CreatePool, "CREATE_POOL", "Creates the credit pool. Use with `subscriptionType` set to `CREDIT_POOL`,\nand don't specify a user or group."},
  )

  # Why a user or group ID in a batch describe request wasn't described.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::BatchDescribeErrorCode, BatchDescribeErrorCode,
    {NotFound, "NOT_FOUND", "The external identity provider has no user or group with this ID. Retrying\nwon't help."},
    {InternalFailure, "INTERNAL_FAILURE", "The user or group couldn't be described this time. Retry the request for\nthis ID."},
  )

  # A requested group ID that wasn't described.
  class BatchDescribeGroupsError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The requested group ID.
    member group_id : ::String, "groupId", required: true

    # **Required.**
    # Why the group wasn't described. `NOT_FOUND` means the external
    # identity provider has no group with this ID. `INTERNAL_FAILURE` means
    # the group couldn't be described this time; retry the request for this
    # ID.
    member code : (AWS::KiroAdmin::BatchDescribeErrorCode | ::String), "code", converter: AWS::KiroAdmin::Converters::BatchDescribeErrorCode, required: true

    # **Required.**
    # A description of why the group wasn't described.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchDescribeGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of your Kiro profile.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # The IDs of the groups to describe, up to 50.
    member group_ids : ::Array(::String), "groupIds", required: true

    define_shape_methods
  end

  class BatchDescribeGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The groups that were found.
    member groups : ::Array(AWS::KiroAdmin::Group), "groups", required: true

    # The requested group IDs that weren't described, one entry for each ID
    # with the reason. Each requested ID is in either `groups` or `errors`.
    # Empty when every group was described.
    member errors : ::Array(AWS::KiroAdmin::BatchDescribeGroupsError), "errors"

    define_shape_methods
  end

  # A requested user ID that wasn't described.
  class BatchDescribeUsersError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The requested user ID.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # Why the user wasn't described. `NOT_FOUND` means the external identity
    # provider has no user with this ID. `INTERNAL_FAILURE` means the user
    # couldn't be described this time; retry the request for this ID.
    member code : (AWS::KiroAdmin::BatchDescribeErrorCode | ::String), "code", converter: AWS::KiroAdmin::Converters::BatchDescribeErrorCode, required: true

    # **Required.**
    # A description of why the user wasn't described.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchDescribeUsersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of your Kiro profile.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # The IDs of the users to describe, up to 50.
    member user_ids : ::Array(::String), "userIds", required: true

    define_shape_methods
  end

  class BatchDescribeUsersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The users that were found.
    member users : ::Array(AWS::KiroAdmin::User), "users", required: true

    # The requested user IDs that weren't described, one entry for each ID
    # with the reason. Each requested ID is in either `users` or `errors`.
    # Empty when every user was described.
    member errors : ::Array(AWS::KiroAdmin::BatchDescribeUsersError), "errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " users="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  class CreateAssignmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the user or group. Required unless `assignmentType` is
    # `CREATE_POOL`.
    member principal_id : ::String, "principalId"

    # Whether `principalId` is a user or a group. Required unless
    # `assignmentType` is `CREATE_POOL`.
    member principal_type : (AWS::KiroAdmin::PrincipalType | ::String), "principalType", converter: AWS::KiroAdmin::Converters::PrincipalType

    # The Kiro subscription tier to assign, or `CREDIT_POOL` to add the user
    # or group to the credit pool.
    member subscription_type : (AWS::KiroAdmin::SubscriptionType | ::String), "subscriptionType", converter: AWS::KiroAdmin::Converters::SubscriptionType

    # The type of request. The default is `ASSIGN_PRINCIPAL`.
    #
    # - `ASSIGN_PRINCIPAL` - Subscribes a user or group, or adds them to the
    #   credit pool.
    # - `CREATE_POOL` - Creates the credit pool. Use with `subscriptionType`
    #   set to `CREDIT_POOL`, and don't specify a user or group.
    member assignment_type : (AWS::KiroAdmin::AssignmentType | ::String), "assignmentType", converter: AWS::KiroAdmin::Converters::AssignmentType

    define_shape_methods
  end

  class CreateAssignmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class CreateProfileRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identity source whose users and groups can use Kiro through this
    # profile.
    member identity_source : AWS::KiroAdmin::IdentitySource::Type, "identitySource", converter: AWS::KiroAdmin::IdentitySource, required: true

    # **Required.**
    # The name of the profile.
    member profile_name : ::String, "profileName", required: true

    # A description of the profile.
    member description : ::String, "description"

    # **Required.**
    # The configuration for code suggestions that match publicly available
    # code.
    member reference_tracker_configuration : AWS::KiroAdmin::ReferenceTrackerConfiguration, "referenceTrackerConfiguration", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request with the same
    # client token within 8 hours, Kiro returns the profile that the first
    # request created. If you reuse the token with a different identity
    # source, profile name, or reference tracker configuration, the request
    # fails with a `ConflictException`. If you don't specify a client token,
    # the AWS SDK generates one.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of a customer managed AWS KMS key that
    # Kiro uses to encrypt the profile's data. Specify a key ARN, not a key
    # ID, alias name, or alias ARN. If you don't specify a key, Kiro uses an
    # AWS owned key.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The tags to attach to the profile. Each tag is a key-value pair.
    member tags : ::Array(AWS::KiroAdmin::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_source="
      io << "[REDACTED]"
      io << ", profile_name="
      @profile_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", reference_tracker_configuration="
      @reference_tracker_configuration.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile.
    member profile_arn : ::String, "profileArn", required: true

    define_shape_methods
  end

  # The credit pool that belongs to a Kiro profile.
  class CreditPool
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the credit pool.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # A credit purchase for the credit pool.
  class CreditPurchase
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the credit purchase.
    member entitlement_id : ::String, "entitlementId", required: true

    # **Required.**
    # The number of credits bought.
    member quantity : ::Int64, "quantity", required: true

    # **Required.**
    # The status of the purchase.
    member status : (AWS::KiroAdmin::CreditPurchaseStatus | ::String), "status", converter: AWS::KiroAdmin::Converters::CreditPurchaseStatus, required: true

    # How the purchase was made.
    member source : (AWS::KiroAdmin::CreditPurchaseSource | ::String), "source", converter: AWS::KiroAdmin::Converters::CreditPurchaseSource

    # The date and time when the credits were bought.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when unused credits from this purchase expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # How a credit purchase was made.
  #
  # - `MANUAL` - An administrator bought the credits.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::CreditPurchaseSource, CreditPurchaseSource,
    {Manual, "MANUAL", "An administrator bought the credits."},
  )

  # The status of a credit purchase.
  #
  # - `ACTIVE` - The purchased credits are available to the pool.
  # - `CANCELLED` - The purchase was cancelled.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::CreditPurchaseStatus, CreditPurchaseStatus,
    {Active, "ACTIVE", "The purchased credits are available to the pool."},
    {Cancelled, "CANCELLED", "The purchase was cancelled."},
  )

  class DeleteAssignmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the user or group. Required unless `deletionScope` is
    # `RECONCILE_STALE`.
    member principal_id : ::String, "principalId"

    # Whether `principalId` is a user or a group. Required unless
    # `deletionScope` is `RECONCILE_STALE`.
    member principal_type : (AWS::KiroAdmin::PrincipalType | ::String), "principalType", converter: AWS::KiroAdmin::Converters::PrincipalType

    # When access ends.
    #
    # - `IMMEDIATE` - Access ends now. Billing continues to the end of the
    #   billing period.
    # - `END_OF_PERIOD` - Access and billing both end at the end of the
    #   billing period.
    member deletion_mode : (AWS::KiroAdmin::DeletionMode | ::String), "deletionMode", converter: AWS::KiroAdmin::Converters::DeletionMode

    # The subscription type of the assignment to delete. Use `CREDIT_POOL`
    # to remove the user or group from the credit pool.
    member subscription_type : (AWS::KiroAdmin::SubscriptionType | ::String), "subscriptionType", converter: AWS::KiroAdmin::Converters::SubscriptionType

    # The scope of the request. The default is `PRINCIPAL`.
    #
    # - `PRINCIPAL` - Deletes the assignment for `principalId`.
    # - `RECONCILE_STALE` - Removes the IAM Identity Center application
    #   assignments of users and groups
    #   in the profile that no longer have a Kiro subscription. Don't specify `principalId` or
    #   `principalType`.
    member deletion_scope : (AWS::KiroAdmin::DeletionScope | ::String), "deletionScope", converter: AWS::KiroAdmin::Converters::DeletionScope

    define_shape_methods
  end

  class DeleteAssignmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteProfileRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile to delete.
    member profile_arn : ::String, "profileArn", required: true

    define_shape_methods
  end

  class DeleteProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # When access ends after an unsubscribe.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::DeletionMode, DeletionMode,
    {Immediate, "IMMEDIATE", "Access ends now, and billing continues to the end of the billing period."},
    {EndOfPeriod, "END_OF_PERIOD", "Access and billing both end at the end of the billing period."},
  )

  # The scope of a DeleteAssignment request.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::DeletionScope, DeletionScope,
    {Principal, "PRINCIPAL", "Deletes the assignment for the specified user or group."},
    {ReconcileStale, "RECONCILE_STALE", "Removes the IAM Identity Center application assignments of users and\ngroups in the profile that no longer have a Kiro subscription. Don't\nspecify a user or group."},
  )

  # The external identity provider a profile uses.
  class ExternalIdentityDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The issuer URL of the external identity provider.
    member issuer_url : ::String, "issuerUrl"

    # The client ID of the application registered for Kiro in the identity
    # provider.
    member client_id : ::String, "clientId"

    # The SCIM endpoint your identity provider uses to provision users and
    # groups to Kiro.
    member scim_endpoint : ::String, "scimEndpoint"

    # How users get a Kiro subscription. If this value is absent, the
    # profile behaves as `ADMIN`.
    member subscription_start_type : (AWS::KiroAdmin::SubscriptionStartType | ::String), "subscriptionStartType", converter: AWS::KiroAdmin::Converters::SubscriptionStartType

    # The Amazon Resource Name (ARN) of the IAM role that Kiro assumes to
    # subscribe users when they first sign in.
    member jit_subscription_role_arn : ::String, "jitSubscriptionRoleArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " issuer_url="
      io << "[REDACTED]"
      io << ", client_id="
      io << "[REDACTED]"
      io << ", scim_endpoint="
      @scim_endpoint.inspect(io)
      io << ", subscription_start_type="
      @subscription_start_type.inspect(io)
      io << ", jit_subscription_role_arn="
      @jit_subscription_role_arn.inspect(io)
      io << ">"
    end
  end

  # An external OpenID Connect (OIDC) identity provider to use as a
  # profile's identity source.
  class ExternalIdentitySource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The issuer URL of the identity provider. For Microsoft Entra ID and
    # Okta, Kiro reads the user claims without extra configuration. For
    # other providers, specify `oidcClaimKeys` and set
    # `subscriptionStartType` to `JUST_IN_TIME`.
    member issuer_url : ::String, "issuerUrl", required: true

    # **Required.**
    # The client ID of the application you registered for Kiro in the
    # identity provider.
    member client_id : ::String, "clientId", required: true

    # How users get a Kiro subscription. The default is `ADMIN`.
    #
    # - `ADMIN` - You subscribe users and groups with CreateAssignment.
    # - `JUST_IN_TIME` - Users are subscribed the first time they sign in.
    #   Requires
    #   `jitSubscriptionRoleArn`.
    member subscription_start_type : (AWS::KiroAdmin::SubscriptionStartType | ::String), "subscriptionStartType", converter: AWS::KiroAdmin::Converters::SubscriptionStartType

    # The Amazon Resource Name (ARN) of the IAM role that Kiro assumes to
    # subscribe users when they first sign in. Required when
    # `subscriptionStartType` is `JUST_IN_TIME`, and not allowed otherwise.
    # You need `iam:PassRole` permission for this role.
    member jit_subscription_role_arn : ::String, "jitSubscriptionRoleArn"

    # The names of the token claims Kiro reads to identify users. Required
    # for identity providers other than Microsoft Entra ID and Okta.
    member oidc_claim_keys : AWS::KiroAdmin::OIDCClaimKeys, "oidcClaimKeys"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " issuer_url="
      io << "[REDACTED]"
      io << ", client_id="
      io << "[REDACTED]"
      io << ", subscription_start_type="
      @subscription_start_type.inspect(io)
      io << ", jit_subscription_role_arn="
      @jit_subscription_role_arn.inspect(io)
      io << ", oidc_claim_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPaymentModelEligibilityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetPaymentModelEligibilityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # How your account pays, or would pay, for its credit pool.
    member payment_model : (AWS::KiroAdmin::PaymentModel | ::String), "paymentModel", converter: AWS::KiroAdmin::Converters::PaymentModel, required: true

    # Indicates whether another account pays for this account. `true` for a
    # member account in consolidated billing, or an account whose billing
    # was transferred to another account. `false` for an account that pays
    # for itself. Always returned on a successful response.
    member is_member_account : ::Bool, "isMemberAccount"

    # Indicates whether credit pooling is available for your account's
    # seller of record, the AWS entity that bills you.
    member is_sor_supported : ::Bool, "isSorSupported"

    # Indicates whether your account can add individual Kiro subscriptions,
    # outside the credit pool, with CreateAssignment. CreateAssignment
    # applies the same rule. When `false`, give users access through the
    # credit pool. If the field is absent, treat individual subscriptions as
    # not allowed.
    member is_individual_subscription_allowed : ::Bool, "isIndividualSubscriptionAllowed"

    define_shape_methods
  end

  # A group in your external identity provider.
  class Group
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The group's ID in your external identity provider.
    member group_id : ::String, "groupId", required: true

    # The group's display name.
    member name : ::String, "name"

    define_shape_methods
  end

  # The identity source of a profile: IAM Identity Center or an external
  # identity provider.
  module IdentityDetails
    module Readers
      define_variant_readers(
        {as_sso_identity_details, Variants::SsoIdentityDetails, AWS::KiroAdmin::SSOIdentityDetails},
        {as_external_identity_details, Variants::ExternalIdentityDetails, AWS::KiroAdmin::ExternalIdentityDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Set when the profile uses IAM Identity Center.
      class SsoIdentityDetails
        getter value : AWS::KiroAdmin::SSOIdentityDetails

        def initialize(@value : AWS::KiroAdmin::SSOIdentityDetails)
        end

        include Readers
        override_variant_reader(as_sso_identity_details, AWS::KiroAdmin::SSOIdentityDetails)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("ssoIdentityDetails")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Set when the profile uses an external identity provider.
      class ExternalIdentityDetails
        getter value : AWS::KiroAdmin::ExternalIdentityDetails

        def initialize(@value : AWS::KiroAdmin::ExternalIdentityDetails)
        end

        include Readers
        override_variant_reader(as_external_identity_details, AWS::KiroAdmin::ExternalIdentityDetails)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("externalIdentityDetails")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::SsoIdentityDetails | Variants::ExternalIdentityDetails | Unknown

    define_variant_factories(
      {sso_identity_details, SsoIdentityDetails, AWS::KiroAdmin::SSOIdentityDetails},
      {external_identity_details, ExternalIdentityDetails, AWS::KiroAdmin::ExternalIdentityDetails},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "ssoIdentityDetails"      then Variants::SsoIdentityDetails.new(::AWS::Core::CBOR.read_value(decoder, AWS::KiroAdmin::SSOIdentityDetails))
                 when "externalIdentityDetails" then Variants::ExternalIdentityDetails.new(::AWS::Core::CBOR.read_value(decoder, AWS::KiroAdmin::ExternalIdentityDetails))
                 else                                (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IdentityDetails", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IdentityDetails", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The identity source of a profile. Specify exactly one of the members.
  module IdentitySource
    module Readers
      define_variant_readers(
        {as_sso_identity_source, Variants::SsoIdentitySource, AWS::KiroAdmin::SSOIdentitySource},
        {as_external_identity_source, Variants::ExternalIdentitySource, AWS::KiroAdmin::ExternalIdentitySource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Use an IAM Identity Center instance.
      class SsoIdentitySource
        getter value : AWS::KiroAdmin::SSOIdentitySource

        def initialize(@value : AWS::KiroAdmin::SSOIdentitySource)
        end

        include Readers
        override_variant_reader(as_sso_identity_source, AWS::KiroAdmin::SSOIdentitySource)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("ssoIdentitySource")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Use an external OpenID Connect (OIDC) identity provider.
      class ExternalIdentitySource
        getter value : AWS::KiroAdmin::ExternalIdentitySource

        def initialize(@value : AWS::KiroAdmin::ExternalIdentitySource)
        end

        include Readers
        override_variant_reader(as_external_identity_source, AWS::KiroAdmin::ExternalIdentitySource)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("externalIdentitySource")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::SsoIdentitySource | Variants::ExternalIdentitySource | Unknown

    define_variant_factories(
      {sso_identity_source, SsoIdentitySource, AWS::KiroAdmin::SSOIdentitySource},
      {external_identity_source, ExternalIdentitySource, AWS::KiroAdmin::ExternalIdentitySource},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "ssoIdentitySource"      then Variants::SsoIdentitySource.new(::AWS::Core::CBOR.read_value(decoder, AWS::KiroAdmin::SSOIdentitySource))
                 when "externalIdentitySource" then Variants::ExternalIdentitySource.new(::AWS::Core::CBOR.read_value(decoder, AWS::KiroAdmin::ExternalIdentitySource))
                 else                               (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IdentitySource", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IdentitySource", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred while processing the request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  class ListAssignmentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Which assignments to list: subscriptions to a Kiro tier, or credit
    # pool assignments.
    member assignment_category : (AWS::KiroAdmin::AssignmentCategory | ::String), "assignmentCategory", converter: AWS::KiroAdmin::Converters::AssignmentCategory, required: true

    # The maximum number of results to return in one response. The response
    # can contain fewer results even when more are available; use
    # `nextToken` to get them.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results, from the `nextToken` of a
    # previous response. Use the same filter values as the request that
    # returned the token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssignmentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The users and groups assigned to a Kiro subscription tier or to the
    # credit pool, according to `assignmentCategory`.
    member assignments : ::Array(AWS::KiroAdmin::AssignmentSummary), "assignments", required: true

    # The token to use in a later request to get the next page of results.
    # Absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCreditPurchasesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Return only purchases with this status.
    member status : (AWS::KiroAdmin::CreditPurchaseStatus | ::String), "status", converter: AWS::KiroAdmin::Converters::CreditPurchaseStatus

    # The maximum number of results to return in one response. The response
    # can contain fewer results even when more are available; use
    # `nextToken` to get them.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results, from the `nextToken` of a
    # previous response. Use the same filter values as the request that
    # returned the token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCreditPurchasesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The credit purchases for the credit pool that match `status`, if you
    # specified one.
    member credit_purchases : ::Array(AWS::KiroAdmin::CreditPurchase), "creditPurchases", required: true

    # The token to use in a later request to get the next page of results.
    # Absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of your Kiro profile, or of its credit
    # pool.
    member profile_arn : ::String, "profileArn", required: true

    # The maximum number of results to return in one response. The response
    # can contain fewer results even when more are available; use
    # `nextToken` to get them.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results, from the `nextToken` of a
    # previous response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The groups in the external identity provider that is connected to the
    # specified Kiro profile, or in the specified credit pool.
    member groups : ::Array(AWS::KiroAdmin::Group), "groups", required: true

    # The token to use in a later request to get the next page of results.
    # Absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProfilesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of results to return in one response.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results, from the previous response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProfilesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Kiro profiles in your AWS account.
    member profiles : ::Array(AWS::KiroAdmin::Profile), "profiles", required: true

    # The token for the next page of results. Absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profiles="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListUsageLimitsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Return only limits set at this scope. If you don't specify a scope,
    # the response includes limits at every scope.
    member scope : (AWS::KiroAdmin::UsageLimitScope | ::String), "scope", converter: AWS::KiroAdmin::Converters::UsageLimitScope

    # Return only the limit for this ID: your AWS account ID for `POOL`, the
    # group ID for `GROUP`, or the user ID for `USER`. Use with `scope`.
    member scope_id : ::String, "scopeId"

    # Return only limits on this resource. If you don't specify a resource
    # type, the response includes limits on every resource.
    member resource_type : (AWS::KiroAdmin::ResourceType | ::String), "resourceType", converter: AWS::KiroAdmin::Converters::ResourceType

    # The maximum number of results to return in one response. The response
    # can contain fewer results even when more are available; use
    # `nextToken` to get them.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results, from the `nextToken` of a
    # previous response. Use the same filter values as the request that
    # returned the token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListUsageLimitsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The credit usage limits that match the request filters.
    member usage_limits : ::Array(AWS::KiroAdmin::UsageLimitSummary), "usageLimits", required: true

    # The token to use in a later request to get the next page of results.
    # Absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListUsersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of your Kiro profile.
    member profile_arn : ::String, "profileArn", required: true

    # The maximum number of results to return in one response. The response
    # can contain fewer results even when more are available; use
    # `nextToken` to get them.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results, from the `nextToken` of a
    # previous response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListUsersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The users in the external identity provider that is connected to the
    # specified Kiro profile.
    member users : ::Array(AWS::KiroAdmin::User), "users", required: true

    # The token to use in a later request to get the next page of results.
    # Absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " users="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The user's full name.
  class Name
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The user's family name.
    member family_name : ::String, "familyName"

    # The user's given name.
    member given_name : ::String, "givenName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " family_name="
      io << "[REDACTED]"
      io << ", given_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The names of the claims in an identity provider's tokens that Kiro reads
  # to identify users.
  class OIDCClaimKeys
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the claim that holds the token's unique ID.
    member token_id_claim_key : ::String, "tokenIdClaimKey", required: true

    # **Required.**
    # The name of the claim that holds the user's ID, such as `sub`.
    member user_id_claim_key : ::String, "userIdClaimKey", required: true

    # **Required.**
    # The name of the claim that holds the application's client ID. Must be
    # `aud`.
    member app_claim_key : ::String, "appClaimKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token_id_claim_key="
      io << "[REDACTED]"
      io << ", user_id_claim_key="
      io << "[REDACTED]"
      io << ", app_claim_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # How your account pays, or would pay, for its credit pool.
  #
  # - `POSTPAID` - Usage is billed at the end of the billing cycle.
  # - `PREPAID` - Seats and credits are bought in advance.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::PaymentModel, PaymentModel,
    {Postpaid, "POSTPAID", "Usage is billed at the end of the billing cycle."},
    {Prepaid, "PREPAID", "Seats and credits are bought in advance."},
  )

  # Whether a principal ID is for a user or a group.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::PrincipalType, PrincipalType,
    {User, "USER", "The principal is a user in the identity source of the Kiro profile."},
    {Group, "GROUP", "The principal is a group in the identity source of the Kiro profile."},
  )

  # A Kiro profile, with its identity source and credit pools.
  class Profile
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the profile.
    member profile_name : ::String, "profileName", required: true

    # The identity source that the profile's users and groups come from.
    member identity_details : AWS::KiroAdmin::IdentityDetails::Type, "identityDetails", converter: AWS::KiroAdmin::IdentityDetails

    # The description of the profile.
    member description : ::String, "description"

    # The status of the profile.
    member status : (AWS::KiroAdmin::ProfileStatus | ::String), "status", converter: AWS::KiroAdmin::Converters::ProfileStatus

    # The profile's credit pool. Absent until the credit pool is created.
    member credit_pools : ::Array(AWS::KiroAdmin::CreditPool), "creditPools"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", profile_name="
      @profile_name.inspect(io)
      io << ", identity_details="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", credit_pools="
      @credit_pools.inspect(io)
      io << ">"
    end
  end

  # The status of a profile.
  #
  # - `ACTIVE` - The profile is ready to use.
  # - `CREATING` - The profile is being created.
  # - `CREATE_FAILED` - The profile couldn't be created.
  # - `UPDATING` - The profile is being updated.
  # - `UPDATE_FAILED` - The profile couldn't be updated.
  # - `DELETING` - The profile is being deleted.
  # - `DELETE_FAILED` - The profile couldn't be deleted.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::ProfileStatus, ProfileStatus,
    {Active, "ACTIVE", "The profile is ready to use."},
    {Creating, "CREATING", "The profile is being created."},
    {CreateFailed, "CREATE_FAILED", "The profile couldn't be created."},
    {Updating, "UPDATING", "The profile is being updated."},
    {UpdateFailed, "UPDATE_FAILED", "The profile couldn't be updated."},
    {Deleting, "DELETING", "The profile is being deleted."},
    {DeleteFailed, "DELETE_FAILED", "The profile couldn't be deleted."},
  )

  # Whether Kiro returns code suggestions that match public code.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::RecommendationsWithReferencesPreference, RecommendationsWithReferencesPreference,
    {Block, "BLOCK", "Don't return code suggestions that match public code."},
    {Allow, "ALLOW", "Return code suggestions that match public code, with a reference to the\ncode."},
  )

  # The configuration for code suggestions that match publicly available
  # code.
  class ReferenceTrackerConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Whether Kiro returns code suggestions that match public code and
    # include a reference to it.
    #
    # - `ALLOW` - Return these suggestions, with their references.
    # - `BLOCK` - Don't return these suggestions.
    member recommendations_with_references : (AWS::KiroAdmin::RecommendationsWithReferencesPreference | ::String), "recommendationsWithReferences", converter: AWS::KiroAdmin::Converters::RecommendationsWithReferencesPreference, required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource doesn't exist.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # The resource a usage limit applies to.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::ResourceType, ResourceType,
    {Credit, "CREDIT", "Kiro credits."},
  )

  # The IAM Identity Center instance a profile uses.
  class SSOIdentityDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    member instance_arn : ::String, "instanceArn", required: true

    # The AWS Region of the IAM Identity Center instance.
    member sso_region : ::String, "ssoRegion"

    define_shape_methods
  end

  # An IAM Identity Center instance to use as a profile's identity source.
  class SSOIdentitySource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    member instance_arn : ::String, "instanceArn", required: true

    # The AWS Region of the IAM Identity Center instance. Required when you
    # create a profile.
    member sso_region : ::String, "ssoRegion"

    define_shape_methods
  end

  class SetUsageLimitRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # What the limit applies to.
    member scope : (AWS::KiroAdmin::UsageLimitScope | ::String), "scope", converter: AWS::KiroAdmin::Converters::UsageLimitScope, required: true

    # **Required.**
    # The ID of what the limit applies to: your AWS account ID for `POOL`,
    # the group ID for `GROUP`, or the user ID for `USER`.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The resource to limit. Use `CREDIT`.
    member resource_type : (AWS::KiroAdmin::ResourceType | ::String), "resourceType", converter: AWS::KiroAdmin::Converters::ResourceType, required: true

    # The limit, in credits. If you don't specify a limit, Kiro removes the
    # existing limit for this scope.
    member usage_limit : ::Float64, "usageLimit", converter: AWS::JSON::Float64Converter

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify one, the AWS SDK
    # generates one.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class SetUsageLimitResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # What the limit applies to.
    member scope : (AWS::KiroAdmin::UsageLimitScope | ::String), "scope", converter: AWS::KiroAdmin::Converters::UsageLimitScope, required: true

    # **Required.**
    # The ID of what the limit applies to.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The resource that is limited.
    member resource_type : (AWS::KiroAdmin::ResourceType | ::String), "resourceType", converter: AWS::KiroAdmin::Converters::ResourceType, required: true

    # **Required.**
    # The date and time when the change takes effect.
    member effective_from : ::Time, "effectiveFrom", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The limit that was set. Absent if the limit was removed.
    member usage_limit : ::Float64, "usageLimit", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # How users of an external identity provider get a Kiro subscription.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::SubscriptionStartType, SubscriptionStartType,
    {Admin, "ADMIN", "An administrator subscribes users and groups with CreateAssignment."},
    {JustInTime, "JUST_IN_TIME", "Users are subscribed the first time they sign in."},
  )

  # A Kiro subscription tier, or `CREDIT_POOL` for membership in the credit
  # pool.
  #
  # - `KIRO_PRO` - Kiro Pro
  # - `KIRO_PRO_PLUS` - Kiro Pro+
  # - `KIRO_POWER` - Kiro Power
  # - `KIRO_PRO_MAX` - Kiro Pro Max
  # - `CREDIT_POOL` - Membership in your account's credit pool, instead of
  #   an individual subscription.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::SubscriptionType, SubscriptionType,
    {CreditPool, "CREDIT_POOL", "Membership in your account's credit pool, instead of an individual\nsubscription."},
    {KiroPro, "KIRO_PRO", "The Kiro Pro subscription tier."},
    {KiroProPlus, "KIRO_PRO_PLUS", "The Kiro Pro+ subscription tier."},
    {KiroPower, "KIRO_POWER", "The Kiro Power subscription tier."},
    {KiroProMax, "KIRO_PRO_MAX", "The Kiro Pro Max subscription tier."},
  )

  # A key-value pair that you attach to a resource.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key of the tag.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because of request throttling.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  class UpdateAssignmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the user or group.
    member principal_id : ::String, "principalId", required: true

    # **Required.**
    # Whether `principalId` is a user or a group.
    member principal_type : (AWS::KiroAdmin::PrincipalType | ::String), "principalType", converter: AWS::KiroAdmin::Converters::PrincipalType, required: true

    # The new Kiro subscription tier.
    member subscription_type : (AWS::KiroAdmin::SubscriptionType | ::String), "subscriptionType", converter: AWS::KiroAdmin::Converters::SubscriptionType

    define_shape_methods
  end

  class UpdateAssignmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateProfileRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile to update.
    member profile_arn : ::String, "profileArn", required: true

    # The new name of the profile. If you don't specify a name, the profile
    # keeps its current name.
    member profile_name : ::String, "profileName"

    # The new description of the profile. If you don't specify a
    # description, the profile keeps its current description.
    member description : ::String, "description"

    # The new configuration for code suggestions that match publicly
    # available code. If you don't specify it, the profile keeps its current
    # configuration.
    member reference_tracker_configuration : AWS::KiroAdmin::ReferenceTrackerConfiguration, "referenceTrackerConfiguration"

    # The Amazon Resource Name (ARN) of a customer managed AWS KMS key that
    # Kiro uses to encrypt the profile's data. Specify a key ARN, not a key
    # ID, alias name, or alias ARN. If you don't specify a key, Kiro uses an
    # AWS owned key, even if the profile currently uses a customer managed
    # key. To keep using a customer managed key, specify its ARN in every
    # UpdateProfile request.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class UpdateProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile.
    member profile_arn : ::String, "profileArn", required: true

    define_shape_methods
  end

  # What a usage limit applies to: `POOL` for the whole credit pool, `GROUP`
  # for the users in a group, or `USER` for one user.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::UsageLimitScope, UsageLimitScope,
    {Pool, "POOL", "The whole credit pool."},
    {Group, "GROUP", "The users in a group."},
    {User, "USER", "A single user, identified by the user ID in `scopeId`."},
  )

  # A credit usage limit in effect for the credit pool, a group, or a user.
  class UsageLimitSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # What the limit applies to.
    member scope : (AWS::KiroAdmin::UsageLimitScope | ::String), "scope", converter: AWS::KiroAdmin::Converters::UsageLimitScope, required: true

    # **Required.**
    # The ID of what the limit applies to: your AWS account ID for `POOL`,
    # the group ID for `GROUP`, or the user ID for `USER`.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The resource that is limited.
    member resource_type : (AWS::KiroAdmin::ResourceType | ::String), "resourceType", converter: AWS::KiroAdmin::Converters::ResourceType, required: true

    # **Required.**
    # The date and time when the limit took effect.
    member effective_from : ::Time, "effectiveFrom", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The limit, in credits. Absent when the scope has no limit.
    member usage_limit : ::Float64, "usageLimit", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # A user in your external identity provider.
  class User
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The user's ID in your external identity provider.
    member user_id : ::String, "userId", required: true

    # The user name that identifies the user in the external identity
    # provider.
    member name : ::String, "name"

    # The user's full name.
    member full_name : AWS::KiroAdmin::Name, "fullName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", full_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # **Required.**
    # Why the request failed validation.
    member reason : (AWS::KiroAdmin::ValidationExceptionReason | ::String), "reason", converter: AWS::KiroAdmin::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # Possible reasons a request failed validation.
  ::AWS::Core.define_aws_enum(::AWS::KiroAdmin::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UnknownOperation", "The requested operation doesn't exist."},
    {FieldValidationFailed, "FieldValidationFailed", "A field in the request isn't valid."},
    {Other, "Other", "Another validation error. For details, see the error message."},
    {ExceededResourceLimit, "ExceededResourceLimit", "The request would exceed a quota, such as the IAM Identity Center quota on\napplication assignments."},
  )
end
