require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::BackupGateway
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("BackupOnPremises_v20210101", "backup-gateway", config, sdk_id: "Backup Gateway")
    end

    # Lists the tags applied to the resource identified by its Amazon
    # Resource Name (ARN).
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::BackupGateway::ListTagsForResourceRequest, ::AWS::BackupGateway::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Tag the resource.
    cbor_operation tag_resource, "TagResource", ::AWS::BackupGateway::TagResourceRequest, ::AWS::BackupGateway::TagResourceResponse,
      errors: [ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Removes tags from the resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::BackupGateway::UntagResourceRequest, ::AWS::BackupGateway::UntagResourceResponse,
      errors: [ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a backup gateway. After you create a gateway, you can
    # associate it with a server using the `AssociateGatewayToServer`
    # operation.
    cbor_operation create_gateway, "CreateGateway", ::AWS::BackupGateway::CreateGatewayRequest, ::AWS::BackupGateway::CreateGatewayResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # By providing the ARN (Amazon Resource Name), this API returns the
    # gateway.
    cbor_operation get_gateway, "GetGateway", ::AWS::BackupGateway::GetGatewayRequest, ::AWS::BackupGateway::GetGatewayResponse,
      errors: [ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Updates a gateway's name. Specify which gateway to update using the
    # Amazon Resource Name (ARN) of the gateway in your request.
    cbor_operation update_gateway_information, "UpdateGatewayInformation", ::AWS::BackupGateway::UpdateGatewayInformationRequest, ::AWS::BackupGateway::UpdateGatewayInformationResponse,
      errors: [ConflictException, ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a backup gateway.
    cbor_operation delete_gateway, "DeleteGateway", ::AWS::BackupGateway::DeleteGatewayRequest, ::AWS::BackupGateway::DeleteGatewayResponse,
      errors: [ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Lists backup gateways owned by an Amazon Web Services account in an
    # Amazon Web Services Region. The returned list is ordered by gateway
    # Amazon Resource Name (ARN).
    cbor_operation list_gateways, "ListGateways", ::AWS::BackupGateway::ListGatewaysRequest, ::AWS::BackupGateway::ListGatewaysResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Associates a backup gateway with your server. After you complete the
    # association process, you can back up and restore your VMs through the
    # gateway.
    cbor_operation associate_gateway_to_server, "AssociateGatewayToServer", ::AWS::BackupGateway::AssociateGatewayToServerRequest, ::AWS::BackupGateway::AssociateGatewayToServerResponse,
      errors: [ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Disassociates a backup gateway from the specified server. After the
    # disassociation process finishes, the gateway can no longer access the
    # virtual machines on the server.
    cbor_operation disassociate_gateway_from_server, "DisassociateGatewayFromServer", ::AWS::BackupGateway::DisassociateGatewayFromServerRequest, ::AWS::BackupGateway::DisassociateGatewayFromServerResponse,
      errors: [ConflictException, ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Set the maintenance start time for a gateway.
    cbor_operation put_maintenance_start_time, "PutMaintenanceStartTime", ::AWS::BackupGateway::PutMaintenanceStartTimeRequest, ::AWS::BackupGateway::PutMaintenanceStartTimeResponse,
      errors: [ConflictException, ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Tests your hypervisor configuration to validate that backup gateway
    # can connect with the hypervisor and its resources.
    cbor_operation test_hypervisor_configuration, "TestHypervisorConfiguration", ::AWS::BackupGateway::TestHypervisorConfigurationRequest, ::AWS::BackupGateway::TestHypervisorConfigurationResponse,
      errors: [ConflictException, ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Updates the gateway virtual machine (VM) software. The request
    # immediately triggers the software update.
    #
    # **Note:**
    #
    # When you make this request, you get a `200 OK` success response
    # immediately. However, it might take some time for the update to
    # complete.
    cbor_operation update_gateway_software_now, "UpdateGatewaySoftwareNow", ::AWS::BackupGateway::UpdateGatewaySoftwareNowRequest, ::AWS::BackupGateway::UpdateGatewaySoftwareNowResponse,
      errors: [ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the bandwidth rate limit schedule for a specified gateway.
    # By default, gateways do not have bandwidth rate limit schedules, which
    # means no bandwidth rate limiting is in effect. Use this to get a
    # gateway's bandwidth rate limit schedule.
    cbor_operation get_bandwidth_rate_limit_schedule, "GetBandwidthRateLimitSchedule", ::AWS::BackupGateway::GetBandwidthRateLimitScheduleRequest, ::AWS::BackupGateway::GetBandwidthRateLimitScheduleResponse,
      errors: [ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # This action sets the bandwidth rate limit schedule for a specified
    # gateway. By default, gateways do not have a bandwidth rate limit
    # schedule, which means no bandwidth rate limiting is in effect. Use
    # this to initiate a gateway's bandwidth rate limit schedule.
    cbor_operation put_bandwidth_rate_limit_schedule, "PutBandwidthRateLimitSchedule", ::AWS::BackupGateway::PutBandwidthRateLimitScheduleRequest, ::AWS::BackupGateway::PutBandwidthRateLimitScheduleResponse,
      errors: [ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Connect to a hypervisor by importing its configuration.
    cbor_operation import_hypervisor_configuration, "ImportHypervisorConfiguration", ::AWS::BackupGateway::ImportHypervisorConfigurationRequest, ::AWS::BackupGateway::ImportHypervisorConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # This action requests information about the specified hypervisor to
    # which the gateway will connect. A hypervisor is hardware, software, or
    # firmware that creates and manages virtual machines, and allocates
    # resources to them.
    cbor_operation get_hypervisor, "GetHypervisor", ::AWS::BackupGateway::GetHypervisorRequest, ::AWS::BackupGateway::GetHypervisorResponse,
      errors: [ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Updates a hypervisor metadata, including its host, username, and
    # password. Specify which hypervisor to update using the Amazon Resource
    # Name (ARN) of the hypervisor in your request.
    cbor_operation update_hypervisor, "UpdateHypervisor", ::AWS::BackupGateway::UpdateHypervisorRequest, ::AWS::BackupGateway::UpdateHypervisorResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a hypervisor.
    cbor_operation delete_hypervisor, "DeleteHypervisor", ::AWS::BackupGateway::DeleteHypervisorRequest, ::AWS::BackupGateway::DeleteHypervisorResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Lists your hypervisors.
    cbor_operation list_hypervisors, "ListHypervisors", ::AWS::BackupGateway::ListHypervisorsRequest, ::AWS::BackupGateway::ListHypervisorsResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # This action sends a request to sync metadata across the specified
    # virtual machines.
    cbor_operation start_virtual_machines_metadata_sync, "StartVirtualMachinesMetadataSync", ::AWS::BackupGateway::StartVirtualMachinesMetadataSyncRequest, ::AWS::BackupGateway::StartVirtualMachinesMetadataSyncResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # This action retrieves the property mappings for the specified
    # hypervisor. A hypervisor property mapping displays the relationship of
    # entity properties available from the hypervisor to the properties
    # available in Amazon Web Services.
    cbor_operation get_hypervisor_property_mappings, "GetHypervisorPropertyMappings", ::AWS::BackupGateway::GetHypervisorPropertyMappingsRequest, ::AWS::BackupGateway::GetHypervisorPropertyMappingsResponse,
      errors: [ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # This action sets the property mappings for the specified hypervisor. A
    # hypervisor property mapping displays the relationship of entity
    # properties available from the hypervisor to the properties available
    # in Amazon Web Services.
    cbor_operation put_hypervisor_property_mappings, "PutHypervisorPropertyMappings", ::AWS::BackupGateway::PutHypervisorPropertyMappingsRequest, ::AWS::BackupGateway::PutHypervisorPropertyMappingsResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # By providing the ARN (Amazon Resource Name), this API returns the
    # virtual machine.
    cbor_operation get_virtual_machine, "GetVirtualMachine", ::AWS::BackupGateway::GetVirtualMachineRequest, ::AWS::BackupGateway::GetVirtualMachineResponse,
      errors: [ResourceNotFoundException, InternalServerException, ThrottlingException, ValidationException]

    # Lists your virtual machines.
    cbor_operation list_virtual_machines, "ListVirtualMachines", ::AWS::BackupGateway::ListVirtualMachinesRequest, ::AWS::BackupGateway::ListVirtualMachinesResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    def list_gateways_pages(input : ListGatewaysRequest) : ::Iterator(ListGatewaysResponse)
      Paginators::ListGateways.new(self, input)
    end

    define_kwargs_overload(:list_gateways_pages, ListGatewaysRequest, ::Iterator(ListGatewaysResponse))

    def list_gateways_each_item(input : ListGatewaysRequest) : ::Iterator(Gateway)
      list_gateways_pages(input).flat_map do |page|
        page.gateways || ::Array(Gateway?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateways_each_item, ListGatewaysRequest, ::Iterator(Gateway))

    def list_hypervisors_pages(input : ListHypervisorsRequest) : ::Iterator(ListHypervisorsResponse)
      Paginators::ListHypervisors.new(self, input)
    end

    define_kwargs_overload(:list_hypervisors_pages, ListHypervisorsRequest, ::Iterator(ListHypervisorsResponse))

    def list_hypervisors_each_item(input : ListHypervisorsRequest) : ::Iterator(Hypervisor)
      list_hypervisors_pages(input).flat_map do |page|
        page.hypervisors || ::Array(Hypervisor?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hypervisors_each_item, ListHypervisorsRequest, ::Iterator(Hypervisor))

    def list_virtual_machines_pages(input : ListVirtualMachinesRequest) : ::Iterator(ListVirtualMachinesResponse)
      Paginators::ListVirtualMachines.new(self, input)
    end

    define_kwargs_overload(:list_virtual_machines_pages, ListVirtualMachinesRequest, ::Iterator(ListVirtualMachinesResponse))

    def list_virtual_machines_each_item(input : ListVirtualMachinesRequest) : ::Iterator(VirtualMachine)
      list_virtual_machines_pages(input).flat_map do |page|
        page.virtual_machines || ::Array(VirtualMachine?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_virtual_machines_each_item, ListVirtualMachinesRequest, ::Iterator(VirtualMachine))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_gateway, input: CreateGatewayRequest, output: CreateGatewayResponse, kind: :request},
      {name: :get_gateway, input: GetGatewayRequest, output: GetGatewayResponse, kind: :request},
      {name: :update_gateway_information, input: UpdateGatewayInformationRequest, output: UpdateGatewayInformationResponse, kind: :request},
      {name: :delete_gateway, input: DeleteGatewayRequest, output: DeleteGatewayResponse, kind: :request},
      {name: :list_gateways, input: ListGatewaysRequest, output: ListGatewaysResponse, kind: :request},
      {name: :associate_gateway_to_server, input: AssociateGatewayToServerRequest, output: AssociateGatewayToServerResponse, kind: :request},
      {name: :disassociate_gateway_from_server, input: DisassociateGatewayFromServerRequest, output: DisassociateGatewayFromServerResponse, kind: :request},
      {name: :put_maintenance_start_time, input: PutMaintenanceStartTimeRequest, output: PutMaintenanceStartTimeResponse, kind: :request},
      {name: :test_hypervisor_configuration, input: TestHypervisorConfigurationRequest, output: TestHypervisorConfigurationResponse, kind: :request},
      {name: :update_gateway_software_now, input: UpdateGatewaySoftwareNowRequest, output: UpdateGatewaySoftwareNowResponse, kind: :request},
      {name: :get_bandwidth_rate_limit_schedule, input: GetBandwidthRateLimitScheduleRequest, output: GetBandwidthRateLimitScheduleResponse, kind: :request},
      {name: :put_bandwidth_rate_limit_schedule, input: PutBandwidthRateLimitScheduleRequest, output: PutBandwidthRateLimitScheduleResponse, kind: :request},
      {name: :import_hypervisor_configuration, input: ImportHypervisorConfigurationRequest, output: ImportHypervisorConfigurationResponse, kind: :request},
      {name: :get_hypervisor, input: GetHypervisorRequest, output: GetHypervisorResponse, kind: :request},
      {name: :update_hypervisor, input: UpdateHypervisorRequest, output: UpdateHypervisorResponse, kind: :request},
      {name: :delete_hypervisor, input: DeleteHypervisorRequest, output: DeleteHypervisorResponse, kind: :request},
      {name: :list_hypervisors, input: ListHypervisorsRequest, output: ListHypervisorsResponse, kind: :request},
      {name: :start_virtual_machines_metadata_sync, input: StartVirtualMachinesMetadataSyncRequest, output: StartVirtualMachinesMetadataSyncResponse, kind: :request},
      {name: :get_hypervisor_property_mappings, input: GetHypervisorPropertyMappingsRequest, output: GetHypervisorPropertyMappingsResponse, kind: :request},
      {name: :put_hypervisor_property_mappings, input: PutHypervisorPropertyMappingsRequest, output: PutHypervisorPropertyMappingsResponse, kind: :request},
      {name: :get_virtual_machine, input: GetVirtualMachineRequest, output: GetVirtualMachineResponse, kind: :request},
      {name: :list_virtual_machines, input: ListVirtualMachinesRequest, output: ListVirtualMachinesResponse, kind: :request},
    }
  end
end
