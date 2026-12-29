require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SavingsPlans
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("savingsplans", config, sdk_id: "savingsplans")
    end

    # Creates a Savings Plan.
    rest_operation create_savings_plan, "CreateSavingsPlan", ::AWS::SavingsPlans::CreateSavingsPlanRequest, ::AWS::SavingsPlans::CreateSavingsPlanResponse, "POST", "/CreateSavingsPlan",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Deletes the queued purchase for the specified Savings Plan.
    rest_operation delete_queued_savings_plan, "DeleteQueuedSavingsPlan", ::AWS::SavingsPlans::DeleteQueuedSavingsPlanRequest, ::AWS::SavingsPlans::DeleteQueuedSavingsPlanResponse, "POST", "/DeleteQueuedSavingsPlan",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Describes the rates for a specific, existing Savings Plan.
    rest_operation describe_savings_plan_rates, "DescribeSavingsPlanRates", ::AWS::SavingsPlans::DescribeSavingsPlanRatesRequest, ::AWS::SavingsPlans::DescribeSavingsPlanRatesResponse, "POST", "/DescribeSavingsPlanRates",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Describes the specified Savings Plans.
    rest_operation describe_savings_plans, "DescribeSavingsPlans", ::AWS::SavingsPlans::DescribeSavingsPlansRequest, ::AWS::SavingsPlans::DescribeSavingsPlansResponse, "POST", "/DescribeSavingsPlans",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Describes the offering rates for Savings Plans you might want to
    # purchase.
    rest_operation describe_savings_plans_offering_rates, "DescribeSavingsPlansOfferingRates", ::AWS::SavingsPlans::DescribeSavingsPlansOfferingRatesRequest, ::AWS::SavingsPlans::DescribeSavingsPlansOfferingRatesResponse, "POST", "/DescribeSavingsPlansOfferingRates",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Describes the offerings for the specified Savings Plans.
    rest_operation describe_savings_plans_offerings, "DescribeSavingsPlansOfferings", ::AWS::SavingsPlans::DescribeSavingsPlansOfferingsRequest, ::AWS::SavingsPlans::DescribeSavingsPlansOfferingsResponse, "POST", "/DescribeSavingsPlansOfferings",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Lists the tags for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SavingsPlans::ListTagsForResourceRequest, ::AWS::SavingsPlans::ListTagsForResourceResponse, "POST", "/ListTagsForResource",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns the specified Savings Plan.
    rest_operation return_savings_plan, "ReturnSavingsPlan", ::AWS::SavingsPlans::ReturnSavingsPlanRequest, ::AWS::SavingsPlans::ReturnSavingsPlanResponse, "POST", "/ReturnSavingsPlan",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Adds the specified tags to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::SavingsPlans::TagResourceRequest, ::AWS::SavingsPlans::TagResourceResponse, "POST", "/TagResource",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Removes the specified tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::SavingsPlans::UntagResourceRequest, ::AWS::SavingsPlans::UntagResourceResponse, "POST", "/UntagResource",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    OPERATIONS = {
      {name: :create_savings_plan, input: CreateSavingsPlanRequest, output: CreateSavingsPlanResponse, kind: :request},
      {name: :delete_queued_savings_plan, input: DeleteQueuedSavingsPlanRequest, output: DeleteQueuedSavingsPlanResponse, kind: :request},
      {name: :describe_savings_plan_rates, input: DescribeSavingsPlanRatesRequest, output: DescribeSavingsPlanRatesResponse, kind: :request},
      {name: :describe_savings_plans, input: DescribeSavingsPlansRequest, output: DescribeSavingsPlansResponse, kind: :request},
      {name: :describe_savings_plans_offering_rates, input: DescribeSavingsPlansOfferingRatesRequest, output: DescribeSavingsPlansOfferingRatesResponse, kind: :request},
      {name: :describe_savings_plans_offerings, input: DescribeSavingsPlansOfferingsRequest, output: DescribeSavingsPlansOfferingsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :return_savings_plan, input: ReturnSavingsPlanRequest, output: ReturnSavingsPlanResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
