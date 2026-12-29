require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IoTSecureTunneling
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("IoTSecuredTunneling", "api.tunneling.iot", "1.1", config, signing_name: "IoTSecuredTunneling", sdk_id: "IoTSecureTunneling")
    end

    # Closes a tunnel identified by the unique tunnel id. When a
    # `CloseTunnel` 			request is received, we close the WebSocket
    # connections between the client and proxy 			server so no data can be
    # transmitted.
    #
    # Requires permission to access the
    # [CloseTunnel](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    json_operation close_tunnel, "CloseTunnel", ::AWS::IoTSecureTunneling::CloseTunnelRequest, ::AWS::IoTSecureTunneling::CloseTunnelResponse,
      errors: [ResourceNotFoundException]

    # Gets information about a tunnel identified by the unique tunnel id.
    #
    # Requires permission to access the
    # [DescribeTunnel](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    json_operation describe_tunnel, "DescribeTunnel", ::AWS::IoTSecureTunneling::DescribeTunnelRequest, ::AWS::IoTSecureTunneling::DescribeTunnelResponse,
      errors: [ResourceNotFoundException]

    # Lists the tags for the specified resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::IoTSecureTunneling::ListTagsForResourceRequest, ::AWS::IoTSecureTunneling::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException]

    # List all tunnels for an Amazon Web Services account. Tunnels are
    # listed by creation time in 			descending order, newer tunnels will be
    # listed before older tunnels.
    #
    # Requires permission to access the
    # [ListTunnels](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    json_operation list_tunnels, "ListTunnels", ::AWS::IoTSecureTunneling::ListTunnelsRequest, ::AWS::IoTSecureTunneling::ListTunnelsResponse

    # Creates a new tunnel, and returns two client access tokens for clients
    # to use to 			connect to the IoT Secure Tunneling proxy server.
    #
    # Requires permission to access the
    # [OpenTunnel](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    json_operation open_tunnel, "OpenTunnel", ::AWS::IoTSecureTunneling::OpenTunnelRequest, ::AWS::IoTSecureTunneling::OpenTunnelResponse,
      errors: [LimitExceededException],
      traits: {response_contains_sensitive: true}

    # Revokes the current client access token (CAT) and returns new CAT for
    # clients to 			use when reconnecting to secure tunneling to access the
    # same tunnel.
    #
    # Requires permission to access the
    # [RotateTunnelAccessToken](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
    # action.
    #
    # **Note:**
    #
    # Rotating the CAT doesn't extend the tunnel duration. For example, say
    # the tunnel 				duration is 12 hours and the tunnel has already been
    # open for 4 hours. When you 				rotate the access tokens, the new
    # tokens that are generated can only be used for the 				remaining 8
    # hours.
    json_operation rotate_tunnel_access_token, "RotateTunnelAccessToken", ::AWS::IoTSecureTunneling::RotateTunnelAccessTokenRequest, ::AWS::IoTSecureTunneling::RotateTunnelAccessTokenResponse,
      errors: [ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # A resource tag.
    json_operation tag_resource, "TagResource", ::AWS::IoTSecureTunneling::TagResourceRequest, ::AWS::IoTSecureTunneling::TagResourceResponse,
      errors: [ResourceNotFoundException]

    # Removes a tag from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::IoTSecureTunneling::UntagResourceRequest, ::AWS::IoTSecureTunneling::UntagResourceResponse,
      errors: [ResourceNotFoundException]

    def list_tunnels_pages(input : ListTunnelsRequest) : ::Iterator(ListTunnelsResponse)
      Paginators::ListTunnels.new(self, input)
    end

    define_kwargs_overload(:list_tunnels_pages, ListTunnelsRequest, ::Iterator(ListTunnelsResponse))

    def list_tunnels_each_item(input : ListTunnelsRequest) : ::Iterator(TunnelSummary)
      list_tunnels_pages(input).flat_map do |page|
        page.tunnel_summaries || ::Array(TunnelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tunnels_each_item, ListTunnelsRequest, ::Iterator(TunnelSummary))
    OPERATIONS = {
      {name: :close_tunnel, input: CloseTunnelRequest, output: CloseTunnelResponse, kind: :request},
      {name: :describe_tunnel, input: DescribeTunnelRequest, output: DescribeTunnelResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_tunnels, input: ListTunnelsRequest, output: ListTunnelsResponse, kind: :request},
      {name: :open_tunnel, input: OpenTunnelRequest, output: OpenTunnelResponse, kind: :request},
      {name: :rotate_tunnel_access_token, input: RotateTunnelAccessTokenRequest, output: RotateTunnelAccessTokenResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
