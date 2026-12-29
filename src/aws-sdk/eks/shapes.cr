require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::EKS
  ::AWS::Core.define_aws_enum(::AWS::EKS::AMITypes, AMITypes,
    {Al2X8664, "AL2_x86_64", ""},
    {Al2X8664Gpu, "AL2_x86_64_GPU", ""},
    {Al2Arm64, "AL2_ARM_64", ""},
    {Custom, "CUSTOM", ""},
    {BottlerocketArm64, "BOTTLEROCKET_ARM_64", ""},
    {BottlerocketX8664, "BOTTLEROCKET_x86_64", ""},
    {BottlerocketArm64Fips, "BOTTLEROCKET_ARM_64_FIPS", ""},
    {BottlerocketX8664Fips, "BOTTLEROCKET_x86_64_FIPS", ""},
    {BottlerocketArm64Nvidia, "BOTTLEROCKET_ARM_64_NVIDIA", ""},
    {BottlerocketX8664Nvidia, "BOTTLEROCKET_x86_64_NVIDIA", ""},
    {BottlerocketArm64NvidiaFips, "BOTTLEROCKET_ARM_64_NVIDIA_FIPS", ""},
    {BottlerocketX8664NvidiaFips, "BOTTLEROCKET_x86_64_NVIDIA_FIPS", ""},
    {WindowsCore2019X8664, "WINDOWS_CORE_2019_x86_64", ""},
    {WindowsFull2019X8664, "WINDOWS_FULL_2019_x86_64", ""},
    {WindowsCore2022X8664, "WINDOWS_CORE_2022_x86_64", ""},
    {WindowsFull2022X8664, "WINDOWS_FULL_2022_x86_64", ""},
    {WindowsCore2025X8664, "WINDOWS_CORE_2025_x86_64", ""},
    {WindowsFull2025X8664, "WINDOWS_FULL_2025_x86_64", ""},
    {Al2023X8664Standard, "AL2023_x86_64_STANDARD", ""},
    {Al2023Arm64Standard, "AL2023_ARM_64_STANDARD", ""},
    {Al2023X8664Neuron, "AL2023_x86_64_NEURON", ""},
    {Al2023X8664Nvidia, "AL2023_x86_64_NVIDIA", ""},
    {Al2023Arm64Nvidia, "AL2023_ARM_64_NVIDIA", ""},
  )

  # The access configuration for the cluster.
  class AccessConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether or not the cluster creator IAM principal was set as
    # a cluster admin access entry during cluster creation time.
    member bootstrap_cluster_creator_admin_permissions : ::Bool, "bootstrapClusterCreatorAdminPermissions"

    # The current authentication mode of the cluster.
    member authentication_mode : (AWS::EKS::AuthenticationMode | ::String), "authenticationMode", converter: AWS::EKS::Converters::AuthenticationMode

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # You do not have sufficient access to perform this action.
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have permissions to perform the requested operation. The [IAM
  # principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_terms-and-concepts.html)
  # making the request must have at least one IAM permissions policy
  # attached that grants the required permissions. For more information, see
  # [Access
  # management](https://docs.aws.amazon.com/IAM/latest/UserGuide/access.html)
  # in the *IAM User Guide*.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # An access entry allows an IAM principal (user or role) to access your
  # cluster. Access entries can replace the need to maintain the `aws-auth`
  # `ConfigMap` for authentication. For more information about access
  # entries, see [Access
  # entries](https://docs.aws.amazon.com/eks/latest/userguide/access-entries.html)
  # in the *Amazon EKS User Guide*.
  class AccessEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of your cluster.
    member cluster_name : ::String, "clusterName"

    # The ARN of the IAM principal for the access entry. If you ever delete
    # the IAM principal with this ARN, the access entry isn't automatically
    # deleted. We recommend that you delete the access entry with an ARN for
    # an IAM principal that you delete. If you don't delete the access entry
    # and ever recreate the IAM principal, even if it has the same ARN, the
    # access entry won't work. This is because even though the ARN is the
    # same for the recreated IAM principal, the `roleID` or `userID` (you
    # can see this with the Security Token Service `GetCallerIdentity` API)
    # is different for the recreated IAM principal than it was for the
    # original IAM principal. Even though you don't see the IAM principal's
    # `roleID` or `userID` for an access entry, Amazon EKS stores it with
    # the access entry.
    member principal_arn : ::String, "principalArn"

    # A `name` that you've specified in a Kubernetes `RoleBinding` or
    # `ClusterRoleBinding` object so that Kubernetes authorizes the
    # `principalARN` access to cluster objects.
    member kubernetes_groups : ::Array(::String), "kubernetesGroups"

    # The ARN of the access entry.
    member access_entry_arn : ::String, "accessEntryArn"

    # The Unix epoch timestamp at object creation.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix epoch timestamp for the last modification to the object.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # The `name` of a user that can authenticate to your cluster.
    member username : ::String, "username"

    # The type of the access entry.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # An access policy includes permissions that allow Amazon EKS to authorize
  # an IAM principal to work with Kubernetes objects on your cluster. The
  # policies are managed by Amazon EKS, but they're not IAM policies. You
  # can't view the permissions in the policies using the API. The
  # permissions for many of the policies are similar to the Kubernetes
  # `cluster-admin`, `admin`, `edit`, and `view` cluster roles. For more
  # information about these cluster roles, see [User-facing
  # roles](https://kubernetes.io/docs/reference/access-authn-authz/rbac/#user-facing-roles)
  # in the Kubernetes documentation. To view the contents of the policies,
  # see [Access policy
  # permissions](https://docs.aws.amazon.com/eks/latest/userguide/access-policies.html#access-policy-permissions)
  # in the *Amazon EKS User Guide*.
  class AccessPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the access policy.
    member name : ::String, "name"

    # The ARN of the access policy.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # The scope of an `AccessPolicy` that's associated to an `AccessEntry`.
  class AccessScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The scope type of an access policy.
    member type_ : (AWS::EKS::AccessScopeType | ::String), "type", converter: AWS::EKS::Converters::AccessScopeType

    # A Kubernetes `namespace` that an access policy is scoped to. A value
    # is required if you specified `namespace` for `Type`.
    member namespaces : ::Array(::String), "namespaces"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::AccessScopeType, AccessScopeType,
    {Cluster, "cluster", ""},
    {Namespace, "namespace", ""},
  )

  # Configuration settings for an ACK (Amazon Web Services Controllers for
  # Kubernetes) capability. This includes whether controllers can resolve
  # cross-namespace resource references and which ACK service controllers
  # are disabled.
  class AckConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether ACK controllers resolve resource references to
    # resources in a different Kubernetes namespace. Set this value to
    # `true` to allow references to resolve to resources in another
    # namespace. If you don't specify this value, or you omit the `ack`
    # configuration entirely, the capability is created with this value set
    # to `false` and references must remain within the same namespace.
    member enable_cross_namespace : ::Bool, "enableCrossNamespace"

    # A list of ACK service names whose controllers are turned off for this
    # capability, for example `s3`, `ec2`, and `iam`. Resources of a
    # disabled service aren't reconciled until you re-enable the service. To
    # keep all services enabled, omit this field or specify an empty list.
    # An unrecognized service name is accepted and stored but turns nothing
    # off, and `DescribeCapability` returns the list exactly as you supplied
    # it. For more information, see [ACK capability configuration
    # options](https://docs.aws.amazon.com/eks/latest/userguide/create-ack-capability.html#ack-configuration-options)
    # in the *Amazon EKS User Guide*.
    member disabled_services : ::Array(::String), "disabledServices"

    define_shape_methods
  end

  # The response object containing configuration details for an ACK (Amazon
  # Web Services Controllers for Kubernetes) capability.
  class AckConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether ACK controllers resolve resource references to
    # resources in a different Kubernetes namespace. This value reflects the
    # setting that's in effect, and is `false` if you never specified a
    # value. Capabilities that were using cross-namespace references before
    # this setting became available have this value set to `true`, so their
    # behavior is unchanged.
    member enable_cross_namespace : ::Bool, "enableCrossNamespace"

    # The list of ACK service names whose controllers are turned off for
    # this capability. Existing custom resource definitions remain
    # installed, and resources of a disabled service aren't reconciled until
    # the service is re-enabled.
    member disabled_services : ::Array(::String), "disabledServices"

    define_shape_methods
  end

  class ActivateCertificateAuthorityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ID of the certificate authority to activate as the cluster's
    # signing certificate authority. This certificate authority must already
    # exist on the cluster and have a `distributionStatus` of `COMPLETE`.
    member certificate_authority_id : ::String, "certificateAuthorityId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateAuthorityId"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ActivateCertificateAuthorityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object representing the asynchronous update that promotes the
    # certificate authority to be the cluster's signer.
    member update : AWS::EKS::Update, "update"

    # Summary information about the certificate authority that is being
    # activated.
    member certificate_authority : AWS::EKS::CertificateAuthoritySummary, "certificateAuthority"

    define_shape_methods
  end

  # Identifies the certificate authority that is currently signing
  # certificates for the cluster.
  class ActiveCertificateAuthority
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the certificate authority that is currently
    # signing certificates for the cluster.
    member id : ::String, "id"

    # The entity that activated the current signing certificate authority,
    # either `CUSTOMER` or `EKS`.
    member activated_by : (AWS::EKS::CertificateAuthorityActivatedBy | ::String), "activatedBy", converter: AWS::EKS::Converters::CertificateAuthorityActivatedBy

    define_shape_methods
  end

  # An Amazon EKS add-on. For more information, see [Amazon EKS
  # add-ons](https://docs.aws.amazon.com/eks/latest/userguide/eks-add-ons.html)
  # in the *Amazon EKS User Guide*.
  class Addon
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the add-on.
    member addon_name : ::String, "addonName"

    # The name of your cluster.
    member cluster_name : ::String, "clusterName"

    # The status of the add-on.
    member status : (AWS::EKS::AddonStatus | ::String), "status", converter: AWS::EKS::Converters::AddonStatus

    # The version of the add-on.
    member addon_version : ::String, "addonVersion"

    # An object that represents the health of the add-on.
    member health : AWS::EKS::AddonHealth, "health"

    # The Amazon Resource Name (ARN) of the add-on.
    member addon_arn : ::String, "addonArn"

    # The Unix epoch timestamp at object creation.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix epoch timestamp for the last modification to the object.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the IAM role that's bound to the
    # Kubernetes `ServiceAccount` object that the add-on uses.
    member service_account_role_arn : ::String, "serviceAccountRoleArn"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # The publisher of the add-on.
    member publisher : ::String, "publisher"

    # The owner of the add-on.
    member owner : ::String, "owner"

    # Information about an Amazon EKS add-on from the Amazon Web Services
    # Marketplace.
    member marketplace_information : AWS::EKS::MarketplaceInformation, "marketplaceInformation"

    # The configuration values that you provided.
    member configuration_values : ::String, "configurationValues"

    # An array of EKS Pod Identity associations owned by the add-on. Each
    # association maps a role to a service account in a namespace in the
    # cluster.
    #
    # For more information, see [Attach an IAM Role to an Amazon EKS add-on
    # using EKS Pod
    # Identity](https://docs.aws.amazon.com/eks/latest/userguide/add-ons-iam.html)
    # in the *Amazon EKS User Guide*.
    member pod_identity_associations : ::Array(::String), "podIdentityAssociations"

    # The namespace configuration for the addon. This specifies the
    # Kubernetes namespace where the addon is installed.
    member namespace_config : AWS::EKS::AddonNamespaceConfigResponse, "namespaceConfig"

    define_shape_methods
  end

  # The summary information about the Amazon EKS add-on compatibility for
  # the next Kubernetes version for an insight check in the
  # `UPGRADE_READINESS` category.
  class AddonCompatibilityDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon EKS add-on.
    member name : ::String, "name"

    # The list of compatible Amazon EKS add-on versions for the next
    # Kubernetes version.
    member compatible_versions : ::Array(::String), "compatibleVersions"

    define_shape_methods
  end

  # The health of the add-on.
  class AddonHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object representing the health issues for an add-on.
    member issues : ::Array(AWS::EKS::AddonIssue), "issues"

    define_shape_methods
  end

  # Information about an add-on.
  class AddonInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the add-on.
    member addon_name : ::String, "addonName"

    # The type of the add-on.
    member type_ : ::String, "type"

    # An object representing information about available add-on versions and
    # compatible Kubernetes versions.
    member addon_versions : ::Array(AWS::EKS::AddonVersionInfo), "addonVersions"

    # The publisher of the add-on.
    member publisher : ::String, "publisher"

    # The owner of the add-on.
    member owner : ::String, "owner"

    # Information about the add-on from the Amazon Web Services Marketplace.
    member marketplace_information : AWS::EKS::MarketplaceInformation, "marketplaceInformation"

    # The default Kubernetes namespace where this addon is typically
    # installed if no custom namespace is specified.
    member default_namespace : ::String, "defaultNamespace"

    define_shape_methods
  end

  # An issue related to an add-on.
  class AddonIssue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A code that describes the type of issue.
    member code : (AWS::EKS::AddonIssueCode | ::String), "code", converter: AWS::EKS::Converters::AddonIssueCode

    # A message that provides details about the issue and what might cause
    # it.
    member message : ::String, "message"

    # The resource IDs of the issue.
    member resource_ids : ::Array(::String), "resourceIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::AddonIssueCode, AddonIssueCode,
    {AccessDenied, "AccessDenied", ""},
    {InternalFailure, "InternalFailure", ""},
    {ClusterUnreachable, "ClusterUnreachable", ""},
    {InsufficientNumberOfReplicas, "InsufficientNumberOfReplicas", ""},
    {ConfigurationConflict, "ConfigurationConflict", ""},
    {AdmissionRequestDenied, "AdmissionRequestDenied", ""},
    {UnsupportedAddonModification, "UnsupportedAddonModification", ""},
    {K8SResourceNotFound, "K8sResourceNotFound", ""},
    {AddonSubscriptionNeeded, "AddonSubscriptionNeeded", ""},
    {AddonPermissionFailure, "AddonPermissionFailure", ""},
  )

  # The namespace configuration request object for specifying a custom
  # namespace when creating an addon.
  class AddonNamespaceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the Kubernetes namespace to install the addon in. Must be
    # a valid RFC 1123 DNS label.
    member namespace : ::String, "namespace"

    define_shape_methods
  end

  # The namespace configuration response object containing information about
  # the namespace where an addon is installed.
  class AddonNamespaceConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Kubernetes namespace where the addon is installed.
    member namespace : ::String, "namespace"

    define_shape_methods
  end

  # A type of EKS Pod Identity association owned by an Amazon EKS add-on.
  #
  # Each association maps a role to a service account in a namespace in the
  # cluster.
  #
  # For more information, see [Attach an IAM Role to an Amazon EKS add-on
  # using EKS Pod
  # Identity](https://docs.aws.amazon.com/eks/latest/userguide/add-ons-iam.html)
  # in the *Amazon EKS User Guide*.
  class AddonPodIdentityAssociations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a Kubernetes Service Account.
    member service_account : ::String, "serviceAccount", required: true

    # **Required.**
    # The ARN of an IAM Role.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # Information about how to configure IAM for an add-on.
  class AddonPodIdentityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Kubernetes Service Account name used by the add-on.
    member service_account : ::String, "serviceAccount"

    # A suggested IAM Policy for the add-on.
    member recommended_managed_policies : ::Array(::String), "recommendedManagedPolicies"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::AddonStatus, AddonStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Degraded, "DEGRADED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Information about an add-on version.
  class AddonVersionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the add-on.
    member addon_version : ::String, "addonVersion"

    # The architectures that the version supports.
    member architecture : ::Array(::String), "architecture"

    # Indicates the compute type of the add-on version.
    member compute_types : ::Array(::String), "computeTypes"

    # An object representing the compatibilities of a version.
    member compatibilities : ::Array(AWS::EKS::Compatibility), "compatibilities"

    # Whether the add-on requires configuration.
    member requires_configuration : ::Bool, "requiresConfiguration", default: false

    # Indicates if the add-on requires IAM Permissions to operate, such as
    # networking permissions.
    member requires_iam_permissions : ::Bool, "requiresIamPermissions", default: false

    define_shape_methods
  end

  # A constraint specifying the allowed values for a parameter.
  class AllowedValuesConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of allowed values.
    member allowed_values : ::Array(::String), "allowedValues"

    define_shape_methods
  end

  # Configuration for integrating Argo CD with IAM Identity CenterIAM;
  # Identity Center. This allows you to use your organization's identity
  # provider for authentication to Argo CD.
  class ArgoCdAwsIdcConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Identity CenterIAM; Identity
    # Center instance to use for authentication.
    member idc_instance_arn : ::String, "idcInstanceArn", required: true

    # The Region where your IAM Identity CenterIAM; Identity Center instance
    # is located.
    member idc_region : ::String, "idcRegion"

    define_shape_methods
  end

  # The response object containing IAM Identity CenterIAM; Identity Center
  # configuration details for an Argo CD capability.
  class ArgoCdAwsIdcConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the IAM Identity CenterIAM; Identity
    # Center instance used for authentication.
    member idc_instance_arn : ::String, "idcInstanceArn"

    # The Region where the IAM Identity CenterIAM; Identity Center instance
    # is located.
    member idc_region : ::String, "idcRegion"

    # The Amazon Resource Name (ARN) of the managed application created in
    # IAM Identity CenterIAM; Identity Center for this Argo CD capability.
    # This application is automatically created and managed by Amazon EKS.
    member idc_managed_application_arn : ::String, "idcManagedApplicationArn"

    define_shape_methods
  end

  # Configuration settings for an Argo CD capability. This includes the
  # Kubernetes namespace, IAM Identity CenterIAM; Identity Center
  # integration, RBAC role mappings, and network access configuration.
  class ArgoCdConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration for IAM Identity CenterIAM; Identity Center integration.
    # When configured, users can authenticate to Argo CD using their IAM
    # Identity CenterIAM; Identity Center credentials.
    member aws_idc : AWS::EKS::ArgoCdAwsIdcConfigRequest, "awsIdc", required: true

    # The Kubernetes namespace where Argo CD resources will be created. If
    # not specified, the default namespace is used.
    member namespace : ::String, "namespace"

    # A list of role mappings that define which IAM Identity CenterIAM;
    # Identity Center users or groups have which Argo CD roles. Each mapping
    # associates an Argo CD role (`ADMIN`, `EDITOR`, or `VIEWER`) with one
    # or more IAM Identity CenterIAM; Identity Center identities.
    member rbac_role_mappings : ::Array(AWS::EKS::ArgoCdRoleMapping), "rbacRoleMappings"

    # Configuration for network access to the Argo CD capability's managed
    # API server endpoint. By default, the Argo CD server is accessible via
    # a public endpoint. You can optionally specify one or more VPC endpoint
    # IDs to enable private connectivity from your VPCs. When VPC endpoints
    # are configured, public access is blocked and the Argo CD server is
    # only accessible through the specified VPC endpoints.
    member network_access : AWS::EKS::ArgoCdNetworkAccessConfigRequest, "networkAccess"

    # An optional prefix used to construct the hostname of the Argo CD
    # server endpoint. If not specified, Amazon EKS automatically generates
    # the endpoint. This value can't be changed after the capability is
    # created.
    member endpoint_prefix : ::String, "endpointPrefix"

    define_shape_methods
  end

  # The response object containing Argo CD configuration details, including
  # the server URL that you use to access the Argo CD web interface and API.
  class ArgoCdConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Kubernetes namespace where Argo CD resources are monitored by your
    # Argo CD Capability.
    member namespace : ::String, "namespace"

    # The IAM Identity CenterIAM; Identity Center integration configuration.
    member aws_idc : AWS::EKS::ArgoCdAwsIdcConfigResponse, "awsIdc"

    # The list of role mappings that define which IAM Identity CenterIAM;
    # Identity Center users or groups have which Argo CD roles.
    member rbac_role_mappings : ::Array(AWS::EKS::ArgoCdRoleMapping), "rbacRoleMappings"

    # The network access configuration for the Argo CD capability's managed
    # API server endpoint. If VPC endpoint IDs are specified, public access
    # is blocked and the Argo CD server is only accessible through the
    # specified VPC endpoints.
    member network_access : AWS::EKS::ArgoCdNetworkAccessConfigResponse, "networkAccess"

    # The URL of the Argo CD server. Use this URL to access the Argo CD web
    # interface and API.
    member server_url : ::String, "serverUrl"

    # The prefix that was configured for the hostname of the Argo CD server
    # endpoint when the capability was created.
    member endpoint_prefix : ::String, "endpointPrefix"

    define_shape_methods
  end

  # Configuration for network access to the Argo CD capability's managed API
  # server endpoint. When VPC endpoint IDs are specified, public access is
  # blocked and the Argo CD server is only accessible through the specified
  # VPC endpoints.
  class ArgoCdNetworkAccessConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of VPC endpoint IDs to associate with the managed Argo CD API
    # server endpoint. Each VPC endpoint provides private connectivity from
    # a specific VPC to the Argo CD server. You can specify multiple VPC
    # endpoint IDs to enable access from multiple VPCs.
    member vpce_ids : ::Array(::String), "vpceIds"

    define_shape_methods
  end

  # The response object containing network access configuration for the Argo
  # CD capability's managed API server endpoint. If VPC endpoint IDs are
  # present, public access is blocked and the Argo CD server is only
  # accessible through the specified VPC endpoints.
  class ArgoCdNetworkAccessConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of VPC endpoint IDs associated with the managed Argo CD API
    # server endpoint. Each VPC endpoint provides private connectivity from
    # a specific VPC to the Argo CD server.
    member vpce_ids : ::Array(::String), "vpceIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::ArgoCdRole, ArgoCdRole,
    {Admin, "ADMIN", ""},
    {Editor, "EDITOR", ""},
    {Viewer, "VIEWER", ""},
  )

  # A mapping between an Argo CD role and IAM Identity CenterIAM; Identity
  # Center identities. This defines which users or groups have specific
  # permissions in Argo CD.
  class ArgoCdRoleMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Argo CD role to assign. Valid values are:
    #
    # - `ADMIN` – Full administrative access to Argo CD.
    # - `EDITOR` – Edit access to Argo CD resources.
    # - `VIEWER` – Read-only access to Argo CD resources.
    member role : (AWS::EKS::ArgoCdRole | ::String), "role", converter: AWS::EKS::Converters::ArgoCdRole, required: true

    # **Required.**
    # A list of IAM Identity CenterIAM; Identity Center identities (users or
    # groups) that should be assigned this Argo CD role.
    member identities : ::Array(AWS::EKS::SsoIdentity), "identities", required: true

    define_shape_methods
  end

  class AssociateAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM user or role for the
    # `AccessEntry` that you're associating the access policy to.
    member principal_arn : ::String, "principalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "principalArn"}

    # **Required.**
    # The ARN of the `AccessPolicy` that you're associating. For a list of
    # ARNs, use `ListAccessPolicies`.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The scope for the `AccessPolicy`. You can scope access policies to an
    # entire cluster or to specific Kubernetes namespaces.
    member access_scope : AWS::EKS::AccessScope, "accessScope", required: true

    define_shape_methods
  end

  class AssociateAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of your cluster.
    member cluster_name : ::String, "clusterName"

    # The ARN of the IAM principal for the `AccessEntry`.
    member principal_arn : ::String, "principalArn"

    # The `AccessPolicy` and scope associated to the `AccessEntry`.
    member associated_access_policy : AWS::EKS::AssociatedAccessPolicy, "associatedAccessPolicy"

    define_shape_methods
  end

  class AssociateEncryptionConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The configuration you are using for encryption.
    member encryption_config : ::Array(AWS::EKS::EncryptionConfig), "encryptionConfig", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateEncryptionConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member update : AWS::EKS::Update, "update"

    define_shape_methods
  end

  class AssociateIdentityProviderConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # An object representing an OpenID Connect (OIDC) identity provider
    # configuration.
    member oidc : AWS::EKS::OidcIdentityProviderConfigRequest, "oidc", required: true

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateIdentityProviderConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member update : AWS::EKS::Update, "update"

    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # An access policy association.
  class AssociatedAccessPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AccessPolicy`.
    member policy_arn : ::String, "policyArn"

    # The scope of the access policy.
    member access_scope : AWS::EKS::AccessScope, "accessScope"

    # The date and time the `AccessPolicy` was associated with an
    # `AccessEntry`.
    member associated_at : ::Time, "associatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix epoch timestamp for the last modification to the object.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::AuthenticationMode, AuthenticationMode,
    {Api, "API", ""},
    {ApiAndConfigMap, "API_AND_CONFIG_MAP", ""},
    {ConfigMap, "CONFIG_MAP", ""},
  )

  # An Auto Scaling group that is associated with an Amazon EKS managed node
  # group.
  class AutoScalingGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Auto Scaling group associated with an Amazon EKS
    # managed node group.
    member name : ::String, "name"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This exception is thrown if the request contains a semantic error. The
    # precise meaning will depend on the API, and will be documented in the
    # error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown if the request contains a semantic error. The
  # precise meaning will depend on the API, and will be documented in the
  # error message.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Indicates the current configuration of the block storage capability on
  # your EKS Auto Mode cluster. For example, if the capability is enabled or
  # disabled. If the block storage capability is enabled, EKS Auto Mode will
  # create and delete EBS volumes in your Amazon Web Services account. For
  # more information, see EKS Auto Mode block storage capability in the
  # *Amazon EKS User Guide*.
  class BlockStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates if the block storage capability is enabled on your EKS Auto
    # Mode cluster. If the block storage capability is enabled, EKS Auto
    # Mode will create and delete EBS volumes in your Amazon Web Services
    # account.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  class CancelUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon EKS cluster associated with the update.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The ID of the update to cancel.
    member update_id : ::String, "updateId", ignore_serialize: true, required: true, http: {location: :label, wire: "updateId"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the specified update.
    member update : AWS::EKS::Update, "update"

    define_shape_methods
  end

  # Contains information about the latest cancellation of an update to an
  # Amazon EKS cluster.
  class Cancellation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the cancellation. Valid values are `InProgress`,
    # `Failed`, and `Successful`.
    member status : (AWS::EKS::CancellationStatus | ::String), "status", converter: AWS::EKS::Converters::CancellationStatus

    # A message providing additional details about the cancellation, such as
    # the reason for the cancellation or failure details.
    member reason : ::String, "reason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::CancellationStatus, CancellationStatus,
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Successful, "Successful", ""},
  )

  # An object representing a managed capability in an Amazon EKS cluster.
  # This includes all configuration, status, and health information for the
  # capability.
  class Capability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the capability within the cluster.
    member capability_name : ::String, "capabilityName"

    # The Amazon Resource Name (ARN) of the capability.
    member arn : ::String, "arn"

    # The name of the Amazon EKS cluster that contains this capability.
    member cluster_name : ::String, "clusterName"

    # The type of capability. Valid values are `ACK`, `ARGOCD`, or `KRO`.
    member type_ : (AWS::EKS::CapabilityType | ::String), "type", converter: AWS::EKS::Converters::CapabilityType

    # The Amazon Resource Name (ARN) of the IAM role that the capability
    # uses to interact with Amazon Web Services services.
    member role_arn : ::String, "roleArn"

    # The current status of the capability. Valid values include:
    #
    # - `CREATING` – The capability is being created.
    # - `ACTIVE` – The capability is running and available.
    # - `UPDATING` – The capability is being updated.
    # - `DELETING` – The capability is being deleted.
    # - `CREATE_FAILED` – The capability creation failed.
    # - `UPDATE_FAILED` – The capability update failed.
    # - `DELETE_FAILED` – The capability deletion failed.
    member status : (AWS::EKS::CapabilityStatus | ::String), "status", converter: AWS::EKS::Converters::CapabilityStatus

    # The version of the capability software that is currently running.
    member version : ::String, "version"

    # The configuration settings for the capability. The structure varies
    # depending on the capability type.
    member configuration : AWS::EKS::CapabilityConfigurationResponse, "configuration"

    member tags : ::Hash(::String, ::String), "tags"

    # Health information for the capability, including any issues that may
    # be affecting its operation.
    member health : AWS::EKS::CapabilityHealth, "health"

    # The Unix epoch timestamp in seconds for when the capability was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix epoch timestamp in seconds for when the capability was last
    # modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The delete propagation policy for the capability. Currently, the only
    # supported value is `RETAIN`, which keeps all resources managed by the
    # capability when the capability is deleted.
    member delete_propagation_policy : (AWS::EKS::CapabilityDeletePropagationPolicy | ::String), "deletePropagationPolicy", converter: AWS::EKS::Converters::CapabilityDeletePropagationPolicy

    define_shape_methods
  end

  # Configuration settings for a capability. The structure of this object
  # varies depending on the capability type.
  class CapabilityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration settings specific to Argo CD capabilities. This field is
    # only used when creating or updating an Argo CD capability.
    member argo_cd : AWS::EKS::ArgoCdConfigRequest, "argoCd"

    # Configuration settings specific to ACK (Amazon Web Services
    # Controllers for Kubernetes) capabilities. This field is only used when
    # creating or updating an ACK capability.
    member ack : AWS::EKS::AckConfigRequest, "ack"

    define_shape_methods
  end

  # The response object containing capability configuration details.
  class CapabilityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration settings for an Argo CD capability, including the server
    # URL and other Argo CD-specific settings.
    member argo_cd : AWS::EKS::ArgoCdConfigResponse, "argoCd"

    # Configuration settings for an ACK (Amazon Web Services Controllers for
    # Kubernetes) capability, including the cross-namespace reference
    # setting and the list of disabled services.
    member ack : AWS::EKS::AckConfigResponse, "ack"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::CapabilityDeletePropagationPolicy, CapabilityDeletePropagationPolicy,
    {Retain, "RETAIN", ""},
  )

  # Health information for a capability, including any issues that may be
  # affecting its operation.
  class CapabilityHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of issues affecting the capability. If this list is empty, the
    # capability is healthy.
    member issues : ::Array(AWS::EKS::CapabilityIssue), "issues"

    define_shape_methods
  end

  # An issue affecting a capability's health or operation.
  class CapabilityIssue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A code identifying the type of issue. This can be used to
    # programmatically handle specific issue types.
    member code : (AWS::EKS::CapabilityIssueCode | ::String), "code", converter: AWS::EKS::Converters::CapabilityIssueCode

    # A human-readable message describing the issue and potential
    # remediation steps.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::CapabilityIssueCode, CapabilityIssueCode,
    {AccessDenied, "AccessDenied", ""},
    {ClusterUnreachable, "ClusterUnreachable", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EKS::CapabilityStatus, CapabilityStatus,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Degraded, "DEGRADED", ""},
  )

  # A summary of a capability, containing basic information without the full
  # configuration details. This is returned by the `ListCapabilities`
  # operation.
  class CapabilitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the capability within the cluster.
    member capability_name : ::String, "capabilityName"

    # The Amazon Resource Name (ARN) of the capability.
    member arn : ::String, "arn"

    # The type of capability. Valid values are `ACK`, `ARGOCD`, or `KRO`.
    member type_ : (AWS::EKS::CapabilityType | ::String), "type", converter: AWS::EKS::Converters::CapabilityType

    # The current status of the capability.
    member status : (AWS::EKS::CapabilityStatus | ::String), "status", converter: AWS::EKS::Converters::CapabilityStatus

    # The version of the capability software that is currently running.
    member version : ::String, "version"

    # The Unix epoch timestamp in seconds for when the capability was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix epoch timestamp in seconds for when the capability was last
    # modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::CapabilityType, CapabilityType,
    {Ack, "ACK", ""},
    {Kro, "KRO", ""},
    {Argocd, "ARGOCD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EKS::CapacityTypes, CapacityTypes,
    {OnDemand, "ON_DEMAND", ""},
    {Spot, "SPOT", ""},
    {CapacityBlock, "CAPACITY_BLOCK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EKS::Category, Category,
    {UpgradeReadiness, "UPGRADE_READINESS", ""},
    {Misconfiguration, "MISCONFIGURATION", ""},
    {RollbackReadiness, "ROLLBACK_READINESS", ""},
    {CaRotation, "CA_ROTATION", ""},
  )

  # An object representing the `certificate-authority-data` for your
  # cluster.
  class Certificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Base64-encoded certificate data required to communicate with your
    # cluster. Add this to the `certificate-authority-data` section of the
    # `kubeconfig` file for your cluster.
    member data : ::String, "data"

    # An object identifying the certificate authority that is currently
    # signing certificates for the cluster.
    member active : AWS::EKS::ActiveCertificateAuthority, "active"

    define_shape_methods
  end

  # An object representing a certificate authority (CA) for an Amazon EKS
  # cluster.
  class CertificateAuthority
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the certificate authority.
    member id : ::String, "id"

    # The Unix epoch timestamp in seconds for when the certificate authority
    # was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The entity that created the certificate authority. Certificate
    # authorities that you create are `CUSTOMER`; those that Amazon EKS
    # provisions on your behalf, such as a cluster's initial certificate
    # authority, are `EKS`.
    member created_by : (AWS::EKS::CertificateAuthorityCreatedBy | ::String), "createdBy", converter: AWS::EKS::Converters::CertificateAuthorityCreatedBy

    # The Unix epoch timestamp in seconds for when the certificate authority
    # was last activated as the cluster's signer. This value is absent if
    # the certificate authority has never been activated.
    member activated_at : ::Time, "activatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The entity that most recently activated the certificate authority. A
    # value of `EKS` indicates that Amazon EKS activated it automatically;
    # `CUSTOMER` indicates that you activated it.
    member activated_by : (AWS::EKS::CertificateAuthorityActivatedBy | ::String), "activatedBy", converter: AWS::EKS::Converters::CertificateAuthorityActivatedBy

    # The signing status of the certificate authority. `IN_USE` means the
    # certificate authority is currently signing certificates for the
    # cluster, `ACTIVATING` means it's being promoted to the signer, and
    # `NOT_USED` means it's trusted by the cluster (for example, a successor
    # CA during a rotation, or a retired outgoing CA) but isn't the signer.
    member signing_status : (AWS::EKS::CertificateAuthoritySigningStatus | ::String), "signingStatus", converter: AWS::EKS::Converters::CertificateAuthoritySigningStatus

    # The distribution status of the certificate authority, which tracks
    # whether Amazon EKS has distributed its trust to the Amazon Web
    # Services managed components in your cluster (the control plane, Amazon
    # EKS Auto Mode instances, and Amazon Web Services Fargate nodes). Valid
    # values are `IN_PROGRESS`, `COMPLETE`, `FAILED`, and `DELETING`. A
    # successor CA can only be activated after its distribution status is
    # `COMPLETE`.
    member distribution_status : (AWS::EKS::CertificateAuthorityDistributionStatus | ::String), "distributionStatus", converter: AWS::EKS::Converters::CertificateAuthorityDistributionStatus

    # The validity period of the certificate authority's certificate.
    member validity : AWS::EKS::CertificateAuthorityValidity, "validity"

    # The scheduled auto-activation events for the certificate authority,
    # computed from its validity period.
    member scheduled_events : AWS::EKS::CertificateAuthorityScheduledEvents, "scheduledEvents"

    # Indicates whether CA rollback is still available for this certificate
    # authority. After you activate a successor CA, rollback lets you revert
    # to the outgoing CA for a limited period while you finish updating any
    # worker nodes or clients that were missed.
    member rollback_available : ::Bool, "rollbackAvailable"

    # The Base64-encoded public certificate of the certificate authority.
    member data : ::String, "data"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::CertificateAuthorityActivatedBy, CertificateAuthorityActivatedBy,
    {Eks, "EKS", ""},
    {Customer, "CUSTOMER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EKS::CertificateAuthorityCreatedBy, CertificateAuthorityCreatedBy,
    {Eks, "EKS", ""},
    {Customer, "CUSTOMER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EKS::CertificateAuthorityDistributionStatus, CertificateAuthorityDistributionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
  )

  # The scheduled events during which Amazon EKS may automatically activate
  # a certificate authority, computed from its validity period. These events
  # help ensure that a cluster's signing certificate authority is rotated
  # before its certificate expires.
  class CertificateAuthorityScheduledEvents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The earliest Unix epoch timestamp in seconds at which Amazon EKS may
    # automatically activate this certificate authority.
    member first_auto_activation : ::Time, "firstAutoActivation", converter: AWS::JSON::EpochSecondsConverter

    # The Unix epoch timestamp in seconds by which Amazon EKS will
    # automatically activate this certificate authority if you haven't
    # already activated it.
    member final_auto_activation : ::Time, "finalAutoActivation", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::CertificateAuthoritySigningStatus, CertificateAuthoritySigningStatus,
    {NotUsed, "NOT_USED", ""},
    {Activating, "ACTIVATING", ""},
    {InUse, "IN_USE", ""},
  )

  # Summary information about a certificate authority (CA) for an Amazon EKS
  # cluster, returned by
  # [`ListCertificateAuthorities`](https://docs.aws.amazon.com/eks/latest/APIReference/API_ListCertificateAuthorities.html)
  # and the certificate-authority write operations.
  class CertificateAuthoritySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the certificate authority.
    member id : ::String, "id"

    # The Unix epoch timestamp in seconds for when the certificate authority
    # was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The entity that created the certificate authority, either `CUSTOMER`
    # or `EKS`.
    member created_by : (AWS::EKS::CertificateAuthorityCreatedBy | ::String), "createdBy", converter: AWS::EKS::Converters::CertificateAuthorityCreatedBy

    # The Unix epoch timestamp in seconds for when the certificate authority
    # was last activated. This value is absent if the certificate authority
    # has never been activated.
    member activated_at : ::Time, "activatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The entity that most recently activated the certificate authority,
    # either `CUSTOMER` or `EKS`.
    member activated_by : (AWS::EKS::CertificateAuthorityActivatedBy | ::String), "activatedBy", converter: AWS::EKS::Converters::CertificateAuthorityActivatedBy

    # The signing status of the certificate authority: `IN_USE`,
    # `ACTIVATING`, or `NOT_USED`.
    member signing_status : (AWS::EKS::CertificateAuthoritySigningStatus | ::String), "signingStatus", converter: AWS::EKS::Converters::CertificateAuthoritySigningStatus

    # The distribution status of the certificate authority: `IN_PROGRESS`,
    # `COMPLETE`, `FAILED`, or `DELETING`.
    member distribution_status : (AWS::EKS::CertificateAuthorityDistributionStatus | ::String), "distributionStatus", converter: AWS::EKS::Converters::CertificateAuthorityDistributionStatus

    define_shape_methods
  end

  # The validity period of a certificate authority's certificate.
  class CertificateAuthorityValidity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Unix epoch timestamp in seconds for the start of the certificate
    # authority's validity period.
    member not_before : ::Time, "notBefore", converter: AWS::JSON::EpochSecondsConverter

    # The Unix epoch timestamp in seconds for the end of the certificate
    # authority's validity period.
    member not_after : ::Time, "notAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EKS cluster associated with the exception.
    member cluster_name : ::String, "clusterName"

    # The Amazon EKS managed node group associated with the exception.
    member nodegroup_name : ::String, "nodegroupName"

    # The Amazon EKS add-on name associated with the exception.
    member addon_name : ::String, "addonName"

    # The Amazon EKS subscription ID with the exception.
    member subscription_id : ::String, "subscriptionId"

    # These errors are usually caused by a client action. Actions can
    # include using an action or resource on behalf of an [IAM
    # principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_terms-and-concepts.html)
    # that doesn't have permissions to use the action or resource or
    # specifying an identifier that is not valid.
    member message : ::String, "message"

    define_shape_methods
  end

  # These errors are usually caused by a client action. Actions can include
  # using an action or resource on behalf of an [IAM
  # principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_terms-and-concepts.html)
  # that doesn't have permissions to use the action or resource or
  # specifying an identifier that is not valid.
  class ClientException < ServiceError
    json_error ClientExceptionPayload, message: message, message_key: "message"
  end

  # Details about clients using the deprecated resources.
  class ClientStat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user agent of the Kubernetes client using the deprecated resource.
    member user_agent : ::String, "userAgent"

    # The number of requests from the Kubernetes client seen over the last
    # 30 days.
    member number_of_requests_last30_days : ::Int32, "numberOfRequestsLast30Days", default: 0

    # The timestamp of the last request seen from the Kubernetes client.
    member last_request_time : ::Time, "lastRequestTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An object representing an Amazon EKS cluster.
  class Cluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of your cluster.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the cluster.
    member arn : ::String, "arn"

    # The Unix epoch timestamp at object creation.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Kubernetes server version for the cluster.
    member version : ::String, "version"

    # The endpoint for your Kubernetes API server.
    member endpoint : ::String, "endpoint"

    # The Amazon Resource Name (ARN) of the IAM role that provides
    # permissions for the Kubernetes control plane to make calls to Amazon
    # Web Services API operations on your behalf.
    member role_arn : ::String, "roleArn"

    # The VPC configuration used by the cluster control plane. Amazon EKS
    # VPC resources have specific requirements to work properly with
    # Kubernetes. For more information, see [Cluster VPC
    # considerations](https://docs.aws.amazon.com/eks/latest/userguide/network_reqs.html)
    # and [Cluster security group
    # considerations](https://docs.aws.amazon.com/eks/latest/userguide/sec-group-reqs.html)
    # in the *Amazon EKS User Guide*.
    member resources_vpc_config : AWS::EKS::VpcConfigResponse, "resourcesVpcConfig"

    # The Kubernetes network configuration for the cluster.
    member kubernetes_network_config : AWS::EKS::KubernetesNetworkConfigResponse, "kubernetesNetworkConfig"

    # The logging configuration for your cluster.
    member logging : AWS::EKS::Logging, "logging"

    # The identity provider information for the cluster.
    member identity : AWS::EKS::Identity, "identity"

    # The current status of the cluster.
    member status : (AWS::EKS::ClusterStatus | ::String), "status", converter: AWS::EKS::Converters::ClusterStatus

    # The `certificate-authority-data` for your cluster.
    member certificate_authority : AWS::EKS::Certificate, "certificateAuthority"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # The platform version of your Amazon EKS cluster. For more information
    # about clusters deployed on the Amazon Web Services Cloud, see
    # [Platform
    # versions](https://docs.aws.amazon.com/eks/latest/userguide/platform-versions.html)
    # in the *Amazon EKS User Guide* . For more information about local
    # clusters deployed on an Outpost, see [Amazon EKS local cluster
    # platform
    # versions](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-platform-versions.html)
    # in the *Amazon EKS User Guide* .
    member platform_version : ::String, "platformVersion"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # The encryption configuration for the cluster.
    member encryption_config : ::Array(AWS::EKS::EncryptionConfig), "encryptionConfig"

    # The configuration used to connect to a cluster for registration.
    member connector_config : AWS::EKS::ConnectorConfigResponse, "connectorConfig"

    # The ID of your local Amazon EKS cluster on an Amazon Web Services
    # Outpost. This property isn't available for an Amazon EKS cluster on
    # the Amazon Web Services cloud.
    member id : ::String, "id"

    # An object representing the health of your Amazon EKS cluster.
    member health : AWS::EKS::ClusterHealth, "health"

    # An object representing the configuration of your local Amazon EKS
    # cluster on an Amazon Web Services Outpost. This object isn't available
    # for clusters on the Amazon Web Services cloud.
    member outpost_config : AWS::EKS::OutpostConfigResponse, "outpostConfig"

    # The access configuration for the cluster.
    member access_config : AWS::EKS::AccessConfigResponse, "accessConfig"

    # This value indicates if extended support is enabled or disabled for
    # the cluster.
    #
    # [Learn more about EKS Extended Support in the Amazon EKS User
    # Guide.](https://docs.aws.amazon.com/eks/latest/userguide/extended-support-control.html)
    member upgrade_policy : AWS::EKS::UpgradePolicyResponse, "upgradePolicy"

    # The configuration for zonal shift for the cluster.
    member zonal_shift_config : AWS::EKS::ZonalShiftConfigResponse, "zonalShiftConfig"

    # The configuration in the cluster for EKS Hybrid Nodes. You can add,
    # change, or remove this configuration after the cluster is created.
    member remote_network_config : AWS::EKS::RemoteNetworkConfigResponse, "remoteNetworkConfig"

    # Indicates the current configuration of the compute capability on your
    # EKS Auto Mode cluster. For example, if the capability is enabled or
    # disabled. If the compute capability is enabled, EKS Auto Mode will
    # create and delete EC2 Managed Instances in your Amazon Web Services
    # account. For more information, see EKS Auto Mode compute capability in
    # the *Amazon EKS User Guide*.
    member compute_config : AWS::EKS::ComputeConfigResponse, "computeConfig"

    # Indicates the current configuration of the block storage capability on
    # your EKS Auto Mode cluster. For example, if the capability is enabled
    # or disabled. If the block storage capability is enabled, EKS Auto Mode
    # will create and delete EBS volumes in your Amazon Web Services
    # account. For more information, see EKS Auto Mode block storage
    # capability in the *Amazon EKS User Guide*.
    member storage_config : AWS::EKS::StorageConfigResponse, "storageConfig"

    # The current deletion protection setting for the cluster. When `true`,
    # deletion protection is enabled and the cluster cannot be deleted until
    # protection is disabled. When `false`, the cluster can be deleted
    # normally. This setting only applies to clusters in an active state.
    member deletion_protection : ::Bool, "deletionProtection"

    # The control plane scaling tier configuration. For more information,
    # see EKS Provisioned Control Plane in the Amazon EKS User Guide.
    member control_plane_scaling_config : AWS::EKS::ControlPlaneScalingConfig, "controlPlaneScalingConfig"

    # The Kubernetes API server configuration for the cluster.
    member kube_api_server_config : AWS::EKS::KubeApiServerConfigResponse, "kubeApiServerConfig"

    # The Kubernetes scheduler configuration for the cluster.
    member kube_scheduler_config : AWS::EKS::KubeSchedulerConfigResponse, "kubeSchedulerConfig"

    # The Kubernetes controller manager configuration for the cluster.
    member kube_controller_manager_config : AWS::EKS::KubeControllerManagerConfigResponse, "kubeControllerManagerConfig"

    define_shape_methods
  end

  # An object representing the health of your Amazon EKS cluster.
  class ClusterHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object representing the health issues of your Amazon EKS cluster.
    member issues : ::Array(AWS::EKS::ClusterIssue), "issues"

    define_shape_methods
  end

  # An issue with your Amazon EKS cluster.
  class ClusterIssue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the issue.
    member code : (AWS::EKS::ClusterIssueCode | ::String), "code", converter: AWS::EKS::Converters::ClusterIssueCode

    # A description of the issue.
    member message : ::String, "message"

    # The resource IDs that the issue relates to.
    member resource_ids : ::Array(::String), "resourceIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::ClusterIssueCode, ClusterIssueCode,
    {AccessDenied, "AccessDenied", ""},
    {ClusterUnreachable, "ClusterUnreachable", ""},
    {ConfigurationConflict, "ConfigurationConflict", ""},
    {InternalFailure, "InternalFailure", ""},
    {ResourceLimitExceeded, "ResourceLimitExceeded", ""},
    {ResourceNotFound, "ResourceNotFound", ""},
    {IamRoleNotFound, "IamRoleNotFound", ""},
    {VpcNotFound, "VpcNotFound", ""},
    {InsufficientFreeAddresses, "InsufficientFreeAddresses", ""},
    {Ec2ServiceNotSubscribed, "Ec2ServiceNotSubscribed", ""},
    {Ec2SubnetNotFound, "Ec2SubnetNotFound", ""},
    {Ec2SecurityGroupNotFound, "Ec2SecurityGroupNotFound", ""},
    {KmsGrantRevoked, "KmsGrantRevoked", ""},
    {KmsKeyNotFound, "KmsKeyNotFound", ""},
    {KmsKeyMarkedForDeletion, "KmsKeyMarkedForDeletion", ""},
    {KmsKeyDisabled, "KmsKeyDisabled", ""},
    {StsRegionalEndpointDisabled, "StsRegionalEndpointDisabled", ""},
    {UnsupportedVersion, "UnsupportedVersion", ""},
    {Other, "Other", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EKS::ClusterStatus, ClusterStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
    {Pending, "PENDING", ""},
  )

  # Contains details about a specific EKS cluster version.
  class ClusterVersionInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Kubernetes version for the cluster.
    member cluster_version : ::String, "clusterVersion"

    # The type of cluster this version is for.
    member cluster_type : ::String, "clusterType"

    # Default platform version for this Kubernetes version.
    member default_platform_version : ::String, "defaultPlatformVersion"

    # Indicates if this is a default version.
    member default_version : ::Bool, "defaultVersion", default: false

    # The release date of this cluster version.
    member release_date : ::Time, "releaseDate", converter: AWS::JSON::EpochSecondsConverter

    # Date when standard support ends for this version.
    member end_of_standard_support_date : ::Time, "endOfStandardSupportDate", converter: AWS::JSON::EpochSecondsConverter

    # Date when extended support ends for this version.
    member end_of_extended_support_date : ::Time, "endOfExtendedSupportDate", converter: AWS::JSON::EpochSecondsConverter

    # **Important:**
    #
    # This field is deprecated. Use `versionStatus` instead, as that field
    # matches for input and output of this action.
    #
    # Current status of this cluster version.
    member status : (AWS::EKS::ClusterVersionStatus | ::String), "status", converter: AWS::EKS::Converters::ClusterVersionStatus

    # Current status of this cluster version.
    member version_status : (AWS::EKS::VersionStatus | ::String), "versionStatus", converter: AWS::EKS::Converters::VersionStatus

    # The patch version of Kubernetes for this cluster version.
    member kubernetes_patch_version : ::String, "kubernetesPatchVersion"

    # The available provisioned control plane scaling tiers and their
    # capabilities for this Kubernetes version.
    member control_plane_scaling_tiers : ::Array(AWS::EKS::ControlPlaneScalingTierInfo), "controlPlaneScalingTiers"

    # The default control plane component configuration and constraints for
    # this Kubernetes version.
    member control_plane_component_config : AWS::EKS::ControlPlaneConfigInfo, "controlPlaneComponentConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::ClusterVersionStatus, ClusterVersionStatus,
    {Unsupported, "unsupported", ""},
    {StandardSupport, "standard-support", ""},
    {ExtendedSupport, "extended-support", ""},
  )

  # Compatibility information.
  class Compatibility
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The supported Kubernetes version of the cluster.
    member cluster_version : ::String, "clusterVersion"

    # The supported compute platform.
    member platform_versions : ::Array(::String), "platformVersions"

    # The supported default version.
    member default_version : ::Bool, "defaultVersion", default: false

    define_shape_methods
  end

  # Request to update the configuration of the compute capability of your
  # EKS Auto Mode cluster. For example, enable the capability. For more
  # information, see EKS Auto Mode compute capability in the *Amazon EKS
  # User Guide*.
  class ComputeConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Request to enable or disable the compute capability on your EKS Auto
    # Mode cluster. If the compute capability is enabled, EKS Auto Mode will
    # create and delete EC2 Managed Instances in your Amazon Web Services
    # account.
    member enabled : ::Bool, "enabled"

    # Configuration for node pools that defines the compute resources for
    # your EKS Auto Mode cluster. For more information, see EKS Auto Mode
    # Node Pools in the *Amazon EKS User Guide*.
    member node_pools : ::Array(::String), "nodePools"

    # The ARN of the IAM Role EKS will assign to EC2 Managed Instances in
    # your EKS Auto Mode cluster. This value cannot be changed after the
    # compute capability of EKS Auto Mode is enabled. For more information,
    # see the IAM Reference in the *Amazon EKS User Guide*.
    member node_role_arn : ::String, "nodeRoleArn"

    define_shape_methods
  end

  # Indicates the status of the request to update the compute capability of
  # your EKS Auto Mode cluster.
  class ComputeConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates if the compute capability is enabled on your EKS Auto Mode
    # cluster. If the compute capability is enabled, EKS Auto Mode will
    # create and delete EC2 Managed Instances in your Amazon Web Services
    # account.
    member enabled : ::Bool, "enabled"

    # Indicates the current configuration of node pools in your EKS Auto
    # Mode cluster. For more information, see EKS Auto Mode Node Pools in
    # the *Amazon EKS User Guide*.
    member node_pools : ::Array(::String), "nodePools"

    # The ARN of the IAM Role EKS will assign to EC2 Managed Instances in
    # your EKS Auto Mode cluster.
    member node_role_arn : ::String, "nodeRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::ConnectorConfigProvider, ConnectorConfigProvider,
    {EksAnywhere, "EKS_ANYWHERE", ""},
    {Anthos, "ANTHOS", ""},
    {Gke, "GKE", ""},
    {Aks, "AKS", ""},
    {Openshift, "OPENSHIFT", ""},
    {Tanzu, "TANZU", ""},
    {Rancher, "RANCHER", ""},
    {Ec2, "EC2", ""},
    {Other, "OTHER", ""},
  )

  # The configuration sent to a cluster for configuration.
  class ConnectorConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the role that is authorized to
    # request the connector configuration.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The cloud provider for the target cluster to connect.
    member provider : (AWS::EKS::ConnectorConfigProvider | ::String), "provider", converter: AWS::EKS::Converters::ConnectorConfigProvider, required: true

    define_shape_methods
  end

  # The full description of your connected cluster.
  class ConnectorConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique ID associated with the cluster for registration purposes.
    member activation_id : ::String, "activationId"

    # A unique code associated with the cluster for registration purposes.
    member activation_code : ::String, "activationCode"

    # The expiration time of the connected cluster. The cluster's YAML file
    # must be applied through the native provider.
    member activation_expiry : ::Time, "activationExpiry", converter: AWS::JSON::EpochSecondsConverter

    # The cluster's cloud service provider.
    member provider : ::String, "provider"

    # The Amazon Resource Name (ARN) of the role to communicate with
    # services from the connected Kubernetes cluster.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  # The control plane component configuration defaults and constraints.
  class ControlPlaneConfigInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Kubernetes API server configuration defaults and constraints.
    member kube_api_server_config : AWS::EKS::KubeApiServerVersionConfig, "kubeApiServerConfig"

    # The Kubernetes scheduler configuration defaults and constraints.
    member kube_scheduler_config : AWS::EKS::KubeSchedulerVersionConfig, "kubeSchedulerConfig"

    # The Kubernetes controller manager configuration defaults and
    # constraints.
    member kube_controller_manager_config : AWS::EKS::KubeControllerManagerVersionConfig, "kubeControllerManagerConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::ControlPlaneEgressModeType, ControlPlaneEgressModeType,
    {AwsManaged, "AWS_MANAGED", ""},
    {CustomerRouted, "CUSTOMER_ROUTED", ""},
    {CustomerIsolated, "CUSTOMER_ISOLATED", ""},
  )

  # The placement configuration for all the control plane instances of your
  # local Amazon EKS cluster on an Amazon Web Services Outpost. For more
  # information, see [Capacity
  # considerations](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-capacity-considerations.html)
  # in the *Amazon EKS User Guide*.
  class ControlPlanePlacementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the placement group for the Kubernetes control plane
    # instances. This setting can't be changed after cluster creation.
    member group_name : ::String, "groupName"

    # Optional parameter to specify the placement group spread level for
    # control plane instances. If not provided, Amazon EKS will deploy
    # control plane instances without a placement group.
    member spread_level : (AWS::EKS::SpreadLevel | ::String), "spreadLevel", converter: AWS::EKS::Converters::SpreadLevel

    define_shape_methods
  end

  # The placement configuration for all the control plane instances of your
  # local Amazon EKS cluster on an Amazon Web Services Outpost. For more
  # information, see [Capacity
  # considerations](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-capacity-considerations.html)
  # in the *Amazon EKS User Guide*.
  class ControlPlanePlacementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the placement group for the Kubernetes control plane
    # instances.
    member group_name : ::String, "groupName"

    # The spread level used with the placement group for control plane
    # instances on your local Amazon EKS cluster on Amazon Web Services
    # Outposts.
    member spread_level : (AWS::EKS::SpreadLevel | ::String), "spreadLevel", converter: AWS::EKS::Converters::SpreadLevel

    define_shape_methods
  end

  # The control plane scaling tier configuration. For more information, see
  # EKS Provisioned Control Plane in the Amazon EKS User Guide.
  class ControlPlaneScalingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The control plane scaling tier configuration. Available options are
    # `standard`, `tier-xl`, `tier-2xl`, `tier-4xl, or tier-8xl`. For more
    # information, see EKS Provisioned Control Plane in the Amazon EKS User
    # Guide.
    member tier : (AWS::EKS::ProvisionedControlPlaneTier | ::String), "tier", converter: AWS::EKS::Converters::ProvisionedControlPlaneTier

    define_shape_methods
  end

  # Information about a provisioned control plane scaling tier.
  class ControlPlaneScalingTierInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the scaling tier.
    member tier_name : ::String, "tierName"

    # The maximum API request concurrency supported by this tier.
    member api_request_concurrency : ::Int32, "apiRequestConcurrency"

    # The maximum pod scheduling rate per second supported by this tier.
    member pod_scheduling_rate_per_second : ::Int32, "podSchedulingRatePerSecond"

    # The maximum cluster database size in GB supported by this tier.
    member cluster_database_size_gb : ::Int32, "clusterDatabaseSizeGb"

    # The control plane component configuration overrides specific to this
    # scaling tier.
    member control_plane_component_config_overrides : AWS::EKS::ControlPlaneConfigInfo, "controlPlaneComponentConfigOverrides"

    define_shape_methods
  end

  # Indicates the current configuration of Gateway API custom resource
  # definition (CRD) management on your EKS Auto Mode cluster. For example,
  # if CRD management is enabled or disabled. For more information, see EKS
  # Auto Mode load balancing capability in the *Amazon EKS User Guide*.
  class CrdManagementConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates if Gateway API CRD management is enabled on your EKS Auto
    # Mode cluster. If CRD management is enabled, EKS Auto Mode will create
    # and update the Gateway API CRDs in your EKS Auto Mode cluster.
    member managed : ::Bool, "managed"

    define_shape_methods
  end

  # The access configuration information for the cluster.
  class CreateAccessConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether or not the cluster creator IAM principal was set as
    # a cluster admin access entry during cluster creation time. The default
    # value is `true`.
    member bootstrap_cluster_creator_admin_permissions : ::Bool, "bootstrapClusterCreatorAdminPermissions"

    # The desired authentication mode for the cluster. If you create a
    # cluster by using the EKS API, Amazon Web Services SDKs, or
    # CloudFormation, the default is `CONFIG_MAP`. If you create the cluster
    # by using the Amazon Web Services Management Console, the default value
    # is `API_AND_CONFIG_MAP`.
    member authentication_mode : (AWS::EKS::AuthenticationMode | ::String), "authenticationMode", converter: AWS::EKS::Converters::AuthenticationMode

    define_shape_methods
  end

  class CreateAccessEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ARN of the IAM principal for the `AccessEntry`. You can specify
    # one ARN for each access entry. You can't specify the same ARN in more
    # than one access entry. This value can't be changed after access entry
    # creation.
    #
    # The valid principals differ depending on the type of the access entry
    # in the `type` field. For `STANDARD` access entries, you can use every
    # IAM principal type. For nodes (`EC2`, `EC2_LINUX`, `EC2_WINDOWS`,
    # `FARGATE_LINUX`, and `HYBRID_LINUX`), the only valid ARN is IAM roles.
    #
    # You can't use the STS session principal type with access entries
    # because this is a temporary principal for each session and not a
    # permanent identity that can be assigned permissions.
    #
    # [IAM best
    # practices](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html#bp-users-federation-idp)
    # recommend using IAM roles with temporary credentials, rather than IAM
    # users with long-term credentials.
    member principal_arn : ::String, "principalArn", required: true

    # The value for `name` that you've specified for `kind: Group` as a
    # `subject` in a Kubernetes `RoleBinding` or `ClusterRoleBinding`
    # object. Amazon EKS doesn't confirm that the value for `name` exists in
    # any bindings on your cluster. You can specify one or more names.
    #
    # Kubernetes authorizes the `principalArn` of the access entry to access
    # any cluster objects that you've specified in a Kubernetes `Role` or
    # `ClusterRole` object that is also specified in a binding's `roleRef`.
    # For more information about creating Kubernetes `RoleBinding`,
    # `ClusterRoleBinding`, `Role`, or `ClusterRole` objects, see [Using
    # RBAC Authorization in the Kubernetes
    # documentation](https://kubernetes.io/docs/reference/access-authn-authz/rbac/).
    #
    # If you want Amazon EKS to authorize the `principalArn` (instead of, or
    # in addition to Kubernetes authorizing the `principalArn`), you can
    # associate one or more access policies to the access entry using
    # `AssociateAccessPolicy`. If you associate any access policies, the
    # `principalARN` has all permissions assigned in the associated access
    # policies and all permissions in any Kubernetes `Role` or `ClusterRole`
    # objects that the group names are bound to.
    member kubernetes_groups : ::Array(::String), "kubernetesGroups"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # The username to authenticate to Kubernetes with. We recommend not
    # specifying a username and letting Amazon EKS specify it for you. For
    # more information about the value Amazon EKS specifies for you, or
    # constraints before specifying your own username, see [Creating access
    # entries](https://docs.aws.amazon.com/eks/latest/userguide/access-entries.html#creating-access-entries)
    # in the *Amazon EKS User Guide*.
    member username : ::String, "username"

    # The type of the new access entry. Valid values are `STANDARD`,
    # `FARGATE_LINUX`, `EC2_LINUX`, `EC2_WINDOWS`, `EC2`, `HYBRID_LINUX`,
    # and `HYPERPOD_LINUX`.
    #
    # If the `principalArn` is for an IAM role that's used for self-managed
    # Amazon EC2 nodes, specify `EC2_LINUX` or `EC2_WINDOWS`. Amazon EKS
    # grants the necessary permissions to the node for you. If the
    # `principalArn` is for any other purpose, specify `STANDARD`. If you
    # don't specify a value, Amazon EKS sets the value to `STANDARD`. If you
    # have the access mode of the cluster set to `API_AND_CONFIG_MAP`, it's
    # unnecessary to create access entries for IAM roles used with Fargate
    # profiles or managed Amazon EC2 nodes, because Amazon EKS creates
    # entries in the `aws-auth` `ConfigMap` for the roles. You can't change
    # this value once you've created the access entry.
    #
    # If you set the value to `EC2_LINUX` or `EC2_WINDOWS`, you can't
    # specify values for `kubernetesGroups`, or associate an `AccessPolicy`
    # to the access entry.
    member type_ : ::String, "type"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member access_entry : AWS::EKS::AccessEntry, "accessEntry"

    define_shape_methods
  end

  class CreateAddonRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the add-on. The name must match one of the names returned
    # by `DescribeAddonVersions`.
    member addon_name : ::String, "addonName", required: true

    # The version of the add-on. The version must match one of the versions
    # returned by
    # [`DescribeAddonVersions`](https://docs.aws.amazon.com/eks/latest/APIReference/API_DescribeAddonVersions.html).
    member addon_version : ::String, "addonVersion"

    # The Amazon Resource Name (ARN) of an existing IAM role to bind to the
    # add-on's service account. The role must be assigned the IAM
    # permissions required by the add-on. If you don't specify an existing
    # IAM role, then the add-on uses the permissions assigned to the node
    # IAM role. For more information, see [Amazon EKS node IAM
    # role](https://docs.aws.amazon.com/eks/latest/userguide/create-node-role.html)
    # in the *Amazon EKS User Guide*.
    #
    # **Note:**
    #
    # To specify an existing IAM role, you must have an IAM OpenID Connect
    # (OIDC) provider created for your cluster. For more information, see
    # [Enabling IAM roles for service accounts on your
    # cluster](https://docs.aws.amazon.com/eks/latest/userguide/enable-iam-roles-for-service-accounts.html)
    # in the *Amazon EKS User Guide*.
    member service_account_role_arn : ::String, "serviceAccountRoleArn"

    # How to resolve field value conflicts for an Amazon EKS add-on.
    # Conflicts are handled based on the value you choose:
    #
    # - **None** – If the self-managed version of the add-on is installed
    #   on your cluster, Amazon EKS doesn't change the value. Creation of
    #   the add-on might fail.
    # - **Overwrite** – If the self-managed version of the add-on is
    #   installed on your cluster and the Amazon EKS default value is
    #   different than the existing value, Amazon EKS changes the value to
    #   the Amazon EKS default value.
    # - **Preserve** – This is similar to the NONE option. If the
    #   self-managed version of the add-on is installed on your cluster
    #   Amazon EKS doesn't change the add-on resource properties. Creation
    #   of the add-on might fail if conflicts are detected. This option
    #   works differently during the update operation. For more information,
    #   see
    #   [`UpdateAddon`](https://docs.aws.amazon.com/eks/latest/APIReference/API_UpdateAddon.html).
    #
    # If you don't currently have the self-managed version of the add-on
    # installed on your cluster, the Amazon EKS add-on is installed. Amazon
    # EKS sets all values to default values, regardless of the option that
    # you specify.
    member resolve_conflicts : (AWS::EKS::ResolveConflicts | ::String), "resolveConflicts", converter: AWS::EKS::Converters::ResolveConflicts

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # The set of configuration values for the add-on that's created. The
    # values that you provide are validated against the schema returned by
    # `DescribeAddonConfiguration`.
    member configuration_values : ::String, "configurationValues"

    # An array of EKS Pod Identity associations to be created. Each
    # association maps a Kubernetes service account to an IAM role.
    #
    # For more information, see [Attach an IAM Role to an Amazon EKS add-on
    # using EKS Pod
    # Identity](https://docs.aws.amazon.com/eks/latest/userguide/add-ons-iam.html)
    # in the *Amazon EKS User Guide*.
    member pod_identity_associations : ::Array(AWS::EKS::AddonPodIdentityAssociations), "podIdentityAssociations"

    # The namespace configuration for the addon. If specified, this will
    # override the default namespace for the addon.
    member namespace_config : AWS::EKS::AddonNamespaceConfigRequest, "namespaceConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAddonResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member addon : AWS::EKS::Addon, "addon"

    define_shape_methods
  end

  class CreateCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the capability. The name must be unique within your
    # cluster and can contain alphanumeric characters, hyphens, and
    # underscores.
    member capability_name : ::String, "capabilityName", required: true

    # **Required.**
    # The name of the Amazon EKS cluster where you want to create the
    # capability.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. This token is valid for 24 hours after
    # creation. If you retry a request with the same client request token
    # and the same parameters after the original request has completed
    # successfully, the result of the original request is returned.
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # The type of capability to create. Valid values are:
    #
    # - `ACK` – Amazon Web Services Controllers for Kubernetes (ACK),
    #   which lets you manage resources directly from Kubernetes.
    # - `ARGOCD` – Argo CD for GitOps-based continuous delivery.
    # - `KRO` – Kube Resource Orchestrator (KRO) for composing and
    #   managing custom Kubernetes resources.
    member type_ : (AWS::EKS::CapabilityType | ::String), "type", converter: AWS::EKS::Converters::CapabilityType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that the capability
    # uses to interact with Amazon Web Services services. This role must
    # have a trust policy that allows the EKS service principal to assume
    # it, and it must have the necessary permissions for the capability type
    # you're creating.
    #
    # For ACK capabilities, the role needs permissions to manage the
    # resources you want to control through Kubernetes. For Argo CD
    # capabilities, the role needs permissions to access Git repositories
    # and Secrets Manager. For KRO capabilities, the role needs permissions
    # based on the resources you'll be orchestrating.
    member role_arn : ::String, "roleArn", required: true

    # The configuration settings for the capability. The structure of this
    # object varies depending on the capability type. For Argo CD
    # capabilities, you can configure IAM Identity CenterIAM; Identity
    # Center integration, RBAC role mappings, and network access settings.
    member configuration : AWS::EKS::CapabilityConfigurationRequest, "configuration"

    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # Specifies how Kubernetes resources managed by the capability should be
    # handled when the capability is deleted. Currently, the only supported
    # value is `RETAIN` which retains all Kubernetes resources managed by
    # the capability when the capability is deleted.
    #
    # Because resources are retained, all Kubernetes resources created by
    # the capability should be deleted from the cluster before deleting the
    # capability itself. After the capability is deleted, these resources
    # become difficult to manage because the controller is no longer
    # available.
    member delete_propagation_policy : (AWS::EKS::CapabilityDeletePropagationPolicy | ::String), "deletePropagationPolicy", converter: AWS::EKS::Converters::CapabilityDeletePropagationPolicy, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing information about the newly created capability,
    # including its name, ARN, status, and configuration.
    member capability : AWS::EKS::Capability, "capability"

    define_shape_methods
  end

  class CreateCertificateAuthorityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCertificateAuthorityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object representing the asynchronous update that adds the
    # certificate authority to the cluster's trust bundle.
    member update : AWS::EKS::Update, "update"

    # Summary information about the certificate authority that was created,
    # including its ID and initial signing and distribution status.
    member certificate_authority : AWS::EKS::CertificateAuthoritySummary, "certificateAuthority"

    define_shape_methods
  end

  class CreateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name to give to your cluster. The name can contain only
    # alphanumeric characters (case-sensitive), hyphens, and underscores. It
    # must start with an alphanumeric character and can't be longer than 100
    # characters. The name must be unique within the Amazon Web Services
    # Region and Amazon Web Services account that you're creating the
    # cluster in.
    member name : ::String, "name", required: true

    # The desired Kubernetes version for your cluster. If you don't specify
    # a value here, the default version available in Amazon EKS is used.
    #
    # **Note:**
    #
    # The default version might not be the latest version available.
    member version : ::String, "version"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that provides
    # permissions for the Kubernetes control plane to make calls to Amazon
    # Web Services API operations on your behalf. For more information, see
    # [Amazon EKS Service IAM
    # Role](https://docs.aws.amazon.com/eks/latest/userguide/service_IAM_role.html)
    # in the *Amazon EKS User Guide* .
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The VPC configuration that's used by the cluster control plane. Amazon
    # EKS VPC resources have specific requirements to work properly with
    # Kubernetes. For more information, see [Cluster VPC
    # Considerations](https://docs.aws.amazon.com/eks/latest/userguide/network_reqs.html)
    # and [Cluster Security Group
    # Considerations](https://docs.aws.amazon.com/eks/latest/userguide/sec-group-reqs.html)
    # in the *Amazon EKS User Guide*. You must specify at least two subnets.
    # You can specify up to five security groups. However, we recommend that
    # you use a dedicated security group for your cluster control plane.
    member resources_vpc_config : AWS::EKS::VpcConfigRequest, "resourcesVpcConfig", required: true

    # The Kubernetes network configuration for the cluster.
    member kubernetes_network_config : AWS::EKS::KubernetesNetworkConfigRequest, "kubernetesNetworkConfig"

    # Enable or disable exporting the Kubernetes control plane logs for your
    # cluster to CloudWatch Logs . By default, cluster control plane logs
    # aren't exported to CloudWatch Logs . For more information, see [Amazon
    # EKS Cluster control plane
    # logs](https://docs.aws.amazon.com/eks/latest/userguide/control-plane-logs.html)
    # in the *Amazon EKS User Guide* .
    #
    # **Note:**
    #
    # CloudWatch Logs ingestion, archive storage, and data scanning rates
    # apply to exported control plane logs. For more information, see
    # [CloudWatch Pricing](http://aws.amazon.com/cloudwatch/pricing/).
    member logging : AWS::EKS::Logging, "logging"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # The encryption configuration for the cluster.
    member encryption_config : ::Array(AWS::EKS::EncryptionConfig), "encryptionConfig"

    # An object representing the configuration of your local Amazon EKS
    # cluster on an Amazon Web Services Outpost. Before creating a local
    # cluster on an Outpost, review [Local clusters for Amazon EKS on Amazon
    # Web Services
    # Outposts](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-local-cluster-overview.html)
    # in the *Amazon EKS User Guide*. This object isn't available for
    # creating Amazon EKS clusters on the Amazon Web Services cloud.
    member outpost_config : AWS::EKS::OutpostConfigRequest, "outpostConfig"

    # The access configuration for the cluster.
    member access_config : AWS::EKS::CreateAccessConfigRequest, "accessConfig"

    # If you set this value to `False` when creating a cluster, the default
    # networking add-ons will not be installed.
    #
    # The default networking add-ons include `vpc-cni`, `coredns`, and
    # `kube-proxy`.
    #
    # Use this option when you plan to install third-party alternative
    # add-ons or self-manage the default networking add-ons.
    member bootstrap_self_managed_addons : ::Bool, "bootstrapSelfManagedAddons"

    # New clusters, by default, have extended support enabled. You can
    # disable extended support when creating a cluster by setting this value
    # to `STANDARD`.
    member upgrade_policy : AWS::EKS::UpgradePolicyRequest, "upgradePolicy"

    # Enable or disable ARC zonal shift for the cluster. If zonal shift is
    # enabled, Amazon Web Services configures zonal autoshift for the
    # cluster.
    #
    # Zonal shift is a feature of Amazon Application Recovery Controller
    # (ARC). ARC zonal shift is designed to be a temporary measure that
    # allows you to move traffic for a resource away from an impaired AZ
    # until the zonal shift expires or you cancel it. You can extend the
    # zonal shift if necessary.
    #
    # You can start a zonal shift for an Amazon EKS cluster, or you can
    # allow Amazon Web Services to do it for you by enabling *zonal
    # autoshift*. This shift updates the flow of east-to-west network
    # traffic in your cluster to only consider network endpoints for Pods
    # running on worker nodes in healthy AZs. Additionally, any ALB or NLB
    # handling ingress traffic for applications in your Amazon EKS cluster
    # will automatically route traffic to targets in the healthy AZs. For
    # more information about zonal shift in EKS, see [Learn about Amazon
    # Application Recovery Controller (ARC) Zonal Shift in Amazon
    # EKS](https://docs.aws.amazon.com/eks/latest/userguide/zone-shift.html)
    # in the *Amazon EKS User Guide* .
    member zonal_shift_config : AWS::EKS::ZonalShiftConfigRequest, "zonalShiftConfig"

    # The configuration in the cluster for EKS Hybrid Nodes. You can add,
    # change, or remove this configuration after the cluster is created.
    member remote_network_config : AWS::EKS::RemoteNetworkConfigRequest, "remoteNetworkConfig"

    # Enable or disable the compute capability of EKS Auto Mode when
    # creating your EKS Auto Mode cluster. If the compute capability is
    # enabled, EKS Auto Mode will create and delete EC2 Managed Instances in
    # your Amazon Web Services account
    member compute_config : AWS::EKS::ComputeConfigRequest, "computeConfig"

    # Enable or disable the block storage capability of EKS Auto Mode when
    # creating your EKS Auto Mode cluster. If the block storage capability
    # is enabled, EKS Auto Mode will create and delete EBS volumes in your
    # Amazon Web Services account.
    member storage_config : AWS::EKS::StorageConfigRequest, "storageConfig"

    # Indicates whether to enable deletion protection for the cluster. When
    # enabled, the cluster cannot be deleted unless deletion protection is
    # first disabled. This helps prevent accidental cluster deletion.
    # Default value is `false`.
    member deletion_protection : ::Bool, "deletionProtection"

    # The control plane scaling tier configuration. For more information,
    # see EKS Provisioned Control Plane in the Amazon EKS User Guide.
    member control_plane_scaling_config : AWS::EKS::ControlPlaneScalingConfig, "controlPlaneScalingConfig"

    # The Kubernetes API server configuration for the new cluster.
    member kube_api_server_config : AWS::EKS::KubeApiServerConfigRequest, "kubeApiServerConfig"

    # The Kubernetes scheduler configuration for the new cluster.
    member kube_scheduler_config : AWS::EKS::KubeSchedulerConfigRequest, "kubeSchedulerConfig"

    # The Kubernetes controller manager configuration for the new cluster.
    member kube_controller_manager_config : AWS::EKS::KubeControllerManagerConfigRequest, "kubeControllerManagerConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your new cluster.
    member cluster : AWS::EKS::Cluster, "cluster"

    define_shape_methods
  end

  class CreateEksAnywhereSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name for your subscription. It must be unique in your
    # Amazon Web Services account in the Amazon Web Services Region you're
    # creating the subscription in. The name can contain only alphanumeric
    # characters (case-sensitive), hyphens, and underscores. It must start
    # with an alphabetic character and can't be longer than 100 characters.
    member name : ::String, "name", required: true

    # **Required.**
    # An object representing the term duration and term unit type of your
    # subscription. This determines the term length of your subscription.
    # Valid values are MONTHS for term unit and 12 or 36 for term duration,
    # indicating a 12 month or 36 month subscription. This value cannot be
    # changed after creating the subscription.
    member term : AWS::EKS::EksAnywhereSubscriptionTerm, "term", required: true

    # The number of licenses to purchase with the subscription. Valid values
    # are between 1 and 100. This value can't be changed after creating the
    # subscription.
    member license_quantity : ::Int32, "licenseQuantity"

    # The license type for all licenses in the subscription. Valid value is
    # CLUSTER. With the CLUSTER license type, each license covers support
    # for a single EKS Anywhere cluster.
    member license_type : (AWS::EKS::EksAnywhereSubscriptionLicenseType | ::String), "licenseType", converter: AWS::EKS::Converters::EksAnywhereSubscriptionLicenseType

    # A boolean indicating whether the subscription auto renews at the end
    # of the term.
    member auto_renew : ::Bool, "autoRenew"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # The metadata for a subscription to assist with categorization and
    # organization. Each tag consists of a key and an optional value.
    # Subscription tags don't propagate to any other resources associated
    # with the subscription.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEksAnywhereSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the subscription.
    member subscription : AWS::EKS::EksAnywhereSubscription, "subscription"

    define_shape_methods
  end

  class CreateFargateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Fargate profile.
    member fargate_profile_name : ::String, "fargateProfileName", required: true

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the `Pod` execution role to use for
    # a `Pod` that matches the selectors in the Fargate profile. The `Pod`
    # execution role allows Fargate infrastructure to register with your
    # cluster as a node, and it provides read access to Amazon ECR image
    # repositories. For more information, see [`Pod` execution
    # role](https://docs.aws.amazon.com/eks/latest/userguide/pod-execution-role.html)
    # in the *Amazon EKS User Guide*.
    member pod_execution_role_arn : ::String, "podExecutionRoleArn", required: true

    # The IDs of subnets to launch a `Pod` into. A `Pod` running on Fargate
    # isn't assigned a public IP address, so only private subnets (with no
    # direct route to an Internet Gateway) are accepted for this parameter.
    member subnets : ::Array(::String), "subnets"

    # The selectors to match for a `Pod` to use this Fargate profile. Each
    # selector must have an associated Kubernetes `namespace`. Optionally,
    # you can also specify `labels` for a `namespace`. You may specify up to
    # five selectors in a Fargate profile.
    member selectors : ::Array(AWS::EKS::FargateProfileSelector), "selectors"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFargateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your new Fargate profile.
    member fargate_profile : AWS::EKS::FargateProfile, "fargateProfile"

    define_shape_methods
  end

  class CreateNodegroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The unique name to give your node group.
    member nodegroup_name : ::String, "nodegroupName", required: true

    # The scaling configuration details for the Auto Scaling group that is
    # created for your node group.
    member scaling_config : AWS::EKS::NodegroupScalingConfig, "scalingConfig"

    # The root device disk size (in GiB) for your node group instances. The
    # default disk size is 20 GiB for Linux and Bottlerocket. The default
    # disk size is 50 GiB for Windows. If you specify `launchTemplate`, then
    # don't specify `diskSize`, or the node group deployment will fail. For
    # more information about using launch templates with Amazon EKS, see
    # [Customizing managed nodes with launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
    # in the *Amazon EKS User Guide*.
    member disk_size : ::Int32, "diskSize"

    # **Required.**
    # The subnets to use for the Auto Scaling group that is created for your
    # node group. If you specify `launchTemplate`, then don't specify
    # `SubnetId` in your launch template, or the node group deployment will
    # fail. For more information about using launch templates with Amazon
    # EKS, see [Customizing managed nodes with launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
    # in the *Amazon EKS User Guide*.
    member subnets : ::Array(::String), "subnets", required: true

    # Specify the instance types for a node group. If you specify a GPU
    # instance type, make sure to also specify an applicable GPU AMI type
    # with the `amiType` parameter. If you specify `launchTemplate`, then
    # you can specify zero or one instance type in your launch template *or*
    # you can specify 0-20 instance types for `instanceTypes`. If however,
    # you specify an instance type in your launch template *and* specify any
    # `instanceTypes`, the node group deployment will fail. If you don't
    # specify an instance type in a launch template or for `instanceTypes`,
    # then `t3.medium` is used, by default. If you specify `Spot` for
    # `capacityType`, then we recommend specifying multiple values for
    # `instanceTypes`. For more information, see [Managed node group
    # capacity
    # types](https://docs.aws.amazon.com/eks/latest/userguide/managed-node-groups.html#managed-node-group-capacity-types)
    # and [Customizing managed nodes with launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
    # in the *Amazon EKS User Guide*.
    member instance_types : ::Array(::String), "instanceTypes"

    # The AMI type for your node group. If you specify `launchTemplate`, and
    # your launch template uses a custom AMI, then don't specify `amiType`,
    # or the node group deployment will fail. If your launch template uses a
    # Windows custom AMI, then add `eks:kube-proxy-windows` to your Windows
    # nodes `rolearn` in the `aws-auth` `ConfigMap`. For more information
    # about using launch templates with Amazon EKS, see [Customizing managed
    # nodes with launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
    # in the *Amazon EKS User Guide*.
    member ami_type : (AWS::EKS::AMITypes | ::String), "amiType", converter: AWS::EKS::Converters::AMITypes

    # The remote access configuration to use with your node group. For
    # Linux, the protocol is SSH. For Windows, the protocol is RDP. If you
    # specify `launchTemplate`, then don't specify `remoteAccess`, or the
    # node group deployment will fail. For more information about using
    # launch templates with Amazon EKS, see [Customizing managed nodes with
    # launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
    # in the *Amazon EKS User Guide*.
    member remote_access : AWS::EKS::RemoteAccessConfig, "remoteAccess"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to associate with your
    # node group. The Amazon EKS worker node `kubelet` daemon makes calls to
    # Amazon Web Services APIs on your behalf. Nodes receive permissions for
    # these API calls through an IAM instance profile and associated
    # policies. Before you can launch nodes and register them into a
    # cluster, you must create an IAM role for those nodes to use when they
    # are launched. For more information, see [Amazon EKS node IAM
    # role](https://docs.aws.amazon.com/eks/latest/userguide/create-node-role.html)
    # in the *Amazon EKS User Guide* . If you specify `launchTemplate`, then
    # don't specify `IamInstanceProfile` in your launch template, or the
    # node group deployment will fail. For more information about using
    # launch templates with Amazon EKS, see [Customizing managed nodes with
    # launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
    # in the *Amazon EKS User Guide*.
    member node_role : ::String, "nodeRole", required: true

    # The Kubernetes `labels` to apply to the nodes in the node group when
    # they are created.
    member labels : ::Hash(::String, ::String), "labels"

    # The Kubernetes taints to be applied to the nodes in the node group.
    # For more information, see [Node taints on managed node
    # groups](https://docs.aws.amazon.com/eks/latest/userguide/node-taints-managed-node-groups.html).
    member taints : ::Array(AWS::EKS::Taint), "taints"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # An object representing a node group's launch template specification.
    # When using this object, don't directly specify `instanceTypes`,
    # `diskSize`, or `remoteAccess`. You cannot later specify a different
    # launch template ID or name than what was used to create the node
    # group.
    #
    # Make sure that the launch template meets the requirements in
    # `launchTemplateSpecification`. Also refer to [Customizing managed
    # nodes with launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
    # in the *Amazon EKS User Guide*.
    member launch_template : AWS::EKS::LaunchTemplateSpecification, "launchTemplate"

    # The node group update configuration.
    member update_config : AWS::EKS::NodegroupUpdateConfig, "updateConfig"

    # The node auto repair configuration for the node group.
    member node_repair_config : AWS::EKS::NodeRepairConfig, "nodeRepairConfig"

    # The capacity type for your node group.
    member capacity_type : (AWS::EKS::CapacityTypes | ::String), "capacityType", converter: AWS::EKS::Converters::CapacityTypes

    # The Kubernetes version to use for your managed nodes. By default, the
    # Kubernetes version of the cluster is used, and this is the only
    # accepted specified value. If you specify `launchTemplate`, and your
    # launch template uses a custom AMI, then don't specify `version`, or
    # the node group deployment will fail. For more information about using
    # launch templates with Amazon EKS, see [Customizing managed nodes with
    # launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
    # in the *Amazon EKS User Guide*.
    member version : ::String, "version"

    # The AMI version of the Amazon EKS optimized AMI to use with your node
    # group. By default, the latest available AMI version for the node
    # group's current Kubernetes version is used. For information about
    # Linux versions, see [Amazon EKS optimized Amazon Linux AMI
    # versions](https://docs.aws.amazon.com/eks/latest/userguide/eks-linux-ami-versions.html)
    # in the *Amazon EKS User Guide*. Amazon EKS managed node groups support
    # the November 2022 and later releases of the Windows AMIs. For
    # information about Windows versions, see [Amazon EKS optimized Windows
    # AMI
    # versions](https://docs.aws.amazon.com/eks/latest/userguide/eks-ami-versions-windows.html)
    # in the *Amazon EKS User Guide*.
    #
    # If you specify `launchTemplate`, and your launch template uses a
    # custom AMI, then don't specify `releaseVersion`, or the node group
    # deployment will fail. For more information about using launch
    # templates with Amazon EKS, see [Customizing managed nodes with launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
    # in the *Amazon EKS User Guide*.
    member release_version : ::String, "releaseVersion"

    # The warm pool configuration for the node group. Warm pools maintain
    # pre-initialized EC2 instances that can quickly join your cluster
    # during scale-out events, improving application scaling performance and
    # reducing costs.
    member warm_pool_config : AWS::EKS::WarmPoolConfig, "warmPoolConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateNodegroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your new node group.
    member nodegroup : AWS::EKS::Nodegroup, "nodegroup"

    define_shape_methods
  end

  class CreatePodIdentityAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cluster to create the EKS Pod Identity association in.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the Kubernetes namespace inside the cluster to create the
    # EKS Pod Identity association in. The service account and the Pods that
    # use the service account must be in this namespace.
    member namespace : ::String, "namespace", required: true

    # **Required.**
    # The name of the Kubernetes service account inside the cluster to
    # associate the IAM credentials with.
    member service_account : ::String, "serviceAccount", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to associate with the
    # service account. The EKS Pod Identity agent manages credentials to
    # assume this role for applications in the containers in the Pods that
    # use this service account.
    member role_arn : ::String, "roleArn", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource – 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length – 128 Unicode characters in UTF-8
    # - Maximum value length – 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    # Disable the automatic sessions tags that are appended by EKS Pod
    # Identity.
    #
    # EKS Pod Identity adds a pre-defined set of session tags when it
    # assumes the role. You can use these tags to author a single role that
    # can work across resources by allowing access to Amazon Web Services
    # resources based on matching tags. By default, EKS Pod Identity
    # attaches six tags, including tags for cluster name, namespace, and
    # service account name. For the list of tags added by EKS Pod Identity,
    # see [List of session tags added by EKS Pod
    # Identity](https://docs.aws.amazon.com/eks/latest/userguide/pod-id-abac.html#pod-id-abac-tags)
    # in the *Amazon EKS User Guide*.
    #
    # Amazon Web Services compresses inline session policies, managed policy
    # ARNs, and session tags into a packed binary format that has a separate
    # limit. If you receive a `PackedPolicyTooLarge` error indicating the
    # packed binary format has exceeded the size limit, you can attempt to
    # reduce the size by disabling the session tags added by EKS Pod
    # Identity.
    member disable_session_tags : ::Bool, "disableSessionTags"

    # The Amazon Resource Name (ARN) of the target IAM role to associate
    # with the service account. This role is assumed by using the EKS Pod
    # Identity association role, then the credentials for this role are
    # injected into the Pod.
    #
    # When you run applications on Amazon EKS, your application might need
    # to access Amazon Web Services resources from a different role that
    # exists in the same or different Amazon Web Services account. For
    # example, your application running in “Account A” might need to
    # access resources, such as Amazon S3 buckets in “Account B” or
    # within “Account A” itself. You can create a association to access
    # Amazon Web Services resources in “Account B” by creating two IAM
    # roles: a role in “Account A” and a role in “Account B” (which
    # can be the same or different account), each with the necessary trust
    # and permission policies. After you provide these roles in the *IAM
    # role* and *Target IAM role* fields, EKS will perform role chaining to
    # ensure your application gets the required permissions. This means Role
    # A will assume Role B, allowing your Pods to securely access resources
    # like S3 buckets in the target account.
    member target_role_arn : ::String, "targetRoleArn"

    # An optional IAM policy in JSON format (as an escaped string) that
    # applies additional restrictions to this pod identity association
    # beyond the IAM policies attached to the IAM role. This policy is
    # applied as the intersection of the role's policies and this policy,
    # allowing you to reduce the permissions that applications in the pods
    # can use. Use this policy to enforce least privilege access while still
    # leveraging a shared IAM role across multiple applications.
    #
    # **Important considerations**
    #
    # - **Session tags:** When using this policy, `disableSessionTags` must
    #   be set to `true`.
    # - **Target role permissions:** If you specify both a `TargetRoleArn`
    #   and a policy, the policy restrictions apply only to the target
    #   role's permissions, not to the initial role used for assuming the
    #   target role.
    member policy : ::String, "policy"

    # The workload identity configuration for the association. Workload
    # identity gives each workload a SPIFFE ID in addition to the
    # permissions that the IAM role grants. By default, the SPIFFE ID is
    # carried in the workload's Amazon Web Services credentials, with no
    # additional configuration. It can also be delivered as an X.509
    # certificate or a JWT. Workload identity applies only to Pods that are
    # created after it's enabled.
    #
    # To enable workload identity, set `enabled` to `true` and provide
    # `templateArn` and `providerArn`. You can't enable workload identity on
    # an association that also sets `targetRoleArn`.
    #
    # You create the workload identity template, its policy, and the IAM
    # Workload Identity Provider before you create the association. EKS Pod
    # Identity doesn't create them for you. The trust policy of the IAM role
    # in `roleArn` must also allow the `sts:SetContext` action in addition
    # to `sts:AssumeRole`. EKS Pod Identity can't add this permission. If
    # it's missing, credential requests from workloads that use this
    # association fail.
    member workload_identity_config : AWS::EKS::WorkloadIdentityConfigRequest, "workloadIdentityConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePodIdentityAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your new association.
    #
    # The description includes an ID for the association. Use the ID of the
    # association in further actions to manage the association.
    member association : AWS::EKS::PodIdentityAssociation, "association"

    define_shape_methods
  end

  class DeleteAccessEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ARN of the IAM principal for the `AccessEntry`.
    member principal_arn : ::String, "principalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "principalArn"}

    define_shape_methods
  end

  class DeleteAccessEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAddonRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the add-on. The name must match one of the names returned
    # by
    # [`ListAddons`](https://docs.aws.amazon.com/eks/latest/APIReference/API_ListAddons.html).
    member addon_name : ::String, "addonName", ignore_serialize: true, required: true, http: {location: :label, wire: "addonName"}

    # Specifying this option preserves the add-on software on your cluster
    # but Amazon EKS stops managing any settings for the add-on. If an IAM
    # account is associated with the add-on, it isn't removed.
    member preserve : ::Bool, "preserve", ignore_serialize: true, http: {location: :query, wire: "preserve"}

    define_shape_methods
  end

  class DeleteAddonResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member addon : AWS::EKS::Addon, "addon"

    define_shape_methods
  end

  class DeleteCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon EKS cluster that contains the capability you
    # want to delete.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the capability to delete.
    member capability_name : ::String, "capabilityName", ignore_serialize: true, required: true, http: {location: :label, wire: "capabilityName"}

    define_shape_methods
  end

  class DeleteCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing information about the deleted capability,
    # including its final status and configuration.
    member capability : AWS::EKS::Capability, "capability"

    define_shape_methods
  end

  class DeleteCertificateAuthorityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ID of the certificate authority to delete. You can't delete the
    # certificate authority that's currently signing certificates for the
    # cluster.
    member certificate_authority_id : ::String, "certificateAuthorityId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateAuthorityId"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken", ignore_serialize: true, http: {location: :query, wire: "clientRequestToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteCertificateAuthorityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object representing the asynchronous update that removes the
    # certificate authority from the cluster's trust bundle.
    member update : AWS::EKS::Update, "update"

    # Summary information about the certificate authority that is being
    # deleted.
    member certificate_authority : AWS::EKS::CertificateAuthoritySummary, "certificateAuthority"

    define_shape_methods
  end

  class DeleteClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cluster to delete.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DeleteClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the cluster to delete.
    member cluster : AWS::EKS::Cluster, "cluster"

    define_shape_methods
  end

  class DeleteEksAnywhereSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the subscription.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteEksAnywhereSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the subscription to be deleted.
    member subscription : AWS::EKS::EksAnywhereSubscription, "subscription"

    define_shape_methods
  end

  class DeleteFargateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the Fargate profile to delete.
    member fargate_profile_name : ::String, "fargateProfileName", ignore_serialize: true, required: true, http: {location: :label, wire: "fargateProfileName"}

    define_shape_methods
  end

  class DeleteFargateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deleted Fargate profile.
    member fargate_profile : AWS::EKS::FargateProfile, "fargateProfile"

    define_shape_methods
  end

  class DeleteNodegroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the node group to delete.
    member nodegroup_name : ::String, "nodegroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "nodegroupName"}

    define_shape_methods
  end

  class DeleteNodegroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your deleted node group.
    member nodegroup : AWS::EKS::Nodegroup, "nodegroup"

    define_shape_methods
  end

  class DeletePodIdentityAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The cluster name that
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ID of the association to be deleted.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    define_shape_methods
  end

  class DeletePodIdentityAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the EKS Pod Identity association that was
    # deleted.
    member association : AWS::EKS::PodIdentityAssociation, "association"

    define_shape_methods
  end

  # The summary information about deprecated resource usage for an insight
  # check in the `UPGRADE_READINESS` category.
  class DeprecationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deprecated version of the resource.
    member usage : ::String, "usage"

    # The newer version of the resource to migrate to if applicable.
    member replaced_with : ::String, "replacedWith"

    # The version of the software where the deprecated resource version will
    # stop being served.
    member stop_serving_version : ::String, "stopServingVersion"

    # The version of the software where the newer resource version became
    # available to migrate to if applicable.
    member start_serving_replacement_version : ::String, "startServingReplacementVersion"

    # Details about Kubernetes clients using the deprecated resources.
    member client_stats : ::Array(AWS::EKS::ClientStat), "clientStats"

    define_shape_methods
  end

  class DeregisterClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the connected cluster to deregister.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DeregisterClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cluster : AWS::EKS::Cluster, "cluster"

    define_shape_methods
  end

  class DescribeAccessEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ARN of the IAM principal for the `AccessEntry`.
    member principal_arn : ::String, "principalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "principalArn"}

    define_shape_methods
  end

  class DescribeAccessEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the access entry.
    member access_entry : AWS::EKS::AccessEntry, "accessEntry"

    define_shape_methods
  end

  class DescribeAddonConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the add-on. The name must match one of the names returned
    # by `DescribeAddonVersions`.
    member addon_name : ::String, "addonName", ignore_serialize: true, required: true, http: {location: :query, wire: "addonName"}

    # **Required.**
    # The version of the add-on. The version must match one of the versions
    # returned by
    # [`DescribeAddonVersions`](https://docs.aws.amazon.com/eks/latest/APIReference/API_DescribeAddonVersions.html).
    member addon_version : ::String, "addonVersion", ignore_serialize: true, required: true, http: {location: :query, wire: "addonVersion"}

    define_shape_methods
  end

  class DescribeAddonConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the add-on.
    member addon_name : ::String, "addonName"

    # The version of the add-on. The version must match one of the versions
    # returned by
    # [`DescribeAddonVersions`](https://docs.aws.amazon.com/eks/latest/APIReference/API_DescribeAddonVersions.html).
    member addon_version : ::String, "addonVersion"

    # A JSON schema that's used to validate the configuration values you
    # provide when an add-on is created or updated.
    member configuration_schema : ::String, "configurationSchema"

    # The Kubernetes service account name used by the add-on, and any
    # suggested IAM policies. Use this information to create an IAM Role for
    # the add-on.
    member pod_identity_configuration : ::Array(AWS::EKS::AddonPodIdentityConfiguration), "podIdentityConfiguration"

    define_shape_methods
  end

  class DescribeAddonRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the add-on. The name must match one of the names returned
    # by
    # [`ListAddons`](https://docs.aws.amazon.com/eks/latest/APIReference/API_ListAddons.html).
    member addon_name : ::String, "addonName", ignore_serialize: true, required: true, http: {location: :label, wire: "addonName"}

    define_shape_methods
  end

  class DescribeAddonResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member addon : AWS::EKS::Addon, "addon"

    define_shape_methods
  end

  class DescribeAddonVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Kubernetes versions that you can use the add-on with.
    member kubernetes_version : ::String, "kubernetesVersion", ignore_serialize: true, http: {location: :query, wire: "kubernetesVersion"}

    # The maximum number of results, returned in paginated output. You
    # receive `maxResults` in a single page, along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another request with the returned `nextToken`
    # value. This value can be between 1 and 100. If you don't use this
    # parameter, 100 results and a `nextToken` value, if applicable, are
    # returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The name of the add-on. The name must match one of the names returned
    # by
    # [`ListAddons`](https://docs.aws.amazon.com/eks/latest/APIReference/API_ListAddons.html).
    member addon_name : ::String, "addonName", ignore_serialize: true, http: {location: :query, wire: "addonName"}

    # The type of the add-on. For valid `types`, don't specify a value for
    # this property.
    member types : ::Array(::String), "types", ignore_serialize: true, http: {location: :query, wire: "types", list: true}

    # The publisher of the add-on. For valid `publishers`, don't specify a
    # value for this property.
    member publishers : ::Array(::String), "publishers", ignore_serialize: true, http: {location: :query, wire: "publishers", list: true}

    # The owner of the add-on. For valid `owners`, don't specify a value for
    # this property.
    member owners : ::Array(::String), "owners", ignore_serialize: true, http: {location: :query, wire: "owners", list: true}

    define_shape_methods
  end

  class DescribeAddonVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of available versions with Kubernetes version compatibility
    # and other properties.
    member addons : ::Array(AWS::EKS::AddonInfo), "addons"

    # The `nextToken` value to include in a future `DescribeAddonVersions`
    # request. When the results of a `DescribeAddonVersions` request exceed
    # `maxResults`, you can use this value to retrieve the next page of
    # results. This value is `null` when there are no more results to
    # return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon EKS cluster that contains the capability you
    # want to describe.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the capability to describe.
    member capability_name : ::String, "capabilityName", ignore_serialize: true, required: true, http: {location: :label, wire: "capabilityName"}

    define_shape_methods
  end

  class DescribeCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing detailed information about the capability,
    # including its name, ARN, type, status, version, configuration, health
    # status, and timestamps for when it was created and last modified.
    member capability : AWS::EKS::Capability, "capability"

    define_shape_methods
  end

  class DescribeCertificateAuthorityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ID of the certificate authority to describe.
    member certificate_authority_id : ::String, "certificateAuthorityId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateAuthorityId"}

    define_shape_methods
  end

  class DescribeCertificateAuthorityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing detailed information about the certificate
    # authority.
    member certificate_authority : AWS::EKS::CertificateAuthority, "certificateAuthority"

    define_shape_methods
  end

  class DescribeClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DescribeClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your specified cluster.
    member cluster : AWS::EKS::Cluster, "cluster"

    define_shape_methods
  end

  class DescribeClusterVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of cluster to filter versions by.
    member cluster_type : ::String, "clusterType", ignore_serialize: true, http: {location: :query, wire: "clusterType"}

    # Maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filter to show only default versions.
    member default_only : ::Bool, "defaultOnly", ignore_serialize: true, http: {location: :query, wire: "defaultOnly"}

    # Include all available versions in the response.
    member include_all : ::Bool, "includeAll", ignore_serialize: true, http: {location: :query, wire: "includeAll"}

    # List of specific cluster versions to describe.
    member cluster_versions : ::Array(::String), "clusterVersions", ignore_serialize: true, http: {location: :query, wire: "clusterVersions", list: true}

    # **Deprecated since 2025-02-15.** status has been replaced by
    # versionStatus
    #
    # **Important:**
    #
    # This field is deprecated. Use `versionStatus` instead, as that field
    # matches for input and output of this action.
    #
    # Filter versions by their current status.
    member status : (AWS::EKS::ClusterVersionStatus | ::String), "status", converter: AWS::EKS::Converters::ClusterVersionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # Filter versions by their current status.
    member version_status : (AWS::EKS::VersionStatus | ::String), "versionStatus", converter: AWS::EKS::Converters::VersionStatus, ignore_serialize: true, http: {location: :query, wire: "versionStatus"}

    define_shape_methods
  end

  class DescribeClusterVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pagination token for the next set of results.
    member next_token : ::String, "nextToken"

    # List of cluster version information objects.
    member cluster_versions : ::Array(AWS::EKS::ClusterVersionInformation), "clusterVersions"

    define_shape_methods
  end

  class DescribeEksAnywhereSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the subscription.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DescribeEksAnywhereSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the subscription.
    member subscription : AWS::EKS::EksAnywhereSubscription, "subscription"

    define_shape_methods
  end

  class DescribeFargateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the Fargate profile to describe.
    member fargate_profile_name : ::String, "fargateProfileName", ignore_serialize: true, required: true, http: {location: :label, wire: "fargateProfileName"}

    define_shape_methods
  end

  class DescribeFargateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your Fargate profile.
    member fargate_profile : AWS::EKS::FargateProfile, "fargateProfile"

    define_shape_methods
  end

  class DescribeIdentityProviderConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # An object representing an identity provider configuration.
    member identity_provider_config : AWS::EKS::IdentityProviderConfig, "identityProviderConfig", required: true

    define_shape_methods
  end

  class DescribeIdentityProviderConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The object that represents an OpenID Connect (OIDC) identity provider
    # configuration.
    member identity_provider_config : AWS::EKS::IdentityProviderConfigResponse, "identityProviderConfig"

    define_shape_methods
  end

  class DescribeInsightRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cluster to describe the insight for.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The identity of the insight to describe.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DescribeInsightResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the insight.
    member insight : AWS::EKS::Insight, "insight"

    define_shape_methods
  end

  class DescribeInsightsRefreshRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cluster associated with the insights refresh
    # operation.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    define_shape_methods
  end

  class DescribeInsightsRefreshResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message associated with the insights refresh operation.
    member message : ::String, "message"

    # The current status of the insights refresh operation.
    member status : (AWS::EKS::InsightsRefreshStatus | ::String), "status", converter: AWS::EKS::Converters::InsightsRefreshStatus

    # The date and time when the insights refresh operation started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the insights refresh operation ended.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeNodegroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the node group to describe.
    member nodegroup_name : ::String, "nodegroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "nodegroupName"}

    define_shape_methods
  end

  class DescribeNodegroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of your node group.
    member nodegroup : AWS::EKS::Nodegroup, "nodegroup"

    define_shape_methods
  end

  class DescribePodIdentityAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cluster that the association is in.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ID of the association that you want the description of.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    define_shape_methods
  end

  class DescribePodIdentityAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the EKS Pod Identity association.
    member association : AWS::EKS::PodIdentityAssociation, "association"

    define_shape_methods
  end

  # Describes an update request.
  class DescribeUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon EKS cluster associated with the update.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The ID of the update to describe.
    member update_id : ::String, "updateId", ignore_serialize: true, required: true, http: {location: :label, wire: "updateId"}

    # The name of the Amazon EKS node group associated with the update. This
    # parameter is required if the update is a node group update.
    member nodegroup_name : ::String, "nodegroupName", ignore_serialize: true, http: {location: :query, wire: "nodegroupName"}

    # The name of the add-on. The name must match one of the names returned
    # by
    # [`ListAddons`](https://docs.aws.amazon.com/eks/latest/APIReference/API_ListAddons.html).
    # This parameter is required if the update is an add-on update.
    member addon_name : ::String, "addonName", ignore_serialize: true, http: {location: :query, wire: "addonName"}

    # The name of the capability for which you want to describe updates.
    member capability_name : ::String, "capabilityName", ignore_serialize: true, http: {location: :query, wire: "capabilityName"}

    define_shape_methods
  end

  class DescribeUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the specified update.
    member update : AWS::EKS::Update, "update"

    define_shape_methods
  end

  class DisassociateAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ARN of the IAM principal for the `AccessEntry`.
    member principal_arn : ::String, "principalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "principalArn"}

    # **Required.**
    # The ARN of the policy to disassociate from the access entry. For a
    # list of associated policies ARNs, use `ListAssociatedAccessPolicies`.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    define_shape_methods
  end

  class DisassociateAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateIdentityProviderConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # An object representing an identity provider configuration.
    member identity_provider_config : AWS::EKS::IdentityProviderConfig, "identityProviderConfig", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisassociateIdentityProviderConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member update : AWS::EKS::Update, "update"

    define_shape_methods
  end

  # Constraints for a duration parameter.
  class DurationConstraints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum allowed duration value.
    member min : ::String, "min"

    # The maximum allowed duration value.
    member max : ::String, "max"

    define_shape_methods
  end

  # A duration parameter configuration with default value and constraints.
  class DurationParameterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default value for the duration parameter.
    member default_value : ::String, "defaultValue"

    # The constraints for the duration parameter.
    member constraints : AWS::EKS::DurationConstraints, "constraints"

    define_shape_methods
  end

  # An EKS Anywhere subscription authorizing the customer to support for
  # licensed clusters and access to EKS Anywhere Curated Packages.
  class EksAnywhereSubscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID identifying a subscription.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) for the subscription.
    member arn : ::String, "arn"

    # The Unix timestamp in seconds for when the subscription was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp in seconds for when the subscription is effective.
    member effective_date : ::Time, "effectiveDate", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp in seconds for when the subscription will expire or
    # auto renew, depending on the auto renew configuration of the
    # subscription object.
    member expiration_date : ::Time, "expirationDate", converter: AWS::JSON::EpochSecondsConverter

    # The number of licenses included in a subscription. Valid values are
    # between 1 and 100.
    member license_quantity : ::Int32, "licenseQuantity", default: 0

    # The type of licenses included in the subscription. Valid value is
    # CLUSTER. With the CLUSTER license type, each license covers support
    # for a single EKS Anywhere cluster.
    member license_type : (AWS::EKS::EksAnywhereSubscriptionLicenseType | ::String), "licenseType", converter: AWS::EKS::Converters::EksAnywhereSubscriptionLicenseType

    # An EksAnywhereSubscriptionTerm object.
    member term : AWS::EKS::EksAnywhereSubscriptionTerm, "term"

    # The status of a subscription.
    member status : ::String, "status"

    # A boolean indicating whether or not a subscription will auto renew
    # when it expires.
    member auto_renew : ::Bool, "autoRenew", default: false

    # Amazon Web Services License Manager ARN associated with the
    # subscription.
    member license_arns : ::Array(::String), "licenseArns"

    # Includes all of the claims in the license token necessary to validate
    # the license for extended support.
    member licenses : ::Array(AWS::EKS::License), "licenses"

    # The metadata for a subscription to assist with categorization and
    # organization. Each tag consists of a key and an optional value.
    # Subscription tags do not propagate to any other resources associated
    # with the subscription.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::EksAnywhereSubscriptionLicenseType, EksAnywhereSubscriptionLicenseType,
    {Cluster, "Cluster", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EKS::EksAnywhereSubscriptionStatus, EksAnywhereSubscriptionStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Expiring, "EXPIRING", ""},
    {Expired, "EXPIRED", ""},
    {Deleting, "DELETING", ""},
  )

  # An object representing the term duration and term unit type of your
  # subscription. This determines the term length of your subscription.
  # Valid values are MONTHS for term unit and 12 or 36 for term duration,
  # indicating a 12 month or 36 month subscription.
  class EksAnywhereSubscriptionTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The duration of the subscription term. Valid values are 12 and 36,
    # indicating a 12 month or 36 month subscription.
    member duration : ::Int32, "duration", default: 0

    # The term unit of the subscription. Valid value is `MONTHS`.
    member unit : (AWS::EKS::EksAnywhereSubscriptionTermUnit | ::String), "unit", converter: AWS::EKS::Converters::EksAnywhereSubscriptionTermUnit

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::EksAnywhereSubscriptionTermUnit, EksAnywhereSubscriptionTermUnit,
    {Months, "MONTHS", ""},
  )

  # Indicates the current configuration of the load balancing capability on
  # your EKS Auto Mode cluster. For example, if the capability is enabled or
  # disabled. For more information, see EKS Auto Mode load balancing
  # capability in the *Amazon EKS User Guide*.
  class ElasticLoadBalancing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates if the load balancing capability is enabled on your EKS Auto
    # Mode cluster. If the load balancing capability is enabled, EKS Auto
    # Mode will create and delete load balancers in your Amazon Web Services
    # account.
    member enabled : ::Bool, "enabled"

    # Indicates the current configuration of the Kubernetes Gateway API for
    # the load balancing capability on your EKS Auto Mode cluster. For more
    # information, see EKS Auto Mode load balancing capability in the
    # *Amazon EKS User Guide*.
    member gateway_api : AWS::EKS::GatewayApiConfiguration, "gatewayApi"

    define_shape_methods
  end

  # The encryption configuration for the cluster.
  class EncryptionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Deprecated since 2025-03-05.** Deprecated. Amazon EKS encrypts all
    # Kubernetes API data by default, so this value no longer determines
    # which resources are encrypted.
    #
    # **Important:**
    #
    # Amazon EKS encrypts all Kubernetes API data with envelope encryption
    # by default for clusters running Kubernetes version 1.28 or higher, so
    # this field no longer affects which resources are encrypted.
    #
    # Specifies the resources to be encrypted. The only supported value is
    # `secrets`.
    member resources : ::Array(::String), "resources"

    # Key Management Service (KMS) key. Either the ARN or the alias can be
    # used.
    member provider : AWS::EKS::Provider, "provider"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::ErrorCode, ErrorCode,
    {SubnetNotFound, "SubnetNotFound", ""},
    {SecurityGroupNotFound, "SecurityGroupNotFound", ""},
    {EniLimitReached, "EniLimitReached", ""},
    {IpNotAvailable, "IpNotAvailable", ""},
    {AccessDenied, "AccessDenied", ""},
    {OperationNotPermitted, "OperationNotPermitted", ""},
    {VpcIdNotFound, "VpcIdNotFound", ""},
    {Unknown, "Unknown", ""},
    {NodeCreationFailure, "NodeCreationFailure", ""},
    {PodEvictionFailure, "PodEvictionFailure", ""},
    {InsufficientFreeAddresses, "InsufficientFreeAddresses", ""},
    {ClusterUnreachable, "ClusterUnreachable", ""},
    {InsufficientNumberOfReplicas, "InsufficientNumberOfReplicas", ""},
    {ConfigurationConflict, "ConfigurationConflict", ""},
    {AdmissionRequestDenied, "AdmissionRequestDenied", ""},
    {UnsupportedAddonModification, "UnsupportedAddonModification", ""},
    {K8SResourceNotFound, "K8sResourceNotFound", ""},
  )

  # An object representing an error when an asynchronous operation fails.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A brief description of the error.
    #
    # - **SubnetNotFound**: We couldn't find one of the subnets associated
    #   with the cluster.
    # - **SecurityGroupNotFound**: We couldn't find one of the security
    #   groups associated with the cluster.
    # - **EniLimitReached**: You have reached the elastic network interface
    #   limit for your account.
    # - **IpNotAvailable**: A subnet associated with the cluster doesn't
    #   have any available IP addresses.
    # - **AccessDenied**: You don't have permissions to perform the
    #   specified operation.
    # - **OperationNotPermitted**: The service role associated with the
    #   cluster doesn't have the required access permissions for Amazon EKS.
    # - **VpcIdNotFound**: We couldn't find the VPC associated with the
    #   cluster.
    member error_code : (AWS::EKS::ErrorCode | ::String), "errorCode", converter: AWS::EKS::Converters::ErrorCode

    # A more complete description of the error.
    member error_message : ::String, "errorMessage"

    # An optional field that contains the resource IDs associated with the
    # error.
    member resource_ids : ::Array(::String), "resourceIds"

    define_shape_methods
  end

  # The placement configuration for the etcd instances of your local Amazon
  # EKS cluster on an Amazon Web Services Outpost. For more information, see
  # [Capacity
  # considerations](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-capacity-considerations.html)
  # in the *Amazon EKS User Guide*.
  class EtcdPlacementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional parameter to specify the placement group spread level for
    # etcd instances. If not provided, Amazon EKS will deploy etcd instances
    # without a placement group.
    member spread_level : (AWS::EKS::SpreadLevel | ::String), "spreadLevel", converter: AWS::EKS::Converters::SpreadLevel

    define_shape_methods
  end

  # The placement configuration for the etcd instances of your local Amazon
  # EKS cluster on an Amazon Web Services Outpost. For more information, see
  # [Capacity
  # considerations](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-capacity-considerations.html)
  # in the *Amazon EKS User Guide*.
  class EtcdPlacementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The spread level used with the placement group for etcd instances on
    # your local Amazon EKS cluster on Amazon Web Services Outposts.
    member spread_level : (AWS::EKS::SpreadLevel | ::String), "spreadLevel", converter: AWS::EKS::Converters::SpreadLevel

    define_shape_methods
  end

  # An object representing an Fargate profile.
  class FargateProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Fargate profile.
    member fargate_profile_name : ::String, "fargateProfileName"

    # The full Amazon Resource Name (ARN) of the Fargate profile.
    member fargate_profile_arn : ::String, "fargateProfileArn"

    # The name of your cluster.
    member cluster_name : ::String, "clusterName"

    # The Unix epoch timestamp at object creation.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the `Pod` execution role to use for
    # any `Pod` that matches the selectors in the Fargate profile. For more
    # information, see [`Pod` execution
    # role](https://docs.aws.amazon.com/eks/latest/userguide/pod-execution-role.html)
    # in the *Amazon EKS User Guide*.
    member pod_execution_role_arn : ::String, "podExecutionRoleArn"

    # The IDs of subnets to launch a `Pod` into.
    member subnets : ::Array(::String), "subnets"

    # The selectors to match for a `Pod` to use this Fargate profile.
    member selectors : ::Array(AWS::EKS::FargateProfileSelector), "selectors"

    # The current status of the Fargate profile.
    member status : (AWS::EKS::FargateProfileStatus | ::String), "status", converter: AWS::EKS::Converters::FargateProfileStatus

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # The health status of the Fargate profile. If there are issues with
    # your Fargate profile's health, they are listed here.
    member health : AWS::EKS::FargateProfileHealth, "health"

    define_shape_methods
  end

  # The health status of the Fargate profile. If there are issues with your
  # Fargate profile's health, they are listed here.
  class FargateProfileHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any issues that are associated with the Fargate profile.
    member issues : ::Array(AWS::EKS::FargateProfileIssue), "issues"

    define_shape_methods
  end

  # An issue that is associated with the Fargate profile.
  class FargateProfileIssue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A brief description of the error.
    member code : (AWS::EKS::FargateProfileIssueCode | ::String), "code", converter: AWS::EKS::Converters::FargateProfileIssueCode

    # The error message associated with the issue.
    member message : ::String, "message"

    # The Amazon Web Services resources that are affected by this issue.
    member resource_ids : ::Array(::String), "resourceIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::FargateProfileIssueCode, FargateProfileIssueCode,
    {PodExecutionRoleAlreadyInUse, "PodExecutionRoleAlreadyInUse", ""},
    {AccessDenied, "AccessDenied", ""},
    {ClusterUnreachable, "ClusterUnreachable", ""},
    {InternalFailure, "InternalFailure", ""},
  )

  # An object representing an Fargate profile selector.
  class FargateProfileSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Kubernetes `namespace` that the selector should match.
    member namespace : ::String, "namespace"

    # The Kubernetes labels that the selector should match. A pod must
    # contain all of the labels that are specified in the selector for it to
    # be considered a match.
    member labels : ::Hash(::String, ::String), "labels"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::FargateProfileStatus, FargateProfileStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Indicates the current configuration of the Kubernetes Gateway API for
  # the load balancing capability on your EKS Auto Mode cluster. For more
  # information, see EKS Auto Mode load balancing capability in the *Amazon
  # EKS User Guide*.
  class GatewayApiConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates the current configuration of Gateway API custom resource
    # definition (CRD) management on your EKS Auto Mode cluster. For
    # example, if CRD management is enabled or disabled.
    member crds : AWS::EKS::CrdManagementConfiguration, "crds"

    define_shape_methods
  end

  # The horizontal pod autoscaler controller configuration for the
  # Kubernetes controller manager.
  class HorizontalPodAutoscalerControllerConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The interval between each sync of the horizontal pod autoscaler. Valid
    # values are single-unit durations such as `15s` or `1m`.
    member horizontal_pod_autoscaler_sync_period : ::String, "horizontalPodAutoscalerSyncPeriod"

    define_shape_methods
  end

  # The horizontal pod autoscaler controller configuration for the
  # Kubernetes controller manager.
  class HorizontalPodAutoscalerControllerConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The interval between each sync of the horizontal pod autoscaler.
    member horizontal_pod_autoscaler_sync_period : ::String, "horizontalPodAutoscalerSyncPeriod"

    define_shape_methods
  end

  # The horizontal pod autoscaler controller version configuration.
  class HorizontalPodAutoscalerControllerVersionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HPA sync period configuration with default value and constraints.
    member horizontal_pod_autoscaler_sync_period : AWS::EKS::DurationParameterConfig, "horizontalPodAutoscalerSyncPeriod"

    define_shape_methods
  end

  # An object representing an identity provider.
  class Identity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object representing the [OpenID
    # Connect](https://openid.net/connect/) identity provider information.
    member oidc : AWS::EKS::OIDC, "oidc"

    define_shape_methods
  end

  # An object representing an identity provider configuration.
  class IdentityProviderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the identity provider configuration. The only type
    # available is `oidc`.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The name of the identity provider configuration.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The full description of your identity configuration.
  class IdentityProviderConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object representing an OpenID Connect (OIDC) identity provider
    # configuration.
    member oidc : AWS::EKS::OidcIdentityProviderConfig, "oidc"

    define_shape_methods
  end

  # A check that provides recommendations to remedy potential
  # upgrade-impacting issues.
  class Insight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the insight.
    member id : ::String, "id"

    # The name of the insight.
    member name : ::String, "name"

    # The category of the insight.
    member category : (AWS::EKS::Category | ::String), "category", converter: AWS::EKS::Converters::Category

    # The Kubernetes minor version associated with an insight if applicable.
    member kubernetes_version : ::String, "kubernetesVersion"

    # The time Amazon EKS last successfully completed a refresh of this
    # insight check on the cluster.
    member last_refresh_time : ::Time, "lastRefreshTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the status of the insight last changed.
    member last_transition_time : ::Time, "lastTransitionTime", converter: AWS::JSON::EpochSecondsConverter

    # The description of the insight which includes alert criteria,
    # remediation recommendation, and additional resources (contains
    # Markdown).
    member description : ::String, "description"

    # An object containing more detail on the status of the insight
    # resource.
    member insight_status : AWS::EKS::InsightStatus, "insightStatus"

    # A summary of how to remediate the finding of this insight if
    # applicable.
    member recommendation : ::String, "recommendation"

    # Links to sources that provide additional context on the insight.
    member additional_info : ::Hash(::String, ::String), "additionalInfo"

    # The details about each resource listed in the insight check result.
    member resources : ::Array(AWS::EKS::InsightResourceDetail), "resources"

    # Summary information that relates to the category of the insight.
    # Currently only returned with certain insights having category
    # `UPGRADE_READINESS`.
    member category_specific_summary : AWS::EKS::InsightCategorySpecificSummary, "categorySpecificSummary"

    define_shape_methods
  end

  # Summary information that relates to the category of the insight.
  # Currently only returned with certain insights having category
  # `UPGRADE_READINESS`.
  class InsightCategorySpecificSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary information about deprecated resource usage for an insight
    # check in the `UPGRADE_READINESS` category.
    member deprecation_details : ::Array(AWS::EKS::DeprecationDetail), "deprecationDetails"

    # A list of `AddonCompatibilityDetail` objects for Amazon EKS add-ons.
    member addon_compatibility_details : ::Array(AWS::EKS::AddonCompatibilityDetail), "addonCompatibilityDetails"

    define_shape_methods
  end

  # Returns information about the resource being evaluated.
  class InsightResourceDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing more detail on the status of the insight
    # resource.
    member insight_status : AWS::EKS::InsightStatus, "insightStatus"

    # The Kubernetes resource URI if applicable.
    member kubernetes_resource_uri : ::String, "kubernetesResourceUri"

    # The Amazon Resource Name (ARN) if applicable.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # The status of the insight.
  class InsightStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the resource.
    member status : (AWS::EKS::InsightStatusValue | ::String), "status", converter: AWS::EKS::Converters::InsightStatusValue

    # Explanation on the reasoning for the status of the resource.
    member reason : ::String, "reason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::InsightStatusValue, InsightStatusValue,
    {Passing, "PASSING", ""},
    {Warning, "WARNING", ""},
    {Error, "ERROR", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # The summarized description of the insight.
  class InsightSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the insight.
    member id : ::String, "id"

    # The name of the insight.
    member name : ::String, "name"

    # The category of the insight.
    member category : (AWS::EKS::Category | ::String), "category", converter: AWS::EKS::Converters::Category

    # The Kubernetes minor version associated with an insight if applicable.
    member kubernetes_version : ::String, "kubernetesVersion"

    # The time Amazon EKS last successfully completed a refresh of this
    # insight check on the cluster.
    member last_refresh_time : ::Time, "lastRefreshTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the status of the insight last changed.
    member last_transition_time : ::Time, "lastTransitionTime", converter: AWS::JSON::EpochSecondsConverter

    # The description of the insight which includes alert criteria,
    # remediation recommendation, and additional resources (contains
    # Markdown).
    member description : ::String, "description"

    # An object containing more detail on the status of the insight.
    member insight_status : AWS::EKS::InsightStatus, "insightStatus"

    define_shape_methods
  end

  # The criteria to use for the insights.
  class InsightsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The categories to use to filter insights. The following lists the
    # available categories:
    #
    # - `UPGRADE_READINESS`: Amazon EKS identifies issues that could impact
    #   your ability to upgrade to new versions of Kubernetes. These are
    #   called upgrade insights.
    # - `MISCONFIGURATION`: Amazon EKS identifies misconfiguration in your
    #   EKS Hybrid Nodes setup that could impair functionality of your
    #   cluster or workloads. These are called configuration insights.
    # - `CA_ROTATION`: Amazon EKS identifies issues that could impact your
    #   ability to complete a cluster certificate authority (CA) rotation.
    #   These are called CA rotation insights.
    member categories : ::Array((AWS::EKS::Category | ::String)), "categories", converter: ::JSON::ArrayConverter(AWS::EKS::Converters::Category)

    # The Kubernetes versions to use to filter the insights.
    member kubernetes_versions : ::Array(::String), "kubernetesVersions"

    # The statuses to use to filter the insights.
    member statuses : ::Array((AWS::EKS::InsightStatusValue | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::EKS::Converters::InsightStatusValue)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::InsightsRefreshStatus, InsightsRefreshStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Constraints for an integer parameter specifying allowed range.
  class IntegerConstraints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum allowed value.
    member min : ::Int32, "min"

    # The maximum allowed value.
    member max : ::Int32, "max"

    define_shape_methods
  end

  # An integer parameter configuration with default value and constraints.
  class IntegerParameterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default value for the integer parameter.
    member default_value : ::Int32, "defaultValue"

    # The constraints for the integer parameter.
    member constraints : AWS::EKS::IntegerConstraints, "constraints"

    define_shape_methods
  end

  # An integer range constraint specifying minimum and maximum allowed
  # values.
  class IntegerRangeConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum allowed value.
    member min : ::Int32, "min"

    # The maximum allowed value.
    member max : ::Int32, "max"

    define_shape_methods
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EKS cluster associated with the exception.
    member cluster_name : ::String, "clusterName"

    # The Amazon EKS managed node group associated with the exception.
    member nodegroup_name : ::String, "nodegroupName"

    # The Fargate profile associated with the exception.
    member fargate_profile_name : ::String, "fargateProfileName"

    # The specified parameter for the add-on name is invalid. Review the
    # available parameters for the API request
    member addon_name : ::String, "addonName"

    # The Amazon EKS subscription ID with the exception.
    member subscription_id : ::String, "subscriptionId"

    # The specified parameter is invalid. Review the available parameters
    # for the API request.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified parameter is invalid. Review the available parameters for
  # the API request.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EKS cluster associated with the exception.
    member cluster_name : ::String, "clusterName"

    # The Amazon EKS managed node group associated with the exception.
    member nodegroup_name : ::String, "nodegroupName"

    # The request is invalid given the state of the add-on name. Check the
    # state of the cluster and the associated operations.
    member addon_name : ::String, "addonName"

    # The Amazon EKS subscription ID with the exception.
    member subscription_id : ::String, "subscriptionId"

    # The Amazon EKS add-on name associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is invalid given the state of the cluster. Check the state
  # of the cluster and the associated operations.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EKS cluster associated with the exception.
    member cluster_name : ::String, "clusterName"

    member message : ::String, "message"

    define_shape_methods
  end

  # Amazon EKS detected upgrade readiness issues. Call the
  # [`ListInsights`](https://docs.aws.amazon.com/eks/latest/APIReference/API_ListInsights.html)
  # API to view detected upgrade blocking issues. Pass the
  # [`force`](https://docs.aws.amazon.com/eks/latest/APIReference/API_UpdateClusterVersion.html#API_UpdateClusterVersion_RequestBody)
  # flag when updating to override upgrade readiness errors.
  class InvalidStateException < ServiceError
    json_error InvalidStateExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::IpFamily, IpFamily,
    {Ipv4, "ipv4", ""},
    {Ipv6, "ipv6", ""},
  )

  # An object representing an issue with an Amazon EKS resource.
  class Issue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A brief description of the error.
    #
    # - **AccessDenied**: Amazon EKS or one or more of your managed nodes is
    #   failing to authenticate or authorize with your Kubernetes cluster
    #   API server.
    # - **AsgInstanceLaunchFailures**: Your Auto Scaling group is
    #   experiencing failures while attempting to launch instances.
    # - **AutoScalingGroupNotFound**: We couldn't find the Auto Scaling
    #   group associated with the managed node group. You may be able to
    #   recreate an Auto Scaling group with the same settings to recover.
    # - **ClusterUnreachable**: Amazon EKS or one or more of your managed
    #   nodes is unable to to communicate with your Kubernetes cluster API
    #   server. This can happen if there are network disruptions or if API
    #   servers are timing out processing requests.
    # - **Ec2InstanceTypeDoesNotExist**: One or more of the supplied Amazon
    #   EC2 instance types do not exist. Amazon EKS checked for the instance
    #   types that you provided in this Amazon Web Services Region, and one
    #   or more aren't available.
    # - **Ec2LaunchTemplateNotFound**: We couldn't find the Amazon EC2
    #   launch template for your managed node group. You may be able to
    #   recreate a launch template with the same settings to recover.
    # - **Ec2LaunchTemplateVersionMismatch**: The Amazon EC2 launch template
    #   version for your managed node group does not match the version that
    #   Amazon EKS created. You may be able to revert to the version that
    #   Amazon EKS created to recover.
    # - **Ec2SecurityGroupDeletionFailure**: We could not delete the remote
    #   access security group for your managed node group. Remove any
    #   dependencies from the security group.
    # - **Ec2SecurityGroupNotFound**: We couldn't find the cluster security
    #   group for the cluster. You must recreate your cluster.
    # - **Ec2SubnetInvalidConfiguration**: One or more Amazon EC2 subnets
    #   specified for a node group do not automatically assign public IP
    #   addresses to instances launched into it. If you want your instances
    #   to be assigned a public IP address, then you need to enable the
    #   `auto-assign public IP address` setting for the subnet. See
    #   [Modifying the public `IPv4` addressing attribute for your
    #   subnet](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-ip-addressing.html#subnet-public-ip)
    #   in the *Amazon VPC User Guide*.
    # - **IamInstanceProfileNotFound**: We couldn't find the IAM instance
    #   profile for your managed node group. You may be able to recreate an
    #   instance profile with the same settings to recover.
    # - **IamNodeRoleNotFound**: We couldn't find the IAM role for your
    #   managed node group. You may be able to recreate an IAM role with the
    #   same settings to recover.
    # - **InstanceLimitExceeded**: Your Amazon Web Services account is
    #   unable to launch any more instances of the specified instance type.
    #   You may be able to request an Amazon EC2 instance limit increase to
    #   recover.
    # - **InsufficientFreeAddresses**: One or more of the subnets associated
    #   with your managed node group does not have enough available IP
    #   addresses for new nodes.
    # - **InternalFailure**: These errors are usually caused by an Amazon
    #   EKS server-side issue.
    # - **NodeCreationFailure**: Your launched instances are unable to
    #   register with your Amazon EKS cluster. Common causes of this failure
    #   are insufficient [node IAM
    #   role](https://docs.aws.amazon.com/eks/latest/userguide/create-node-role.html)
    #   permissions or lack of outbound internet access for the nodes.
    member code : (AWS::EKS::NodegroupIssueCode | ::String), "code", converter: AWS::EKS::Converters::NodegroupIssueCode

    # The error message associated with the issue.
    member message : ::String, "message"

    # The Amazon Web Services resources that are afflicted by this issue.
    member resource_ids : ::Array(::String), "resourceIds"

    define_shape_methods
  end

  # The configuration for the Kubernetes API server on an Amazon EKS
  # cluster.
  class KubeApiServerConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The duration that Kubernetes events are retained. Valid values are
    # single-unit durations such as `30m` or `1h`.
    member event_ttl : ::String, "eventTtl"

    # The port range for NodePort services.
    member service_node_port_range : AWS::EKS::ServiceNodePortRange, "serviceNodePortRange"

    define_shape_methods
  end

  # The Kubernetes API server configuration for an Amazon EKS cluster.
  class KubeApiServerConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The duration that Kubernetes events are retained.
    member event_ttl : ::String, "eventTtl"

    # The port range for NodePort services.
    member service_node_port_range : AWS::EKS::ServiceNodePortRange, "serviceNodePortRange"

    define_shape_methods
  end

  # The Kubernetes API server version-specific configuration defaults and
  # constraints.
  class KubeApiServerVersionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event TTL configuration with default value and constraints.
    member event_ttl : AWS::EKS::DurationParameterConfig, "eventTtl"

    # The service node port range configuration with default value and
    # constraints.
    member service_node_port_range : AWS::EKS::PortRangeParameterConfig, "serviceNodePortRange"

    define_shape_methods
  end

  # The configuration for the Kubernetes controller manager on an Amazon EKS
  # cluster.
  class KubeControllerManagerConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pod garbage collection controller configuration.
    member pod_gc_controller_config : AWS::EKS::PodGcControllerConfigRequest, "podGcControllerConfig"

    # The horizontal pod autoscaler controller configuration.
    member horizontal_pod_autoscaler_controller_config : AWS::EKS::HorizontalPodAutoscalerControllerConfigRequest, "horizontalPodAutoscalerControllerConfig"

    define_shape_methods
  end

  # The Kubernetes controller manager configuration for an Amazon EKS
  # cluster.
  class KubeControllerManagerConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pod garbage collection controller configuration.
    member pod_gc_controller_config : AWS::EKS::PodGcControllerConfigResponse, "podGcControllerConfig"

    # The horizontal pod autoscaler controller configuration.
    member horizontal_pod_autoscaler_controller_config : AWS::EKS::HorizontalPodAutoscalerControllerConfigResponse, "horizontalPodAutoscalerControllerConfig"

    define_shape_methods
  end

  # The Kubernetes controller manager version-specific configuration
  # defaults and constraints.
  class KubeControllerManagerVersionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pod garbage collection controller configuration with default value
    # and constraints.
    member pod_gc_controller_config : AWS::EKS::PodGcControllerVersionConfig, "podGcControllerConfig"

    # The horizontal pod autoscaler controller configuration with default
    # value and constraints.
    member horizontal_pod_autoscaler_controller_config : AWS::EKS::HorizontalPodAutoscalerControllerVersionConfig, "horizontalPodAutoscalerControllerConfig"

    define_shape_methods
  end

  # The configuration for the Kubernetes scheduler on an Amazon EKS cluster.
  class KubeSchedulerConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The node resource fit scoring configuration for the scheduler.
    member node_resources_fit : AWS::EKS::NodeResourcesFitConfig, "nodeResourcesFit"

    define_shape_methods
  end

  # The Kubernetes scheduler configuration for an Amazon EKS cluster.
  class KubeSchedulerConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The node resource fit scoring configuration for the scheduler.
    member node_resources_fit : AWS::EKS::NodeResourcesFitConfig, "nodeResourcesFit"

    define_shape_methods
  end

  # The Kubernetes scheduler version-specific configuration defaults and
  # constraints.
  class KubeSchedulerVersionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The NodeResourcesFit configuration with default value and constraints.
    member node_resources_fit : AWS::EKS::NodeResourcesFitVersionConfig, "nodeResourcesFit"

    define_shape_methods
  end

  # The Kubernetes network configuration for the cluster.
  class KubernetesNetworkConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Don't specify a value if you select `ipv6` for **ipFamily**. The CIDR
    # block to assign Kubernetes service IP addresses from. If you don't
    # specify a block, Kubernetes assigns addresses from either the
    # `10.100.0.0/16` or `172.20.0.0/16` CIDR blocks. We recommend that you
    # specify a block that does not overlap with resources in other networks
    # that are peered or connected to your VPC. The block must meet the
    # following requirements:
    #
    # - Within one of the following private IP address blocks: `10.0.0.0/8`,
    #   `172.16.0.0/12`, or `192.168.0.0/16`.
    # - Doesn't overlap with any CIDR block assigned to the VPC that you
    #   selected for VPC.
    # - Between `/24` and `/12`.
    #
    # **Important:**
    #
    # You can only specify a custom CIDR block when you create a cluster.
    # You can't change this value after the cluster is created.
    member service_ipv4_cidr : ::String, "serviceIpv4Cidr"

    # Specify which IP family is used to assign Kubernetes pod and service
    # IP addresses. If you don't specify a value, `ipv4` is used by default.
    # You can only specify an IP family when you create a cluster and can't
    # change this value once the cluster is created. If you specify `ipv6`,
    # the VPC and subnets that you specify for cluster creation must have
    # both `IPv4` and `IPv6` CIDR blocks assigned to them. You can't specify
    # `ipv6` for clusters in China Regions.
    #
    # You can only specify `ipv6` for `1.21` and later clusters that use
    # version `1.10.1` or later of the Amazon VPC CNI add-on. If you specify
    # `ipv6`, then ensure that your VPC meets the requirements listed in the
    # considerations listed in [Assigning IPv6 addresses to pods and
    # services](https://docs.aws.amazon.com/eks/latest/userguide/cni-ipv6.html)
    # in the *Amazon EKS User Guide*. Kubernetes assigns services `IPv6`
    # addresses from the unique local address range `(fc00::/7)`. You can't
    # specify a custom `IPv6` CIDR block. Pod addresses are assigned from
    # the subnet's `IPv6` CIDR.
    member ip_family : (AWS::EKS::IpFamily | ::String), "ipFamily", converter: AWS::EKS::Converters::IpFamily

    # Request to enable or disable the load balancing capability on your EKS
    # Auto Mode cluster. For more information, see EKS Auto Mode load
    # balancing capability in the *Amazon EKS User Guide*.
    member elastic_load_balancing : AWS::EKS::ElasticLoadBalancing, "elasticLoadBalancing"

    define_shape_methods
  end

  # The Kubernetes network configuration for the cluster. The response
  # contains a value for **serviceIpv6Cidr** or **serviceIpv4Cidr**, but not
  # both.
  class KubernetesNetworkConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CIDR block that Kubernetes `Pod` and `Service` object IP addresses
    # are assigned from. Kubernetes assigns addresses from an `IPv4` CIDR
    # block assigned to a subnet that the node is in. If you didn't specify
    # a CIDR block when you created the cluster, then Kubernetes assigns
    # addresses from either the `10.100.0.0/16` or `172.20.0.0/16` CIDR
    # blocks. If this was specified, then it was specified when the cluster
    # was created and it can't be changed.
    member service_ipv4_cidr : ::String, "serviceIpv4Cidr"

    # The CIDR block that Kubernetes pod and service IP addresses are
    # assigned from if you created a 1.21 or later cluster with version
    # 1.10.1 or later of the Amazon VPC CNI add-on and specified `ipv6` for
    # **ipFamily** when you created the cluster. Kubernetes assigns service
    # addresses from the unique local address range (`fc00::/7`) because you
    # can't specify a custom IPv6 CIDR block when you create the cluster.
    member service_ipv6_cidr : ::String, "serviceIpv6Cidr"

    # The IP family used to assign Kubernetes `Pod` and `Service` objects IP
    # addresses. The IP family is always `ipv4`, unless you have a `1.21` or
    # later cluster running version `1.10.1` or later of the Amazon VPC CNI
    # plugin for Kubernetes and specified `ipv6` when you created the
    # cluster.
    member ip_family : (AWS::EKS::IpFamily | ::String), "ipFamily", converter: AWS::EKS::Converters::IpFamily

    # Indicates the current configuration of the load balancing capability
    # on your EKS Auto Mode cluster. For example, if the capability is
    # enabled or disabled.
    member elastic_load_balancing : AWS::EKS::ElasticLoadBalancing, "elasticLoadBalancing"

    define_shape_methods
  end

  # An object representing a node group launch template specification. The
  # launch template can't include
  # [`SubnetId`](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateNetworkInterface.html),
  # [`IamInstanceProfile`](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_IamInstanceProfile.html),
  # [`RequestSpotInstances`](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RequestSpotInstances.html),
  # [`HibernationOptions`](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_HibernationOptionsRequest.html),
  # or
  # [`TerminateInstances`](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_TerminateInstances.html),
  # or the node group deployment or update will fail. For more information
  # about launch templates, see
  # [`CreateLaunchTemplate`](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateLaunchTemplate.html)
  # in the Amazon EC2 API Reference. For more information about using launch
  # templates with Amazon EKS, see [Customizing managed nodes with launch
  # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
  # in the *Amazon EKS User Guide*.
  #
  # You must specify either the launch template ID or the launch template
  # name in the request, but not both.
  class LaunchTemplateSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the launch template.
    #
    # You must specify either the launch template name or the launch
    # template ID in the request, but not both. After node group creation,
    # you cannot use a different name.
    member name : ::String, "name"

    # The version number of the launch template to use. If no version is
    # specified, then the template's default version is used. You can use a
    # different version for node group updates.
    member version : ::String, "version"

    # The ID of the launch template.
    #
    # You must specify either the launch template ID or the launch template
    # name in the request, but not both. After node group creation, you
    # cannot use a different ID.
    member id : ::String, "id"

    define_shape_methods
  end

  # An EKS Anywhere license associated with a subscription.
  class License
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An id associated with an EKS Anywhere subscription license.
    member id : ::String, "id"

    # An optional license token that can be used for extended support
    # verification.
    member token : ::String, "token"

    define_shape_methods
  end

  class ListAccessEntriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # The ARN of an `AccessPolicy`. When you specify an access policy ARN,
    # only the access entries associated to that access policy are returned.
    # For a list of available policy ARNs, use `ListAccessPolicies`.
    member associated_policy_arn : ::String, "associatedPolicyArn", ignore_serialize: true, http: {location: :query, wire: "associatedPolicyArn"}

    # The maximum number of results, returned in paginated output. You
    # receive `maxResults` in a single page, along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another request with the returned `nextToken`
    # value. This value can be between 1 and 100. If you don't use this
    # parameter, 100 results and a `nextToken` value, if applicable, are
    # returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAccessEntriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of access entries that exist for the cluster.
    member access_entries : ::Array(::String), "accessEntries"

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAccessPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results, returned in paginated output. You
    # receive `maxResults` in a single page, along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another request with the returned `nextToken`
    # value. This value can be between 1 and 100. If you don't use this
    # parameter, 100 results and a `nextToken` value, if applicable, are
    # returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAccessPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of available access policies. You can't view the contents of
    # an access policy using the API. To view the contents, see [Access
    # policy
    # permissions](https://docs.aws.amazon.com/eks/latest/userguide/access-policies.html#access-policy-permissions)
    # in the *Amazon EKS User Guide*.
    member access_policies : ::Array(AWS::EKS::AccessPolicy), "accessPolicies"

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAddonsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # The maximum number of results, returned in paginated output. You
    # receive `maxResults` in a single page, along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another request with the returned `nextToken`
    # value. This value can be between 1 and 100. If you don't use this
    # parameter, 100 results and a `nextToken` value, if applicable, are
    # returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAddonsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of installed add-ons.
    member addons : ::Array(::String), "addons"

    # The `nextToken` value to include in a future `ListAddons` request.
    # When the results of a `ListAddons` request exceed `maxResults`, you
    # can use this value to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssociatedAccessPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ARN of the IAM principal for the `AccessEntry`.
    member principal_arn : ::String, "principalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "principalArn"}

    # The maximum number of results, returned in paginated output. You
    # receive `maxResults` in a single page, along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another request with the returned `nextToken`
    # value. This value can be between 1 and 100. If you don't use this
    # parameter, 100 results and a `nextToken` value, if applicable, are
    # returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAssociatedAccessPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of your cluster.
    member cluster_name : ::String, "clusterName"

    # The ARN of the IAM principal for the `AccessEntry`.
    member principal_arn : ::String, "principalArn"

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The list of access policies associated with the access entry.
    member associated_access_policies : ::Array(AWS::EKS::AssociatedAccessPolicy), "associatedAccessPolicies"

    define_shape_methods
  end

  class ListCapabilitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon EKS cluster for which you want to list
    # capabilities.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned `nextToken`
    # value. If you don't specify a value, the default is 100 results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCapabilitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of capability summary objects, each containing basic
    # information about a capability including its name, ARN, type, status,
    # version, and timestamps.
    member capabilities : ::Array(AWS::EKS::CapabilitySummary), "capabilities"

    # The `nextToken` value to include in a future `ListCapabilities`
    # request. When the results of a `ListCapabilities` request exceed
    # `maxResults`, you can use this value to retrieve the next page of
    # results. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCertificateAuthoritiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned `nextToken`
    # value. If you don't specify a value, the default is 100 results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListCertificateAuthoritiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of certificate authority summary objects, each containing basic
    # information about a certificate authority, including its ID, signing
    # status, and distribution status.
    member certificate_authorities : ::Array(AWS::EKS::CertificateAuthoritySummary), "certificateAuthorities"

    # The `nextToken` value to include in a future
    # `ListCertificateAuthorities` request. When the results of a
    # `ListCertificateAuthorities` request exceed `maxResults`, you can use
    # this value to retrieve the next page of results. This value is null
    # when there are no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results, returned in paginated output. You
    # receive `maxResults` in a single page, along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another request with the returned `nextToken`
    # value. This value can be between 1 and 100. If you don't use this
    # parameter, 100 results and a `nextToken` value, if applicable, are
    # returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Indicates whether external clusters are included in the returned list.
    # Use '`all`' to return
    # [https://docs.aws.amazon.com/eks/latest/userguide/eks-connector.html](https://docs.aws.amazon.com/eks/latest/userguide/eks-connector.html)connected
    # clusters, or blank to return only Amazon EKS clusters. '`all`' must be
    # in lowercase otherwise an error occurs.
    member include_ : ::Array(::String), "include", ignore_serialize: true, http: {location: :query, wire: "include", list: true}

    define_shape_methods
  end

  class ListClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all of the clusters for your account in the specified Amazon
    # Web Services Region .
    member clusters : ::Array(::String), "clusters"

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEksAnywhereSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of cluster results returned by
    # ListEksAnywhereSubscriptions in paginated output. When you use this
    # parameter, ListEksAnywhereSubscriptions returns only maxResults
    # results in a single page along with a nextToken response element. You
    # can see the remaining results of the initial request by sending
    # another ListEksAnywhereSubscriptions request with the returned
    # nextToken value. This value can be between 1 and 100. If you don't use
    # this parameter, ListEksAnywhereSubscriptions returns up to 10 results
    # and a nextToken value if applicable.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated
    # `ListEksAnywhereSubscriptions` request where `maxResults` was used and
    # the results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # An array of subscription statuses to filter on.
    member include_status : ::Array((AWS::EKS::EksAnywhereSubscriptionStatus | ::String)), "includeStatus", converter: ::JSON::ArrayConverter(AWS::EKS::Converters::EksAnywhereSubscriptionStatus), ignore_serialize: true, http: {location: :query, wire: "includeStatus", list: true}

    define_shape_methods
  end

  class ListEksAnywhereSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all subscription objects in the region, filtered by
    # includeStatus and paginated by nextToken and maxResults.
    member subscriptions : ::Array(AWS::EKS::EksAnywhereSubscription), "subscriptions"

    # The nextToken value to include in a future
    # ListEksAnywhereSubscriptions request. When the results of a
    # ListEksAnywhereSubscriptions request exceed maxResults, you can use
    # this value to retrieve the next page of results. This value is null
    # when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFargateProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # The maximum number of results, returned in paginated output. You
    # receive `maxResults` in a single page, along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another request with the returned `nextToken`
    # value. This value can be between 1 and 100. If you don't use this
    # parameter, 100 results and a `nextToken` value, if applicable, are
    # returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListFargateProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all of the Fargate profiles associated with the specified
    # cluster.
    member fargate_profile_names : ::Array(::String), "fargateProfileNames"

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIdentityProviderConfigsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # The maximum number of results, returned in paginated output. You
    # receive `maxResults` in a single page, along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another request with the returned `nextToken`
    # value. This value can be between 1 and 100. If you don't use this
    # parameter, 100 results and a `nextToken` value, if applicable, are
    # returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListIdentityProviderConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identity provider configurations for the cluster.
    member identity_provider_configs : ::Array(AWS::EKS::IdentityProviderConfig), "identityProviderConfigs"

    # The `nextToken` value to include in a future
    # `ListIdentityProviderConfigsResponse` request. When the results of a
    # `ListIdentityProviderConfigsResponse` request exceed `maxResults`, you
    # can use this value to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon EKS cluster associated with the insights.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # The criteria to filter your list of insights for your cluster. You can
    # filter which insights are returned by category, associated Kubernetes
    # version, and status.
    member filter : AWS::EKS::InsightsFilter, "filter"

    # The maximum number of identity provider configurations returned by
    # `ListInsights` in paginated output. When you use this parameter,
    # `ListInsights` returns only `maxResults` results in a single page
    # along with a `nextToken` response element. You can see the remaining
    # results of the initial request by sending another `ListInsights`
    # request with the returned `nextToken` value. This value can be between
    # 1 and 100. If you don't use this parameter, `ListInsights` returns up
    # to 100 results and a `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a previous paginated
    # `ListInsights` request. When the results of a `ListInsights` request
    # exceed `maxResults`, you can use this value to retrieve the next page
    # of results. This value is `null` when there are no more results to
    # return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned list of insights.
    member insights : ::Array(AWS::EKS::InsightSummary), "insights"

    # The `nextToken` value to include in a future `ListInsights` request.
    # When the results of a `ListInsights` request exceed `maxResults`, you
    # can use this value to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNodegroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # The maximum number of results, returned in paginated output. You
    # receive `maxResults` in a single page, along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another request with the returned `nextToken`
    # value. This value can be between 1 and 100. If you don't use this
    # parameter, 100 results and a `nextToken` value, if applicable, are
    # returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNodegroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all of the node groups associated with the specified
    # cluster.
    member nodegroups : ::Array(::String), "nodegroups"

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPodIdentityAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cluster that the associations are in.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # The name of the Kubernetes namespace inside the cluster that the
    # associations are in.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # The name of the Kubernetes service account that the associations use.
    member service_account : ::String, "serviceAccount", ignore_serialize: true, http: {location: :query, wire: "serviceAccount"}

    # The maximum number of EKS Pod Identity association results returned by
    # `ListPodIdentityAssociations` in paginated output. When you use this
    # parameter, `ListPodIdentityAssociations` returns only `maxResults`
    # results in a single page along with a `nextToken` response element.
    # You can see the remaining results of the initial request by sending
    # another `ListPodIdentityAssociations` request with the returned
    # `nextToken` value. This value can be between 1 and 100. If you don't
    # use this parameter, `ListPodIdentityAssociations` returns up to 100
    # results and a `nextToken` value if applicable.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` value returned from a previous paginated `ListUpdates`
    # request where `maxResults` was used and the results exceeded the value
    # of that parameter. Pagination continues from the end of the previous
    # results that returned the `nextToken` value.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPodIdentityAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of summarized descriptions of the associations that are in
    # the cluster and match any filters that you provided.
    #
    # Each summary is simplified by removing these fields compared to the
    # full
    # [`PodIdentityAssociation`](https://docs.aws.amazon.com/eks/latest/APIReference/API_PodIdentityAssociation.html):
    #
    # - The IAM role: `roleArn`
    # - The timestamp that the association was created at: `createdAt`
    # - The most recent timestamp that the association was modified at:.
    #   `modifiedAt`
    # - The tags on the association: `tags`
    member associations : ::Array(AWS::EKS::PodIdentityAssociationSummary), "associations"

    # The `nextToken` value to include in a future
    # `ListPodIdentityAssociations` request. When the results of a
    # `ListPodIdentityAssociations` request exceed `maxResults`, you can use
    # this value to retrieve the next page of results. This value is `null`
    # when there are no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource to list
    # tags for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListUpdatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon EKS cluster to list updates for.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The name of the Amazon EKS managed node group to list updates for.
    member nodegroup_name : ::String, "nodegroupName", ignore_serialize: true, http: {location: :query, wire: "nodegroupName"}

    # The names of the installed add-ons that have available updates.
    member addon_name : ::String, "addonName", ignore_serialize: true, http: {location: :query, wire: "addonName"}

    # The name of the capability for which you want to list updates.
    member capability_name : ::String, "capabilityName", ignore_serialize: true, http: {location: :query, wire: "capabilityName"}

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results, returned in paginated output. You
    # receive `maxResults` in a single page, along with a `nextToken`
    # response element. You can see the remaining results of the initial
    # request by sending another request with the returned `nextToken`
    # value. This value can be between 1 and 100. If you don't use this
    # parameter, 100 results and a `nextToken` value, if applicable, are
    # returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListUpdatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all the updates for the specified cluster and Region.
    member update_ids : ::Array(::String), "updateIds"

    # The `nextToken` value returned from a previous paginated request,
    # where `maxResults` was used and the results exceeded the value of that
    # parameter. Pagination continues from the end of the previous results
    # that returned the `nextToken` value. This value is null when there are
    # no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is used only
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # An object representing the enabled or disabled Kubernetes control plane
  # logs for your cluster.
  class LogSetup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The available cluster control plane log types.
    member types : ::Array((AWS::EKS::LogType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::EKS::Converters::LogType)

    # If a log type is enabled, that log type exports its control plane logs
    # to CloudWatch Logs . If a log type isn't enabled, that log type
    # doesn't export its control plane logs. Each individual log type can be
    # enabled or disabled independently.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::LogType, LogType,
    {Api, "api", ""},
    {Audit, "audit", ""},
    {Authenticator, "authenticator", ""},
    {ControllerManager, "controllerManager", ""},
    {Scheduler, "scheduler", ""},
  )

  # An object representing the logging configuration for resources in your
  # cluster.
  class Logging
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The cluster control plane logging configuration for your cluster.
    member cluster_logging : ::Array(AWS::EKS::LogSetup), "clusterLogging"

    define_shape_methods
  end

  # Information about an Amazon EKS add-on from the Amazon Web Services
  # Marketplace.
  class MarketplaceInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The product ID from the Amazon Web Services Marketplace.
    member product_id : ::String, "productId"

    # The product URL from the Amazon Web Services Marketplace.
    member product_url : ::String, "productUrl"

    define_shape_methods
  end

  # The node auto repair configuration for the node group.
  class NodeRepairConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to enable node auto repair for the node group. Node
    # auto repair is disabled by default.
    member enabled : ::Bool, "enabled"

    # Specify a count threshold of unhealthy nodes, above which node auto
    # repair actions will stop. When using this, you cannot also set
    # `maxUnhealthyNodeThresholdPercentage` at the same time.
    member max_unhealthy_node_threshold_count : ::Int32, "maxUnhealthyNodeThresholdCount"

    # Specify a percentage threshold of unhealthy nodes, above which node
    # auto repair actions will stop. When using this, you cannot also set
    # `maxUnhealthyNodeThresholdCount` at the same time.
    member max_unhealthy_node_threshold_percentage : ::Int32, "maxUnhealthyNodeThresholdPercentage"

    # Specify the maximum number of nodes that can be repaired concurrently
    # or in parallel, expressed as a count of unhealthy nodes. This gives
    # you finer-grained control over the pace of node replacements. When
    # using this, you cannot also set `maxParallelNodesRepairedPercentage`
    # at the same time.
    member max_parallel_nodes_repaired_count : ::Int32, "maxParallelNodesRepairedCount"

    # Specify the maximum number of nodes that can be repaired concurrently
    # or in parallel, expressed as a percentage of unhealthy nodes. This
    # gives you finer-grained control over the pace of node replacements.
    # When using this, you cannot also set `maxParallelNodesRepairedCount`
    # at the same time.
    member max_parallel_nodes_repaired_percentage : ::Int32, "maxParallelNodesRepairedPercentage"

    # Specify granular overrides for specific repair actions. These
    # overrides control the repair action and the repair delay time before a
    # node is considered eligible for repair. If you use this, you must
    # specify all the values.
    member node_repair_config_overrides : ::Array(AWS::EKS::NodeRepairConfigOverrides), "nodeRepairConfigOverrides"

    define_shape_methods
  end

  # Specify granular overrides for specific repair actions. These overrides
  # control the repair action and the repair delay time before a node is
  # considered eligible for repair. If you use this, you must specify all
  # the values.
  class NodeRepairConfigOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify an unhealthy condition reported by the node monitoring agent
    # that this override would apply to.
    member node_monitoring_condition : ::String, "nodeMonitoringCondition"

    # Specify a reason reported by the node monitoring agent that this
    # override would apply to.
    member node_unhealthy_reason : ::String, "nodeUnhealthyReason"

    # Specify the minimum time in minutes to wait before attempting to
    # repair a node with this specific `nodeMonitoringCondition` and
    # `nodeUnhealthyReason`.
    member min_repair_wait_time_mins : ::Int32, "minRepairWaitTimeMins"

    # Specify the repair action to take for nodes when all of the specified
    # conditions are met.
    member repair_action : (AWS::EKS::RepairAction | ::String), "repairAction", converter: AWS::EKS::Converters::RepairAction

    define_shape_methods
  end

  # The NodeResourcesFit plugin configuration for the Kubernetes scheduler.
  class NodeResourcesFitConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The scoring strategy used to rank nodes during scheduling.
    member scoring_strategy : AWS::EKS::ScoringStrategy, "scoringStrategy"

    define_shape_methods
  end

  # The NodeResourcesFit version configuration with default value and
  # constraints.
  class NodeResourcesFitVersionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scoring strategy configuration with default value and constraints.
    member scoring_strategy : AWS::EKS::ScoringStrategyConfig, "scoringStrategy"

    define_shape_methods
  end

  # An object representing an Amazon EKS managed node group.
  class Nodegroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name associated with an Amazon EKS managed node group.
    member nodegroup_name : ::String, "nodegroupName"

    # The Amazon Resource Name (ARN) associated with the managed node group.
    member nodegroup_arn : ::String, "nodegroupArn"

    # The name of your cluster.
    member cluster_name : ::String, "clusterName"

    # The Kubernetes version of the managed node group.
    member version : ::String, "version"

    # If the node group was deployed using a launch template with a custom
    # AMI, then this is the AMI ID that was specified in the launch
    # template. For node groups that weren't deployed using a launch
    # template, this is the version of the Amazon EKS optimized AMI that the
    # node group was deployed with.
    member release_version : ::String, "releaseVersion"

    # The Unix epoch timestamp at object creation.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix epoch timestamp for the last modification to the object.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the managed node group.
    member status : (AWS::EKS::NodegroupStatus | ::String), "status", converter: AWS::EKS::Converters::NodegroupStatus

    # The capacity type of your managed node group.
    member capacity_type : (AWS::EKS::CapacityTypes | ::String), "capacityType", converter: AWS::EKS::Converters::CapacityTypes

    # The scaling configuration details for the Auto Scaling group that is
    # associated with your node group.
    member scaling_config : AWS::EKS::NodegroupScalingConfig, "scalingConfig"

    # If the node group wasn't deployed with a launch template, then this is
    # the instance type that is associated with the node group. If the node
    # group was deployed with a launch template, then this is `null`.
    member instance_types : ::Array(::String), "instanceTypes"

    # The subnets that were specified for the Auto Scaling group that is
    # associated with your node group.
    member subnets : ::Array(::String), "subnets"

    # If the node group wasn't deployed with a launch template, then this is
    # the remote access configuration that is associated with the node
    # group. If the node group was deployed with a launch template, then
    # this is `null`.
    member remote_access : AWS::EKS::RemoteAccessConfig, "remoteAccess"

    # If the node group was deployed using a launch template with a custom
    # AMI, then this is `CUSTOM`. For node groups that weren't deployed
    # using a launch template, this is the AMI type that was specified in
    # the node group configuration.
    member ami_type : (AWS::EKS::AMITypes | ::String), "amiType", converter: AWS::EKS::Converters::AMITypes

    # The IAM role associated with your node group. The Amazon EKS node
    # `kubelet` daemon makes calls to Amazon Web Services APIs on your
    # behalf. Nodes receive permissions for these API calls through an IAM
    # instance profile and associated policies.
    member node_role : ::String, "nodeRole"

    # The Kubernetes `labels` applied to the nodes in the node group.
    #
    # **Note:**
    #
    # Only `labels` that are applied with the Amazon EKS API are shown here.
    # There may be other Kubernetes `labels` applied to the nodes in this
    # group.
    member labels : ::Hash(::String, ::String), "labels"

    # The Kubernetes taints to be applied to the nodes in the node group
    # when they are created. Effect is one of `No_Schedule`,
    # `Prefer_No_Schedule`, or `No_Execute`. Kubernetes taints can be used
    # together with tolerations to control how workloads are scheduled to
    # your nodes. For more information, see [Node taints on managed node
    # groups](https://docs.aws.amazon.com/eks/latest/userguide/node-taints-managed-node-groups.html).
    member taints : ::Array(AWS::EKS::Taint), "taints"

    # The resources associated with the node group, such as Auto Scaling
    # groups and security groups for remote access.
    member resources : AWS::EKS::NodegroupResources, "resources"

    # If the node group wasn't deployed with a launch template, then this is
    # the disk size in the node group configuration. If the node group was
    # deployed with a launch template, then this is `null`.
    member disk_size : ::Int32, "diskSize"

    # The health status of the node group. If there are issues with your
    # node group's health, they are listed here.
    member health : AWS::EKS::NodegroupHealth, "health"

    # The node group update configuration.
    member update_config : AWS::EKS::NodegroupUpdateConfig, "updateConfig"

    # The node auto repair configuration for the node group.
    member node_repair_config : AWS::EKS::NodeRepairConfig, "nodeRepairConfig"

    # If a launch template was used to create the node group, then this is
    # the launch template that was used.
    member launch_template : AWS::EKS::LaunchTemplateSpecification, "launchTemplate"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # The warm pool configuration attached to the node group. Amazon EKS
    # manages warm pools throughout the node group lifecycle using the
    # `AWSServiceRoleForAmazonEKSNodegroup` service-linked role to create,
    # update, and delete warm pool resources.
    member warm_pool_config : AWS::EKS::WarmPoolConfig, "warmPoolConfig"

    define_shape_methods
  end

  # An object representing the health status of the node group.
  class NodegroupHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any issues that are associated with the node group.
    member issues : ::Array(AWS::EKS::Issue), "issues"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::NodegroupIssueCode, NodegroupIssueCode,
    {AutoScalingGroupNotFound, "AutoScalingGroupNotFound", ""},
    {AutoScalingGroupInvalidConfiguration, "AutoScalingGroupInvalidConfiguration", ""},
    {Ec2SecurityGroupNotFound, "Ec2SecurityGroupNotFound", ""},
    {Ec2SecurityGroupDeletionFailure, "Ec2SecurityGroupDeletionFailure", ""},
    {Ec2LaunchTemplateNotFound, "Ec2LaunchTemplateNotFound", ""},
    {Ec2LaunchTemplateVersionMismatch, "Ec2LaunchTemplateVersionMismatch", ""},
    {Ec2SubnetNotFound, "Ec2SubnetNotFound", ""},
    {Ec2SubnetInvalidConfiguration, "Ec2SubnetInvalidConfiguration", ""},
    {IamInstanceProfileNotFound, "IamInstanceProfileNotFound", ""},
    {Ec2SubnetMissingIpv6Assignment, "Ec2SubnetMissingIpv6Assignment", ""},
    {IamLimitExceeded, "IamLimitExceeded", ""},
    {IamNodeRoleNotFound, "IamNodeRoleNotFound", ""},
    {NodeCreationFailure, "NodeCreationFailure", ""},
    {AsgInstanceLaunchFailures, "AsgInstanceLaunchFailures", ""},
    {InstanceLimitExceeded, "InstanceLimitExceeded", ""},
    {InsufficientFreeAddresses, "InsufficientFreeAddresses", ""},
    {AccessDenied, "AccessDenied", ""},
    {InternalFailure, "InternalFailure", ""},
    {ClusterUnreachable, "ClusterUnreachable", ""},
    {AmiIdNotFound, "AmiIdNotFound", ""},
    {AutoScalingGroupOptInRequired, "AutoScalingGroupOptInRequired", ""},
    {AutoScalingGroupRateLimitExceeded, "AutoScalingGroupRateLimitExceeded", ""},
    {Ec2LaunchTemplateDeletionFailure, "Ec2LaunchTemplateDeletionFailure", ""},
    {Ec2LaunchTemplateInvalidConfiguration, "Ec2LaunchTemplateInvalidConfiguration", ""},
    {Ec2LaunchTemplateMaxLimitExceeded, "Ec2LaunchTemplateMaxLimitExceeded", ""},
    {Ec2SubnetListTooLong, "Ec2SubnetListTooLong", ""},
    {IamThrottling, "IamThrottling", ""},
    {NodeTerminationFailure, "NodeTerminationFailure", ""},
    {PodEvictionFailure, "PodEvictionFailure", ""},
    {SourceEc2LaunchTemplateNotFound, "SourceEc2LaunchTemplateNotFound", ""},
    {LimitExceeded, "LimitExceeded", ""},
    {Unknown, "Unknown", ""},
    {AutoScalingGroupInstanceRefreshActive, "AutoScalingGroupInstanceRefreshActive", ""},
    {KubernetesLabelInvalid, "KubernetesLabelInvalid", ""},
    {Ec2LaunchTemplateVersionMaxLimitExceeded, "Ec2LaunchTemplateVersionMaxLimitExceeded", ""},
    {Ec2InstanceTypeDoesNotExist, "Ec2InstanceTypeDoesNotExist", ""},
  )

  # An object representing the resources associated with the node group,
  # such as Auto Scaling groups and security groups for remote access.
  class NodegroupResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Auto Scaling groups associated with the node group.
    member auto_scaling_groups : ::Array(AWS::EKS::AutoScalingGroup), "autoScalingGroups"

    # The remote access security group associated with the node group. This
    # security group controls SSH access to the nodes.
    member remote_access_security_group : ::String, "remoteAccessSecurityGroup"

    define_shape_methods
  end

  # An object representing the scaling configuration details for the Auto
  # Scaling group that is associated with your node group. When creating a
  # node group, you must specify all or none of the properties. When
  # updating a node group, you can specify any or none of the properties.
  class NodegroupScalingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The minimum number of nodes that the managed node group can scale in
    # to.
    member min_size : ::Int32, "minSize"

    # The maximum number of nodes that the managed node group can scale out
    # to. For information about the maximum number that you can specify, see
    # [Amazon EKS service
    # quotas](https://docs.aws.amazon.com/eks/latest/userguide/service-quotas.html)
    # in the *Amazon EKS User Guide*.
    member max_size : ::Int32, "maxSize"

    # The current number of nodes that the managed node group should
    # maintain.
    #
    # **Important:**
    #
    # If you use the Kubernetes [Cluster
    # Autoscaler](https://github.com/kubernetes/autoscaler#kubernetes-autoscaler),
    # you shouldn't change the `desiredSize` value directly, as this can
    # cause the Cluster Autoscaler to suddenly scale up or scale down.
    #
    # Whenever this parameter changes, the number of worker nodes in the
    # node group is updated to the specified size. If this parameter is
    # given a value that is smaller than the current number of running
    # worker nodes, the necessary number of worker nodes are terminated to
    # match the given value.
    #
    # When using CloudFormation, no action occurs if you remove this
    # parameter from your CFN template.
    #
    # This parameter can be different from `minSize` in some cases, such as
    # when starting with extra hosts for testing. This parameter can also be
    # different when you want to start with an estimated number of needed
    # hosts, but let the Cluster Autoscaler reduce the number if there are
    # too many. When the Cluster Autoscaler is used, the `desiredSize`
    # parameter is altered by the Cluster Autoscaler (but can be out-of-date
    # for short periods of time). the Cluster Autoscaler doesn't scale a
    # managed node group lower than `minSize` or higher than `maxSize`.
    member desired_size : ::Int32, "desiredSize"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::NodegroupStatus, NodegroupStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Degraded, "DEGRADED", ""},
  )

  # The node group update configuration. An Amazon EKS managed node group
  # updates by replacing nodes with new nodes of newer AMI versions in
  # parallel. You choose the *maximum unavailable* and the *update
  # strategy*.
  class NodegroupUpdateConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of nodes unavailable at once during a version
    # update. Nodes are updated in parallel. This value or
    # `maxUnavailablePercentage` is required to have a value.The maximum
    # number is 100.
    member max_unavailable : ::Int32, "maxUnavailable"

    # The maximum percentage of nodes unavailable during a version update.
    # This percentage of nodes are updated in parallel, up to 100 nodes at
    # once. This value or `maxUnavailable` is required to have a value.
    member max_unavailable_percentage : ::Int32, "maxUnavailablePercentage"

    # The configuration for the behavior to follow during a node group
    # version update of this managed node group. You choose between two
    # possible strategies for replacing nodes during an
    # [`UpdateNodegroupVersion`](https://docs.aws.amazon.com/eks/latest/APIReference/API_UpdateNodegroupVersion.html)
    # action.
    #
    # An Amazon EKS managed node group updates by replacing nodes with new
    # nodes of newer AMI versions in parallel. The *update strategy* changes
    # the managed node update behavior of the managed node group for each
    # quantity. The *default* strategy has guardrails to protect you from
    # misconfiguration and launches the new instances first, before
    # terminating the old instances. The *minimal* strategy removes the
    # guardrails and terminates the old instances before launching the new
    # instances. This minimal strategy is useful in scenarios where you are
    # constrained to resources or costs (for example, with hardware
    # accelerators such as GPUs).
    member update_strategy : (AWS::EKS::NodegroupUpdateStrategies | ::String), "updateStrategy", converter: AWS::EKS::Converters::NodegroupUpdateStrategies

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::NodegroupUpdateStrategies, NodegroupUpdateStrategies,
    {Default, "DEFAULT", ""},
    {Minimal, "MINIMAL", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A service resource associated with the request could not be found.
    # Clients should not retry such requests.
    member message : ::String, "message"

    define_shape_methods
  end

  # A service resource associated with the request could not be found.
  # Clients should not retry such requests.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An object representing the [OpenID Connect](https://openid.net/connect/)
  # (OIDC) identity provider information for the cluster.
  class OIDC
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The issuer URL for the OIDC identity provider.
    member issuer : ::String, "issuer"

    define_shape_methods
  end

  # An object representing the configuration for an OpenID Connect (OIDC)
  # identity provider.
  class OidcIdentityProviderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the configuration.
    member identity_provider_config_name : ::String, "identityProviderConfigName"

    # The ARN of the configuration.
    member identity_provider_config_arn : ::String, "identityProviderConfigArn"

    # The name of your cluster.
    member cluster_name : ::String, "clusterName"

    # The URL of the OIDC identity provider that allows the API server to
    # discover public signing keys for verifying tokens.
    member issuer_url : ::String, "issuerUrl"

    # This is also known as *audience*. The ID of the client application
    # that makes authentication requests to the OIDC identity provider.
    member client_id : ::String, "clientId"

    # The JSON Web token (JWT) claim that is used as the username.
    member username_claim : ::String, "usernameClaim"

    # The prefix that is prepended to username claims to prevent clashes
    # with existing names. The prefix can't contain `system:`
    member username_prefix : ::String, "usernamePrefix"

    # The JSON web token (JWT) claim that the provider uses to return your
    # groups.
    member groups_claim : ::String, "groupsClaim"

    # The prefix that is prepended to group claims to prevent clashes with
    # existing names (such as `system:` groups). For example, the
    # value`oidc:` creates group names like `oidc:engineering` and
    # `oidc:infra`. The prefix can't contain `system:`
    member groups_prefix : ::String, "groupsPrefix"

    # The key-value pairs that describe required claims in the identity
    # token. If set, each claim is verified to be present in the token with
    # a matching value.
    member required_claims : ::Hash(::String, ::String), "requiredClaims"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    # The status of the OIDC identity provider.
    member status : (AWS::EKS::ConfigStatus | ::String), "status", converter: AWS::EKS::Converters::ConfigStatus

    define_shape_methods
  end

  # An object representing an OpenID Connect (OIDC) configuration. Before
  # associating an OIDC identity provider to your cluster, review the
  # considerations in [Authenticating users for your cluster from an OIDC
  # identity
  # provider](https://docs.aws.amazon.com/eks/latest/userguide/authenticate-oidc-identity-provider.html)
  # in the *Amazon EKS User Guide*.
  class OidcIdentityProviderConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the OIDC provider configuration.
    member identity_provider_config_name : ::String, "identityProviderConfigName", required: true

    # **Required.**
    # The URL of the OIDC identity provider that allows the API server to
    # discover public signing keys for verifying tokens. The URL must begin
    # with `https://` and should correspond to the `iss` claim in the
    # provider's OIDC ID tokens. Based on the OIDC standard, path components
    # are allowed but query parameters are not. Typically the URL consists
    # of only a hostname, like `https://server.example.org` or
    # `https://example.com`. This URL should point to the level below
    # `.well-known/openid-configuration` and must be publicly accessible
    # over the internet.
    member issuer_url : ::String, "issuerUrl", required: true

    # **Required.**
    # This is also known as *audience*. The ID for the client application
    # that makes authentication requests to the OIDC identity provider.
    member client_id : ::String, "clientId", required: true

    # The JSON Web Token (JWT) claim to use as the username. The default is
    # `sub`, which is expected to be a unique identifier of the end user.
    # You can choose other claims, such as `email` or `name`, depending on
    # the OIDC identity provider. Claims other than `email` are prefixed
    # with the issuer URL to prevent naming clashes with other plug-ins.
    member username_claim : ::String, "usernameClaim"

    # The prefix that is prepended to username claims to prevent clashes
    # with existing names. If you do not provide this field, and `username`
    # is a value other than `email`, the prefix defaults to `issuerurl#`.
    # You can use the value `-` to disable all prefixing.
    member username_prefix : ::String, "usernamePrefix"

    # The JWT claim that the provider uses to return your groups.
    member groups_claim : ::String, "groupsClaim"

    # The prefix that is prepended to group claims to prevent clashes with
    # existing names (such as `system:` groups). For example, the
    # value`oidc:` will create group names like `oidc:engineering` and
    # `oidc:infra`.
    member groups_prefix : ::String, "groupsPrefix"

    # The key value pairs that describe required claims in the identity
    # token. If set, each claim is verified to be present in the token with
    # a matching value. For the maximum number of claims that you can
    # require, see [Amazon EKS service
    # quotas](https://docs.aws.amazon.com/eks/latest/userguide/service-quotas.html)
    # in the *Amazon EKS User Guide*.
    member required_claims : ::Hash(::String, ::String), "requiredClaims"

    define_shape_methods
  end

  # The configuration of your local Amazon EKS cluster on an Amazon Web
  # Services Outpost. Before creating a cluster on an Outpost, review
  # [Creating a local cluster on an
  # Outpost](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-local-cluster-create.html)
  # in the *Amazon EKS User Guide*. This API isn't available for Amazon EKS
  # clusters on the Amazon Web Services cloud.
  class OutpostConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Outpost that you want to use for your local Amazon EKS
    # cluster on Outposts. Only a single Outpost ARN is supported.
    member outpost_arns : ::Array(::String), "outpostArns", required: true

    # **Required.**
    # The Amazon EC2 instance type for the Kubernetes control plane
    # instances of your local Amazon EKS cluster on Amazon Web Services
    # Outposts. This instance type applies to all control plane instances
    # and cannot be changed after cluster creation.
    #
    # For more information, see [Capacity
    # considerations](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-capacity-considerations.html)
    # in the *Amazon EKS User Guide*.
    member control_plane_instance_type : ::String, "controlPlaneInstanceType", required: true

    # An object representing the placement configuration for all the control
    # plane instances of your local Amazon EKS cluster on an Amazon Web
    # Services Outpost. For more information, see [Capacity
    # considerations](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-capacity-considerations.html)
    # in the *Amazon EKS User Guide*.
    member control_plane_placement : AWS::EKS::ControlPlanePlacementRequest, "controlPlanePlacement"

    # The Amazon EC2 instance type for etcd instances of your local Amazon
    # EKS cluster on Amazon Web Services Outposts. This instance type
    # applies to all etcd instances and cannot be changed after cluster
    # creation.
    member etcd_instance_type : ::String, "etcdInstanceType"

    # An object representing the placement configuration for the etcd
    # instances of your local Amazon EKS cluster on an Amazon Web Services
    # Outpost. For more information, see [Capacity
    # considerations](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-capacity-considerations.html)
    # in the *Amazon EKS User Guide*.
    member etcd_placement : AWS::EKS::EtcdPlacementRequest, "etcdPlacement"

    define_shape_methods
  end

  # An object representing the configuration of your local Amazon EKS
  # cluster on an Amazon Web Services Outpost. This API isn't available for
  # Amazon EKS clusters on the Amazon Web Services cloud.
  class OutpostConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Outpost that you specified for use with your local
    # Amazon EKS cluster on Outposts.
    member outpost_arns : ::Array(::String), "outpostArns", required: true

    # **Required.**
    # The Amazon EC2 instance type for the Kubernetes control plane
    # instances of your local Amazon EKS cluster on Amazon Web Services
    # Outposts. The instance type is the same for all control plane
    # instances.
    member control_plane_instance_type : ::String, "controlPlaneInstanceType", required: true

    # An object representing the placement configuration for all the control
    # plane instances of your local Amazon EKS cluster on an Amazon Web
    # Services Outpost. For more information, see [Capacity
    # considerations](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-capacity-considerations.html)
    # in the *Amazon EKS User Guide*.
    member control_plane_placement : AWS::EKS::ControlPlanePlacementResponse, "controlPlanePlacement"

    # The Amazon EC2 instance type for etcd instances of your local Amazon
    # EKS cluster on Amazon Web Services Outposts. The instance type is the
    # same for all etcd instances.
    member etcd_instance_type : ::String, "etcdInstanceType"

    # An object representing the placement configuration for the etcd
    # instances of your local Amazon EKS cluster on an Amazon Web Services
    # Outpost. For more information, see [Capacity
    # considerations](https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-capacity-considerations.html)
    # in the *Amazon EKS User Guide*.
    member etcd_placement : AWS::EKS::EtcdPlacementResponse, "etcdPlacement"

    define_shape_methods
  end

  # The pod garbage collection controller configuration for the Kubernetes
  # controller manager.
  class PodGcControllerConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of terminated pods that can exist before the garbage
    # collector starts deleting them.
    member terminated_pod_gc_threshold : ::Int32, "terminatedPodGcThreshold"

    define_shape_methods
  end

  # The pod garbage collection controller configuration for the Kubernetes
  # controller manager.
  class PodGcControllerConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of terminated pods that can exist before the garbage
    # collector starts deleting them.
    member terminated_pod_gc_threshold : ::Int32, "terminatedPodGcThreshold"

    define_shape_methods
  end

  # The pod garbage collection controller version configuration.
  class PodGcControllerVersionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The terminated pod garbage collection threshold configuration with
    # default value and constraints.
    member terminated_pod_gc_threshold : AWS::EKS::IntegerParameterConfig, "terminatedPodGcThreshold"

    define_shape_methods
  end

  # Amazon EKS Pod Identity associations provide the ability to manage
  # credentials for your applications, similar to the way that Amazon EC2
  # instance profiles provide credentials to Amazon EC2 instances.
  class PodIdentityAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the cluster that the association is in.
    member cluster_name : ::String, "clusterName"

    # The name of the Kubernetes namespace inside the cluster to create the
    # association in. The service account and the Pods that use the service
    # account must be in this namespace.
    member namespace : ::String, "namespace"

    # The name of the Kubernetes service account inside the cluster to
    # associate the IAM credentials with.
    member service_account : ::String, "serviceAccount"

    # The Amazon Resource Name (ARN) of the IAM role to associate with the
    # service account. The EKS Pod Identity agent manages credentials to
    # assume this role for applications in the containers in the Pods that
    # use this service account.
    member role_arn : ::String, "roleArn"

    # The Amazon Resource Name (ARN) of the association.
    member association_arn : ::String, "associationArn"

    # The ID of the association.
    member association_id : ::String, "associationId"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource – 50
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length – 128 Unicode characters in UTF-8
    # - Maximum value length – 256 Unicode characters in UTF-8
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case-sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for either keys or values as it is reserved for
    #   Amazon Web Services use. You cannot edit or delete tag keys or
    #   values with this prefix. Tags with this prefix do not count against
    #   your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    # The timestamp that the association was created at.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The most recent timestamp that the association was modified at.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # If defined, the EKS Pod Identity association is owned by an Amazon EKS
    # add-on.
    member owner_arn : ::String, "ownerArn"

    # The state of the automatic sessions tags. The value of *true* disables
    # these tags.
    #
    # EKS Pod Identity adds a pre-defined set of session tags when it
    # assumes the role. You can use these tags to author a single role that
    # can work across resources by allowing access to Amazon Web Services
    # resources based on matching tags. By default, EKS Pod Identity
    # attaches six tags, including tags for cluster name, namespace, and
    # service account name. For the list of tags added by EKS Pod Identity,
    # see [List of session tags added by EKS Pod
    # Identity](https://docs.aws.amazon.com/eks/latest/userguide/pod-id-abac.html#pod-id-abac-tags)
    # in the *Amazon EKS User Guide*.
    member disable_session_tags : ::Bool, "disableSessionTags"

    # The Amazon Resource Name (ARN) of the target IAM role to associate
    # with the service account. This role is assumed by using the EKS Pod
    # Identity association role, then the credentials for this role are
    # injected into the Pod.
    member target_role_arn : ::String, "targetRoleArn"

    # The unique identifier for this EKS Pod Identity association for a
    # target IAM role. You put this value in the trust policy of the target
    # role, in a `Condition` to match the `sts.ExternalId`. This ensures
    # that the target role can only be assumed by this association. This
    # prevents the *confused deputy problem*. For more information about the
    # confused deputy problem, see [The confused deputy
    # problem](https://docs.aws.amazon.com/IAM/latest/UserGuide/confused-deputy.html)
    # in the *IAM User Guide*.
    #
    # If you want to use the same target role with multiple associations or
    # other roles, use independent statements in the trust policy to allow
    # `sts:AssumeRole` access from each role.
    member external_id : ::String, "externalId"

    # An optional IAM policy in JSON format (as an escaped string) that
    # applies additional restrictions to this pod identity association
    # beyond the IAM policies attached to the IAM role. This policy is
    # applied as the intersection of the role's policies and this policy,
    # allowing you to reduce the permissions that applications in the pods
    # can use. Use this policy to enforce least privilege access while still
    # leveraging a shared IAM role across multiple applications.
    member policy : ::String, "policy"

    # The workload identity configuration of the association. This object is
    # absent if workload identity was never configured for the association.
    # It shows the stored configuration. After a change, workloads that are
    # already running might use the previous configuration until their
    # current session expires.
    member workload_identity_config : AWS::EKS::WorkloadIdentityConfigResponse, "workloadIdentityConfig"

    define_shape_methods
  end

  # The summarized description of the association.
  #
  # Each summary is simplified by removing these fields compared to the full
  # [`PodIdentityAssociation`](https://docs.aws.amazon.com/eks/latest/APIReference/API_PodIdentityAssociation.html):
  #
  # - The IAM role: `roleArn`
  # - The timestamp that the association was created at: `createdAt`
  # - The most recent timestamp that the association was modified at:.
  #   `modifiedAt`
  # - The tags on the association: `tags`
  class PodIdentityAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the cluster that the association is in.
    member cluster_name : ::String, "clusterName"

    # The name of the Kubernetes namespace inside the cluster to create the
    # association in. The service account and the Pods that use the service
    # account must be in this namespace.
    member namespace : ::String, "namespace"

    # The name of the Kubernetes service account inside the cluster to
    # associate the IAM credentials with.
    member service_account : ::String, "serviceAccount"

    # The Amazon Resource Name (ARN) of the association.
    member association_arn : ::String, "associationArn"

    # The ID of the association.
    member association_id : ::String, "associationId"

    # If defined, the association is owned by an Amazon EKS add-on.
    member owner_arn : ::String, "ownerArn"

    define_shape_methods
  end

  # Constraints for a port range parameter.
  class PortRangeConstraints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The constraints for the minimum port value.
    member min_port : AWS::EKS::IntegerRangeConstraint, "minPort"

    # The constraints for the maximum port value.
    member max_port : AWS::EKS::IntegerRangeConstraint, "maxPort"

    define_shape_methods
  end

  # A port range parameter configuration with default value and constraints.
  class PortRangeParameterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default port range value.
    member default_value : AWS::EKS::ServiceNodePortRange, "defaultValue"

    # The constraints for the port range parameter.
    member constraints : AWS::EKS::PortRangeConstraints, "constraints"

    define_shape_methods
  end

  # Identifies the Key Management Service (KMS) key used to encrypt the
  # secrets.
  class Provider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon Resource Name (ARN) or alias of the KMS key. The KMS key must
    # be symmetric and created in the same Amazon Web Services Region as the
    # cluster. If the KMS key was created in a different account, the [IAM
    # principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_terms-and-concepts.html)
    # must have access to the KMS key. For more information, see [Allowing
    # users in other accounts to use a KMS
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-modifying-external-accounts.html)
    # in the *Key Management Service Developer Guide*.
    member key_arn : ::String, "keyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::ProvisionedControlPlaneTier, ProvisionedControlPlaneTier,
    {Standard, "standard", ""},
    {TierXl, "tier-xl", ""},
    {Tier2Xl, "tier-2xl", ""},
    {Tier4Xl, "tier-4xl", ""},
    {Tier8Xl, "tier-8xl", ""},
  )

  class RegisterClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for this cluster in your Amazon Web Services Region.
    member name : ::String, "name", required: true

    # **Required.**
    # The configuration settings required to connect the Kubernetes cluster
    # to the Amazon EKS control plane.
    member connector_config : AWS::EKS::ConnectorConfigRequest, "connectorConfig", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RegisterClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cluster : AWS::EKS::Cluster, "cluster"

    define_shape_methods
  end

  # An object representing the remote access configuration for the managed
  # node group.
  class RemoteAccessConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon EC2 SSH key name that provides access for SSH communication
    # with the nodes in the managed node group. For more information, see
    # [Amazon EC2 key pairs and Linux
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-key-pairs.html)
    # in the *Amazon Elastic Compute Cloud User Guide for Linux Instances*.
    # For Windows, an Amazon EC2 SSH key is used to obtain the RDP password.
    # For more information, see [Amazon EC2 key pairs and Windows
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/ec2-key-pairs.html)
    # in the *Amazon Elastic Compute Cloud User Guide for Windows
    # Instances*.
    member ec2_ssh_key : ::String, "ec2SshKey"

    # The security group IDs that are allowed SSH access (port 22) to the
    # nodes. For Windows, the port is 3389. If you specify an Amazon EC2 SSH
    # key but don't specify a source security group when you create a
    # managed node group, then the port on the nodes is opened to the
    # internet (`0.0.0.0/0`). For more information, see [Security Groups for
    # Your
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_SecurityGroups.html)
    # in the *Amazon Virtual Private Cloud User Guide*.
    member source_security_groups : ::Array(::String), "sourceSecurityGroups"

    define_shape_methods
  end

  # The configuration in the cluster for EKS Hybrid Nodes. You can add,
  # change, or remove this configuration after the cluster is created.
  class RemoteNetworkConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of network CIDRs that can contain hybrid nodes.
    #
    # These CIDR blocks define the expected IP address range of the hybrid
    # nodes that join the cluster. These blocks are typically determined by
    # your network administrator.
    #
    # Enter one or more IPv4 CIDR blocks in decimal dotted-quad notation
    # (for example, `10.2.0.0/16`).
    #
    # It must satisfy the following requirements:
    #
    # - Each block must be within an `IPv4` RFC-1918 network range. Minimum
    #   allowed size is /32, maximum allowed size is /8. Publicly-routable
    #   addresses aren't supported.
    # - Each block cannot overlap with the range of the VPC CIDR blocks for
    #   your EKS resources, or the block of the Kubernetes service IP range.
    # - Each block must have a route to the VPC that uses the VPC CIDR
    #   blocks, not public IPs or Elastic IPs. There are many options
    #   including Transit Gateway, Site-to-Site VPN, or Direct Connect.
    # - Each host must allow outbound connection to the EKS cluster control
    #   plane on TCP ports `443` and `10250`.
    # - Each host must allow inbound connection from the EKS cluster control
    #   plane on TCP port 10250 for logs, exec and port-forward operations.
    # - Each host must allow TCP and UDP network connectivity to and from
    #   other hosts that are running `CoreDNS` on UDP port `53` for service
    #   and pod DNS names.
    member remote_node_networks : ::Array(AWS::EKS::RemoteNodeNetwork), "remoteNodeNetworks"

    # The list of network CIDRs that can contain pods that run Kubernetes
    # webhooks on hybrid nodes.
    #
    # These CIDR blocks are determined by configuring your Container Network
    # Interface (CNI) plugin. We recommend the Calico CNI or Cilium CNI.
    # Note that the Amazon VPC CNI plugin for Kubernetes isn't available for
    # on-premises and edge locations.
    #
    # Enter one or more IPv4 CIDR blocks in decimal dotted-quad notation
    # (for example, `10.2.0.0/16`).
    #
    # It must satisfy the following requirements:
    #
    # - Each block must be within an `IPv4` RFC-1918 network range. Minimum
    #   allowed size is /32, maximum allowed size is /8. Publicly-routable
    #   addresses aren't supported.
    # - Each block cannot overlap with the range of the VPC CIDR blocks for
    #   your EKS resources, or the block of the Kubernetes service IP range.
    member remote_pod_networks : ::Array(AWS::EKS::RemotePodNetwork), "remotePodNetworks"

    define_shape_methods
  end

  # The configuration in the cluster for EKS Hybrid Nodes. You can add,
  # change, or remove this configuration after the cluster is created.
  class RemoteNetworkConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of network CIDRs that can contain hybrid nodes.
    member remote_node_networks : ::Array(AWS::EKS::RemoteNodeNetwork), "remoteNodeNetworks"

    # The list of network CIDRs that can contain pods that run Kubernetes
    # webhooks on hybrid nodes.
    member remote_pod_networks : ::Array(AWS::EKS::RemotePodNetwork), "remotePodNetworks"

    define_shape_methods
  end

  # A network CIDR that can contain hybrid nodes.
  #
  # These CIDR blocks define the expected IP address range of the hybrid
  # nodes that join the cluster. These blocks are typically determined by
  # your network administrator.
  #
  # Enter one or more IPv4 CIDR blocks in decimal dotted-quad notation (for
  # example, `10.2.0.0/16`).
  #
  # It must satisfy the following requirements:
  #
  # - Each block must be within an `IPv4` RFC-1918 network range. Minimum
  #   allowed size is /32, maximum allowed size is /8. Publicly-routable
  #   addresses aren't supported.
  # - Each block cannot overlap with the range of the VPC CIDR blocks for
  #   your EKS resources, or the block of the Kubernetes service IP range.
  # - Each block must have a route to the VPC that uses the VPC CIDR blocks,
  #   not public IPs or Elastic IPs. There are many options including
  #   Transit Gateway, Site-to-Site VPN, or Direct Connect.
  # - Each host must allow outbound connection to the EKS cluster control
  #   plane on TCP ports `443` and `10250`.
  # - Each host must allow inbound connection from the EKS cluster control
  #   plane on TCP port 10250 for logs, exec and port-forward operations.
  # - Each host must allow TCP and UDP network connectivity to and from
  #   other hosts that are running `CoreDNS` on UDP port `53` for service
  #   and pod DNS names.
  class RemoteNodeNetwork
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A network CIDR that can contain hybrid nodes.
    #
    # These CIDR blocks define the expected IP address range of the hybrid
    # nodes that join the cluster. These blocks are typically determined by
    # your network administrator.
    #
    # Enter one or more IPv4 CIDR blocks in decimal dotted-quad notation
    # (for example, `10.2.0.0/16`).
    #
    # It must satisfy the following requirements:
    #
    # - Each block must be within an `IPv4` RFC-1918 network range. Minimum
    #   allowed size is /32, maximum allowed size is /8. Publicly-routable
    #   addresses aren't supported.
    # - Each block cannot overlap with the range of the VPC CIDR blocks for
    #   your EKS resources, or the block of the Kubernetes service IP range.
    # - Each block must have a route to the VPC that uses the VPC CIDR
    #   blocks, not public IPs or Elastic IPs. There are many options
    #   including Transit Gateway, Site-to-Site VPN, or Direct Connect.
    # - Each host must allow outbound connection to the EKS cluster control
    #   plane on TCP ports `443` and `10250`.
    # - Each host must allow inbound connection from the EKS cluster control
    #   plane on TCP port 10250 for logs, exec and port-forward operations.
    # - Each host must allow TCP and UDP network connectivity to and from
    #   other hosts that are running `CoreDNS` on UDP port `53` for service
    #   and pod DNS names.
    member cidrs : ::Array(::String), "cidrs"

    define_shape_methods
  end

  # A network CIDR that can contain pods that run Kubernetes webhooks on
  # hybrid nodes.
  #
  # These CIDR blocks are determined by configuring your Container Network
  # Interface (CNI) plugin. We recommend the Calico CNI or Cilium CNI. Note
  # that the Amazon VPC CNI plugin for Kubernetes isn't available for
  # on-premises and edge locations.
  #
  # Enter one or more IPv4 CIDR blocks in decimal dotted-quad notation (for
  # example, `10.2.0.0/16`).
  #
  # It must satisfy the following requirements:
  #
  # - Each block must be within an `IPv4` RFC-1918 network range. Minimum
  #   allowed size is /32, maximum allowed size is /8. Publicly-routable
  #   addresses aren't supported.
  # - Each block cannot overlap with the range of the VPC CIDR blocks for
  #   your EKS resources, or the block of the Kubernetes service IP range.
  class RemotePodNetwork
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A network CIDR that can contain pods that run Kubernetes webhooks on
    # hybrid nodes.
    #
    # These CIDR blocks are determined by configuring your Container Network
    # Interface (CNI) plugin. We recommend the Calico CNI or Cilium CNI.
    # Note that the Amazon VPC CNI plugin for Kubernetes isn't available for
    # on-premises and edge locations.
    #
    # Enter one or more IPv4 CIDR blocks in decimal dotted-quad notation
    # (for example, `10.2.0.0/16`).
    #
    # It must satisfy the following requirements:
    #
    # - Each block must be within an `IPv4` RFC-1918 network range. Minimum
    #   allowed size is /32, maximum allowed size is /8. Publicly-routable
    #   addresses aren't supported.
    # - Each block cannot overlap with the range of the VPC CIDR blocks for
    #   your EKS resources, or the block of the Kubernetes service IP range.
    member cidrs : ::Array(::String), "cidrs"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::RepairAction, RepairAction,
    {Replace, "Replace", ""},
    {Reboot, "Reboot", ""},
    {NoAction, "NoAction", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EKS::ResolveConflicts, ResolveConflicts,
    {Overwrite, "OVERWRITE", ""},
    {None, "NONE", ""},
    {Preserve, "PRESERVE", ""},
  )

  # Constraints for resource weight entries.
  class ResourceConstraints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The allowed values for resource names.
    member name : AWS::EKS::AllowedValuesConstraint, "name"

    # The allowed range for resource weight values.
    member weight : AWS::EKS::IntegerRangeConstraint, "weight"

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EKS cluster associated with the exception.
    member cluster_name : ::String, "clusterName"

    # The Amazon EKS managed node group associated with the exception.
    member nodegroup_name : ::String, "nodegroupName"

    # The specified add-on name is in use.
    member addon_name : ::String, "addonName"

    # The Amazon EKS message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource is in use.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EKS cluster associated with the exception.
    member cluster_name : ::String, "clusterName"

    # The Amazon EKS managed node group associated with the exception.
    member nodegroup_name : ::String, "nodegroupName"

    # The Amazon EKS subscription ID with the exception.
    member subscription_id : ::String, "subscriptionId"

    # The Amazon EKS message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You have encountered a service limit on the specified resource.
  class ResourceLimitExceededException < ServiceError
    json_error ResourceLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EKS cluster associated with the exception.
    member cluster_name : ::String, "clusterName"

    # The Amazon EKS managed node group associated with the exception.
    member nodegroup_name : ::String, "nodegroupName"

    # The Fargate profile associated with the exception.
    member fargate_profile_name : ::String, "fargateProfileName"

    # The Amazon EKS add-on name associated with the exception.
    member addon_name : ::String, "addonName"

    # The Amazon EKS subscription ID with the exception.
    member subscription_id : ::String, "subscriptionId"

    # The Amazon EKS message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource could not be found. You can view your available
  # clusters with `ListClusters`. You can view your available managed node
  # groups with `ListNodegroups`. Amazon EKS clusters and node groups are
  # Amazon Web Services Region specific.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ResourcePropagationDelayExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Required resources (such as service-linked roles) were created and are
    # still propagating. Retry later.
    member message : ::String, "message"

    define_shape_methods
  end

  # Required resources (such as service-linked roles) were created and are
  # still propagating. Retry later.
  class ResourcePropagationDelayException < ServiceError
    json_error ResourcePropagationDelayExceptionPayload, message: message, message_key: "message"
  end

  # A resource weight entry for the scheduler scoring strategy.
  class ResourceWeight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the resource (for example, `cpu` or `memory`).
    member name : ::String, "name"

    # The weight assigned to the resource for scoring. Must be between 1 and
    # 100.
    member weight : ::Int32, "weight"

    define_shape_methods
  end

  # The rollback configuration for the cluster version rollback.
  class RollbackConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The length of time in minutes to wait before cancelling the update.
    # Timeout is a minimum-bound property, meaning the timeout occurs no
    # sooner than the time you specify, but can occur shortly thereafter.
    # This value can be between 120 (2 hours) and 10080 (7 days). Default:
    # `720` (12 hours) if not specified.
    member timeout_minutes : ::Int32, "timeoutMinutes"

    define_shape_methods
  end

  # The scoring strategy configuration for the NodeResourcesFit scheduler
  # plugin.
  class ScoringStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The scoring strategy type. Valid values are `LeastAllocated` or
    # `MostAllocated`.
    member type_ : (AWS::EKS::ScoringStrategyType | ::String), "type", converter: AWS::EKS::Converters::ScoringStrategyType

    # The resource weights used for scoring nodes.
    member resources : ::Array(AWS::EKS::ResourceWeight), "resources"

    define_shape_methods
  end

  # The scoring strategy configuration with default value and constraints.
  class ScoringStrategyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default scoring strategy.
    member default_value : AWS::EKS::ScoringStrategy, "defaultValue"

    # The constraints for the scoring strategy.
    member constraints : AWS::EKS::ScoringStrategyConstraints, "constraints"

    define_shape_methods
  end

  # Constraints for the scoring strategy configuration.
  class ScoringStrategyConstraints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The allowed values for the scoring strategy type.
    member scoring_strategy : AWS::EKS::AllowedValuesConstraint, "scoringStrategy"

    # The constraints for resource weights.
    member resources : AWS::EKS::ResourceConstraints, "resources"

    define_shape_methods
  end

  # The scoring strategy type for the NodeResourcesFit scheduler plugin.
  ::AWS::Core.define_aws_enum(::AWS::EKS::ScoringStrategyType, ScoringStrategyType,
    {LeastAllocated, "LeastAllocated", ""},
    {MostAllocated, "MostAllocated", ""},
  )

  struct ServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EKS cluster associated with the exception.
    member cluster_name : ::String, "clusterName"

    # The Amazon EKS managed node group associated with the exception.
    member nodegroup_name : ::String, "nodegroupName"

    # The Amazon EKS add-on name associated with the exception.
    member addon_name : ::String, "addonName"

    # The Amazon EKS subscription ID with the exception.
    member subscription_id : ::String, "subscriptionId"

    # These errors are usually caused by a server-side issue.
    member message : ::String, "message"

    define_shape_methods
  end

  # These errors are usually caused by a server-side issue.
  class ServerException < ServiceError
    json_error ServerExceptionPayload, message: message, message_key: "message"
  end

  # The port range for Kubernetes NodePort services.
  class ServiceNodePortRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The minimum port number in the range.
    member min_port : ::Int32, "minPort", default: 0

    # The maximum port number in the range.
    member max_port : ::Int32, "maxPort", default: 0

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request has failed due to a temporary failure of the server.
    member message : ::String, "message"

    define_shape_methods
  end

  # The service is unavailable. Back off and retry the operation.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::SpreadLevel, SpreadLevel,
    {Host, "host", ""},
    {Rack, "rack", ""},
  )

  # An IAM Identity CenterIAM; Identity Center identity (user or group) that
  # can be assigned permissions in a capability.
  class SsoIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the IAM Identity CenterIAM; Identity Center
    # user or group.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of identity. Valid values are `SSO_USER` or `SSO_GROUP`.
    member type_ : (AWS::EKS::SsoIdentityType | ::String), "type", converter: AWS::EKS::Converters::SsoIdentityType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::SsoIdentityType, SsoIdentityType,
    {SsoUser, "SSO_USER", ""},
    {SsoGroup, "SSO_GROUP", ""},
  )

  class StartInsightsRefreshRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cluster for the refresh insights operation.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    define_shape_methods
  end

  class StartInsightsRefreshResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message associated with the insights refresh operation.
    member message : ::String, "message"

    # The current status of the insights refresh operation.
    member status : (AWS::EKS::InsightsRefreshStatus | ::String), "status", converter: AWS::EKS::Converters::InsightsRefreshStatus

    define_shape_methods
  end

  # Request to update the configuration of the storage capability of your
  # EKS Auto Mode cluster. For example, enable the capability. For more
  # information, see EKS Auto Mode block storage capability in the *Amazon
  # EKS User Guide*.
  class StorageConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Request to configure EBS Block Storage settings for your EKS Auto Mode
    # cluster.
    member block_storage : AWS::EKS::BlockStorage, "blockStorage"

    define_shape_methods
  end

  # Indicates the status of the request to update the block storage
  # capability of your EKS Auto Mode cluster.
  class StorageConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the current configuration of the block storage capability on
    # your EKS Auto Mode cluster. For example, if the capability is enabled
    # or disabled.
    member block_storage : AWS::EKS::BlockStorage, "blockStorage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::SupportType, SupportType,
    {Standard, "STANDARD", ""},
    {Extended, "EXTENDED", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to add tags to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Metadata that assists with categorization and organization. Each tag
    # consists of a key and an optional value. You define both. Tags don't
    # propagate to any other cluster or Amazon Web Services resources.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A property that allows a node to repel a `Pod`. For more information,
  # see [Node taints on managed node
  # groups](https://docs.aws.amazon.com/eks/latest/userguide/node-taints-managed-node-groups.html)
  # in the *Amazon EKS User Guide*.
  class Taint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key of the taint.
    member key : ::String, "key"

    # The value of the taint.
    member value : ::String, "value"

    # The effect of the taint.
    member effect : (AWS::EKS::TaintEffect | ::String), "effect", converter: AWS::EKS::Converters::TaintEffect

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::TaintEffect, TaintEffect,
    {NoSchedule, "NO_SCHEDULE", ""},
    {NoExecute, "NO_EXECUTE", ""},
    {PreferNoSchedule, "PREFER_NO_SCHEDULE", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EKS cluster associated with the exception.
    member cluster_name : ::String, "clusterName"

    member message : ::String, "message"

    define_shape_methods
  end

  # The request or operation couldn't be performed because a service is
  # throttling requests.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedAvailabilityZoneExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # At least one of your specified cluster subnets is in an Availability
    # Zone that does not support Amazon EKS. The exception output specifies
    # the supported Availability Zones for your account, from which you can
    # choose subnets for your cluster.
    member message : ::String, "message"

    # The Amazon EKS cluster associated with the exception.
    member cluster_name : ::String, "clusterName"

    # The Amazon EKS managed node group associated with the exception.
    member nodegroup_name : ::String, "nodegroupName"

    # The supported Availability Zones for your account. Choose subnets in
    # these Availability Zones for your cluster.
    member valid_zones : ::Array(::String), "validZones"

    define_shape_methods
  end

  # At least one of your specified cluster subnets is in an Availability
  # Zone that does not support Amazon EKS. The exception output specifies
  # the supported Availability Zones for your account, from which you can
  # choose subnets for your cluster.
  class UnsupportedAvailabilityZoneException < ServiceError
    json_error UnsupportedAvailabilityZoneExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to delete tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An object representing an asynchronous update.
  class Update
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A UUID that is used to track the update.
    member id : ::String, "id"

    # The current status of the update.
    member status : (AWS::EKS::UpdateStatus | ::String), "status", converter: AWS::EKS::Converters::UpdateStatus

    # The type of the update.
    #
    # A `PlatformVersionUpdate` is an update that Amazon EKS applies to the
    # platform version of your cluster. Amazon EKS starts these updates; you
    # don't request them. The update parameters contain the Kubernetes
    # version of the cluster (`Version`), the new platform version
    # (`PlatformVersion`), and the platform version before the update
    # (`PreviousPlatformVersion`).
    member type_ : (AWS::EKS::UpdateType | ::String), "type", converter: AWS::EKS::Converters::UpdateType

    # A key-value map that contains the parameters associated with the
    # update.
    member params : ::Array(AWS::EKS::UpdateParam), "params"

    # The Unix epoch timestamp at object creation.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Any errors associated with a `Failed` update.
    member errors : ::Array(AWS::EKS::ErrorDetail), "errors"

    # The latest cancellation information for the update. This field is
    # present only if any cancellation is attempted for the update.
    member cancellation : AWS::EKS::Cancellation, "cancellation"

    define_shape_methods
  end

  # The access configuration information for the cluster.
  class UpdateAccessConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The desired authentication mode for the cluster.
    member authentication_mode : (AWS::EKS::AuthenticationMode | ::String), "authenticationMode", converter: AWS::EKS::Converters::AuthenticationMode

    define_shape_methods
  end

  class UpdateAccessEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ARN of the IAM principal for the `AccessEntry`.
    member principal_arn : ::String, "principalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "principalArn"}

    # The value for `name` that you've specified for `kind: Group` as a
    # `subject` in a Kubernetes `RoleBinding` or `ClusterRoleBinding`
    # object. Amazon EKS doesn't confirm that the value for `name` exists in
    # any bindings on your cluster. You can specify one or more names.
    #
    # Kubernetes authorizes the `principalArn` of the access entry to access
    # any cluster objects that you've specified in a Kubernetes `Role` or
    # `ClusterRole` object that is also specified in a binding's `roleRef`.
    # For more information about creating Kubernetes `RoleBinding`,
    # `ClusterRoleBinding`, `Role`, or `ClusterRole` objects, see [Using
    # RBAC Authorization in the Kubernetes
    # documentation](https://kubernetes.io/docs/reference/access-authn-authz/rbac/).
    #
    # If you want Amazon EKS to authorize the `principalArn` (instead of, or
    # in addition to Kubernetes authorizing the `principalArn`), you can
    # associate one or more access policies to the access entry using
    # `AssociateAccessPolicy`. If you associate any access policies, the
    # `principalARN` has all permissions assigned in the associated access
    # policies and all permissions in any Kubernetes `Role` or `ClusterRole`
    # objects that the group names are bound to.
    member kubernetes_groups : ::Array(::String), "kubernetesGroups"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # The username to authenticate to Kubernetes with. We recommend not
    # specifying a username and letting Amazon EKS specify it for you. For
    # more information about the value Amazon EKS specifies for you, or
    # constraints before specifying your own username, see [Creating access
    # entries](https://docs.aws.amazon.com/eks/latest/userguide/access-entries.html#creating-access-entries)
    # in the *Amazon EKS User Guide*.
    member username : ::String, "username"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateAccessEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the IAM principal for the `AccessEntry`.
    member access_entry : AWS::EKS::AccessEntry, "accessEntry"

    define_shape_methods
  end

  # Configuration updates for an ACK (Amazon Web Services Controllers for
  # Kubernetes) capability. You only need to specify the fields that you
  # want to update.
  class UpdateAckConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether ACK controllers resolve resource references to
    # resources in a different Kubernetes namespace. Set this value to
    # `false` to require references to remain within the same namespace, or
    # `true` to allow cross-namespace references. If you omit this field,
    # the current value is unchanged.
    member enable_cross_namespace : ::Bool, "enableCrossNamespace"

    # An updated list of ACK service names whose controllers are turned off
    # for this capability. This list replaces the previous list instead of
    # merging with it, so specify the complete set of services that you want
    # turned off. If you omit this field, the previous list is unchanged. To
    # turn all services back on, specify an empty list.
    member disabled_services : ::Array(::String), "disabledServices"

    define_shape_methods
  end

  class UpdateAddonRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the add-on. The name must match one of the names returned
    # by
    # [`ListAddons`](https://docs.aws.amazon.com/eks/latest/APIReference/API_ListAddons.html).
    member addon_name : ::String, "addonName", ignore_serialize: true, required: true, http: {location: :label, wire: "addonName"}

    # The version of the add-on. The version must match one of the versions
    # returned by
    # [`DescribeAddonVersions`](https://docs.aws.amazon.com/eks/latest/APIReference/API_DescribeAddonVersions.html).
    member addon_version : ::String, "addonVersion"

    # The Amazon Resource Name (ARN) of an existing IAM role to bind to the
    # add-on's service account. The role must be assigned the IAM
    # permissions required by the add-on. If you don't specify an existing
    # IAM role, then the add-on uses the permissions assigned to the node
    # IAM role. For more information, see [Amazon EKS node IAM
    # role](https://docs.aws.amazon.com/eks/latest/userguide/create-node-role.html)
    # in the *Amazon EKS User Guide*.
    #
    # **Note:**
    #
    # To specify an existing IAM role, you must have an IAM OpenID Connect
    # (OIDC) provider created for your cluster. For more information, see
    # [Enabling IAM roles for service accounts on your
    # cluster](https://docs.aws.amazon.com/eks/latest/userguide/enable-iam-roles-for-service-accounts.html)
    # in the *Amazon EKS User Guide*.
    member service_account_role_arn : ::String, "serviceAccountRoleArn"

    # How to resolve field value conflicts for an Amazon EKS add-on if
    # you've changed a value from the Amazon EKS default value. Conflicts
    # are handled based on the option you choose:
    #
    # - **None** – Amazon EKS doesn't change the value. The update might
    #   fail.
    # - **Overwrite** – Amazon EKS overwrites the changed value back to
    #   the Amazon EKS default value.
    # - **Preserve** – Amazon EKS preserves the value. If you choose this
    #   option, we recommend that you test any field and value changes on a
    #   non-production cluster before updating the add-on on your production
    #   cluster.
    member resolve_conflicts : (AWS::EKS::ResolveConflicts | ::String), "resolveConflicts", converter: AWS::EKS::Converters::ResolveConflicts

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # The set of configuration values for the add-on that's created. The
    # values that you provide are validated against the schema returned by
    # `DescribeAddonConfiguration`.
    member configuration_values : ::String, "configurationValues"

    # An array of EKS Pod Identity associations to be updated. Each
    # association maps a Kubernetes service account to an IAM role. If this
    # value is left blank, no change. If an empty array is provided,
    # existing associations owned by the add-on are deleted.
    #
    # For more information, see [Attach an IAM Role to an Amazon EKS add-on
    # using EKS Pod
    # Identity](https://docs.aws.amazon.com/eks/latest/userguide/add-ons-iam.html)
    # in the *Amazon EKS User Guide*.
    member pod_identity_associations : ::Array(AWS::EKS::AddonPodIdentityAssociations), "podIdentityAssociations"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateAddonResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member update : AWS::EKS::Update, "update"

    define_shape_methods
  end

  # Configuration updates for an Argo CD capability. You only need to
  # specify the fields you want to update.
  class UpdateArgoCdConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Updated RBAC role mappings for the Argo CD capability. You can add,
    # update, or remove role mappings.
    member rbac_role_mappings : AWS::EKS::UpdateRoleMappings, "rbacRoleMappings"

    # Updated network access configuration for the Argo CD capability's
    # managed API server endpoint. You can add or remove VPC endpoint
    # associations to control which VPCs have private access to the Argo CD
    # server.
    member network_access : AWS::EKS::ArgoCdNetworkAccessConfigRequest, "networkAccess"

    define_shape_methods
  end

  # Configuration updates for a capability. The structure varies depending
  # on the capability type.
  class UpdateCapabilityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration updates specific to Argo CD capabilities.
    member argo_cd : AWS::EKS::UpdateArgoCdConfig, "argoCd"

    # Configuration updates specific to ACK (Amazon Web Services Controllers
    # for Kubernetes) capabilities.
    member ack : AWS::EKS::UpdateAckConfig, "ack"

    define_shape_methods
  end

  class UpdateCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon EKS cluster that contains the capability you
    # want to update configuration for.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the capability to update configuration for.
    member capability_name : ::String, "capabilityName", ignore_serialize: true, required: true, http: {location: :label, wire: "capabilityName"}

    # The Amazon Resource Name (ARN) of the IAM role that the capability
    # uses to interact with Amazon Web Services services. If you specify a
    # new role ARN, the capability will start using the new role for all
    # subsequent operations.
    member role_arn : ::String, "roleArn"

    # The updated configuration settings for the capability. You only need
    # to specify the configuration parameters you want to change. For Argo
    # CD capabilities, you can update RBAC role mappings and network access
    # settings.
    member configuration : AWS::EKS::UpdateCapabilityConfiguration, "configuration"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. This token is valid for 24 hours after
    # creation.
    member client_request_token : ::String, "clientRequestToken"

    # The updated delete propagation policy for the capability. Currently,
    # the only supported value is `RETAIN`.
    member delete_propagation_policy : (AWS::EKS::CapabilityDeletePropagationPolicy | ::String), "deletePropagationPolicy", converter: AWS::EKS::Converters::CapabilityDeletePropagationPolicy

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member update : AWS::EKS::Update, "update"

    define_shape_methods
  end

  class UpdateClusterConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon EKS cluster to update.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # An object representing the VPC configuration to use for the cluster
    # update. You can use this parameter to update the control plane egress
    # mode, the subnets used by the cluster, the security groups, and the
    # endpoint access settings.
    member resources_vpc_config : AWS::EKS::VpcConfigRequest, "resourcesVpcConfig"

    # Enable or disable exporting the Kubernetes control plane logs for your
    # cluster to CloudWatch Logs . By default, cluster control plane logs
    # aren't exported to CloudWatch Logs . For more information, see [Amazon
    # EKS cluster control plane
    # logs](https://docs.aws.amazon.com/eks/latest/userguide/control-plane-logs.html)
    # in the *Amazon EKS User Guide* .
    #
    # **Note:**
    #
    # CloudWatch Logs ingestion, archive storage, and data scanning rates
    # apply to exported control plane logs. For more information, see
    # [CloudWatch Pricing](http://aws.amazon.com/cloudwatch/pricing/).
    member logging : AWS::EKS::Logging, "logging"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # The access configuration for the cluster.
    member access_config : AWS::EKS::UpdateAccessConfigRequest, "accessConfig"

    # You can enable or disable extended support for clusters currently on
    # standard support. You cannot disable extended support once it starts.
    # You must enable extended support before your cluster exits standard
    # support.
    member upgrade_policy : AWS::EKS::UpgradePolicyRequest, "upgradePolicy"

    # Enable or disable ARC zonal shift for the cluster. If zonal shift is
    # enabled, Amazon Web Services configures zonal autoshift for the
    # cluster.
    #
    # Zonal shift is a feature of Amazon Application Recovery Controller
    # (ARC). ARC zonal shift is designed to be a temporary measure that
    # allows you to move traffic for a resource away from an impaired AZ
    # until the zonal shift expires or you cancel it. You can extend the
    # zonal shift if necessary.
    #
    # You can start a zonal shift for an EKS cluster, or you can allow
    # Amazon Web Services to do it for you by enabling *zonal autoshift*.
    # This shift updates the flow of east-to-west network traffic in your
    # cluster to only consider network endpoints for Pods running on worker
    # nodes in healthy AZs. Additionally, any ALB or NLB handling ingress
    # traffic for applications in your EKS cluster will automatically route
    # traffic to targets in the healthy AZs. For more information about
    # zonal shift in EKS, see [Learn about Amazon Application Recovery
    # Controller (ARC) Zonal Shift in Amazon
    # EKS](https://docs.aws.amazon.com/eks/latest/userguide/zone-shift.html)
    # in the *Amazon EKS User Guide* .
    member zonal_shift_config : AWS::EKS::ZonalShiftConfigRequest, "zonalShiftConfig"

    # Update the configuration of the compute capability of your EKS Auto
    # Mode cluster. For example, enable the capability.
    member compute_config : AWS::EKS::ComputeConfigRequest, "computeConfig"

    member kubernetes_network_config : AWS::EKS::KubernetesNetworkConfigRequest, "kubernetesNetworkConfig"

    # Update the configuration of the block storage capability of your EKS
    # Auto Mode cluster. For example, enable the capability.
    member storage_config : AWS::EKS::StorageConfigRequest, "storageConfig"

    member remote_network_config : AWS::EKS::RemoteNetworkConfigRequest, "remoteNetworkConfig"

    # Specifies whether to enable or disable deletion protection for the
    # cluster. When enabled (`true`), the cluster cannot be deleted until
    # deletion protection is explicitly disabled. When disabled (`false`),
    # the cluster can be deleted normally.
    member deletion_protection : ::Bool, "deletionProtection"

    # The control plane scaling tier configuration. For more information,
    # see EKS Provisioned Control Plane in the Amazon EKS User Guide.
    member control_plane_scaling_config : AWS::EKS::ControlPlaneScalingConfig, "controlPlaneScalingConfig"

    # The Kubernetes API server configuration for the updated cluster.
    member kube_api_server_config : AWS::EKS::KubeApiServerConfigRequest, "kubeApiServerConfig"

    # The Kubernetes scheduler configuration for the updated cluster.
    member kube_scheduler_config : AWS::EKS::KubeSchedulerConfigRequest, "kubeSchedulerConfig"

    # The Kubernetes controller manager configuration for the updated
    # cluster.
    member kube_controller_manager_config : AWS::EKS::KubeControllerManagerConfigRequest, "kubeControllerManagerConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateClusterConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member update : AWS::EKS::Update, "update"

    define_shape_methods
  end

  class UpdateClusterVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon EKS cluster to update.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The desired Kubernetes version following a successful update.
    member version : ::String, "version", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # Set this value to `true` to override upgrade-blocking or
    # rollback-blocking readiness checks when updating a cluster.
    member force : ::Bool, "force"

    # The rollback configuration for the cluster version rollback.
    member rollback_config : AWS::EKS::RollbackConfig, "rollbackConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateClusterVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the specified update
    member update : AWS::EKS::Update, "update"

    define_shape_methods
  end

  class UpdateEksAnywhereSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the subscription.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # A boolean indicating whether or not to automatically renew the
    # subscription.
    member auto_renew : ::Bool, "autoRenew", required: true

    # Unique, case-sensitive identifier to ensure the idempotency of the
    # request.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateEksAnywhereSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the updated subscription.
    member subscription : AWS::EKS::EksAnywhereSubscription, "subscription"

    define_shape_methods
  end

  # An object representing a Kubernetes `label` change for a managed node
  # group.
  class UpdateLabelsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Kubernetes `labels` to add or update.
    member add_or_update_labels : ::Hash(::String, ::String), "addOrUpdateLabels"

    # The Kubernetes `labels` to remove.
    member remove_labels : ::Array(::String), "removeLabels"

    define_shape_methods
  end

  class UpdateNodegroupConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the managed node group to update.
    member nodegroup_name : ::String, "nodegroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "nodegroupName"}

    # The Kubernetes `labels` to apply to the nodes in the node group after
    # the update.
    member labels : AWS::EKS::UpdateLabelsPayload, "labels"

    # The Kubernetes taints to be applied to the nodes in the node group
    # after the update. For more information, see [Node taints on managed
    # node
    # groups](https://docs.aws.amazon.com/eks/latest/userguide/node-taints-managed-node-groups.html).
    member taints : AWS::EKS::UpdateTaintsPayload, "taints"

    # The scaling configuration details for the Auto Scaling group after the
    # update.
    member scaling_config : AWS::EKS::NodegroupScalingConfig, "scalingConfig"

    # The node group update configuration.
    member update_config : AWS::EKS::NodegroupUpdateConfig, "updateConfig"

    # The node auto repair configuration for the node group.
    member node_repair_config : AWS::EKS::NodeRepairConfig, "nodeRepairConfig"

    # The warm pool configuration to apply to the node group. You can use
    # this to add a warm pool to an existing node group or modify the
    # settings of an existing warm pool.
    member warm_pool_config : AWS::EKS::WarmPoolConfig, "warmPoolConfig"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateNodegroupConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member update : AWS::EKS::Update, "update"

    define_shape_methods
  end

  class UpdateNodegroupVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your cluster.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The name of the managed node group to update.
    member nodegroup_name : ::String, "nodegroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "nodegroupName"}

    # The Kubernetes version to update to. If no version is specified, then
    # the node group will be updated to match the cluster's current
    # Kubernetes version, and the latest available AMI for that version will
    # be used. You can also specify the Kubernetes version of the cluster to
    # update the node group to the latest AMI version of the cluster's
    # Kubernetes version. If you specify `launchTemplate`, and your launch
    # template uses a custom AMI, then don't specify `version`, or the node
    # group update will fail. For more information about using launch
    # templates with Amazon EKS, see [Customizing managed nodes with launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
    # in the *Amazon EKS User Guide*.
    member version : ::String, "version"

    # The AMI version of the Amazon EKS optimized AMI to use for the update.
    # By default, the latest available AMI version for the node group's
    # Kubernetes version is used. For information about Linux versions, see
    # [Amazon EKS optimized Amazon Linux AMI
    # versions](https://docs.aws.amazon.com/eks/latest/userguide/eks-linux-ami-versions.html)
    # in the *Amazon EKS User Guide*. Amazon EKS managed node groups support
    # the November 2022 and later releases of the Windows AMIs. For
    # information about Windows versions, see [Amazon EKS optimized Windows
    # AMI
    # versions](https://docs.aws.amazon.com/eks/latest/userguide/eks-ami-versions-windows.html)
    # in the *Amazon EKS User Guide*.
    #
    # If you specify `launchTemplate`, and your launch template uses a
    # custom AMI, then don't specify `releaseVersion`, or the node group
    # update will fail. For more information about using launch templates
    # with Amazon EKS, see [Customizing managed nodes with launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html)
    # in the *Amazon EKS User Guide*.
    member release_version : ::String, "releaseVersion"

    # An object representing a node group's launch template specification.
    # You can only update a node group using a launch template if the node
    # group was originally deployed with a launch template. When updating,
    # you must specify the same launch template ID or name that was used to
    # create the node group.
    member launch_template : AWS::EKS::LaunchTemplateSpecification, "launchTemplate"

    # Force the update if any `Pod` on the existing node group can't be
    # drained due to a `Pod` disruption budget issue. If an update fails
    # because all Pods can't be drained, you can force the update after it
    # fails to terminate the old node whether or not any `Pod` is running on
    # the node.
    member force : ::Bool, "force"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateNodegroupVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member update : AWS::EKS::Update, "update"

    define_shape_methods
  end

  # An object representing the details of an update request.
  class UpdateParam
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The keys associated with an update request.
    #
    # For a `PlatformVersionUpdate`, `PreviousPlatformVersion` is the
    # platform version of the cluster before the update.
    member type_ : (AWS::EKS::UpdateParamType | ::String), "type", converter: AWS::EKS::Converters::UpdateParamType

    # The value of the keys submitted as part of an update request.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::UpdateParamType, UpdateParamType,
    {Version, "Version", ""},
    {PlatformVersion, "PlatformVersion", ""},
    {EndpointPrivateAccess, "EndpointPrivateAccess", ""},
    {EndpointPublicAccess, "EndpointPublicAccess", ""},
    {ClusterLogging, "ClusterLogging", ""},
    {DesiredSize, "DesiredSize", ""},
    {LabelsToAdd, "LabelsToAdd", ""},
    {LabelsToRemove, "LabelsToRemove", ""},
    {TaintsToAdd, "TaintsToAdd", ""},
    {TaintsToRemove, "TaintsToRemove", ""},
    {MaxSize, "MaxSize", ""},
    {MinSize, "MinSize", ""},
    {ReleaseVersion, "ReleaseVersion", ""},
    {PublicAccessCidrs, "PublicAccessCidrs", ""},
    {LaunchTemplateName, "LaunchTemplateName", ""},
    {LaunchTemplateVersion, "LaunchTemplateVersion", ""},
    {IdentityProviderConfig, "IdentityProviderConfig", ""},
    {EncryptionConfig, "EncryptionConfig", ""},
    {AddonVersion, "AddonVersion", ""},
    {ServiceAccountRoleArn, "ServiceAccountRoleArn", ""},
    {ResolveConflicts, "ResolveConflicts", ""},
    {MaxUnavailable, "MaxUnavailable", ""},
    {MaxUnavailablePercentage, "MaxUnavailablePercentage", ""},
    {NodeRepairEnabled, "NodeRepairEnabled", ""},
    {UpdateStrategy, "UpdateStrategy", ""},
    {ConfigurationValues, "ConfigurationValues", ""},
    {SecurityGroups, "SecurityGroups", ""},
    {Subnets, "Subnets", ""},
    {AuthenticationMode, "AuthenticationMode", ""},
    {PodIdentityAssociations, "PodIdentityAssociations", ""},
    {UpgradePolicy, "UpgradePolicy", ""},
    {ZonalShiftConfig, "ZonalShiftConfig", ""},
    {ComputeConfig, "ComputeConfig", ""},
    {StorageConfig, "StorageConfig", ""},
    {KubernetesNetworkConfig, "KubernetesNetworkConfig", ""},
    {RemoteNetworkConfig, "RemoteNetworkConfig", ""},
    {DeletionProtection, "DeletionProtection", ""},
    {NodeRepairConfig, "NodeRepairConfig", ""},
    {RoleArn, "RoleArn", ""},
    {RoleMappingsToAddOrUpdate, "RoleMappingsToAddOrUpdate", ""},
    {RoleMappingsToRemove, "RoleMappingsToRemove", ""},
    {NetworkAccess, "NetworkAccess", ""},
    {VendedLogs, "VendedLogs", ""},
    {UpdatedTier, "UpdatedTier", ""},
    {PreviousTier, "PreviousTier", ""},
    {EnableCrossNamespace, "EnableCrossNamespace", ""},
    {DisabledServices, "DisabledServices", ""},
    {WarmPoolEnabled, "WarmPoolEnabled", ""},
    {WarmPoolMaxGroupPreparedCapacity, "WarmPoolMaxGroupPreparedCapacity", ""},
    {WarmPoolMinSize, "WarmPoolMinSize", ""},
    {WarmPoolState, "WarmPoolState", ""},
    {WarmPoolReuseOnScaleIn, "WarmPoolReuseOnScaleIn", ""},
    {ControlPlaneEgressMode, "ControlPlaneEgressMode", ""},
    {KubeApiServerConfig, "KubeApiServerConfig", ""},
    {KubeSchedulerConfig, "KubeSchedulerConfig", ""},
    {KubeControllerManagerConfig, "KubeControllerManagerConfig", ""},
    {ActiveCertificateAuthority, "ActiveCertificateAuthority", ""},
    {TrustedCertificateAuthorities, "TrustedCertificateAuthorities", ""},
    {CertificateAuthorityId, "CertificateAuthorityId", ""},
    {SigningStatus, "SigningStatus", ""},
    {PreviousPlatformVersion, "PreviousPlatformVersion", ""},
  )

  class UpdatePodIdentityAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cluster that you want to update the association in.
    member cluster_name : ::String, "clusterName", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterName"}

    # **Required.**
    # The ID of the association to be updated.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    # The new IAM role to change in the association.
    member role_arn : ::String, "roleArn"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_request_token : ::String, "clientRequestToken"

    # Disable the automatic sessions tags that are appended by EKS Pod
    # Identity.
    #
    # EKS Pod Identity adds a pre-defined set of session tags when it
    # assumes the role. You can use these tags to author a single role that
    # can work across resources by allowing access to Amazon Web Services
    # resources based on matching tags. By default, EKS Pod Identity
    # attaches six tags, including tags for cluster name, namespace, and
    # service account name. For the list of tags added by EKS Pod Identity,
    # see [List of session tags added by EKS Pod
    # Identity](https://docs.aws.amazon.com/eks/latest/userguide/pod-id-abac.html#pod-id-abac-tags)
    # in the *Amazon EKS User Guide*.
    #
    # Amazon Web Services compresses inline session policies, managed policy
    # ARNs, and session tags into a packed binary format that has a separate
    # limit. If you receive a `PackedPolicyTooLarge` error indicating the
    # packed binary format has exceeded the size limit, you can attempt to
    # reduce the size by disabling the session tags added by EKS Pod
    # Identity.
    member disable_session_tags : ::Bool, "disableSessionTags"

    # The Amazon Resource Name (ARN) of the target IAM role to associate
    # with the service account. This role is assumed by using the EKS Pod
    # Identity association role, then the credentials for this role are
    # injected into the Pod.
    #
    # When you run applications on Amazon EKS, your application might need
    # to access Amazon Web Services resources from a different role that
    # exists in the same or different Amazon Web Services account. For
    # example, your application running in “Account A” might need to
    # access resources, such as buckets in “Account B” or within
    # “Account A” itself. You can create a association to access Amazon
    # Web Services resources in “Account B” by creating two IAM roles: a
    # role in “Account A” and a role in “Account B” (which can be
    # the same or different account), each with the necessary trust and
    # permission policies. After you provide these roles in the *IAM role*
    # and *Target IAM role* fields, EKS will perform role chaining to ensure
    # your application gets the required permissions. This means Role A will
    # assume Role B, allowing your Pods to securely access resources like S3
    # buckets in the target account.
    member target_role_arn : ::String, "targetRoleArn"

    # An optional IAM policy in JSON format (as an escaped string) that
    # applies additional restrictions to this pod identity association
    # beyond the IAM policies attached to the IAM role. This policy is
    # applied as the intersection of the role's policies and this policy,
    # allowing you to reduce the permissions that applications in the pods
    # can use. Use this policy to enforce least privilege access while still
    # leveraging a shared IAM role across multiple applications.
    #
    # **Important considerations**
    #
    # - **Session tags:** When using this policy, `disableSessionTags` must
    #   be set to `true`.
    # - **Target role permissions:** If you specify both a `TargetRoleArn`
    #   and a policy, the policy restrictions apply only to the target
    #   role's permissions, not to the initial role used for assuming the
    #   target role.
    member policy : ::String, "policy"

    # The workload identity configuration to change on the association. Omit
    # a member to keep its current value. To change the template or
    # provider, provide both ARNs, even if only one changes. Changing the
    # ARNs doesn't change `enabled`.
    #
    # - **Enable:** Set `enabled` to `true`. Provide `templateArn` and
    #   `providerArn` unless the association already has them. The trust
    #   policy of the IAM role must allow `sts:SetContext`. Workload
    #   identity applies only to Pods that are created after it's enabled.
    #   Recreate existing Pods to have them receive the identity.
    # - **Disable:** Set `enabled` to `false`. The association keeps its
    #   ARNs, so you can enable workload identity again without providing
    #   them.
    # - **Clear the ARNs:** Set `templateArn` and `providerArn` to an empty
    #   string. You can do this only while workload identity is disabled, or
    #   in the same request that disables it.
    #
    # You can't use `targetRoleArn` while workload identity is enabled. To
    # switch to workload identity, set `enabled` to `true` and clear
    # `targetRoleArn` in the same request. To switch back, set `enabled` to
    # `false` and set `targetRoleArn` in the same request.
    #
    # Changes to workload identity can take several hours to take effect.
    # Workloads that are already running might continue to receive new
    # workload identities until their current session expires, and
    # identities that were already issued remain valid until they expire.
    member workload_identity_config : AWS::EKS::WorkloadIdentityConfigRequest, "workloadIdentityConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdatePodIdentityAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full description of the association that was updated.
    member association : AWS::EKS::PodIdentityAssociation, "association"

    define_shape_methods
  end

  # Updates to RBAC role mappings for an Argo CD capability. You can add,
  # update, or remove role mappings in a single operation.
  class UpdateRoleMappings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of role mappings to add or update. If a mapping for the
    # specified role already exists, it will be updated with the new
    # identities. If it doesn't exist, a new mapping will be created.
    member add_or_update_role_mappings : ::Array(AWS::EKS::ArgoCdRoleMapping), "addOrUpdateRoleMappings"

    # A list of role mappings to remove from the RBAC configuration. Each
    # mapping specifies an Argo CD role (`ADMIN`, `EDITOR`, or `VIEWER`) and
    # the identities to remove from that role.
    member remove_role_mappings : ::Array(AWS::EKS::ArgoCdRoleMapping), "removeRoleMappings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::UpdateStatus, UpdateStatus,
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Cancelled, "Cancelled", ""},
    {Successful, "Successful", ""},
  )

  # An object representing the details of an update to a taints payload. For
  # more information, see [Node taints on managed node
  # groups](https://docs.aws.amazon.com/eks/latest/userguide/node-taints-managed-node-groups.html)
  # in the *Amazon EKS User Guide*.
  class UpdateTaintsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Kubernetes taints to be added or updated.
    member add_or_update_taints : ::Array(AWS::EKS::Taint), "addOrUpdateTaints"

    # Kubernetes taints to remove.
    member remove_taints : ::Array(AWS::EKS::Taint), "removeTaints"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::UpdateType, UpdateType,
    {VersionUpdate, "VersionUpdate", ""},
    {EndpointAccessUpdate, "EndpointAccessUpdate", ""},
    {LoggingUpdate, "LoggingUpdate", ""},
    {ConfigUpdate, "ConfigUpdate", ""},
    {AssociateIdentityProviderConfig, "AssociateIdentityProviderConfig", ""},
    {DisassociateIdentityProviderConfig, "DisassociateIdentityProviderConfig", ""},
    {AssociateEncryptionConfig, "AssociateEncryptionConfig", ""},
    {AddonUpdate, "AddonUpdate", ""},
    {VpcConfigUpdate, "VpcConfigUpdate", ""},
    {AccessConfigUpdate, "AccessConfigUpdate", ""},
    {UpgradePolicyUpdate, "UpgradePolicyUpdate", ""},
    {ZonalShiftConfigUpdate, "ZonalShiftConfigUpdate", ""},
    {AutoModeUpdate, "AutoModeUpdate", ""},
    {RemoteNetworkConfigUpdate, "RemoteNetworkConfigUpdate", ""},
    {DeletionProtectionUpdate, "DeletionProtectionUpdate", ""},
    {CapabilityUpdate, "CapabilityUpdate", ""},
    {ControlPlaneScalingConfigUpdate, "ControlPlaneScalingConfigUpdate", ""},
    {VendedLogsUpdate, "VendedLogsUpdate", ""},
    {ControlPlaneEgressUpdate, "ControlPlaneEgressUpdate", ""},
    {VersionRollback, "VersionRollback", ""},
    {ControlPlaneComponentConfigUpdate, "ControlPlaneComponentConfigUpdate", ""},
    {CertificateAuthorityUpdate, "CertificateAuthorityUpdate", ""},
    {PlatformVersionUpdate, "PlatformVersionUpdate", ""},
  )

  # The support policy to use for the cluster. Extended support allows you
  # to remain on specific Kubernetes versions for longer. Clusters in
  # extended support have higher costs. The default value is `EXTENDED`. Use
  # `STANDARD` to disable extended support.
  #
  # [Learn more about EKS Extended Support in the Amazon EKS User
  # Guide.](https://docs.aws.amazon.com/eks/latest/userguide/extended-support-control.html)
  class UpgradePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If the cluster is set to `EXTENDED`, it will enter extended support at
    # the end of standard support. If the cluster is set to `STANDARD`, it
    # will be automatically upgraded at the end of standard support.
    #
    # [Learn more about EKS Extended Support in the Amazon EKS User
    # Guide.](https://docs.aws.amazon.com/eks/latest/userguide/extended-support-control.html)
    member support_type : (AWS::EKS::SupportType | ::String), "supportType", converter: AWS::EKS::Converters::SupportType

    define_shape_methods
  end

  # This value indicates if extended support is enabled or disabled for the
  # cluster.
  #
  # [Learn more about EKS Extended Support in the Amazon EKS User
  # Guide.](https://docs.aws.amazon.com/eks/latest/userguide/extended-support-control.html)
  class UpgradePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the cluster is set to `EXTENDED`, it will enter extended support at
    # the end of standard support. If the cluster is set to `STANDARD`, it
    # will be automatically upgraded at the end of standard support.
    #
    # [Learn more about EKS Extended Support in the Amazon EKS User
    # Guide.](https://docs.aws.amazon.com/eks/latest/userguide/extended-support-control.html)
    member support_type : (AWS::EKS::SupportType | ::String), "supportType", converter: AWS::EKS::Converters::SupportType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::VersionStatus, VersionStatus,
    {Unsupported, "UNSUPPORTED", ""},
    {StandardSupport, "STANDARD_SUPPORT", ""},
    {ExtendedSupport, "EXTENDED_SUPPORT", ""},
  )

  # An object representing the VPC configuration to use for an Amazon EKS
  # cluster.
  class VpcConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify subnets for your Amazon EKS nodes. Amazon EKS creates
    # cross-account elastic network interfaces in these subnets to allow
    # communication between your nodes and the Kubernetes control plane.
    member subnet_ids : ::Array(::String), "subnetIds"

    # Specify one or more security groups for the cross-account elastic
    # network interfaces that Amazon EKS creates to use that allow
    # communication between your nodes and the Kubernetes control plane. If
    # you don't specify any security groups, then familiarize yourself with
    # the difference between Amazon EKS defaults for clusters deployed with
    # Kubernetes. For more information, see [Amazon EKS security group
    # considerations](https://docs.aws.amazon.com/eks/latest/userguide/sec-group-reqs.html)
    # in the *Amazon EKS User Guide* .
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # Set this value to `false` to disable public access to your cluster's
    # Kubernetes API server endpoint. If you disable public access, your
    # cluster's Kubernetes API server can only receive requests from within
    # the cluster VPC. The default value for this parameter is `true`, which
    # enables public access for your Kubernetes API server. The endpoint
    # domain name and IP address family depends on the value of the
    # `ipFamily` for the cluster. For more information, see [Cluster API
    # server
    # endpoint](https://docs.aws.amazon.com/eks/latest/userguide/cluster-endpoint.html)
    # in the *Amazon EKS User Guide* .
    member endpoint_public_access : ::Bool, "endpointPublicAccess"

    # Set this value to `true` to enable private access for your cluster's
    # Kubernetes API server endpoint. If you enable private access,
    # Kubernetes API requests from within your cluster's VPC use the private
    # VPC endpoint. The default value for this parameter is `false`, which
    # disables private access for your Kubernetes API server. If you disable
    # private access and you have nodes or Fargate pods in the cluster, then
    # ensure that `publicAccessCidrs` includes the necessary CIDR blocks for
    # communication with the nodes or Fargate pods. For more information,
    # see [Cluster API server
    # endpoint](https://docs.aws.amazon.com/eks/latest/userguide/cluster-endpoint.html)
    # in the *Amazon EKS User Guide* .
    member endpoint_private_access : ::Bool, "endpointPrivateAccess"

    # The CIDR blocks that are allowed access to your cluster's public
    # Kubernetes API server endpoint. Communication to the endpoint from
    # addresses outside of the CIDR blocks that you specify is denied. The
    # default value is `0.0.0.0/0` and additionally `::/0` for dual-stack
    # `IPv6` clusters. If you've disabled private endpoint access, make sure
    # that you specify the necessary CIDR blocks for every node and Fargate
    # `Pod` in the cluster. For more information, see [Cluster API server
    # endpoint](https://docs.aws.amazon.com/eks/latest/userguide/cluster-endpoint.html)
    # in the *Amazon EKS User Guide* .
    #
    # Note that the public endpoints are dual-stack for only `IPv6` clusters
    # that are made after October 2024. You can't add `IPv6` CIDR blocks to
    # `IPv4` clusters or `IPv6` clusters that were made before October 2024.
    member public_access_cidrs : ::Array(::String), "publicAccessCidrs"

    # Specifies the control plane egress routing mode for the cluster. If
    # the cluster is set to `AWS_MANAGED`, Amazon EKS manages the egress
    # path from the control plane and you don't need to configure NAT
    # gateways or other routing infrastructure for control plane traffic. If
    # the cluster is set to `CUSTOMER_ROUTED`, you manage the egress path
    # from the control plane in your VPC subnets. You are responsible for
    # ensuring that the control plane can reach required endpoints such as
    # webhook servers and OIDC providers. The default value is
    # `AWS_MANAGED`. Once set to `CUSTOMER_ROUTED`, this setting cannot be
    # changed back to `AWS_MANAGED` on the same cluster.
    #
    # [Learn more about control plane egress routing in the Amazon EKS User
    # Guide.](https://docs.aws.amazon.com/eks/latest/userguide/control-plane-egress.html)
    member control_plane_egress_mode : (AWS::EKS::ControlPlaneEgressModeType | ::String), "controlPlaneEgressMode", converter: AWS::EKS::Converters::ControlPlaneEgressModeType

    define_shape_methods
  end

  # An object representing an Amazon EKS cluster VPC configuration response.
  class VpcConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subnets associated with your cluster.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The security groups associated with the cross-account elastic network
    # interfaces that are used to allow communication between your nodes and
    # the Kubernetes control plane.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The cluster security group that was created by Amazon EKS for the
    # cluster. Managed node groups use this security group for
    # control-plane-to-data-plane communication.
    member cluster_security_group_id : ::String, "clusterSecurityGroupId"

    # The VPC associated with your cluster.
    member vpc_id : ::String, "vpcId"

    # Whether the public API server endpoint is enabled.
    member endpoint_public_access : ::Bool, "endpointPublicAccess", default: false

    # This parameter indicates whether the Amazon EKS private API server
    # endpoint is enabled. If the Amazon EKS private API server endpoint is
    # enabled, Kubernetes API requests that originate from within your
    # cluster's VPC use the private VPC endpoint instead of traversing the
    # internet. If this value is disabled and you have nodes or Fargate pods
    # in the cluster, then ensure that `publicAccessCidrs` includes the
    # necessary CIDR blocks for communication with the nodes or Fargate
    # pods. For more information, see [Cluster API server
    # endpoint](https://docs.aws.amazon.com/eks/latest/userguide/cluster-endpoint.html)
    # in the *Amazon EKS User Guide* .
    member endpoint_private_access : ::Bool, "endpointPrivateAccess", default: false

    # The CIDR blocks that are allowed access to your cluster's public
    # Kubernetes API server endpoint. Communication to the endpoint from
    # addresses outside of the CIDR blocks that you specify is denied. The
    # default value is `0.0.0.0/0` and additionally `::/0` for dual-stack
    # `IPv6` clusters. If you've disabled private endpoint access, make sure
    # that you specify the necessary CIDR blocks for every node and Fargate
    # `Pod` in the cluster. For more information, see [Cluster API server
    # endpoint](https://docs.aws.amazon.com/eks/latest/userguide/cluster-endpoint.html)
    # in the *Amazon EKS User Guide* .
    #
    # Note that the public endpoints are dual-stack for only `IPv6` clusters
    # that are made after October 2024. You can't add `IPv6` CIDR blocks to
    # `IPv4` clusters or `IPv6` clusters that were made before October 2024.
    member public_access_cidrs : ::Array(::String), "publicAccessCidrs"

    # The current control plane egress routing mode for the cluster. If the
    # cluster is set to `AWS_MANAGED`, Amazon EKS manages the egress path
    # from the control plane. If the cluster is set to `CUSTOMER_ROUTED`,
    # you manage the egress path from the control plane in your VPC subnets.
    #
    # [Learn more about control plane egress routing in the Amazon EKS User
    # Guide.](https://docs.aws.amazon.com/eks/latest/userguide/control-plane-egress.html)
    member control_plane_egress_mode : (AWS::EKS::ControlPlaneEgressModeType | ::String), "controlPlaneEgressMode", converter: AWS::EKS::Converters::ControlPlaneEgressModeType

    define_shape_methods
  end

  # The configuration for an Amazon EC2 Auto Scaling warm pool attached to
  # an Amazon EKS managed node group. Warm pools maintain pre-initialized
  # EC2 instances alongside your Auto Scaling group that have already
  # completed the bootup initialization process and can be kept in a
  # `Stopped`, `Running`, or `Hibernated` state.
  class WarmPoolConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to attach warm pools on the managed node group. Set
    # to `true` to enable the warm pool, or `false` to disable and remove
    # it. If not specified during an update, the current value is preserved.
    member enabled : ::Bool, "enabled"

    # The minimum number of instances to maintain in the warm pool. Default:
    # `0`. Size your warm pool based on scaling patterns to balance cost and
    # availability. Start with 10-20% of expected peak capacity.
    member min_size : ::Int32, "minSize"

    # The maximum total number of instances across the warm pool and Auto
    # Scaling group combined. This value controls the total prepared
    # capacity available for your node group.
    member max_group_prepared_capacity : ::Int32, "maxGroupPreparedCapacity"

    # The desired state for warm pool instances. Default: `Stopped`. Valid
    # values are `Stopped` (most cost-effective with EBS storage costs
    # only), `Running` (fastest transition time with full EC2 costs), and
    # `Hibernated` (balance between cost and speed, only supported on
    # specific instance types). Warm pool instances in the `Hibernated`
    # state are not supported with Bottlerocket AMIs.
    member pool_state : (AWS::EKS::WarmPoolState | ::String), "poolState", converter: AWS::EKS::Converters::WarmPoolState

    # Indicates whether instances should return to the warm pool during
    # scale-in events instead of being terminated. Default: `false`. Enable
    # this to reduce costs by reusing instances. This feature is not
    # supported for Bottlerocket AMIs.
    member reuse_on_scale_in : ::Bool, "reuseOnScaleIn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::WarmPoolState, WarmPoolState,
    {Stopped, "STOPPED", ""},
    {Running, "RUNNING", ""},
    {Hibernated, "HIBERNATED", ""},
  )

  # The workload identity configuration for an EKS Pod Identity association.
  class WorkloadIdentityConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether workload identity is enabled for the association. This value
    # is required when you include `workloadIdentityConfig` in a create
    # request. When you update an association, omit this value to keep the
    # current value.
    member enabled : ::Bool, "enabled"

    # The Amazon Resource Name (ARN) of the IAM workload identity template
    # to use for the association. The template defines how attested facts
    # about the workload, such as its Kubernetes namespace, service account,
    # and Pod, are rendered into the workload's SPIFFE ID. The template's
    # policy defines the attestation that a Pod must satisfy to receive a
    # workload identity.
    #
    # The template must be in the same Amazon Web Services account as the
    # cluster. Provide `templateArn` and `providerArn` together.
    member template_arn : ::String, "templateArn"

    # The Amazon Resource Name (ARN) of the IAM Workload Identity Provider
    # to use for the association. The provider is the authority that issues
    # the workload's identity context. It can be in the same Amazon Web
    # Services account as the cluster, or it can be an organization-level
    # provider. Provide `providerArn` and `templateArn` together.
    member provider_arn : ::String, "providerArn"

    define_shape_methods
  end

  # The workload identity configuration that's stored on an EKS Pod Identity
  # association.
  class WorkloadIdentityConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether workload identity is enabled for the association. When this
    # value is `false`, the `templateArn` and `providerArn` values, if
    # present, aren't in effect.
    member enabled : ::Bool, "enabled"

    # The Amazon Resource Name (ARN) of the IAM workload identity template
    # that's stored on the association.
    member template_arn : ::String, "templateArn"

    # The Amazon Resource Name (ARN) of the IAM Workload Identity Provider
    # that's stored on the association.
    member provider_arn : ::String, "providerArn"

    define_shape_methods
  end

  # The configuration for zonal shift for the cluster.
  class ZonalShiftConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If zonal shift is enabled, Amazon Web Services configures zonal
    # autoshift for the cluster.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # The status of zonal shift configuration for the cluster
  class ZonalShiftConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the zonal shift is enabled.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EKS::ConfigStatus, ConfigStatus,
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Active, "ACTIVE", ""},
  )
end
