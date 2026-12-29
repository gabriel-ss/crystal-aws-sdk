require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Evs
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonElasticVMwareService", "evs", "1.0", config, sdk_id: "evs")
    end

    private RETRYABLE_ERRORS_GETACCOUNTSETTINGS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETVERSIONS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTACCOUNTSETTINGS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEEIPTOVLAN         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENTITLEMENT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENTCONNECTOR = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENTHOST      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENTITLEMENT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENTCONNECTOR = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEEIPFROMVLAN    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDEPOTURL                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENTCONNECTOR = ::Set(::String){"ThrottlingException"}
    # Returns the configured EVS settings for your Amazon Web Services
    # account in the specified Amazon Web Services Region. If no settings
    # have been set, an empty list is returned.
    json_operation get_account_settings, "GetAccountSettings", ::AWS::Evs::GetAccountSettingsRequest, ::AWS::Evs::GetAccountSettingsResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCOUNTSETTINGS}

    # Returns information about VCF versions, ESX versions and EC2 instance
    # types provided by Amazon EVS. For each VCF version, the response also
    # includes the default ESX version and provided EC2 instance types.
    json_operation get_versions, "GetVersions", ::AWS::Evs::GetVersionsRequest, ::AWS::Evs::GetVersionsResponse,
      errors: [InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETVERSIONS}

    # Lists the tags for an Amazon EVS resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Evs::ListTagsForResourceRequest, ::AWS::Evs::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException]

    # Creates or updates account-level EVS settings for your Amazon Web
    # Services account in the specified Amazon Web Services Region.
    #
    # EVS settings included in the request are created or overwritten.
    # Settings omitted from the request retain their current values.
    json_operation put_account_settings, "PutAccountSettings", ::AWS::Evs::PutAccountSettingsRequest, ::AWS::Evs::PutAccountSettingsResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTACCOUNTSETTINGS}

    # Associates the specified tags to an Amazon EVS resource with the
    # specified `resourceArn`. If existing tags on a resource are not
    # specified in the request parameters, they aren't changed. When a
    # resource is deleted, the tags associated with that resource are also
    # deleted. Tags that you create for Amazon EVS resources don't propagate
    # to any other resources associated with the environment. For example,
    # if you tag an environment with this operation, that tag doesn't
    # automatically propagate to the VLAN subnets and hosts associated with
    # the environment.
    json_operation tag_resource, "TagResource", ::AWS::Evs::TagResourceRequest, ::AWS::Evs::TagResourceResponse,
      errors: [ResourceNotFoundException, ServiceQuotaExceededException, TagPolicyException, TooManyTagsException]

    # Deletes specified tags from an Amazon EVS resource.
    json_operation untag_resource, "UntagResource", ::AWS::Evs::UntagResourceRequest, ::AWS::Evs::UntagResourceResponse,
      errors: [ResourceNotFoundException, TagPolicyException]

    # Creates an Amazon EVS environment that runs VCF software, such as SDDC
    # Manager, NSX Manager, and vCenter Server.
    #
    # **Note:**
    #
    # When you specify `SELF_DEPLOYED` for `vcfVersion`, Amazon EVS
    # provisions only the VLAN subnets; no hosts are added and no VCF
    # installation is performed. After the environment is created, you can
    # add hosts with `CreateEnvironmentHost` and install VCF yourself. The
    # `licenseInfo`, `hosts`, `vcfHostnames`, `siteId`, and
    # `connectivityInfo` parameters are not supported in this mode.
    #
    # When you specify any other VCF version, Amazon EVS installs and
    # configures VCF for you. For more information, see [Self-deployed
    # mode](https://docs.aws.amazon.com/evs/latest/userguide/getting-started-self-deployed.html)
    # in the *Amazon EVS User Guide*.
    #
    # **Important:**
    #
    # When Amazon EVS installs VCF, the default ESX version for the selected
    # VCF version will be used. After a host is added with a specific ESX
    # version, it can only be upgraded using vCenter Lifecycle Manager.
    #
    # **Note:**
    #
    # You cannot use the `dedicatedHostId` and `placementGroupId` parameters
    # together in the same `CreateEnvironment` action. This results in a
    # `ValidationException` response.
    json_operation create_environment, "CreateEnvironment", ::AWS::Evs::CreateEnvironmentRequest, ::AWS::Evs::CreateEnvironmentResponse,
      errors: [ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Returns a description of the specified environment.
    json_operation get_environment, "GetEnvironment", ::AWS::Evs::GetEnvironmentRequest, ::AWS::Evs::GetEnvironmentResponse,
      errors: [ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an Amazon EVS environment.
    #
    # Amazon EVS environments will only be enabled for deletion once the
    # hosts are deleted. You can delete hosts using the
    # `DeleteEnvironmentHost` action.
    #
    # Environment deletion also deletes the associated Amazon EVS VLAN
    # subnets and Amazon Web Services Secrets Manager secrets that Amazon
    # EVS created. Amazon Web Services resources that you create are not
    # deleted. These resources may continue to incur costs.
    json_operation delete_environment, "DeleteEnvironment", ::AWS::Evs::DeleteEnvironmentRequest, ::AWS::Evs::DeleteEnvironmentResponse,
      errors: [ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Lists the Amazon EVS environments in your Amazon Web Services account
    # in the specified Amazon Web Services Region.
    json_operation list_environments, "ListEnvironments", ::AWS::Evs::ListEnvironmentsRequest, ::AWS::Evs::ListEnvironmentsResponse,
      errors: [ValidationException]

    # Associates an Elastic IP address with a public HCX VLAN. This
    # operation is only allowed for public HCX VLANs at this time.
    json_operation associate_eip_to_vlan, "AssociateEipToVlan", ::AWS::Evs::AssociateEipToVlanRequest, ::AWS::Evs::AssociateEipToVlanResponse,
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEEIPTOVLAN},
      idempotency_token: true

    # Creates a Windows Server License entitlement for virtual machines in
    # an Amazon EVS environment using the provided vCenter Server connector.
    # This is an asynchronous operation. Amazon EVS validates the specified
    # virtual machines before starting usage tracking.
    json_operation create_entitlement, "CreateEntitlement", ::AWS::Evs::CreateEntitlementRequest, ::AWS::Evs::CreateEntitlementResponse,
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEENTITLEMENT},
      idempotency_token: true

    # Creates a connector for an Amazon EVS environment. A connector allows
    # the Amazon EVS control plane to interface with VCF appliances using a
    # fully qualified domain name.
    #
    # You can create only one connector of each type per environment. For
    # environments where Amazon EVS installs VCF, the `SDDC_MANAGER`
    # connector is created automatically.
    #
    # **Note:**
    #
    # Amazon EVS requires an active connector to SDDC Manager or VCF
    # Operations Manager to monitor environment health and license
    # compliance.
    json_operation create_environment_connector, "CreateEnvironmentConnector", ::AWS::Evs::CreateEnvironmentConnectorRequest, ::AWS::Evs::CreateEnvironmentConnectorResponse,
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENTCONNECTOR},
      idempotency_token: true

    # Creates an ESX host and adds it to an Amazon EVS environment.
    #
    # This action can only be used after the Amazon EVS environment is
    # deployed.
    #
    # You can use the `dedicatedHostId` parameter to specify an Amazon EC2
    # Dedicated Host for ESX host creation.
    #
    # You can use the `placementGroupId` parameter to specify a cluster or
    # partition placement group to launch EC2 instances into.
    #
    # **Note:**
    #
    # If you don't specify an ESX version when adding hosts using
    # `CreateEnvironmentHost` action, Amazon EVS automatically uses the
    # default ESX version for your environment's VCF version. To find the
    # available ESX versions for a particular VCF version, use the
    # `GetVersions` action.
    #
    # You cannot use the `dedicatedHostId` and `placementGroupId` parameters
    # together in the same `CreateEnvironmentHost` action. This results in a
    # `ValidationException` response.
    json_operation create_environment_host, "CreateEnvironmentHost", ::AWS::Evs::CreateEnvironmentHostRequest, ::AWS::Evs::CreateEnvironmentHostResponse,
      errors: [ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENTHOST},
      idempotency_token: true

    # Deletes a Windows Server License entitlement for virtual machines in
    # an Amazon EVS environment. Deleting an entitlement stops usage
    # tracking for the specified virtual machines.
    json_operation delete_entitlement, "DeleteEntitlement", ::AWS::Evs::DeleteEntitlementRequest, ::AWS::Evs::DeleteEntitlementResponse,
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENTITLEMENT},
      idempotency_token: true

    # Deletes a connector from an Amazon EVS environment.
    #
    # **Note:**
    #
    # Before deleting a connector, you must remove all entitlements that are
    # associated with the same vCenter.
    json_operation delete_environment_connector, "DeleteEnvironmentConnector", ::AWS::Evs::DeleteEnvironmentConnectorRequest, ::AWS::Evs::DeleteEnvironmentConnectorResponse,
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENTCONNECTOR},
      idempotency_token: true

    # Deletes a host from an Amazon EVS environment.
    #
    # **Note:**
    #
    # Before deleting a host, you must unassign and decommission the host
    # from within the SDDC Manager user interface. Not doing so could impact
    # the availability of your virtual machines or result in data loss.
    json_operation delete_environment_host, "DeleteEnvironmentHost", ::AWS::Evs::DeleteEnvironmentHostRequest, ::AWS::Evs::DeleteEnvironmentHostResponse,
      errors: [ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Disassociates an Elastic IP address from a public HCX VLAN. This
    # operation is only allowed for public HCX VLANs at this time.
    json_operation disassociate_eip_from_vlan, "DisassociateEipFromVlan", ::AWS::Evs::DisassociateEipFromVlanRequest, ::AWS::Evs::DisassociateEipFromVlanResponse,
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEEIPFROMVLAN},
      idempotency_token: true

    # Returns a URL and authentication token for accessing the Amazon EVS
    # Custom Addon depot. Configure the depot URL as a download source in
    # vSphere Lifecycle Manager (vLCM) to sync and install the Amazon EVS
    # Custom Addon.
    #
    # The depot URL remains active until you rotate the authentication token
    # by calling this action with `rotate` set to `true`.
    json_operation get_depot_url, "GetDepotUrl", ::AWS::Evs::GetDepotUrlRequest, ::AWS::Evs::GetDepotUrlResponse,
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDEPOTURL}

    # Lists the connectors within an environment. Returns the status of each
    # connector and its applicable checks, among other connector details.
    json_operation list_environment_connectors, "ListEnvironmentConnectors", ::AWS::Evs::ListEnvironmentConnectorsRequest, ::AWS::Evs::ListEnvironmentConnectorsResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # List the hosts within an environment.
    json_operation list_environment_hosts, "ListEnvironmentHosts", ::AWS::Evs::ListEnvironmentHostsRequest, ::AWS::Evs::ListEnvironmentHostsResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Lists environment VLANs that are associated with the specified
    # environment.
    json_operation list_environment_vlans, "ListEnvironmentVlans", ::AWS::Evs::ListEnvironmentVlansRequest, ::AWS::Evs::ListEnvironmentVlansResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Lists the Windows Server License entitlements for virtual machines in
    # an Amazon EVS environment. Returns existing entitlements for virtual
    # machines associated with the specified environment and connector.
    json_operation list_vm_entitlements, "ListVmEntitlements", ::AWS::Evs::ListVmEntitlementsRequest, ::AWS::Evs::ListVmEntitlementsResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Updates a connector for an Amazon EVS environment. You can update the
    # Amazon Web Services Secrets Manager secret ARN or the appliance FQDN
    # to reconfigure the connector metadata.
    #
    # **Note:**
    #
    # You cannot update both the secret and the FQDN in the same request.
    json_operation update_environment_connector, "UpdateEnvironmentConnector", ::AWS::Evs::UpdateEnvironmentConnectorRequest, ::AWS::Evs::UpdateEnvironmentConnectorResponse,
      errors: [ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENTCONNECTOR},
      idempotency_token: true

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(EnvironmentSummary)
      list_environments_pages(input).flat_map do |page|
        page.environment_summaries || ::Array(EnvironmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(EnvironmentSummary))

    def list_environment_connectors_pages(input : ListEnvironmentConnectorsRequest) : ::Iterator(ListEnvironmentConnectorsResponse)
      Paginators::ListEnvironmentConnectors.new(self, input)
    end

    define_kwargs_overload(:list_environment_connectors_pages, ListEnvironmentConnectorsRequest, ::Iterator(ListEnvironmentConnectorsResponse))

    def list_environment_connectors_each_item(input : ListEnvironmentConnectorsRequest) : ::Iterator(Connector)
      list_environment_connectors_pages(input).flat_map do |page|
        page.connectors || ::Array(Connector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_connectors_each_item, ListEnvironmentConnectorsRequest, ::Iterator(Connector))

    def list_environment_hosts_pages(input : ListEnvironmentHostsRequest) : ::Iterator(ListEnvironmentHostsResponse)
      Paginators::ListEnvironmentHosts.new(self, input)
    end

    define_kwargs_overload(:list_environment_hosts_pages, ListEnvironmentHostsRequest, ::Iterator(ListEnvironmentHostsResponse))

    def list_environment_hosts_each_item(input : ListEnvironmentHostsRequest) : ::Iterator(Host)
      list_environment_hosts_pages(input).flat_map do |page|
        page.environment_hosts || ::Array(Host?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_hosts_each_item, ListEnvironmentHostsRequest, ::Iterator(Host))

    def list_environment_vlans_pages(input : ListEnvironmentVlansRequest) : ::Iterator(ListEnvironmentVlansResponse)
      Paginators::ListEnvironmentVlans.new(self, input)
    end

    define_kwargs_overload(:list_environment_vlans_pages, ListEnvironmentVlansRequest, ::Iterator(ListEnvironmentVlansResponse))

    def list_environment_vlans_each_item(input : ListEnvironmentVlansRequest) : ::Iterator(Vlan)
      list_environment_vlans_pages(input).flat_map do |page|
        page.environment_vlans || ::Array(Vlan?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_vlans_each_item, ListEnvironmentVlansRequest, ::Iterator(Vlan))

    def list_vm_entitlements_pages(input : ListVmEntitlementsRequest) : ::Iterator(ListVmEntitlementsResponse)
      Paginators::ListVmEntitlements.new(self, input)
    end

    define_kwargs_overload(:list_vm_entitlements_pages, ListVmEntitlementsRequest, ::Iterator(ListVmEntitlementsResponse))

    def list_vm_entitlements_each_item(input : ListVmEntitlementsRequest) : ::Iterator(VmEntitlement)
      list_vm_entitlements_pages(input).flat_map do |page|
        page.entitlements || ::Array(VmEntitlement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vm_entitlements_each_item, ListVmEntitlementsRequest, ::Iterator(VmEntitlement))
    OPERATIONS = {
      {name: :get_account_settings, input: GetAccountSettingsRequest, output: GetAccountSettingsResponse, kind: :request},
      {name: :get_versions, input: GetVersionsRequest, output: GetVersionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_account_settings, input: PutAccountSettingsRequest, output: PutAccountSettingsResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_environment, input: CreateEnvironmentRequest, output: CreateEnvironmentResponse, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: GetEnvironmentResponse, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: DeleteEnvironmentResponse, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
      {name: :associate_eip_to_vlan, input: AssociateEipToVlanRequest, output: AssociateEipToVlanResponse, kind: :request},
      {name: :create_entitlement, input: CreateEntitlementRequest, output: CreateEntitlementResponse, kind: :request},
      {name: :create_environment_connector, input: CreateEnvironmentConnectorRequest, output: CreateEnvironmentConnectorResponse, kind: :request},
      {name: :create_environment_host, input: CreateEnvironmentHostRequest, output: CreateEnvironmentHostResponse, kind: :request},
      {name: :delete_entitlement, input: DeleteEntitlementRequest, output: DeleteEntitlementResponse, kind: :request},
      {name: :delete_environment_connector, input: DeleteEnvironmentConnectorRequest, output: DeleteEnvironmentConnectorResponse, kind: :request},
      {name: :delete_environment_host, input: DeleteEnvironmentHostRequest, output: DeleteEnvironmentHostResponse, kind: :request},
      {name: :disassociate_eip_from_vlan, input: DisassociateEipFromVlanRequest, output: DisassociateEipFromVlanResponse, kind: :request},
      {name: :get_depot_url, input: GetDepotUrlRequest, output: GetDepotUrlResponse, kind: :request},
      {name: :list_environment_connectors, input: ListEnvironmentConnectorsRequest, output: ListEnvironmentConnectorsResponse, kind: :request},
      {name: :list_environment_hosts, input: ListEnvironmentHostsRequest, output: ListEnvironmentHostsResponse, kind: :request},
      {name: :list_environment_vlans, input: ListEnvironmentVlansRequest, output: ListEnvironmentVlansResponse, kind: :request},
      {name: :list_vm_entitlements, input: ListVmEntitlementsRequest, output: ListVmEntitlementsResponse, kind: :request},
      {name: :update_environment_connector, input: UpdateEnvironmentConnectorRequest, output: UpdateEnvironmentConnectorResponse, kind: :request},
    }
  end
end
