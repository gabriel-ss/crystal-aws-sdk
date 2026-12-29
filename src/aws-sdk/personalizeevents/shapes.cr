require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PersonalizeEvents
  # Represents action metadata added to an Action dataset using the
  # `PutActions` API. For more information see [Importing actions
  # individually](https://docs.aws.amazon.com/personalize/latest/dg/importing-actions.html).
  class Action
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID associated with the action.
    member action_id : ::String, "actionId", required: true

    # A string map of action-specific metadata. Each element in the map
    # consists of a key-value pair. For example, `{"value": "100"}`.
    #
    # The keys use camel case names that match the fields in the schema for
    # the Actions dataset. In the previous example, the `value` matches the
    # 'VALUE' field defined in the Actions schema. For categorical string
    # data, to include multiple categories for a single action, separate
    # each category with a pipe separator (`|`). For example,
    # `\"Deluxe|Premium\"`.
    member properties : ::String, "properties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action_id="
      @action_id.inspect(io)
      io << ", properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents an action interaction event sent using the
  # `PutActionInteractions` API.
  class ActionInteraction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the action the user interacted with. This corresponds to the
    # `ACTION_ID` field of the Action interaction schema.
    member action_id : ::String, "actionId", required: true

    # **Required.**
    # The ID associated with the user's visit. Your application generates a
    # unique `sessionId` when a user first visits your website or uses your
    # application.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The timestamp for when the action interaction event occurred.
    # Timestamps must be in Unix epoch time format, in seconds.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of action interaction event. You can specify `Viewed`,
    # `Taken`, and `Not Taken` event types. For more information about
    # action interaction event type data, see [Event type
    # data](https://docs.aws.amazon.com/personalize/latest/dg/action-interaction-event-type-data.html).
    member event_type : ::String, "eventType", required: true

    # The ID of the user who interacted with the action. This corresponds to
    # the `USER_ID` field of the Action interaction schema.
    member user_id : ::String, "userId"

    # An ID associated with the event. If an event ID is not provided,
    # Amazon Personalize generates a unique ID for the event. An event ID is
    # not used as an input to the model. Amazon Personalize uses the event
    # ID to distinguish unique events. Any subsequent events after the first
    # with the same event ID are not used in model training.
    member event_id : ::String, "eventId"

    # The ID of the list of recommendations that contains the action the
    # user interacted with.
    member recommendation_id : ::String, "recommendationId"

    # A list of action IDs that represents the sequence of actions you have
    # shown the user. For example, `["actionId1", "actionId2",
    # "actionId3"]`. Amazon Personalize doesn't use impressions data from
    # action interaction events. Instead, record multiple events for each
    # action and use the `Viewed` event type.
    member impression : ::Array(::String), "impression"

    # A string map of event-specific data that you might choose to record.
    # For example, if a user takes an action, other than the action ID, you
    # might also send the number of actions taken by the user.
    #
    # Each item in the map consists of a key-value pair. For example,
    #
    # `{"numberOfActions": "12"}`
    #
    # The keys use camel case names that match the fields in the Action
    # interactions schema. In the above example, the `numberOfActions` would
    # match the 'NUMBER_OF_ACTIONS' field defined in the Action interactions
    # schema.
    #
    # The following can't be included as a keyword for properties (case
    # insensitive).
    #
    # - userId
    # - sessionId
    # - eventType
    # - timestamp
    # - recommendationId
    # - impression
    member properties : ::String, "properties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action_id="
      io << "[REDACTED]"
      io << ", session_id="
      @session_id.inspect(io)
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ", event_type="
      @event_type.inspect(io)
      io << ", user_id="
      io << "[REDACTED]"
      io << ", event_id="
      @event_id.inspect(io)
      io << ", recommendation_id="
      @recommendation_id.inspect(io)
      io << ", impression="
      io << "[REDACTED]"
      io << ", properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents item interaction event information sent using the `PutEvents`
  # API.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of event, such as click or download. This property
    # corresponds to the `EVENT_TYPE` field of your Item interactions
    # dataset's schema and depends on the types of events you are tracking.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # The timestamp (in Unix time) on the client side when the event
    # occurred.
    member sent_at : ::Time, "sentAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An ID associated with the event. If an event ID is not provided,
    # Amazon Personalize generates a unique ID for the event. An event ID is
    # not used as an input to the model. Amazon Personalize uses the event
    # ID to distinguish unique events. Any subsequent events after the first
    # with the same event ID are not used in model training.
    member event_id : ::String, "eventId"

    # The event value that corresponds to the `EVENT_VALUE` field of the
    # Item interactions schema.
    member event_value : ::Float32, "eventValue", converter: AWS::JSON::Float32Converter

    # The item ID key that corresponds to the `ITEM_ID` field of the Item
    # interactions dataset's schema.
    member item_id : ::String, "itemId"

    # A string map of event-specific data that you might choose to record.
    # For example, if a user rates a movie on your site, other than movie ID
    # (`itemId`) and rating (`eventValue`) , you might also send the number
    # of movie ratings made by the user.
    #
    # Each item in the map consists of a key-value pair. For example,
    #
    # `{"numberOfRatings": "12"}`
    #
    # The keys use camel case names that match the fields in the Item
    # interactions dataset's schema. In the above example, the
    # `numberOfRatings` would match the 'NUMBER_OF_RATINGS' field defined in
    # the Item interactions dataset's schema.
    #
    # The following can't be included as a keyword for properties (case
    # insensitive).
    #
    # - userId
    # - sessionId
    # - eventType
    # - timestamp
    # - recommendationId
    # - impression
    member properties : ::String, "properties"

    # The ID of the list of recommendations that contains the item the user
    # interacted with. Provide a `recommendationId` to have Amazon
    # Personalize implicitly record the recommendations you show your user
    # as impressions data. Or provide a `recommendationId` if you use a
    # metric attribution to measure the impact of recommendations.
    #
    # For more information on recording impressions data, see [Recording
    # impressions
    # data](https://docs.aws.amazon.com/personalize/latest/dg/recording-events.html#putevents-including-impressions-data).
    # For more information on creating a metric attribution see [Measuring
    # impact of
    # recommendations](https://docs.aws.amazon.com/personalize/latest/dg/measuring-recommendation-impact.html).
    member recommendation_id : ::String, "recommendationId"

    # A list of item IDs that represents the sequence of items you have
    # shown the user. For example, `["itemId1", "itemId2", "itemId3"]`.
    # Provide a list of items to manually record impressions data for an
    # event. For more information on recording impressions data, see
    # [Recording impressions
    # data](https://docs.aws.amazon.com/personalize/latest/dg/recording-events.html#putevents-including-impressions-data).
    member impression : ::Array(::String), "impression"

    # Contains information about the metric attribution associated with an
    # event. For more information about metric attributions, see [Measuring
    # impact of
    # recommendations](https://docs.aws.amazon.com/personalize/latest/dg/measuring-recommendation-impact.html).
    member metric_attribution : AWS::PersonalizeEvents::MetricAttribution, "metricAttribution"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_type="
      io << "[REDACTED]"
      io << ", sent_at="
      io << "[REDACTED]"
      io << ", event_id="
      io << "[REDACTED]"
      io << ", event_value="
      io << "[REDACTED]"
      io << ", item_id="
      io << "[REDACTED]"
      io << ", properties="
      io << "[REDACTED]"
      io << ", recommendation_id="
      io << "[REDACTED]"
      io << ", impression="
      io << "[REDACTED]"
      io << ", metric_attribution="
      io << "[REDACTED]"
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

  # Represents item metadata added to an Items dataset using the `PutItems`
  # API. For more information see [Importing items
  # individually](https://docs.aws.amazon.com/personalize/latest/dg/importing-items.html).
  class Item
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID associated with the item.
    member item_id : ::String, "itemId", required: true

    # A string map of item-specific metadata. Each element in the map
    # consists of a key-value pair. For example, `{"numberOfRatings":
    # "12"}`.
    #
    # The keys use camel case names that match the fields in the schema for
    # the Items dataset. In the previous example, the `numberOfRatings`
    # matches the 'NUMBER_OF_RATINGS' field defined in the Items schema. For
    # categorical string data, to include multiple categories for a single
    # item, separate each category with a pipe separator (`|`). For example,
    # `\"Horror|Action\"`.
    member properties : ::String, "properties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " item_id="
      @item_id.inspect(io)
      io << ", properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a metric attribution associated with an
  # event. For more information about metric attributions, see [Measuring
  # impact of
  # recommendations](https://docs.aws.amazon.com/personalize/latest/dg/measuring-recommendation-impact.html).
  class MetricAttribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source of the event, such as a third party.
    member event_attribution_source : ::String, "eventAttributionSource", required: true

    define_shape_methods
  end

  class PutActionInteractionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of your action interaction event tracker. When you create an
    # Action interactions dataset, Amazon Personalize creates an action
    # interaction event tracker for you. For more information, see [Action
    # interaction event tracker
    # ID](https://docs.aws.amazon.com/personalize/latest/dg/action-interaction-tracker-id.html).
    member tracking_id : ::String, "trackingId", required: true

    # **Required.**
    # A list of action interaction events from the session.
    member action_interactions : ::Array(AWS::PersonalizeEvents::ActionInteraction), "actionInteractions", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tracking_id="
      @tracking_id.inspect(io)
      io << ", action_interactions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Actions dataset you are adding
    # the action or actions to.
    member dataset_arn : ::String, "datasetArn", required: true

    # **Required.**
    # A list of action data.
    member actions : ::Array(AWS::PersonalizeEvents::Action), "actions", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dataset_arn="
      @dataset_arn.inspect(io)
      io << ", actions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tracking ID for the event. The ID is generated by a call to the
    # [CreateEventTracker](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateEventTracker.html)
    # API.
    member tracking_id : ::String, "trackingId", required: true

    # The user associated with the event.
    member user_id : ::String, "userId"

    # **Required.**
    # The session ID associated with the user's visit. Your application
    # generates the sessionId when a user first visits your website or uses
    # your application. Amazon Personalize uses the sessionId to associate
    # events with the user before they log in. For more information, see
    # [Recording item interaction
    # events](https://docs.aws.amazon.com/personalize/latest/dg/recording-item-interaction-events.html).
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # A list of event data from the session.
    member event_list : ::Array(AWS::PersonalizeEvents::Event), "eventList", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tracking_id="
      @tracking_id.inspect(io)
      io << ", user_id="
      io << "[REDACTED]"
      io << ", session_id="
      @session_id.inspect(io)
      io << ", event_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Items dataset you are adding the
    # item or items to.
    member dataset_arn : ::String, "datasetArn", required: true

    # **Required.**
    # A list of item data.
    member items : ::Array(AWS::PersonalizeEvents::Item), "items", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dataset_arn="
      @dataset_arn.inspect(io)
      io << ", items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Users dataset you are adding the
    # user or users to.
    member dataset_arn : ::String, "datasetArn", required: true

    # **Required.**
    # A list of user data.
    member users : ::Array(AWS::PersonalizeEvents::User), "users", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dataset_arn="
      @dataset_arn.inspect(io)
      io << ", users="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource is in use.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Could not find the specified resource.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Represents user metadata added to a Users dataset using the `PutUsers`
  # API. For more information see [Importing users
  # individually](https://docs.aws.amazon.com/personalize/latest/dg/importing-users.html).
  class User
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID associated with the user.
    member user_id : ::String, "userId", required: true

    # A string map of user-specific metadata. Each element in the map
    # consists of a key-value pair. For example, `{"numberOfVideosWatched":
    # "45"}`.
    #
    # The keys use camel case names that match the fields in the schema for
    # the Users dataset. In the previous example, the
    # `numberOfVideosWatched` matches the 'NUMBER_OF_VIDEOS_WATCHED' field
    # defined in the Users schema. For categorical string data, to include
    # multiple categories for a single user, separate each category with a
    # pipe separator (`|`). For example, `\"Member|Frequent shopper\"`.
    member properties : ::String, "properties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", properties="
      io << "[REDACTED]"
      io << ">"
    end
  end
end
