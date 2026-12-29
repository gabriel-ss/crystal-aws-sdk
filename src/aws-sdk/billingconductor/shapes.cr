require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BillingConductor
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # A representation of a linked account.
  class AccountAssociationsListElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The associating array of account IDs.
    member account_id : ::String, "AccountId"

    # The Billing Group Arn that the linked account is associated to.
    member billing_group_arn : ::String, "BillingGroupArn"

    # The Amazon Web Services account name.
    member account_name : ::String, "AccountName"

    # The Amazon Web Services account email.
    member account_email : ::String, "AccountEmail"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", billing_group_arn="
      @billing_group_arn.inspect(io)
      io << ", account_name="
      io << "[REDACTED]"
      io << ", account_email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The set of accounts that will be under the billing group. The set of
  # accounts resemble the linked accounts in a consolidated billing family.
  class AccountGrouping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The account IDs that make up the billing group. Account IDs must be a
    # part of the consolidated billing family, and not associated with
    # another billing group.
    member linked_account_ids : ::Array(::String), "LinkedAccountIds", default: ::Array(::String).new

    # Specifies if this billing group will automatically associate newly
    # added Amazon Web Services accounts that join your consolidated billing
    # family.
    member auto_associate : ::Bool, "AutoAssociate"

    # The Amazon Resource Name (ARN) that identifies the transfer
    # relationship owned by the Bill Transfer account (caller account). When
    # specified, the PrimaryAccountId is no longer required.
    member responsibility_transfer_arn : ::String, "ResponsibilityTransferArn"

    define_shape_methods
  end

  class AssociateAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing group that associates
    # the array of account IDs.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The associating array of account IDs.
    member account_ids : ::Array(::String), "AccountIds", required: true

    define_shape_methods
  end

  class AssociateAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the billing group that associates
    # the array of account IDs.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class AssociatePricingRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `PricingPlanArn` that the `PricingRuleArns` are associated with.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The `PricingRuleArns` that are associated with the Pricing Plan.
    member pricing_rule_arns : ::Array(::String), "PricingRuleArns", required: true

    define_shape_methods
  end

  class AssociatePricingRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `PricingPlanArn` that the `PricingRuleArns` are associated with.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # A representation of a resource association error.
  class AssociateResourceError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason why the resource association failed.
    member message : ::String, "Message"

    # A static error code that's used to classify the type of failure.
    member reason : (AWS::BillingConductor::AssociateResourceErrorReason | ::String), "Reason", converter: AWS::BillingConductor::Converters::AssociateResourceErrorReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::AssociateResourceErrorReason, AssociateResourceErrorReason,
    {InvalidArn, "INVALID_ARN", ""},
    {ServiceLimitExceeded, "SERVICE_LIMIT_EXCEEDED", ""},
    {IllegalCustomlineitem, "ILLEGAL_CUSTOMLINEITEM", ""},
    {InternalServerException, "INTERNAL_SERVER_EXCEPTION", ""},
    {InvalidBillingPeriodRange, "INVALID_BILLING_PERIOD_RANGE", ""},
  )

  # A resource association result for a percentage custom line item.
  class AssociateResourceResponseElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource ARN that was associated to the custom line item.
    member arn : ::String, "Arn"

    # An `AssociateResourceError` that will populate if the resource
    # association fails.
    member error : AWS::BillingConductor::AssociateResourceError, "Error"

    define_shape_methods
  end

  # The key-value pair that represents the attribute by which the
  # `BillingGroupCostReportResults` are grouped. For example, if you want a
  # service-level breakdown for Amazon Simple Storage Service (Amazon S3) of
  # the billing group, the attribute will be a key-value pair of
  # `"PRODUCT_NAME"` and `"S3"`.
  class Attribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key in a key-value pair that describes the margin summary.
    member key : ::String, "Key"

    # The value in a key-value pair that describes the margin summary.
    member value : ::String, "Value"

    define_shape_methods
  end

  # The auto billing group creation preference for a billing transfer. When
  # the preference is enabled, Billing Conductor automatically creates an
  # indirect billing transfer billing group, with the specified pricing
  # plan, for each account that transfers its bill to the bill source
  # account of the billing transfer.
  class AutoTransferBillingGroupCreationPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether Billing Conductor automatically creates billing
    # groups for the billing transfer. The preference is disabled by
    # default.
    member enabled : ::Bool, "Enabled", required: true

    # The Amazon Resource Name (ARN) of the pricing plan to apply to the
    # automatically created billing groups. This value is required when
    # `Enabled` is `true`, and must be omitted when `Enabled` is `false`.
    member pricing_plan_arn : ::String, "PricingPlanArn"

    define_shape_methods
  end

  class BatchAssociateResourcesToCustomLineItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A percentage custom line item ARN to associate the resources to.
    member target_arn : ::String, "TargetArn", required: true

    # **Required.**
    # A list containing the ARNs of the resources to be associated.
    member resource_arns : ::Array(::String), "ResourceArns", required: true

    member billing_period_range : AWS::BillingConductor::CustomLineItemBillingPeriodRange, "BillingPeriodRange"

    define_shape_methods
  end

  class BatchAssociateResourcesToCustomLineItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `AssociateResourceResponseElement` for each resource that's
    # been associated to a percentage custom line item successfully.
    member successfully_associated_resources : ::Array(AWS::BillingConductor::AssociateResourceResponseElement), "SuccessfullyAssociatedResources"

    # A list of `AssociateResourceResponseElement` for each resource that
    # failed association to a percentage custom line item.
    member failed_associated_resources : ::Array(AWS::BillingConductor::AssociateResourceResponseElement), "FailedAssociatedResources"

    define_shape_methods
  end

  class BatchDisassociateResourcesFromCustomLineItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A percentage custom line item ARN to disassociate the resources from.
    member target_arn : ::String, "TargetArn", required: true

    # **Required.**
    # A list containing the ARNs of resources to be disassociated.
    member resource_arns : ::Array(::String), "ResourceArns", required: true

    member billing_period_range : AWS::BillingConductor::CustomLineItemBillingPeriodRange, "BillingPeriodRange"

    define_shape_methods
  end

  class BatchDisassociateResourcesFromCustomLineItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `DisassociateResourceResponseElement` for each resource
    # that's been disassociated from a percentage custom line item
    # successfully.
    member successfully_disassociated_resources : ::Array(AWS::BillingConductor::DisassociateResourceResponseElement), "SuccessfullyDisassociatedResources"

    # A list of `DisassociateResourceResponseElement` for each resource that
    # failed disassociation from a percentage custom line item.
    member failed_disassociated_resources : ::Array(AWS::BillingConductor::DisassociateResourceResponseElement), "FailedDisassociatedResources"

    define_shape_methods
  end

  # A summary report of actual Amazon Web Services charges and calculated
  # Amazon Web Services charges, based on the associated pricing plan of a
  # billing group.
  class BillingGroupCostReportElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a billing group.
    member arn : ::String, "Arn"

    # The actual Amazon Web Services charges for the billing group.
    member aws_cost : ::String, "AWSCost"

    # The hypothetical Amazon Web Services charges based on the associated
    # pricing plan of a billing group.
    member proforma_cost : ::String, "ProformaCost"

    # The billing group margin.
    member margin : ::String, "Margin"

    # The percentage of billing group margin.
    member margin_percentage : ::String, "MarginPercentage"

    # The displayed currency.
    member currency : ::String, "Currency"

    define_shape_methods
  end

  # A paginated call to retrieve a list of summary reports of actual Amazon
  # Web Services charges and the calculated Amazon Web Services charges,
  # broken down by attributes.
  class BillingGroupCostReportResultElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Number (ARN) that uniquely identifies the billing
    # group.
    member arn : ::String, "Arn"

    # The actual Amazon Web Services charges for the billing group.
    member aws_cost : ::String, "AWSCost"

    # The hypothetical Amazon Web Services charges based on the associated
    # pricing plan of a billing group.
    member proforma_cost : ::String, "ProformaCost"

    # The billing group margin.
    member margin : ::String, "Margin"

    # The percentage of the billing group margin.
    member margin_percentage : ::String, "MarginPercentage"

    # The displayed currency.
    member currency : ::String, "Currency"

    # The list of key-value pairs that represent the attributes by which the
    # `BillingGroupCostReportResults` are grouped. For example, if you want
    # the Amazon S3 service-level breakdown of a billing group for November
    # 2023, the attributes list will contain a key-value pair of
    # `"PRODUCT_NAME"` and `"S3"` and a key-value pair of `"BILLING_PERIOD"`
    # and `"Nov 2023"`.
    member attributes : ::Array(AWS::BillingConductor::Attribute), "Attributes"

    define_shape_methods
  end

  # A representation of a billing group.
  class BillingGroupListElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the billing group.
    member name : ::String, "Name"

    # The Amazon Resource Number (ARN) that can be used to uniquely identify
    # the billing group.
    member arn : ::String, "Arn"

    # The description of the billing group.
    member description : ::String, "Description"

    # The account ID that serves as the main account in a billing group.
    member primary_account_id : ::String, "PrimaryAccountId"

    member computation_preference : AWS::BillingConductor::ComputationPreference, "ComputationPreference"

    # The number of accounts in the particular billing group.
    member size : ::Int64, "Size", default: 0_i64

    # The time when the billing group was created.
    member creation_time : ::Int64, "CreationTime", default: 0_i64

    # The most recent time when the billing group was modified.
    member last_modified_time : ::Int64, "LastModifiedTime", default: 0_i64

    # The billing group status. Only one of the valid values can be used.
    member status : (AWS::BillingConductor::BillingGroupStatus | ::String), "Status", converter: AWS::BillingConductor::Converters::BillingGroupStatus

    # The reason why the billing group is in its current status.
    member status_reason : ::String, "StatusReason"

    # Specifies if the billing group has automatic account association
    # (`AutoAssociate`) enabled.
    member account_grouping : AWS::BillingConductor::ListBillingGroupAccountGrouping, "AccountGrouping"

    # The type of billing group.
    member billing_group_type : (AWS::BillingConductor::BillingGroupType | ::String), "BillingGroupType", converter: AWS::BillingConductor::Converters::BillingGroupType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", arn="
      @arn.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", primary_account_id="
      @primary_account_id.inspect(io)
      io << ", computation_preference="
      @computation_preference.inspect(io)
      io << ", size="
      @size.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", account_grouping="
      @account_grouping.inspect(io)
      io << ", billing_group_type="
      @billing_group_type.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::BillingGroupStatus, BillingGroupStatus,
    {Active, "ACTIVE", ""},
    {PrimaryAccountMissing, "PRIMARY_ACCOUNT_MISSING", ""},
    {Pending, "PENDING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::BillingGroupType, BillingGroupType,
    {Standard, "STANDARD", ""},
    {TransferBilling, "TRANSFER_BILLING", ""},
  )

  # A time range for which the margin summary is effective. The time range
  # can be up to 12 months.
  class BillingPeriodRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The inclusive start billing period that defines a billing period range
    # for the margin summary.
    member inclusive_start_billing_period : ::String, "InclusiveStartBillingPeriod", required: true

    # **Required.**
    # The exclusive end billing period that defines a billing period range
    # for the margin summary. For example, if you choose a billing period
    # that starts in October 2023 and ends in December 2023, the margin
    # summary will only include data from October 2023 and November 2023.
    member exclusive_end_billing_period : ::String, "ExclusiveEndBillingPeriod", required: true

    define_shape_methods
  end

  # The preferences and settings that will be used to compute the Amazon Web
  # Services charges for a billing group.
  class ComputationPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the pricing plan that's used to
    # compute the Amazon Web Services charges for a billing group.
    member pricing_plan_arn : ::String, "PricingPlanArn", required: true

    define_shape_methods
  end

  # The display settings of the custom line item
  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::ComputationRuleEnum, ComputationRuleEnum,
    {Itemized, "ITEMIZED", ""},
    {Consolidated, "CONSOLIDATED", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # Identifier of the resource in use.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # Type of the resource in use.
    member resource_type : ::String, "ResourceType"

    # Reason for the inconsistent state.
    member reason : (AWS::BillingConductor::ConflictExceptionReason | ::String), "Reason", converter: AWS::BillingConductor::Converters::ConflictExceptionReason

    define_shape_methods
  end

  # You can cause an inconsistent state by updating or deleting a resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::ConflictExceptionReason, ConflictExceptionReason,
    {ResourceNameConflict, "RESOURCE_NAME_CONFLICT", ""},
    {PricingRuleInPricingPlanConflict, "PRICING_RULE_IN_PRICING_PLAN_CONFLICT", ""},
    {PricingPlanAttachedToBillingGroupDeleteConflict, "PRICING_PLAN_ATTACHED_TO_BILLING_GROUP_DELETE_CONFLICT", ""},
    {PricingPlanReferencedByPreferenceDeleteConflict, "PRICING_PLAN_REFERENCED_BY_PREFERENCE_DELETE_CONFLICT", ""},
    {PricingRuleAttachedToPricingPlanDeleteConflict, "PRICING_RULE_ATTACHED_TO_PRICING_PLAN_DELETE_CONFLICT", ""},
    {WriteConflictRetry, "WRITE_CONFLICT_RETRY", ""},
  )

  class CreateBillingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The billing group name. The names must be unique.
    member name : ::String, "Name", required: true

    # **Required.**
    # The set of accounts that will be under the billing group. The set of
    # accounts resemble the linked accounts in a consolidated billing
    # family.
    member account_grouping : AWS::BillingConductor::AccountGrouping, "AccountGrouping", required: true

    # **Required.**
    # The preferences and settings that will be used to compute the Amazon
    # Web Services charges for a billing group.
    member computation_preference : AWS::BillingConductor::ComputationPreference, "ComputationPreference", required: true

    # A unique, case-sensitive identifier that you specify to ensure
    # idempotency of the request. Idempotency ensures that an API request
    # completes no more than one time. With an idempotent request, if the
    # original request completes successfully, any subsequent retries
    # complete successfully without performing any further actions.
    member client_token : ::String, "ClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # The account ID that serves as the main account in a billing group.
    member primary_account_id : ::String, "PrimaryAccountId"

    # The description of the billing group.
    member description : ::String, "Description"

    # A map that contains tag keys and tag values that are attached to a
    # billing group. This feature isn't available during the beta.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", account_grouping="
      @account_grouping.inspect(io)
      io << ", computation_preference="
      @computation_preference.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", primary_account_id="
      @primary_account_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateBillingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created billing group.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class CreateCustomLineItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom line item.
    member name : ::String, "Name", required: true

    # **Required.**
    # The description of the custom line item. This is shown on the Bills
    # page in association with the charge value.
    member description : ::String, "Description", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that references the billing group where
    # the custom line item applies to.
    member billing_group_arn : ::String, "BillingGroupArn", required: true

    # **Required.**
    # A `CustomLineItemChargeDetails` that describes the charge details for
    # a custom line item.
    member charge_details : AWS::BillingConductor::CustomLineItemChargeDetails, "ChargeDetails", required: true

    # A unique, case-sensitive identifier that you specify to ensure
    # idempotency of the request. Idempotency ensures that an API request
    # completes no more than one time. With an idempotent request, if the
    # original request completes successfully, any subsequent retries
    # complete successfully without performing any further actions.
    member client_token : ::String, "ClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # A time range for which the custom line item is effective.
    member billing_period_range : AWS::BillingConductor::CustomLineItemBillingPeriodRange, "BillingPeriodRange"

    # A map that contains tag keys and tag values that are attached to a
    # custom line item.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon Web Services account in which this custom line item will be
    # applied to.
    member account_id : ::String, "AccountId"

    # Specifies how the custom line item charges are computed.
    member computation_rule : (AWS::BillingConductor::ComputationRuleEnum | ::String), "ComputationRule", converter: AWS::BillingConductor::Converters::ComputationRuleEnum

    # Details controlling how the custom line item charges are presented in
    # the bill. Contains specifications for which service the charges will
    # be shown under.
    member presentation_details : AWS::BillingConductor::PresentationObject, "PresentationDetails"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", billing_group_arn="
      @billing_group_arn.inspect(io)
      io << ", charge_details="
      @charge_details.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", billing_period_range="
      @billing_period_range.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", computation_rule="
      @computation_rule.inspect(io)
      io << ", presentation_details="
      @presentation_details.inspect(io)
      io << ">"
    end
  end

  class CreateCustomLineItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created custom line item.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # The possible Amazon Web Services Free Tier configurations.
  class CreateFreeTierConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Activate or deactivate Amazon Web Services Free Tier.
    member activated : ::Bool, "Activated", required: true

    define_shape_methods
  end

  class CreatePricingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pricing plan. The names must be unique to each pricing
    # plan.
    member name : ::String, "Name", required: true

    # A unique, case-sensitive identifier that you specify to ensure
    # idempotency of the request. Idempotency ensures that an API request
    # completes no more than one time. With an idempotent request, if the
    # original request completes successfully, any subsequent retries
    # complete successfully without performing any further actions.
    member client_token : ::String, "ClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # The description of the pricing plan.
    member description : ::String, "Description"

    # A list of Amazon Resource Names (ARNs) that define the pricing plan
    # parameters.
    member pricing_rule_arns : ::Array(::String), "PricingRuleArns"

    # A map that contains tag keys and tag values that are attached to a
    # pricing plan.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", pricing_rule_arns="
      @pricing_rule_arns.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreatePricingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created pricing plan.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class CreatePricingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing rule name. The names must be unique to each pricing rule.
    member name : ::String, "Name", required: true

    # **Required.**
    # The scope of pricing rule that indicates if it's globally applicable,
    # or it's service-specific.
    member scope : (AWS::BillingConductor::PricingRuleScope | ::String), "Scope", converter: AWS::BillingConductor::Converters::PricingRuleScope, required: true

    # **Required.**
    # The type of pricing rule.
    member type_ : (AWS::BillingConductor::PricingRuleType | ::String), "Type", converter: AWS::BillingConductor::Converters::PricingRuleType, required: true

    # A unique, case-sensitive identifier that you specify to ensure
    # idempotency of the request. Idempotency ensures that an API request
    # completes no more than one time. With an idempotent request, if the
    # original request completes successfully, any subsequent retries
    # complete successfully without performing any further actions.
    member client_token : ::String, "ClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # The pricing rule description.
    member description : ::String, "Description"

    # A percentage modifier that's applied on the public pricing rates. Your
    # entry will be rounded to the nearest 2 decimal places.
    member modifier_percentage : ::Float64, "ModifierPercentage", converter: AWS::JSON::Float64Converter

    # If the `Scope` attribute is set to `SERVICE` or `SKU`, the attribute
    # indicates which service the `PricingRule` is applicable for.
    member service : ::String, "Service"

    # A map that contains tag keys and tag values that are attached to a
    # pricing rule.
    member tags : ::Hash(::String, ::String), "Tags"

    # The seller of services provided by Amazon Web Services, their
    # affiliates, or third-party providers selling services via Amazon Web
    # Services Marketplace.
    member billing_entity : ::String, "BillingEntity"

    # The set of tiering configurations for the pricing rule.
    member tiering : AWS::BillingConductor::CreateTieringInput, "Tiering"

    # Usage type is the unit that each service uses to measure the usage of
    # a specific type of resource.
    #
    # If the `Scope` attribute is set to `SKU`, this attribute indicates
    # which usage type the `PricingRule` is modifying. For example,
    # `USW2-BoxUsage:m2.2xlarge` describes an`M2 High Memory Double Extra
    # Large` instance in the US West (Oregon) Region.
    member usage_type : ::String, "UsageType"

    # Operation is the specific Amazon Web Services action covered by this
    # line item. This describes the specific usage of the line item.
    #
    # If the `Scope` attribute is set to `SKU`, this attribute indicates
    # which operation the `PricingRule` is modifying. For example, a value
    # of `RunInstances:0202` indicates the operation of running an Amazon
    # EC2 instance.
    member operation : ::String, "Operation"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", scope="
      @scope.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", modifier_percentage="
      @modifier_percentage.inspect(io)
      io << ", service="
      @service.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", billing_entity="
      @billing_entity.inspect(io)
      io << ", tiering="
      @tiering.inspect(io)
      io << ", usage_type="
      @usage_type.inspect(io)
      io << ", operation="
      @operation.inspect(io)
      io << ">"
    end
  end

  class CreatePricingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created pricing rule.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # The set of tiering configurations for the pricing rule.
  class CreateTieringInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The possible Amazon Web Services Free Tier configurations.
    member free_tier : AWS::BillingConductor::CreateFreeTierConfig, "FreeTier"

    # The set of custom tiers for the pricing rule.
    member custom_tiers : ::Array(AWS::BillingConductor::CustomTier), "CustomTiers"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::CurrencyCode, CurrencyCode,
    {Usd, "USD", ""},
    {Cny, "CNY", ""},
  )

  # The billing period range in which the custom line item request will be
  # applied.
  class CustomLineItemBillingPeriodRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The inclusive start billing period that defines a billing period range
    # where a custom line is applied.
    member inclusive_start_billing_period : ::String, "InclusiveStartBillingPeriod", required: true

    # The inclusive end billing period that defines a billing period range
    # where a custom line is applied.
    member exclusive_end_billing_period : ::String, "ExclusiveEndBillingPeriod"

    define_shape_methods
  end

  # The charge details of a custom line item. It should contain only one of
  # `Flat` or `Percentage`.
  class CustomLineItemChargeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the custom line item that indicates whether the charge is
    # a fee or credit.
    member type_ : (AWS::BillingConductor::CustomLineItemType | ::String), "Type", converter: AWS::BillingConductor::Converters::CustomLineItemType, required: true

    # A `CustomLineItemFlatChargeDetails` that describes the charge details
    # of a flat custom line item.
    member flat : AWS::BillingConductor::CustomLineItemFlatChargeDetails, "Flat"

    # A `CustomLineItemPercentageChargeDetails` that describes the charge
    # details of a percentage custom line item.
    member percentage : AWS::BillingConductor::CustomLineItemPercentageChargeDetails, "Percentage"

    # A representation of the line item filter.
    member line_item_filters : ::Array(AWS::BillingConductor::LineItemFilter), "LineItemFilters"

    define_shape_methods
  end

  # A representation of the charge details that are associated with a flat
  # custom line item.
  class CustomLineItemFlatChargeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The custom line item's fixed charge value in USD.
    member charge_value : ::Float64, "ChargeValue", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # A representation of a custom line item.
  class CustomLineItemListElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Names (ARNs) for custom line items.
    member arn : ::String, "Arn"

    # The custom line item's name.
    member name : ::String, "Name"

    # A `ListCustomLineItemChargeDetails` that describes the charge details
    # of a custom line item.
    member charge_details : AWS::BillingConductor::ListCustomLineItemChargeDetails, "ChargeDetails"

    # The custom line item's charge value currency. Only one of the valid
    # values can be used.
    member currency_code : (AWS::BillingConductor::CurrencyCode | ::String), "CurrencyCode", converter: AWS::BillingConductor::Converters::CurrencyCode

    # The custom line item's description. This is shown on the Bills page in
    # association with the charge value.
    member description : ::String, "Description"

    # The product code that's associated with the custom line item.
    member product_code : ::String, "ProductCode"

    # The Amazon Resource Name (ARN) that references the billing group where
    # the custom line item applies to.
    member billing_group_arn : ::String, "BillingGroupArn"

    # The time created.
    member creation_time : ::Int64, "CreationTime", default: 0_i64

    # The most recent time when the custom line item was modified.
    member last_modified_time : ::Int64, "LastModifiedTime", default: 0_i64

    # The number of resources that are associated to the custom line item.
    member association_size : ::Int64, "AssociationSize", default: 0_i64

    # The Amazon Web Services account in which this custom line item will be
    # applied to.
    member account_id : ::String, "AccountId"

    # The computation rule that determines how the custom line item charges
    # are computed and reflected in the bill.
    member computation_rule : (AWS::BillingConductor::ComputationRuleEnum | ::String), "ComputationRule", converter: AWS::BillingConductor::Converters::ComputationRuleEnum

    # Configuration details specifying how the custom line item charges are
    # presented, including which service the charges are shown under.
    member presentation_details : AWS::BillingConductor::PresentationObject, "PresentationDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", charge_details="
      @charge_details.inspect(io)
      io << ", currency_code="
      @currency_code.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", product_code="
      @product_code.inspect(io)
      io << ", billing_group_arn="
      @billing_group_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", association_size="
      @association_size.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", computation_rule="
      @computation_rule.inspect(io)
      io << ", presentation_details="
      @presentation_details.inspect(io)
      io << ">"
    end
  end

  # A representation of the charge details that are associated with a
  # percentage custom line item.
  class CustomLineItemPercentageChargeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The custom line item's percentage value. This will be multiplied
    # against the combined value of its associated resources to determine
    # its charge value.
    member percentage_value : ::Float64, "PercentageValue", converter: AWS::JSON::Float64Converter, required: true

    # A list of resource ARNs to associate to the percentage custom line
    # item.
    member associated_values : ::Array(::String), "AssociatedValues"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::CustomLineItemRelationship, CustomLineItemRelationship,
    {Parent, "PARENT", ""},
    {Child, "CHILD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::CustomLineItemType, CustomLineItemType,
    {Credit, "CREDIT", ""},
    {Fee, "FEE", ""},
  )

  # A representation of a custom line item version.
  class CustomLineItemVersionListElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the custom line item.
    member name : ::String, "Name"

    member charge_details : AWS::BillingConductor::ListCustomLineItemChargeDetails, "ChargeDetails"

    # The charge value currency of the custom line item.
    member currency_code : (AWS::BillingConductor::CurrencyCode | ::String), "CurrencyCode", converter: AWS::BillingConductor::Converters::CurrencyCode

    # The description of the custom line item.
    member description : ::String, "Description"

    # The product code that’s associated with the custom line item.
    member product_code : ::String, "ProductCode"

    # The Amazon Resource Name (ARN) of the billing group that the custom
    # line item applies to.
    member billing_group_arn : ::String, "BillingGroupArn"

    # The time when the custom line item version was created.
    member creation_time : ::Int64, "CreationTime", default: 0_i64

    # The most recent time that the custom line item version was modified.
    member last_modified_time : ::Int64, "LastModifiedTime", default: 0_i64

    # The number of resources that are associated with the custom line item.
    member association_size : ::Int64, "AssociationSize", default: 0_i64

    # The start billing period of the custom line item version.
    member start_billing_period : ::String, "StartBillingPeriod"

    # The end billing period of the custom line item version.
    member end_billing_period : ::String, "EndBillingPeriod"

    # A list of custom line item Amazon Resource Names (ARNs) to retrieve
    # information.
    member arn : ::String, "Arn"

    # The inclusive start time.
    member start_time : ::Int64, "StartTime", default: 0_i64

    # The Amazon Web Services account in which this custom line item will be
    # applied to.
    member account_id : ::String, "AccountId"

    # The computation rule for a specific version of a custom line item,
    # determining how charges are computed and reflected in the bill.
    member computation_rule : (AWS::BillingConductor::ComputationRuleEnum | ::String), "ComputationRule", converter: AWS::BillingConductor::Converters::ComputationRuleEnum

    # Presentation configuration for a specific version of a custom line
    # item, specifying how charges are displayed in the bill.
    member presentation_details : AWS::BillingConductor::PresentationObject, "PresentationDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", charge_details="
      @charge_details.inspect(io)
      io << ", currency_code="
      @currency_code.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", product_code="
      @product_code.inspect(io)
      io << ", billing_group_arn="
      @billing_group_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", association_size="
      @association_size.inspect(io)
      io << ", start_billing_period="
      @start_billing_period.inspect(io)
      io << ", end_billing_period="
      @end_billing_period.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", computation_rule="
      @computation_rule.inspect(io)
      io << ", presentation_details="
      @presentation_details.inspect(io)
      io << ">"
    end
  end

  # A custom tier for the pricing rule. Each custom tier applies a rate to
  # the usage that falls within the tier's range.
  class CustomTier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The inclusive start of the usage range that this tier applies to.
    member begin_range_inclusive : ::Float64, "BeginRangeInclusive", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The rate that's applied to the usage that falls within this tier.
    member rate_value : ::Float64, "RateValue", converter: AWS::JSON::Float64Converter, required: true

    # The exclusive end of the usage range that this tier applies to. If you
    # don't specify a value, this tier applies to all usage that is greater
    # than or equal to `BeginRangeInclusive`.
    member end_range_exclusive : ::Float64, "EndRangeExclusive", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class DeleteBillingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing group that you're
    # deleting.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class DeleteBillingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the deleted billing group.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DeleteCustomLineItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the custom line item to be deleted.
    member arn : ::String, "Arn", required: true

    member billing_period_range : AWS::BillingConductor::CustomLineItemBillingPeriodRange, "BillingPeriodRange"

    define_shape_methods
  end

  class DeleteCustomLineItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the deleted custom line item.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DeletePricingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the pricing plan that you're
    # deleting.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class DeletePricingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the deleted pricing plan.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DeletePricingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the pricing rule that you are
    # deleting.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class DeletePricingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the deleted pricing rule.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DisassociateAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing group that the array of
    # account IDs will disassociate from.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The array of account IDs to disassociate.
    member account_ids : ::Array(::String), "AccountIds", required: true

    define_shape_methods
  end

  class DisassociateAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the billing group that the array of
    # account IDs is disassociated from.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DisassociatePricingRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing plan Amazon Resource Name (ARN) to disassociate pricing
    # rules from.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # A list containing the Amazon Resource Name (ARN) of the pricing rules
    # that will be disassociated.
    member pricing_rule_arns : ::Array(::String), "PricingRuleArns", required: true

    define_shape_methods
  end

  class DisassociatePricingRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the pricing plan that the pricing
    # rules successfully disassociated from.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # A resource disassociation result for a percentage custom line item.
  class DisassociateResourceResponseElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource ARN that was disassociated from the custom line item.
    member arn : ::String, "Arn"

    # An `AssociateResourceError` that's shown if the resource
    # disassociation fails.
    member error : AWS::BillingConductor::AssociateResourceError, "Error"

    define_shape_methods
  end

  # The possible Amazon Web Services Free Tier configurations.
  class FreeTierConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Activate or deactivate Amazon Web Services Free Tier application.
    member activated : ::Bool, "Activated", required: true

    define_shape_methods
  end

  class GetBillingGroupCostReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Number (ARN) that uniquely identifies the billing
    # group.
    member arn : ::String, "Arn", required: true

    # A time range for which the margin summary is effective. You can
    # specify up to 12 months.
    member billing_period_range : AWS::BillingConductor::BillingPeriodRange, "BillingPeriodRange"

    # A list of strings that specify the attributes that are used to break
    # down costs in the margin summary reports for the billing group. For
    # example, you can view your costs by the Amazon Web Services service
    # name or the billing period.
    member group_by : ::Array((AWS::BillingConductor::GroupByAttributeName | ::String)), "GroupBy", converter: ::JSON::ArrayConverter(AWS::BillingConductor::Converters::GroupByAttributeName)

    # The maximum number of margin summary reports to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The pagination token used on subsequent calls to get reports.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetBillingGroupCostReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of margin summary reports.
    member billing_group_cost_report_results : ::Array(AWS::BillingConductor::BillingGroupCostReportResultElement), "BillingGroupCostReportResults"

    # The pagination token used on subsequent calls to get reports.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetBillingTransferPreferenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing transfer whose
    # preference you want to retrieve.
    member responsibility_transfer_arn : ::String, "ResponsibilityTransferArn", required: true

    define_shape_methods
  end

  class GetBillingTransferPreferenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing transfer that the
    # preference applies to.
    member responsibility_transfer_arn : ::String, "ResponsibilityTransferArn", required: true

    # **Required.**
    # The auto billing group creation preference for the billing transfer.
    member auto_billing_transfer_billing_group_creation : AWS::BillingConductor::AutoTransferBillingGroupCreationPreference, "AutoBillingTransferBillingGroupCreation", required: true

    # The most recent time when the preference was modified. This value is
    # empty if the preference has never been set for the billing transfer.
    member last_modified_time : ::Int64, "LastModifiedTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::GroupByAttributeName, GroupByAttributeName,
    {ProductName, "PRODUCT_NAME", ""},
    {BillingPeriod, "BILLING_PERIOD", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "Message"

    # Number of seconds you can retry after the call.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An unexpected error occurred while processing a request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message", http: true
  end

  # A representation of the line item filter for your custom line item. You
  # can use line item filters to include or exclude specific resource values
  # from the billing group's total cost. For example, if you create a custom
  # line item and you want to filter out a value, such as Savings Plans
  # discounts, you can update `LineItemFilter` to exclude it.
  class LineItemFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute of the line item filter. This specifies what attribute
    # that you can filter on.
    member attribute : (AWS::BillingConductor::LineItemFilterAttributeName | ::String), "Attribute", converter: AWS::BillingConductor::Converters::LineItemFilterAttributeName, required: true

    # **Required.**
    # The match criteria of the line item filter. This parameter specifies
    # whether not to include the resource value from the billing group total
    # cost.
    member match_option : (AWS::BillingConductor::MatchOption | ::String), "MatchOption", converter: AWS::BillingConductor::Converters::MatchOption, required: true

    # The values of the line item filter. This specifies the values to
    # filter on. Currently, you can only exclude Savings Plans discounts.
    member values : ::Array((AWS::BillingConductor::LineItemFilterValue | ::String)), "Values", default: ::Array((AWS::BillingConductor::LineItemFilterValue | ::String)).new, converter: ::JSON::ArrayConverter(AWS::BillingConductor::Converters::LineItemFilterValue)

    # The values of the line item filter. This specifies the values to
    # filter on.
    member attribute_values : ::Array(::String), "AttributeValues"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::LineItemFilterAttributeName, LineItemFilterAttributeName,
    {LineItemType, "LINE_ITEM_TYPE", ""},
    {Service, "SERVICE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::LineItemFilterValue, LineItemFilterValue,
    {SavingsPlanNegation, "SAVINGS_PLAN_NEGATION", ""},
  )

  # The filter on the account ID of the linked account, or any of the
  # following:
  #
  # `MONITORED`: linked accounts that are associated to billing groups.
  #
  # `UNMONITORED`: linked accounts that are not associated to billing
  # groups.
  #
  # `Billing Group Arn`: linked accounts that are associated to the provided
  # Billing Group Arn.
  class ListAccountAssociationsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # `MONITORED`: linked accounts that are associated to billing groups.
    #
    # `UNMONITORED`: linked accounts that are not associated to billing
    # groups.
    #
    # `Billing Group Arn`: linked accounts that are associated to the
    # provided Billing Group Arn.
    member association : ::String, "Association"

    # The Amazon Web Services account ID to filter on.
    member account_id : ::String, "AccountId"

    # The list of Amazon Web Services IDs to retrieve their associated
    # billing group for a given time range.
    member account_ids : ::Array(::String), "AccountIds"

    define_shape_methods
  end

  class ListAccountAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred billing period to get account associations.
    member billing_period : ::String, "BillingPeriod"

    # The filter on the account ID of the linked account, or any of the
    # following:
    #
    # `MONITORED`: linked accounts that are associated to billing groups.
    #
    # `UNMONITORED`: linked accounts that aren't associated to billing
    # groups.
    #
    # `Billing Group Arn`: linked accounts that are associated to the
    # provided billing group Arn.
    member filters : AWS::BillingConductor::ListAccountAssociationsFilter, "Filters"

    # The pagination token that's used on subsequent calls to retrieve
    # accounts.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAccountAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of linked accounts in the payer account.
    member linked_accounts : ::Array(AWS::BillingConductor::AccountAssociationsListElement), "LinkedAccounts"

    # The pagination token that's used on subsequent calls to get accounts.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " linked_accounts="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Specifies if the billing group has the following features enabled.
  class ListBillingGroupAccountGrouping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies if this billing group will automatically associate newly
    # added Amazon Web Services accounts that join your consolidated billing
    # family.
    member auto_associate : ::Bool, "AutoAssociate"

    # The Amazon Resource Name (ARN) that identifies the transfer
    # relationship for the billing group.
    member responsibility_transfer_arn : ::String, "ResponsibilityTransferArn"

    define_shape_methods
  end

  # The filter used to retrieve specific `BillingGroupCostReportElements`.
  class ListBillingGroupCostReportsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of Amazon Resource Names (ARNs) used to filter billing groups
    # to retrieve reports.
    member billing_group_arns : ::Array(::String), "BillingGroupArns"

    define_shape_methods
  end

  class ListBillingGroupCostReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred billing period for your report.
    member billing_period : ::String, "BillingPeriod"

    # The maximum number of reports to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The pagination token that's used on subsequent calls to get reports.
    member next_token : ::String, "NextToken"

    # A `ListBillingGroupCostReportsFilter` to specify billing groups to
    # retrieve reports from.
    member filters : AWS::BillingConductor::ListBillingGroupCostReportsFilter, "Filters"

    define_shape_methods
  end

  class ListBillingGroupCostReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `BillingGroupCostReportElement` retrieved.
    member billing_group_cost_reports : ::Array(AWS::BillingConductor::BillingGroupCostReportElement), "BillingGroupCostReports"

    # The pagination token that's used on subsequent calls to get reports.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The filter that specifies the billing groups and pricing plans to
  # retrieve billing group information.
  class ListBillingGroupsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of billing group Amazon Resource Names (ARNs) to retrieve
    # information.
    member arns : ::Array(::String), "Arns"

    # The pricing plan Amazon Resource Names (ARNs) to retrieve information.
    member pricing_plan : ::String, "PricingPlan"

    # A list of billing groups to retrieve their current status for a
    # specific time range
    member statuses : ::Array((AWS::BillingConductor::BillingGroupStatus | ::String)), "Statuses", converter: ::JSON::ArrayConverter(AWS::BillingConductor::Converters::BillingGroupStatus)

    # Specifies if this billing group will automatically associate newly
    # added Amazon Web Services accounts that join your consolidated billing
    # family.
    member auto_associate : ::Bool, "AutoAssociate"

    # A list of primary account IDs to filter the billing groups.
    member primary_account_ids : ::Array(::String), "PrimaryAccountIds"

    # Filter billing groups by their type.
    member billing_group_types : ::Array((AWS::BillingConductor::BillingGroupType | ::String)), "BillingGroupTypes", converter: ::JSON::ArrayConverter(AWS::BillingConductor::Converters::BillingGroupType)

    # Filter billing groups by their names.
    member names : ::Array(AWS::BillingConductor::StringSearch), "Names"

    # Filter billing groups by their responsibility transfer ARNs.
    member responsibility_transfer_arns : ::Array(::String), "ResponsibilityTransferArns"

    define_shape_methods
  end

  class ListBillingGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred billing period to get billing groups.
    member billing_period : ::String, "BillingPeriod"

    # The maximum number of billing groups to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The pagination token that's used on subsequent calls to get billing
    # groups.
    member next_token : ::String, "NextToken"

    # A `ListBillingGroupsFilter` that specifies the billing group and
    # pricing plan to retrieve billing group information.
    member filters : AWS::BillingConductor::ListBillingGroupsFilter, "Filters"

    define_shape_methods
  end

  class ListBillingGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `BillingGroupListElement` retrieved.
    member billing_groups : ::Array(AWS::BillingConductor::BillingGroupListElement), "BillingGroups"

    # The pagination token that's used on subsequent calls to get billing
    # groups.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " billing_groups="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A representation of the charge details of a custom line item.
  class ListCustomLineItemChargeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the custom line item that indicates whether the charge is
    # a `fee` or `credit`.
    member type_ : (AWS::BillingConductor::CustomLineItemType | ::String), "Type", converter: AWS::BillingConductor::Converters::CustomLineItemType, required: true

    # A `ListCustomLineItemFlatChargeDetails` that describes the charge
    # details of a flat custom line item.
    member flat : AWS::BillingConductor::ListCustomLineItemFlatChargeDetails, "Flat"

    # A `ListCustomLineItemPercentageChargeDetails` that describes the
    # charge details of a percentage custom line item.
    member percentage : AWS::BillingConductor::ListCustomLineItemPercentageChargeDetails, "Percentage"

    # A representation of the line item filter.
    member line_item_filters : ::Array(AWS::BillingConductor::LineItemFilter), "LineItemFilters"

    define_shape_methods
  end

  # A representation of the charge details that are associated with a flat
  # custom line item.
  class ListCustomLineItemFlatChargeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The custom line item's fixed charge value in USD.
    member charge_value : ::Float64, "ChargeValue", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # A representation of the charge details that are associated with a
  # percentage custom line item.
  class ListCustomLineItemPercentageChargeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The custom line item's percentage value. This will be multiplied
    # against the combined value of its associated resources to determine
    # its charge value.
    member percentage_value : ::Float64, "PercentageValue", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # A billing period filter that specifies the custom line item versions to
  # retrieve.
  class ListCustomLineItemVersionsBillingPeriodRangeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The inclusive start billing period that defines a billing period range
    # where a custom line item version is applied.
    member start_billing_period : ::String, "StartBillingPeriod"

    # The exclusive end billing period that defines a billing period range
    # where a custom line item version is applied.
    member end_billing_period : ::String, "EndBillingPeriod"

    define_shape_methods
  end

  # A filter that specifies the billing period range where the custom line
  # item versions reside.
  class ListCustomLineItemVersionsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The billing period range in which the custom line item version is
    # applied.
    member billing_period_range : AWS::BillingConductor::ListCustomLineItemVersionsBillingPeriodRangeFilter, "BillingPeriodRange"

    define_shape_methods
  end

  class ListCustomLineItemVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the custom line item.
    member arn : ::String, "Arn", required: true

    # The maximum number of custom line item versions to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The pagination token that's used on subsequent calls to retrieve
    # custom line item versions.
    member next_token : ::String, "NextToken"

    # A `ListCustomLineItemVersionsFilter` that specifies the billing period
    # range in which the custom line item versions are applied.
    member filters : AWS::BillingConductor::ListCustomLineItemVersionsFilter, "Filters"

    define_shape_methods
  end

  class ListCustomLineItemVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `CustomLineItemVersionListElements` that are received.
    member custom_line_item_versions : ::Array(AWS::BillingConductor::CustomLineItemVersionListElement), "CustomLineItemVersions"

    # The pagination token that's used on subsequent calls to retrieve
    # custom line item versions.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " custom_line_item_versions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A filter that specifies the custom line items and billing groups to
  # retrieve FFLI information.
  class ListCustomLineItemsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of custom line items to retrieve information.
    member names : ::Array(::String), "Names"

    # The billing group Amazon Resource Names (ARNs) to retrieve
    # information.
    member billing_groups : ::Array(::String), "BillingGroups"

    # A list of custom line item ARNs to retrieve information.
    member arns : ::Array(::String), "Arns"

    # The Amazon Web Services accounts in which this custom line item will
    # be applied to.
    member account_ids : ::Array(::String), "AccountIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " names="
      io << "[REDACTED]"
      io << ", billing_groups="
      @billing_groups.inspect(io)
      io << ", arns="
      @arns.inspect(io)
      io << ", account_ids="
      @account_ids.inspect(io)
      io << ">"
    end
  end

  class ListCustomLineItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred billing period to get custom line items (FFLIs).
    member billing_period : ::String, "BillingPeriod"

    # The maximum number of billing groups to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The pagination token that's used on subsequent calls to get custom
    # line items (FFLIs).
    member next_token : ::String, "NextToken"

    # A `ListCustomLineItemsFilter` that specifies the custom line item
    # names and/or billing group Amazon Resource Names (ARNs) to retrieve
    # FFLI information.
    member filters : AWS::BillingConductor::ListCustomLineItemsFilter, "Filters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " billing_period="
      @billing_period.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListCustomLineItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `FreeFormLineItemListElements` received.
    member custom_line_items : ::Array(AWS::BillingConductor::CustomLineItemListElement), "CustomLineItems"

    # The pagination token that's used on subsequent calls to get custom
    # line items (FFLIs).
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " custom_line_items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListPricingPlansAssociatedWithPricingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing rule Amazon Resource Name (ARN) for which associations
    # will be listed.
    member pricing_rule_arn : ::String, "PricingRuleArn", required: true

    # The pricing plan billing period for which associations will be listed.
    member billing_period : ::String, "BillingPeriod"

    # The optional maximum number of pricing rule associations to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The optional pagination token returned by a previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPricingPlansAssociatedWithPricingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pricing plan billing period for which associations will be listed.
    member billing_period : ::String, "BillingPeriod"

    # The pricing rule Amazon Resource Name (ARN) for which associations
    # will be listed.
    member pricing_rule_arn : ::String, "PricingRuleArn"

    # The list containing pricing plans that are associated with the
    # requested pricing rule.
    member pricing_plan_arns : ::Array(::String), "PricingPlanArns"

    # The pagination token to be used on subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The filter that specifies the Amazon Resource Names (ARNs) of pricing
  # plans, to retrieve pricing plan information.
  class ListPricingPlansFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of pricing plan Amazon Resource Names (ARNs) to retrieve
    # information.
    member arns : ::Array(::String), "Arns"

    define_shape_methods
  end

  class ListPricingPlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred billing period to get pricing plan.
    member billing_period : ::String, "BillingPeriod"

    # A `ListPricingPlansFilter` that specifies the Amazon Resource Name
    # (ARNs) of pricing plans to retrieve pricing plans information.
    member filters : AWS::BillingConductor::ListPricingPlansFilter, "Filters"

    # The maximum number of pricing plans to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The pagination token that's used on subsequent call to get pricing
    # plans.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPricingPlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The billing period for which the described pricing plans are
    # applicable.
    member billing_period : ::String, "BillingPeriod"

    # A list of `PricingPlanListElement` retrieved.
    member pricing_plans : ::Array(AWS::BillingConductor::PricingPlanListElement), "PricingPlans"

    # The pagination token that's used on subsequent calls to get pricing
    # plans.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " billing_period="
      @billing_period.inspect(io)
      io << ", pricing_plans="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListPricingRulesAssociatedToPricingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the pricing plan for which
    # associations are to be listed.
    member pricing_plan_arn : ::String, "PricingPlanArn", required: true

    # The billing period for which the pricing rule associations are to be
    # listed.
    member billing_period : ::String, "BillingPeriod"

    # The optional maximum number of pricing rule associations to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The optional pagination token returned by a previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPricingRulesAssociatedToPricingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The billing period for which the pricing rule associations are listed.
    member billing_period : ::String, "BillingPeriod"

    # The Amazon Resource Name (ARN) of the pricing plan for which
    # associations are listed.
    member pricing_plan_arn : ::String, "PricingPlanArn"

    # A list containing pricing rules that are associated with the requested
    # pricing plan.
    member pricing_rule_arns : ::Array(::String), "PricingRuleArns"

    # The pagination token to be used on subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The filter that specifies criteria that the pricing rules returned by
  # the `ListPricingRules` API will adhere to.
  class ListPricingRulesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list containing the pricing rule Amazon Resource Names (ARNs) to
    # include in the API response.
    member arns : ::Array(::String), "Arns"

    define_shape_methods
  end

  class ListPricingRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred billing period to get the pricing plan.
    member billing_period : ::String, "BillingPeriod"

    # A `DescribePricingRuleFilter` that specifies the Amazon Resource Name
    # (ARNs) of pricing rules to retrieve pricing rules information.
    member filters : AWS::BillingConductor::ListPricingRulesFilter, "Filters"

    # The maximum number of pricing rules to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The pagination token that's used on subsequent call to get pricing
    # rules.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPricingRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The billing period for which the described pricing rules are
    # applicable.
    member billing_period : ::String, "BillingPeriod"

    # A list containing the described pricing rules.
    member pricing_rules : ::Array(AWS::BillingConductor::PricingRuleListElement), "PricingRules"

    # The pagination token that's used on subsequent calls to get pricing
    # rules.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " billing_period="
      @billing_period.inspect(io)
      io << ", pricing_rules="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A filter that specifies the type of resource associations that should be
  # retrieved for a custom line item.
  class ListResourcesAssociatedToCustomLineItemFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of relationship between the custom line item and the
    # associated resource.
    member relationship : (AWS::BillingConductor::CustomLineItemRelationship | ::String), "Relationship", converter: AWS::BillingConductor::Converters::CustomLineItemRelationship

    define_shape_methods
  end

  class ListResourcesAssociatedToCustomLineItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the custom line item for which the resource associations
    # will be listed.
    member arn : ::String, "Arn", required: true

    # The billing period for which the resource associations will be listed.
    member billing_period : ::String, "BillingPeriod"

    # (Optional) The maximum number of resource associations to be
    # retrieved.
    member max_results : ::Int32, "MaxResults"

    # (Optional) The pagination token that's returned by a previous request.
    member next_token : ::String, "NextToken"

    # (Optional) A `ListResourcesAssociatedToCustomLineItemFilter` that can
    # specify the types of resources that should be retrieved.
    member filters : AWS::BillingConductor::ListResourcesAssociatedToCustomLineItemFilter, "Filters"

    define_shape_methods
  end

  class ListResourcesAssociatedToCustomLineItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom line item ARN for which the resource associations are
    # listed.
    member arn : ::String, "Arn"

    # A list of `ListResourcesAssociatedToCustomLineItemResponseElement` for
    # each resource association retrieved.
    member associated_resources : ::Array(AWS::BillingConductor::ListResourcesAssociatedToCustomLineItemResponseElement), "AssociatedResources"

    # The pagination token to be used in subsequent requests to retrieve
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A representation of a resource association for a custom line item.
  class ListResourcesAssociatedToCustomLineItemResponseElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the associated resource.
    member arn : ::String, "Arn"

    # The type of relationship between the custom line item and the
    # associated resource.
    member relationship : (AWS::BillingConductor::CustomLineItemRelationship | ::String), "Relationship", converter: AWS::BillingConductor::Converters::CustomLineItemRelationship

    # The end billing period of the associated resource.
    member end_billing_period : ::String, "EndBillingPeriod"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource to list
    # the tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::MatchOption, MatchOption,
    {NotEqual, "NOT_EQUAL", ""},
    {Equal, "EQUAL", ""},
  )

  # An object that defines how custom line item charges are presented in the
  # bill, containing specifications for service presentation.
  class PresentationObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The service under which the custom line item charges will be
    # presented. Must be a string between 1 and 128 characters matching the
    # pattern "`^[a-zA-Z0-9]+$`".
    member service : ::String, "Service", required: true

    define_shape_methods
  end

  # A representation of a pricing plan.
  class PricingPlanListElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a pricing plan.
    member name : ::String, "Name"

    # The pricing plan Amazon Resource Names (ARN). This can be used to
    # uniquely identify a pricing plan.
    member arn : ::String, "Arn"

    # The pricing plan description.
    member description : ::String, "Description"

    # The pricing rules count that's currently associated with this pricing
    # plan list element.
    member size : ::Int64, "Size", default: 0_i64

    # The time when the pricing plan was created.
    member creation_time : ::Int64, "CreationTime", default: 0_i64

    # The most recent time when the pricing plan was modified.
    member last_modified_time : ::Int64, "LastModifiedTime", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", arn="
      @arn.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", size="
      @size.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ">"
    end
  end

  # A representation of a pricing rule.
  class PricingRuleListElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a pricing rule.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) used to uniquely identify a pricing
    # rule.
    member arn : ::String, "Arn"

    # The pricing rule description.
    member description : ::String, "Description"

    # The scope of pricing rule that indicates if it is globally applicable,
    # or if it is service-specific.
    member scope : (AWS::BillingConductor::PricingRuleScope | ::String), "Scope", converter: AWS::BillingConductor::Converters::PricingRuleScope

    # The type of pricing rule.
    member type_ : (AWS::BillingConductor::PricingRuleType | ::String), "Type", converter: AWS::BillingConductor::Converters::PricingRuleType

    # A percentage modifier applied on the public pricing rates.
    member modifier_percentage : ::Float64, "ModifierPercentage", converter: AWS::JSON::Float64Converter

    # If the `Scope` attribute is `SERVICE`, this attribute indicates which
    # service the `PricingRule` is applicable for.
    member service : ::String, "Service"

    # The pricing plans count that this pricing rule is associated with.
    member associated_pricing_plan_count : ::Int64, "AssociatedPricingPlanCount", default: 0_i64

    # The time when the pricing rule was created.
    member creation_time : ::Int64, "CreationTime", default: 0_i64

    # The most recent time when the pricing rule was modified.
    member last_modified_time : ::Int64, "LastModifiedTime", default: 0_i64

    # The seller of services provided by Amazon Web Services, their
    # affiliates, or third-party providers selling services via Amazon Web
    # Services Marketplace.
    member billing_entity : ::String, "BillingEntity"

    # The set of tiering configurations for the pricing rule.
    member tiering : AWS::BillingConductor::Tiering, "Tiering"

    # Usage type is the unit that each service uses to measure the usage of
    # a specific type of resource.
    #
    # If the `Scope` attribute is set to `SKU`, this attribute indicates
    # which usage type the `PricingRule` is modifying. For example,
    # `USW2-BoxUsage:m2.2xlarge` describes an`M2 High Memory Double Extra
    # Large` instance in the US West (Oregon) Region.
    member usage_type : ::String, "UsageType"

    # Operation is the specific Amazon Web Services action covered by this
    # line item. This describes the specific usage of the line item.
    #
    # If the `Scope` attribute is set to `SKU`, this attribute indicates
    # which operation the `PricingRule` is modifying. For example, a value
    # of `RunInstances:0202` indicates the operation of running an Amazon
    # EC2 instance.
    member operation : ::String, "Operation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", arn="
      @arn.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", scope="
      @scope.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", modifier_percentage="
      @modifier_percentage.inspect(io)
      io << ", service="
      @service.inspect(io)
      io << ", associated_pricing_plan_count="
      @associated_pricing_plan_count.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", billing_entity="
      @billing_entity.inspect(io)
      io << ", tiering="
      @tiering.inspect(io)
      io << ", usage_type="
      @usage_type.inspect(io)
      io << ", operation="
      @operation.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::PricingRuleScope, PricingRuleScope,
    {Global, "GLOBAL", ""},
    {Service, "SERVICE", ""},
    {BillingEntity, "BILLING_ENTITY", ""},
    {Sku, "SKU", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::PricingRuleType, PricingRuleType,
    {Markup, "MARKUP", ""},
    {Discount, "DISCOUNT", ""},
    {Tiering, "TIERING", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # Resource identifier that was not found.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # Resource type that was not found.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The request references a resource that doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::SearchOption, SearchOption,
    {StartsWith, "STARTS_WITH", ""},
  )

  struct ServiceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The unique code identifier of the service limit that is being
    # exceeded.
    member limit_code : ::String, "LimitCode"

    # **Required.**
    # The unique code for the service of the limit that is being exceeded.
    member service_code : ::String, "ServiceCode"

    # Identifier of the resource affected.
    member resource_id : ::String, "ResourceId"

    # Type of the resource affected.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The request would cause a service limit to exceed.
  class ServiceLimitExceededException < ServiceError
    json_error ServiceLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that defines string search parameters.
  class StringSearch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The search option to be applied when performing the string search.
    member search_option : (AWS::BillingConductor::SearchOption | ::String), "SearchOption", converter: AWS::BillingConductor::Converters::SearchOption, required: true

    # **Required.**
    # The value to search for within the specified string field.
    member search_value : ::String, "SearchValue", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which to add tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags to add to the resource as a list of key-value pairs.
    member tags : ::Hash(::String, ::String), "Tags", required: true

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
    member message : ::String, "Message"

    # Number of seconds you can safely retry after the call.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message", http: true
  end

  # The set of tiering configurations for the pricing rule.
  class Tiering
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The possible Amazon Web Services Free Tier configurations.
    member free_tier : AWS::BillingConductor::FreeTierConfig, "FreeTier"

    # The set of custom tiers for the pricing rule.
    member custom_tiers : ::Array(AWS::BillingConductor::CustomTier), "CustomTiers"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which to delete
    # tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags to delete from the resource as a list of key-value pairs.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies if the billing group has the following features enabled.
  class UpdateBillingGroupAccountGrouping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies if this billing group will automatically associate newly
    # added Amazon Web Services accounts that join your consolidated billing
    # family.
    member auto_associate : ::Bool, "AutoAssociate"

    # The Amazon Resource Name (ARN) that identifies the transfer
    # relationship. Note: Modifications to the ResponsibilityTransferArn are
    # not permitted for existing billing groups.
    member responsibility_transfer_arn : ::String, "ResponsibilityTransferArn"

    define_shape_methods
  end

  class UpdateBillingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing group being updated.
    member arn : ::String, "Arn", required: true

    # The name of the billing group. The names must be unique to each
    # billing group.
    member name : ::String, "Name"

    # The status of the billing group. Only one of the valid values can be
    # used.
    member status : (AWS::BillingConductor::BillingGroupStatus | ::String), "Status", converter: AWS::BillingConductor::Converters::BillingGroupStatus

    # The preferences and settings that will be used to compute the Amazon
    # Web Services charges for a billing group.
    member computation_preference : AWS::BillingConductor::ComputationPreference, "ComputationPreference"

    # A description of the billing group.
    member description : ::String, "Description"

    # Specifies if the billing group has automatic account association
    # (`AutoAssociate`) enabled.
    member account_grouping : AWS::BillingConductor::UpdateBillingGroupAccountGrouping, "AccountGrouping"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", computation_preference="
      @computation_preference.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", account_grouping="
      @account_grouping.inspect(io)
      io << ">"
    end
  end

  class UpdateBillingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the billing group that was updated.
    member arn : ::String, "Arn"

    # The name of the billing group. The names must be unique to each
    # billing group.
    member name : ::String, "Name"

    # A description of the billing group.
    member description : ::String, "Description"

    # The account ID that serves as the main account in a billing group.
    member primary_account_id : ::String, "PrimaryAccountId"

    # The Amazon Resource Name (ARN) of the pricing plan to compute Amazon
    # Web Services charges for the billing group.
    member pricing_plan_arn : ::String, "PricingPlanArn"

    # The number of accounts in the particular billing group.
    member size : ::Int64, "Size", default: 0_i64

    # The most recent time when the billing group was modified.
    member last_modified_time : ::Int64, "LastModifiedTime", default: 0_i64

    # The status of the billing group. Only one of the valid values can be
    # used.
    member status : (AWS::BillingConductor::BillingGroupStatus | ::String), "Status", converter: AWS::BillingConductor::Converters::BillingGroupStatus

    # The reason why the billing group is in its current status.
    member status_reason : ::String, "StatusReason"

    # Specifies if the billing group has automatic account association
    # (`AutoAssociate`) enabled.
    member account_grouping : AWS::BillingConductor::UpdateBillingGroupAccountGrouping, "AccountGrouping"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", primary_account_id="
      @primary_account_id.inspect(io)
      io << ", pricing_plan_arn="
      @pricing_plan_arn.inspect(io)
      io << ", size="
      @size.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", account_grouping="
      @account_grouping.inspect(io)
      io << ">"
    end
  end

  class UpdateBillingTransferPreferenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you specify to ensure
    # idempotency of the request. Idempotency ensures that an API request
    # completes no more than one time. With an idempotent request, if the
    # original request completes successfully, any subsequent retries
    # complete successfully without performing any further actions.
    member client_token : ::String, "ClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing transfer whose
    # preference you want to set.
    member responsibility_transfer_arn : ::String, "ResponsibilityTransferArn", required: true

    # **Required.**
    # The auto billing group creation preference to set for the billing
    # transfer.
    member auto_billing_transfer_billing_group_creation : AWS::BillingConductor::AutoTransferBillingGroupCreationPreference, "AutoBillingTransferBillingGroupCreation", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateBillingTransferPreferenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing transfer that the
    # preference applies to.
    member responsibility_transfer_arn : ::String, "ResponsibilityTransferArn", required: true

    # **Required.**
    # The updated auto billing group creation preference for the billing
    # transfer.
    member auto_billing_transfer_billing_group_creation : AWS::BillingConductor::AutoTransferBillingGroupCreationPreference, "AutoBillingTransferBillingGroupCreation", required: true

    # **Required.**
    # The most recent time when the preference was modified.
    member last_modified_time : ::Int64, "LastModifiedTime", default: 0_i64, required: true

    define_shape_methods
  end

  # A representation of the new charge details of a custom line item. This
  # should contain only one of `Flat` or `Percentage`.
  class UpdateCustomLineItemChargeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An `UpdateCustomLineItemFlatChargeDetails` that describes the new
    # charge details of a flat custom line item.
    member flat : AWS::BillingConductor::UpdateCustomLineItemFlatChargeDetails, "Flat"

    # An `UpdateCustomLineItemPercentageChargeDetails` that describes the
    # new charge details of a percentage custom line item.
    member percentage : AWS::BillingConductor::UpdateCustomLineItemPercentageChargeDetails, "Percentage"

    # A representation of the line item filter.
    member line_item_filters : ::Array(AWS::BillingConductor::LineItemFilter), "LineItemFilters"

    define_shape_methods
  end

  # A representation of the new charge details that are associated with a
  # flat custom line item.
  class UpdateCustomLineItemFlatChargeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The custom line item's new fixed charge value in USD.
    member charge_value : ::Float64, "ChargeValue", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  class UpdateCustomLineItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the custom line item to be updated.
    member arn : ::String, "Arn", required: true

    # The new name for the custom line item.
    member name : ::String, "Name"

    # The new line item description of the custom line item.
    member description : ::String, "Description"

    # A `ListCustomLineItemChargeDetails` containing the new charge details
    # for the custom line item.
    member charge_details : AWS::BillingConductor::UpdateCustomLineItemChargeDetails, "ChargeDetails"

    member billing_period_range : AWS::BillingConductor::CustomLineItemBillingPeriodRange, "BillingPeriodRange"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", charge_details="
      @charge_details.inspect(io)
      io << ", billing_period_range="
      @billing_period_range.inspect(io)
      io << ">"
    end
  end

  class UpdateCustomLineItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the successfully updated custom line item.
    member arn : ::String, "Arn"

    # The ARN of the billing group that the custom line item is applied to.
    member billing_group_arn : ::String, "BillingGroupArn"

    # The name of the successfully updated custom line item.
    member name : ::String, "Name"

    # The description of the successfully updated custom line item.
    member description : ::String, "Description"

    # A `ListCustomLineItemChargeDetails` containing the charge details of
    # the successfully updated custom line item.
    member charge_details : AWS::BillingConductor::ListCustomLineItemChargeDetails, "ChargeDetails"

    # The most recent time when the custom line item was modified.
    member last_modified_time : ::Int64, "LastModifiedTime", default: 0_i64

    # The number of resources that are associated to the custom line item.
    member association_size : ::Int64, "AssociationSize", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", billing_group_arn="
      @billing_group_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", charge_details="
      @charge_details.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", association_size="
      @association_size.inspect(io)
      io << ">"
    end
  end

  # A representation of the new charge details that are associated with a
  # percentage custom line item.
  class UpdateCustomLineItemPercentageChargeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The custom line item's new percentage value. This will be multiplied
    # against the combined value of its associated resources to determine
    # its charge value.
    member percentage_value : ::Float64, "PercentageValue", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # The possible Amazon Web Services Free Tier configurations.
  class UpdateFreeTierConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Activate or deactivate application of Amazon Web Services Free Tier.
    member activated : ::Bool, "Activated", required: true

    define_shape_methods
  end

  class UpdatePricingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the pricing plan that you're
    # updating.
    member arn : ::String, "Arn", required: true

    # The name of the pricing plan. The name must be unique to each pricing
    # plan.
    member name : ::String, "Name"

    # The description of the pricing plan.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdatePricingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated pricing plan.
    member arn : ::String, "Arn"

    # The name of the pricing plan. The name must be unique to each pricing
    # plan.
    member name : ::String, "Name"

    # The new description for the pricing rule.
    member description : ::String, "Description"

    # The pricing rules count that's currently associated with this pricing
    # plan list.
    member size : ::Int64, "Size", default: 0_i64

    # The most recent time when the pricing plan was modified.
    member last_modified_time : ::Int64, "LastModifiedTime", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", size="
      @size.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ">"
    end
  end

  class UpdatePricingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the pricing rule to update.
    member arn : ::String, "Arn", required: true

    # The new name of the pricing rule. The name must be unique to each
    # pricing rule.
    member name : ::String, "Name"

    # The new description for the pricing rule.
    member description : ::String, "Description"

    # The new pricing rule type.
    member type_ : (AWS::BillingConductor::PricingRuleType | ::String), "Type", converter: AWS::BillingConductor::Converters::PricingRuleType

    # The new modifier to show pricing plan rates as a percentage. Your
    # entry will be rounded to the nearest 2 decimal places.
    member modifier_percentage : ::Float64, "ModifierPercentage", converter: AWS::JSON::Float64Converter

    # The set of tiering configurations for the pricing rule.
    member tiering : AWS::BillingConductor::UpdateTieringInput, "Tiering"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", modifier_percentage="
      @modifier_percentage.inspect(io)
      io << ", tiering="
      @tiering.inspect(io)
      io << ">"
    end
  end

  class UpdatePricingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the successfully updated pricing
    # rule.
    member arn : ::String, "Arn"

    # The new name of the pricing rule. The name must be unique to each
    # pricing rule.
    member name : ::String, "Name"

    # The new description for the pricing rule.
    member description : ::String, "Description"

    # The scope of pricing rule that indicates if it's globally applicable,
    # or it's service-specific.
    member scope : (AWS::BillingConductor::PricingRuleScope | ::String), "Scope", converter: AWS::BillingConductor::Converters::PricingRuleScope

    # The new pricing rule type.
    member type_ : (AWS::BillingConductor::PricingRuleType | ::String), "Type", converter: AWS::BillingConductor::Converters::PricingRuleType

    # The new modifier to show pricing plan rates as a percentage.
    member modifier_percentage : ::Float64, "ModifierPercentage", converter: AWS::JSON::Float64Converter

    # If the `Scope` attribute is set to `SERVICE`, the attribute indicates
    # which service the `PricingRule` is applicable for.
    member service : ::String, "Service"

    # The pricing plans count that this pricing rule is associated with.
    member associated_pricing_plan_count : ::Int64, "AssociatedPricingPlanCount", default: 0_i64

    # The most recent time the pricing rule was modified.
    member last_modified_time : ::Int64, "LastModifiedTime", default: 0_i64

    # The seller of services provided by Amazon Web Services, their
    # affiliates, or third-party providers selling services via Amazon Web
    # Services Marketplace.
    member billing_entity : ::String, "BillingEntity"

    # The set of tiering configurations for the pricing rule.
    member tiering : AWS::BillingConductor::UpdateTieringInput, "Tiering"

    # Usage type is the unit that each service uses to measure the usage of
    # a specific type of resource.
    #
    # If the `Scope` attribute is set to `SKU`, this attribute indicates
    # which usage type the `PricingRule` is modifying. For example,
    # `USW2-BoxUsage:m2.2xlarge` describes an `M2 High Memory Double Extra
    # Large` instance in the US West (Oregon) Region.
    member usage_type : ::String, "UsageType"

    # Operation refers to the specific Amazon Web Services covered by this
    # line item. This describes the specific usage of the line item.
    #
    # If the `Scope` attribute is set to `SKU`, this attribute indicates
    # which operation the `PricingRule` is modifying. For example, a value
    # of `RunInstances:0202` indicates the operation of running an Amazon
    # EC2 instance.
    member operation : ::String, "Operation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", scope="
      @scope.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", modifier_percentage="
      @modifier_percentage.inspect(io)
      io << ", service="
      @service.inspect(io)
      io << ", associated_pricing_plan_count="
      @associated_pricing_plan_count.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", billing_entity="
      @billing_entity.inspect(io)
      io << ", tiering="
      @tiering.inspect(io)
      io << ", usage_type="
      @usage_type.inspect(io)
      io << ", operation="
      @operation.inspect(io)
      io << ">"
    end
  end

  # The set of tiering configurations for the pricing rule.
  class UpdateTieringInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The possible Amazon Web Services Free Tier configurations.
    member free_tier : AWS::BillingConductor::UpdateFreeTierConfig, "FreeTier"

    # The set of custom tiers for the pricing rule.
    member custom_tiers : ::Array(AWS::BillingConductor::CustomTier), "CustomTiers"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The reason the request's validation failed.
    member reason : (AWS::BillingConductor::ValidationExceptionReason | ::String), "Reason", converter: AWS::BillingConductor::Converters::ValidationExceptionReason

    # The fields that caused the error, if applicable.
    member fields : ::Array(AWS::BillingConductor::ValidationExceptionField), "Fields"

    define_shape_methods
  end

  # The input doesn't match with the constraints specified by Amazon Web
  # Services services.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # The field's information of a request that resulted in an exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The message describing why the field failed validation.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BillingConductor::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
    {PrimaryNotAssociated, "PRIMARY_NOT_ASSOCIATED", ""},
    {PrimaryCannotDisassociate, "PRIMARY_CANNOT_DISASSOCIATE", ""},
    {AccountsNotAssociated, "ACCOUNTS_NOT_ASSOCIATED", ""},
    {AccountsAlreadyAssociated, "ACCOUNTS_ALREADY_ASSOCIATED", ""},
    {IllegalPrimaryAccount, "ILLEGAL_PRIMARY_ACCOUNT", ""},
    {IllegalAccounts, "ILLEGAL_ACCOUNTS", ""},
    {MismatchedBillinggroupArn, "MISMATCHED_BILLINGGROUP_ARN", ""},
    {MissingBillinggroup, "MISSING_BILLINGGROUP", ""},
    {MismatchedCustomlineitemArn, "MISMATCHED_CUSTOMLINEITEM_ARN", ""},
    {IllegalBillingPeriod, "ILLEGAL_BILLING_PERIOD", ""},
    {IllegalBillingPeriodRange, "ILLEGAL_BILLING_PERIOD_RANGE", ""},
    {TooManyAccountsInRequest, "TOO_MANY_ACCOUNTS_IN_REQUEST", ""},
    {DuplicateAccount, "DUPLICATE_ACCOUNT", ""},
    {InvalidBillingGroupStatus, "INVALID_BILLING_GROUP_STATUS", ""},
    {MismatchedPricingplanArn, "MISMATCHED_PRICINGPLAN_ARN", ""},
    {MissingPricingplan, "MISSING_PRICINGPLAN", ""},
    {MismatchedPricingruleArn, "MISMATCHED_PRICINGRULE_ARN", ""},
    {DuplicatePricingruleArns, "DUPLICATE_PRICINGRULE_ARNS", ""},
    {MissingCostcategory, "MISSING_COSTCATEGORY", ""},
    {IllegalExpression, "ILLEGAL_EXPRESSION", ""},
    {IllegalScope, "ILLEGAL_SCOPE", ""},
    {IllegalService, "ILLEGAL_SERVICE", ""},
    {PricingrulesNotExist, "PRICINGRULES_NOT_EXIST", ""},
    {PricingrulesAlreadyAssociated, "PRICINGRULES_ALREADY_ASSOCIATED", ""},
    {PricingrulesNotAssociated, "PRICINGRULES_NOT_ASSOCIATED", ""},
    {InvalidTimeRange, "INVALID_TIME_RANGE", ""},
    {InvalidBillingviewArn, "INVALID_BILLINGVIEW_ARN", ""},
    {MismatchedBillingviewArn, "MISMATCHED_BILLINGVIEW_ARN", ""},
    {IllegalCustomlineitem, "ILLEGAL_CUSTOMLINEITEM", ""},
    {MissingCustomlineitem, "MISSING_CUSTOMLINEITEM", ""},
    {IllegalCustomlineitemUpdate, "ILLEGAL_CUSTOMLINEITEM_UPDATE", ""},
    {TooManyCustomlineitemsInRequest, "TOO_MANY_CUSTOMLINEITEMS_IN_REQUEST", ""},
    {IllegalChargeDetails, "ILLEGAL_CHARGE_DETAILS", ""},
    {IllegalUpdateChargeDetails, "ILLEGAL_UPDATE_CHARGE_DETAILS", ""},
    {InvalidArn, "INVALID_ARN", ""},
    {IllegalResourceArns, "ILLEGAL_RESOURCE_ARNS", ""},
    {IllegalCustomlineitemModification, "ILLEGAL_CUSTOMLINEITEM_MODIFICATION", ""},
    {MissingLinkedAccountIds, "MISSING_LINKED_ACCOUNT_IDS", ""},
    {MultipleLinkedAccountIds, "MULTIPLE_LINKED_ACCOUNT_IDS", ""},
    {MissingPricingPlanArn, "MISSING_PRICING_PLAN_ARN", ""},
    {MultiplePricingPlanArn, "MULTIPLE_PRICING_PLAN_ARN", ""},
    {IllegalChildAssociateResource, "ILLEGAL_CHILD_ASSOCIATE_RESOURCE", ""},
    {CustomLineItemAssociationExists, "CUSTOM_LINE_ITEM_ASSOCIATION_EXISTS", ""},
    {InvalidBillingGroup, "INVALID_BILLING_GROUP", ""},
    {InvalidBillingPeriodForOperation, "INVALID_BILLING_PERIOD_FOR_OPERATION", ""},
    {IllegalBillingEntity, "ILLEGAL_BILLING_ENTITY", ""},
    {IllegalModifierPercentage, "ILLEGAL_MODIFIER_PERCENTAGE", ""},
    {IllegalType, "ILLEGAL_TYPE", ""},
    {IllegalBillingGroupType, "ILLEGAL_BILLING_GROUP_TYPE", ""},
    {IllegalBillingGroupPricingPlan, "ILLEGAL_BILLING_GROUP_PRICING_PLAN", ""},
    {IllegalEndedBillinggroup, "ILLEGAL_ENDED_BILLINGGROUP", ""},
    {IllegalTieringInput, "ILLEGAL_TIERING_INPUT", ""},
    {IllegalOperation, "ILLEGAL_OPERATION", ""},
    {IllegalUsageType, "ILLEGAL_USAGE_TYPE", ""},
    {InvalidSkuCombo, "INVALID_SKU_COMBO", ""},
    {InvalidFilter, "INVALID_FILTER", ""},
    {TooManyAutoAssociateBillingGroups, "TOO_MANY_AUTO_ASSOCIATE_BILLING_GROUPS", ""},
    {CannotDeleteAutoAssociateBillingGroup, "CANNOT_DELETE_AUTO_ASSOCIATE_BILLING_GROUP", ""},
    {IllegalAccountId, "ILLEGAL_ACCOUNT_ID", ""},
    {BillingGroupAlreadyExistInCurrentBillingPeriod, "BILLING_GROUP_ALREADY_EXIST_IN_CURRENT_BILLING_PERIOD", ""},
    {IllegalComputationRule, "ILLEGAL_COMPUTATION_RULE", ""},
    {IllegalLineItemFilter, "ILLEGAL_LINE_ITEM_FILTER", ""},
  )
end
