require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ApiGatewayManagementApi
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("execute-api", config, sdk_id: "ApiGatewayManagementApi")
    end

    # Delete the connection with the provided id.
    rest_operation delete_connection, "DeleteConnection", ::AWS::ApiGatewayManagementApi::DeleteConnectionRequest, nil, "DELETE", "/@connections/{ConnectionId}", return_type: Nil, path_shape: "DeleteConnectionRequest",
      errors: [ForbiddenException, GoneException, LimitExceededException]

    # Get information about the connection with the provided id.
    rest_operation get_connection, "GetConnection", ::AWS::ApiGatewayManagementApi::GetConnectionRequest, ::AWS::ApiGatewayManagementApi::GetConnectionResponse, "GET", "/@connections/{ConnectionId}", path_shape: "GetConnectionRequest",
      errors: [ForbiddenException, GoneException, LimitExceededException]

    # Sends the provided data to the specified connection.
    rest_operation post_to_connection, "PostToConnection", ::AWS::ApiGatewayManagementApi::PostToConnectionRequest, nil, "POST", "/@connections/{ConnectionId}", return_type: Nil, path_shape: "PostToConnectionRequest",
      body: input.data, content_type: "application/octet-stream",
      errors: [ForbiddenException, GoneException, LimitExceededException, PayloadTooLargeException]

    OPERATIONS = {
      {name: :delete_connection, input: DeleteConnectionRequest, output: Nil, kind: :request},
      {name: :get_connection, input: GetConnectionRequest, output: GetConnectionResponse, kind: :request},
      {name: :post_to_connection, input: PostToConnectionRequest, output: Nil, kind: :request},
    }
  end
end
