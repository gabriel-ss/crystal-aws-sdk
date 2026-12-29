require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MediaLive
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("medialive", config, sdk_id: "MediaLive")
    end

    # Accept an incoming input device transfer. The ownership of the device
    # will transfer to your AWS account.
    rest_operation accept_input_device_transfer, "AcceptInputDeviceTransfer", ::AWS::MediaLive::AcceptInputDeviceTransferRequest, ::AWS::MediaLive::AcceptInputDeviceTransferResponse, "POST", "/prod/inputDevices/{InputDeviceId}/accept", path_shape: "AcceptInputDeviceTransferRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Starts delete of resources.
    rest_operation batch_delete, "BatchDelete", ::AWS::MediaLive::BatchDeleteRequest, ::AWS::MediaLive::BatchDeleteResponse, "POST", "/prod/batch/delete",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Starts existing resources
    rest_operation batch_start, "BatchStart", ::AWS::MediaLive::BatchStartRequest, ::AWS::MediaLive::BatchStartResponse, "POST", "/prod/batch/start",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Stops running resources
    rest_operation batch_stop, "BatchStop", ::AWS::MediaLive::BatchStopRequest, ::AWS::MediaLive::BatchStopResponse, "POST", "/prod/batch/stop",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Update a channel schedule
    rest_operation batch_update_schedule, "BatchUpdateSchedule", ::AWS::MediaLive::BatchUpdateScheduleRequest, ::AWS::MediaLive::BatchUpdateScheduleResponse, "PUT", "/prod/channels/{ChannelId}/schedule", path_shape: "BatchUpdateScheduleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Cancel an input device transfer that you have requested.
    rest_operation cancel_input_device_transfer, "CancelInputDeviceTransfer", ::AWS::MediaLive::CancelInputDeviceTransferRequest, ::AWS::MediaLive::CancelInputDeviceTransferResponse, "POST", "/prod/inputDevices/{InputDeviceId}/cancel", path_shape: "CancelInputDeviceTransferRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Send a request to claim an AWS Elemental device that you have
    # purchased from a third-party vendor. After the request succeeds, you
    # will own the device.
    rest_operation claim_device, "ClaimDevice", ::AWS::MediaLive::ClaimDeviceRequest, ::AWS::MediaLive::ClaimDeviceResponse, "POST", "/prod/claimDevice",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Creates a new channel
    rest_operation create_channel, "CreateChannel", ::AWS::MediaLive::CreateChannelRequest, ::AWS::MediaLive::CreateChannelResponse, "POST", "/prod/channels",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException, UnprocessableEntityException],
      idempotency_token: true

    # Create a ChannelPlacementGroup in the specified Cluster. As part of
    # the create operation, you specify the Nodes to attach the group
    # to.After you create a ChannelPlacementGroup, you add Channels to the
    # group (you do this by modifying the Channels to add them to a specific
    # group). You now have an association of Channels to
    # ChannelPlacementGroup, and ChannelPlacementGroup to Nodes. This
    # association means that all the Channels in the group are able to run
    # on any of the Nodes associated with the group.
    rest_operation create_channel_placement_group, "CreateChannelPlacementGroup", ::AWS::MediaLive::CreateChannelPlacementGroupRequest, ::AWS::MediaLive::CreateChannelPlacementGroupResponse, "POST", "/prod/clusters/{ClusterId}/channelplacementgroups", path_shape: "CreateChannelPlacementGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException, UnprocessableEntityException],
      idempotency_token: true

    # Creates a cloudwatch alarm template to dynamically generate cloudwatch
    # metric alarms on targeted resource types.
    rest_operation create_cloud_watch_alarm_template, "CreateCloudWatchAlarmTemplate", ::AWS::MediaLive::CreateCloudWatchAlarmTemplateRequest, ::AWS::MediaLive::CreateCloudWatchAlarmTemplateResponse, "POST", "/prod/cloudwatch-alarm-templates",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException],
      idempotency_token: true

    # Creates a cloudwatch alarm template group to group your cloudwatch
    # alarm templates and to attach to signal maps for dynamically creating
    # alarms.
    rest_operation create_cloud_watch_alarm_template_group, "CreateCloudWatchAlarmTemplateGroup", ::AWS::MediaLive::CreateCloudWatchAlarmTemplateGroupRequest, ::AWS::MediaLive::CreateCloudWatchAlarmTemplateGroupResponse, "POST", "/prod/cloudwatch-alarm-template-groups",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException],
      idempotency_token: true

    # Create a new Cluster.
    rest_operation create_cluster, "CreateCluster", ::AWS::MediaLive::CreateClusterRequest, ::AWS::MediaLive::CreateClusterResponse, "POST", "/prod/clusters",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException],
      idempotency_token: true

    # Creates an eventbridge rule template to monitor events and send
    # notifications to your targeted resources.
    rest_operation create_event_bridge_rule_template, "CreateEventBridgeRuleTemplate", ::AWS::MediaLive::CreateEventBridgeRuleTemplateRequest, ::AWS::MediaLive::CreateEventBridgeRuleTemplateResponse, "POST", "/prod/eventbridge-rule-templates",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException],
      idempotency_token: true

    # Creates an eventbridge rule template group to group your eventbridge
    # rule templates and to attach to signal maps for dynamically creating
    # notification rules.
    rest_operation create_event_bridge_rule_template_group, "CreateEventBridgeRuleTemplateGroup", ::AWS::MediaLive::CreateEventBridgeRuleTemplateGroupRequest, ::AWS::MediaLive::CreateEventBridgeRuleTemplateGroupResponse, "POST", "/prod/eventbridge-rule-template-groups",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException],
      idempotency_token: true

    # Create an input
    rest_operation create_input, "CreateInput", ::AWS::MediaLive::CreateInputRequest, ::AWS::MediaLive::CreateInputResponse, "POST", "/prod/inputs",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException],
      idempotency_token: true

    # Creates a Input Security Group
    rest_operation create_input_security_group, "CreateInputSecurityGroup", ::AWS::MediaLive::CreateInputSecurityGroupRequest, ::AWS::MediaLive::CreateInputSecurityGroupResponse, "POST", "/prod/inputSecurityGroups",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # Create a new multiplex.
    rest_operation create_multiplex, "CreateMultiplex", ::AWS::MediaLive::CreateMultiplexRequest, ::AWS::MediaLive::CreateMultiplexResponse, "POST", "/prod/multiplexes",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException, UnprocessableEntityException],
      idempotency_token: true

    # Create a new program in the multiplex.
    rest_operation create_multiplex_program, "CreateMultiplexProgram", ::AWS::MediaLive::CreateMultiplexProgramRequest, ::AWS::MediaLive::CreateMultiplexProgramResponse, "POST", "/prod/multiplexes/{MultiplexId}/programs", path_shape: "CreateMultiplexProgramRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException, UnprocessableEntityException],
      idempotency_token: true

    # Create as many Networks as you need. You will associate one or more
    # Clusters with each Network.Each Network provides MediaLive Anywhere
    # with required information about the network in your organization that
    # you are using for video encoding using MediaLive.
    rest_operation create_network, "CreateNetwork", ::AWS::MediaLive::CreateNetworkRequest, ::AWS::MediaLive::CreateNetworkResponse, "POST", "/prod/networks",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException],
      idempotency_token: true

    # Create a Node in the specified Cluster. You can also create Nodes
    # using the CreateNodeRegistrationScript. Note that you can't move a
    # Node to another Cluster.
    rest_operation create_node, "CreateNode", ::AWS::MediaLive::CreateNodeRequest, ::AWS::MediaLive::CreateNodeResponse, "POST", "/prod/clusters/{ClusterId}/nodes", path_shape: "CreateNodeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException, UnprocessableEntityException],
      idempotency_token: true

    # Create the Register Node script for all the nodes intended for a
    # specific Cluster. You will then run the script on each hardware unit
    # that is intended for that Cluster. The script creates a Node in the
    # specified Cluster. It then binds the Node to this hardware unit, and
    # activates the node hardware for use with MediaLive Anywhere.
    rest_operation create_node_registration_script, "CreateNodeRegistrationScript", ::AWS::MediaLive::CreateNodeRegistrationScriptRequest, ::AWS::MediaLive::CreateNodeRegistrationScriptResponse, "POST", "/prod/clusters/{ClusterId}/nodeRegistrationScript", path_shape: "CreateNodeRegistrationScriptRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException],
      idempotency_token: true

    # Create a partner input
    rest_operation create_partner_input, "CreatePartnerInput", ::AWS::MediaLive::CreatePartnerInputRequest, ::AWS::MediaLive::CreatePartnerInputResponse, "POST", "/prod/inputs/{InputId}/partners", path_shape: "CreatePartnerInputRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException],
      idempotency_token: true

    # Create an SdiSource for each video source that uses the SDI protocol.
    # You will reference the SdiSource when you create an SDI input in
    # MediaLive. You will also reference it in an SdiSourceMapping, in order
    # to create a connection between the logical SdiSource and the physical
    # SDI card and port that the physical SDI source uses.
    rest_operation create_sdi_source, "CreateSdiSource", ::AWS::MediaLive::CreateSdiSourceRequest, ::AWS::MediaLive::CreateSdiSourceResponse, "POST", "/prod/sdiSources",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException],
      idempotency_token: true

    # Initiates the creation of a new signal map. Will discover a new
    # mediaResourceMap based on the provided discoveryEntryPointArn.
    rest_operation create_signal_map, "CreateSignalMap", ::AWS::MediaLive::CreateSignalMapRequest, ::AWS::MediaLive::CreateSignalMapResponse, "POST", "/prod/signal-maps",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException],
      idempotency_token: true

    # Create tags for a resource
    rest_operation create_tags, "CreateTags", ::AWS::MediaLive::CreateTagsRequest, nil, "POST", "/prod/tags/{ResourceArn}", return_type: Nil, path_shape: "CreateTagsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Starts deletion of channel. The associated outputs are also deleted.
    rest_operation delete_channel, "DeleteChannel", ::AWS::MediaLive::DeleteChannelRequest, ::AWS::MediaLive::DeleteChannelResponse, "DELETE", "/prod/channels/{ChannelId}", path_shape: "DeleteChannelRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Delete the specified ChannelPlacementGroup that exists in the
    # specified Cluster.
    rest_operation delete_channel_placement_group, "DeleteChannelPlacementGroup", ::AWS::MediaLive::DeleteChannelPlacementGroupRequest, ::AWS::MediaLive::DeleteChannelPlacementGroupResponse, "DELETE", "/prod/clusters/{ClusterId}/channelplacementgroups/{ChannelPlacementGroupId}", path_shape: "DeleteChannelPlacementGroupRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes a cloudwatch alarm template.
    rest_operation delete_cloud_watch_alarm_template, "DeleteCloudWatchAlarmTemplate", ::AWS::MediaLive::DeleteCloudWatchAlarmTemplateRequest, nil, "DELETE", "/prod/cloudwatch-alarm-templates/{Identifier}", return_type: Nil, path_shape: "DeleteCloudWatchAlarmTemplateRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes a cloudwatch alarm template group. You must detach this group
    # from all signal maps and ensure its existing templates are moved to
    # another group or deleted.
    rest_operation delete_cloud_watch_alarm_template_group, "DeleteCloudWatchAlarmTemplateGroup", ::AWS::MediaLive::DeleteCloudWatchAlarmTemplateGroupRequest, nil, "DELETE", "/prod/cloudwatch-alarm-template-groups/{Identifier}", return_type: Nil, path_shape: "DeleteCloudWatchAlarmTemplateGroupRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Delete a Cluster. The Cluster must be idle.
    rest_operation delete_cluster, "DeleteCluster", ::AWS::MediaLive::DeleteClusterRequest, ::AWS::MediaLive::DeleteClusterResponse, "DELETE", "/prod/clusters/{ClusterId}", path_shape: "DeleteClusterRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes an eventbridge rule template.
    rest_operation delete_event_bridge_rule_template, "DeleteEventBridgeRuleTemplate", ::AWS::MediaLive::DeleteEventBridgeRuleTemplateRequest, nil, "DELETE", "/prod/eventbridge-rule-templates/{Identifier}", return_type: Nil, path_shape: "DeleteEventBridgeRuleTemplateRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes an eventbridge rule template group. You must detach this group
    # from all signal maps and ensure its existing templates are moved to
    # another group or deleted.
    rest_operation delete_event_bridge_rule_template_group, "DeleteEventBridgeRuleTemplateGroup", ::AWS::MediaLive::DeleteEventBridgeRuleTemplateGroupRequest, nil, "DELETE", "/prod/eventbridge-rule-template-groups/{Identifier}", return_type: Nil, path_shape: "DeleteEventBridgeRuleTemplateGroupRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes the input end point
    rest_operation delete_input, "DeleteInput", ::AWS::MediaLive::DeleteInputRequest, ::AWS::MediaLive::DeleteInputResponse, "DELETE", "/prod/inputs/{InputId}", path_shape: "DeleteInputRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes an Input Security Group
    rest_operation delete_input_security_group, "DeleteInputSecurityGroup", ::AWS::MediaLive::DeleteInputSecurityGroupRequest, ::AWS::MediaLive::DeleteInputSecurityGroupResponse, "DELETE", "/prod/inputSecurityGroups/{InputSecurityGroupId}", path_shape: "DeleteInputSecurityGroupRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Delete a multiplex. The multiplex must be idle.
    rest_operation delete_multiplex, "DeleteMultiplex", ::AWS::MediaLive::DeleteMultiplexRequest, ::AWS::MediaLive::DeleteMultiplexResponse, "DELETE", "/prod/multiplexes/{MultiplexId}", path_shape: "DeleteMultiplexRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Delete a program from a multiplex.
    rest_operation delete_multiplex_program, "DeleteMultiplexProgram", ::AWS::MediaLive::DeleteMultiplexProgramRequest, ::AWS::MediaLive::DeleteMultiplexProgramResponse, "DELETE", "/prod/multiplexes/{MultiplexId}/programs/{ProgramName}", path_shape: "DeleteMultiplexProgramRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Delete a Network. The Network must have no resources associated with
    # it.
    rest_operation delete_network, "DeleteNetwork", ::AWS::MediaLive::DeleteNetworkRequest, ::AWS::MediaLive::DeleteNetworkResponse, "DELETE", "/prod/networks/{NetworkId}", path_shape: "DeleteNetworkRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Delete a Node. The Node must be IDLE.
    rest_operation delete_node, "DeleteNode", ::AWS::MediaLive::DeleteNodeRequest, ::AWS::MediaLive::DeleteNodeResponse, "DELETE", "/prod/clusters/{ClusterId}/nodes/{NodeId}", path_shape: "DeleteNodeRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Delete an expired reservation, or cancel an active reservation during
    # the calendar month (UTC) in which you purchased it. You can't cancel
    # an active reservation that you purchased in an earlier month,
    # including one that renewed automatically. You also can't cancel an
    # active reservation during the last hour of the month, from 23:00 UTC
    # on the last day of the month.
    rest_operation delete_reservation, "DeleteReservation", ::AWS::MediaLive::DeleteReservationRequest, ::AWS::MediaLive::DeleteReservationResponse, "DELETE", "/prod/reservations/{ReservationId}", path_shape: "DeleteReservationRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Delete all schedule actions on a channel.
    rest_operation delete_schedule, "DeleteSchedule", ::AWS::MediaLive::DeleteScheduleRequest, ::AWS::MediaLive::DeleteScheduleResponse, "DELETE", "/prod/channels/{ChannelId}/schedule", path_shape: "DeleteScheduleRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Delete an SdiSource. The SdiSource must not be part of any
    # SidSourceMapping and must not be attached to any input.
    rest_operation delete_sdi_source, "DeleteSdiSource", ::AWS::MediaLive::DeleteSdiSourceRequest, ::AWS::MediaLive::DeleteSdiSourceResponse, "DELETE", "/prod/sdiSources/{SdiSourceId}", path_shape: "DeleteSdiSourceRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes the specified signal map.
    rest_operation delete_signal_map, "DeleteSignalMap", ::AWS::MediaLive::DeleteSignalMapRequest, nil, "DELETE", "/prod/signal-maps/{Identifier}", return_type: Nil, path_shape: "DeleteSignalMapRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Removes tags for a resource
    rest_operation delete_tags, "DeleteTags", ::AWS::MediaLive::DeleteTagsRequest, nil, "DELETE", "/prod/tags/{ResourceArn}", return_type: Nil, path_shape: "DeleteTagsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Describe account configuration
    rest_operation describe_account_configuration, "DescribeAccountConfiguration", ::AWS::MediaLive::DescribeAccountConfigurationRequest, ::AWS::MediaLive::DescribeAccountConfigurationResponse, "GET", "/prod/accountConfiguration",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # Gets details about a channel
    rest_operation describe_channel, "DescribeChannel", ::AWS::MediaLive::DescribeChannelRequest, ::AWS::MediaLive::DescribeChannelResponse, "GET", "/prod/channels/{ChannelId}", path_shape: "DescribeChannelRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Get details about a ChannelPlacementGroup.
    rest_operation describe_channel_placement_group, "DescribeChannelPlacementGroup", ::AWS::MediaLive::DescribeChannelPlacementGroupRequest, ::AWS::MediaLive::DescribeChannelPlacementGroupResponse, "GET", "/prod/clusters/{ClusterId}/channelplacementgroups/{ChannelPlacementGroupId}", path_shape: "DescribeChannelPlacementGroupRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Get details about a Cluster.
    rest_operation describe_cluster, "DescribeCluster", ::AWS::MediaLive::DescribeClusterRequest, ::AWS::MediaLive::DescribeClusterResponse, "GET", "/prod/clusters/{ClusterId}", path_shape: "DescribeClusterRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Produces details about an input
    rest_operation describe_input, "DescribeInput", ::AWS::MediaLive::DescribeInputRequest, ::AWS::MediaLive::DescribeInputResponse, "GET", "/prod/inputs/{InputId}", path_shape: "DescribeInputRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets the details for the input device
    rest_operation describe_input_device, "DescribeInputDevice", ::AWS::MediaLive::DescribeInputDeviceRequest, ::AWS::MediaLive::DescribeInputDeviceResponse, "GET", "/prod/inputDevices/{InputDeviceId}", path_shape: "DescribeInputDeviceRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Get the latest thumbnail data for the input device.
    def describe_input_device_thumbnail(input : DescribeInputDeviceThumbnailRequest, &__user_block : DescribeInputDeviceThumbnailResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/prod/inputDevices/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.input_device_id, "DescribeInputDeviceThumbnailRequest", "input_device_id"))), "/thumbnailData"}.join("")
      headers = input.make_headers
      body = nil
      stream_exec("GET", path, "DescribeInputDeviceThumbnail", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::MediaLive::Client::EndpointParams.new, static_endpoint_params: ::AWS::MediaLive::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(DescribeInputDeviceThumbnailResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "BadGatewayException"          then raise BadGatewayException.from_response(__response, __err_body)
          when "BadRequestException"          then raise BadRequestException.from_response(__response, __err_body)
          when "ForbiddenException"           then raise ForbiddenException.from_response(__response, __err_body)
          when "GatewayTimeoutException"      then raise GatewayTimeoutException.from_response(__response, __err_body)
          when "InternalServerErrorException" then raise InternalServerErrorException.from_response(__response, __err_body)
          when "NotFoundException"            then raise NotFoundException.from_response(__response, __err_body)
          when "TooManyRequestsException"     then raise TooManyRequestsException.from_response(__response, __err_body)
          else                                     raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:describe_input_device_thumbnail, ::AWS::MediaLive::DescribeInputDeviceThumbnailRequest, ::AWS::MediaLive::DescribeInputDeviceThumbnailResponse)

    def describe_input_device_thumbnail(input : DescribeInputDeviceThumbnailRequest) : DescribeInputDeviceThumbnailResponse
      input.validate! if @config.validate_input?
      path = {"/prod/inputDevices/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.input_device_id, "DescribeInputDeviceThumbnailRequest", "input_device_id"))), "/thumbnailData"}.join("")
      headers = input.make_headers
      body = nil
      __captured : DescribeInputDeviceThumbnailResponse? = nil
      stream_exec("GET", path, "DescribeInputDeviceThumbnail", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::MediaLive::Client::EndpointParams.new, static_endpoint_params: ::AWS::MediaLive::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = DescribeInputDeviceThumbnailResponse.from_streaming_response(__response)
          if __body = __resp.body
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.body = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "BadGatewayException"          then raise BadGatewayException.from_response(__response, __err_body)
          when "BadRequestException"          then raise BadRequestException.from_response(__response, __err_body)
          when "ForbiddenException"           then raise ForbiddenException.from_response(__response, __err_body)
          when "GatewayTimeoutException"      then raise GatewayTimeoutException.from_response(__response, __err_body)
          when "InternalServerErrorException" then raise InternalServerErrorException.from_response(__response, __err_body)
          when "NotFoundException"            then raise NotFoundException.from_response(__response, __err_body)
          when "TooManyRequestsException"     then raise TooManyRequestsException.from_response(__response, __err_body)
          else                                     raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:describe_input_device_thumbnail, ::AWS::MediaLive::DescribeInputDeviceThumbnailRequest, ::AWS::MediaLive::DescribeInputDeviceThumbnailResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _describe_input_device_thumbnail_request_parts(input : DescribeInputDeviceThumbnailRequest) : ::AWS::PreparedRequest(::AWS::MediaLive::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/prod/inputDevices/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.input_device_id, "DescribeInputDeviceThumbnailRequest", "input_device_id"))), "/thumbnailData"}.join("")
      ::AWS::PreparedRequest(::AWS::MediaLive::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "DescribeInputDeviceThumbnail",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::MediaLive::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Produces a summary of an Input Security Group
    rest_operation describe_input_security_group, "DescribeInputSecurityGroup", ::AWS::MediaLive::DescribeInputSecurityGroupRequest, ::AWS::MediaLive::DescribeInputSecurityGroupResponse, "GET", "/prod/inputSecurityGroups/{InputSecurityGroupId}", path_shape: "DescribeInputSecurityGroupRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets details about a multiplex.
    rest_operation describe_multiplex, "DescribeMultiplex", ::AWS::MediaLive::DescribeMultiplexRequest, ::AWS::MediaLive::DescribeMultiplexResponse, "GET", "/prod/multiplexes/{MultiplexId}", path_shape: "DescribeMultiplexRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Get the details for a program in a multiplex.
    rest_operation describe_multiplex_program, "DescribeMultiplexProgram", ::AWS::MediaLive::DescribeMultiplexProgramRequest, ::AWS::MediaLive::DescribeMultiplexProgramResponse, "GET", "/prod/multiplexes/{MultiplexId}/programs/{ProgramName}", path_shape: "DescribeMultiplexProgramRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Get details about a Network.
    rest_operation describe_network, "DescribeNetwork", ::AWS::MediaLive::DescribeNetworkRequest, ::AWS::MediaLive::DescribeNetworkResponse, "GET", "/prod/networks/{NetworkId}", path_shape: "DescribeNetworkRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Get details about a Node in the specified Cluster.
    rest_operation describe_node, "DescribeNode", ::AWS::MediaLive::DescribeNodeRequest, ::AWS::MediaLive::DescribeNodeResponse, "GET", "/prod/clusters/{ClusterId}/nodes/{NodeId}", path_shape: "DescribeNodeRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Get details for an offering.
    rest_operation describe_offering, "DescribeOffering", ::AWS::MediaLive::DescribeOfferingRequest, ::AWS::MediaLive::DescribeOfferingResponse, "GET", "/prod/offerings/{OfferingId}", path_shape: "DescribeOfferingRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Get details for a reservation.
    rest_operation describe_reservation, "DescribeReservation", ::AWS::MediaLive::DescribeReservationRequest, ::AWS::MediaLive::DescribeReservationResponse, "GET", "/prod/reservations/{ReservationId}", path_shape: "DescribeReservationRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Get a channel schedule
    rest_operation describe_schedule, "DescribeSchedule", ::AWS::MediaLive::DescribeScheduleRequest, ::AWS::MediaLive::DescribeScheduleResponse, "GET", "/prod/channels/{ChannelId}/schedule", path_shape: "DescribeScheduleRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets details about a SdiSource.
    rest_operation describe_sdi_source, "DescribeSdiSource", ::AWS::MediaLive::DescribeSdiSourceRequest, ::AWS::MediaLive::DescribeSdiSourceResponse, "GET", "/prod/sdiSources/{SdiSourceId}", path_shape: "DescribeSdiSourceRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Describe the latest thumbnails data.
    rest_operation describe_thumbnails, "DescribeThumbnails", ::AWS::MediaLive::DescribeThumbnailsRequest, ::AWS::MediaLive::DescribeThumbnailsResponse, "GET", "/prod/channels/{ChannelId}/thumbnails", path_shape: "DescribeThumbnailsRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the specified cloudwatch alarm template.
    rest_operation get_cloud_watch_alarm_template, "GetCloudWatchAlarmTemplate", ::AWS::MediaLive::GetCloudWatchAlarmTemplateRequest, ::AWS::MediaLive::GetCloudWatchAlarmTemplateResponse, "GET", "/prod/cloudwatch-alarm-templates/{Identifier}", path_shape: "GetCloudWatchAlarmTemplateRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the specified cloudwatch alarm template group.
    rest_operation get_cloud_watch_alarm_template_group, "GetCloudWatchAlarmTemplateGroup", ::AWS::MediaLive::GetCloudWatchAlarmTemplateGroupRequest, ::AWS::MediaLive::GetCloudWatchAlarmTemplateGroupResponse, "GET", "/prod/cloudwatch-alarm-template-groups/{Identifier}", path_shape: "GetCloudWatchAlarmTemplateGroupRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the specified eventbridge rule template.
    rest_operation get_event_bridge_rule_template, "GetEventBridgeRuleTemplate", ::AWS::MediaLive::GetEventBridgeRuleTemplateRequest, ::AWS::MediaLive::GetEventBridgeRuleTemplateResponse, "GET", "/prod/eventbridge-rule-templates/{Identifier}", path_shape: "GetEventBridgeRuleTemplateRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the specified eventbridge rule template group.
    rest_operation get_event_bridge_rule_template_group, "GetEventBridgeRuleTemplateGroup", ::AWS::MediaLive::GetEventBridgeRuleTemplateGroupRequest, ::AWS::MediaLive::GetEventBridgeRuleTemplateGroupResponse, "GET", "/prod/eventbridge-rule-template-groups/{Identifier}", path_shape: "GetEventBridgeRuleTemplateGroupRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the specified signal map.
    rest_operation get_signal_map, "GetSignalMap", ::AWS::MediaLive::GetSignalMapRequest, ::AWS::MediaLive::GetSignalMapResponse, "GET", "/prod/signal-maps/{Identifier}", path_shape: "GetSignalMapRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # List the alerts for a channel with optional filtering based on alert
    # state.
    rest_operation list_alerts, "ListAlerts", ::AWS::MediaLive::ListAlertsRequest, ::AWS::MediaLive::ListAlertsResponse, "GET", "/prod/channels/{ChannelId}/alerts", path_shape: "ListAlertsRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieve the list of ChannelPlacementGroups in the specified Cluster.
    rest_operation list_channel_placement_groups, "ListChannelPlacementGroups", ::AWS::MediaLive::ListChannelPlacementGroupsRequest, ::AWS::MediaLive::ListChannelPlacementGroupsResponse, "GET", "/prod/clusters/{ClusterId}/channelplacementgroups", path_shape: "ListChannelPlacementGroupsRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # Produces list of channels that have been created
    rest_operation list_channels, "ListChannels", ::AWS::MediaLive::ListChannelsRequest, ::AWS::MediaLive::ListChannelsResponse, "GET", "/prod/channels",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # Lists cloudwatch alarm template groups.
    rest_operation list_cloud_watch_alarm_template_groups, "ListCloudWatchAlarmTemplateGroups", ::AWS::MediaLive::ListCloudWatchAlarmTemplateGroupsRequest, ::AWS::MediaLive::ListCloudWatchAlarmTemplateGroupsResponse, "GET", "/prod/cloudwatch-alarm-template-groups",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Lists cloudwatch alarm templates.
    rest_operation list_cloud_watch_alarm_templates, "ListCloudWatchAlarmTemplates", ::AWS::MediaLive::ListCloudWatchAlarmTemplatesRequest, ::AWS::MediaLive::ListCloudWatchAlarmTemplatesResponse, "GET", "/prod/cloudwatch-alarm-templates",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # List the alerts for a cluster with optional filtering based on alert
    # state.
    rest_operation list_cluster_alerts, "ListClusterAlerts", ::AWS::MediaLive::ListClusterAlertsRequest, ::AWS::MediaLive::ListClusterAlertsResponse, "GET", "/prod/clusters/{ClusterId}/alerts", path_shape: "ListClusterAlertsRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieve the list of Clusters.
    rest_operation list_clusters, "ListClusters", ::AWS::MediaLive::ListClustersRequest, ::AWS::MediaLive::ListClustersResponse, "GET", "/prod/clusters",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # Lists eventbridge rule template groups.
    rest_operation list_event_bridge_rule_template_groups, "ListEventBridgeRuleTemplateGroups", ::AWS::MediaLive::ListEventBridgeRuleTemplateGroupsRequest, ::AWS::MediaLive::ListEventBridgeRuleTemplateGroupsResponse, "GET", "/prod/eventbridge-rule-template-groups",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Lists eventbridge rule templates.
    rest_operation list_event_bridge_rule_templates, "ListEventBridgeRuleTemplates", ::AWS::MediaLive::ListEventBridgeRuleTemplatesRequest, ::AWS::MediaLive::ListEventBridgeRuleTemplatesResponse, "GET", "/prod/eventbridge-rule-templates",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # List input devices
    rest_operation list_input_devices, "ListInputDevices", ::AWS::MediaLive::ListInputDevicesRequest, ::AWS::MediaLive::ListInputDevicesResponse, "GET", "/prod/inputDevices",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # List input devices that are currently being transferred. List input
    # devices that you are transferring from your AWS account or input
    # devices that another AWS account is transferring to you.
    rest_operation list_input_device_transfers, "ListInputDeviceTransfers", ::AWS::MediaLive::ListInputDeviceTransfersRequest, ::AWS::MediaLive::ListInputDeviceTransfersResponse, "GET", "/prod/inputDeviceTransfers",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException, UnprocessableEntityException]

    # Produces list of inputs that have been created
    rest_operation list_inputs, "ListInputs", ::AWS::MediaLive::ListInputsRequest, ::AWS::MediaLive::ListInputsResponse, "GET", "/prod/inputs",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # Produces a list of Input Security Groups for an account
    rest_operation list_input_security_groups, "ListInputSecurityGroups", ::AWS::MediaLive::ListInputSecurityGroupsRequest, ::AWS::MediaLive::ListInputSecurityGroupsResponse, "GET", "/prod/inputSecurityGroups",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # List the alerts for a multiplex with optional filtering based on alert
    # state.
    rest_operation list_multiplex_alerts, "ListMultiplexAlerts", ::AWS::MediaLive::ListMultiplexAlertsRequest, ::AWS::MediaLive::ListMultiplexAlertsResponse, "GET", "/prod/multiplexes/{MultiplexId}/alerts", path_shape: "ListMultiplexAlertsRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieve a list of the existing multiplexes.
    rest_operation list_multiplexes, "ListMultiplexes", ::AWS::MediaLive::ListMultiplexesRequest, ::AWS::MediaLive::ListMultiplexesResponse, "GET", "/prod/multiplexes",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # List the programs that currently exist for a specific multiplex.
    rest_operation list_multiplex_programs, "ListMultiplexPrograms", ::AWS::MediaLive::ListMultiplexProgramsRequest, ::AWS::MediaLive::ListMultiplexProgramsResponse, "GET", "/prod/multiplexes/{MultiplexId}/programs", path_shape: "ListMultiplexProgramsRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieve the list of Networks.
    rest_operation list_networks, "ListNetworks", ::AWS::MediaLive::ListNetworksRequest, ::AWS::MediaLive::ListNetworksResponse, "GET", "/prod/networks",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # Retrieve the list of Nodes.
    rest_operation list_nodes, "ListNodes", ::AWS::MediaLive::ListNodesRequest, ::AWS::MediaLive::ListNodesResponse, "GET", "/prod/clusters/{ClusterId}/nodes", path_shape: "ListNodesRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # List offerings available for purchase.
    rest_operation list_offerings, "ListOfferings", ::AWS::MediaLive::ListOfferingsRequest, ::AWS::MediaLive::ListOfferingsResponse, "GET", "/prod/offerings",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # List purchased reservations.
    rest_operation list_reservations, "ListReservations", ::AWS::MediaLive::ListReservationsRequest, ::AWS::MediaLive::ListReservationsResponse, "GET", "/prod/reservations",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # List all the SdiSources in the AWS account.
    rest_operation list_sdi_sources, "ListSdiSources", ::AWS::MediaLive::ListSdiSourcesRequest, ::AWS::MediaLive::ListSdiSourcesResponse, "GET", "/prod/sdiSources",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # Lists signal maps.
    rest_operation list_signal_maps, "ListSignalMaps", ::AWS::MediaLive::ListSignalMapsRequest, ::AWS::MediaLive::ListSignalMapsResponse, "GET", "/prod/signal-maps",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Produces list of tags that have been created for a resource
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MediaLive::ListTagsForResourceRequest, ::AWS::MediaLive::ListTagsForResourceResponse, "GET", "/prod/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Retrieves an array of all the encoder engine versions that are
    # available in this AWS account.
    rest_operation list_versions, "ListVersions", ::AWS::MediaLive::ListVersionsRequest, ::AWS::MediaLive::ListVersionsResponse, "GET", "/prod/versions",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Purchase an offering and create a reservation.
    rest_operation purchase_offering, "PurchaseOffering", ::AWS::MediaLive::PurchaseOfferingRequest, ::AWS::MediaLive::PurchaseOfferingResponse, "POST", "/prod/offerings/{OfferingId}/purchase", path_shape: "PurchaseOfferingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException],
      idempotency_token: true

    # Send a reboot command to the specified input device. The device will
    # begin rebooting within a few seconds of sending the command. When the
    # reboot is complete, the device’s connection status will change to
    # connected.
    rest_operation reboot_input_device, "RebootInputDevice", ::AWS::MediaLive::RebootInputDeviceRequest, ::AWS::MediaLive::RebootInputDeviceResponse, "POST", "/prod/inputDevices/{InputDeviceId}/reboot", path_shape: "RebootInputDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Reject the transfer of the specified input device to your AWS account.
    rest_operation reject_input_device_transfer, "RejectInputDeviceTransfer", ::AWS::MediaLive::RejectInputDeviceTransferRequest, ::AWS::MediaLive::RejectInputDeviceTransferResponse, "POST", "/prod/inputDevices/{InputDeviceId}/reject", path_shape: "RejectInputDeviceTransferRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Restart pipelines in one channel that is currently running.
    rest_operation restart_channel_pipelines, "RestartChannelPipelines", ::AWS::MediaLive::RestartChannelPipelinesRequest, ::AWS::MediaLive::RestartChannelPipelinesResponse, "POST", "/prod/channels/{ChannelId}/restartChannelPipelines", path_shape: "RestartChannelPipelinesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Starts an existing channel
    rest_operation start_channel, "StartChannel", ::AWS::MediaLive::StartChannelRequest, ::AWS::MediaLive::StartChannelResponse, "POST", "/prod/channels/{ChannelId}/start", path_shape: "StartChannelRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Initiates a deployment to delete the monitor of the specified signal
    # map.
    rest_operation start_delete_monitor_deployment, "StartDeleteMonitorDeployment", ::AWS::MediaLive::StartDeleteMonitorDeploymentRequest, ::AWS::MediaLive::StartDeleteMonitorDeploymentResponse, "DELETE", "/prod/signal-maps/{Identifier}/monitor-deployment", path_shape: "StartDeleteMonitorDeploymentRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Start an input device that is attached to a MediaConnect flow. (There
    # is no need to start a device that is attached to a MediaLive input;
    # MediaLive starts the device when the channel starts.)
    rest_operation start_input_device, "StartInputDevice", ::AWS::MediaLive::StartInputDeviceRequest, ::AWS::MediaLive::StartInputDeviceResponse, "POST", "/prod/inputDevices/{InputDeviceId}/start", path_shape: "StartInputDeviceRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Start a maintenance window for the specified input device. Starting a
    # maintenance window will give the device up to two hours to install
    # software. If the device was streaming prior to the maintenance, it
    # will resume streaming when the software is fully installed. Devices
    # automatically install updates while they are powered on and their
    # MediaLive channels are stopped. A maintenance window allows you to
    # update a device without having to stop MediaLive channels that use the
    # device. The device must remain powered on and connected to the
    # internet for the duration of the maintenance.
    rest_operation start_input_device_maintenance_window, "StartInputDeviceMaintenanceWindow", ::AWS::MediaLive::StartInputDeviceMaintenanceWindowRequest, ::AWS::MediaLive::StartInputDeviceMaintenanceWindowResponse, "POST", "/prod/inputDevices/{InputDeviceId}/startInputDeviceMaintenanceWindow", path_shape: "StartInputDeviceMaintenanceWindowRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Initiates a deployment to deploy the latest monitor of the specified
    # signal map.
    rest_operation start_monitor_deployment, "StartMonitorDeployment", ::AWS::MediaLive::StartMonitorDeploymentRequest, ::AWS::MediaLive::StartMonitorDeploymentResponse, "POST", "/prod/signal-maps/{Identifier}/monitor-deployment", path_shape: "StartMonitorDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Start (run) the multiplex. Starting the multiplex does not start the
    # channels. You must explicitly start each channel.
    rest_operation start_multiplex, "StartMultiplex", ::AWS::MediaLive::StartMultiplexRequest, ::AWS::MediaLive::StartMultiplexResponse, "POST", "/prod/multiplexes/{MultiplexId}/start", path_shape: "StartMultiplexRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Initiates an update for the specified signal map. Will discover a new
    # signal map if a changed discoveryEntryPointArn is provided.
    rest_operation start_update_signal_map, "StartUpdateSignalMap", ::AWS::MediaLive::StartUpdateSignalMapRequest, ::AWS::MediaLive::StartUpdateSignalMapResponse, "PATCH", "/prod/signal-maps/{Identifier}", path_shape: "StartUpdateSignalMapRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Stops a running channel
    rest_operation stop_channel, "StopChannel", ::AWS::MediaLive::StopChannelRequest, ::AWS::MediaLive::StopChannelResponse, "POST", "/prod/channels/{ChannelId}/stop", path_shape: "StopChannelRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Stop an input device that is attached to a MediaConnect flow. (There
    # is no need to stop a device that is attached to a MediaLive input;
    # MediaLive automatically stops the device when the channel stops.)
    rest_operation stop_input_device, "StopInputDevice", ::AWS::MediaLive::StopInputDeviceRequest, ::AWS::MediaLive::StopInputDeviceResponse, "POST", "/prod/inputDevices/{InputDeviceId}/stop", path_shape: "StopInputDeviceRequest",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Stops a running multiplex. If the multiplex isn't running, this action
    # has no effect.
    rest_operation stop_multiplex, "StopMultiplex", ::AWS::MediaLive::StopMultiplexRequest, ::AWS::MediaLive::StopMultiplexResponse, "POST", "/prod/multiplexes/{MultiplexId}/stop", path_shape: "StopMultiplexRequest",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Start an input device transfer to another AWS account. After you make
    # the request, the other account must accept or reject the transfer.
    rest_operation transfer_input_device, "TransferInputDevice", ::AWS::MediaLive::TransferInputDeviceRequest, ::AWS::MediaLive::TransferInputDeviceResponse, "POST", "/prod/inputDevices/{InputDeviceId}/transfer", path_shape: "TransferInputDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Update account configuration
    rest_operation update_account_configuration, "UpdateAccountConfiguration", ::AWS::MediaLive::UpdateAccountConfigurationRequest, ::AWS::MediaLive::UpdateAccountConfigurationResponse, "PUT", "/prod/accountConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException, UnprocessableEntityException]

    # Updates a channel.
    rest_operation update_channel, "UpdateChannel", ::AWS::MediaLive::UpdateChannelRequest, ::AWS::MediaLive::UpdateChannelResponse, "PUT", "/prod/channels/{ChannelId}", path_shape: "UpdateChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, UnprocessableEntityException]

    # Changes the class of the channel.
    rest_operation update_channel_class, "UpdateChannelClass", ::AWS::MediaLive::UpdateChannelClassRequest, ::AWS::MediaLive::UpdateChannelClassResponse, "PUT", "/prod/channels/{ChannelId}/channelClass", path_shape: "UpdateChannelClassRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Change the settings for a ChannelPlacementGroup.
    rest_operation update_channel_placement_group, "UpdateChannelPlacementGroup", ::AWS::MediaLive::UpdateChannelPlacementGroupRequest, ::AWS::MediaLive::UpdateChannelPlacementGroupResponse, "PUT", "/prod/clusters/{ClusterId}/channelplacementgroups/{ChannelPlacementGroupId}", path_shape: "UpdateChannelPlacementGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException, UnprocessableEntityException]

    # Updates the specified cloudwatch alarm template.
    rest_operation update_cloud_watch_alarm_template, "UpdateCloudWatchAlarmTemplate", ::AWS::MediaLive::UpdateCloudWatchAlarmTemplateRequest, ::AWS::MediaLive::UpdateCloudWatchAlarmTemplateResponse, "PATCH", "/prod/cloudwatch-alarm-templates/{Identifier}", path_shape: "UpdateCloudWatchAlarmTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Updates the specified cloudwatch alarm template group.
    rest_operation update_cloud_watch_alarm_template_group, "UpdateCloudWatchAlarmTemplateGroup", ::AWS::MediaLive::UpdateCloudWatchAlarmTemplateGroupRequest, ::AWS::MediaLive::UpdateCloudWatchAlarmTemplateGroupResponse, "PATCH", "/prod/cloudwatch-alarm-template-groups/{Identifier}", path_shape: "UpdateCloudWatchAlarmTemplateGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Change the settings for a Cluster.
    rest_operation update_cluster, "UpdateCluster", ::AWS::MediaLive::UpdateClusterRequest, ::AWS::MediaLive::UpdateClusterResponse, "PUT", "/prod/clusters/{ClusterId}", path_shape: "UpdateClusterRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # Updates the specified eventbridge rule template.
    rest_operation update_event_bridge_rule_template, "UpdateEventBridgeRuleTemplate", ::AWS::MediaLive::UpdateEventBridgeRuleTemplateRequest, ::AWS::MediaLive::UpdateEventBridgeRuleTemplateResponse, "PATCH", "/prod/eventbridge-rule-templates/{Identifier}", path_shape: "UpdateEventBridgeRuleTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Updates the specified eventbridge rule template group.
    rest_operation update_event_bridge_rule_template_group, "UpdateEventBridgeRuleTemplateGroup", ::AWS::MediaLive::UpdateEventBridgeRuleTemplateGroupRequest, ::AWS::MediaLive::UpdateEventBridgeRuleTemplateGroupResponse, "PATCH", "/prod/eventbridge-rule-template-groups/{Identifier}", path_shape: "UpdateEventBridgeRuleTemplateGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Updates an input.
    rest_operation update_input, "UpdateInput", ::AWS::MediaLive::UpdateInputRequest, ::AWS::MediaLive::UpdateInputResponse, "PUT", "/prod/inputs/{InputId}", path_shape: "UpdateInputRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException]

    # Updates the parameters for the input device.
    rest_operation update_input_device, "UpdateInputDevice", ::AWS::MediaLive::UpdateInputDeviceRequest, ::AWS::MediaLive::UpdateInputDeviceResponse, "PUT", "/prod/inputDevices/{InputDeviceId}", path_shape: "UpdateInputDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnprocessableEntityException]

    # Update an Input Security Group's Whilelists.
    rest_operation update_input_security_group, "UpdateInputSecurityGroup", ::AWS::MediaLive::UpdateInputSecurityGroupRequest, ::AWS::MediaLive::UpdateInputSecurityGroupResponse, "PUT", "/prod/inputSecurityGroups/{InputSecurityGroupId}", path_shape: "UpdateInputSecurityGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException]

    # Updates a multiplex.
    rest_operation update_multiplex, "UpdateMultiplex", ::AWS::MediaLive::UpdateMultiplexRequest, ::AWS::MediaLive::UpdateMultiplexResponse, "PUT", "/prod/multiplexes/{MultiplexId}", path_shape: "UpdateMultiplexRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, UnprocessableEntityException]

    # Update a program in a multiplex.
    rest_operation update_multiplex_program, "UpdateMultiplexProgram", ::AWS::MediaLive::UpdateMultiplexProgramRequest, ::AWS::MediaLive::UpdateMultiplexProgramResponse, "PUT", "/prod/multiplexes/{MultiplexId}/programs/{ProgramName}", path_shape: "UpdateMultiplexProgramRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, UnprocessableEntityException]

    # Change the settings for a Network.
    rest_operation update_network, "UpdateNetwork", ::AWS::MediaLive::UpdateNetworkRequest, ::AWS::MediaLive::UpdateNetworkResponse, "PUT", "/prod/networks/{NetworkId}", path_shape: "UpdateNetworkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # Change the settings for a Node.
    rest_operation update_node, "UpdateNode", ::AWS::MediaLive::UpdateNodeRequest, ::AWS::MediaLive::UpdateNodeResponse, "PUT", "/prod/clusters/{ClusterId}/nodes/{NodeId}", path_shape: "UpdateNodeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    # Update the state of a node.
    rest_operation update_node_state, "UpdateNodeState", ::AWS::MediaLive::UpdateNodeStateRequest, ::AWS::MediaLive::UpdateNodeStateResponse, "PUT", "/prod/clusters/{ClusterId}/nodes/{NodeId}/state", path_shape: "UpdateNodeStateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException, UnprocessableEntityException]

    # Update reservation.
    rest_operation update_reservation, "UpdateReservation", ::AWS::MediaLive::UpdateReservationRequest, ::AWS::MediaLive::UpdateReservationResponse, "PUT", "/prod/reservations/{ReservationId}", path_shape: "UpdateReservationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Change some of the settings in an SdiSource.
    rest_operation update_sdi_source, "UpdateSdiSource", ::AWS::MediaLive::UpdateSdiSourceRequest, ::AWS::MediaLive::UpdateSdiSourceResponse, "PUT", "/prod/sdiSources/{SdiSourceId}", path_shape: "UpdateSdiSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, ForbiddenException, GatewayTimeoutException, InternalServerErrorException, TooManyRequestsException]

    def describe_schedule_pages(input : DescribeScheduleRequest) : ::Iterator(DescribeScheduleResponse)
      Paginators::DescribeSchedule.new(self, input)
    end

    define_kwargs_overload(:describe_schedule_pages, DescribeScheduleRequest, ::Iterator(DescribeScheduleResponse))

    def describe_schedule_each_item(input : DescribeScheduleRequest) : ::Iterator(ScheduleAction)
      describe_schedule_pages(input).flat_map do |page|
        page.schedule_actions || ::Array(ScheduleAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_schedule_each_item, DescribeScheduleRequest, ::Iterator(ScheduleAction))

    def list_alerts_pages(input : ListAlertsRequest) : ::Iterator(ListAlertsResponse)
      Paginators::ListAlerts.new(self, input)
    end

    define_kwargs_overload(:list_alerts_pages, ListAlertsRequest, ::Iterator(ListAlertsResponse))

    def list_alerts_each_item(input : ListAlertsRequest) : ::Iterator(ChannelAlert)
      list_alerts_pages(input).flat_map do |page|
        page.alerts || ::Array(ChannelAlert?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_alerts_each_item, ListAlertsRequest, ::Iterator(ChannelAlert))

    def list_channel_placement_groups_pages(input : ListChannelPlacementGroupsRequest) : ::Iterator(ListChannelPlacementGroupsResponse)
      Paginators::ListChannelPlacementGroups.new(self, input)
    end

    define_kwargs_overload(:list_channel_placement_groups_pages, ListChannelPlacementGroupsRequest, ::Iterator(ListChannelPlacementGroupsResponse))

    def list_channel_placement_groups_each_item(input : ListChannelPlacementGroupsRequest) : ::Iterator(DescribeChannelPlacementGroupSummary)
      list_channel_placement_groups_pages(input).flat_map do |page|
        page.channel_placement_groups || ::Array(DescribeChannelPlacementGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channel_placement_groups_each_item, ListChannelPlacementGroupsRequest, ::Iterator(DescribeChannelPlacementGroupSummary))

    def list_channels_pages(input : ListChannelsRequest) : ::Iterator(ListChannelsResponse)
      Paginators::ListChannels.new(self, input)
    end

    define_kwargs_overload(:list_channels_pages, ListChannelsRequest, ::Iterator(ListChannelsResponse))

    def list_channels_each_item(input : ListChannelsRequest) : ::Iterator(ChannelSummary)
      list_channels_pages(input).flat_map do |page|
        page.channels || ::Array(ChannelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channels_each_item, ListChannelsRequest, ::Iterator(ChannelSummary))

    def list_cloud_watch_alarm_template_groups_pages(input : ListCloudWatchAlarmTemplateGroupsRequest) : ::Iterator(ListCloudWatchAlarmTemplateGroupsResponse)
      Paginators::ListCloudWatchAlarmTemplateGroups.new(self, input)
    end

    define_kwargs_overload(:list_cloud_watch_alarm_template_groups_pages, ListCloudWatchAlarmTemplateGroupsRequest, ::Iterator(ListCloudWatchAlarmTemplateGroupsResponse))

    def list_cloud_watch_alarm_template_groups_each_item(input : ListCloudWatchAlarmTemplateGroupsRequest) : ::Iterator(CloudWatchAlarmTemplateGroupSummary)
      list_cloud_watch_alarm_template_groups_pages(input).flat_map do |page|
        page.cloud_watch_alarm_template_groups || ::Array(CloudWatchAlarmTemplateGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cloud_watch_alarm_template_groups_each_item, ListCloudWatchAlarmTemplateGroupsRequest, ::Iterator(CloudWatchAlarmTemplateGroupSummary))

    def list_cloud_watch_alarm_templates_pages(input : ListCloudWatchAlarmTemplatesRequest) : ::Iterator(ListCloudWatchAlarmTemplatesResponse)
      Paginators::ListCloudWatchAlarmTemplates.new(self, input)
    end

    define_kwargs_overload(:list_cloud_watch_alarm_templates_pages, ListCloudWatchAlarmTemplatesRequest, ::Iterator(ListCloudWatchAlarmTemplatesResponse))

    def list_cloud_watch_alarm_templates_each_item(input : ListCloudWatchAlarmTemplatesRequest) : ::Iterator(CloudWatchAlarmTemplateSummary)
      list_cloud_watch_alarm_templates_pages(input).flat_map do |page|
        page.cloud_watch_alarm_templates || ::Array(CloudWatchAlarmTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cloud_watch_alarm_templates_each_item, ListCloudWatchAlarmTemplatesRequest, ::Iterator(CloudWatchAlarmTemplateSummary))

    def list_cluster_alerts_pages(input : ListClusterAlertsRequest) : ::Iterator(ListClusterAlertsResponse)
      Paginators::ListClusterAlerts.new(self, input)
    end

    define_kwargs_overload(:list_cluster_alerts_pages, ListClusterAlertsRequest, ::Iterator(ListClusterAlertsResponse))

    def list_cluster_alerts_each_item(input : ListClusterAlertsRequest) : ::Iterator(ClusterAlert)
      list_cluster_alerts_pages(input).flat_map do |page|
        page.alerts || ::Array(ClusterAlert?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cluster_alerts_each_item, ListClusterAlertsRequest, ::Iterator(ClusterAlert))

    def list_clusters_pages(input : ListClustersRequest) : ::Iterator(ListClustersResponse)
      Paginators::ListClusters.new(self, input)
    end

    define_kwargs_overload(:list_clusters_pages, ListClustersRequest, ::Iterator(ListClustersResponse))

    def list_clusters_each_item(input : ListClustersRequest) : ::Iterator(DescribeClusterSummary)
      list_clusters_pages(input).flat_map do |page|
        page.clusters || ::Array(DescribeClusterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_clusters_each_item, ListClustersRequest, ::Iterator(DescribeClusterSummary))

    def list_event_bridge_rule_template_groups_pages(input : ListEventBridgeRuleTemplateGroupsRequest) : ::Iterator(ListEventBridgeRuleTemplateGroupsResponse)
      Paginators::ListEventBridgeRuleTemplateGroups.new(self, input)
    end

    define_kwargs_overload(:list_event_bridge_rule_template_groups_pages, ListEventBridgeRuleTemplateGroupsRequest, ::Iterator(ListEventBridgeRuleTemplateGroupsResponse))

    def list_event_bridge_rule_template_groups_each_item(input : ListEventBridgeRuleTemplateGroupsRequest) : ::Iterator(EventBridgeRuleTemplateGroupSummary)
      list_event_bridge_rule_template_groups_pages(input).flat_map do |page|
        page.event_bridge_rule_template_groups || ::Array(EventBridgeRuleTemplateGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_bridge_rule_template_groups_each_item, ListEventBridgeRuleTemplateGroupsRequest, ::Iterator(EventBridgeRuleTemplateGroupSummary))

    def list_event_bridge_rule_templates_pages(input : ListEventBridgeRuleTemplatesRequest) : ::Iterator(ListEventBridgeRuleTemplatesResponse)
      Paginators::ListEventBridgeRuleTemplates.new(self, input)
    end

    define_kwargs_overload(:list_event_bridge_rule_templates_pages, ListEventBridgeRuleTemplatesRequest, ::Iterator(ListEventBridgeRuleTemplatesResponse))

    def list_event_bridge_rule_templates_each_item(input : ListEventBridgeRuleTemplatesRequest) : ::Iterator(EventBridgeRuleTemplateSummary)
      list_event_bridge_rule_templates_pages(input).flat_map do |page|
        page.event_bridge_rule_templates || ::Array(EventBridgeRuleTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_bridge_rule_templates_each_item, ListEventBridgeRuleTemplatesRequest, ::Iterator(EventBridgeRuleTemplateSummary))

    def list_input_devices_pages(input : ListInputDevicesRequest) : ::Iterator(ListInputDevicesResponse)
      Paginators::ListInputDevices.new(self, input)
    end

    define_kwargs_overload(:list_input_devices_pages, ListInputDevicesRequest, ::Iterator(ListInputDevicesResponse))

    def list_input_devices_each_item(input : ListInputDevicesRequest) : ::Iterator(InputDeviceSummary)
      list_input_devices_pages(input).flat_map do |page|
        page.input_devices || ::Array(InputDeviceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_input_devices_each_item, ListInputDevicesRequest, ::Iterator(InputDeviceSummary))

    def list_input_device_transfers_pages(input : ListInputDeviceTransfersRequest) : ::Iterator(ListInputDeviceTransfersResponse)
      Paginators::ListInputDeviceTransfers.new(self, input)
    end

    define_kwargs_overload(:list_input_device_transfers_pages, ListInputDeviceTransfersRequest, ::Iterator(ListInputDeviceTransfersResponse))

    def list_input_device_transfers_each_item(input : ListInputDeviceTransfersRequest) : ::Iterator(TransferringInputDeviceSummary)
      list_input_device_transfers_pages(input).flat_map do |page|
        page.input_device_transfers || ::Array(TransferringInputDeviceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_input_device_transfers_each_item, ListInputDeviceTransfersRequest, ::Iterator(TransferringInputDeviceSummary))

    def list_inputs_pages(input : ListInputsRequest) : ::Iterator(ListInputsResponse)
      Paginators::ListInputs.new(self, input)
    end

    define_kwargs_overload(:list_inputs_pages, ListInputsRequest, ::Iterator(ListInputsResponse))

    def list_inputs_each_item(input : ListInputsRequest) : ::Iterator(Input)
      list_inputs_pages(input).flat_map do |page|
        page.inputs || ::Array(Input?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inputs_each_item, ListInputsRequest, ::Iterator(Input))

    def list_input_security_groups_pages(input : ListInputSecurityGroupsRequest) : ::Iterator(ListInputSecurityGroupsResponse)
      Paginators::ListInputSecurityGroups.new(self, input)
    end

    define_kwargs_overload(:list_input_security_groups_pages, ListInputSecurityGroupsRequest, ::Iterator(ListInputSecurityGroupsResponse))

    def list_input_security_groups_each_item(input : ListInputSecurityGroupsRequest) : ::Iterator(InputSecurityGroup)
      list_input_security_groups_pages(input).flat_map do |page|
        page.input_security_groups || ::Array(InputSecurityGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_input_security_groups_each_item, ListInputSecurityGroupsRequest, ::Iterator(InputSecurityGroup))

    def list_multiplex_alerts_pages(input : ListMultiplexAlertsRequest) : ::Iterator(ListMultiplexAlertsResponse)
      Paginators::ListMultiplexAlerts.new(self, input)
    end

    define_kwargs_overload(:list_multiplex_alerts_pages, ListMultiplexAlertsRequest, ::Iterator(ListMultiplexAlertsResponse))

    def list_multiplex_alerts_each_item(input : ListMultiplexAlertsRequest) : ::Iterator(MultiplexAlert)
      list_multiplex_alerts_pages(input).flat_map do |page|
        page.alerts || ::Array(MultiplexAlert?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_multiplex_alerts_each_item, ListMultiplexAlertsRequest, ::Iterator(MultiplexAlert))

    def list_multiplexes_pages(input : ListMultiplexesRequest) : ::Iterator(ListMultiplexesResponse)
      Paginators::ListMultiplexes.new(self, input)
    end

    define_kwargs_overload(:list_multiplexes_pages, ListMultiplexesRequest, ::Iterator(ListMultiplexesResponse))

    def list_multiplexes_each_item(input : ListMultiplexesRequest) : ::Iterator(MultiplexSummary)
      list_multiplexes_pages(input).flat_map do |page|
        page.multiplexes || ::Array(MultiplexSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_multiplexes_each_item, ListMultiplexesRequest, ::Iterator(MultiplexSummary))

    def list_multiplex_programs_pages(input : ListMultiplexProgramsRequest) : ::Iterator(ListMultiplexProgramsResponse)
      Paginators::ListMultiplexPrograms.new(self, input)
    end

    define_kwargs_overload(:list_multiplex_programs_pages, ListMultiplexProgramsRequest, ::Iterator(ListMultiplexProgramsResponse))

    def list_multiplex_programs_each_item(input : ListMultiplexProgramsRequest) : ::Iterator(MultiplexProgramSummary)
      list_multiplex_programs_pages(input).flat_map do |page|
        page.multiplex_programs || ::Array(MultiplexProgramSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_multiplex_programs_each_item, ListMultiplexProgramsRequest, ::Iterator(MultiplexProgramSummary))

    def list_networks_pages(input : ListNetworksRequest) : ::Iterator(ListNetworksResponse)
      Paginators::ListNetworks.new(self, input)
    end

    define_kwargs_overload(:list_networks_pages, ListNetworksRequest, ::Iterator(ListNetworksResponse))

    def list_networks_each_item(input : ListNetworksRequest) : ::Iterator(DescribeNetworkSummary)
      list_networks_pages(input).flat_map do |page|
        page.networks || ::Array(DescribeNetworkSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_networks_each_item, ListNetworksRequest, ::Iterator(DescribeNetworkSummary))

    def list_nodes_pages(input : ListNodesRequest) : ::Iterator(ListNodesResponse)
      Paginators::ListNodes.new(self, input)
    end

    define_kwargs_overload(:list_nodes_pages, ListNodesRequest, ::Iterator(ListNodesResponse))

    def list_nodes_each_item(input : ListNodesRequest) : ::Iterator(DescribeNodeSummary)
      list_nodes_pages(input).flat_map do |page|
        page.nodes || ::Array(DescribeNodeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_nodes_each_item, ListNodesRequest, ::Iterator(DescribeNodeSummary))

    def list_offerings_pages(input : ListOfferingsRequest) : ::Iterator(ListOfferingsResponse)
      Paginators::ListOfferings.new(self, input)
    end

    define_kwargs_overload(:list_offerings_pages, ListOfferingsRequest, ::Iterator(ListOfferingsResponse))

    def list_offerings_each_item(input : ListOfferingsRequest) : ::Iterator(Offering)
      list_offerings_pages(input).flat_map do |page|
        page.offerings || ::Array(Offering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_offerings_each_item, ListOfferingsRequest, ::Iterator(Offering))

    def list_reservations_pages(input : ListReservationsRequest) : ::Iterator(ListReservationsResponse)
      Paginators::ListReservations.new(self, input)
    end

    define_kwargs_overload(:list_reservations_pages, ListReservationsRequest, ::Iterator(ListReservationsResponse))

    def list_reservations_each_item(input : ListReservationsRequest) : ::Iterator(Reservation)
      list_reservations_pages(input).flat_map do |page|
        page.reservations || ::Array(Reservation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reservations_each_item, ListReservationsRequest, ::Iterator(Reservation))

    def list_sdi_sources_pages(input : ListSdiSourcesRequest) : ::Iterator(ListSdiSourcesResponse)
      Paginators::ListSdiSources.new(self, input)
    end

    define_kwargs_overload(:list_sdi_sources_pages, ListSdiSourcesRequest, ::Iterator(ListSdiSourcesResponse))

    def list_sdi_sources_each_item(input : ListSdiSourcesRequest) : ::Iterator(SdiSourceSummary)
      list_sdi_sources_pages(input).flat_map do |page|
        page.sdi_sources || ::Array(SdiSourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sdi_sources_each_item, ListSdiSourcesRequest, ::Iterator(SdiSourceSummary))

    def list_signal_maps_pages(input : ListSignalMapsRequest) : ::Iterator(ListSignalMapsResponse)
      Paginators::ListSignalMaps.new(self, input)
    end

    define_kwargs_overload(:list_signal_maps_pages, ListSignalMapsRequest, ::Iterator(ListSignalMapsResponse))

    def list_signal_maps_each_item(input : ListSignalMapsRequest) : ::Iterator(SignalMapSummary)
      list_signal_maps_pages(input).flat_map do |page|
        page.signal_maps || ::Array(SignalMapSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_signal_maps_each_item, ListSignalMapsRequest, ::Iterator(SignalMapSummary))

    # Wait until a channel has been created
    def wait_until_channel_created(input : DescribeChannelRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeChannelResponse
      AWS::Waiters.poll(
        waiter_name: "ChannelCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeChannelResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_channel(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "IDLE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeChannelResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_channel_created, DescribeChannelRequest, DescribeChannelResponse)

    # Wait until a channel has been deleted
    def wait_until_channel_deleted(input : DescribeChannelRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeChannelResponse
      AWS::Waiters.poll(
        waiter_name: "ChannelDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeChannelResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_channel(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeChannelResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_channel_deleted, DescribeChannelRequest, DescribeChannelResponse)

    # Wait until a channel is running
    def wait_until_channel_running(input : DescribeChannelRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeChannelResponse
      AWS::Waiters.poll(
        waiter_name: "ChannelRunning",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeChannelResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_channel(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "RUNNING" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "STARTING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeChannelResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_channel_running, DescribeChannelRequest, DescribeChannelResponse)

    # Wait until a channel is not running
    def wait_until_channel_stopped(input : DescribeChannelRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeChannelResponse
      AWS::Waiters.poll(
        waiter_name: "ChannelStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeChannelResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_channel(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "IDLE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "STOPPING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "NotFoundException"))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeChannelResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_channel_stopped, DescribeChannelRequest, DescribeChannelResponse)

    # Wait until the channel placement group has been assigned
    def wait_until_channel_placement_group_assigned(input : DescribeChannelPlacementGroupRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeChannelPlacementGroupResponse
      AWS::Waiters.poll(
        waiter_name: "ChannelPlacementGroupAssigned",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeChannelPlacementGroupResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_channel_placement_group(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "ASSIGNED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "ASSIGNING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeChannelPlacementGroupResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_channel_placement_group_assigned, DescribeChannelPlacementGroupRequest, DescribeChannelPlacementGroupResponse)

    # Wait until the channel placement group has been deleted
    def wait_until_channel_placement_group_deleted(input : DescribeChannelPlacementGroupRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeChannelPlacementGroupResponse
      AWS::Waiters.poll(
        waiter_name: "ChannelPlacementGroupDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeChannelPlacementGroupResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_channel_placement_group(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeChannelPlacementGroupResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_channel_placement_group_deleted, DescribeChannelPlacementGroupRequest, DescribeChannelPlacementGroupResponse)

    # Wait until the channel placement group has been unassigned
    def wait_until_channel_placement_group_unassigned(input : DescribeChannelPlacementGroupRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeChannelPlacementGroupResponse
      AWS::Waiters.poll(
        waiter_name: "ChannelPlacementGroupUnassigned",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeChannelPlacementGroupResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_channel_placement_group(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "UNASSIGNED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "UNASSIGNING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeChannelPlacementGroupResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_channel_placement_group_unassigned, DescribeChannelPlacementGroupRequest, DescribeChannelPlacementGroupResponse)

    # Wait until a cluster has been created
    def wait_until_cluster_created(input : DescribeClusterRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeClusterResponse
      AWS::Waiters.poll(
        waiter_name: "ClusterCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeClusterResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_cluster(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeClusterResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_created, DescribeClusterRequest, DescribeClusterResponse)

    # Wait until a cluster has been deleted
    def wait_until_cluster_deleted(input : DescribeClusterRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeClusterResponse
      AWS::Waiters.poll(
        waiter_name: "ClusterDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeClusterResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_cluster(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeClusterResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_deleted, DescribeClusterRequest, DescribeClusterResponse)

    # Wait until an input has been attached
    def wait_until_input_attached(input : DescribeInputRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeInputResponse
      AWS::Waiters.poll(
        waiter_name: "InputAttached",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeInputResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_input(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "ATTACHED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DETACHED" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeInputResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_input_attached, DescribeInputRequest, DescribeInputResponse)

    # Wait until an input has been deleted
    def wait_until_input_deleted(input : DescribeInputRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeInputResponse
      AWS::Waiters.poll(
        waiter_name: "InputDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeInputResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_input(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeInputResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_input_deleted, DescribeInputRequest, DescribeInputResponse)

    # Wait until an input has been detached
    def wait_until_input_detached(input : DescribeInputRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeInputResponse
      AWS::Waiters.poll(
        waiter_name: "InputDetached",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeInputResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_input(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DETACHED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "ATTACHED" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeInputResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_input_detached, DescribeInputRequest, DescribeInputResponse)

    # Wait until a multiplex has been created
    def wait_until_multiplex_created(input : DescribeMultiplexRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMultiplexResponse
      AWS::Waiters.poll(
        waiter_name: "MultiplexCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMultiplexResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_multiplex(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "IDLE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeMultiplexResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_multiplex_created, DescribeMultiplexRequest, DescribeMultiplexResponse)

    # Wait until a multiplex has been deleted
    def wait_until_multiplex_deleted(input : DescribeMultiplexRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMultiplexResponse
      AWS::Waiters.poll(
        waiter_name: "MultiplexDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMultiplexResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_multiplex(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeMultiplexResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_multiplex_deleted, DescribeMultiplexRequest, DescribeMultiplexResponse)

    # Wait until a multiplex is running
    def wait_until_multiplex_running(input : DescribeMultiplexRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMultiplexResponse
      AWS::Waiters.poll(
        waiter_name: "MultiplexRunning",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMultiplexResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_multiplex(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "RUNNING" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "STARTING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeMultiplexResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_multiplex_running, DescribeMultiplexRequest, DescribeMultiplexResponse)

    # Wait until a multiplex has is stopped
    def wait_until_multiplex_stopped(input : DescribeMultiplexRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMultiplexResponse
      AWS::Waiters.poll(
        waiter_name: "MultiplexStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMultiplexResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_multiplex(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "IDLE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "STOPPING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeMultiplexResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_multiplex_stopped, DescribeMultiplexRequest, DescribeMultiplexResponse)

    # Wait until a node has been deregistered
    def wait_until_node_deregistered(input : DescribeNodeRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeNodeResponse
      AWS::Waiters.poll(
        waiter_name: "NodeDeregistered",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeNodeResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_node(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DEREGISTERED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DEREGISTERING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DRAINING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeNodeResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_node_deregistered, DescribeNodeRequest, DescribeNodeResponse)

    # Wait until a node has been registered
    def wait_until_node_registered(input : DescribeNodeRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeNodeResponse
      AWS::Waiters.poll(
        waiter_name: "NodeRegistered",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeNodeResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_node(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "REGISTERING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "NotFoundException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "REGISTRATION_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeNodeResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_node_registered, DescribeNodeRequest, DescribeNodeResponse)

    # Wait until a signal map has been created
    def wait_until_signal_map_created(input : GetSignalMapRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSignalMapResponse
      AWS::Waiters.poll(
        waiter_name: "SignalMapCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetSignalMapResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_signal_map(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetSignalMapResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_signal_map_created, GetSignalMapRequest, GetSignalMapResponse)

    # Wait until a signal map's monitor has been deleted
    def wait_until_signal_map_monitor_deleted(input : GetSignalMapRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSignalMapResponse
      AWS::Waiters.poll(
        waiter_name: "SignalMapMonitorDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetSignalMapResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_signal_map(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.monitor_deployment).try(&.status).try { |__v| __v.to_s == "DELETE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.monitor_deployment).try(&.status).try { |__v| __v.to_s == "DELETE_IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.monitor_deployment).try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetSignalMapResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_signal_map_monitor_deleted, GetSignalMapRequest, GetSignalMapResponse)

    # Wait until a signal map's monitor has been deployed
    def wait_until_signal_map_monitor_deployed(input : GetSignalMapRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSignalMapResponse
      AWS::Waiters.poll(
        waiter_name: "SignalMapMonitorDeployed",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetSignalMapResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_signal_map(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.monitor_deployment).try(&.status).try { |__v| __v.to_s == "DRY_RUN_DEPLOYMENT_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.monitor_deployment).try(&.status).try { |__v| __v.to_s == "DEPLOYMENT_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.monitor_deployment).try(&.status).try { |__v| __v.to_s == "DRY_RUN_DEPLOYMENT_IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.monitor_deployment).try(&.status).try { |__v| __v.to_s == "DEPLOYMENT_IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.monitor_deployment).try(&.status).try { |__v| __v.to_s == "DRY_RUN_DEPLOYMENT_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.monitor_deployment).try(&.status).try { |__v| __v.to_s == "DEPLOYMENT_FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetSignalMapResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_signal_map_monitor_deployed, GetSignalMapRequest, GetSignalMapResponse)

    # Wait until a signal map has been updated
    def wait_until_signal_map_updated(input : GetSignalMapRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSignalMapResponse
      AWS::Waiters.poll(
        waiter_name: "SignalMapUpdated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetSignalMapResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_signal_map(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATE_IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATE_REVERTED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetSignalMapResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_signal_map_updated, GetSignalMapRequest, GetSignalMapResponse)
    OPERATIONS = {
      {name: :accept_input_device_transfer, input: AcceptInputDeviceTransferRequest, output: AcceptInputDeviceTransferResponse, kind: :request},
      {name: :batch_delete, input: BatchDeleteRequest, output: BatchDeleteResponse, kind: :request},
      {name: :batch_start, input: BatchStartRequest, output: BatchStartResponse, kind: :request},
      {name: :batch_stop, input: BatchStopRequest, output: BatchStopResponse, kind: :request},
      {name: :batch_update_schedule, input: BatchUpdateScheduleRequest, output: BatchUpdateScheduleResponse, kind: :request},
      {name: :cancel_input_device_transfer, input: CancelInputDeviceTransferRequest, output: CancelInputDeviceTransferResponse, kind: :request},
      {name: :claim_device, input: ClaimDeviceRequest, output: ClaimDeviceResponse, kind: :request},
      {name: :create_channel, input: CreateChannelRequest, output: CreateChannelResponse, kind: :request},
      {name: :create_channel_placement_group, input: CreateChannelPlacementGroupRequest, output: CreateChannelPlacementGroupResponse, kind: :request},
      {name: :create_cloud_watch_alarm_template, input: CreateCloudWatchAlarmTemplateRequest, output: CreateCloudWatchAlarmTemplateResponse, kind: :request},
      {name: :create_cloud_watch_alarm_template_group, input: CreateCloudWatchAlarmTemplateGroupRequest, output: CreateCloudWatchAlarmTemplateGroupResponse, kind: :request},
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :create_event_bridge_rule_template, input: CreateEventBridgeRuleTemplateRequest, output: CreateEventBridgeRuleTemplateResponse, kind: :request},
      {name: :create_event_bridge_rule_template_group, input: CreateEventBridgeRuleTemplateGroupRequest, output: CreateEventBridgeRuleTemplateGroupResponse, kind: :request},
      {name: :create_input, input: CreateInputRequest, output: CreateInputResponse, kind: :request},
      {name: :create_input_security_group, input: CreateInputSecurityGroupRequest, output: CreateInputSecurityGroupResponse, kind: :request},
      {name: :create_multiplex, input: CreateMultiplexRequest, output: CreateMultiplexResponse, kind: :request},
      {name: :create_multiplex_program, input: CreateMultiplexProgramRequest, output: CreateMultiplexProgramResponse, kind: :request},
      {name: :create_network, input: CreateNetworkRequest, output: CreateNetworkResponse, kind: :request},
      {name: :create_node, input: CreateNodeRequest, output: CreateNodeResponse, kind: :request},
      {name: :create_node_registration_script, input: CreateNodeRegistrationScriptRequest, output: CreateNodeRegistrationScriptResponse, kind: :request},
      {name: :create_partner_input, input: CreatePartnerInputRequest, output: CreatePartnerInputResponse, kind: :request},
      {name: :create_sdi_source, input: CreateSdiSourceRequest, output: CreateSdiSourceResponse, kind: :request},
      {name: :create_signal_map, input: CreateSignalMapRequest, output: CreateSignalMapResponse, kind: :request},
      {name: :create_tags, input: CreateTagsRequest, output: Nil, kind: :request},
      {name: :delete_channel, input: DeleteChannelRequest, output: DeleteChannelResponse, kind: :request},
      {name: :delete_channel_placement_group, input: DeleteChannelPlacementGroupRequest, output: DeleteChannelPlacementGroupResponse, kind: :request},
      {name: :delete_cloud_watch_alarm_template, input: DeleteCloudWatchAlarmTemplateRequest, output: Nil, kind: :request},
      {name: :delete_cloud_watch_alarm_template_group, input: DeleteCloudWatchAlarmTemplateGroupRequest, output: Nil, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :delete_event_bridge_rule_template, input: DeleteEventBridgeRuleTemplateRequest, output: Nil, kind: :request},
      {name: :delete_event_bridge_rule_template_group, input: DeleteEventBridgeRuleTemplateGroupRequest, output: Nil, kind: :request},
      {name: :delete_input, input: DeleteInputRequest, output: DeleteInputResponse, kind: :request},
      {name: :delete_input_security_group, input: DeleteInputSecurityGroupRequest, output: DeleteInputSecurityGroupResponse, kind: :request},
      {name: :delete_multiplex, input: DeleteMultiplexRequest, output: DeleteMultiplexResponse, kind: :request},
      {name: :delete_multiplex_program, input: DeleteMultiplexProgramRequest, output: DeleteMultiplexProgramResponse, kind: :request},
      {name: :delete_network, input: DeleteNetworkRequest, output: DeleteNetworkResponse, kind: :request},
      {name: :delete_node, input: DeleteNodeRequest, output: DeleteNodeResponse, kind: :request},
      {name: :delete_reservation, input: DeleteReservationRequest, output: DeleteReservationResponse, kind: :request},
      {name: :delete_schedule, input: DeleteScheduleRequest, output: DeleteScheduleResponse, kind: :request},
      {name: :delete_sdi_source, input: DeleteSdiSourceRequest, output: DeleteSdiSourceResponse, kind: :request},
      {name: :delete_signal_map, input: DeleteSignalMapRequest, output: Nil, kind: :request},
      {name: :delete_tags, input: DeleteTagsRequest, output: Nil, kind: :request},
      {name: :describe_account_configuration, input: DescribeAccountConfigurationRequest, output: DescribeAccountConfigurationResponse, kind: :request},
      {name: :describe_channel, input: DescribeChannelRequest, output: DescribeChannelResponse, kind: :request},
      {name: :describe_channel_placement_group, input: DescribeChannelPlacementGroupRequest, output: DescribeChannelPlacementGroupResponse, kind: :request},
      {name: :describe_cluster, input: DescribeClusterRequest, output: DescribeClusterResponse, kind: :request},
      {name: :describe_input, input: DescribeInputRequest, output: DescribeInputResponse, kind: :request},
      {name: :describe_input_device, input: DescribeInputDeviceRequest, output: DescribeInputDeviceResponse, kind: :request},
      {name: :describe_input_device_thumbnail, input: DescribeInputDeviceThumbnailRequest, output: DescribeInputDeviceThumbnailResponse, kind: :streaming},
      {name: :describe_input_security_group, input: DescribeInputSecurityGroupRequest, output: DescribeInputSecurityGroupResponse, kind: :request},
      {name: :describe_multiplex, input: DescribeMultiplexRequest, output: DescribeMultiplexResponse, kind: :request},
      {name: :describe_multiplex_program, input: DescribeMultiplexProgramRequest, output: DescribeMultiplexProgramResponse, kind: :request},
      {name: :describe_network, input: DescribeNetworkRequest, output: DescribeNetworkResponse, kind: :request},
      {name: :describe_node, input: DescribeNodeRequest, output: DescribeNodeResponse, kind: :request},
      {name: :describe_offering, input: DescribeOfferingRequest, output: DescribeOfferingResponse, kind: :request},
      {name: :describe_reservation, input: DescribeReservationRequest, output: DescribeReservationResponse, kind: :request},
      {name: :describe_schedule, input: DescribeScheduleRequest, output: DescribeScheduleResponse, kind: :request},
      {name: :describe_sdi_source, input: DescribeSdiSourceRequest, output: DescribeSdiSourceResponse, kind: :request},
      {name: :describe_thumbnails, input: DescribeThumbnailsRequest, output: DescribeThumbnailsResponse, kind: :request},
      {name: :get_cloud_watch_alarm_template, input: GetCloudWatchAlarmTemplateRequest, output: GetCloudWatchAlarmTemplateResponse, kind: :request},
      {name: :get_cloud_watch_alarm_template_group, input: GetCloudWatchAlarmTemplateGroupRequest, output: GetCloudWatchAlarmTemplateGroupResponse, kind: :request},
      {name: :get_event_bridge_rule_template, input: GetEventBridgeRuleTemplateRequest, output: GetEventBridgeRuleTemplateResponse, kind: :request},
      {name: :get_event_bridge_rule_template_group, input: GetEventBridgeRuleTemplateGroupRequest, output: GetEventBridgeRuleTemplateGroupResponse, kind: :request},
      {name: :get_signal_map, input: GetSignalMapRequest, output: GetSignalMapResponse, kind: :request},
      {name: :list_alerts, input: ListAlertsRequest, output: ListAlertsResponse, kind: :request},
      {name: :list_channel_placement_groups, input: ListChannelPlacementGroupsRequest, output: ListChannelPlacementGroupsResponse, kind: :request},
      {name: :list_channels, input: ListChannelsRequest, output: ListChannelsResponse, kind: :request},
      {name: :list_cloud_watch_alarm_template_groups, input: ListCloudWatchAlarmTemplateGroupsRequest, output: ListCloudWatchAlarmTemplateGroupsResponse, kind: :request},
      {name: :list_cloud_watch_alarm_templates, input: ListCloudWatchAlarmTemplatesRequest, output: ListCloudWatchAlarmTemplatesResponse, kind: :request},
      {name: :list_cluster_alerts, input: ListClusterAlertsRequest, output: ListClusterAlertsResponse, kind: :request},
      {name: :list_clusters, input: ListClustersRequest, output: ListClustersResponse, kind: :request},
      {name: :list_event_bridge_rule_template_groups, input: ListEventBridgeRuleTemplateGroupsRequest, output: ListEventBridgeRuleTemplateGroupsResponse, kind: :request},
      {name: :list_event_bridge_rule_templates, input: ListEventBridgeRuleTemplatesRequest, output: ListEventBridgeRuleTemplatesResponse, kind: :request},
      {name: :list_input_devices, input: ListInputDevicesRequest, output: ListInputDevicesResponse, kind: :request},
      {name: :list_input_device_transfers, input: ListInputDeviceTransfersRequest, output: ListInputDeviceTransfersResponse, kind: :request},
      {name: :list_inputs, input: ListInputsRequest, output: ListInputsResponse, kind: :request},
      {name: :list_input_security_groups, input: ListInputSecurityGroupsRequest, output: ListInputSecurityGroupsResponse, kind: :request},
      {name: :list_multiplex_alerts, input: ListMultiplexAlertsRequest, output: ListMultiplexAlertsResponse, kind: :request},
      {name: :list_multiplexes, input: ListMultiplexesRequest, output: ListMultiplexesResponse, kind: :request},
      {name: :list_multiplex_programs, input: ListMultiplexProgramsRequest, output: ListMultiplexProgramsResponse, kind: :request},
      {name: :list_networks, input: ListNetworksRequest, output: ListNetworksResponse, kind: :request},
      {name: :list_nodes, input: ListNodesRequest, output: ListNodesResponse, kind: :request},
      {name: :list_offerings, input: ListOfferingsRequest, output: ListOfferingsResponse, kind: :request},
      {name: :list_reservations, input: ListReservationsRequest, output: ListReservationsResponse, kind: :request},
      {name: :list_sdi_sources, input: ListSdiSourcesRequest, output: ListSdiSourcesResponse, kind: :request},
      {name: :list_signal_maps, input: ListSignalMapsRequest, output: ListSignalMapsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_versions, input: ListVersionsRequest, output: ListVersionsResponse, kind: :request},
      {name: :purchase_offering, input: PurchaseOfferingRequest, output: PurchaseOfferingResponse, kind: :request},
      {name: :reboot_input_device, input: RebootInputDeviceRequest, output: RebootInputDeviceResponse, kind: :request},
      {name: :reject_input_device_transfer, input: RejectInputDeviceTransferRequest, output: RejectInputDeviceTransferResponse, kind: :request},
      {name: :restart_channel_pipelines, input: RestartChannelPipelinesRequest, output: RestartChannelPipelinesResponse, kind: :request},
      {name: :start_channel, input: StartChannelRequest, output: StartChannelResponse, kind: :request},
      {name: :start_delete_monitor_deployment, input: StartDeleteMonitorDeploymentRequest, output: StartDeleteMonitorDeploymentResponse, kind: :request},
      {name: :start_input_device, input: StartInputDeviceRequest, output: StartInputDeviceResponse, kind: :request},
      {name: :start_input_device_maintenance_window, input: StartInputDeviceMaintenanceWindowRequest, output: StartInputDeviceMaintenanceWindowResponse, kind: :request},
      {name: :start_monitor_deployment, input: StartMonitorDeploymentRequest, output: StartMonitorDeploymentResponse, kind: :request},
      {name: :start_multiplex, input: StartMultiplexRequest, output: StartMultiplexResponse, kind: :request},
      {name: :start_update_signal_map, input: StartUpdateSignalMapRequest, output: StartUpdateSignalMapResponse, kind: :request},
      {name: :stop_channel, input: StopChannelRequest, output: StopChannelResponse, kind: :request},
      {name: :stop_input_device, input: StopInputDeviceRequest, output: StopInputDeviceResponse, kind: :request},
      {name: :stop_multiplex, input: StopMultiplexRequest, output: StopMultiplexResponse, kind: :request},
      {name: :transfer_input_device, input: TransferInputDeviceRequest, output: TransferInputDeviceResponse, kind: :request},
      {name: :update_account_configuration, input: UpdateAccountConfigurationRequest, output: UpdateAccountConfigurationResponse, kind: :request},
      {name: :update_channel, input: UpdateChannelRequest, output: UpdateChannelResponse, kind: :request},
      {name: :update_channel_class, input: UpdateChannelClassRequest, output: UpdateChannelClassResponse, kind: :request},
      {name: :update_channel_placement_group, input: UpdateChannelPlacementGroupRequest, output: UpdateChannelPlacementGroupResponse, kind: :request},
      {name: :update_cloud_watch_alarm_template, input: UpdateCloudWatchAlarmTemplateRequest, output: UpdateCloudWatchAlarmTemplateResponse, kind: :request},
      {name: :update_cloud_watch_alarm_template_group, input: UpdateCloudWatchAlarmTemplateGroupRequest, output: UpdateCloudWatchAlarmTemplateGroupResponse, kind: :request},
      {name: :update_cluster, input: UpdateClusterRequest, output: UpdateClusterResponse, kind: :request},
      {name: :update_event_bridge_rule_template, input: UpdateEventBridgeRuleTemplateRequest, output: UpdateEventBridgeRuleTemplateResponse, kind: :request},
      {name: :update_event_bridge_rule_template_group, input: UpdateEventBridgeRuleTemplateGroupRequest, output: UpdateEventBridgeRuleTemplateGroupResponse, kind: :request},
      {name: :update_input, input: UpdateInputRequest, output: UpdateInputResponse, kind: :request},
      {name: :update_input_device, input: UpdateInputDeviceRequest, output: UpdateInputDeviceResponse, kind: :request},
      {name: :update_input_security_group, input: UpdateInputSecurityGroupRequest, output: UpdateInputSecurityGroupResponse, kind: :request},
      {name: :update_multiplex, input: UpdateMultiplexRequest, output: UpdateMultiplexResponse, kind: :request},
      {name: :update_multiplex_program, input: UpdateMultiplexProgramRequest, output: UpdateMultiplexProgramResponse, kind: :request},
      {name: :update_network, input: UpdateNetworkRequest, output: UpdateNetworkResponse, kind: :request},
      {name: :update_node, input: UpdateNodeRequest, output: UpdateNodeResponse, kind: :request},
      {name: :update_node_state, input: UpdateNodeStateRequest, output: UpdateNodeStateResponse, kind: :request},
      {name: :update_reservation, input: UpdateReservationRequest, output: UpdateReservationResponse, kind: :request},
      {name: :update_sdi_source, input: UpdateSdiSourceRequest, output: UpdateSdiSourceResponse, kind: :request},
    }
  end
end
