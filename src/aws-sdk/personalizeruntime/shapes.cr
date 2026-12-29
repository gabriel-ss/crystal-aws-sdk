require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PersonalizeRuntime
  class GetActionRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the campaign to use for getting
    # action recommendations. This campaign must deploy a solution version
    # trained with a PERSONALIZED_ACTIONS recipe.
    member campaign_arn : ::String, "campaignArn"

    # The user ID of the user to provide action recommendations for.
    member user_id : ::String, "userId"

    # The number of results to return. The default is 5. The maximum is 100.
    member num_results : ::Int32, "numResults"

    # The ARN of the filter to apply to the returned recommendations. For
    # more information, see [Filtering
    # Recommendations](https://docs.aws.amazon.com/personalize/latest/dg/filter.html).
    #
    # When using this parameter, be sure the filter resource is `ACTIVE`.
    member filter_arn : ::String, "filterArn"

    # The values to use when filtering recommendations. For each placeholder
    # parameter in your filter expression, provide the parameter name (in
    # matching case) as a key and the filter value(s) as the corresponding
    # value. Separate multiple values for one parameter with a comma.
    #
    # For filter expressions that use an `INCLUDE` element to include
    # actions, you must provide values for all parameters that are defined
    # in the expression. For filters with expressions that use an `EXCLUDE`
    # element to exclude actions, you can omit the `filter-values`. In this
    # case, Amazon Personalize doesn't use that portion of the expression to
    # filter recommendations.
    #
    # For more information, see [Filtering recommendations and user
    # segments](https://docs.aws.amazon.com/personalize/latest/dg/filter.html).
    member filter_values : ::Hash(::String, ::String), "filterValues"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " campaign_arn="
      @campaign_arn.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", num_results="
      @num_results.inspect(io)
      io << ", filter_arn="
      @filter_arn.inspect(io)
      io << ", filter_values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetActionRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of action recommendations sorted in descending order by
    # prediction score. There can be a maximum of 100 actions in the list.
    # For information about action scores, see [How action recommendation
    # scoring
    # works](https://docs.aws.amazon.com/personalize/latest/dg/how-action-recommendation-scoring-works.html).
    member action_list : ::Array(AWS::PersonalizeRuntime::PredictedAction), "actionList"

    # The ID of the recommendation.
    member recommendation_id : ::String, "recommendationId"

    define_shape_methods
  end

  class GetPersonalizedRankingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the campaign to use for generating
    # the personalized ranking.
    member campaign_arn : ::String, "campaignArn", required: true

    # **Required.**
    # A list of items (by `itemId`) to rank. If an item was not included in
    # the training dataset, the item is appended to the end of the reranked
    # list. If you are including metadata in recommendations, the maximum is
    # 50. Otherwise, the maximum is 500.
    member input_list : ::Array(::String), "inputList", required: true

    # **Required.**
    # The user for which you want the campaign to provide a personalized
    # ranking.
    member user_id : ::String, "userId", required: true

    # The contextual metadata to use when getting recommendations.
    # Contextual metadata includes any interaction information that might be
    # relevant when getting a user's recommendations, such as the user's
    # current location or device type.
    member context : ::Hash(::String, ::String), "context"

    # The Amazon Resource Name (ARN) of a filter you created to include
    # items or exclude items from recommendations for a given user. For more
    # information, see [Filtering
    # Recommendations](https://docs.aws.amazon.com/personalize/latest/dg/filter.html).
    member filter_arn : ::String, "filterArn"

    # The values to use when filtering recommendations. For each placeholder
    # parameter in your filter expression, provide the parameter name (in
    # matching case) as a key and the filter value(s) as the corresponding
    # value. Separate multiple values for one parameter with a comma.
    #
    # For filter expressions that use an `INCLUDE` element to include items,
    # you must provide values for all parameters that are defined in the
    # expression. For filters with expressions that use an `EXCLUDE` element
    # to exclude items, you can omit the `filter-values`.In this case,
    # Amazon Personalize doesn't use that portion of the expression to
    # filter recommendations.
    #
    # For more information, see [Filtering
    # Recommendations](https://docs.aws.amazon.com/personalize/latest/dg/filter.html).
    member filter_values : ::Hash(::String, ::String), "filterValues"

    # If you enabled metadata in recommendations when you created or updated
    # the campaign, specify metadata columns from your Items dataset to
    # include in the personalized ranking. The map key is `ITEMS` and the
    # value is a list of column names from your Items dataset. The maximum
    # number of columns you can provide is 10.
    #
    # For information about enabling metadata for a campaign, see [Enabling
    # metadata in recommendations for a
    # campaign](https://docs.aws.amazon.com/personalize/latest/dg/campaigns.html#create-campaign-return-metadata).
    member metadata_columns : ::Hash(::String, ::Array(::String)), "metadataColumns"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " campaign_arn="
      @campaign_arn.inspect(io)
      io << ", input_list="
      @input_list.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", context="
      io << "[REDACTED]"
      io << ", filter_arn="
      @filter_arn.inspect(io)
      io << ", filter_values="
      io << "[REDACTED]"
      io << ", metadata_columns="
      @metadata_columns.inspect(io)
      io << ">"
    end
  end

  class GetPersonalizedRankingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of items in order of most likely interest to the user. The
    # maximum is 500.
    member personalized_ranking : ::Array(AWS::PersonalizeRuntime::PredictedItem), "personalizedRanking"

    # The ID of the recommendation.
    member recommendation_id : ::String, "recommendationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " personalized_ranking="
      io << "[REDACTED]"
      io << ", recommendation_id="
      @recommendation_id.inspect(io)
      io << ">"
    end
  end

  class GetRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the campaign to use for getting
    # recommendations.
    member campaign_arn : ::String, "campaignArn"

    # The item ID to provide recommendations for.
    #
    # Required for `RELATED_ITEMS` recipe type.
    member item_id : ::String, "itemId"

    # The user ID to provide recommendations for.
    #
    # Required for `USER_PERSONALIZATION` recipe type.
    member user_id : ::String, "userId"

    # The number of results to return. The default is 25. If you are
    # including metadata in recommendations, the maximum is 50. Otherwise,
    # the maximum is 500.
    member num_results : ::Int32, "numResults"

    # The contextual metadata to use when getting recommendations.
    # Contextual metadata includes any interaction information that might be
    # relevant when getting a user's recommendations, such as the user's
    # current location or device type.
    member context : ::Hash(::String, ::String), "context"

    # The ARN of the filter to apply to the returned recommendations. For
    # more information, see [Filtering
    # Recommendations](https://docs.aws.amazon.com/personalize/latest/dg/filter.html).
    #
    # When using this parameter, be sure the filter resource is `ACTIVE`.
    member filter_arn : ::String, "filterArn"

    # The values to use when filtering recommendations. For each placeholder
    # parameter in your filter expression, provide the parameter name (in
    # matching case) as a key and the filter value(s) as the corresponding
    # value. Separate multiple values for one parameter with a comma.
    #
    # For filter expressions that use an `INCLUDE` element to include items,
    # you must provide values for all parameters that are defined in the
    # expression. For filters with expressions that use an `EXCLUDE` element
    # to exclude items, you can omit the `filter-values`.In this case,
    # Amazon Personalize doesn't use that portion of the expression to
    # filter recommendations.
    #
    # For more information, see [Filtering recommendations and user
    # segments](https://docs.aws.amazon.com/personalize/latest/dg/filter.html).
    member filter_values : ::Hash(::String, ::String), "filterValues"

    # The Amazon Resource Name (ARN) of the recommender to use to get
    # recommendations. Provide a recommender ARN if you created a Domain
    # dataset group with a recommender for a domain use case.
    member recommender_arn : ::String, "recommenderArn"

    # The promotions to apply to the recommendation request. A promotion
    # defines additional business rules that apply to a configurable subset
    # of recommended items.
    member promotions : ::Array(AWS::PersonalizeRuntime::Promotion), "promotions"

    # If you enabled metadata in recommendations when you created or updated
    # the campaign or recommender, specify the metadata columns from your
    # Items dataset to include in item recommendations. The map key is
    # `ITEMS` and the value is a list of column names from your Items
    # dataset. The maximum number of columns you can provide is 10.
    #
    # For information about enabling metadata for a campaign, see [Enabling
    # metadata in recommendations for a
    # campaign](https://docs.aws.amazon.com/personalize/latest/dg/campaigns.html#create-campaign-return-metadata).
    # For information about enabling metadata for a recommender, see
    # [Enabling metadata in recommendations for a
    # recommender](https://docs.aws.amazon.com/personalize/latest/dg/creating-recommenders.html#create-recommender-return-metadata).
    member metadata_columns : ::Hash(::String, ::Array(::String)), "metadataColumns"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " campaign_arn="
      @campaign_arn.inspect(io)
      io << ", item_id="
      @item_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", num_results="
      @num_results.inspect(io)
      io << ", context="
      io << "[REDACTED]"
      io << ", filter_arn="
      @filter_arn.inspect(io)
      io << ", filter_values="
      io << "[REDACTED]"
      io << ", recommender_arn="
      @recommender_arn.inspect(io)
      io << ", promotions="
      io << "[REDACTED]"
      io << ", metadata_columns="
      @metadata_columns.inspect(io)
      io << ">"
    end
  end

  class GetRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of recommendations sorted in descending order by prediction
    # score. There can be a maximum of 500 items in the list.
    member item_list : ::Array(AWS::PersonalizeRuntime::PredictedItem), "itemList"

    # The ID of the recommendation.
    member recommendation_id : ::String, "recommendationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " item_list="
      io << "[REDACTED]"
      io << ", recommendation_id="
      @recommendation_id.inspect(io)
      io << ">"
    end
  end

  struct InvalidInputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Provide a valid value for the field or parameter.
  class InvalidInputException < ServiceError
    json_error InvalidInputExceptionPayload, message: message, message_key: "message"
  end

  # An object that identifies an action.
  #
  # The API returns a list of `PredictedAction`s.
  class PredictedAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the recommended action.
    member action_id : ::String, "actionId"

    # The score of the recommended action. For information about action
    # scores, see [How action recommendation scoring
    # works](https://docs.aws.amazon.com/personalize/latest/dg/how-action-recommendation-scoring-works.html).
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # An object that identifies an item.
  #
  # The and APIs return a list of `PredictedItem`s.
  class PredictedItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recommended item ID.
    member item_id : ::String, "itemId"

    # A numeric representation of the model's certainty that the item will
    # be the next user selection. For more information on scoring logic, see
    # how-scores-work.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    # The name of the promotion that included the predicted item.
    member promotion_name : ::String, "promotionName"

    # Metadata about the item from your Items dataset.
    member metadata : ::Hash(::String, ::String), "metadata"

    # If you use User-Personalization-v2, a list of reasons for why the item
    # was included in recommendations. Possible reasons include the
    # following:
    #
    # - Promoted item - Indicates the item was included as part of a
    #   promotion that you applied in your recommendation request.
    # - Exploration - Indicates the item was included with exploration. With
    #   exploration, recommendations include items with less interactions
    #   data or relevance for the user. For more information about
    #   exploration, see
    #   [Exploration](https://docs.aws.amazon.com/personalize/latest/dg/use-case-recipe-features.html#about-exploration).
    # - Popular item - Indicates the item was included as a placeholder
    #   popular item. If you use a filter, depending on how many
    #   recommendations the filter removes, Amazon Personalize might add
    #   placeholder items to meet the `numResults` for your recommendation
    #   request. These items are popular items, based on interactions data,
    #   that satisfy your filter criteria. They don't have a relevance score
    #   for the user.
    member reason : ::Array(::String), "reason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " item_id="
      @item_id.inspect(io)
      io << ", score="
      @score.inspect(io)
      io << ", promotion_name="
      @promotion_name.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ", reason="
      @reason.inspect(io)
      io << ">"
    end
  end

  # Contains information on a promotion. A promotion defines additional
  # business rules that apply to a configurable subset of recommended items.
  class Promotion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the promotion.
    member name : ::String, "name"

    # The percentage of recommended items to apply the promotion to.
    member percent_promoted_items : ::Int32, "percentPromotedItems"

    # The Amazon Resource Name (ARN) of the filter used by the promotion.
    # This filter defines the criteria for promoted items. For more
    # information, see [Promotion
    # filters](https://docs.aws.amazon.com/personalize/latest/dg/promoting-items.html#promotion-filters).
    member filter_arn : ::String, "filterArn"

    # The values to use when promoting items. For each placeholder parameter
    # in your promotion's filter expression, provide the parameter name (in
    # matching case) as a key and the filter value(s) as the corresponding
    # value. Separate multiple values for one parameter with a comma.
    #
    # For filter expressions that use an `INCLUDE` element to include items,
    # you must provide values for all parameters that are defined in the
    # expression. For filters with expressions that use an `EXCLUDE` element
    # to exclude items, you can omit the `filter-values`. In this case,
    # Amazon Personalize doesn't use that portion of the expression to
    # filter recommendations.
    #
    # For more information on creating filters, see [Filtering
    # recommendations and user
    # segments](https://docs.aws.amazon.com/personalize/latest/dg/filter.html).
    member filter_values : ::Hash(::String, ::String), "filterValues"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", percent_promoted_items="
      @percent_promoted_items.inspect(io)
      io << ", filter_arn="
      @filter_arn.inspect(io)
      io << ", filter_values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end
end
