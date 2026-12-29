require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PersonalizeEvents
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("personalize-events", config, signing_name: "personalize", sdk_id: "Personalize Events")
    end

    # Records action interaction event data. An *action interaction* event
    # is an interaction between a user and an *action*. For example, a user
    # taking an action, such a enrolling in a membership program or
    # downloading your app.
    #
    # For more information about recording action interactions, see
    # [Recording action interaction
    # events](https://docs.aws.amazon.com/personalize/latest/dg/recording-action-interaction-events.html).
    # For more information about actions in an Actions dataset, see [Actions
    # dataset](https://docs.aws.amazon.com/personalize/latest/dg/actions-datasets.html).
    rest_operation put_action_interactions, "PutActionInteractions", ::AWS::PersonalizeEvents::PutActionInteractionsRequest, nil, "POST", "/action-interactions", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Adds one or more actions to an Actions dataset. For more information
    # see [Importing actions
    # individually](https://docs.aws.amazon.com/personalize/latest/dg/importing-actions.html).
    rest_operation put_actions, "PutActions", ::AWS::PersonalizeEvents::PutActionsRequest, nil, "POST", "/actions", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Records item interaction event data. For more information see
    # [Recording item interaction
    # events](https://docs.aws.amazon.com/personalize/latest/dg/recording-item-interaction-events.html).
    rest_operation put_events, "PutEvents", ::AWS::PersonalizeEvents::PutEventsRequest, nil, "POST", "/events", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [InvalidInputException]

    # Adds one or more items to an Items dataset. For more information see
    # [Importing items
    # individually](https://docs.aws.amazon.com/personalize/latest/dg/importing-items.html).
    rest_operation put_items, "PutItems", ::AWS::PersonalizeEvents::PutItemsRequest, nil, "POST", "/items", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Adds one or more users to a Users dataset. For more information see
    # [Importing users
    # individually](https://docs.aws.amazon.com/personalize/latest/dg/importing-users.html).
    rest_operation put_users, "PutUsers", ::AWS::PersonalizeEvents::PutUsersRequest, nil, "POST", "/users", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    OPERATIONS = {
      {name: :put_action_interactions, input: PutActionInteractionsRequest, output: Nil, kind: :request},
      {name: :put_actions, input: PutActionsRequest, output: Nil, kind: :request},
      {name: :put_events, input: PutEventsRequest, output: Nil, kind: :request},
      {name: :put_items, input: PutItemsRequest, output: Nil, kind: :request},
      {name: :put_users, input: PutUsersRequest, output: Nil, kind: :request},
    }
  end
end
