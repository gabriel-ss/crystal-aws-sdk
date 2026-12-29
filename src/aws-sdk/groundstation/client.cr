require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::GroundStation
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "groundstation", sdk_id: "GroundStation")
    end

    # **Note:**
    #
    # For use by AWS Ground Station Agent and shouldn't be called directly.
    #
    # Gets a presigned URL for uploading agent task response logs.
    rest_operation get_agent_task_response_url, "GetAgentTaskResponseUrl", ::AWS::GroundStation::GetAgentTaskResponseUrlRequest, ::AWS::GroundStation::GetAgentTaskResponseUrlResponse, "GET", "/agentResponseUrl/{agentId}/{taskId}", path_shape: "GetAgentTaskResponseUrlRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns the number of reserved minutes used by account.
    rest_operation get_minute_usage, "GetMinuteUsage", ::AWS::GroundStation::GetMinuteUsageRequest, ::AWS::GroundStation::GetMinuteUsageResponse, "POST", "/minute-usage",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns a list of tags for a specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::GroundStation::ListTagsForResourceRequest, ::AWS::GroundStation::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Assigns a tag to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::GroundStation::TagResourceRequest, ::AWS::GroundStation::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Deassigns a resource tag.
    rest_operation untag_resource, "UntagResource", ::AWS::GroundStation::UntagResourceRequest, ::AWS::GroundStation::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # **Note:**
    #
    # For use by AWS Ground Station Agent and shouldn't be called directly.
    #
    # Registers a new agent with AWS Ground Station.
    rest_operation register_agent, "RegisterAgent", ::AWS::GroundStation::RegisterAgentRequest, ::AWS::GroundStation::RegisterAgentResponse, "POST", "/agent",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # **Note:**
    #
    # For use by AWS Ground Station Agent and shouldn't be called directly.
    #
    # Gets the latest configuration information for a registered agent.
    rest_operation get_agent_configuration, "GetAgentConfiguration", ::AWS::GroundStation::GetAgentConfigurationRequest, ::AWS::GroundStation::GetAgentConfigurationResponse, "GET", "/agent/{agentId}/configuration", path_shape: "GetAgentConfigurationRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # **Note:**
    #
    # For use by AWS Ground Station Agent and shouldn't be called directly.
    #
    # Update the status of the agent.
    rest_operation update_agent_status, "UpdateAgentStatus", ::AWS::GroundStation::UpdateAgentStatusRequest, ::AWS::GroundStation::UpdateAgentStatusResponse, "PUT", "/agent/{agentId}", path_shape: "UpdateAgentStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Creates a `Config` with the specified `configData` parameters.
    #
    # If you omit `bandwidth` from an `antennaUplinkConfig`, AWS Ground
    # Station uses an effective bandwidth of 15 MHz for provisioning.
    #
    # Only one type of `configData` can be specified.
    rest_operation create_config, "CreateConfig", ::AWS::GroundStation::CreateConfigRequest, ::AWS::GroundStation::ConfigIdResponse, "POST", "/config",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceLimitExceededException, ResourceNotFoundException]

    # Returns `Config` information.
    #
    # Only one `Config` response can be returned.
    rest_operation get_config, "GetConfig", ::AWS::GroundStation::GetConfigRequest, ::AWS::GroundStation::GetConfigResponse, "GET", "/config/{configType}/{configId}", path_shape: "GetConfigRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Updates the `Config` used when scheduling contacts.
    #
    # Updating a `Config` will not update the execution parameters for
    # existing future contacts scheduled with this `Config`.
    rest_operation update_config, "UpdateConfig", ::AWS::GroundStation::UpdateConfigRequest, ::AWS::GroundStation::ConfigIdResponse, "PUT", "/config/{configType}/{configId}", path_shape: "UpdateConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Deletes a `Config`.
    rest_operation delete_config, "DeleteConfig", ::AWS::GroundStation::DeleteConfigRequest, ::AWS::GroundStation::ConfigIdResponse, "DELETE", "/config/{configType}/{configId}", path_shape: "DeleteConfigRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns a list of `Config` objects.
    rest_operation list_configs, "ListConfigs", ::AWS::GroundStation::ListConfigsRequest, ::AWS::GroundStation::ListConfigsResponse, "GET", "/config",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Reserves a contact using specified parameters.
    rest_operation reserve_contact, "ReserveContact", ::AWS::GroundStation::ReserveContactRequest, ::AWS::GroundStation::ContactIdResponse, "POST", "/contact",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceLimitExceededException, ResourceNotFoundException]

    # Describes an existing contact.
    rest_operation describe_contact, "DescribeContact", ::AWS::GroundStation::DescribeContactRequest, ::AWS::GroundStation::DescribeContactResponse, "GET", "/contact/{contactId}", path_shape: "DescribeContactRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Updates a specific contact.
    rest_operation update_contact, "UpdateContact", ::AWS::GroundStation::UpdateContactRequest, ::AWS::GroundStation::UpdateContactResponse, "POST", "/contact/{contactId}/versions", path_shape: "UpdateContactRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceLimitExceededException, ResourceNotFoundException],
      idempotency_token: true

    # Cancels or stops a contact with a specified contact ID based on its
    # position in the [contact
    # lifecycle](https://docs.aws.amazon.com/ground-station/latest/ug/contacts.lifecycle.html).
    #
    # For contacts that:
    #
    # - Have yet to start, the contact will be cancelled.
    # - Have started but have yet to finish, the contact will be stopped.
    rest_operation cancel_contact, "CancelContact", ::AWS::GroundStation::CancelContactRequest, ::AWS::GroundStation::ContactIdResponse, "DELETE", "/contact/{contactId}", path_shape: "CancelContactRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns a list of contacts.
    #
    # If `statusList` contains AVAILABLE, the request must include
    # `groundStation`, `missionprofileArn`, and `satelliteArn`.
    rest_operation list_contacts, "ListContacts", ::AWS::GroundStation::ListContactsRequest, ::AWS::GroundStation::ListContactsResponse, "POST", "/contacts",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Describes a specific version of a contact.
    rest_operation describe_contact_version, "DescribeContactVersion", ::AWS::GroundStation::DescribeContactVersionRequest, ::AWS::GroundStation::DescribeContactVersionResponse, "GET", "/contact/{contactId}/versions/{versionId}", path_shape: "DescribeContactVersionRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns a list of versions for a specified contact.
    rest_operation list_contact_versions, "ListContactVersions", ::AWS::GroundStation::ListContactVersionsRequest, ::AWS::GroundStation::ListContactVersionsResponse, "GET", "/contact/{contactId}/versions", path_shape: "ListContactVersionsRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Creates a `DataflowEndpoint` group containing the specified list of
    # `DataflowEndpoint` objects.
    #
    # The `name` field in each endpoint is used in your mission profile
    # `DataflowEndpointConfig` to specify which endpoints to use during a
    # contact.
    #
    # When a contact uses multiple `DataflowEndpointConfig` objects, each
    # `Config` must match a `DataflowEndpoint` in the same group.
    rest_operation create_dataflow_endpoint_group, "CreateDataflowEndpointGroup", ::AWS::GroundStation::CreateDataflowEndpointGroupRequest, ::AWS::GroundStation::DataflowEndpointGroupIdResponse, "POST", "/dataflowEndpointGroup",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns the dataflow endpoint group.
    rest_operation get_dataflow_endpoint_group, "GetDataflowEndpointGroup", ::AWS::GroundStation::GetDataflowEndpointGroupRequest, ::AWS::GroundStation::GetDataflowEndpointGroupResponse, "GET", "/dataflowEndpointGroup/{dataflowEndpointGroupId}", path_shape: "GetDataflowEndpointGroupRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Deletes a dataflow endpoint group.
    rest_operation delete_dataflow_endpoint_group, "DeleteDataflowEndpointGroup", ::AWS::GroundStation::DeleteDataflowEndpointGroupRequest, ::AWS::GroundStation::DataflowEndpointGroupIdResponse, "DELETE", "/dataflowEndpointGroup/{dataflowEndpointGroupId}", path_shape: "DeleteDataflowEndpointGroupRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns a list of `DataflowEndpoint` groups.
    rest_operation list_dataflow_endpoint_groups, "ListDataflowEndpointGroups", ::AWS::GroundStation::ListDataflowEndpointGroupsRequest, ::AWS::GroundStation::ListDataflowEndpointGroupsResponse, "GET", "/dataflowEndpointGroup",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Creates a `DataflowEndpoint` group containing the specified list of
    # Ground Station Agent based endpoints.
    #
    # The `name` field in each endpoint is used in your mission profile
    # `DataflowEndpointConfig` to specify which endpoints to use during a
    # contact.
    #
    # When a contact uses multiple `DataflowEndpointConfig` objects, each
    # `Config` must match a `DataflowEndpoint` in the same group.
    rest_operation create_dataflow_endpoint_group_v2, "CreateDataflowEndpointGroupV2", ::AWS::GroundStation::CreateDataflowEndpointGroupV2Request, ::AWS::GroundStation::CreateDataflowEndpointGroupV2Response, "POST", "/dataflowEndpointGroupV2",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException]

    # Create an ephemeris with your specified EphemerisData.
    rest_operation create_ephemeris, "CreateEphemeris", ::AWS::GroundStation::CreateEphemerisRequest, ::AWS::GroundStation::EphemerisIdResponse, "POST", "/ephemeris",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Retrieve information about an existing ephemeris.
    rest_operation describe_ephemeris, "DescribeEphemeris", ::AWS::GroundStation::DescribeEphemerisRequest, ::AWS::GroundStation::DescribeEphemerisResponse, "GET", "/ephemeris/{ephemerisId}", path_shape: "DescribeEphemerisRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Update an existing ephemeris.
    rest_operation update_ephemeris, "UpdateEphemeris", ::AWS::GroundStation::UpdateEphemerisRequest, ::AWS::GroundStation::EphemerisIdResponse, "PUT", "/ephemeris/{ephemerisId}", path_shape: "UpdateEphemerisRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Delete an ephemeris.
    rest_operation delete_ephemeris, "DeleteEphemeris", ::AWS::GroundStation::DeleteEphemerisRequest, ::AWS::GroundStation::EphemerisIdResponse, "DELETE", "/ephemeris/{ephemerisId}", path_shape: "DeleteEphemerisRequest",
      errors: [DependencyException, InvalidParameterException, ResourceInUseException, ResourceNotFoundException]

    # List your existing ephemerides.
    rest_operation list_ephemerides, "ListEphemerides", ::AWS::GroundStation::ListEphemeridesRequest, ::AWS::GroundStation::ListEphemeridesResponse, "POST", "/ephemerides",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns a list of ground stations.
    rest_operation list_ground_stations, "ListGroundStations", ::AWS::GroundStation::ListGroundStationsRequest, ::AWS::GroundStation::ListGroundStationsResponse, "GET", "/groundstation",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns a list of antennas at a specified ground station.
    rest_operation list_antennas, "ListAntennas", ::AWS::GroundStation::ListAntennasRequest, ::AWS::GroundStation::ListAntennasResponse, "GET", "/groundstation/{groundStationId}/antenna", path_shape: "ListAntennasRequest",
      errors: [DependencyException, InvalidParameterException]

    # Returns a list of reservations for a specified ground station.
    rest_operation list_ground_station_reservations, "ListGroundStationReservations", ::AWS::GroundStation::ListGroundStationReservationsRequest, ::AWS::GroundStation::ListGroundStationReservationsResponse, "GET", "/groundstation/{groundStationId}/reservation", path_shape: "ListGroundStationReservationsRequest",
      errors: [DependencyException, InvalidParameterException]

    # Creates a mission profile.
    #
    # `dataflowEdges` is a list of lists of strings. Each lower level list
    # of strings has two elements: a *from* ARN and a *to* ARN.
    rest_operation create_mission_profile, "CreateMissionProfile", ::AWS::GroundStation::CreateMissionProfileRequest, ::AWS::GroundStation::MissionProfileIdResponse, "POST", "/missionprofile",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns a mission profile.
    rest_operation get_mission_profile, "GetMissionProfile", ::AWS::GroundStation::GetMissionProfileRequest, ::AWS::GroundStation::GetMissionProfileResponse, "GET", "/missionprofile/{missionProfileId}", path_shape: "GetMissionProfileRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Updates a mission profile.
    #
    # Updating a mission profile will not update the execution parameters
    # for existing future contacts.
    rest_operation update_mission_profile, "UpdateMissionProfile", ::AWS::GroundStation::UpdateMissionProfileRequest, ::AWS::GroundStation::MissionProfileIdResponse, "PUT", "/missionprofile/{missionProfileId}", path_shape: "UpdateMissionProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Deletes a mission profile.
    rest_operation delete_mission_profile, "DeleteMissionProfile", ::AWS::GroundStation::DeleteMissionProfileRequest, ::AWS::GroundStation::MissionProfileIdResponse, "DELETE", "/missionprofile/{missionProfileId}", path_shape: "DeleteMissionProfileRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns a list of mission profiles.
    rest_operation list_mission_profiles, "ListMissionProfiles", ::AWS::GroundStation::ListMissionProfilesRequest, ::AWS::GroundStation::ListMissionProfilesResponse, "GET", "/missionprofile",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns a satellite.
    rest_operation get_satellite, "GetSatellite", ::AWS::GroundStation::GetSatelliteRequest, ::AWS::GroundStation::GetSatelliteResponse, "GET", "/satellite/{satelliteId}", path_shape: "GetSatelliteRequest",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    # Returns a list of satellites.
    rest_operation list_satellites, "ListSatellites", ::AWS::GroundStation::ListSatellitesRequest, ::AWS::GroundStation::ListSatellitesResponse, "GET", "/satellite",
      errors: [DependencyException, InvalidParameterException, ResourceNotFoundException]

    def list_configs_pages(input : ListConfigsRequest) : ::Iterator(ListConfigsResponse)
      Paginators::ListConfigs.new(self, input)
    end

    define_kwargs_overload(:list_configs_pages, ListConfigsRequest, ::Iterator(ListConfigsResponse))

    def list_configs_each_item(input : ListConfigsRequest) : ::Iterator(ConfigListItem)
      list_configs_pages(input).flat_map do |page|
        page.config_list || ::Array(ConfigListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configs_each_item, ListConfigsRequest, ::Iterator(ConfigListItem))

    def list_contacts_pages(input : ListContactsRequest) : ::Iterator(ListContactsResponse)
      Paginators::ListContacts.new(self, input)
    end

    define_kwargs_overload(:list_contacts_pages, ListContactsRequest, ::Iterator(ListContactsResponse))

    def list_contacts_each_item(input : ListContactsRequest) : ::Iterator(ContactData)
      list_contacts_pages(input).flat_map do |page|
        page.contact_list || ::Array(ContactData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contacts_each_item, ListContactsRequest, ::Iterator(ContactData))

    def list_contact_versions_pages(input : ListContactVersionsRequest) : ::Iterator(ListContactVersionsResponse)
      Paginators::ListContactVersions.new(self, input)
    end

    define_kwargs_overload(:list_contact_versions_pages, ListContactVersionsRequest, ::Iterator(ListContactVersionsResponse))

    def list_contact_versions_each_item(input : ListContactVersionsRequest) : ::Iterator(ContactVersion)
      list_contact_versions_pages(input).flat_map do |page|
        page.contact_versions_list || ::Array(ContactVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contact_versions_each_item, ListContactVersionsRequest, ::Iterator(ContactVersion))

    def list_dataflow_endpoint_groups_pages(input : ListDataflowEndpointGroupsRequest) : ::Iterator(ListDataflowEndpointGroupsResponse)
      Paginators::ListDataflowEndpointGroups.new(self, input)
    end

    define_kwargs_overload(:list_dataflow_endpoint_groups_pages, ListDataflowEndpointGroupsRequest, ::Iterator(ListDataflowEndpointGroupsResponse))

    def list_dataflow_endpoint_groups_each_item(input : ListDataflowEndpointGroupsRequest) : ::Iterator(DataflowEndpointListItem)
      list_dataflow_endpoint_groups_pages(input).flat_map do |page|
        page.dataflow_endpoint_group_list || ::Array(DataflowEndpointListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataflow_endpoint_groups_each_item, ListDataflowEndpointGroupsRequest, ::Iterator(DataflowEndpointListItem))

    def list_ephemerides_pages(input : ListEphemeridesRequest) : ::Iterator(ListEphemeridesResponse)
      Paginators::ListEphemerides.new(self, input)
    end

    define_kwargs_overload(:list_ephemerides_pages, ListEphemeridesRequest, ::Iterator(ListEphemeridesResponse))

    def list_ephemerides_each_item(input : ListEphemeridesRequest) : ::Iterator(EphemerisItem)
      list_ephemerides_pages(input).flat_map do |page|
        page.ephemerides || ::Array(EphemerisItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ephemerides_each_item, ListEphemeridesRequest, ::Iterator(EphemerisItem))

    def list_ground_stations_pages(input : ListGroundStationsRequest) : ::Iterator(ListGroundStationsResponse)
      Paginators::ListGroundStations.new(self, input)
    end

    define_kwargs_overload(:list_ground_stations_pages, ListGroundStationsRequest, ::Iterator(ListGroundStationsResponse))

    def list_ground_stations_each_item(input : ListGroundStationsRequest) : ::Iterator(GroundStationData)
      list_ground_stations_pages(input).flat_map do |page|
        page.ground_station_list || ::Array(GroundStationData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ground_stations_each_item, ListGroundStationsRequest, ::Iterator(GroundStationData))

    def list_antennas_pages(input : ListAntennasRequest) : ::Iterator(ListAntennasResponse)
      Paginators::ListAntennas.new(self, input)
    end

    define_kwargs_overload(:list_antennas_pages, ListAntennasRequest, ::Iterator(ListAntennasResponse))

    def list_antennas_each_item(input : ListAntennasRequest) : ::Iterator(AntennaListItem)
      list_antennas_pages(input).flat_map do |page|
        page.antenna_list || ::Array(AntennaListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_antennas_each_item, ListAntennasRequest, ::Iterator(AntennaListItem))

    def list_ground_station_reservations_pages(input : ListGroundStationReservationsRequest) : ::Iterator(ListGroundStationReservationsResponse)
      Paginators::ListGroundStationReservations.new(self, input)
    end

    define_kwargs_overload(:list_ground_station_reservations_pages, ListGroundStationReservationsRequest, ::Iterator(ListGroundStationReservationsResponse))

    def list_ground_station_reservations_each_item(input : ListGroundStationReservationsRequest) : ::Iterator(GroundStationReservationListItem)
      list_ground_station_reservations_pages(input).flat_map do |page|
        page.reservation_list || ::Array(GroundStationReservationListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ground_station_reservations_each_item, ListGroundStationReservationsRequest, ::Iterator(GroundStationReservationListItem))

    def list_mission_profiles_pages(input : ListMissionProfilesRequest) : ::Iterator(ListMissionProfilesResponse)
      Paginators::ListMissionProfiles.new(self, input)
    end

    define_kwargs_overload(:list_mission_profiles_pages, ListMissionProfilesRequest, ::Iterator(ListMissionProfilesResponse))

    def list_mission_profiles_each_item(input : ListMissionProfilesRequest) : ::Iterator(MissionProfileListItem)
      list_mission_profiles_pages(input).flat_map do |page|
        page.mission_profile_list || ::Array(MissionProfileListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_mission_profiles_each_item, ListMissionProfilesRequest, ::Iterator(MissionProfileListItem))

    def list_satellites_pages(input : ListSatellitesRequest) : ::Iterator(ListSatellitesResponse)
      Paginators::ListSatellites.new(self, input)
    end

    define_kwargs_overload(:list_satellites_pages, ListSatellitesRequest, ::Iterator(ListSatellitesResponse))

    def list_satellites_each_item(input : ListSatellitesRequest) : ::Iterator(SatelliteListItem)
      list_satellites_pages(input).flat_map do |page|
        page.satellites || ::Array(SatelliteListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_satellites_each_item, ListSatellitesRequest, ::Iterator(SatelliteListItem))

    # Waits until a contact has been scheduled
    def wait_until_contact_scheduled(input : DescribeContactRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeContactResponse
      AWS::Waiters.poll(
        waiter_name: "ContactScheduled",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 900.seconds,
      ) do
        __output : DescribeContactResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_contact(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.contact_status).try { |__v| __v.to_s == "FAILED_TO_SCHEDULE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.contact_status).try { |__v| __v.to_s == "SCHEDULED" }))))
          __matched_state = "success"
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
      end.as(DescribeContactResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_contact_scheduled, DescribeContactRequest, DescribeContactResponse)

    # Waits until a contact has been updated
    def wait_until_contact_updated(input : DescribeContactVersionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeContactVersionResponse
      AWS::Waiters.poll(
        waiter_name: "ContactUpdated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 900.seconds,
      ) do
        __output : DescribeContactVersionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_contact_version(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.version).try(&.status).try { |__v| __v.to_s == "FAILED_TO_UPDATE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.version).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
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
      end.as(DescribeContactVersionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_contact_updated, DescribeContactVersionRequest, DescribeContactVersionResponse)
    OPERATIONS = {
      {name: :get_agent_task_response_url, input: GetAgentTaskResponseUrlRequest, output: GetAgentTaskResponseUrlResponse, kind: :request},
      {name: :get_minute_usage, input: GetMinuteUsageRequest, output: GetMinuteUsageResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :register_agent, input: RegisterAgentRequest, output: RegisterAgentResponse, kind: :request},
      {name: :get_agent_configuration, input: GetAgentConfigurationRequest, output: GetAgentConfigurationResponse, kind: :request},
      {name: :update_agent_status, input: UpdateAgentStatusRequest, output: UpdateAgentStatusResponse, kind: :request},
      {name: :create_config, input: CreateConfigRequest, output: ConfigIdResponse, kind: :request},
      {name: :get_config, input: GetConfigRequest, output: GetConfigResponse, kind: :request},
      {name: :update_config, input: UpdateConfigRequest, output: ConfigIdResponse, kind: :request},
      {name: :delete_config, input: DeleteConfigRequest, output: ConfigIdResponse, kind: :request},
      {name: :list_configs, input: ListConfigsRequest, output: ListConfigsResponse, kind: :request},
      {name: :reserve_contact, input: ReserveContactRequest, output: ContactIdResponse, kind: :request},
      {name: :describe_contact, input: DescribeContactRequest, output: DescribeContactResponse, kind: :request},
      {name: :update_contact, input: UpdateContactRequest, output: UpdateContactResponse, kind: :request},
      {name: :cancel_contact, input: CancelContactRequest, output: ContactIdResponse, kind: :request},
      {name: :list_contacts, input: ListContactsRequest, output: ListContactsResponse, kind: :request},
      {name: :describe_contact_version, input: DescribeContactVersionRequest, output: DescribeContactVersionResponse, kind: :request},
      {name: :list_contact_versions, input: ListContactVersionsRequest, output: ListContactVersionsResponse, kind: :request},
      {name: :create_dataflow_endpoint_group, input: CreateDataflowEndpointGroupRequest, output: DataflowEndpointGroupIdResponse, kind: :request},
      {name: :get_dataflow_endpoint_group, input: GetDataflowEndpointGroupRequest, output: GetDataflowEndpointGroupResponse, kind: :request},
      {name: :delete_dataflow_endpoint_group, input: DeleteDataflowEndpointGroupRequest, output: DataflowEndpointGroupIdResponse, kind: :request},
      {name: :list_dataflow_endpoint_groups, input: ListDataflowEndpointGroupsRequest, output: ListDataflowEndpointGroupsResponse, kind: :request},
      {name: :create_dataflow_endpoint_group_v2, input: CreateDataflowEndpointGroupV2Request, output: CreateDataflowEndpointGroupV2Response, kind: :request},
      {name: :create_ephemeris, input: CreateEphemerisRequest, output: EphemerisIdResponse, kind: :request},
      {name: :describe_ephemeris, input: DescribeEphemerisRequest, output: DescribeEphemerisResponse, kind: :request},
      {name: :update_ephemeris, input: UpdateEphemerisRequest, output: EphemerisIdResponse, kind: :request},
      {name: :delete_ephemeris, input: DeleteEphemerisRequest, output: EphemerisIdResponse, kind: :request},
      {name: :list_ephemerides, input: ListEphemeridesRequest, output: ListEphemeridesResponse, kind: :request},
      {name: :list_ground_stations, input: ListGroundStationsRequest, output: ListGroundStationsResponse, kind: :request},
      {name: :list_antennas, input: ListAntennasRequest, output: ListAntennasResponse, kind: :request},
      {name: :list_ground_station_reservations, input: ListGroundStationReservationsRequest, output: ListGroundStationReservationsResponse, kind: :request},
      {name: :create_mission_profile, input: CreateMissionProfileRequest, output: MissionProfileIdResponse, kind: :request},
      {name: :get_mission_profile, input: GetMissionProfileRequest, output: GetMissionProfileResponse, kind: :request},
      {name: :update_mission_profile, input: UpdateMissionProfileRequest, output: MissionProfileIdResponse, kind: :request},
      {name: :delete_mission_profile, input: DeleteMissionProfileRequest, output: MissionProfileIdResponse, kind: :request},
      {name: :list_mission_profiles, input: ListMissionProfilesRequest, output: ListMissionProfilesResponse, kind: :request},
      {name: :get_satellite, input: GetSatelliteRequest, output: GetSatelliteResponse, kind: :request},
      {name: :list_satellites, input: ListSatellitesRequest, output: ListSatellitesResponse, kind: :request},
    }
  end
end
