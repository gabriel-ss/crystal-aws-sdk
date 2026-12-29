require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Evs
  # A regional account-level EVS setting, represented as a name and value
  # pair.
  class AccountSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the EVS setting. Valid values are:
    #
    # - `vcfPortedCoreCount` (type: numeric string) - The total number of
    #   VCF license cores ported to Amazon EVS for the account in that
    #   Region. The maximum value is 1,000,000 cores. This setting value is
    #   shared with Broadcom for record-keeping.
    member name : ::String, "name", required: true

    # **Required.**
    # The value of the EVS setting.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class AssociateEipToVlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # This parameter is not used in Amazon EVS currently. If you supply
    # input for this parameter, it will have no effect.
    #
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the environment creation request. If you do not specify
    # a client token, a randomly generated token is used for the request to
    # ensure idempotency.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A unique ID for the environment containing the VLAN that the Elastic
    # IP address associates with.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The name of the VLAN. `hcx` is the only accepted VLAN name at this
    # time.
    member vlan_name : ::String, "vlanName", required: true

    # **Required.**
    # The Elastic IP address allocation ID.
    member allocation_id : ::String, "allocationId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateEipToVlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member vlan : AWS::Evs::Vlan, "vlan"

    define_shape_methods
  end

  # A check on the environment to identify environment health and validate
  # VMware VCF licensing compliance.
  class Check
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The check type. Amazon EVS performs the following checks:
    #
    # - `KEY_REUSE`: Verifies that the VCF license key is not used by
    #   another Amazon EVS environment.
    # - `KEY_COVERAGE`: Verifies that the VCF license key allocates
    #   sufficient vCPU cores for all deployed hosts.
    # - `REACHABILITY`: Verifies that the Amazon EVS control plane has a
    #   persistent connection to SDDC Manager.
    # - `HOST_COUNT`: Verifies that the environment meets the minimum host
    #   count.
    # - `VCENTER_REACHABILITY`: Verifies vCenter Server reachability through
    #   the vCenter connector.
    # - `VCENTER_VM_SYNC`: Verifies that the vCenter connector can
    #   synchronize VM inventory from vCenter Server.
    # - `VCENTER_VM_EVENT`: Verifies that the vCenter connector can receive
    #   VM lifecycle events from vCenter Server.
    # - `OPERATIONS_MANAGER_REACHABILITY`: Verifies Operations Manager
    #   reachability through the Operations Manager connector.
    # - `SDDC_MANAGER_REACHABILITY`: Verifies SDDC Manager reachability
    #   through the SDDC Manager connector.
    # - `SDDC_MANAGER_HOST_COUNT`: Verifies that the host count reported by
    #   SDDC Manager meets Amazon EVS minimum requirements.
    # - `SDDC_MANAGER_KEY_COVERAGE`: Verifies that the VCF license key
    #   configured in SDDC Manager covers all deployed hosts.
    # - `SDDC_MANAGER_KEY_REUSE`: Verifies that the VCF license key
    #   configured in SDDC Manager is not used by another Amazon EVS
    #   environment.
    # - `CONNECTOR_HEALTH`: Aggregate health across all connectors in the
    #   environment.
    member type_ : (AWS::Evs::CheckType | ::String), "type", converter: AWS::Evs::Converters::CheckType

    # A unique ID for the check.
    member id : ::String, "id"

    # The check result.
    member result : (AWS::Evs::CheckResult | ::String), "result", converter: AWS::Evs::Converters::CheckResult

    # The time when environment health began to be impaired.
    member impaired_since : ::Time, "impairedSince", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Evs::CheckResult, CheckResult,
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Evs::CheckType, CheckType,
    {KeyReuse, "KEY_REUSE", ""},
    {KeyCoverage, "KEY_COVERAGE", ""},
    {Reachability, "REACHABILITY", ""},
    {HostCount, "HOST_COUNT", ""},
    {VcenterReachability, "VCENTER_REACHABILITY", ""},
    {VcenterVmSync, "VCENTER_VM_SYNC", ""},
    {VcenterVmEvent, "VCENTER_VM_EVENT", ""},
    {OperationsManagerReachability, "OPERATIONS_MANAGER_REACHABILITY", ""},
    {SddcManagerReachability, "SDDC_MANAGER_REACHABILITY", ""},
    {SddcManagerHostCount, "SDDC_MANAGER_HOST_COUNT", ""},
    {SddcManagerKeyCoverage, "SDDC_MANAGER_KEY_COVERAGE", ""},
    {SddcManagerKeyReuse, "SDDC_MANAGER_KEY_REUSE", ""},
    {ConnectorHealth, "CONNECTOR_HEALTH", ""},
  )

  # The connectivity configuration for the environment. Amazon EVS requires
  # that you specify two route server peer IDs. During environment creation,
  # the route server endpoints peer with the NSX uplink VLAN for
  # connectivity to the NSX overlay network.
  #
  # **Note:**
  #
  # Not supported when `vcfVersion` is `SELF_DEPLOYED`.
  class ConnectivityInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique IDs for private route server peers.
    member private_route_server_peerings : ::Array(::String), "privateRouteServerPeerings", required: true

    define_shape_methods
  end

  # An object that represents a connector for an Amazon EVS environment. A
  # connector establishes a connection to the given appliance type using the
  # credentials stored in Amazon Web Services Secrets Manager.
  class Connector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the environment that the connector belongs to.
    member environment_id : ::String, "environmentId"

    # The unique ID of the connector.
    member connector_id : ::String, "connectorId"

    # The type of the connector.
    member type_ : (AWS::Evs::ConnectorType | ::String), "type", converter: AWS::Evs::Converters::ConnectorType

    # The fully qualified domain name (FQDN) of the VCF appliance that the
    # connector connects to.
    member appliance_fqdn : ::String, "applianceFqdn"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret that stores the credentials for the VCF appliance.
    member secret_arn : ::String, "secretArn"

    # The state of the connector.
    member state : (AWS::Evs::ConnectorState | ::String), "state", converter: AWS::Evs::Converters::ConnectorState

    # A detailed description of the connector state.
    member state_details : ::String, "stateDetails"

    # The status of the connector.
    member status : (AWS::Evs::CheckResult | ::String), "status", converter: AWS::Evs::Converters::CheckResult

    # A list of checks that are run on the connector.
    member checks : ::Array(AWS::Evs::ConnectorCheck), "checks"

    # The date and time that the connector was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the connector was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A check on a connector to identify connectivity health.
  class ConnectorCheck
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The check type.
    member type_ : (AWS::Evs::CheckType | ::String), "type", converter: AWS::Evs::Converters::CheckType

    # The check result.
    member result : (AWS::Evs::CheckResult | ::String), "result", converter: AWS::Evs::Converters::CheckResult

    # The date and time of the last check attempt.
    member last_check_attempt : ::Time, "lastCheckAttempt", converter: AWS::JSON::EpochSecondsConverter

    # The time when connector health began to be impaired.
    member impaired_since : ::Time, "impairedSince", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Evs::ConnectorState, ConnectorState,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Evs::ConnectorType, ConnectorType,
    {OperationsManager, "OPERATIONS_MANAGER", ""},
    {SddcManager, "SDDC_MANAGER", ""},
    {Vcenter, "VCENTER", ""},
  )

  class CreateEntitlementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # This parameter is not used in Amazon EVS currently. If you supply
    # input for this parameter, it will have no effect.
    #
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the entitlement creation request. If you do not specify
    # a client token, a randomly generated token is used for the request to
    # ensure idempotency.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A unique ID for the environment to create the entitlement in.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # A unique ID for the connector associated with the entitlement.
    member connector_id : ::String, "connectorId", required: true

    # **Required.**
    # The type of entitlement to create.
    member entitlement_type : (AWS::Evs::EntitlementType | ::String), "entitlementType", converter: AWS::Evs::Converters::EntitlementType, required: true

    # **Required.**
    # The list of VMware vSphere virtual machine managed object IDs to
    # create entitlements for.
    member vm_ids : ::Array(::String), "vmIds", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEntitlementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the created entitlements.
    member entitlements : ::Array(AWS::Evs::VmEntitlement), "entitlements"

    define_shape_methods
  end

  class CreateEnvironmentConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # This parameter is not used in Amazon EVS currently. If you supply
    # input for this parameter, it will have no effect.
    #
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the connector creation request. If you do not specify a
    # client token, a randomly generated token is used for the request to
    # ensure idempotency.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A unique ID for the environment to create the connector in.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The type of connector to create.
    #
    # - `OPERATIONS_MANAGER`: Connector to an Operations Manager appliance.
    #   Required for VCF 9x environments.
    # - `SDDC_MANAGER`: Connector to an SDDC Manager appliance. Required for
    #   VCF 5.x environments.
    # - `VCENTER`: Connector to a vCenter Server appliance. Required for
    #   features that depend on vCenter, such as Windows Server
    #   license-included.
    member type_ : (AWS::Evs::ConnectorType | ::String), "type", converter: AWS::Evs::Converters::ConnectorType, required: true

    # **Required.**
    # The fully qualified domain name (FQDN) of the VCF appliance that the
    # connector targets.
    member appliance_fqdn : ::String, "applianceFqdn", required: true

    # **Required.**
    # The ARN or name of the Amazon Web Services Secrets Manager secret that
    # stores the credentials for the VCF appliance. `SDDC_MANAGER` requires
    # an `apiKey` field; `OPERATIONS_MANAGER` and `VCENTER` require
    # `username` and `password` fields.
    #
    # **Important:**
    #
    # Do not use credentials with Administrator privileges. We recommend
    # using a service account with read-only permissions.
    member secret_identifier : ::String, "secretIdentifier", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEnvironmentConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the created connector.
    member connector : AWS::Evs::Connector, "connector"

    define_shape_methods
  end

  class CreateEnvironmentHostRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # This parameter is not used in Amazon EVS currently. If you supply
    # input for this parameter, it will have no effect.
    #
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the host creation request. If you do not specify a
    # client token, a randomly generated token is used for the request to
    # ensure idempotency.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A unique ID for the environment that the host is added to.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The host that is created and added to the environment.
    member host : AWS::Evs::HostInfoForCreate, "host", required: true

    # The ESX version to use for the host.
    member esx_version : ::String, "esxVersion"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEnvironmentHostResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of the environment that the host is created in.
    member environment_summary : AWS::Evs::EnvironmentSummary, "environmentSummary"

    # A description of the created host.
    member host : AWS::Evs::Host, "host"

    define_shape_methods
  end

  class CreateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # This parameter is not used in Amazon EVS currently. If you supply
    # input for this parameter, it will have no effect.
    #
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the environment creation request. If you do not specify
    # a client token, a randomly generated token is used for the request to
    # ensure idempotency.
    member client_token : ::String, "clientToken"

    # The name to give to your environment. The name can contain only
    # alphanumeric characters (case-sensitive), hyphens, and underscores. It
    # must start with an alphanumeric character, and can't be longer than
    # 100 characters. The name must be unique within the Amazon Web Services
    # Region and Amazon Web Services account that you're creating the
    # environment in.
    member environment_name : ::String, "environmentName"

    # A unique ID for the customer-managed KMS key that is used to encrypt
    # the VCF credential pairs for SDDC Manager, NSX Manager, and vCenter
    # appliances. These credentials are stored in Amazon Web Services
    # Secrets Manager.
    member kms_key_id : ::String, "kmsKeyId"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # The security group that controls communication between the Amazon EVS
    # control plane and VPC. The default security group is used if a custom
    # security group isn't specified.
    #
    # The security group should allow access to the following.
    #
    # - TCP/UDP access to the DNS servers
    # - HTTPS/SSH access to the host management VLAN subnet
    # - HTTPS/SSH access to the Management VM VLAN subnet
    #
    # You should avoid modifying the security group rules after deployment,
    # as this can break the persistent connection between the Amazon EVS
    # control plane and VPC. This can cause future environment actions like
    # adding or removing hosts to fail.
    member service_access_security_groups : AWS::Evs::ServiceAccessSecurityGroups, "serviceAccessSecurityGroups"

    # **Required.**
    # A unique ID for the VPC that the environment is deployed inside.
    #
    # Amazon EVS requires that all VPC subnets exist in a single
    # Availability Zone in a Region where the service is available.
    #
    # The VPC that you specify must have a valid DHCP option set with domain
    # name, at least two DNS servers, and an NTP server. These settings are
    # used to configure your VCF appliances and hosts. The VPC cannot be
    # used with any other deployed Amazon EVS environment. Amazon EVS does
    # not provide multi-VPC support for environments at this time.
    #
    # Amazon EVS does not support the following Amazon Web Services
    # networking options for NSX overlay connectivity: cross-Region VPC
    # peering, Amazon S3 gateway endpoints, or Amazon Web Services Direct
    # Connect virtual private gateway associations.
    #
    # **Note:**
    #
    # Ensure that you specify a VPC that is adequately sized to accommodate
    # the Amazon EVS subnets.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The subnet that is used to establish connectivity between the Amazon
    # EVS control plane and VPC. The Amazon EVS control plane uses this
    # subnet to interface with your environment. This includes validating
    # DNS records and enabling Amazon EVS Connectors.
    member service_access_subnet_id : ::String, "serviceAccessSubnetId", required: true

    # **Required.**
    # The VCF version to use for the environment.
    #
    # - `SELF_DEPLOYED`: You install VCF yourself. The `licenseInfo`,
    #   `hosts`, `vcfHostnames`, `siteId`, and `connectivityInfo` parameters
    #   are not supported.
    # - Any other valid value: Amazon EVS installs and configures VCF for
    #   you in the version you specify.
    member vcf_version : (AWS::Evs::VcfVersion | ::String), "vcfVersion", converter: AWS::Evs::Converters::VcfVersion, required: true

    # **Required.**
    # Confirmation that the customer has purchased and will continue to
    # maintain the required number of VCF software licenses to cover all
    # physical processor cores in the Amazon EVS environment. Information
    # about your VCF software in Amazon EVS will be shared with Broadcom to
    # verify license compliance. Amazon EVS does not validate license keys.
    # To validate license keys, visit the Broadcom support portal.
    member terms_accepted : ::Bool, "termsAccepted", required: true

    # **Required.**
    # The initial VLAN subnets for the Amazon EVS environment.
    #
    # **Note:**
    #
    # For each Amazon EVS VLAN subnet, you must specify a non-overlapping
    # CIDR block. Amazon EVS VLAN subnets have a minimum CIDR block size of
    # /28 and a maximum size of /24.
    member initial_vlans : AWS::Evs::InitialVlans, "initialVlans", required: true

    # The connectivity configuration for the environment. Amazon EVS
    # requires that you specify two route server peer IDs. During
    # environment creation, the route server endpoints peer with the NSX
    # edges over the NSX uplink subnet, providing BGP-based dynamic routing
    # for overlay networks.
    #
    # **Note:**
    #
    # Not supported when `vcfVersion` is `SELF_DEPLOYED`.
    member connectivity_info : AWS::Evs::ConnectivityInfo, "connectivityInfo"

    # The license information that Amazon EVS requires to create an
    # environment. Amazon EVS requires two license keys: a VCF solution key
    # and a vSAN license key. The VCF solution key must meet minimum core
    # requirements, and the vSAN license key must meet minimum capacity
    # requirements for your selected instance type.
    #
    # For information about minimum license requirements, see [the VCF
    # subscriptions
    # section](https://docs.aws.amazon.com/evs/latest/userguide/vcf-license-mgmt.html)
    # in the *Amazon EVS User Guide*.
    #
    # VCF licenses can be used for only one Amazon EVS environment. Amazon
    # EVS does not support reuse of VCF licenses for multiple environments.
    #
    # VCF license information can be retrieved from the Broadcom portal.
    #
    # **Note:**
    #
    # Not supported when `vcfVersion` is `SELF_DEPLOYED`.
    member license_info : ::Array(AWS::Evs::LicenseInfo), "licenseInfo"

    # The ESX hosts to add to the environment. For each host, provide the
    # desired hostname, EC2 SSH keypair name, and EC2 instance type.
    # Optionally, provide a partition or cluster placement group, or use
    # Amazon EC2 Dedicated Hosts.
    #
    # **Note:**
    #
    # Not supported when `vcfVersion` is `SELF_DEPLOYED`. In that case, you
    # can add hosts using `CreateEnvironmentHost` after the environment is
    # created.
    member hosts : ::Array(AWS::Evs::HostInfoForCreate), "hosts"

    # The DNS hostnames for the virtual machines that host the VCF
    # management appliances. Provide hostnames for vCenter, NSX Manager,
    # SDDC Manager, and Cloud Builder.
    #
    # **Note:**
    #
    # Not supported when `vcfVersion` is `SELF_DEPLOYED`.
    member vcf_hostnames : AWS::Evs::VcfHostnames, "vcfHostnames"

    # The Broadcom Site ID that is allocated to you as part of your
    # electronic software delivery. This ID allows customer access to the
    # Broadcom portal, and is provided to you by Broadcom at the close of
    # your software contract or contract renewal. Amazon EVS uses the
    # Broadcom Site ID that you provide to meet Broadcom VCF license usage
    # reporting requirements for Amazon EVS.
    #
    # **Note:**
    #
    # Not supported when `vcfVersion` is `SELF_DEPLOYED`.
    member site_id : ::String, "siteId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", environment_name="
      @environment_name.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", service_access_security_groups="
      @service_access_security_groups.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", service_access_subnet_id="
      @service_access_subnet_id.inspect(io)
      io << ", vcf_version="
      @vcf_version.inspect(io)
      io << ", terms_accepted="
      @terms_accepted.inspect(io)
      io << ", initial_vlans="
      @initial_vlans.inspect(io)
      io << ", connectivity_info="
      @connectivity_info.inspect(io)
      io << ", license_info="
      io << "[REDACTED]"
      io << ", hosts="
      @hosts.inspect(io)
      io << ", vcf_hostnames="
      @vcf_hostnames.inspect(io)
      io << ", site_id="
      @site_id.inspect(io)
      io << ">"
    end
  end

  class CreateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the created environment.
    member environment : AWS::Evs::Environment, "environment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteEntitlementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # This parameter is not used in Amazon EVS currently. If you supply
    # input for this parameter, it will have no effect.
    #
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the entitlement deletion request. If you do not specify
    # a client token, a randomly generated token is used for the request to
    # ensure idempotency.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A unique ID for the environment that the entitlement belongs to.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # A unique ID for the connector associated with the entitlement.
    member connector_id : ::String, "connectorId", required: true

    # **Required.**
    # The type of entitlement to delete.
    member entitlement_type : (AWS::Evs::EntitlementType | ::String), "entitlementType", converter: AWS::Evs::Converters::EntitlementType, required: true

    # **Required.**
    # The list of VMware vSphere virtual machine managed object IDs to
    # delete entitlements for.
    member vm_ids : ::Array(::String), "vmIds", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteEntitlementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the deleted entitlements.
    member entitlements : ::Array(AWS::Evs::VmEntitlement), "entitlements"

    define_shape_methods
  end

  class DeleteEnvironmentConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # This parameter is not used in Amazon EVS currently. If you supply
    # input for this parameter, it will have no effect.
    #
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the connector deletion request. If you do not specify a
    # client token, a randomly generated token is used for the request to
    # ensure idempotency.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A unique ID for the environment that the connector belongs to.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # A unique ID for the connector to be deleted.
    member connector_id : ::String, "connectorId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteEnvironmentConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the deleted connector.
    member connector : AWS::Evs::Connector, "connector"

    # A summary of the environment that the connector was deleted from.
    member environment_summary : AWS::Evs::EnvironmentSummary, "environmentSummary"

    define_shape_methods
  end

  class DeleteEnvironmentHostRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # This parameter is not used in Amazon EVS currently. If you supply
    # input for this parameter, it will have no effect.
    #
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the host deletion request. If you do not specify a
    # client token, a randomly generated token is used for the request to
    # ensure idempotency.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A unique ID for the host's environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The DNS hostname associated with the host to be deleted.
    member host_name : ::String, "hostName", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteEnvironmentHostResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of the environment that the host was deleted from.
    member environment_summary : AWS::Evs::EnvironmentSummary, "environmentSummary"

    # A description of the deleted host.
    member host : AWS::Evs::Host, "host"

    define_shape_methods
  end

  class DeleteEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # This parameter is not used in Amazon EVS currently. If you supply
    # input for this parameter, it will have no effect.
    #
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the environment deletion request. If you do not specify
    # a client token, a randomly generated token is used for the request to
    # ensure idempotency.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A unique ID associated with the environment to be deleted.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the deleted environment.
    member environment : AWS::Evs::Environment, "environment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociateEipFromVlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # This parameter is not used in Amazon EVS currently. If you supply
    # input for this parameter, it will have no effect.
    #
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the environment creation request. If you do not specify
    # a client token, a randomly generated token is used for the request to
    # ensure idempotency.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A unique ID for the environment containing the VLAN that the Elastic
    # IP address disassociates from.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The name of the VLAN. `hcx` is the only accepted VLAN name at this
    # time.
    member vlan_name : ::String, "vlanName", required: true

    # **Required.**
    # A unique ID for the Elastic IP address association.
    member association_id : ::String, "associationId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisassociateEipFromVlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member vlan : AWS::Evs::Vlan, "vlan"

    define_shape_methods
  end

  # An Elastic IP address association with the elastic network interface in
  # the VLAN subnet.
  class EipAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique ID for the elastic IP address association with the VLAN
    # subnet.
    member association_id : ::String, "associationId"

    # The Elastic IP address allocation ID.
    member allocation_id : ::String, "allocationId"

    # The Elastic IP address.
    member ip_address : ::String, "ipAddress"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Evs::EntitlementStatus, EntitlementStatus,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleted, "DELETED", ""},
    {AtRisk, "AT_RISK", ""},
    {EntitlementRemoved, "ENTITLEMENT_REMOVED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Evs::EntitlementType, EntitlementType,
    {WindowsServer, "WINDOWS_SERVER", ""},
  )

  # An object that represents an Amazon EVS environment.
  class Environment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID for the environment.
    member environment_id : ::String, "environmentId"

    # The state of an environment.
    member environment_state : (AWS::Evs::EnvironmentState | ::String), "environmentState", converter: AWS::Evs::Converters::EnvironmentState

    # A detailed description of the `environmentState` of an environment.
    member state_details : ::String, "stateDetails"

    # The date and time that the environment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the environment was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) that is associated with the
    # environment.
    member environment_arn : ::String, "environmentArn"

    # The name of the environment.
    member environment_name : ::String, "environmentName"

    # The VPC associated with the environment.
    member vpc_id : ::String, "vpcId"

    # The subnet that is used to establish connectivity between the Amazon
    # EVS control plane and VPC. Amazon EVS uses this subnet to perform
    # validations and create the environment.
    member service_access_subnet_id : ::String, "serviceAccessSubnetId"

    # The VCF version of the environment.
    member vcf_version : (AWS::Evs::VcfVersion | ::String), "vcfVersion", converter: AWS::Evs::Converters::VcfVersion

    # Customer confirmation that the customer has purchased and will
    # continue to maintain the required number of VCF software licenses to
    # cover all physical processor cores in the Amazon EVS environment.
    # Information about your VCF software in Amazon EVS will be shared with
    # Broadcom to verify license compliance. Amazon EVS does not validate
    # license keys. To validate license keys, visit the Broadcom support
    # portal.
    member terms_accepted : ::Bool, "termsAccepted"

    # The license information that Amazon EVS requires to create an
    # environment. Amazon EVS requires two license keys: a VCF solution key
    # and a vSAN license key. The VCF solution key must meet minimum core
    # requirements, and the vSAN license key must meet minimum capacity
    # requirements for your selected instance type.
    #
    # For information about minimum license requirements, see [the VCF
    # subscriptions
    # section](https://docs.aws.amazon.com/evs/latest/userguide/vcf-license-mgmt.html)
    # in the *Amazon EVS User Guide*.
    member license_info : ::Array(AWS::Evs::LicenseInfo), "licenseInfo"

    # The Broadcom Site ID that is associated with your Amazon EVS
    # environment. Amazon EVS uses the Broadcom Site ID that you provide to
    # meet Broadcom VCF license usage reporting requirements for Amazon EVS.
    member site_id : ::String, "siteId"

    # Reports impaired functionality that stems from issues internal to the
    # environment, such as impaired reachability.
    member environment_status : (AWS::Evs::CheckResult | ::String), "environmentStatus", converter: AWS::Evs::Converters::CheckResult

    # A check on the environment to identify connector health.
    member checks : ::Array(AWS::Evs::Check), "checks"

    # The connectivity configuration for the environment. Amazon EVS
    # requires that you specify two route server peer IDs. During
    # environment creation, the route server endpoints peer with the NSX
    # uplink VLAN for connectivity to the NSX overlay network.
    member connectivity_info : AWS::Evs::ConnectivityInfo, "connectivityInfo"

    # The DNS hostnames to be used by the VCF management appliances in your
    # environment.
    #
    # For environment creation to be successful, each hostname entry must
    # resolve to a domain name that you've registered in your DNS service of
    # choice and configured in the DHCP option set of your VPC. DNS
    # hostnames cannot be changed after environment creation has started.
    member vcf_hostnames : AWS::Evs::VcfHostnames, "vcfHostnames"

    # The Amazon Web Services KMS key ID that Amazon Web Services Secrets
    # Manager uses to encrypt secrets that are associated with the
    # environment. These secrets contain the VCF credentials that are needed
    # to install vCenter Server, NSX, and SDDC Manager.
    #
    # By default, Amazon EVS use the Amazon Web Services Secrets Manager
    # managed key `aws/secretsmanager`. You can also specify a customer
    # managed key.
    member kms_key_id : ::String, "kmsKeyId"

    # The security groups that allow traffic between the Amazon EVS control
    # plane and your VPC for service access. If a security group is not
    # specified, Amazon EVS uses the default security group in your account
    # for service access.
    member service_access_security_groups : AWS::Evs::ServiceAccessSecurityGroups, "serviceAccessSecurityGroups"

    # The VCF credentials that are stored as Amazon EVS managed secrets in
    # Amazon Web Services Secrets Manager.
    #
    # Amazon EVS stores credentials that are needed to install vCenter
    # Server, NSX, and SDDC Manager.
    member credentials : ::Array(AWS::Evs::Secret), "credentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_id="
      @environment_id.inspect(io)
      io << ", environment_state="
      @environment_state.inspect(io)
      io << ", state_details="
      @state_details.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", modified_at="
      @modified_at.inspect(io)
      io << ", environment_arn="
      @environment_arn.inspect(io)
      io << ", environment_name="
      @environment_name.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", service_access_subnet_id="
      @service_access_subnet_id.inspect(io)
      io << ", vcf_version="
      @vcf_version.inspect(io)
      io << ", terms_accepted="
      @terms_accepted.inspect(io)
      io << ", license_info="
      io << "[REDACTED]"
      io << ", site_id="
      @site_id.inspect(io)
      io << ", environment_status="
      @environment_status.inspect(io)
      io << ", checks="
      @checks.inspect(io)
      io << ", connectivity_info="
      @connectivity_info.inspect(io)
      io << ", vcf_hostnames="
      @vcf_hostnames.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", service_access_security_groups="
      @service_access_security_groups.inspect(io)
      io << ", credentials="
      @credentials.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Evs::EnvironmentState, EnvironmentState,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
  )

  # A list of environments with summarized environment details.
  class EnvironmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique ID for the environment.
    member environment_id : ::String, "environmentId"

    # The name of the environment.
    member environment_name : ::String, "environmentName"

    # The VCF version of the environment.
    member vcf_version : (AWS::Evs::VcfVersion | ::String), "vcfVersion", converter: AWS::Evs::Converters::VcfVersion

    # Reports impaired functionality that stems from issues internal to the
    # environment, such as impaired reachability.
    member environment_status : (AWS::Evs::CheckResult | ::String), "environmentStatus", converter: AWS::Evs::Converters::CheckResult

    # The state of an environment.
    member environment_state : (AWS::Evs::EnvironmentState | ::String), "environmentState", converter: AWS::Evs::Converters::EnvironmentState

    # The date and time that the environment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the environment was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) that is associated with the
    # environment.
    member environment_arn : ::String, "environmentArn"

    define_shape_methods
  end

  # An object that contains error details for an entitlement.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member error_code : ::String, "errorCode", required: true

    # **Required.**
    # The error message.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # The request for the GetAccountSettings operation.
  class GetAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The response for the GetAccountSettings operation.
  class GetAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of regional account-level EVS settings for the account. EVS
    # settings that have never been explicitly set are omitted from the
    # response.
    member settings : ::Array(AWS::Evs::AccountSetting), "settings"

    define_shape_methods
  end

  class GetDepotUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the Amazon EVS environment to get the depot URL for.
    member environment_id : ::String, "environmentId", required: true

    # Revokes the current authentication token and returns a new depot URL
    # with a new token. Previously issued depot URLs will stop working
    # within 5 minutes of rotation.
    member rotate : ::Bool, "rotate"

    define_shape_methods
  end

  class GetDepotUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL for accessing the Amazon EVS Custom Addon depot. This URL
    # includes the authentication token as a path component.
    member depot_url : ::String, "depotUrl", required: true

    # **Required.**
    # The authentication token for depot access. This token is included in
    # the depot URL and is used to authenticate requests.
    member token : ::String, "token", required: true

    define_shape_methods
  end

  class GetEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique ID for the environment.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  class GetEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the requested environment.
    member environment : AWS::Evs::Environment, "environment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of VCF versions with their availability status, default ESX
    # version, and instance types.
    member vcf_versions : ::Array(AWS::Evs::VcfVersionInfo), "vcfVersions", required: true

    # **Required.**
    # A list of EC2 instance types and their available ESX versions.
    member instance_type_esx_versions : ::Array(AWS::Evs::InstanceTypeEsxVersionsInfo), "instanceTypeEsxVersions", required: true

    define_shape_methods
  end

  # An ESX host that runs on an Amazon EC2 bare metal instance.
  class Host
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DNS hostname of the host. DNS hostnames for hosts must be unique
    # across Amazon EVS environments and within VCF.
    member host_name : ::String, "hostName"

    # The IP address of the host.
    member ip_address : ::String, "ipAddress"

    # The name of the SSH key that is used to access the host.
    member key_name : ::String, "keyName"

    # The EC2 instance type of the host.
    #
    # **Note:**
    #
    # EC2 instances created through Amazon EVS do not support associating an
    # IAM instance profile.
    member instance_type : (AWS::Evs::InstanceType | ::String), "instanceType", converter: AWS::Evs::Converters::InstanceType

    # The unique ID of the placement group where the host is placed.
    member placement_group_id : ::String, "placementGroupId"

    # The unique ID of the Amazon EC2 Dedicated Host.
    member dedicated_host_id : ::String, "dedicatedHostId"

    # The date and time that the host was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the host was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The state of the host.
    member host_state : (AWS::Evs::HostState | ::String), "hostState", converter: AWS::Evs::Converters::HostState

    # A detailed description of the `hostState` of a host.
    member state_details : ::String, "stateDetails"

    # The unique ID of the EC2 instance that represents the host.
    member ec2_instance_id : ::String, "ec2InstanceId"

    # The elastic network interfaces that are attached to the host.
    member network_interfaces : ::Array(AWS::Evs::NetworkInterface), "networkInterfaces"

    define_shape_methods
  end

  # An object that represents a host.
  #
  # **Note:**
  #
  # You cannot use `dedicatedHostId` and `placementGroupId` together in the
  # same `HostInfoForCreate`object. This results in a `ValidationException`
  # response.
  class HostInfoForCreate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The DNS hostname of the host. DNS hostnames for hosts must be unique
    # across Amazon EVS environments and within VCF.
    member host_name : ::String, "hostName", required: true

    # **Required.**
    # The name of the SSH key that is used to access the host.
    member key_name : ::String, "keyName", required: true

    # **Required.**
    # The EC2 instance type that represents the host.
    #
    # **Note:**
    #
    # With VCF 5.2.x, you can use only the `i4i.metal`, `i7i.metal-24xl`,
    # and `i7i.metal-48xl` instance types. All of these instance types are
    # supported with `vcfVersion` set to `SELF_DEPLOYED`.
    member instance_type : (AWS::Evs::InstanceType | ::String), "instanceType", converter: AWS::Evs::Converters::InstanceType, required: true

    # The unique ID of the placement group where the host is placed.
    member placement_group_id : ::String, "placementGroupId"

    # The unique ID of the Amazon EC2 Dedicated Host.
    member dedicated_host_id : ::String, "dedicatedHostId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Evs::HostState, HostState,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # An object that represents an initial VLAN subnet for the Amazon EVS
  # environment. Amazon EVS creates initial VLAN subnets when you first
  # create the environment. Amazon EVS creates the following 10 VLAN
  # subnets: host management VLAN, vMotion VLAN, vSAN VLAN, VTEP VLAN, Edge
  # VTEP VLAN, Management VM VLAN, HCX uplink VLAN, NSX uplink VLAN,
  # expansion VLAN 1, expansion VLAN 2.
  #
  # **Note:**
  #
  # For each Amazon EVS VLAN subnet, you must specify a non-overlapping CIDR
  # block. Amazon EVS VLAN subnets have a minimum CIDR block size of /28 and
  # a maximum size of /24.
  class InitialVlanInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The CIDR block that you provide to create an Amazon EVS VLAN subnet.
    # Amazon EVS VLAN subnets have a minimum CIDR block size of /28 and a
    # maximum size of /24. Amazon EVS VLAN subnet CIDR blocks must not
    # overlap with other subnets in the VPC.
    member cidr : ::String, "cidr", required: true

    define_shape_methods
  end

  # The initial VLAN subnets for the environment. Amazon EVS VLAN subnets
  # have a minimum CIDR block size of /28 and a maximum size of /24. Amazon
  # EVS VLAN subnet CIDR blocks must not overlap with other subnets in the
  # VPC.
  class InitialVlans
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The host VMkernel management VLAN subnet. This VLAN subnet carries
    # traffic for managing ESX hosts and communicating with VMware vCenter
    # Server.
    member vmk_management : AWS::Evs::InitialVlanInfo, "vmkManagement", required: true

    # **Required.**
    # The VM management VLAN subnet. This VLAN subnet carries traffic for
    # vSphere virtual machines.
    member vm_management : AWS::Evs::InitialVlanInfo, "vmManagement", required: true

    # **Required.**
    # The vMotion VLAN subnet. This VLAN subnet carries traffic for vSphere
    # vMotion.
    member v_motion : AWS::Evs::InitialVlanInfo, "vMotion", required: true

    # **Required.**
    # The vSAN VLAN subnet. This VLAN subnet carries the communication
    # between ESX hosts to implement a vSAN shared storage pool.
    member v_san : AWS::Evs::InitialVlanInfo, "vSan", required: true

    # **Required.**
    # The VTEP VLAN subnet. This VLAN subnet handles internal network
    # traffic between virtual machines within a VCF instance.
    member v_tep : AWS::Evs::InitialVlanInfo, "vTep", required: true

    # **Required.**
    # The edge VTEP VLAN subnet. This VLAN subnet manages traffic flowing
    # between the internal network and external networks, including internet
    # access and other site connections.
    member edge_v_tep : AWS::Evs::InitialVlanInfo, "edgeVTep", required: true

    # **Required.**
    # The NSX uplink VLAN subnet. This VLAN subnet allows connectivity to
    # the NSX overlay network.
    member nsx_uplink : AWS::Evs::InitialVlanInfo, "nsxUplink", required: true

    # **Required.**
    # The HCX VLAN subnet. This VLAN subnet allows the HCX Interconnnect
    # (IX) and HCX Network Extension (NE) to reach their peers and enable
    # HCX Service Mesh creation.
    #
    # If you plan to use a public HCX VLAN subnet, the following
    # requirements must be met:
    #
    # - Must have a /28 netmask and be allocated from the IPAM public pool.
    #   Required for HCX internet access configuration.
    # - The HCX public VLAN CIDR block must be added to the VPC as a
    #   secondary CIDR block.
    # - Must have at least two Elastic IP addresses to be allocated from the
    #   public IPAM pool for HCX components.
    member hcx : AWS::Evs::InitialVlanInfo, "hcx", required: true

    # **Required.**
    # An additional VLAN subnet that can be used to extend VCF capabilities
    # once configured. For example, you can configure an expansion VLAN
    # subnet to use NSX Federation for centralized management and
    # synchronization of multiple NSX deployments across different
    # locations.
    member expansion_vlan1 : AWS::Evs::InitialVlanInfo, "expansionVlan1", required: true

    # **Required.**
    # An additional VLAN subnet that can be used to extend VCF capabilities
    # once configured. For example, you can configure an expansion VLAN
    # subnet to use NSX Federation for centralized management and
    # synchronization of multiple NSX deployments across different
    # locations.
    member expansion_vlan2 : AWS::Evs::InitialVlanInfo, "expansionVlan2", required: true

    # Determines if the HCX VLAN that Amazon EVS provisions is public or
    # private.
    member is_hcx_public : ::Bool, "isHcxPublic", default: false

    # A unique ID for a network access control list that the HCX VLAN uses.
    # Required when `isHcxPublic` is set to `true`.
    member hcx_network_acl_id : ::String, "hcxNetworkAclId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Evs::InstanceType, InstanceType,
    {I4IMetal, "i4i.metal", ""},
    {I7IMetal24Xl, "i7i.metal-24xl", ""},
    {I7IMetal48Xl, "i7i.metal-48xl", ""},
    {R7IMetal24Xl, "r7i.metal-24xl", ""},
    {R7IMetal48Xl, "r7i.metal-48xl", ""},
    {I7IeMetal24Xl, "i7ie.metal-24xl", ""},
  )

  # Information about ESX versions offered for each EC2 instance type.
  class InstanceTypeEsxVersionsInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The EC2 instance type.
    member instance_type : (AWS::Evs::InstanceType | ::String), "instanceType", converter: AWS::Evs::Converters::InstanceType, required: true

    # **Required.**
    # The list of ESX versions offered for this instance type.
    member esx_versions : ::Array(::String), "esxVersions", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the error encountered.
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred. Retry your request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The license information that Amazon EVS requires to create an
  # environment. Amazon EVS requires two license keys: a VCF solution key
  # and a vSAN license key.
  class LicenseInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The VCF solution key. This license unlocks VMware VCF product
    # features, including vSphere, NSX, SDDC Manager, and vCenter Server.
    # The VCF solution key must meet the instance-type-specific minimum core
    # requirements.
    member solution_key : ::String, "solutionKey", required: true

    # **Required.**
    # The VSAN license key. This license unlocks vSAN features. The vSAN
    # license key must meet the instance-type-specific minimum capacity
    # requirements.
    member vsan_key : ::String, "vsanKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " solution_key="
      io << "[REDACTED]"
      io << ", vsan_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListEnvironmentConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique pagination token for each page. If `nextToken` is returned,
    # there are more results available. Make the call again using the
    # returned token with all other arguments unchanged to retrieve the next
    # page. Each pagination token expires after 24 hours. Using an expired
    # pagination token will return an *HTTP 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return. If you specify `MaxResults`
    # in the request, the response includes information up to the limit
    # specified.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # A unique ID for the environment.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  class ListEnvironmentConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique pagination token for next page results. Make the call again
    # using this token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # A list of connectors in the environment.
    member connectors : ::Array(AWS::Evs::Connector), "connectors"

    define_shape_methods
  end

  class ListEnvironmentHostsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique pagination token for each page. If `nextToken` is returned,
    # there are more results available. Make the call again using the
    # returned token with all other arguments unchanged to retrieve the next
    # page. Each pagination token expires after 24 hours. Using an expired
    # pagination token will return an *HTTP 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return. If you specify `MaxResults`
    # in the request, the response includes information up to the limit
    # specified.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # A unique ID for the environment.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  class ListEnvironmentHostsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique pagination token for next page results. Make the call again
    # using this token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # A list of hosts in the environment.
    member environment_hosts : ::Array(AWS::Evs::Host), "environmentHosts"

    define_shape_methods
  end

  class ListEnvironmentVlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique pagination token for each page. If `nextToken` is returned,
    # there are more results available. Make the call again using the
    # returned token with all other arguments unchanged to retrieve the next
    # page. Each pagination token expires after 24 hours. Using an expired
    # pagination token will return an *HTTP 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return. If you specify `MaxResults`
    # in the request, the response includes information up to the limit
    # specified.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # A unique ID for the environment.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  class ListEnvironmentVlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique pagination token for next page results. Make the call again
    # using this token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # A list of VLANs that are associated with the specified environment.
    member environment_vlans : ::Array(AWS::Evs::Vlan), "environmentVlans"

    define_shape_methods
  end

  class ListEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique pagination token for each page. If `nextToken` is returned,
    # there are more results available. Make the call again using the
    # returned token with all other arguments unchanged to retrieve the next
    # page. Each pagination token expires after 24 hours. Using an expired
    # pagination token will return an *HTTP 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return. If you specify `MaxResults`
    # in the request, the response includes information up to the limit
    # specified.
    member max_results : ::Int32, "maxResults"

    # The state of an environment. Used to filter response results to return
    # only environments with the specified `environmentState`.
    member state : ::Array((AWS::Evs::EnvironmentState | ::String)), "state", converter: ::JSON::ArrayConverter(AWS::Evs::Converters::EnvironmentState)

    define_shape_methods
  end

  class ListEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique pagination token for next page results. Make the call again
    # using this token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # A list of environments with summarized environment details.
    member environment_summaries : ::Array(AWS::Evs::EnvironmentSummary), "environmentSummaries"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource to list
    # tags for.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListVmEntitlementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique pagination token for each page. If `nextToken` is returned,
    # there are more results available. Make the call again using the
    # returned token with all other arguments unchanged to retrieve the next
    # page. Each pagination token expires after 24 hours. Using an expired
    # pagination token will return an *HTTP 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return. If you specify `MaxResults`
    # in the request, the response includes information up to the limit
    # specified.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # A unique ID for the environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # A unique ID for the connector.
    member connector_id : ::String, "connectorId", required: true

    # **Required.**
    # The type of entitlement to list.
    member entitlement_type : (AWS::Evs::EntitlementType | ::String), "entitlementType", converter: AWS::Evs::Converters::EntitlementType, required: true

    define_shape_methods
  end

  class ListVmEntitlementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique pagination token for next page results. Make the call again
    # using this token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # A list of entitlements for virtual machines in the environment.
    member entitlements : ::Array(AWS::Evs::VmEntitlement), "entitlements"

    define_shape_methods
  end

  # An elastic network interface (ENI) that connects hosts to the VLAN
  # subnets. Amazon EVS provisions two identically configured ENIs in the
  # VMkernel management subnet during host creation. One ENI is active, and
  # the other is in standby mode for automatic switchover during a failure
  # scenario.
  class NetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the elastic network interface.
    member network_interface_id : ::String, "networkInterfaceId"

    define_shape_methods
  end

  # The request for the PutAccountSettings operation.
  class PutAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of regional account-level EVS settings to create or update.
    # Only the settings included in this list are modified.
    member settings : ::Array(AWS::Evs::AccountSetting), "settings", required: true

    define_shape_methods
  end

  # The response for the PutAccountSettings operation.
  class PutAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of regional account-level EVS settings, and their values, that
    # were modified in this request.
    member settings : ::Array(AWS::Evs::AccountSetting), "settings"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the error encountered.
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that could not be found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that is associated with the error.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # A service resource associated with the request could not be found. The
  # resource might not be specified correctly, or it may have a `state` of
  # `DELETED`.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A managed secret that contains the credentials for installing vCenter
  # Server, NSX, and SDDC Manager. During environment creation, the Amazon
  # EVS control plane uses Amazon Web Services Secrets Manager to create,
  # encrypt, validate, and store secrets. If you choose to delete your
  # environment, Amazon EVS also deletes the secrets that are associated
  # with your environment. Amazon EVS does not provide managed rotation of
  # secrets. We recommend that you rotate secrets regularly to ensure that
  # secrets are not long-lived.
  class Secret
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the secret.
    member secret_arn : ::String, "secretArn"

    define_shape_methods
  end

  # The security groups that allow traffic between the Amazon EVS control
  # plane and your VPC for Amazon EVS service access. If a security group is
  # not specified, Amazon EVS uses the default security group in your
  # account for service access.
  class ServiceAccessSecurityGroups
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The security groups that allow service access.
    member security_groups : ::Array(::String), "securityGroups"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the error encountered.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of one or more Amazon EVS resources exceeds the maximum
  # allowed. For a list of Amazon EVS quotas, see [Amazon EVS endpoints and
  # quotas](https://docs.aws.amazon.com/evs/latest/userguide/service-quotas-evs.html)
  # in the *Amazon EVS User Guide*. Delete some resources or request an
  # increase in your service quota. To request an increase, see [Amazon Web
  # Services Service
  # Quotas](https://docs.aws.amazon.com/general/latest/gr/aws_service_limits.html)
  # in the *Amazon Web Services General Reference Guide*.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct TagPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the error encountered
    member message : ::String, "message"

    define_shape_methods
  end

  # **Note:**
  #
  # `TagPolicyException` is deprecated. See
  # [`ValidationException`](https://docs.aws.amazon.com/evs/latest/APIReference/API_ValidationException.html)
  # instead.
  #
  # The request doesn't comply with IAM tag policy. Correct your request and
  # then retry it.
  class TagPolicyException < ServiceError
    json_error TagPolicyExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to add tags to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other environment or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the error encountered.
    member message : ::String, "message"

    # The seconds to wait to retry.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The operation could not be performed because the service is throttling
  # requests. This exception is thrown when the service endpoint receives
  # too many concurrent requests.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the error encountered.
    member message : ::String, "message"

    define_shape_methods
  end

  # **Note:**
  #
  # `TooManyTagsException` is deprecated. See
  # [`ServiceQuotaExceededException`](https://docs.aws.amazon.com/evs/latest/APIReference/API_ServiceQuotaExceededException.html)
  # instead.
  #
  # A service resource associated with the request has more than 200 tags.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to delete tags from.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The keys of the tags to delete.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateEnvironmentConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Note:**
    #
    # This parameter is not used in Amazon EVS currently. If you supply
    # input for this parameter, it will have no effect.
    #
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the connector update request. If you do not specify a
    # client token, a randomly generated token is used for the request to
    # ensure idempotency.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A unique ID for the environment that the connector belongs to.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # A unique ID for the connector to update.
    member connector_id : ::String, "connectorId", required: true

    # The new fully qualified domain name (FQDN) of the VCF appliance that
    # the connector connects to.
    member appliance_fqdn : ::String, "applianceFqdn"

    # The new ARN or name of the Amazon Web Services Secrets Manager secret
    # that stores the credentials for the VCF appliance.
    member secret_identifier : ::String, "secretIdentifier"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateEnvironmentConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the updated connector.
    member connector : AWS::Evs::Connector, "connector"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the error encountered.
    member message : ::String, "message"

    # **Required.**
    # The reason for the exception.
    member reason : (AWS::Evs::ValidationExceptionReason | ::String), "reason", converter: AWS::Evs::Converters::ValidationExceptionReason

    # A list of fields that didn't validate.
    member field_list : ::Array(AWS::Evs::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the specified constraints. You will see this
  # exception if invalid inputs are provided for any of the Amazon EVS
  # environment operations, or if a list operation is performed on an
  # environment resource that is still initializing.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Stores information about a field passed inside a request that resulted
  # in an exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name.
    member name : ::String, "name", required: true

    # **Required.**
    # A message describing why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Evs::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )

  # The DNS hostnames that Amazon EVS uses to install VMware vCenter Server,
  # NSX, SDDC Manager, and Cloud Builder. Each hostname must be unique, and
  # resolve to a domain name that you've registered in your DNS service of
  # choice. Hostnames cannot be changed.
  #
  # VMware VCF requires the deployment of two NSX Edge nodes, and three NSX
  # Manager virtual machines.
  #
  # **Note:**
  #
  # Not supported when `vcfVersion` is `SELF_DEPLOYED`.
  class VcfHostnames
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The VMware vCenter hostname.
    member v_center : ::String, "vCenter", required: true

    # **Required.**
    # The VMware NSX Virtual IP (VIP) hostname.
    member nsx : ::String, "nsx", required: true

    # **Required.**
    # The hostname for the first VMware NSX Manager virtual machine (VM).
    member nsx_manager1 : ::String, "nsxManager1", required: true

    # **Required.**
    # The hostname for the second VMware NSX Manager virtual machine (VM).
    member nsx_manager2 : ::String, "nsxManager2", required: true

    # **Required.**
    # The hostname for the third VMware NSX Manager virtual machine (VM).
    member nsx_manager3 : ::String, "nsxManager3", required: true

    # **Required.**
    # The hostname for the first NSX Edge node.
    member nsx_edge1 : ::String, "nsxEdge1", required: true

    # **Required.**
    # The hostname for the second NSX Edge node.
    member nsx_edge2 : ::String, "nsxEdge2", required: true

    # **Required.**
    # The hostname for SDDC Manager.
    member sddc_manager : ::String, "sddcManager", required: true

    # **Required.**
    # The hostname for VMware Cloud Builder.
    member cloud_builder : ::String, "cloudBuilder", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Evs::VcfVersion, VcfVersion,
    {Vcf521, "VCF-5.2.1", ""},
    {Vcf522, "VCF-5.2.2", ""},
    {SelfDeployed, "SELF_DEPLOYED", ""},
  )

  # Information about a VCF versions provided by Amazon EVS, including its
  # status, default ESX version, and EC2 instance types.
  class VcfVersionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The VCF version number.
    member vcf_version : (AWS::Evs::VcfVersion | ::String), "vcfVersion", converter: AWS::Evs::Converters::VcfVersion, required: true

    # **Required.**
    # The status for this VCF version. Valid values are:
    #
    # - `AVAILABLE` - This VCF version is available to you.
    # - `RESTRICTED` - This VCF version has limited availability.
    #
    # **Note:**
    #
    # If the version you need shows RESTRICTED, and you require, check out
    # [VCF versions and EC2 instance types provided by Amazon
    # EVS](https://docs.aws.amazon.com/evs/latest/userguide/versions-provided.html)
    # for more information.
    member status : ::String, "status", required: true

    # **Required.**
    # The default ESX version for this VCF version. It is based on
    # Broadcom's Bill Of Materials (BOM).
    member default_esx_version : ::String, "defaultEsxVersion", required: true

    # **Required.**
    # EC2 instance types provided by Amazon EVS for this VCF version for
    # creating environments.
    member instance_types : ::Array((AWS::Evs::InstanceType | ::String)), "instanceTypes", converter: ::JSON::ArrayConverter(AWS::Evs::Converters::InstanceType), required: true

    define_shape_methods
  end

  # The VLANs that Amazon EVS creates during environment creation.
  class Vlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the VLAN.
    member vlan_id : ::Int32, "vlanId"

    # The CIDR block of the VLAN. Amazon EVS VLAN subnets have a minimum
    # CIDR block size of /28 and a maximum size of /24.
    member cidr : ::String, "cidr"

    # The availability zone of the VLAN.
    member availability_zone : ::String, "availabilityZone"

    # The VMware VCF traffic type that is carried over the VLAN. For
    # example, a VLAN with a `functionName` of `hcx` is being used to carry
    # VMware HCX traffic.
    member function_name : ::String, "functionName"

    # The unique ID of the VLAN subnet.
    member subnet_id : ::String, "subnetId"

    # The date and time that the VLAN was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the VLAN was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The state of the VLAN.
    member vlan_state : (AWS::Evs::VlanState | ::String), "vlanState", converter: AWS::Evs::Converters::VlanState

    # The state details of the VLAN.
    member state_details : ::String, "stateDetails"

    # An array of Elastic IP address associations.
    member eip_associations : ::Array(AWS::Evs::EipAssociation), "eipAssociations"

    # Determines if the VLAN that Amazon EVS provisions is public or
    # private.
    member is_public : ::Bool, "isPublic"

    # A unique ID for a network access control list.
    member network_acl_id : ::String, "networkAclId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Evs::VlanState, VlanState,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
  )

  # An object that represents a Windows Server License entitlement for a
  # virtual machine in an Amazon EVS environment.
  class VmEntitlement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the virtual machine.
    member vm_id : ::String, "vmId"

    # The unique ID of the environment.
    member environment_id : ::String, "environmentId"

    # The unique ID of the connector associated with the entitlement.
    member connector_id : ::String, "connectorId"

    # The name of the virtual machine.
    member vm_name : ::String, "vmName"

    # The type of entitlement.
    member type_ : (AWS::Evs::EntitlementType | ::String), "type", converter: AWS::Evs::Converters::EntitlementType

    # The status of the entitlement.
    member status : (AWS::Evs::EntitlementStatus | ::String), "status", converter: AWS::Evs::Converters::EntitlementStatus

    # The date and time that the entitlement was last synced.
    member last_synced_at : ::Time, "lastSyncedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the entitlement started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the entitlement stopped.
    member stopped_at : ::Time, "stoppedAt", converter: AWS::JSON::EpochSecondsConverter

    # The error details associated with the entitlement, if applicable.
    member error_detail : AWS::Evs::ErrorDetail, "errorDetail"

    define_shape_methods
  end
end
