require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BCMPricingCalculator
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSBCMPricingCalculator", "bcm-pricing-calculator", "1.0", config, sdk_id: "BCM Pricing Calculator")
    end

    # Retrieves the current preferences for Pricing Calculator.
    json_operation get_preferences, "GetPreferences", ::AWS::BCMPricingCalculator::GetPreferencesRequest, ::AWS::BCMPricingCalculator::GetPreferencesResponse,
      errors: [DataUnavailableException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the estimated cost of a list of usage lines. Each usage line
    # identifies a billing line by its service code, usage type, and
    # operation, and includes the usage amount to price. The estimate is
    # based on Amazon Web Services pricing data and the rate type you
    # choose. It doesn't include taxes, and your actual charges depend on
    # your usage.
    #
    # The response includes the estimated cost of each usage line that was
    # priced. It also includes each usage line that couldn't be priced, and
    # the reason it couldn't be priced.
    json_operation get_usage_lines_estimated_cost, "GetUsageLinesEstimatedCost", ::AWS::BCMPricingCalculator::GetUsageLinesEstimatedCostRequest, ::AWS::BCMPricingCalculator::GetUsageLinesEstimatedCostResponse,
      errors: [AccessDeniedException, DataUnavailableException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all tags associated with a specified resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::BCMPricingCalculator::ListTagsForResourceRequest, ::AWS::BCMPricingCalculator::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Adds one or more tags to a specified resource.
    json_operation tag_resource, "TagResource", ::AWS::BCMPricingCalculator::TagResourceRequest, ::AWS::BCMPricingCalculator::TagResourceResponse,
      errors: [ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Removes one or more tags from a specified resource.
    json_operation untag_resource, "UntagResource", ::AWS::BCMPricingCalculator::UntagResourceRequest, ::AWS::BCMPricingCalculator::UntagResourceResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates the preferences for Pricing Calculator.
    json_operation update_preferences, "UpdatePreferences", ::AWS::BCMPricingCalculator::UpdatePreferencesRequest, ::AWS::BCMPricingCalculator::UpdatePreferencesResponse,
      errors: [DataUnavailableException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Create a Bill estimate from a Bill scenario. In the Bill scenario you
    # can model usage addition, usage changes, and usage removal. You can
    # also model commitment addition and commitment removal. After all
    # changes in a Bill scenario is made satisfactorily, you can call this
    # API with a Bill scenario ID to generate the Bill estimate. Bill
    # estimate calculates the pre-tax cost for your consolidated billing
    # family, incorporating all modeled usage and commitments alongside
    # existing usage and commitments from your most recent completed
    # anniversary bill, with any applicable discounts applied.
    json_operation create_bill_estimate, "CreateBillEstimate", ::AWS::BCMPricingCalculator::CreateBillEstimateRequest, ::AWS::BCMPricingCalculator::CreateBillEstimateResponse,
      errors: [ConflictException, DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves details of a specific bill estimate.
    json_operation get_bill_estimate, "GetBillEstimate", ::AWS::BCMPricingCalculator::GetBillEstimateRequest, ::AWS::BCMPricingCalculator::GetBillEstimateResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates an existing bill estimate.
    json_operation update_bill_estimate, "UpdateBillEstimate", ::AWS::BCMPricingCalculator::UpdateBillEstimateRequest, ::AWS::BCMPricingCalculator::UpdateBillEstimateResponse,
      errors: [ConflictException, DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes an existing bill estimate.
    json_operation delete_bill_estimate, "DeleteBillEstimate", ::AWS::BCMPricingCalculator::DeleteBillEstimateRequest, ::AWS::BCMPricingCalculator::DeleteBillEstimateResponse,
      errors: [ConflictException, DataUnavailableException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all bill estimates for the account.
    json_operation list_bill_estimates, "ListBillEstimates", ::AWS::BCMPricingCalculator::ListBillEstimatesRequest, ::AWS::BCMPricingCalculator::ListBillEstimatesResponse,
      errors: [DataUnavailableException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the commitments associated with a bill estimate.
    json_operation list_bill_estimate_commitments, "ListBillEstimateCommitments", ::AWS::BCMPricingCalculator::ListBillEstimateCommitmentsRequest, ::AWS::BCMPricingCalculator::ListBillEstimateCommitmentsResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the input commitment modifications associated with a bill
    # estimate.
    json_operation list_bill_estimate_input_commitment_modifications, "ListBillEstimateInputCommitmentModifications", ::AWS::BCMPricingCalculator::ListBillEstimateInputCommitmentModificationsRequest, ::AWS::BCMPricingCalculator::ListBillEstimateInputCommitmentModificationsResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the input usage modifications associated with a bill estimate.
    json_operation list_bill_estimate_input_usage_modifications, "ListBillEstimateInputUsageModifications", ::AWS::BCMPricingCalculator::ListBillEstimateInputUsageModificationsRequest, ::AWS::BCMPricingCalculator::ListBillEstimateInputUsageModificationsResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the line items associated with a bill estimate.
    json_operation list_bill_estimate_line_items, "ListBillEstimateLineItems", ::AWS::BCMPricingCalculator::ListBillEstimateLineItemsRequest, ::AWS::BCMPricingCalculator::ListBillEstimateLineItemsResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a new bill scenario to model potential changes to Amazon Web
    # Services usage and costs.
    json_operation create_bill_scenario, "CreateBillScenario", ::AWS::BCMPricingCalculator::CreateBillScenarioRequest, ::AWS::BCMPricingCalculator::CreateBillScenarioResponse,
      errors: [ConflictException, DataUnavailableException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves details of a specific bill scenario.
    json_operation get_bill_scenario, "GetBillScenario", ::AWS::BCMPricingCalculator::GetBillScenarioRequest, ::AWS::BCMPricingCalculator::GetBillScenarioResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates an existing bill scenario.
    json_operation update_bill_scenario, "UpdateBillScenario", ::AWS::BCMPricingCalculator::UpdateBillScenarioRequest, ::AWS::BCMPricingCalculator::UpdateBillScenarioResponse,
      errors: [ConflictException, DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes an existing bill scenario.
    json_operation delete_bill_scenario, "DeleteBillScenario", ::AWS::BCMPricingCalculator::DeleteBillScenarioRequest, ::AWS::BCMPricingCalculator::DeleteBillScenarioResponse,
      errors: [ConflictException, DataUnavailableException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all bill scenarios for the account.
    json_operation list_bill_scenarios, "ListBillScenarios", ::AWS::BCMPricingCalculator::ListBillScenariosRequest, ::AWS::BCMPricingCalculator::ListBillScenariosResponse,
      errors: [DataUnavailableException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the commitment modifications associated with a bill scenario.
    json_operation list_bill_scenario_commitment_modifications, "ListBillScenarioCommitmentModifications", ::AWS::BCMPricingCalculator::ListBillScenarioCommitmentModificationsRequest, ::AWS::BCMPricingCalculator::ListBillScenarioCommitmentModificationsResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Create Compute Savings Plans, EC2 Instance Savings Plans, or EC2
    # Reserved Instances commitments that you want to model in a Bill
    # Scenario.
    #
    # **Note:**
    #
    # The `BatchCreateBillScenarioCommitmentModification` operation doesn't
    # have its own IAM permission. To authorize this operation for Amazon
    # Web Services principals, include the permission
    # `bcm-pricing-calculator:CreateBillScenarioCommitmentModification` in
    # your policies.
    json_operation batch_create_bill_scenario_commitment_modification, "BatchCreateBillScenarioCommitmentModification", ::AWS::BCMPricingCalculator::BatchCreateBillScenarioCommitmentModificationRequest, ::AWS::BCMPricingCalculator::BatchCreateBillScenarioCommitmentModificationResponse,
      errors: [ConflictException, DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete commitment that you have created in a Bill Scenario. You can
    # only delete a commitment that you had added and can't model deletion
    # (or removal) of a existing commitment. If you want model deletion of
    # an existing commitment, see the negate
    # [BillScenarioCommitmentModificationAction](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AWSBCMPricingCalculator_BillScenarioCommitmentModificationAction.html)
    # of
    # [BatchCreateBillScenarioCommitmentModification](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AWSBCMPricingCalculator_BatchCreateBillScenarioUsageModification.html)
    # operation.
    #
    # **Note:**
    #
    # The `BatchDeleteBillScenarioCommitmentModification` operation doesn't
    # have its own IAM permission. To authorize this operation for Amazon
    # Web Services principals, include the permission
    # `bcm-pricing-calculator:DeleteBillScenarioCommitmentModification` in
    # your policies.
    json_operation batch_delete_bill_scenario_commitment_modification, "BatchDeleteBillScenarioCommitmentModification", ::AWS::BCMPricingCalculator::BatchDeleteBillScenarioCommitmentModificationRequest, ::AWS::BCMPricingCalculator::BatchDeleteBillScenarioCommitmentModificationResponse,
      errors: [ConflictException, DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Update a newly added or existing commitment. You can update the
    # commitment group based on a commitment ID and a Bill scenario ID.
    #
    # **Note:**
    #
    # The `BatchUpdateBillScenarioCommitmentModification` operation doesn't
    # have its own IAM permission. To authorize this operation for Amazon
    # Web Services principals, include the permission
    # `bcm-pricing-calculator:UpdateBillScenarioCommitmentModification` in
    # your policies.
    json_operation batch_update_bill_scenario_commitment_modification, "BatchUpdateBillScenarioCommitmentModification", ::AWS::BCMPricingCalculator::BatchUpdateBillScenarioCommitmentModificationRequest, ::AWS::BCMPricingCalculator::BatchUpdateBillScenarioCommitmentModificationResponse,
      errors: [ConflictException, DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the usage modifications associated with a bill scenario.
    json_operation list_bill_scenario_usage_modifications, "ListBillScenarioUsageModifications", ::AWS::BCMPricingCalculator::ListBillScenarioUsageModificationsRequest, ::AWS::BCMPricingCalculator::ListBillScenarioUsageModificationsResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Create Amazon Web Services service usage that you want to model in a
    # Bill Scenario.
    #
    # **Note:**
    #
    # The `BatchCreateBillScenarioUsageModification` operation doesn't have
    # its own IAM permission. To authorize this operation for Amazon Web
    # Services principals, include the permission
    # `bcm-pricing-calculator:CreateBillScenarioUsageModification` in your
    # policies.
    json_operation batch_create_bill_scenario_usage_modification, "BatchCreateBillScenarioUsageModification", ::AWS::BCMPricingCalculator::BatchCreateBillScenarioUsageModificationRequest, ::AWS::BCMPricingCalculator::BatchCreateBillScenarioUsageModificationResponse,
      errors: [ConflictException, DataUnavailableException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete usage that you have created in a Bill Scenario. You can only
    # delete usage that you had added and can't model deletion (or removal)
    # of a existing usage. If you want model removal of an existing usage,
    # see
    # [BatchUpdateBillScenarioUsageModification](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AWSBCMPricingCalculator_BatchUpdateBillScenarioUsageModification.html).
    #
    # **Note:**
    #
    # The `BatchDeleteBillScenarioUsageModification` operation doesn't have
    # its own IAM permission. To authorize this operation for Amazon Web
    # Services principals, include the permission
    # `bcm-pricing-calculator:DeleteBillScenarioUsageModification` in your
    # policies.
    json_operation batch_delete_bill_scenario_usage_modification, "BatchDeleteBillScenarioUsageModification", ::AWS::BCMPricingCalculator::BatchDeleteBillScenarioUsageModificationRequest, ::AWS::BCMPricingCalculator::BatchDeleteBillScenarioUsageModificationResponse,
      errors: [ConflictException, DataUnavailableException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Update a newly added or existing usage lines. You can update the usage
    # amounts, usage hour, and usage group based on a usage ID and a Bill
    # scenario ID.
    #
    # **Note:**
    #
    # The `BatchUpdateBillScenarioUsageModification` operation doesn't have
    # its own IAM permission. To authorize this operation for Amazon Web
    # Services principals, include the permission
    # `bcm-pricing-calculator:UpdateBillScenarioUsageModification` in your
    # policies.
    json_operation batch_update_bill_scenario_usage_modification, "BatchUpdateBillScenarioUsageModification", ::AWS::BCMPricingCalculator::BatchUpdateBillScenarioUsageModificationRequest, ::AWS::BCMPricingCalculator::BatchUpdateBillScenarioUsageModificationResponse,
      errors: [ConflictException, DataUnavailableException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a new workload estimate to model costs for a specific
    # workload.
    json_operation create_workload_estimate, "CreateWorkloadEstimate", ::AWS::BCMPricingCalculator::CreateWorkloadEstimateRequest, ::AWS::BCMPricingCalculator::CreateWorkloadEstimateResponse,
      errors: [ConflictException, DataUnavailableException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves details of a specific workload estimate.
    json_operation get_workload_estimate, "GetWorkloadEstimate", ::AWS::BCMPricingCalculator::GetWorkloadEstimateRequest, ::AWS::BCMPricingCalculator::GetWorkloadEstimateResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates an existing workload estimate.
    json_operation update_workload_estimate, "UpdateWorkloadEstimate", ::AWS::BCMPricingCalculator::UpdateWorkloadEstimateRequest, ::AWS::BCMPricingCalculator::UpdateWorkloadEstimateResponse,
      errors: [ConflictException, DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes an existing workload estimate.
    json_operation delete_workload_estimate, "DeleteWorkloadEstimate", ::AWS::BCMPricingCalculator::DeleteWorkloadEstimateRequest, ::AWS::BCMPricingCalculator::DeleteWorkloadEstimateResponse,
      errors: [DataUnavailableException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all workload estimates for the account.
    json_operation list_workload_estimates, "ListWorkloadEstimates", ::AWS::BCMPricingCalculator::ListWorkloadEstimatesRequest, ::AWS::BCMPricingCalculator::ListWorkloadEstimatesResponse,
      errors: [DataUnavailableException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the usage associated with a workload estimate.
    json_operation list_workload_estimate_usage, "ListWorkloadEstimateUsage", ::AWS::BCMPricingCalculator::ListWorkloadEstimateUsageRequest, ::AWS::BCMPricingCalculator::ListWorkloadEstimateUsageResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Create Amazon Web Services service usage that you want to model in a
    # Workload Estimate.
    #
    # **Note:**
    #
    # The `BatchCreateWorkloadEstimateUsage` operation doesn't have its own
    # IAM permission. To authorize this operation for Amazon Web Services
    # principals, include the permission
    # `bcm-pricing-calculator:CreateWorkloadEstimateUsage` in your policies.
    json_operation batch_create_workload_estimate_usage, "BatchCreateWorkloadEstimateUsage", ::AWS::BCMPricingCalculator::BatchCreateWorkloadEstimateUsageRequest, ::AWS::BCMPricingCalculator::BatchCreateWorkloadEstimateUsageResponse,
      errors: [ConflictException, DataUnavailableException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete usage that you have created in a Workload estimate. You can
    # only delete usage that you had added and can't model deletion (or
    # removal) of a existing usage. If you want model removal of an existing
    # usage, see
    # [BatchUpdateWorkloadEstimateUsage](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AWSBCMPricingCalculator_BatchUpdateWorkloadEstimateUsage.html).
    #
    # **Note:**
    #
    # The `BatchDeleteWorkloadEstimateUsage` operation doesn't have its own
    # IAM permission. To authorize this operation for Amazon Web Services
    # principals, include the permission
    # `bcm-pricing-calculator:DeleteWorkloadEstimateUsage` in your policies.
    json_operation batch_delete_workload_estimate_usage, "BatchDeleteWorkloadEstimateUsage", ::AWS::BCMPricingCalculator::BatchDeleteWorkloadEstimateUsageRequest, ::AWS::BCMPricingCalculator::BatchDeleteWorkloadEstimateUsageResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Update a newly added or existing usage lines. You can update the usage
    # amounts and usage group based on a usage ID and a Workload estimate
    # ID.
    #
    # **Note:**
    #
    # The `BatchUpdateWorkloadEstimateUsage` operation doesn't have its own
    # IAM permission. To authorize this operation for Amazon Web Services
    # principals, include the permission
    # `bcm-pricing-calculator:UpdateWorkloadEstimateUsage` in your policies.
    json_operation batch_update_workload_estimate_usage, "BatchUpdateWorkloadEstimateUsage", ::AWS::BCMPricingCalculator::BatchUpdateWorkloadEstimateUsageRequest, ::AWS::BCMPricingCalculator::BatchUpdateWorkloadEstimateUsageResponse,
      errors: [DataUnavailableException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    def list_bill_estimates_pages(input : ListBillEstimatesRequest) : ::Iterator(ListBillEstimatesResponse)
      Paginators::ListBillEstimates.new(self, input)
    end

    define_kwargs_overload(:list_bill_estimates_pages, ListBillEstimatesRequest, ::Iterator(ListBillEstimatesResponse))

    def list_bill_estimates_each_item(input : ListBillEstimatesRequest) : ::Iterator(BillEstimateSummary)
      list_bill_estimates_pages(input).flat_map do |page|
        page.items || ::Array(BillEstimateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bill_estimates_each_item, ListBillEstimatesRequest, ::Iterator(BillEstimateSummary))

    def list_bill_estimate_commitments_pages(input : ListBillEstimateCommitmentsRequest) : ::Iterator(ListBillEstimateCommitmentsResponse)
      Paginators::ListBillEstimateCommitments.new(self, input)
    end

    define_kwargs_overload(:list_bill_estimate_commitments_pages, ListBillEstimateCommitmentsRequest, ::Iterator(ListBillEstimateCommitmentsResponse))

    def list_bill_estimate_commitments_each_item(input : ListBillEstimateCommitmentsRequest) : ::Iterator(BillEstimateCommitmentSummary)
      list_bill_estimate_commitments_pages(input).flat_map do |page|
        page.items || ::Array(BillEstimateCommitmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bill_estimate_commitments_each_item, ListBillEstimateCommitmentsRequest, ::Iterator(BillEstimateCommitmentSummary))

    def list_bill_estimate_input_commitment_modifications_pages(input : ListBillEstimateInputCommitmentModificationsRequest) : ::Iterator(ListBillEstimateInputCommitmentModificationsResponse)
      Paginators::ListBillEstimateInputCommitmentModifications.new(self, input)
    end

    define_kwargs_overload(:list_bill_estimate_input_commitment_modifications_pages, ListBillEstimateInputCommitmentModificationsRequest, ::Iterator(ListBillEstimateInputCommitmentModificationsResponse))

    def list_bill_estimate_input_commitment_modifications_each_item(input : ListBillEstimateInputCommitmentModificationsRequest) : ::Iterator(BillEstimateInputCommitmentModificationSummary)
      list_bill_estimate_input_commitment_modifications_pages(input).flat_map do |page|
        page.items || ::Array(BillEstimateInputCommitmentModificationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bill_estimate_input_commitment_modifications_each_item, ListBillEstimateInputCommitmentModificationsRequest, ::Iterator(BillEstimateInputCommitmentModificationSummary))

    def list_bill_estimate_input_usage_modifications_pages(input : ListBillEstimateInputUsageModificationsRequest) : ::Iterator(ListBillEstimateInputUsageModificationsResponse)
      Paginators::ListBillEstimateInputUsageModifications.new(self, input)
    end

    define_kwargs_overload(:list_bill_estimate_input_usage_modifications_pages, ListBillEstimateInputUsageModificationsRequest, ::Iterator(ListBillEstimateInputUsageModificationsResponse))

    def list_bill_estimate_input_usage_modifications_each_item(input : ListBillEstimateInputUsageModificationsRequest) : ::Iterator(BillEstimateInputUsageModificationSummary)
      list_bill_estimate_input_usage_modifications_pages(input).flat_map do |page|
        page.items || ::Array(BillEstimateInputUsageModificationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bill_estimate_input_usage_modifications_each_item, ListBillEstimateInputUsageModificationsRequest, ::Iterator(BillEstimateInputUsageModificationSummary))

    def list_bill_estimate_line_items_pages(input : ListBillEstimateLineItemsRequest) : ::Iterator(ListBillEstimateLineItemsResponse)
      Paginators::ListBillEstimateLineItems.new(self, input)
    end

    define_kwargs_overload(:list_bill_estimate_line_items_pages, ListBillEstimateLineItemsRequest, ::Iterator(ListBillEstimateLineItemsResponse))

    def list_bill_estimate_line_items_each_item(input : ListBillEstimateLineItemsRequest) : ::Iterator(BillEstimateLineItemSummary)
      list_bill_estimate_line_items_pages(input).flat_map do |page|
        page.items || ::Array(BillEstimateLineItemSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bill_estimate_line_items_each_item, ListBillEstimateLineItemsRequest, ::Iterator(BillEstimateLineItemSummary))

    def list_bill_scenarios_pages(input : ListBillScenariosRequest) : ::Iterator(ListBillScenariosResponse)
      Paginators::ListBillScenarios.new(self, input)
    end

    define_kwargs_overload(:list_bill_scenarios_pages, ListBillScenariosRequest, ::Iterator(ListBillScenariosResponse))

    def list_bill_scenarios_each_item(input : ListBillScenariosRequest) : ::Iterator(BillScenarioSummary)
      list_bill_scenarios_pages(input).flat_map do |page|
        page.items || ::Array(BillScenarioSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bill_scenarios_each_item, ListBillScenariosRequest, ::Iterator(BillScenarioSummary))

    def list_bill_scenario_commitment_modifications_pages(input : ListBillScenarioCommitmentModificationsRequest) : ::Iterator(ListBillScenarioCommitmentModificationsResponse)
      Paginators::ListBillScenarioCommitmentModifications.new(self, input)
    end

    define_kwargs_overload(:list_bill_scenario_commitment_modifications_pages, ListBillScenarioCommitmentModificationsRequest, ::Iterator(ListBillScenarioCommitmentModificationsResponse))

    def list_bill_scenario_commitment_modifications_each_item(input : ListBillScenarioCommitmentModificationsRequest) : ::Iterator(BillScenarioCommitmentModificationItem)
      list_bill_scenario_commitment_modifications_pages(input).flat_map do |page|
        page.items || ::Array(BillScenarioCommitmentModificationItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bill_scenario_commitment_modifications_each_item, ListBillScenarioCommitmentModificationsRequest, ::Iterator(BillScenarioCommitmentModificationItem))

    def list_bill_scenario_usage_modifications_pages(input : ListBillScenarioUsageModificationsRequest) : ::Iterator(ListBillScenarioUsageModificationsResponse)
      Paginators::ListBillScenarioUsageModifications.new(self, input)
    end

    define_kwargs_overload(:list_bill_scenario_usage_modifications_pages, ListBillScenarioUsageModificationsRequest, ::Iterator(ListBillScenarioUsageModificationsResponse))

    def list_bill_scenario_usage_modifications_each_item(input : ListBillScenarioUsageModificationsRequest) : ::Iterator(BillScenarioUsageModificationItem)
      list_bill_scenario_usage_modifications_pages(input).flat_map do |page|
        page.items || ::Array(BillScenarioUsageModificationItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bill_scenario_usage_modifications_each_item, ListBillScenarioUsageModificationsRequest, ::Iterator(BillScenarioUsageModificationItem))

    def list_workload_estimates_pages(input : ListWorkloadEstimatesRequest) : ::Iterator(ListWorkloadEstimatesResponse)
      Paginators::ListWorkloadEstimates.new(self, input)
    end

    define_kwargs_overload(:list_workload_estimates_pages, ListWorkloadEstimatesRequest, ::Iterator(ListWorkloadEstimatesResponse))

    def list_workload_estimates_each_item(input : ListWorkloadEstimatesRequest) : ::Iterator(WorkloadEstimateSummary)
      list_workload_estimates_pages(input).flat_map do |page|
        page.items || ::Array(WorkloadEstimateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workload_estimates_each_item, ListWorkloadEstimatesRequest, ::Iterator(WorkloadEstimateSummary))

    def list_workload_estimate_usage_pages(input : ListWorkloadEstimateUsageRequest) : ::Iterator(ListWorkloadEstimateUsageResponse)
      Paginators::ListWorkloadEstimateUsage.new(self, input)
    end

    define_kwargs_overload(:list_workload_estimate_usage_pages, ListWorkloadEstimateUsageRequest, ::Iterator(ListWorkloadEstimateUsageResponse))

    def list_workload_estimate_usage_each_item(input : ListWorkloadEstimateUsageRequest) : ::Iterator(WorkloadEstimateUsageItem)
      list_workload_estimate_usage_pages(input).flat_map do |page|
        page.items || ::Array(WorkloadEstimateUsageItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workload_estimate_usage_each_item, ListWorkloadEstimateUsageRequest, ::Iterator(WorkloadEstimateUsageItem))
    OPERATIONS = {
      {name: :get_preferences, input: GetPreferencesRequest, output: GetPreferencesResponse, kind: :request},
      {name: :get_usage_lines_estimated_cost, input: GetUsageLinesEstimatedCostRequest, output: GetUsageLinesEstimatedCostResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_preferences, input: UpdatePreferencesRequest, output: UpdatePreferencesResponse, kind: :request},
      {name: :create_bill_estimate, input: CreateBillEstimateRequest, output: CreateBillEstimateResponse, kind: :request},
      {name: :get_bill_estimate, input: GetBillEstimateRequest, output: GetBillEstimateResponse, kind: :request},
      {name: :update_bill_estimate, input: UpdateBillEstimateRequest, output: UpdateBillEstimateResponse, kind: :request},
      {name: :delete_bill_estimate, input: DeleteBillEstimateRequest, output: DeleteBillEstimateResponse, kind: :request},
      {name: :list_bill_estimates, input: ListBillEstimatesRequest, output: ListBillEstimatesResponse, kind: :request},
      {name: :list_bill_estimate_commitments, input: ListBillEstimateCommitmentsRequest, output: ListBillEstimateCommitmentsResponse, kind: :request},
      {name: :list_bill_estimate_input_commitment_modifications, input: ListBillEstimateInputCommitmentModificationsRequest, output: ListBillEstimateInputCommitmentModificationsResponse, kind: :request},
      {name: :list_bill_estimate_input_usage_modifications, input: ListBillEstimateInputUsageModificationsRequest, output: ListBillEstimateInputUsageModificationsResponse, kind: :request},
      {name: :list_bill_estimate_line_items, input: ListBillEstimateLineItemsRequest, output: ListBillEstimateLineItemsResponse, kind: :request},
      {name: :create_bill_scenario, input: CreateBillScenarioRequest, output: CreateBillScenarioResponse, kind: :request},
      {name: :get_bill_scenario, input: GetBillScenarioRequest, output: GetBillScenarioResponse, kind: :request},
      {name: :update_bill_scenario, input: UpdateBillScenarioRequest, output: UpdateBillScenarioResponse, kind: :request},
      {name: :delete_bill_scenario, input: DeleteBillScenarioRequest, output: DeleteBillScenarioResponse, kind: :request},
      {name: :list_bill_scenarios, input: ListBillScenariosRequest, output: ListBillScenariosResponse, kind: :request},
      {name: :list_bill_scenario_commitment_modifications, input: ListBillScenarioCommitmentModificationsRequest, output: ListBillScenarioCommitmentModificationsResponse, kind: :request},
      {name: :batch_create_bill_scenario_commitment_modification, input: BatchCreateBillScenarioCommitmentModificationRequest, output: BatchCreateBillScenarioCommitmentModificationResponse, kind: :request},
      {name: :batch_delete_bill_scenario_commitment_modification, input: BatchDeleteBillScenarioCommitmentModificationRequest, output: BatchDeleteBillScenarioCommitmentModificationResponse, kind: :request},
      {name: :batch_update_bill_scenario_commitment_modification, input: BatchUpdateBillScenarioCommitmentModificationRequest, output: BatchUpdateBillScenarioCommitmentModificationResponse, kind: :request},
      {name: :list_bill_scenario_usage_modifications, input: ListBillScenarioUsageModificationsRequest, output: ListBillScenarioUsageModificationsResponse, kind: :request},
      {name: :batch_create_bill_scenario_usage_modification, input: BatchCreateBillScenarioUsageModificationRequest, output: BatchCreateBillScenarioUsageModificationResponse, kind: :request},
      {name: :batch_delete_bill_scenario_usage_modification, input: BatchDeleteBillScenarioUsageModificationRequest, output: BatchDeleteBillScenarioUsageModificationResponse, kind: :request},
      {name: :batch_update_bill_scenario_usage_modification, input: BatchUpdateBillScenarioUsageModificationRequest, output: BatchUpdateBillScenarioUsageModificationResponse, kind: :request},
      {name: :create_workload_estimate, input: CreateWorkloadEstimateRequest, output: CreateWorkloadEstimateResponse, kind: :request},
      {name: :get_workload_estimate, input: GetWorkloadEstimateRequest, output: GetWorkloadEstimateResponse, kind: :request},
      {name: :update_workload_estimate, input: UpdateWorkloadEstimateRequest, output: UpdateWorkloadEstimateResponse, kind: :request},
      {name: :delete_workload_estimate, input: DeleteWorkloadEstimateRequest, output: DeleteWorkloadEstimateResponse, kind: :request},
      {name: :list_workload_estimates, input: ListWorkloadEstimatesRequest, output: ListWorkloadEstimatesResponse, kind: :request},
      {name: :list_workload_estimate_usage, input: ListWorkloadEstimateUsageRequest, output: ListWorkloadEstimateUsageResponse, kind: :request},
      {name: :batch_create_workload_estimate_usage, input: BatchCreateWorkloadEstimateUsageRequest, output: BatchCreateWorkloadEstimateUsageResponse, kind: :request},
      {name: :batch_delete_workload_estimate_usage, input: BatchDeleteWorkloadEstimateUsageRequest, output: BatchDeleteWorkloadEstimateUsageResponse, kind: :request},
      {name: :batch_update_workload_estimate_usage, input: BatchUpdateWorkloadEstimateUsageRequest, output: BatchUpdateWorkloadEstimateUsageResponse, kind: :request},
    }
  end
end
