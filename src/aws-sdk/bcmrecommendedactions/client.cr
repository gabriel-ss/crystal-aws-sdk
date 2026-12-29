require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BCMRecommendedActions
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSBillingAndCostManagementRecommendedActions", "bcm-recommended-actions", "1.0", config, sdk_id: "BCM Recommended Actions")
    end

    # Returns a list of recommended actions that match the filter criteria.
    json_operation list_recommended_actions, "ListRecommendedActions", ::AWS::BCMRecommendedActions::ListRecommendedActionsRequest, ::AWS::BCMRecommendedActions::ListRecommendedActionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    def list_recommended_actions_pages(input : ListRecommendedActionsRequest) : ::Iterator(ListRecommendedActionsResponse)
      Paginators::ListRecommendedActions.new(self, input)
    end

    define_kwargs_overload(:list_recommended_actions_pages, ListRecommendedActionsRequest, ::Iterator(ListRecommendedActionsResponse))

    def list_recommended_actions_each_item(input : ListRecommendedActionsRequest) : ::Iterator(RecommendedAction)
      list_recommended_actions_pages(input).flat_map do |page|
        page.recommended_actions || ::Array(RecommendedAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommended_actions_each_item, ListRecommendedActionsRequest, ::Iterator(RecommendedAction))
    OPERATIONS = {
      {name: :list_recommended_actions, input: ListRecommendedActionsRequest, output: ListRecommendedActionsResponse, kind: :request},
    }
  end
end
