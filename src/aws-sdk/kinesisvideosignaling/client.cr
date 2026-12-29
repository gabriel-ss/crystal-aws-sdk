require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::KinesisVideoSignaling
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("kinesisvideo", config, sdk_id: "Kinesis Video Signaling")
    end

    # Gets the Interactive Connectivity Establishment (ICE) server
    # configuration information, including URIs, username, and password
    # which can be used to configure the WebRTC connection. The ICE
    # component uses this configuration information to setup the WebRTC
    # connection, including authenticating with the Traversal Using Relays
    # around NAT (TURN) relay server.
    #
    # TURN is a protocol that is used to improve the connectivity of
    # peer-to-peer applications. By providing a cloud-based relay service,
    # TURN ensures that a connection can be established even when one or
    # more peers are incapable of a direct peer-to-peer connection. For more
    # information, see [A REST API For Access To TURN
    # Services](https://tools.ietf.org/html/draft-uberti-rtcweb-turn-rest-00).
    #
    # You can invoke this API to establish a fallback mechanism in case
    # either of the peers is unable to establish a direct peer-to-peer
    # connection over a signaling channel. You must specify either a
    # signaling channel ARN or the client ID in order to invoke this API.
    rest_operation get_ice_server_config, "GetIceServerConfig", ::AWS::KinesisVideoSignaling::GetIceServerConfigRequest, ::AWS::KinesisVideoSignaling::GetIceServerConfigResponse, "POST", "/v1/get-ice-server-config",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException, InvalidClientException, NotAuthorizedException, ResourceNotFoundException, SessionExpiredException]

    # This API allows you to connect WebRTC-enabled devices with Alexa
    # display devices. When invoked, it sends the Alexa Session Description
    # Protocol (SDP) offer to the master peer. The offer is delivered as
    # soon as the master is connected to the specified signaling channel.
    # This API returns the SDP answer from the connected master. If the
    # master is not connected to the signaling channel, redelivery requests
    # are made until the message expires.
    rest_operation send_alexa_offer_to_master, "SendAlexaOfferToMaster", ::AWS::KinesisVideoSignaling::SendAlexaOfferToMasterRequest, ::AWS::KinesisVideoSignaling::SendAlexaOfferToMasterResponse, "POST", "/v1/send-alexa-offer-to-master",
      body: input.to_json, content_type: "application/json",
      errors: [ClientLimitExceededException, InvalidArgumentException, NotAuthorizedException, ResourceNotFoundException]

    OPERATIONS = {
      {name: :get_ice_server_config, input: GetIceServerConfigRequest, output: GetIceServerConfigResponse, kind: :request},
      {name: :send_alexa_offer_to_master, input: SendAlexaOfferToMasterRequest, output: SendAlexaOfferToMasterResponse, kind: :request},
    }
  end
end
