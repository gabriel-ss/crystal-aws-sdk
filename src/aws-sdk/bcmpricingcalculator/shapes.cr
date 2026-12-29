require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BCMPricingCalculator
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is denied because you don't have sufficient permissions to
  # perform this operation. Verify that you have the required permissions
  # and try again.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Represents an action to add a Reserved Instance to a bill scenario.
  class AddReservedInstanceAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Reserved Instance offering to add. For more information,
    # see
    # [DescribeReservedInstancesOfferings](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeReservedInstancesOfferings.html).
    member reserved_instances_offering_id : ::String, "reservedInstancesOfferingId"

    # The number of instances to add for this Reserved Instance offering.
    member instance_count : ::Int32, "instanceCount"

    define_shape_methods
  end

  # Represents an action to add a Savings Plan to a bill scenario.
  class AddSavingsPlanAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Savings Plan offering to add. For more information, see
    # [DescribeSavingsPlansOfferings](https://docs.aws.amazon.com/savingsplans/latest/APIReference/API_DescribeSavingsPlansOfferings.html).
    member savings_plan_offering_id : ::String, "savingsPlanOfferingId"

    # The hourly commitment, in the same currency of the
    # `savingsPlanOfferingId`. This is a value between 0.001 and 1 million.
    # You can't specify more than five digits after the decimal point.
    member commitment : ::Float64, "commitment", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Represents an entry object in the batch operation to create bill
  # scenario commitment modifications.
  class BatchCreateBillScenarioCommitmentModificationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for this entry in the batch operation. This can be
    # any valid string. This key is useful to identify errors associated
    # with any commitment entry as any error is returned with this key.
    member key : ::String, "key", required: true

    # **Required.**
    # The Amazon Web Services account ID to which this commitment will be
    # applied to.
    member usage_account_id : ::String, "usageAccountId", required: true

    # **Required.**
    # The specific commitment action to be taken (e.g., adding a Reserved
    # Instance or Savings Plan).
    member commitment_action : AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction::Type, "commitmentAction", converter: AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction, required: true

    # An optional group identifier for the commitment modification.
    member group : ::String, "group"

    define_shape_methods
  end

  # Represents an error that occurred during a batch create operation for
  # bill scenario commitment modifications.
  class BatchCreateBillScenarioCommitmentModificationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of the entry that caused the error.
    member key : ::String, "key"

    # A descriptive message for the error that occurred.
    member error_message : ::String, "errorMessage"

    # The error code associated with the failed operation.
    member error_code : (AWS::BCMPricingCalculator::BatchCreateBillScenarioCommitmentModificationErrorCode | ::String), "errorCode", converter: AWS::BCMPricingCalculator::Converters::BatchCreateBillScenarioCommitmentModificationErrorCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::BatchCreateBillScenarioCommitmentModificationErrorCode, BatchCreateBillScenarioCommitmentModificationErrorCode,
    {Conflict, "CONFLICT", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
    {InvalidAccount, "INVALID_ACCOUNT", ""},
  )

  # Represents a successfully created item in a batch operation for bill
  # scenario commitment modifications.
  class BatchCreateBillScenarioCommitmentModificationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of the successfully created entry. This can be any valid
    # string. This key is useful to identify errors associated with any
    # commitment entry as any error is returned with this key.
    member key : ::String, "key"

    # The unique identifier assigned to the created commitment modification.
    member id : ::String, "id"

    # The group identifier for the created commitment modification.
    member group : ::String, "group"

    # The Amazon Web Services account ID associated with the created
    # commitment modification.
    member usage_account_id : ::String, "usageAccountId"

    # The specific commitment action that was taken.
    member commitment_action : AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction::Type, "commitmentAction", converter: AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction

    define_shape_methods
  end

  class BatchCreateBillScenarioCommitmentModificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Bill Scenario for which you want to create the modeled
    # commitment.
    member bill_scenario_id : ::String, "billScenarioId", required: true

    # **Required.**
    # List of commitments that you want to model in the Bill Scenario.
    member commitment_modifications : ::Array(AWS::BCMPricingCalculator::BatchCreateBillScenarioCommitmentModificationEntry), "commitmentModifications", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class BatchCreateBillScenarioCommitmentModificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the list of successful commitment line items that were created
    # for the Bill Scenario.
    member items : ::Array(AWS::BCMPricingCalculator::BatchCreateBillScenarioCommitmentModificationItem), "items"

    # Returns the list of errors reason and the commitment item keys that
    # can't be created in the Bill Scenario.
    member errors : ::Array(AWS::BCMPricingCalculator::BatchCreateBillScenarioCommitmentModificationError), "errors"

    define_shape_methods
  end

  # Represents an entry in a batch operation to create bill scenario usage
  # modifications.
  class BatchCreateBillScenarioUsageModificationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services service code for this usage modification. This
    # identifies the specific Amazon Web Services service to the customer as
    # a unique short abbreviation. For example, `AmazonEC2` and `AWSKMS`.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # Describes the usage details of the usage line item.
    member usage_type : ::String, "usageType", required: true

    # **Required.**
    # The specific operation associated with this usage modification.
    # Describes the specific Amazon Web Services operation that this usage
    # line models. For example, `RunInstances` indicates the operation of an
    # Amazon EC2 instance.
    member operation : ::String, "operation", required: true

    # **Required.**
    # A unique identifier for this entry in the batch operation. This can be
    # any valid string. This key is useful to identify errors associated
    # with any usage entry as any error is returned with this key.
    member key : ::String, "key", required: true

    # **Required.**
    # The Amazon Web Services account ID to which this usage will be applied
    # to.
    member usage_account_id : ::String, "usageAccountId", required: true

    # The Availability Zone that this usage line uses.
    member availability_zone : ::String, "availabilityZone"

    # An optional group identifier for the usage modification.
    member group : ::String, "group"

    # The amount of usage you want to create for the service use you are
    # modeling.
    member amounts : ::Array(AWS::BCMPricingCalculator::UsageAmount), "amounts"

    # Historical usage data associated with this modification, if available.
    member historical_usage : AWS::BCMPricingCalculator::HistoricalUsageEntity, "historicalUsage"

    define_shape_methods
  end

  # Represents an error that occurred during a batch create operation for
  # bill scenario usage modifications.
  class BatchCreateBillScenarioUsageModificationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of the entry that caused the error.
    member key : ::String, "key"

    # A descriptive message for the error that occurred.
    member error_message : ::String, "errorMessage"

    # The error code associated with the failed operation.
    member error_code : (AWS::BCMPricingCalculator::BatchCreateBillScenarioUsageModificationErrorCode | ::String), "errorCode", converter: AWS::BCMPricingCalculator::Converters::BatchCreateBillScenarioUsageModificationErrorCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::BatchCreateBillScenarioUsageModificationErrorCode, BatchCreateBillScenarioUsageModificationErrorCode,
    {BadRequest, "BAD_REQUEST", ""},
    {NotFound, "NOT_FOUND", ""},
    {Conflict, "CONFLICT", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  # Represents a successfully created item in a batch operation for bill
  # scenario usage modifications.
  class BatchCreateBillScenarioUsageModificationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services service code for this usage modification.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The type of usage that was modified.
    member usage_type : ::String, "usageType", required: true

    # **Required.**
    # The specific operation associated with this usage modification.
    member operation : ::String, "operation", required: true

    # The location associated with this usage modification.
    member location : ::String, "location"

    # The availability zone associated with this usage modification, if
    # applicable.
    member availability_zone : ::String, "availabilityZone"

    # The unique identifier assigned to the created usage modification.
    member id : ::String, "id"

    # The group identifier for the created usage modification.
    member group : ::String, "group"

    # The Amazon Web Services account ID associated with the created usage
    # modification.
    member usage_account_id : ::String, "usageAccountId"

    # The modified usage quantities.
    member quantities : ::Array(AWS::BCMPricingCalculator::UsageQuantity), "quantities"

    # Historical usage data associated with this modification, if available.
    member historical_usage : AWS::BCMPricingCalculator::HistoricalUsageEntity, "historicalUsage"

    # The key of the successfully created entry.
    member key : ::String, "key"

    define_shape_methods
  end

  class BatchCreateBillScenarioUsageModificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Bill Scenario for which you want to create the modeled
    # usage.
    member bill_scenario_id : ::String, "billScenarioId", required: true

    # **Required.**
    # List of usage that you want to model in the Bill Scenario.
    member usage_modifications : ::Array(AWS::BCMPricingCalculator::BatchCreateBillScenarioUsageModificationEntry), "usageModifications", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class BatchCreateBillScenarioUsageModificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the list of successful usage line items that were created for
    # the Bill Scenario.
    member items : ::Array(AWS::BCMPricingCalculator::BatchCreateBillScenarioUsageModificationItem), "items"

    # Returns the list of errors reason and the usage item keys that can't
    # be created in the Bill Scenario.
    member errors : ::Array(AWS::BCMPricingCalculator::BatchCreateBillScenarioUsageModificationError), "errors"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::BatchCreateWorkloadEstimateUsageCode, BatchCreateWorkloadEstimateUsageCode,
    {BadRequest, "BAD_REQUEST", ""},
    {NotFound, "NOT_FOUND", ""},
    {Conflict, "CONFLICT", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  # Represents an entry in a batch operation to create workload estimate
  # usage.
  class BatchCreateWorkloadEstimateUsageEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services service code for this usage estimate.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The type of usage being estimated.
    member usage_type : ::String, "usageType", required: true

    # **Required.**
    # The specific operation associated with this usage estimate.
    member operation : ::String, "operation", required: true

    # **Required.**
    # A unique identifier for this entry in the batch operation.
    member key : ::String, "key", required: true

    # **Required.**
    # The Amazon Web Services account ID associated with this usage
    # estimate.
    member usage_account_id : ::String, "usageAccountId", required: true

    # **Required.**
    # The estimated usage amount.
    member amount : ::Float64, "amount", converter: AWS::JSON::Float64Converter, required: true

    # An optional group identifier for the usage estimate.
    member group : ::String, "group"

    # Historical usage data associated with this estimate, if available.
    member historical_usage : AWS::BCMPricingCalculator::HistoricalUsageEntity, "historicalUsage"

    define_shape_methods
  end

  # Represents an error that occurred during a batch create operation for
  # workload estimate usage.
  class BatchCreateWorkloadEstimateUsageError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of the entry that caused the error.
    member key : ::String, "key"

    # The error code associated with the failed operation.
    member error_code : (AWS::BCMPricingCalculator::BatchCreateWorkloadEstimateUsageCode | ::String), "errorCode", converter: AWS::BCMPricingCalculator::Converters::BatchCreateWorkloadEstimateUsageCode

    # A descriptive message for the error that occurred.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # Represents a successfully created item in a batch operation for workload
  # estimate usage.
  class BatchCreateWorkloadEstimateUsageItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services service code for this usage estimate.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The type of usage that was estimated.
    member usage_type : ::String, "usageType", required: true

    # **Required.**
    # The specific operation associated with this usage estimate.
    member operation : ::String, "operation", required: true

    # The location associated with this usage estimate.
    member location : ::String, "location"

    # The unique identifier assigned to the created usage estimate.
    member id : ::String, "id"

    # The Amazon Web Services account ID associated with the created usage
    # estimate.
    member usage_account_id : ::String, "usageAccountId"

    # The group identifier for the created usage estimate.
    member group : ::String, "group"

    # The estimated usage quantity.
    member quantity : AWS::BCMPricingCalculator::WorkloadEstimateUsageQuantity, "quantity"

    # The estimated cost associated with this usage.
    member cost : ::Float64, "cost", converter: AWS::JSON::Float64Converter

    # The currency of the estimated cost.
    member currency : (AWS::BCMPricingCalculator::CurrencyCode | ::String), "currency", converter: AWS::BCMPricingCalculator::Converters::CurrencyCode

    # The current status of the created usage estimate.
    member status : (AWS::BCMPricingCalculator::WorkloadEstimateCostStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateCostStatus

    # Historical usage data associated with this estimate, if available.
    member historical_usage : AWS::BCMPricingCalculator::HistoricalUsageEntity, "historicalUsage"

    # The key of the successfully created entry.
    member key : ::String, "key"

    define_shape_methods
  end

  class BatchCreateWorkloadEstimateUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Workload estimate for which you want to create the
    # modeled usage.
    member workload_estimate_id : ::String, "workloadEstimateId", required: true

    # **Required.**
    # List of usage that you want to model in the Workload estimate.
    member usage : ::Array(AWS::BCMPricingCalculator::BatchCreateWorkloadEstimateUsageEntry), "usage", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class BatchCreateWorkloadEstimateUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the list of successful usage line items that were created for
    # the Workload estimate.
    member items : ::Array(AWS::BCMPricingCalculator::BatchCreateWorkloadEstimateUsageItem), "items"

    # Returns the list of errors reason and the usage item keys that can't
    # be created in the Workload estimate.
    member errors : ::Array(AWS::BCMPricingCalculator::BatchCreateWorkloadEstimateUsageError), "errors"

    define_shape_methods
  end

  # Represents an error that occurred when deleting a commitment in a Bill
  # Scenario.
  class BatchDeleteBillScenarioCommitmentModificationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the error.
    member id : ::String, "id"

    # The code associated with the error.
    member error_code : (AWS::BCMPricingCalculator::BatchDeleteBillScenarioCommitmentModificationErrorCode | ::String), "errorCode", converter: AWS::BCMPricingCalculator::Converters::BatchDeleteBillScenarioCommitmentModificationErrorCode

    # The message that describes the error.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::BatchDeleteBillScenarioCommitmentModificationErrorCode, BatchDeleteBillScenarioCommitmentModificationErrorCode,
    {BadRequest, "BAD_REQUEST", ""},
    {Conflict, "CONFLICT", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  class BatchDeleteBillScenarioCommitmentModificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Bill Scenario for which you want to delete the modeled
    # commitment.
    member bill_scenario_id : ::String, "billScenarioId", required: true

    # **Required.**
    # List of commitments that you want to delete from the Bill Scenario.
    member ids : ::Array(::String), "ids", required: true

    define_shape_methods
  end

  class BatchDeleteBillScenarioCommitmentModificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the list of errors reason and the commitment item keys that
    # can't be deleted from the Bill Scenario.
    member errors : ::Array(AWS::BCMPricingCalculator::BatchDeleteBillScenarioCommitmentModificationError), "errors"

    define_shape_methods
  end

  # Represents an error that occurred when deleting usage in a Bill
  # Scenario.
  class BatchDeleteBillScenarioUsageModificationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the error.
    member id : ::String, "id"

    # The message that describes the error.
    member error_message : ::String, "errorMessage"

    # The code associated with the error.
    member error_code : (AWS::BCMPricingCalculator::BatchDeleteBillScenarioUsageModificationErrorCode | ::String), "errorCode", converter: AWS::BCMPricingCalculator::Converters::BatchDeleteBillScenarioUsageModificationErrorCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::BatchDeleteBillScenarioUsageModificationErrorCode, BatchDeleteBillScenarioUsageModificationErrorCode,
    {BadRequest, "BAD_REQUEST", ""},
    {Conflict, "CONFLICT", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  class BatchDeleteBillScenarioUsageModificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Bill Scenario for which you want to delete the modeled
    # usage.
    member bill_scenario_id : ::String, "billScenarioId", required: true

    # **Required.**
    # List of usage that you want to delete from the Bill Scenario.
    member ids : ::Array(::String), "ids", required: true

    define_shape_methods
  end

  class BatchDeleteBillScenarioUsageModificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the list of errors reason and the usage item keys that can't
    # be deleted from the Bill Scenario.
    member errors : ::Array(AWS::BCMPricingCalculator::BatchDeleteBillScenarioUsageModificationError), "errors"

    define_shape_methods
  end

  # Represents an error that occurred when deleting usage in a workload
  # estimate.
  class BatchDeleteWorkloadEstimateUsageError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the error.
    member id : ::String, "id"

    # The message that describes the error.
    member error_message : ::String, "errorMessage"

    # The code associated with the error.
    member error_code : (AWS::BCMPricingCalculator::WorkloadEstimateUpdateUsageErrorCode | ::String), "errorCode", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateUpdateUsageErrorCode

    define_shape_methods
  end

  class BatchDeleteWorkloadEstimateUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Workload estimate for which you want to delete the
    # modeled usage.
    member workload_estimate_id : ::String, "workloadEstimateId", required: true

    # **Required.**
    # List of usage that you want to delete from the Workload estimate.
    member ids : ::Array(::String), "ids", required: true

    define_shape_methods
  end

  class BatchDeleteWorkloadEstimateUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the list of errors reason and the usage item keys that can't
    # be deleted from the Workload estimate.
    member errors : ::Array(AWS::BCMPricingCalculator::BatchDeleteWorkloadEstimateUsageError), "errors"

    define_shape_methods
  end

  # Represents an entry in a batch operation to update bill scenario
  # commitment modifications.
  class BatchUpdateBillScenarioCommitmentModificationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the commitment modification to update.
    member id : ::String, "id", required: true

    # The updated group identifier for the commitment modification.
    member group : ::String, "group"

    define_shape_methods
  end

  # Represents an error that occurred when updating a commitment in a Bill
  # Scenario.
  class BatchUpdateBillScenarioCommitmentModificationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the error.
    member id : ::String, "id"

    # The code associated with the error.
    member error_code : (AWS::BCMPricingCalculator::BatchUpdateBillScenarioCommitmentModificationErrorCode | ::String), "errorCode", converter: AWS::BCMPricingCalculator::Converters::BatchUpdateBillScenarioCommitmentModificationErrorCode

    # The message that describes the error.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::BatchUpdateBillScenarioCommitmentModificationErrorCode, BatchUpdateBillScenarioCommitmentModificationErrorCode,
    {BadRequest, "BAD_REQUEST", ""},
    {NotFound, "NOT_FOUND", ""},
    {Conflict, "CONFLICT", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  class BatchUpdateBillScenarioCommitmentModificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Bill Scenario for which you want to modify the
    # commitment group of a modeled commitment.
    member bill_scenario_id : ::String, "billScenarioId", required: true

    # **Required.**
    # List of commitments that you want to update in a Bill Scenario.
    member commitment_modifications : ::Array(AWS::BCMPricingCalculator::BatchUpdateBillScenarioCommitmentModificationEntry), "commitmentModifications", required: true

    define_shape_methods
  end

  class BatchUpdateBillScenarioCommitmentModificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the list of successful commitment line items that were updated
    # for a Bill Scenario.
    member items : ::Array(AWS::BCMPricingCalculator::BillScenarioCommitmentModificationItem), "items"

    # Returns the list of error reasons and commitment line item IDs that
    # couldn't be updated for the Bill Scenario.
    member errors : ::Array(AWS::BCMPricingCalculator::BatchUpdateBillScenarioCommitmentModificationError), "errors"

    define_shape_methods
  end

  # Represents an entry in a batch operation to update bill scenario usage
  # modifications.
  class BatchUpdateBillScenarioUsageModificationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the usage modification to update.
    member id : ::String, "id", required: true

    # The updated group identifier for the usage modification.
    member group : ::String, "group"

    # The updated usage amounts for the modification.
    member amounts : ::Array(AWS::BCMPricingCalculator::UsageAmount), "amounts"

    define_shape_methods
  end

  # Represents an error that occurred when updating usage in a Bill
  # Scenario.
  class BatchUpdateBillScenarioUsageModificationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the error.
    member id : ::String, "id"

    # The message that describes the error.
    member error_message : ::String, "errorMessage"

    # The code associated with the error.
    member error_code : (AWS::BCMPricingCalculator::BatchUpdateBillScenarioUsageModificationErrorCode | ::String), "errorCode", converter: AWS::BCMPricingCalculator::Converters::BatchUpdateBillScenarioUsageModificationErrorCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::BatchUpdateBillScenarioUsageModificationErrorCode, BatchUpdateBillScenarioUsageModificationErrorCode,
    {BadRequest, "BAD_REQUEST", ""},
    {NotFound, "NOT_FOUND", ""},
    {Conflict, "CONFLICT", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  class BatchUpdateBillScenarioUsageModificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Bill Scenario for which you want to modify the usage
    # lines.
    member bill_scenario_id : ::String, "billScenarioId", required: true

    # **Required.**
    # List of usage lines that you want to update in a Bill Scenario
    # identified by the usage ID.
    member usage_modifications : ::Array(AWS::BCMPricingCalculator::BatchUpdateBillScenarioUsageModificationEntry), "usageModifications", required: true

    define_shape_methods
  end

  class BatchUpdateBillScenarioUsageModificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the list of successful usage line items that were updated for
    # a Bill Scenario.
    member items : ::Array(AWS::BCMPricingCalculator::BillScenarioUsageModificationItem), "items"

    # Returns the list of error reasons and usage line item IDs that
    # couldn't be updated for the Bill Scenario.
    member errors : ::Array(AWS::BCMPricingCalculator::BatchUpdateBillScenarioUsageModificationError), "errors"

    define_shape_methods
  end

  # Represents an entry in a batch operation to update workload estimate
  # usage.
  class BatchUpdateWorkloadEstimateUsageEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the usage estimate to update.
    member id : ::String, "id", required: true

    # The updated group identifier for the usage estimate.
    member group : ::String, "group"

    # The updated estimated usage amount.
    member amount : ::Float64, "amount", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Represents an error that occurred when updating usage in a workload
  # estimate.
  class BatchUpdateWorkloadEstimateUsageError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the error.
    member id : ::String, "id"

    # The message that describes the error.
    member error_message : ::String, "errorMessage"

    # The code associated with the error.
    member error_code : (AWS::BCMPricingCalculator::WorkloadEstimateUpdateUsageErrorCode | ::String), "errorCode", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateUpdateUsageErrorCode

    define_shape_methods
  end

  class BatchUpdateWorkloadEstimateUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Workload estimate for which you want to modify the usage
    # lines.
    member workload_estimate_id : ::String, "workloadEstimateId", required: true

    # **Required.**
    # List of usage line amounts and usage group that you want to update in
    # a Workload estimate identified by the usage ID.
    member usage : ::Array(AWS::BCMPricingCalculator::BatchUpdateWorkloadEstimateUsageEntry), "usage", required: true

    define_shape_methods
  end

  class BatchUpdateWorkloadEstimateUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the list of successful usage line items that were updated for
    # a Workload estimate.
    member items : ::Array(AWS::BCMPricingCalculator::WorkloadEstimateUsageItem), "items"

    # Returns the list of error reasons and usage line item IDs that
    # couldn't be updated for the Workload estimate.
    member errors : ::Array(AWS::BCMPricingCalculator::BatchUpdateWorkloadEstimateUsageError), "errors"

    define_shape_methods
  end

  # Provides a summary of commitment-related information for a bill
  # estimate.
  class BillEstimateCommitmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the commitment.
    member id : ::String, "id"

    # The type of purchase agreement (e.g., Reserved Instance, Savings
    # Plan).
    member purchase_agreement_type : (AWS::BCMPricingCalculator::PurchaseAgreementType | ::String), "purchaseAgreementType", converter: AWS::BCMPricingCalculator::Converters::PurchaseAgreementType

    # The identifier of the specific offering associated with this
    # commitment.
    member offering_id : ::String, "offeringId"

    # The Amazon Web Services account ID associated with this commitment.
    member usage_account_id : ::String, "usageAccountId"

    # The Amazon Web Services region associated with this commitment.
    member region : ::String, "region"

    # The length of the commitment term.
    member term_length : ::String, "termLength"

    # The payment option chosen for this commitment (e.g., All Upfront,
    # Partial Upfront, No Upfront).
    member payment_option : ::String, "paymentOption"

    # The upfront payment amount for this commitment, if applicable.
    member upfront_payment : AWS::BCMPricingCalculator::CostAmount, "upfrontPayment"

    # The monthly payment amount for this commitment, if applicable.
    member monthly_payment : AWS::BCMPricingCalculator::CostAmount, "monthlyPayment"

    define_shape_methods
  end

  # Provides a summary of cost-related information for a bill estimate.
  class BillEstimateCostSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total difference in cost between the estimated and historical
    # costs.
    member total_cost_difference : AWS::BCMPricingCalculator::CostDifference, "totalCostDifference"

    # A breakdown of cost differences by Amazon Web Services service.
    member service_cost_differences : ::Hash(::String, AWS::BCMPricingCalculator::CostDifference), "serviceCostDifferences"

    define_shape_methods
  end

  # Summarizes an input commitment modification for a bill estimate.
  class BillEstimateInputCommitmentModificationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the commitment modification.
    member id : ::String, "id"

    # The group identifier for the commitment modification.
    member group : ::String, "group"

    # The Amazon Web Services account ID associated with this commitment
    # modification.
    member usage_account_id : ::String, "usageAccountId"

    # The specific commitment action taken in this modification.
    member commitment_action : AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction::Type, "commitmentAction", converter: AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction

    define_shape_methods
  end

  # Summarizes an input usage modification for a bill estimate.
  class BillEstimateInputUsageModificationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services service code for this usage modification.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The type of usage being modified.
    member usage_type : ::String, "usageType", required: true

    # **Required.**
    # The specific operation associated with this usage modification.
    member operation : ::String, "operation", required: true

    # The location associated with this usage modification.
    member location : ::String, "location"

    # The availability zone associated with this usage modification, if
    # applicable.
    member availability_zone : ::String, "availabilityZone"

    # The unique identifier of the usage modification.
    member id : ::String, "id"

    # The group identifier for the usage modification.
    member group : ::String, "group"

    # The Amazon Web Services account ID associated with this usage
    # modification.
    member usage_account_id : ::String, "usageAccountId"

    # The modified usage quantities.
    member quantities : ::Array(AWS::BCMPricingCalculator::UsageQuantity), "quantities"

    # Historical usage data associated with this modification, if available.
    member historical_usage : AWS::BCMPricingCalculator::HistoricalUsageEntity, "historicalUsage"

    define_shape_methods
  end

  # Provides a summary of a line item in a bill estimate.
  class BillEstimateLineItemSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services service code associated with this line item.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The type of usage for this line item.
    member usage_type : ::String, "usageType", required: true

    # **Required.**
    # The specific operation associated with this line item.
    member operation : ::String, "operation", required: true

    # The location associated with this line item.
    member location : ::String, "location"

    # The availability zone associated with this line item, if applicable.
    member availability_zone : ::String, "availabilityZone"

    # The unique identifier of this line item.
    member id : ::String, "id"

    # The line item identifier from the original bill.
    member line_item_id : ::String, "lineItemId"

    # The type of this line item (e.g., Usage, Tax, Credit).
    member line_item_type : ::String, "lineItemType"

    # The Amazon Web Services account ID of the payer for this line item.
    member payer_account_id : ::String, "payerAccountId"

    # The Amazon Web Services account ID associated with the usage for this
    # line item.
    member usage_account_id : ::String, "usageAccountId"

    # The estimated usage quantity for this line item.
    member estimated_usage_quantity : AWS::BCMPricingCalculator::UsageQuantityResult, "estimatedUsageQuantity"

    # The estimated cost for this line item.
    member estimated_cost : AWS::BCMPricingCalculator::CostAmount, "estimatedCost"

    # The historical usage quantity for this line item.
    member historical_usage_quantity : AWS::BCMPricingCalculator::UsageQuantityResult, "historicalUsageQuantity"

    # The historical cost for this line item.
    member historical_cost : AWS::BCMPricingCalculator::CostAmount, "historicalCost"

    # The Amazon Resource Names (ARNs) of any Savings Plans applied to this
    # line item.
    member savings_plan_arns : ::Array(::String), "savingsPlanArns"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::BillEstimateStatus, BillEstimateStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
  )

  # Provides a summary of a bill estimate.
  class BillEstimateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill estimate.
    member id : ::String, "id", required: true

    # The name of the bill estimate.
    member name : ::String, "name"

    # The current status of the bill estimate.
    member status : (AWS::BCMPricingCalculator::BillEstimateStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::BillEstimateStatus

    # The time period covered by the bill estimate.
    member bill_interval : AWS::BCMPricingCalculator::BillInterval, "billInterval"

    # The timestamp when the bill estimate was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the bill estimate will expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents a time interval for a bill or estimate.
  class BillInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start date and time of the interval.
    member start : ::Time, "start", converter: AWS::JSON::EpochSecondsConverter

    # The end date and time of the interval.
    member end_ : ::Time, "end", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents an action to modify commitments in a bill scenario.
  module BillScenarioCommitmentModificationAction
    module Readers
      define_variant_readers(
        {as_add_reserved_instance_action, Variants::AddReservedInstanceAction, AWS::BCMPricingCalculator::AddReservedInstanceAction},
        {as_add_savings_plan_action, Variants::AddSavingsPlanAction, AWS::BCMPricingCalculator::AddSavingsPlanAction},
        {as_negate_reserved_instance_action, Variants::NegateReservedInstanceAction, AWS::BCMPricingCalculator::NegateReservedInstanceAction},
        {as_negate_savings_plan_action, Variants::NegateSavingsPlanAction, AWS::BCMPricingCalculator::NegateSavingsPlanAction},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Action to add a Reserved Instance to the scenario.
      class AddReservedInstanceAction
        getter value : AWS::BCMPricingCalculator::AddReservedInstanceAction

        def initialize(@value : AWS::BCMPricingCalculator::AddReservedInstanceAction)
        end

        include Readers
        override_variant_reader(as_add_reserved_instance_action, AWS::BCMPricingCalculator::AddReservedInstanceAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BCMPricingCalculator::AddReservedInstanceAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Action to add a Savings Plan to the scenario.
      class AddSavingsPlanAction
        getter value : AWS::BCMPricingCalculator::AddSavingsPlanAction

        def initialize(@value : AWS::BCMPricingCalculator::AddSavingsPlanAction)
        end

        include Readers
        override_variant_reader(as_add_savings_plan_action, AWS::BCMPricingCalculator::AddSavingsPlanAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BCMPricingCalculator::AddSavingsPlanAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Action to remove a Reserved Instance from the scenario.
      class NegateReservedInstanceAction
        getter value : AWS::BCMPricingCalculator::NegateReservedInstanceAction

        def initialize(@value : AWS::BCMPricingCalculator::NegateReservedInstanceAction)
        end

        include Readers
        override_variant_reader(as_negate_reserved_instance_action, AWS::BCMPricingCalculator::NegateReservedInstanceAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BCMPricingCalculator::NegateReservedInstanceAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Action to remove a Savings Plan from the scenario.
      class NegateSavingsPlanAction
        getter value : AWS::BCMPricingCalculator::NegateSavingsPlanAction

        def initialize(@value : AWS::BCMPricingCalculator::NegateSavingsPlanAction)
        end

        include Readers
        override_variant_reader(as_negate_savings_plan_action, AWS::BCMPricingCalculator::NegateSavingsPlanAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BCMPricingCalculator::NegateSavingsPlanAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AddReservedInstanceAction | Variants::AddSavingsPlanAction | Variants::NegateReservedInstanceAction | Variants::NegateSavingsPlanAction | Unknown

    define_variant_factories(
      {add_reserved_instance_action, AddReservedInstanceAction, AWS::BCMPricingCalculator::AddReservedInstanceAction},
      {add_savings_plan_action, AddSavingsPlanAction, AWS::BCMPricingCalculator::AddSavingsPlanAction},
      {negate_reserved_instance_action, NegateReservedInstanceAction, AWS::BCMPricingCalculator::NegateReservedInstanceAction},
      {negate_savings_plan_action, NegateSavingsPlanAction, AWS::BCMPricingCalculator::NegateSavingsPlanAction},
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
                 when "addReservedInstanceAction"    then Variants::AddReservedInstanceAction.new(pull)
                 when "addSavingsPlanAction"         then Variants::AddSavingsPlanAction.new(pull)
                 when "negateReservedInstanceAction" then Variants::NegateReservedInstanceAction.new(pull)
                 when "negateSavingsPlanAction"      then Variants::NegateSavingsPlanAction.new(pull)
                 else                                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BillScenarioCommitmentModificationAction",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BillScenarioCommitmentModificationAction",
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
              in Variants::AddReservedInstanceAction    then "addReservedInstanceAction"
              in Variants::AddSavingsPlanAction         then "addSavingsPlanAction"
              in Variants::NegateReservedInstanceAction then "negateReservedInstanceAction"
              in Variants::NegateSavingsPlanAction      then "negateSavingsPlanAction"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BCMPricingCalculator::BillScenarioCommitmentModificationAction::Unknown"))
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
        pull.read_array { arr << ::AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a commitment modification item in a bill scenario.
  class BillScenarioCommitmentModificationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the commitment modification.
    member id : ::String, "id"

    # The Amazon Web Services account ID associated with this commitment
    # modification.
    member usage_account_id : ::String, "usageAccountId"

    # The group identifier for the commitment modification.
    member group : ::String, "group"

    # The specific commitment action taken in this modification.
    member commitment_action : AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction::Type, "commitmentAction", converter: AWS::BCMPricingCalculator::BillScenarioCommitmentModificationAction

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::BillScenarioStatus, BillScenarioStatus,
    {Ready, "READY", ""},
    {Locked, "LOCKED", ""},
    {Failed, "FAILED", ""},
    {Stale, "STALE", ""},
  )

  # Provides a summary of a bill scenario.
  class BillScenarioSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill scenario.
    member id : ::String, "id", required: true

    # The name of the bill scenario.
    member name : ::String, "name"

    # The time period covered by the bill scenario.
    member bill_interval : AWS::BCMPricingCalculator::BillInterval, "billInterval"

    # The current status of the bill scenario.
    member status : (AWS::BCMPricingCalculator::BillScenarioStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::BillScenarioStatus

    # The timestamp when the bill scenario was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the bill scenario will expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # An error message if the bill scenario creation or processing failed.
    member failure_message : ::String, "failureMessage"

    # The setting for the reserved instance and savings plan group sharing
    # used in this estimate.
    member group_sharing_preference : (AWS::BCMPricingCalculator::GroupSharingPreferenceEnum | ::String), "groupSharingPreference", converter: AWS::BCMPricingCalculator::Converters::GroupSharingPreferenceEnum

    # The arn of the cost category used in the reserved and prioritized
    # group sharing.
    member cost_category_group_sharing_preference_arn : ::String, "costCategoryGroupSharingPreferenceArn"

    define_shape_methods
  end

  # Represents a usage modification item in a bill scenario.
  class BillScenarioUsageModificationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services service code for this usage modification.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The type of usage being modified.
    member usage_type : ::String, "usageType", required: true

    # **Required.**
    # The specific operation associated with this usage modification.
    member operation : ::String, "operation", required: true

    # The location associated with this usage modification.
    member location : ::String, "location"

    # The availability zone associated with this usage modification, if
    # applicable.
    member availability_zone : ::String, "availabilityZone"

    # The unique identifier of the usage modification.
    member id : ::String, "id"

    # The group identifier for the usage modification.
    member group : ::String, "group"

    # The Amazon Web Services account ID associated with this usage
    # modification.
    member usage_account_id : ::String, "usageAccountId"

    # The modified usage quantities.
    member quantities : ::Array(AWS::BCMPricingCalculator::UsageQuantity), "quantities"

    # Historical usage data associated with this modification, if available.
    member historical_usage : AWS::BCMPricingCalculator::HistoricalUsageEntity, "historicalUsage"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that is in a conflicting state.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that is in a conflicting state.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request couldn't be processed because the resource is in a
  # conflicting state. Verify the resource's current state and retry the
  # request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Represents a monetary amount with associated currency.
  class CostAmount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The numeric value of the cost.
    member amount : ::Float64, "amount", converter: AWS::JSON::Float64Converter

    # The currency code for the cost amount.
    member currency : (AWS::BCMPricingCalculator::CurrencyCode | ::String), "currency", converter: AWS::BCMPricingCalculator::Converters::CurrencyCode

    define_shape_methods
  end

  # Represents the difference between historical and estimated costs.
  class CostDifference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The historical cost amount.
    member historical_cost : AWS::BCMPricingCalculator::CostAmount, "historicalCost"

    # The estimated cost amount.
    member estimated_cost : AWS::BCMPricingCalculator::CostAmount, "estimatedCost"

    define_shape_methods
  end

  class CreateBillEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Bill Scenario for which you want to create a Bill
    # estimate.
    member bill_scenario_id : ::String, "billScenarioId", required: true

    # **Required.**
    # The name of the Bill estimate that will be created. Names must be
    # unique for an account.
    member name : ::String, "name", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # An optional list of tags to associate with the specified BillEstimate.
    # You can use resource tags to control access to your BillEstimate using
    # IAM policies. Each tag consists of a key and a value, and each key
    # must be unique for the resource. The following restrictions apply to
    # resource tags:
    #
    # - Although the maximum number of array members is 200, you can assign
    #   a maximum of 50 user-tags to one resource. The remaining are
    #   reserved for Amazon Web Services.
    # - The maximum length of a key is 128 characters.
    # - The maximum length of a value is 256 characters.
    # - Keys and values can only contain alphanumeric characters, spaces,
    #   and any of the following: `_.:/=+@-`.
    # - Keys and values are case sensitive.
    # - Keys and values are trimmed for any leading or trailing whitespaces.
    # - Don't use `aws:` as a prefix for your keys. This prefix is reserved
    #   for Amazon Web Services.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateBillEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of your newly created Bill estimate.
    member id : ::String, "id", required: true

    # The name of your newly created Bill estimate.
    member name : ::String, "name"

    # The status of your newly created Bill estimate. Bill estimate creation
    # can take anywhere between 8 to 12 hours. The status will allow you to
    # identify when the Bill estimate is complete or has failed.
    member status : (AWS::BCMPricingCalculator::BillEstimateStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::BillEstimateStatus

    # This attribute provides the reason if a Bill estimate result
    # generation fails.
    member failure_message : ::String, "failureMessage"

    # The bill month start and end timestamp that was used to create the
    # Bill estimate. This is set to the last complete anniversary bill month
    # start and end timestamp.
    member bill_interval : AWS::BCMPricingCalculator::BillInterval, "billInterval"

    # Returns summary-level cost information once a Bill estimate is
    # successfully generated. This summary includes: 1) the total cost
    # difference, showing the pre-tax cost change for the consolidated
    # billing family between the completed anniversary bill and the
    # estimated bill, and 2) total cost differences per service, detailing
    # the pre-tax cost of each service, comparing the completed anniversary
    # bill to the estimated bill on a per-service basis.
    member cost_summary : AWS::BCMPricingCalculator::BillEstimateCostSummary, "costSummary"

    # The timestamp of when the Bill estimate create process was started
    # (not when it successfully completed or failed).
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the Bill estimate will expire. A Bill estimate
    # becomes inaccessible after expiration.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The setting for the reserved instance and savings plans group sharing
    # used in this estimate.
    member group_sharing_preference : (AWS::BCMPricingCalculator::GroupSharingPreferenceEnum | ::String), "groupSharingPreference", converter: AWS::BCMPricingCalculator::Converters::GroupSharingPreferenceEnum

    # The arn of the cost category used in the reserved and prioritized
    # group sharing.
    member cost_category_group_sharing_preference_arn : ::String, "costCategoryGroupSharingPreferenceArn"

    # Timestamp of the effective date of the cost category used in the group
    # sharing settings.
    member cost_category_group_sharing_preference_effective_date : ::Time, "costCategoryGroupSharingPreferenceEffectiveDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateBillScenarioRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A descriptive name for the bill scenario.
    member name : ::String, "name", required: true

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    # The tags to apply to the bill scenario.
    member tags : ::Hash(::String, ::String), "tags"

    # The setting for the reserved instance and savings plans group sharing
    # used in this estimate.
    member group_sharing_preference : (AWS::BCMPricingCalculator::GroupSharingPreferenceEnum | ::String), "groupSharingPreference", converter: AWS::BCMPricingCalculator::Converters::GroupSharingPreferenceEnum

    # The arn of the cost category used in the reserved and prioritized
    # group sharing.
    member cost_category_group_sharing_preference_arn : ::String, "costCategoryGroupSharingPreferenceArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateBillScenarioResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the created bill scenario.
    member id : ::String, "id", required: true

    # The name of the created bill scenario.
    member name : ::String, "name"

    # The time period covered by the bill scenario.
    member bill_interval : AWS::BCMPricingCalculator::BillInterval, "billInterval"

    # The current status of the bill scenario.
    member status : (AWS::BCMPricingCalculator::BillScenarioStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::BillScenarioStatus

    # The timestamp when the bill scenario was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the bill scenario will expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # An error message if the bill scenario creation failed.
    member failure_message : ::String, "failureMessage"

    # The setting for the reserved instance and savings plans group sharing
    # used in this estimate.
    member group_sharing_preference : (AWS::BCMPricingCalculator::GroupSharingPreferenceEnum | ::String), "groupSharingPreference", converter: AWS::BCMPricingCalculator::Converters::GroupSharingPreferenceEnum

    # The arn of the cost category used in the reserved and prioritized
    # group sharing.
    member cost_category_group_sharing_preference_arn : ::String, "costCategoryGroupSharingPreferenceArn"

    define_shape_methods
  end

  class CreateWorkloadEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A descriptive name for the workload estimate.
    member name : ::String, "name", required: true

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    # The type of pricing rates for the estimate. You can only use a rate
    # type that your Pricing Calculator rate preferences allow. If you use
    # billing transfer as a bill source account, you can only use
    # BEFORE_DISCOUNTS.
    member rate_type : (AWS::BCMPricingCalculator::WorkloadEstimateRateType | ::String), "rateType", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateRateType

    # The tags to apply to the workload estimate.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Mixin for common fields returned by CRUD APIs
  class CreateWorkloadEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the created workload estimate.
    member id : ::String, "id", required: true

    # The name of the created workload estimate.
    member name : ::String, "name"

    # The timestamp when the workload estimate was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the workload estimate will expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The type of pricing rates used for the estimate.
    member rate_type : (AWS::BCMPricingCalculator::WorkloadEstimateRateType | ::String), "rateType", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateRateType

    # The timestamp of the pricing rates used for the estimate.
    member rate_timestamp : ::Time, "rateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the workload estimate.
    member status : (AWS::BCMPricingCalculator::WorkloadEstimateStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateStatus

    # The total estimated cost for the workload.
    member total_cost : ::Float64, "totalCost", converter: AWS::JSON::Float64Converter

    # The currency of the estimated cost.
    member cost_currency : (AWS::BCMPricingCalculator::CurrencyCode | ::String), "costCurrency", converter: AWS::BCMPricingCalculator::Converters::CurrencyCode

    # An error message if the workload estimate creation failed.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::CurrencyCode, CurrencyCode,
    {Usd, "USD", ""},
  )

  struct DataUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested data is currently unavailable.
  class DataUnavailableException < ServiceError
    json_error DataUnavailableExceptionPayload, message: message, message_key: "message"
  end

  class DeleteBillEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill estimate to delete.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class DeleteBillEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteBillScenarioRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill scenario to delete.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class DeleteBillScenarioResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWorkloadEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the workload estimate to delete.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class DeleteWorkloadEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a complex filtering expression for cost and usage data.
  class Expression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of expressions to be combined with AND logic.
    member and : ::Array(AWS::BCMPricingCalculator::Expression), "and"

    # A list of expressions to be combined with OR logic.
    member or : ::Array(AWS::BCMPricingCalculator::Expression), "or"

    # An expression to be negated.
    member not : AWS::BCMPricingCalculator::Expression, "not"

    # Filters based on cost categories.
    member cost_categories : AWS::BCMPricingCalculator::ExpressionFilter, "costCategories"

    # Filters based on dimensions (e.g., service, operation).
    member dimensions : AWS::BCMPricingCalculator::ExpressionFilter, "dimensions"

    # Filters based on resource tags.
    member tags : AWS::BCMPricingCalculator::ExpressionFilter, "tags"

    define_shape_methods
  end

  # Represents a filter used within an expression.
  class ExpressionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key or attribute to filter on.
    member key : ::String, "key"

    # The match options for the filter (e.g., equals, contains).
    member match_options : ::Array(::String), "matchOptions"

    # The values to match against.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # Represents a time-based filter.
  class FilterTimestamp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Include results after this timestamp.
    member after_timestamp : ::Time, "afterTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Include results before this timestamp.
    member before_timestamp : ::Time, "beforeTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetBillEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill estimate to retrieve.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetBillEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the retrieved bill estimate.
    member id : ::String, "id", required: true

    # The name of the retrieved bill estimate.
    member name : ::String, "name"

    # The current status of the bill estimate.
    member status : (AWS::BCMPricingCalculator::BillEstimateStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::BillEstimateStatus

    # An error message if the bill estimate retrieval failed.
    member failure_message : ::String, "failureMessage"

    # The time period covered by the bill estimate.
    member bill_interval : AWS::BCMPricingCalculator::BillInterval, "billInterval"

    # A summary of the estimated costs.
    member cost_summary : AWS::BCMPricingCalculator::BillEstimateCostSummary, "costSummary"

    # The timestamp when the bill estimate was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the bill estimate will expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The setting for the reserved instance and savings plans group sharing
    # used in this estimate.
    member group_sharing_preference : (AWS::BCMPricingCalculator::GroupSharingPreferenceEnum | ::String), "groupSharingPreference", converter: AWS::BCMPricingCalculator::Converters::GroupSharingPreferenceEnum

    # The arn of the cost category used in the reserved and prioritized
    # group sharing.
    member cost_category_group_sharing_preference_arn : ::String, "costCategoryGroupSharingPreferenceArn"

    # Timestamp of the effective date of the cost category used in the group
    # sharing settings.
    member cost_category_group_sharing_preference_effective_date : ::Time, "costCategoryGroupSharingPreferenceEffectiveDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetBillScenarioRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill scenario to retrieve.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetBillScenarioResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the retrieved bill scenario.
    member id : ::String, "id", required: true

    # The name of the retrieved bill scenario.
    member name : ::String, "name"

    # The time period covered by the bill scenario.
    member bill_interval : AWS::BCMPricingCalculator::BillInterval, "billInterval"

    # The current status of the bill scenario.
    member status : (AWS::BCMPricingCalculator::BillScenarioStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::BillScenarioStatus

    # The timestamp when the bill scenario was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the bill scenario will expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # An error message if the bill scenario retrieval failed.
    member failure_message : ::String, "failureMessage"

    # The setting for the reserved instance and savings plans group sharing
    # used in this estimate.
    member group_sharing_preference : (AWS::BCMPricingCalculator::GroupSharingPreferenceEnum | ::String), "groupSharingPreference", converter: AWS::BCMPricingCalculator::Converters::GroupSharingPreferenceEnum

    # The arn of the cost category used in the reserved and prioritized
    # group sharing.
    member cost_category_group_sharing_preference_arn : ::String, "costCategoryGroupSharingPreferenceArn"

    define_shape_methods
  end

  class GetPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The preferred rate types for the management account.
    member management_account_rate_type_selections : ::Array((AWS::BCMPricingCalculator::RateType | ::String)), "managementAccountRateTypeSelections", converter: ::JSON::ArrayConverter(AWS::BCMPricingCalculator::Converters::RateType)

    # The preferred rate types for member accounts.
    member member_account_rate_type_selections : ::Array((AWS::BCMPricingCalculator::RateType | ::String)), "memberAccountRateTypeSelections", converter: ::JSON::ArrayConverter(AWS::BCMPricingCalculator::Converters::RateType)

    # The preferred rate types for a standalone account.
    member standalone_account_rate_type_selections : ::Array((AWS::BCMPricingCalculator::RateType | ::String)), "standaloneAccountRateTypeSelections", converter: ::JSON::ArrayConverter(AWS::BCMPricingCalculator::Converters::RateType)

    define_shape_methods
  end

  # Represents a usage line that couldn't be priced.
  class GetUsageLinesEstimatedCostError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the usage line in the request that couldn't be priced.
    member key : ::String, "key", required: true

    # **Required.**
    # The Amazon Web Services service code of the usage line that couldn't
    # be priced.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The usage type of the usage line that couldn't be priced.
    member usage_type : ::String, "usageType", required: true

    # **Required.**
    # The operation of the usage line that couldn't be priced.
    member operation : ::String, "operation", required: true

    # **Required.**
    # The code associated with the error.
    member error_code : (AWS::BCMPricingCalculator::GetUsageLinesEstimatedCostErrorCode | ::String), "errorCode", converter: AWS::BCMPricingCalculator::Converters::GetUsageLinesEstimatedCostErrorCode, required: true

    # **Required.**
    # The message that describes the error.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::GetUsageLinesEstimatedCostErrorCode, GetUsageLinesEstimatedCostErrorCode,
    {BadRequest, "BAD_REQUEST", ""},
    {NotFound, "NOT_FOUND", ""},
    {Conflict, "CONFLICT", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  # Represents the estimated cost of the usage amount for a usage line.
  class GetUsageLinesEstimatedCostEstimatedCost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The usage amount that was priced.
    member usage_amount : ::Float64, "usageAmount", converter: AWS::JSON::Float64Converter

    # The unit of the usage amount, for example `Hrs` or `GB-Mo`.
    member usage_unit : ::String, "usageUnit"

    # The estimated cost for the given usage amount.
    member cost : ::Float64, "cost", converter: AWS::JSON::Float64Converter

    # The currency of the estimated cost.
    member currency : (AWS::BCMPricingCalculator::CurrencyCode | ::String), "currency", converter: AWS::BCMPricingCalculator::Converters::CurrencyCode

    define_shape_methods
  end

  # Represents a usage line that you want to estimate.
  class GetUsageLinesEstimatedCostInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services service code of the usage line, for example
    # `AmazonEC2`.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The usage type of the usage line, for example `BoxUsage:t3.micro`.
    member usage_type : ::String, "usageType", required: true

    # **Required.**
    # The operation of the usage line, for example `RunInstances`.
    member operation : ::String, "operation", required: true

    # **Required.**
    # A unique identifier for the usage line in the request. Use the key to
    # match the usage line with its result in `lineItems` or `errors` in the
    # response.
    member key : ::String, "key", required: true

    # **Required.**
    # The usage amount to price for the usage line in the usage type's
    # pricing unit. This value must be 0 or greater.
    member amount : ::Float64, "amount", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Represents the estimated cost of a usage line that was priced.
  class GetUsageLinesEstimatedCostLineItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the usage line in the request.
    member key : ::String, "key", required: true

    # The Amazon Web Services service code of the usage line.
    member service_code : ::String, "serviceCode"

    # The usage type of the usage line.
    member usage_type : ::String, "usageType"

    # The operation of the usage line.
    member operation : ::String, "operation"

    # The estimated cost of the usage amount in the request.
    member estimated_cost : AWS::BCMPricingCalculator::GetUsageLinesEstimatedCostEstimatedCost, "estimatedCost"

    define_shape_methods
  end

  class GetUsageLinesEstimatedCostRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The usage lines that you want to estimate. You can include up to 500
    # usage lines in a request.
    member usage : ::Array(AWS::BCMPricingCalculator::GetUsageLinesEstimatedCostInput), "usage", required: true

    # **Required.**
    # The type of pricing rates to use to estimate the cost of the usage
    # lines. You can only use a rate type that your Pricing Calculator rate
    # preferences allow. If you use billing transfer as a bill source
    # account, you can only use BEFORE_DISCOUNTS
    member rate_type : (AWS::BCMPricingCalculator::RateType | ::String), "rateType", converter: AWS::BCMPricingCalculator::Converters::RateType, required: true

    define_shape_methods
  end

  class GetUsageLinesEstimatedCostResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of pricing rates used to estimate the cost of the usage
    # lines.
    member rate_type : (AWS::BCMPricingCalculator::RateType | ::String), "rateType", converter: AWS::BCMPricingCalculator::Converters::RateType

    # The sum of the estimated costs of all usage lines that were priced.
    # Usage lines returned in `errors` aren't included.
    member total_cost : ::Float64, "totalCost", converter: AWS::JSON::Float64Converter

    # The currency of the costs in the response.
    member currency : (AWS::BCMPricingCalculator::CurrencyCode | ::String), "currency", converter: AWS::BCMPricingCalculator::Converters::CurrencyCode

    # The estimated cost of each usage line that was priced.
    member line_items : ::Array(AWS::BCMPricingCalculator::GetUsageLinesEstimatedCostLineItem), "lineItems"

    # The usage lines that couldn't be priced, and the reason that each one
    # couldn't be priced.
    member errors : ::Array(AWS::BCMPricingCalculator::GetUsageLinesEstimatedCostError), "errors"

    define_shape_methods
  end

  class GetWorkloadEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the workload estimate to retrieve.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  # Mixin for common fields returned by CRUD APIs
  class GetWorkloadEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the retrieved workload estimate.
    member id : ::String, "id", required: true

    # The name of the retrieved workload estimate.
    member name : ::String, "name"

    # The timestamp when the workload estimate was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the workload estimate will expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The type of pricing rates used for the estimate.
    member rate_type : (AWS::BCMPricingCalculator::WorkloadEstimateRateType | ::String), "rateType", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateRateType

    # The timestamp of the pricing rates used for the estimate.
    member rate_timestamp : ::Time, "rateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the workload estimate.
    member status : (AWS::BCMPricingCalculator::WorkloadEstimateStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateStatus

    # The total estimated cost for the workload.
    member total_cost : ::Float64, "totalCost", converter: AWS::JSON::Float64Converter

    # The currency of the estimated cost.
    member cost_currency : (AWS::BCMPricingCalculator::CurrencyCode | ::String), "costCurrency", converter: AWS::BCMPricingCalculator::Converters::CurrencyCode

    # An error message if the workload estimate retrieval failed.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::GroupSharingPreferenceEnum, GroupSharingPreferenceEnum,
    {Open, "OPEN", ""},
    {Prioritized, "PRIORITIZED", ""},
    {Restricted, "RESTRICTED", ""},
  )

  # Represents historical usage data for a specific entity.
  class HistoricalUsageEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services service code associated with the usage.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The type of usage.
    member usage_type : ::String, "usageType", required: true

    # **Required.**
    # The specific operation associated with the usage.
    member operation : ::String, "operation", required: true

    # **Required.**
    # The Amazon Web Services account ID associated with the usage.
    member usage_account_id : ::String, "usageAccountId", required: true

    # **Required.**
    # The time interval for the historical usage data.
    member bill_interval : AWS::BCMPricingCalculator::BillInterval, "billInterval", required: true

    # **Required.**
    # An optional filter expression to apply to the historical usage data.
    member filter_expression : AWS::BCMPricingCalculator::Expression, "filterExpression", required: true

    # The location associated with the usage.
    member location : ::String, "location"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # An internal error has occurred. Retry your request, but if the problem
    # persists, contact Amazon Web Services support.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # An internal error has occurred. Retry your request, but if the problem
  # persists, contact Amazon Web Services support.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListBillEstimateCommitmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill estimate to list commitments for.
    member bill_estimate_id : ::String, "billEstimateId", required: true

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListBillEstimateCommitmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of commitments associated with the bill estimate.
    member items : ::Array(AWS::BCMPricingCalculator::BillEstimateCommitmentSummary), "items"

    # A token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBillEstimateInputCommitmentModificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill estimate to list input commitment
    # modifications for.
    member bill_estimate_id : ::String, "billEstimateId", required: true

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListBillEstimateInputCommitmentModificationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of input commitment modifications associated with the bill
    # estimate.
    member items : ::Array(AWS::BCMPricingCalculator::BillEstimateInputCommitmentModificationSummary), "items"

    # A token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBillEstimateInputUsageModificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill estimate to list input usage
    # modifications for.
    member bill_estimate_id : ::String, "billEstimateId", required: true

    # Filters to apply to the list of input usage modifications.
    member filters : ::Array(AWS::BCMPricingCalculator::ListUsageFilter), "filters"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListBillEstimateInputUsageModificationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of input usage modifications associated with the bill
    # estimate.
    member items : ::Array(AWS::BCMPricingCalculator::BillEstimateInputUsageModificationSummary), "items"

    # A token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents a filter for listing bill estimate line items.
  class ListBillEstimateLineItemsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter attribute.
    member name : (AWS::BCMPricingCalculator::ListBillEstimateLineItemsFilterName | ::String), "name", converter: AWS::BCMPricingCalculator::Converters::ListBillEstimateLineItemsFilterName, required: true

    # **Required.**
    # The values to filter by.
    member values : ::Array(::String), "values", required: true

    # The match option for the filter (e.g., equals, contains).
    member match_option : (AWS::BCMPricingCalculator::MatchOption | ::String), "matchOption", converter: AWS::BCMPricingCalculator::Converters::MatchOption

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::ListBillEstimateLineItemsFilterName, ListBillEstimateLineItemsFilterName,
    {UsageAccountId, "USAGE_ACCOUNT_ID", ""},
    {ServiceCode, "SERVICE_CODE", ""},
    {UsageType, "USAGE_TYPE", ""},
    {Operation, "OPERATION", ""},
    {Location, "LOCATION", ""},
    {LineItemType, "LINE_ITEM_TYPE", ""},
  )

  class ListBillEstimateLineItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill estimate to list line items for.
    member bill_estimate_id : ::String, "billEstimateId", required: true

    # Filters to apply to the list of line items.
    member filters : ::Array(AWS::BCMPricingCalculator::ListBillEstimateLineItemsFilter), "filters"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListBillEstimateLineItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of line items associated with the bill estimate.
    member items : ::Array(AWS::BCMPricingCalculator::BillEstimateLineItemSummary), "items"

    # A token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents a filter for listing bill estimates.
  class ListBillEstimatesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter attribute.
    member name : (AWS::BCMPricingCalculator::ListBillEstimatesFilterName | ::String), "name", converter: AWS::BCMPricingCalculator::Converters::ListBillEstimatesFilterName, required: true

    # **Required.**
    # The values to filter by.
    member values : ::Array(::String), "values", required: true

    # The match option for the filter (e.g., equals, contains).
    member match_option : (AWS::BCMPricingCalculator::MatchOption | ::String), "matchOption", converter: AWS::BCMPricingCalculator::Converters::MatchOption

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::ListBillEstimatesFilterName, ListBillEstimatesFilterName,
    {Status, "STATUS", ""},
    {Name, "NAME", ""},
  )

  class ListBillEstimatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters to apply to the list of bill estimates.
    member filters : ::Array(AWS::BCMPricingCalculator::ListBillEstimatesFilter), "filters"

    # Filter bill estimates based on the creation date.
    member created_at_filter : AWS::BCMPricingCalculator::FilterTimestamp, "createdAtFilter"

    # Filter bill estimates based on the expiration date.
    member expires_at_filter : AWS::BCMPricingCalculator::FilterTimestamp, "expiresAtFilter"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListBillEstimatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of bill estimates for the account.
    member items : ::Array(AWS::BCMPricingCalculator::BillEstimateSummary), "items"

    # A token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBillScenarioCommitmentModificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill scenario to list commitment
    # modifications for.
    member bill_scenario_id : ::String, "billScenarioId", required: true

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListBillScenarioCommitmentModificationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of commitment modifications associated with the bill
    # scenario.
    member items : ::Array(AWS::BCMPricingCalculator::BillScenarioCommitmentModificationItem), "items"

    # A token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBillScenarioUsageModificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill scenario to list usage modifications
    # for.
    member bill_scenario_id : ::String, "billScenarioId", required: true

    # Filters to apply to the list of usage modifications.
    member filters : ::Array(AWS::BCMPricingCalculator::ListUsageFilter), "filters"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListBillScenarioUsageModificationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of usage modifications associated with the bill scenario.
    member items : ::Array(AWS::BCMPricingCalculator::BillScenarioUsageModificationItem), "items"

    # A token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents a filter for listing bill scenarios.
  class ListBillScenariosFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter attribute.
    member name : (AWS::BCMPricingCalculator::ListBillScenariosFilterName | ::String), "name", converter: AWS::BCMPricingCalculator::Converters::ListBillScenariosFilterName, required: true

    # **Required.**
    # The values to filter by.
    member values : ::Array(::String), "values", required: true

    # The match option for the filter (e.g., equals, contains).
    member match_option : (AWS::BCMPricingCalculator::MatchOption | ::String), "matchOption", converter: AWS::BCMPricingCalculator::Converters::MatchOption

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::ListBillScenariosFilterName, ListBillScenariosFilterName,
    {Status, "STATUS", ""},
    {Name, "NAME", ""},
    {GroupSharingPreference, "GROUP_SHARING_PREFERENCE", ""},
    {CostCategoryArn, "COST_CATEGORY_ARN", ""},
  )

  class ListBillScenariosRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters to apply to the list of bill scenarios.
    member filters : ::Array(AWS::BCMPricingCalculator::ListBillScenariosFilter), "filters"

    # Filter bill scenarios based on the creation date.
    member created_at_filter : AWS::BCMPricingCalculator::FilterTimestamp, "createdAtFilter"

    # Filter bill scenarios based on the expiration date.
    member expires_at_filter : AWS::BCMPricingCalculator::FilterTimestamp, "expiresAtFilter"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListBillScenariosResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of bill scenarios for the account.
    member items : ::Array(AWS::BCMPricingCalculator::BillScenarioSummary), "items"

    # A token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to list tags for.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags associated with the specified resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Represents a filter for listing usage data.
  class ListUsageFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter attribute.
    member name : (AWS::BCMPricingCalculator::ListUsageFilterName | ::String), "name", converter: AWS::BCMPricingCalculator::Converters::ListUsageFilterName, required: true

    # **Required.**
    # The values to filter by.
    member values : ::Array(::String), "values", required: true

    # The match option for the filter (e.g., equals, contains).
    member match_option : (AWS::BCMPricingCalculator::MatchOption | ::String), "matchOption", converter: AWS::BCMPricingCalculator::Converters::MatchOption

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::ListUsageFilterName, ListUsageFilterName,
    {UsageAccountId, "USAGE_ACCOUNT_ID", ""},
    {ServiceCode, "SERVICE_CODE", ""},
    {UsageType, "USAGE_TYPE", ""},
    {Operation, "OPERATION", ""},
    {Location, "LOCATION", ""},
    {UsageGroup, "USAGE_GROUP", ""},
    {HistoricalUsageAccountId, "HISTORICAL_USAGE_ACCOUNT_ID", ""},
    {HistoricalServiceCode, "HISTORICAL_SERVICE_CODE", ""},
    {HistoricalUsageType, "HISTORICAL_USAGE_TYPE", ""},
    {HistoricalOperation, "HISTORICAL_OPERATION", ""},
    {HistoricalLocation, "HISTORICAL_LOCATION", ""},
  )

  class ListWorkloadEstimateUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the workload estimate to list usage for.
    member workload_estimate_id : ::String, "workloadEstimateId", required: true

    # Filters to apply to the list of usage items.
    member filters : ::Array(AWS::BCMPricingCalculator::ListUsageFilter), "filters"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListWorkloadEstimateUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of usage items associated with the workload estimate.
    member items : ::Array(AWS::BCMPricingCalculator::WorkloadEstimateUsageItem), "items"

    # A token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents a filter for listing workload estimates.
  class ListWorkloadEstimatesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter attribute.
    member name : (AWS::BCMPricingCalculator::ListWorkloadEstimatesFilterName | ::String), "name", converter: AWS::BCMPricingCalculator::Converters::ListWorkloadEstimatesFilterName, required: true

    # **Required.**
    # The values to filter by.
    member values : ::Array(::String), "values", required: true

    # The match option for the filter (e.g., equals, contains).
    member match_option : (AWS::BCMPricingCalculator::MatchOption | ::String), "matchOption", converter: AWS::BCMPricingCalculator::Converters::MatchOption

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::ListWorkloadEstimatesFilterName, ListWorkloadEstimatesFilterName,
    {Status, "STATUS", ""},
    {Name, "NAME", ""},
  )

  class ListWorkloadEstimatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filter workload estimates based on the creation date.
    member created_at_filter : AWS::BCMPricingCalculator::FilterTimestamp, "createdAtFilter"

    # Filter workload estimates based on the expiration date.
    member expires_at_filter : AWS::BCMPricingCalculator::FilterTimestamp, "expiresAtFilter"

    # Filters to apply to the list of workload estimates.
    member filters : ::Array(AWS::BCMPricingCalculator::ListWorkloadEstimatesFilter), "filters"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListWorkloadEstimatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of workload estimates for the account.
    member items : ::Array(AWS::BCMPricingCalculator::WorkloadEstimateSummary), "items"

    # A token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::MatchOption, MatchOption,
    {Equals, "EQUALS", ""},
    {StartsWith, "STARTS_WITH", ""},
    {Contains, "CONTAINS", ""},
  )

  # Represents an action to remove a Reserved Instance from a bill scenario.
  #
  # This is the ID of an existing Reserved Instance in your account.
  class NegateReservedInstanceAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Reserved Instance to remove.
    member reserved_instances_id : ::String, "reservedInstancesId"

    define_shape_methods
  end

  # Represents an action to remove a Savings Plan from a bill scenario.
  #
  # This is the ID of an existing Savings Plan in your account.
  class NegateSavingsPlanAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Savings Plan to remove.
    member savings_plan_id : ::String, "savingsPlanId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::PurchaseAgreementType, PurchaseAgreementType,
    {SavingsPlans, "SAVINGS_PLANS", ""},
    {ReservedInstance, "RESERVED_INSTANCE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::RateType, RateType,
    {BeforeDiscounts, "BEFORE_DISCOUNTS", ""},
    {AfterDiscounts, "AFTER_DISCOUNTS", ""},
    {AfterDiscountsAndCommitments, "AFTER_DISCOUNTS_AND_COMMITMENTS", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that wasn't found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that wasn't found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The specified resource wasn't found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that exceeded quota.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that exceeded quota.
    member resource_type : ::String, "resourceType"

    # The service code that exceeded quota.
    member service_code : ::String, "serviceCode"

    # The quota code that was exceeded.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request would cause you to exceed your service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to add tags to.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The tags to add to the resource.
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

    # **Required.**
    member message : ::String, "message"

    # The service code that exceeded the throttling limit.
    member service_code : ::String, "serviceCode"

    # The quota code that exceeded the throttling limit.
    member quota_code : ::String, "quotaCode"

    # The service code that exceeded the throttling limit. Retry your
    # request, but if the problem persists, contact Amazon Web Services
    # support.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateBillEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill estimate to update.
    member identifier : ::String, "identifier", required: true

    # The new name for the bill estimate.
    member name : ::String, "name"

    # The new expiration date for the bill estimate.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateBillEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated bill estimate.
    member id : ::String, "id", required: true

    # The updated name of the bill estimate.
    member name : ::String, "name"

    # The current status of the updated bill estimate.
    member status : (AWS::BCMPricingCalculator::BillEstimateStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::BillEstimateStatus

    # An error message if the bill estimate update failed.
    member failure_message : ::String, "failureMessage"

    # The time period covered by the updated bill estimate.
    member bill_interval : AWS::BCMPricingCalculator::BillInterval, "billInterval"

    # A summary of the updated estimated costs.
    member cost_summary : AWS::BCMPricingCalculator::BillEstimateCostSummary, "costSummary"

    # The timestamp when the bill estimate was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The updated expiration timestamp for the bill estimate.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The setting for the reserved instance and savings plans group sharing
    # used in this estimate.
    member group_sharing_preference : (AWS::BCMPricingCalculator::GroupSharingPreferenceEnum | ::String), "groupSharingPreference", converter: AWS::BCMPricingCalculator::Converters::GroupSharingPreferenceEnum

    # The arn of the cost category used in the reserved and prioritized
    # group sharing.
    member cost_category_group_sharing_preference_arn : ::String, "costCategoryGroupSharingPreferenceArn"

    # Timestamp of the effective date of the cost category used in the group
    # sharing settings.
    member cost_category_group_sharing_preference_effective_date : ::Time, "costCategoryGroupSharingPreferenceEffectiveDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateBillScenarioRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bill scenario to update.
    member identifier : ::String, "identifier", required: true

    # The new name for the bill scenario.
    member name : ::String, "name"

    # The new expiration date for the bill scenario.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The setting for the reserved instance and savings plans group sharing
    # used in this estimate.
    member group_sharing_preference : (AWS::BCMPricingCalculator::GroupSharingPreferenceEnum | ::String), "groupSharingPreference", converter: AWS::BCMPricingCalculator::Converters::GroupSharingPreferenceEnum

    # The arn of the cost category used in the reserved and prioritized
    # group sharing.
    member cost_category_group_sharing_preference_arn : ::String, "costCategoryGroupSharingPreferenceArn"

    define_shape_methods
  end

  class UpdateBillScenarioResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated bill scenario.
    member id : ::String, "id", required: true

    # The updated name of the bill scenario.
    member name : ::String, "name"

    # The time period covered by the updated bill scenario.
    member bill_interval : AWS::BCMPricingCalculator::BillInterval, "billInterval"

    # The current status of the updated bill scenario.
    member status : (AWS::BCMPricingCalculator::BillScenarioStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::BillScenarioStatus

    # The timestamp when the bill scenario was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The updated expiration timestamp for the bill scenario.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # An error message if the bill scenario update failed.
    member failure_message : ::String, "failureMessage"

    # The setting for the reserved instance and savings plans group sharing
    # used in this estimate.
    member group_sharing_preference : (AWS::BCMPricingCalculator::GroupSharingPreferenceEnum | ::String), "groupSharingPreference", converter: AWS::BCMPricingCalculator::Converters::GroupSharingPreferenceEnum

    # The arn of the cost category used in the reserved and prioritized
    # group sharing.
    member cost_category_group_sharing_preference_arn : ::String, "costCategoryGroupSharingPreferenceArn"

    define_shape_methods
  end

  class UpdatePreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated preferred rate types for the management account.
    member management_account_rate_type_selections : ::Array((AWS::BCMPricingCalculator::RateType | ::String)), "managementAccountRateTypeSelections", converter: ::JSON::ArrayConverter(AWS::BCMPricingCalculator::Converters::RateType)

    # The updated preferred rate types for member accounts.
    member member_account_rate_type_selections : ::Array((AWS::BCMPricingCalculator::RateType | ::String)), "memberAccountRateTypeSelections", converter: ::JSON::ArrayConverter(AWS::BCMPricingCalculator::Converters::RateType)

    # The updated preferred rate types for a standalone account.
    member standalone_account_rate_type_selections : ::Array((AWS::BCMPricingCalculator::RateType | ::String)), "standaloneAccountRateTypeSelections", converter: ::JSON::ArrayConverter(AWS::BCMPricingCalculator::Converters::RateType)

    define_shape_methods
  end

  class UpdatePreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated preferred rate types for the management account.
    member management_account_rate_type_selections : ::Array((AWS::BCMPricingCalculator::RateType | ::String)), "managementAccountRateTypeSelections", converter: ::JSON::ArrayConverter(AWS::BCMPricingCalculator::Converters::RateType)

    # The updated preferred rate types for member accounts.
    member member_account_rate_type_selections : ::Array((AWS::BCMPricingCalculator::RateType | ::String)), "memberAccountRateTypeSelections", converter: ::JSON::ArrayConverter(AWS::BCMPricingCalculator::Converters::RateType)

    # The updated preferred rate types for a standalone account.
    member standalone_account_rate_type_selections : ::Array((AWS::BCMPricingCalculator::RateType | ::String)), "standaloneAccountRateTypeSelections", converter: ::JSON::ArrayConverter(AWS::BCMPricingCalculator::Converters::RateType)

    define_shape_methods
  end

  class UpdateWorkloadEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the workload estimate to update.
    member identifier : ::String, "identifier", required: true

    # The new name for the workload estimate.
    member name : ::String, "name"

    # The new expiration date for the workload estimate.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Mixin for common fields returned by CRUD APIs
  class UpdateWorkloadEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated workload estimate.
    member id : ::String, "id", required: true

    # The updated name of the workload estimate.
    member name : ::String, "name"

    # The timestamp when the workload estimate was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The updated expiration timestamp for the workload estimate.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The type of pricing rates used for the updated estimate.
    member rate_type : (AWS::BCMPricingCalculator::WorkloadEstimateRateType | ::String), "rateType", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateRateType

    # The timestamp of the pricing rates used for the updated estimate.
    member rate_timestamp : ::Time, "rateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the updated workload estimate.
    member status : (AWS::BCMPricingCalculator::WorkloadEstimateStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateStatus

    # The updated total estimated cost for the workload.
    member total_cost : ::Float64, "totalCost", converter: AWS::JSON::Float64Converter

    # The currency of the updated estimated cost.
    member cost_currency : (AWS::BCMPricingCalculator::CurrencyCode | ::String), "costCurrency", converter: AWS::BCMPricingCalculator::Converters::CurrencyCode

    # An error message if the workload estimate update failed.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  # Represents a usage amount for a specific time period.
  class UsageAmount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start hour of the usage period.
    member start_hour : ::Time, "startHour", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The usage amount for the period.
    member amount : ::Float64, "amount", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Represents a usage quantity with associated unit and time period.
  class UsageQuantity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start hour of the usage period.
    member start_hour : ::Time, "startHour", converter: AWS::JSON::EpochSecondsConverter

    # The unit of measurement for the usage quantity.
    member unit : ::String, "unit"

    # The numeric value of the usage quantity.
    member amount : ::Float64, "amount", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Represents the result of a usage quantity calculation.
  class UsageQuantityResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The numeric value of the usage quantity result.
    member amount : ::Float64, "amount", converter: AWS::JSON::Float64Converter

    # The unit of measurement for the usage quantity result.
    member unit : ::String, "unit"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The reason for the validation exception.
    member reason : (AWS::BCMPricingCalculator::ValidationExceptionReason | ::String), "reason", converter: AWS::BCMPricingCalculator::Converters::ValidationExceptionReason

    # The list of fields that are invalid.
    member field_list : ::Array(AWS::BCMPricingCalculator::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input provided fails to satisfy the constraints specified by an
  # Amazon Web Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Represents a field that failed validation in a request.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # The error message describing why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {InvalidRequestFromMember, "invalidRequestFromMember", ""},
    {DisallowedRate, "disallowedRate", ""},
    {Other, "other", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::WorkloadEstimateCostStatus, WorkloadEstimateCostStatus,
    {Valid, "VALID", ""},
    {Invalid, "INVALID", ""},
    {Stale, "STALE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::WorkloadEstimateRateType, WorkloadEstimateRateType,
    {BeforeDiscounts, "BEFORE_DISCOUNTS", ""},
    {AfterDiscounts, "AFTER_DISCOUNTS", ""},
    {AfterDiscountsAndCommitments, "AFTER_DISCOUNTS_AND_COMMITMENTS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::WorkloadEstimateStatus, WorkloadEstimateStatus,
    {Updating, "UPDATING", ""},
    {Valid, "VALID", ""},
    {Invalid, "INVALID", ""},
    {ActionNeeded, "ACTION_NEEDED", ""},
  )

  # Provides a summary of a workload estimate.
  class WorkloadEstimateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the workload estimate.
    member id : ::String, "id", required: true

    # The name of the workload estimate.
    member name : ::String, "name"

    # The timestamp when the workload estimate was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the workload estimate will expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The type of pricing rates used for the estimate.
    member rate_type : (AWS::BCMPricingCalculator::WorkloadEstimateRateType | ::String), "rateType", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateRateType

    # The timestamp of the pricing rates used for the estimate.
    member rate_timestamp : ::Time, "rateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the workload estimate.
    member status : (AWS::BCMPricingCalculator::WorkloadEstimateStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateStatus

    # The total estimated cost for the workload.
    member total_cost : ::Float64, "totalCost", converter: AWS::JSON::Float64Converter

    # The currency of the estimated cost.
    member cost_currency : (AWS::BCMPricingCalculator::CurrencyCode | ::String), "costCurrency", converter: AWS::BCMPricingCalculator::Converters::CurrencyCode

    # An error message if the workload estimate creation or processing
    # failed.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMPricingCalculator::WorkloadEstimateUpdateUsageErrorCode, WorkloadEstimateUpdateUsageErrorCode,
    {BadRequest, "BAD_REQUEST", ""},
    {NotFound, "NOT_FOUND", ""},
    {Conflict, "CONFLICT", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  # Represents a usage item in a workload estimate.
  class WorkloadEstimateUsageItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services service code associated with this usage item.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The type of usage for this item.
    member usage_type : ::String, "usageType", required: true

    # **Required.**
    # The specific operation associated with this usage item.
    member operation : ::String, "operation", required: true

    # The location associated with this usage item.
    member location : ::String, "location"

    # The unique identifier of this usage item.
    member id : ::String, "id"

    # The Amazon Web Services account ID associated with this usage item.
    member usage_account_id : ::String, "usageAccountId"

    # The group identifier for this usage item.
    member group : ::String, "group"

    # The estimated usage quantity for this item.
    member quantity : AWS::BCMPricingCalculator::WorkloadEstimateUsageQuantity, "quantity"

    # The estimated cost for this usage item.
    member cost : ::Float64, "cost", converter: AWS::JSON::Float64Converter

    # The currency of the estimated cost.
    member currency : (AWS::BCMPricingCalculator::CurrencyCode | ::String), "currency", converter: AWS::BCMPricingCalculator::Converters::CurrencyCode

    # The current status of this usage item.
    member status : (AWS::BCMPricingCalculator::WorkloadEstimateCostStatus | ::String), "status", converter: AWS::BCMPricingCalculator::Converters::WorkloadEstimateCostStatus

    # Historical usage data associated with this item, if available.
    member historical_usage : AWS::BCMPricingCalculator::HistoricalUsageEntity, "historicalUsage"

    define_shape_methods
  end

  # Represents a usage quantity for a workload estimate.
  class WorkloadEstimateUsageQuantity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unit of measurement for the usage quantity.
    member unit : ::String, "unit"

    # The numeric value of the usage quantity.
    member amount : ::Float64, "amount", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end
end
