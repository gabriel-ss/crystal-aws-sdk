require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PersonalizeRuntime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("personalize-runtime", config, signing_name: "personalize", sdk_id: "Personalize Runtime")
    end

    # Returns a list of recommended actions in sorted in descending order by
    # prediction score. Use the `GetActionRecommendations` API if you have a
    # custom campaign that deploys a solution version trained with a
    # PERSONALIZED_ACTIONS recipe.
    #
    # For more information about PERSONALIZED_ACTIONS recipes, see
    # [PERSONALIZED_ACTIONS
    # recipes](https://docs.aws.amazon.com/personalize/latest/dg/nexts-best-action-recipes.html).
    # For more information about getting action recommendations, see
    # [Getting action
    # recommendations](https://docs.aws.amazon.com/personalize/latest/dg/get-action-recommendations.html).
    rest_operation get_action_recommendations, "GetActionRecommendations", ::AWS::PersonalizeRuntime::GetActionRecommendationsRequest, ::AWS::PersonalizeRuntime::GetActionRecommendationsResponse, "POST", "/action-recommendations",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidInputException, ResourceNotFoundException]

    # Re-ranks a list of recommended items for the given user. The first
    # item in the list is deemed the most likely item to be of interest to
    # the user.
    #
    # **Note:**
    #
    # The solution backing the campaign must have been created using a
    # recipe of type PERSONALIZED_RANKING.
    rest_operation get_personalized_ranking, "GetPersonalizedRanking", ::AWS::PersonalizeRuntime::GetPersonalizedRankingRequest, ::AWS::PersonalizeRuntime::GetPersonalizedRankingResponse, "POST", "/personalize-ranking",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidInputException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Returns a list of recommended items. For campaigns, the campaign's
    # Amazon Resource Name (ARN) is required and the required user and item
    # input depends on the recipe type used to create the solution backing
    # the campaign as follows:
    #
    # - USER_PERSONALIZATION - `userId` required, `itemId` not used
    # - RELATED_ITEMS - `itemId` required, `userId` not used
    #
    # **Note:**
    #
    # Campaigns that are backed by a solution created using a recipe of type
    # PERSONALIZED_RANKING use the API.
    #
    # For recommenders, the recommender's ARN is required and the required
    # item and user input depends on the use case (domain-based recipe)
    # backing the recommender. For information on use case requirements see
    # [Choosing recommender use
    # cases](https://docs.aws.amazon.com/personalize/latest/dg/domain-use-cases.html).
    rest_operation get_recommendations, "GetRecommendations", ::AWS::PersonalizeRuntime::GetRecommendationsRequest, ::AWS::PersonalizeRuntime::GetRecommendationsResponse, "POST", "/recommendations",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidInputException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    OPERATIONS = {
      {name: :get_action_recommendations, input: GetActionRecommendationsRequest, output: GetActionRecommendationsResponse, kind: :request},
      {name: :get_personalized_ranking, input: GetPersonalizedRankingRequest, output: GetPersonalizedRankingResponse, kind: :request},
      {name: :get_recommendations, input: GetRecommendationsRequest, output: GetRecommendationsResponse, kind: :request},
    }
  end
end
