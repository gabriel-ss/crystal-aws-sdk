require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Redshift
  class AcceptReservedNodeExchangeInputMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A string representing the node identifier of the DC1 Reserved Node to
    # be exchanged.
    member reserved_node_id : ::String, "ReservedNodeId", required: true,
      query: {key: "ReservedNodeId", kind: :scalar}

    # **Required.**
    # The unique identifier of the DC2 Reserved Node offering to be used for
    # the exchange. You can obtain the value for the parameter by calling
    # GetReservedNodeExchangeOfferings
    member target_reserved_node_offering_id : ::String, "TargetReservedNodeOfferingId", required: true,
      query: {key: "TargetReservedNodeOfferingId", kind: :scalar}

    define_shape_methods
  end

  class AcceptReservedNodeExchangeOutputMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member exchanged_reserved_node : AWS::Redshift::ReservedNode, "ExchangedReservedNode",
      xml_read: {name: "ExchangedReservedNode", kind: :struct}

    define_shape_methods
  end

  # You are not authorized to access the cluster.
  class AccessToClusterDeniedFault < ServiceError
    query_error
  end

  # The owner of the specified snapshot has not authorized your account to
  # access the snapshot.
  class AccessToSnapshotDeniedFault < ServiceError
    query_error
  end

  # A name value pair that describes an aspect of an account.
  class AccountAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the attribute.
    member attribute_name : ::String, "AttributeName",
      xml_read: {name: "AttributeName", kind: :read_text}

    # A list of attribute values.
    member attribute_values : ::Array(AWS::Redshift::AttributeValueTarget), "AttributeValues",
      xml_read: {name: "AttributeValues", kind: :list, elem: :struct}

    define_shape_methods
  end

  class AccountAttributeList
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of attributes assigned to an account.
    member account_attributes : ::Array(AWS::Redshift::AccountAttribute), "AccountAttributes",
      xml_read: {name: "AccountAttributes", kind: :list, elem: :struct}

    # The account-level identity configuration. Account-level settings are
    # the default for provisioned clusters and Redshift Serverless
    # namespaces in the Region that don't override them.
    member identity_configuration : AWS::Redshift::AccountIdentityConfiguration, "IdentityConfiguration",
      xml_read: {name: "IdentityConfiguration", kind: :struct}

    define_shape_methods
  end

  # The account-level identity configuration for Amazon Redshift in the
  # current Amazon Web Services Region. These settings are the default for
  # provisioned clusters and Redshift Serverless namespaces in the Region
  # that don't override them.
  class AccountIdentityConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The account-level identity federation setting, which controls how a
    # TIP for IAM federated user's login is handled.
    member identity_federation : AWS::Redshift::AccountIdentityFederation, "IdentityFederation",
      query: {key: "IdentityFederation", kind: :nested},
      xml_read: {name: "IdentityFederation", kind: :struct}

    # The account-level system roles federation setting, which controls the
    # Amazon Redshift system-defined roles that an identity provider (IdP)
    # group can grant.
    member system_roles_federation : AWS::Redshift::AccountSystemRolesFederation, "SystemRolesFederation",
      query: {key: "SystemRolesFederation", kind: :nested},
      xml_read: {name: "SystemRolesFederation", kind: :struct}

    define_shape_methods
  end

  # The account-level identity federation setting for Amazon Redshift in the
  # current Amazon Web Services Region, which controls how a TIP for IAM
  # federated user's login is handled. This is the default for provisioned
  # clusters and Redshift Serverless namespaces in the Region that don't
  # override it.
  class AccountIdentityFederation
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The identity federation mode for the account, which determines how a
    # TIP for IAM federated user's login is handled. This is the default
    # mode for provisioned clusters and Redshift Serverless namespaces in
    # the Region that don't override it.
    #
    # Default: `DEFAULT`
    #
    # Valid values are:
    #
    # - `DEFAULT` – Preserves existing IAM role-based access and records
    #   the IAM federated user's subject in
    #   [STL_CONNECTION_LOG](https://docs.aws.amazon.com/redshift/latest/dg/r_STL_CONNECTION_LOG.html).
    #   If the IAM role has no database user, the federated user logs in as
    #   the database user with the same name, which is created if it doesn't
    #   exist. The login fails if that database user exists but is not
    #   enabled for federation. Does not associate IdP groups with database
    #   roles.
    # - `FEDERATED` – Logs the IAM federated user in as the database user
    #   with the same name, or creates that user if none exists. Does not
    #   associate IdP groups with database roles.
    # - `FEDERATED_WITH_GROUPS` – Everything in `FEDERATED`. In addition,
    #   associates each IdP group with the existing database role with the
    #   same name. Associates a group with a system-defined role only if the
    #   system roles federation setting allows it.
    member mode : (AWS::Redshift::IdentityFederationValue | ::String), "Mode", required: true,
      query: {key: "Mode", kind: :scalar},
      xml_read: {name: "Mode", kind: :enum}

    define_shape_methods
  end

  # The account-level system roles federation setting for Amazon Redshift in
  # the current Amazon Web Services Region, which controls the Amazon
  # Redshift system-defined roles that an identity provider (IdP) group can
  # grant to a TIP for IAM federated user with groups. This is the default
  # for provisioned clusters and Redshift Serverless namespaces in the
  # Region that don't override it.
  class AccountSystemRolesFederation
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Redshift system-defined roles that an identity provider
    # (IdP) group can grant to a TIP for IAM federated user with groups. An
    # empty list means no system-defined roles. For the available roles, see
    # [System-defined
    # roles](https://docs.aws.amazon.com/redshift/latest/dg/r_roles-default.html)
    # in the Amazon Redshift Database Developer Guide.
    #
    # Default: no system-defined roles
    member roles : ::Array(::String), "Roles",
      query: {key: "Roles", kind: :list, member_name: "SystemRoleName"},
      xml_read: {name: "Roles", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Describes an Amazon Web Services account authorized to restore a
  # snapshot.
  class AccountWithRestoreAccess
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of an Amazon Web Services account authorized to restore
    # a snapshot.
    member account_id : ::String, "AccountId",
      xml_read: {name: "AccountId", kind: :read_text}

    # The identifier of an Amazon Web Services support account authorized to
    # restore a snapshot. For Amazon Web Services Support, the identifier is
    # `amazon-redshift-support`.
    member account_alias : ::String, "AccountAlias",
      xml_read: {name: "AccountAlias", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ActionType, ActionType,
    {RestoreCluster, "restore-cluster", ""},
    {RecommendNodeConfig, "recommend-node-config", ""},
    {ResizeCluster, "resize-cluster", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ApplicationType, ApplicationType,
    {None, "None", ""},
    {Lakehouse, "Lakehouse", ""},
  )

  # The operation that uses this structure is retired. Amazon Redshift
  # automatically determines whether to use AQUA (Advanced Query
  # Accelerator).
  class AquaConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # This field is retired. Amazon Redshift automatically determines
    # whether to use AQUA (Advanced Query Accelerator).
    member aqua_status : (AWS::Redshift::AquaStatus | ::String), "AquaStatus",
      xml_read: {name: "AquaStatus", kind: :enum}

    # This field is retired. Amazon Redshift automatically determines
    # whether to use AQUA (Advanced Query Accelerator).
    member aqua_configuration_status : (AWS::Redshift::AquaConfigurationStatus | ::String), "AquaConfigurationStatus",
      xml_read: {name: "AquaConfigurationStatus", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::AquaConfigurationStatus, AquaConfigurationStatus,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
    {Auto, "auto", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Redshift::AquaStatus, AquaStatus,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
    {Applying, "applying", ""},
  )

  class AssociateDataShareConsumerMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the datashare that the consumer is
    # to use.
    member data_share_arn : ::String, "DataShareArn", required: true,
      query: {key: "DataShareArn", kind: :scalar}

    # A value that specifies whether the datashare is associated with the
    # entire account.
    member associate_entire_account : ::Bool, "AssociateEntireAccount",
      query: {key: "AssociateEntireAccount", kind: :scalar}

    # The Amazon Resource Name (ARN) of the consumer namespace associated
    # with the datashare.
    member consumer_arn : ::String, "ConsumerArn",
      query: {key: "ConsumerArn", kind: :scalar}

    # From a datashare consumer account, associates a datashare with all
    # existing and future namespaces in the specified Amazon Web Services
    # Region.
    member consumer_region : ::String, "ConsumerRegion",
      query: {key: "ConsumerRegion", kind: :scalar}

    # If set to true, allows write operations for a datashare.
    member allow_writes : ::Bool, "AllowWrites",
      query: {key: "AllowWrites", kind: :scalar}

    define_shape_methods
  end

  # Contains information about the custom domain name association.
  class Association
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) for the certificate associated with the
    # custom domain.
    member custom_domain_certificate_arn : ::String, "CustomDomainCertificateArn",
      xml_read: {name: "CustomDomainCertificateArn", kind: :read_text}

    # The expiration date for the certificate.
    member custom_domain_certificate_expiry_date : ::Time, "CustomDomainCertificateExpiryDate",
      xml_read: {name: "CustomDomainCertificateExpiryDate", kind: :read_time}

    # A list of all associated clusters and domain names tied to a specific
    # certificate.
    member certificate_associations : ::Array(AWS::Redshift::CertificateAssociation), "CertificateAssociations",
      xml_read: {name: "CertificateAssociations", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes an attribute value.
  class AttributeValueTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The value of the attribute.
    member attribute_value : ::String, "AttributeValue",
      xml_read: {name: "AttributeValue", kind: :read_text}

    define_shape_methods
  end

  # Describes an authentication profile.
  class AuthenticationProfile
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the authentication profile.
    member authentication_profile_name : ::String, "AuthenticationProfileName",
      xml_read: {name: "AuthenticationProfileName", kind: :read_text}

    # The content of the authentication profile in JSON format. The maximum
    # length of the JSON string is determined by a quota for your account.
    member authentication_profile_content : ::String, "AuthenticationProfileContent",
      xml_read: {name: "AuthenticationProfileContent", kind: :read_text}

    define_shape_methods
  end

  # The authentication profile already exists.
  class AuthenticationProfileAlreadyExistsFault < ServiceError
    query_error
  end

  # The authentication profile can't be found.
  class AuthenticationProfileNotFoundFault < ServiceError
    query_error
  end

  # The size or number of authentication profiles has exceeded the quota.
  # The maximum length of the JSON string and maximum number of
  # authentication profiles is determined by a quota for your account.
  class AuthenticationProfileQuotaExceededFault < ServiceError
    query_error
  end

  # The specified CIDR block or EC2 security group is already authorized for
  # the specified cluster security group.
  class AuthorizationAlreadyExistsFault < ServiceError
    query_error
  end

  # The specified CIDR IP range or EC2 security group is not authorized for
  # the specified cluster security group.
  class AuthorizationNotFoundFault < ServiceError
    query_error
  end

  # The authorization quota for the cluster security group has been reached.
  class AuthorizationQuotaExceededFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::AuthorizationStatus, AuthorizationStatus,
    {Authorized, "Authorized", ""},
    {Revoking, "Revoking", ""},
  )

  class AuthorizeClusterSecurityGroupIngressMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the security group to which the ingress rule is added.
    member cluster_security_group_name : ::String, "ClusterSecurityGroupName", required: true,
      query: {key: "ClusterSecurityGroupName", kind: :scalar}

    # The IP range to be added the Amazon Redshift security group.
    member cidrip : ::String, "CIDRIP",
      query: {key: "CIDRIP", kind: :scalar}

    # The EC2 security group to be added the Amazon Redshift security group.
    member ec2_security_group_name : ::String, "EC2SecurityGroupName",
      query: {key: "EC2SecurityGroupName", kind: :scalar}

    # The Amazon Web Services account number of the owner of the security
    # group specified by the *EC2SecurityGroupName* parameter. The Amazon
    # Web Services Access Key ID is not an acceptable value.
    #
    # Example: `111122223333`
    member ec2_security_group_owner_id : ::String, "EC2SecurityGroupOwnerId",
      query: {key: "EC2SecurityGroupOwnerId", kind: :scalar}

    define_shape_methods
  end

  class AuthorizeClusterSecurityGroupIngressResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster_security_group : AWS::Redshift::ClusterSecurityGroup, "ClusterSecurityGroup",
      xml_read: {name: "ClusterSecurityGroup", kind: :struct}

    define_shape_methods
  end

  class AuthorizeDataShareMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the datashare namespace that
    # producers are to authorize sharing for.
    member data_share_arn : ::String, "DataShareArn", required: true,
      query: {key: "DataShareArn", kind: :scalar}

    # **Required.**
    # The identifier of the data consumer that is authorized to access the
    # datashare. This identifier is an Amazon Web Services account ID or a
    # keyword, such as ADX.
    member consumer_identifier : ::String, "ConsumerIdentifier", required: true,
      query: {key: "ConsumerIdentifier", kind: :scalar}

    # If set to true, allows write operations for a datashare.
    member allow_writes : ::Bool, "AllowWrites",
      query: {key: "AllowWrites", kind: :scalar}

    define_shape_methods
  end

  class AuthorizeEndpointAccessMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The cluster identifier of the cluster to grant access to.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # **Required.**
    # The Amazon Web Services account ID to grant access to.
    member account : ::String, "Account", required: true,
      query: {key: "Account", kind: :scalar}

    # The virtual private cloud (VPC) identifiers to grant access to.
    member vpc_ids : ::Array(::String), "VpcIds",
      query: {key: "VpcIds", kind: :list, member_name: "VpcIdentifier"}

    define_shape_methods
  end

  class AuthorizeSnapshotAccessMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of the snapshot the account is authorized to restore.
    member snapshot_identifier : ::String, "SnapshotIdentifier",
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # The Amazon Resource Name (ARN) of the snapshot to authorize access to.
    member snapshot_arn : ::String, "SnapshotArn",
      query: {key: "SnapshotArn", kind: :scalar}

    # The identifier of the cluster the snapshot was created from.
    #
    # - *If the snapshot to access doesn't exist and the associated IAM
    #   policy doesn't allow access to all (*) snapshots* - This parameter
    #   is required. Otherwise, permissions aren't available to check if the
    #   snapshot exists.
    # - *If the snapshot to access exists* - This parameter isn't required.
    #   Redshift can retrieve the cluster identifier and use it to validate
    #   snapshot authorization.
    member snapshot_cluster_identifier : ::String, "SnapshotClusterIdentifier",
      query: {key: "SnapshotClusterIdentifier", kind: :scalar}

    # **Required.**
    # The identifier of the Amazon Web Services account authorized to
    # restore the specified snapshot.
    #
    # To share a snapshot with Amazon Web Services Support, specify
    # amazon-redshift-support.
    member account_with_restore_access : ::String, "AccountWithRestoreAccess", required: true,
      query: {key: "AccountWithRestoreAccess", kind: :scalar}

    define_shape_methods
  end

  class AuthorizeSnapshotAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member snapshot : AWS::Redshift::Snapshot, "Snapshot",
      xml_read: {name: "Snapshot", kind: :struct}

    define_shape_methods
  end

  # The authorized token issuer for the Amazon Redshift IAM Identity Center
  # application.
  class AuthorizedTokenIssuer
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ARN for the authorized token issuer for integrating Amazon
    # Redshift with IDC Identity Center.
    member trusted_token_issuer_arn : ::String, "TrustedTokenIssuerArn",
      query: {key: "TrustedTokenIssuerArn", kind: :scalar},
      xml_read: {name: "TrustedTokenIssuerArn", kind: :read_text}

    # The list of audiences for the authorized token issuer for integrating
    # Amazon Redshift with IDC Identity Center.
    member authorized_audiences_list : ::Array(::String), "AuthorizedAudiencesList",
      query: {key: "AuthorizedAudiencesList", kind: :list},
      xml_read: {name: "AuthorizedAudiencesList", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Describes an availability zone.
  class AvailabilityZone
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the availability zone.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    member supported_platforms : ::Array(AWS::Redshift::SupportedPlatform), "SupportedPlatforms",
      xml_read: {name: "SupportedPlatforms", kind: :list, elem: :struct}

    define_shape_methods
  end

  class BatchDeleteClusterSnapshotsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A list of identifiers for the snapshots that you want to delete.
    member identifiers : ::Array(AWS::Redshift::DeleteClusterSnapshotMessage), "Identifiers", required: true,
      query: {key: "Identifiers", kind: :list, member_name: "DeleteClusterSnapshotMessage"}

    define_shape_methods
  end

  class BatchDeleteClusterSnapshotsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of the snapshot identifiers that were deleted.
    member resources : ::Array(::String), "Resources",
      xml_read: {name: "Resources", kind: :list, elem: :read_text}

    # A list of any errors returned.
    member errors : ::Array(AWS::Redshift::SnapshotErrorMessage), "Errors",
      xml_read: {name: "Errors", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The maximum number for a batch delete of snapshots has been reached. The
  # limit is 100.
  class BatchDeleteRequestSizeExceededFault < ServiceError
    query_error
  end

  # The maximum number for snapshot identifiers has been reached. The limit
  # is 100.
  class BatchModifyClusterSnapshotsLimitExceededFault < ServiceError
    query_error
  end

  class BatchModifyClusterSnapshotsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A list of snapshot identifiers you want to modify.
    member snapshot_identifier_list : ::Array(::String), "SnapshotIdentifierList", required: true,
      query: {key: "SnapshotIdentifierList", kind: :list, member_name: "String"}

    # The number of days that a manual snapshot is retained. If you specify
    # the value -1, the manual snapshot is retained indefinitely.
    #
    # The number must be either -1 or an integer between 1 and 3,653.
    #
    # If you decrease the manual snapshot retention period from its current
    # value, existing manual snapshots that fall outside of the new
    # retention period will return an error. If you want to suppress the
    # errors and delete the snapshots, use the force option.
    member manual_snapshot_retention_period : ::Int32, "ManualSnapshotRetentionPeriod",
      query: {key: "ManualSnapshotRetentionPeriod", kind: :scalar}

    # A boolean value indicating whether to override an exception if the
    # retention period has passed.
    member force : ::Bool, "Force",
      query: {key: "Force", kind: :scalar}

    define_shape_methods
  end

  class BatchModifyClusterSnapshotsOutputMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of the snapshots that were modified.
    member resources : ::Array(::String), "Resources",
      xml_read: {name: "Resources", kind: :list, elem: :read_text}

    # A list of any errors returned.
    member errors : ::Array(AWS::Redshift::SnapshotErrorMessage), "Errors",
      xml_read: {name: "Errors", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Could not find the specified S3 bucket.
  class BucketNotFoundFault < ServiceError
    query_error
  end

  class CancelResizeMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier for the cluster that you want to cancel a resize
    # operation for.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  # A cluster ID and custom domain name tied to a specific certificate.
  # These are typically returned in a list.
  class CertificateAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The custom domain name for the certificate association.
    member custom_domain_name : ::String, "CustomDomainName",
      xml_read: {name: "CustomDomainName", kind: :read_text}

    # The cluster identifier for the certificate association.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    define_shape_methods
  end

  # Describes a cluster.
  class Cluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier of the cluster.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The identity configuration of the cluster.
    member identity_configuration : AWS::Redshift::IdentityConfiguration, "IdentityConfiguration",
      xml_read: {name: "IdentityConfiguration", kind: :struct}

    # The node type for the nodes in the cluster.
    member node_type : ::String, "NodeType",
      xml_read: {name: "NodeType", kind: :read_text}

    # The current state of the cluster. Possible values are the following:
    #
    # - `available`
    # - `available, prep-for-resize`
    # - `available, resize-cleanup`
    # - `cancelling-resize`
    # - `creating`
    # - `deleting`
    # - `final-snapshot`
    # - `hardware-failure`
    # - `incompatible-hsm`
    # - `incompatible-network`
    # - `incompatible-parameters`
    # - `incompatible-restore`
    # - `modifying`
    # - `paused`
    # - `rebooting`
    # - `renaming`
    # - `resizing`
    # - `rotating-keys`
    # - `storage-full`
    # - `updating-hsm`
    member cluster_status : ::String, "ClusterStatus",
      xml_read: {name: "ClusterStatus", kind: :read_text}

    # The availability status of the cluster for queries. Possible values
    # are the following:
    #
    # - Available - The cluster is available for queries.
    # - Unavailable - The cluster is not available for queries.
    # - Maintenance - The cluster is intermittently available for queries
    #   due to maintenance activities.
    # - Modifying - The cluster is intermittently available for queries due
    #   to changes that modify the cluster.
    # - Failed - The cluster failed and is not available for queries.
    member cluster_availability_status : ::String, "ClusterAvailabilityStatus",
      xml_read: {name: "ClusterAvailabilityStatus", kind: :read_text}

    # The status of a modify operation, if any, initiated for the cluster.
    member modify_status : ::String, "ModifyStatus",
      xml_read: {name: "ModifyStatus", kind: :read_text}

    # The admin user name for the cluster. This name is used to connect to
    # the database that is specified in the **DBName** parameter.
    member master_username : ::String, "MasterUsername",
      xml_read: {name: "MasterUsername", kind: :read_text}

    # The name of the initial database that was created when the cluster was
    # created. This same name is returned for the life of the cluster. If an
    # initial database was not specified, a database named `dev`dev was
    # created by default.
    member db_name : ::String, "DBName",
      xml_read: {name: "DBName", kind: :read_text}

    # The connection endpoint.
    member endpoint : AWS::Redshift::Endpoint, "Endpoint",
      xml_read: {name: "Endpoint", kind: :struct}

    # The date and time that the cluster was created.
    member cluster_create_time : ::Time, "ClusterCreateTime",
      xml_read: {name: "ClusterCreateTime", kind: :read_time}

    # The number of days that automatic cluster snapshots are retained.
    member automated_snapshot_retention_period : ::Int32, "AutomatedSnapshotRetentionPeriod",
      xml_read: {name: "AutomatedSnapshotRetentionPeriod", kind: :read_i32}

    # The default number of days to retain a manual snapshot. If the value
    # is -1, the snapshot is retained indefinitely. This setting doesn't
    # change the retention period of existing snapshots.
    #
    # The value must be either -1 or an integer between 1 and 3,653.
    member manual_snapshot_retention_period : ::Int32, "ManualSnapshotRetentionPeriod",
      xml_read: {name: "ManualSnapshotRetentionPeriod", kind: :read_i32}

    # A list of cluster security group that are associated with the cluster.
    # Each security group is represented by an element that contains
    # `ClusterSecurityGroup.Name` and `ClusterSecurityGroup.Status`
    # subelements.
    #
    # Cluster security groups are used when the cluster is not created in an
    # Amazon Virtual Private Cloud (VPC). Clusters that are created in a VPC
    # use VPC security groups, which are listed by the **VpcSecurityGroups**
    # parameter.
    member cluster_security_groups : ::Array(AWS::Redshift::ClusterSecurityGroupMembership), "ClusterSecurityGroups",
      xml_read: {name: "ClusterSecurityGroups", kind: :list, elem: :struct}

    # A list of Amazon Virtual Private Cloud (Amazon VPC) security groups
    # that are associated with the cluster. This parameter is returned only
    # if the cluster is in a VPC.
    member vpc_security_groups : ::Array(AWS::Redshift::VpcSecurityGroupMembership), "VpcSecurityGroups",
      xml_read: {name: "VpcSecurityGroups", kind: :list, elem: :struct}

    # The list of cluster parameter groups that are associated with this
    # cluster. Each parameter group in the list is returned with its status.
    member cluster_parameter_groups : ::Array(AWS::Redshift::ClusterParameterGroupStatus), "ClusterParameterGroups",
      xml_read: {name: "ClusterParameterGroups", kind: :list, elem: :struct}

    # The name of the subnet group that is associated with the cluster. This
    # parameter is valid only when the cluster is in a VPC.
    member cluster_subnet_group_name : ::String, "ClusterSubnetGroupName",
      xml_read: {name: "ClusterSubnetGroupName", kind: :read_text}

    # The identifier of the VPC the cluster is in, if the cluster is in a
    # VPC.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # The name of the Availability Zone in which the cluster is located.
    member availability_zone : ::String, "AvailabilityZone",
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # The weekly time range, in Universal Coordinated Time (UTC), during
    # which system maintenance can occur.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      xml_read: {name: "PreferredMaintenanceWindow", kind: :read_text}

    # A value that, if present, indicates that changes to the cluster are
    # pending. Specific pending changes are identified by subelements.
    member pending_modified_values : AWS::Redshift::PendingModifiedValues, "PendingModifiedValues",
      xml_read: {name: "PendingModifiedValues", kind: :struct}

    # The version ID of the Amazon Redshift engine that is running on the
    # cluster.
    member cluster_version : ::String, "ClusterVersion",
      xml_read: {name: "ClusterVersion", kind: :read_text}

    # A boolean value that, if `true`, indicates that major version upgrades
    # will be applied automatically to the cluster during the maintenance
    # window.
    member allow_version_upgrade : ::Bool, "AllowVersionUpgrade",
      xml_read: {name: "AllowVersionUpgrade", kind: :read_bool}

    # The number of compute nodes in the cluster.
    member number_of_nodes : ::Int32, "NumberOfNodes",
      xml_read: {name: "NumberOfNodes", kind: :read_i32}

    # A boolean value that, if `true`, indicates that the cluster can be
    # accessed from a public network.
    #
    # Default: false
    member publicly_accessible : ::Bool, "PubliclyAccessible",
      xml_read: {name: "PubliclyAccessible", kind: :read_bool}

    # A boolean value that, if `true`, indicates that data in the cluster is
    # encrypted at rest.
    member encrypted : ::Bool, "Encrypted",
      xml_read: {name: "Encrypted", kind: :read_bool}

    # A value that describes the status of a cluster restore action. This
    # parameter returns null if the cluster was not created by restoring a
    # snapshot.
    member restore_status : AWS::Redshift::RestoreStatus, "RestoreStatus",
      xml_read: {name: "RestoreStatus", kind: :struct}

    member data_transfer_progress : AWS::Redshift::DataTransferProgress, "DataTransferProgress",
      xml_read: {name: "DataTransferProgress", kind: :struct}

    # A value that reports whether the Amazon Redshift cluster has finished
    # applying any hardware security module (HSM) settings changes specified
    # in a modify cluster command.
    #
    # Values: active, applying
    member hsm_status : AWS::Redshift::HsmStatus, "HsmStatus",
      xml_read: {name: "HsmStatus", kind: :struct}

    # A value that returns the destination region and retention period that
    # are configured for cross-region snapshot copy.
    member cluster_snapshot_copy_status : AWS::Redshift::ClusterSnapshotCopyStatus, "ClusterSnapshotCopyStatus",
      xml_read: {name: "ClusterSnapshotCopyStatus", kind: :struct}

    # The public key for the cluster.
    member cluster_public_key : ::String, "ClusterPublicKey",
      xml_read: {name: "ClusterPublicKey", kind: :read_text}

    # The nodes in the cluster.
    member cluster_nodes : ::Array(AWS::Redshift::ClusterNode), "ClusterNodes",
      xml_read: {name: "ClusterNodes", kind: :list, elem: :struct}

    # The status of the elastic IP (EIP) address.
    member elastic_ip_status : AWS::Redshift::ElasticIpStatus, "ElasticIpStatus",
      xml_read: {name: "ElasticIpStatus", kind: :struct}

    # The specific revision number of the database in the cluster.
    member cluster_revision_number : ::String, "ClusterRevisionNumber",
      xml_read: {name: "ClusterRevisionNumber", kind: :read_text}

    # The list of tags for the cluster.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # The Key Management Service (KMS) key ID of the encryption key used to
    # encrypt data in the cluster.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # An option that specifies whether to create the cluster with enhanced
    # VPC routing enabled. To create a cluster that uses enhanced VPC
    # routing, the cluster must be in a VPC. For more information, see
    # [Enhanced VPC
    # Routing](https://docs.aws.amazon.com/redshift/latest/mgmt/enhanced-vpc-routing.html)
    # in the Amazon Redshift Cluster Management Guide.
    #
    # If this option is `true`, enhanced VPC routing is enabled.
    #
    # Default: false
    member enhanced_vpc_routing : ::Bool, "EnhancedVpcRouting",
      xml_read: {name: "EnhancedVpcRouting", kind: :read_bool}

    # A list of Identity and Access Management (IAM) roles that can be used
    # by the cluster to access other Amazon Web Services services.
    member iam_roles : ::Array(AWS::Redshift::ClusterIamRole), "IamRoles",
      xml_read: {name: "IamRoles", kind: :list, elem: :struct}

    # Cluster operations that are waiting to be started.
    member pending_actions : ::Array(::String), "PendingActions",
      xml_read: {name: "PendingActions", kind: :list, elem: :read_text}

    # The name of the maintenance track for the cluster.
    member maintenance_track_name : ::String, "MaintenanceTrackName",
      xml_read: {name: "MaintenanceTrackName", kind: :read_text}

    # The number of nodes that you can resize the cluster to with the
    # elastic resize method.
    member elastic_resize_number_of_node_options : ::String, "ElasticResizeNumberOfNodeOptions",
      xml_read: {name: "ElasticResizeNumberOfNodeOptions", kind: :read_text}

    # Describes a group of `DeferredMaintenanceWindow` objects.
    member deferred_maintenance_windows : ::Array(AWS::Redshift::DeferredMaintenanceWindow), "DeferredMaintenanceWindows",
      xml_read: {name: "DeferredMaintenanceWindows", kind: :list, elem: :struct}

    # A unique identifier for the cluster snapshot schedule.
    member snapshot_schedule_identifier : ::String, "SnapshotScheduleIdentifier",
      xml_read: {name: "SnapshotScheduleIdentifier", kind: :read_text}

    # The current state of the cluster snapshot schedule.
    member snapshot_schedule_state : (AWS::Redshift::ScheduleState | ::String), "SnapshotScheduleState",
      xml_read: {name: "SnapshotScheduleState", kind: :enum}

    # The date and time when the next snapshot is expected to be taken for
    # clusters with a valid snapshot schedule and backups enabled.
    member expected_next_snapshot_schedule_time : ::Time, "ExpectedNextSnapshotScheduleTime",
      xml_read: {name: "ExpectedNextSnapshotScheduleTime", kind: :read_time}

    # The status of next expected snapshot for clusters having a valid
    # snapshot schedule and backups enabled. Possible values are the
    # following:
    #
    # - OnTrack - The next snapshot is expected to be taken on time.
    # - Pending - The next snapshot is pending to be taken.
    member expected_next_snapshot_schedule_time_status : ::String, "ExpectedNextSnapshotScheduleTimeStatus",
      xml_read: {name: "ExpectedNextSnapshotScheduleTimeStatus", kind: :read_text}

    # The date and time in UTC when system maintenance can begin.
    member next_maintenance_window_start_time : ::Time, "NextMaintenanceWindowStartTime",
      xml_read: {name: "NextMaintenanceWindowStartTime", kind: :read_time}

    # Returns the following:
    #
    # - AllowCancelResize: a boolean value indicating if the resize
    #   operation can be cancelled.
    # - ResizeType: Returns ClassicResize
    member resize_info : AWS::Redshift::ResizeInfo, "ResizeInfo",
      xml_read: {name: "ResizeInfo", kind: :struct}

    # Describes the status of the Availability Zone relocation operation.
    member availability_zone_relocation_status : ::String, "AvailabilityZoneRelocationStatus",
      xml_read: {name: "AvailabilityZoneRelocationStatus", kind: :read_text}

    # The namespace Amazon Resource Name (ARN) of the cluster.
    member cluster_namespace_arn : ::String, "ClusterNamespaceArn",
      xml_read: {name: "ClusterNamespaceArn", kind: :read_text}

    # The total storage capacity of the cluster in megabytes.
    member total_storage_capacity_in_mega_bytes : ::Int64, "TotalStorageCapacityInMegaBytes",
      xml_read: {name: "TotalStorageCapacityInMegaBytes", kind: :read_i64}

    # This field is retired. Amazon Redshift automatically determines
    # whether to use AQUA (Advanced Query Accelerator).
    member aqua_configuration : AWS::Redshift::AquaConfiguration, "AquaConfiguration",
      xml_read: {name: "AquaConfiguration", kind: :struct}

    # The Amazon Resource Name (ARN) for the IAM role set as default for the
    # cluster.
    member default_iam_role_arn : ::String, "DefaultIamRoleArn",
      xml_read: {name: "DefaultIamRoleArn", kind: :read_text}

    # The status of the reserved-node exchange request. Statuses include
    # in-progress and requested.
    member reserved_node_exchange_status : AWS::Redshift::ReservedNodeExchangeStatus, "ReservedNodeExchangeStatus",
      xml_read: {name: "ReservedNodeExchangeStatus", kind: :struct}

    # The custom domain name associated with the cluster.
    member custom_domain_name : ::String, "CustomDomainName",
      xml_read: {name: "CustomDomainName", kind: :read_text}

    # The certificate Amazon Resource Name (ARN) for the custom domain name.
    member custom_domain_certificate_arn : ::String, "CustomDomainCertificateArn",
      xml_read: {name: "CustomDomainCertificateArn", kind: :read_text}

    # The expiration date for the certificate associated with the custom
    # domain name.
    member custom_domain_certificate_expiry_date : ::Time, "CustomDomainCertificateExpiryDate",
      xml_read: {name: "CustomDomainCertificateExpiryDate", kind: :read_time}

    # The Amazon Resource Name (ARN) for the cluster's admin user
    # credentials secret.
    member master_password_secret_arn : ::String, "MasterPasswordSecretArn",
      xml_read: {name: "MasterPasswordSecretArn", kind: :read_text}

    # The ID of the Key Management Service (KMS) key used to encrypt and
    # store the cluster's admin credentials secret.
    member master_password_secret_kms_key_id : ::String, "MasterPasswordSecretKmsKeyId",
      xml_read: {name: "MasterPasswordSecretKmsKeyId", kind: :read_text}

    # The IP address type for the cluster. Possible values are `ipv4` and
    # `dualstack`.
    member ip_address_type : ::String, "IpAddressType",
      xml_read: {name: "IpAddressType", kind: :read_text}

    # A boolean value that, if true, indicates that the cluster is deployed
    # in two Availability Zones.
    member multi_az : ::String, "MultiAZ",
      xml_read: {name: "MultiAZ", kind: :read_text}

    # The secondary compute unit of a cluster, if Multi-AZ deployment is
    # turned on.
    member multi_az_secondary : AWS::Redshift::SecondaryClusterInfo, "MultiAZSecondary",
      xml_read: {name: "MultiAZSecondary", kind: :struct}

    # The status of the lakehouse registration for the cluster. Indicates
    # whether the cluster is successfully registered with Amazon Redshift
    # federated permissions.
    member lakehouse_registration_status : ::String, "LakehouseRegistrationStatus",
      xml_read: {name: "LakehouseRegistrationStatus", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Glue data catalog associated
    # with the cluster enabled with Amazon Redshift federated permissions.
    member catalog_arn : ::String, "CatalogArn",
      xml_read: {name: "CatalogArn", kind: :read_text}

    # A boolean value that, if `true`, indicates that the cluster allocates
    # additional compute resources to run automatic optimization operations.
    #
    # Default: false
    member extra_compute_for_automatic_optimization : ::String, "ExtraComputeForAutomaticOptimization",
      xml_read: {name: "ExtraComputeForAutomaticOptimization", kind: :read_text}

    # The status of system table publishing for the cluster. This field is
    # present only when system table publishing is configured.
    member logging_publish_status : AWS::Redshift::LoggingPublishStatus, "LoggingPublishStatus",
      xml_read: {name: "LoggingPublishStatus", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster_identifier="
      @cluster_identifier.inspect(io)
      io << ", identity_configuration="
      @identity_configuration.inspect(io)
      io << ", node_type="
      @node_type.inspect(io)
      io << ", cluster_status="
      @cluster_status.inspect(io)
      io << ", cluster_availability_status="
      @cluster_availability_status.inspect(io)
      io << ", modify_status="
      @modify_status.inspect(io)
      io << ", master_username="
      @master_username.inspect(io)
      io << ", db_name="
      @db_name.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", cluster_create_time="
      @cluster_create_time.inspect(io)
      io << ", automated_snapshot_retention_period="
      @automated_snapshot_retention_period.inspect(io)
      io << ", manual_snapshot_retention_period="
      @manual_snapshot_retention_period.inspect(io)
      io << ", cluster_security_groups="
      @cluster_security_groups.inspect(io)
      io << ", vpc_security_groups="
      @vpc_security_groups.inspect(io)
      io << ", cluster_parameter_groups="
      @cluster_parameter_groups.inspect(io)
      io << ", cluster_subnet_group_name="
      @cluster_subnet_group_name.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", availability_zone="
      @availability_zone.inspect(io)
      io << ", preferred_maintenance_window="
      @preferred_maintenance_window.inspect(io)
      io << ", pending_modified_values="
      io << "[REDACTED]"
      io << ", cluster_version="
      @cluster_version.inspect(io)
      io << ", allow_version_upgrade="
      @allow_version_upgrade.inspect(io)
      io << ", number_of_nodes="
      @number_of_nodes.inspect(io)
      io << ", publicly_accessible="
      @publicly_accessible.inspect(io)
      io << ", encrypted="
      @encrypted.inspect(io)
      io << ", restore_status="
      @restore_status.inspect(io)
      io << ", data_transfer_progress="
      @data_transfer_progress.inspect(io)
      io << ", hsm_status="
      @hsm_status.inspect(io)
      io << ", cluster_snapshot_copy_status="
      @cluster_snapshot_copy_status.inspect(io)
      io << ", cluster_public_key="
      @cluster_public_key.inspect(io)
      io << ", cluster_nodes="
      @cluster_nodes.inspect(io)
      io << ", elastic_ip_status="
      @elastic_ip_status.inspect(io)
      io << ", cluster_revision_number="
      @cluster_revision_number.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", enhanced_vpc_routing="
      @enhanced_vpc_routing.inspect(io)
      io << ", iam_roles="
      @iam_roles.inspect(io)
      io << ", pending_actions="
      @pending_actions.inspect(io)
      io << ", maintenance_track_name="
      @maintenance_track_name.inspect(io)
      io << ", elastic_resize_number_of_node_options="
      @elastic_resize_number_of_node_options.inspect(io)
      io << ", deferred_maintenance_windows="
      @deferred_maintenance_windows.inspect(io)
      io << ", snapshot_schedule_identifier="
      @snapshot_schedule_identifier.inspect(io)
      io << ", snapshot_schedule_state="
      @snapshot_schedule_state.inspect(io)
      io << ", expected_next_snapshot_schedule_time="
      @expected_next_snapshot_schedule_time.inspect(io)
      io << ", expected_next_snapshot_schedule_time_status="
      @expected_next_snapshot_schedule_time_status.inspect(io)
      io << ", next_maintenance_window_start_time="
      @next_maintenance_window_start_time.inspect(io)
      io << ", resize_info="
      @resize_info.inspect(io)
      io << ", availability_zone_relocation_status="
      @availability_zone_relocation_status.inspect(io)
      io << ", cluster_namespace_arn="
      @cluster_namespace_arn.inspect(io)
      io << ", total_storage_capacity_in_mega_bytes="
      @total_storage_capacity_in_mega_bytes.inspect(io)
      io << ", aqua_configuration="
      @aqua_configuration.inspect(io)
      io << ", default_iam_role_arn="
      @default_iam_role_arn.inspect(io)
      io << ", reserved_node_exchange_status="
      @reserved_node_exchange_status.inspect(io)
      io << ", custom_domain_name="
      @custom_domain_name.inspect(io)
      io << ", custom_domain_certificate_arn="
      @custom_domain_certificate_arn.inspect(io)
      io << ", custom_domain_certificate_expiry_date="
      @custom_domain_certificate_expiry_date.inspect(io)
      io << ", master_password_secret_arn="
      @master_password_secret_arn.inspect(io)
      io << ", master_password_secret_kms_key_id="
      @master_password_secret_kms_key_id.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ", multi_az="
      @multi_az.inspect(io)
      io << ", multi_az_secondary="
      @multi_az_secondary.inspect(io)
      io << ", lakehouse_registration_status="
      @lakehouse_registration_status.inspect(io)
      io << ", catalog_arn="
      @catalog_arn.inspect(io)
      io << ", extra_compute_for_automatic_optimization="
      @extra_compute_for_automatic_optimization.inspect(io)
      io << ", logging_publish_status="
      @logging_publish_status.inspect(io)
      io << ">"
    end
  end

  # The account already has a cluster with the given identifier.
  class ClusterAlreadyExistsFault < ServiceError
    query_error
  end

  class ClusterAssociatedToSchedule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    member schedule_association_state : (AWS::Redshift::ScheduleState | ::String), "ScheduleAssociationState",
      xml_read: {name: "ScheduleAssociationState", kind: :enum}

    define_shape_methods
  end

  # Temporary credentials with authorization to log on to an Amazon Redshift
  # database.
  class ClusterCredentials
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A database user name that is authorized to log on to the database
    # `DbName` using the password `DbPassword`. If the specified DbUser
    # exists in the database, the new user name has the same database
    # permissions as the the user named in DbUser. By default, the user is
    # added to PUBLIC. If the `DbGroups` parameter is specifed, `DbUser` is
    # added to the listed groups for any sessions created using these
    # credentials.
    member db_user : ::String, "DbUser",
      xml_read: {name: "DbUser", kind: :read_text}

    # A temporary password that authorizes the user name returned by
    # `DbUser` to log on to the database `DbName`.
    member db_password : ::String, "DbPassword",
      xml_read: {name: "DbPassword", kind: :read_text}

    # The date and time the password in `DbPassword` expires.
    member expiration : ::Time, "Expiration",
      xml_read: {name: "Expiration", kind: :read_time}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " db_user="
      @db_user.inspect(io)
      io << ", db_password="
      io << "[REDACTED]"
      io << ", expiration="
      @expiration.inspect(io)
      io << ">"
    end
  end

  # Describes a `ClusterDbRevision`.
  class ClusterDbRevision
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier of the cluster.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # A string representing the current cluster version.
    member current_database_revision : ::String, "CurrentDatabaseRevision",
      xml_read: {name: "CurrentDatabaseRevision", kind: :read_text}

    # The date on which the database revision was released.
    member database_revision_release_date : ::Time, "DatabaseRevisionReleaseDate",
      xml_read: {name: "DatabaseRevisionReleaseDate", kind: :read_time}

    # A list of `RevisionTarget` objects, where each object describes the
    # database revision that a cluster can be updated to.
    member revision_targets : ::Array(AWS::Redshift::RevisionTarget), "RevisionTargets",
      xml_read: {name: "RevisionTargets", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ClusterDbRevisionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A string representing the starting point for the next set of
    # revisions. If a value is returned in a response, you can retrieve the
    # next set of revisions by providing the value in the `marker` parameter
    # and retrying the command. If the `marker` field is empty, all
    # revisions have already been returned.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of revisions.
    member cluster_db_revisions : ::Array(AWS::Redshift::ClusterDbRevision), "ClusterDbRevisions",
      xml_read: {name: "ClusterDbRevisions", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ClusterExtendedCredentials
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A database user name that you provide when you connect to a database.
    # The database user is mapped 1:1 to the source IAM identity.
    member db_user : ::String, "DbUser",
      xml_read: {name: "DbUser", kind: :read_text}

    # A temporary password that you provide when you connect to a database.
    member db_password : ::String, "DbPassword",
      xml_read: {name: "DbPassword", kind: :read_text}

    # The time (UTC) when the temporary password expires. After this
    # timestamp, a log in with the temporary password fails.
    member expiration : ::Time, "Expiration",
      xml_read: {name: "Expiration", kind: :read_time}

    # Reserved for future use.
    member next_refresh_time : ::Time, "NextRefreshTime",
      xml_read: {name: "NextRefreshTime", kind: :read_time}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " db_user="
      @db_user.inspect(io)
      io << ", db_password="
      io << "[REDACTED]"
      io << ", expiration="
      @expiration.inspect(io)
      io << ", next_refresh_time="
      @next_refresh_time.inspect(io)
      io << ">"
    end
  end

  # An Identity and Access Management (IAM) role that can be used by the
  # associated Amazon Redshift cluster to access other Amazon Web Services
  # services.
  class ClusterIamRole
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the IAM role, for example,
    # `arn:aws:iam::123456789012:role/RedshiftCopyUnload`.
    member iam_role_arn : ::String, "IamRoleArn",
      xml_read: {name: "IamRoleArn", kind: :read_text}

    # A value that describes the status of the IAM role's association with
    # an Amazon Redshift cluster.
    #
    # The following are possible statuses and descriptions.
    #
    # - `in-sync`: The role is available for use by the cluster.
    # - `adding`: The role is in the process of being associated with the
    #   cluster.
    # - `removing`: The role is in the process of being disassociated with
    #   the cluster.
    member apply_status : ::String, "ApplyStatus",
      xml_read: {name: "ApplyStatus", kind: :read_text}

    define_shape_methods
  end

  # The identifier of a node in a cluster.
  class ClusterNode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Whether the node is a leader node or a compute node.
    member node_role : ::String, "NodeRole",
      xml_read: {name: "NodeRole", kind: :read_text}

    # The private IP address of a node within a cluster.
    member private_ip_address : ::String, "PrivateIPAddress",
      xml_read: {name: "PrivateIPAddress", kind: :read_text}

    # The public IP address of a node within a cluster.
    member public_ip_address : ::String, "PublicIPAddress",
      xml_read: {name: "PublicIPAddress", kind: :read_text}

    define_shape_methods
  end

  # The `ClusterIdentifier` parameter does not refer to an existing cluster.
  class ClusterNotFoundFault < ServiceError
    query_error
  end

  # Cluster is already on the latest database revision.
  class ClusterOnLatestRevisionFault < ServiceError
    query_error
  end

  # Describes a parameter group.
  class ClusterParameterGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cluster parameter group.
    member parameter_group_name : ::String, "ParameterGroupName",
      xml_read: {name: "ParameterGroupName", kind: :read_text}

    # The name of the cluster parameter group family that this cluster
    # parameter group is compatible with.
    member parameter_group_family : ::String, "ParameterGroupFamily",
      xml_read: {name: "ParameterGroupFamily", kind: :read_text}

    # The description of the parameter group.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The list of tags for the cluster parameter group.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # A cluster parameter group with the same name already exists.
  class ClusterParameterGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # Contains the output from the DescribeClusterParameters action.
  class ClusterParameterGroupDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of Parameter instances. Each instance lists the parameters of
    # one cluster parameter group.
    member parameters : ::Array(AWS::Redshift::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ClusterParameterGroupNameMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cluster parameter group.
    member parameter_group_name : ::String, "ParameterGroupName",
      xml_read: {name: "ParameterGroupName", kind: :read_text}

    # The status of the parameter group. For example, if you made a change
    # to a parameter group name-value pair, then the change could be pending
    # a reboot of an associated cluster.
    member parameter_group_status : ::String, "ParameterGroupStatus",
      xml_read: {name: "ParameterGroupStatus", kind: :read_text}

    define_shape_methods
  end

  # The parameter group name does not refer to an existing parameter group.
  class ClusterParameterGroupNotFoundFault < ServiceError
    query_error
  end

  # The request would result in the user exceeding the allowed number of
  # cluster parameter groups. For information about increasing your quota,
  # go to [Limits in Amazon
  # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
  # in the *Amazon Redshift Cluster Management Guide*.
  class ClusterParameterGroupQuotaExceededFault < ServiceError
    query_error
  end

  # Describes the status of a parameter group.
  class ClusterParameterGroupStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cluster parameter group.
    member parameter_group_name : ::String, "ParameterGroupName",
      xml_read: {name: "ParameterGroupName", kind: :read_text}

    # The status of parameter updates.
    member parameter_apply_status : ::String, "ParameterApplyStatus",
      xml_read: {name: "ParameterApplyStatus", kind: :read_text}

    # The list of parameter statuses.
    #
    # For more information about parameters and parameter groups, go to
    # [Amazon Redshift Parameter
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-parameter-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    member cluster_parameter_status_list : ::Array(AWS::Redshift::ClusterParameterStatus), "ClusterParameterStatusList",
      xml_read: {name: "ClusterParameterStatusList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the output from the DescribeClusterParameterGroups action.
  class ClusterParameterGroupsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of ClusterParameterGroup instances. Each instance describes one
    # cluster parameter group.
    member parameter_groups : ::Array(AWS::Redshift::ClusterParameterGroup), "ParameterGroups",
      xml_read: {name: "ParameterGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes the status of a parameter group.
  class ClusterParameterStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the parameter.
    member parameter_name : ::String, "ParameterName",
      xml_read: {name: "ParameterName", kind: :read_text}

    # The status of the parameter that indicates whether the parameter is in
    # sync with the database, waiting for a cluster reboot, or encountered
    # an error when being applied.
    #
    # The following are possible statuses and descriptions.
    #
    # - `in-sync`: The parameter value is in sync with the database.
    # - `pending-reboot`: The parameter value will be applied after the
    #   cluster reboots.
    # - `applying`: The parameter value is being applied to the database.
    # - `invalid-parameter`: Cannot apply the parameter value because it has
    #   an invalid value or syntax.
    # - `apply-deferred`: The parameter contains static property changes.
    #   The changes are deferred until the cluster reboots.
    # - `apply-error`: Cannot connect to the cluster. The parameter change
    #   will be applied after the cluster reboots.
    # - `unknown-error`: Cannot apply the parameter change right now. The
    #   change will be applied after the cluster reboots.
    member parameter_apply_status : ::String, "ParameterApplyStatus",
      xml_read: {name: "ParameterApplyStatus", kind: :read_text}

    # The error that prevented the parameter from being applied to the
    # database.
    member parameter_apply_error_description : ::String, "ParameterApplyErrorDescription",
      xml_read: {name: "ParameterApplyErrorDescription", kind: :read_text}

    define_shape_methods
  end

  # The request would exceed the allowed number of cluster instances for
  # this account.
  #
  # For information about increasing your quota, go to [Limits in Amazon
  # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
  # in the *Amazon Redshift Cluster Management Guide*.
  class ClusterQuotaExceededFault < ServiceError
    query_error
  end

  # Describes a security group.
  class ClusterSecurityGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cluster security group to which the operation was
    # applied.
    member cluster_security_group_name : ::String, "ClusterSecurityGroupName",
      xml_read: {name: "ClusterSecurityGroupName", kind: :read_text}

    # A description of the security group.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # A list of EC2 security groups that are permitted to access clusters
    # associated with this cluster security group.
    member ec2_security_groups : ::Array(AWS::Redshift::EC2SecurityGroup), "EC2SecurityGroups",
      xml_read: {name: "EC2SecurityGroups", kind: :list, elem: :struct}

    # A list of IP ranges (CIDR blocks) that are permitted to access
    # clusters associated with this cluster security group.
    member ip_ranges : ::Array(AWS::Redshift::IPRange), "IPRanges",
      xml_read: {name: "IPRanges", kind: :list, elem: :struct}

    # The list of tags for the cluster security group.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # A cluster security group with the same name already exists.
  class ClusterSecurityGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # Describes a cluster security group.
  class ClusterSecurityGroupMembership
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cluster security group.
    member cluster_security_group_name : ::String, "ClusterSecurityGroupName",
      xml_read: {name: "ClusterSecurityGroupName", kind: :read_text}

    # The status of the cluster security group.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  class ClusterSecurityGroupMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of ClusterSecurityGroup instances.
    member cluster_security_groups : ::Array(AWS::Redshift::ClusterSecurityGroup), "ClusterSecurityGroups",
      xml_read: {name: "ClusterSecurityGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The cluster security group name does not refer to an existing cluster
  # security group.
  class ClusterSecurityGroupNotFoundFault < ServiceError
    query_error
  end

  # The request would result in the user exceeding the allowed number of
  # cluster security groups. For information about increasing your quota, go
  # to [Limits in Amazon
  # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
  # in the *Amazon Redshift Cluster Management Guide*.
  class ClusterSecurityGroupQuotaExceededFault < ServiceError
    query_error
  end

  # The value specified as a snapshot identifier is already used by an
  # existing snapshot.
  class ClusterSnapshotAlreadyExistsFault < ServiceError
    query_error
  end

  # Returns the destination region and retention period that are configured
  # for cross-region snapshot copy.
  class ClusterSnapshotCopyStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The destination region that snapshots are automatically copied to when
    # cross-region snapshot copy is enabled.
    member destination_region : ::String, "DestinationRegion",
      xml_read: {name: "DestinationRegion", kind: :read_text}

    # The number of days that automated snapshots are retained in the
    # destination region after they are copied from a source region.
    member retention_period : ::Int64, "RetentionPeriod",
      xml_read: {name: "RetentionPeriod", kind: :read_i64}

    # The number of days that automated snapshots are retained in the
    # destination region after they are copied from a source region. If the
    # value is -1, the manual snapshot is retained indefinitely.
    #
    # The value must be either -1 or an integer between 1 and 3,653.
    member manual_snapshot_retention_period : ::Int32, "ManualSnapshotRetentionPeriod",
      xml_read: {name: "ManualSnapshotRetentionPeriod", kind: :read_i32}

    # The name of the snapshot copy grant.
    member snapshot_copy_grant_name : ::String, "SnapshotCopyGrantName",
      xml_read: {name: "SnapshotCopyGrantName", kind: :read_text}

    define_shape_methods
  end

  # The snapshot identifier does not refer to an existing cluster snapshot.
  class ClusterSnapshotNotFoundFault < ServiceError
    query_error
  end

  # The request would result in the user exceeding the allowed number of
  # cluster snapshots.
  class ClusterSnapshotQuotaExceededFault < ServiceError
    query_error
  end

  # Describes a subnet group.
  class ClusterSubnetGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cluster subnet group.
    member cluster_subnet_group_name : ::String, "ClusterSubnetGroupName",
      xml_read: {name: "ClusterSubnetGroupName", kind: :read_text}

    # The description of the cluster subnet group.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The VPC ID of the cluster subnet group.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # The status of the cluster subnet group. Possible values are
    # `Complete`, `Incomplete` and `Invalid`.
    member subnet_group_status : ::String, "SubnetGroupStatus",
      xml_read: {name: "SubnetGroupStatus", kind: :read_text}

    # A list of the VPC Subnet elements.
    member subnets : ::Array(AWS::Redshift::Subnet), "Subnets",
      xml_read: {name: "Subnets", kind: :list, elem: :struct}

    # The list of tags for the cluster subnet group.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # The IP address types supported by this cluster subnet group. Possible
    # values are `ipv4` and `dualstack`.
    member supported_cluster_ip_address_types : ::Array(::String), "SupportedClusterIpAddressTypes",
      xml_read: {name: "SupportedClusterIpAddressTypes", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # A *ClusterSubnetGroupName* is already used by an existing cluster subnet
  # group.
  class ClusterSubnetGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # Contains the output from the DescribeClusterSubnetGroups action.
  class ClusterSubnetGroupMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of ClusterSubnetGroup instances.
    member cluster_subnet_groups : ::Array(AWS::Redshift::ClusterSubnetGroup), "ClusterSubnetGroups",
      xml_read: {name: "ClusterSubnetGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The cluster subnet group name does not refer to an existing cluster
  # subnet group.
  class ClusterSubnetGroupNotFoundFault < ServiceError
    query_error
  end

  # The request would result in user exceeding the allowed number of cluster
  # subnet groups. For information about increasing your quota, go to
  # [Limits in Amazon
  # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
  # in the *Amazon Redshift Cluster Management Guide*.
  class ClusterSubnetGroupQuotaExceededFault < ServiceError
    query_error
  end

  # The request would result in user exceeding the allowed number of subnets
  # in a cluster subnet groups. For information about increasing your quota,
  # go to [Limits in Amazon
  # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
  # in the *Amazon Redshift Cluster Management Guide*.
  class ClusterSubnetQuotaExceededFault < ServiceError
    query_error
  end

  # Describes a cluster version, including the parameter group family and
  # description of the version.
  class ClusterVersion
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The version number used by the cluster.
    member cluster_version : ::String, "ClusterVersion",
      xml_read: {name: "ClusterVersion", kind: :read_text}

    # The name of the cluster parameter group family for the cluster.
    member cluster_parameter_group_family : ::String, "ClusterParameterGroupFamily",
      xml_read: {name: "ClusterParameterGroupFamily", kind: :read_text}

    # The description of the cluster version.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    define_shape_methods
  end

  # Contains the output from the DescribeClusterVersions action.
  class ClusterVersionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of `Version` elements.
    member cluster_versions : ::Array(AWS::Redshift::ClusterVersion), "ClusterVersions",
      xml_read: {name: "ClusterVersions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the output from the DescribeClusters action.
  class ClustersMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of `Cluster` objects, where each object describes one cluster.
    member clusters : ::Array(AWS::Redshift::Cluster), "Clusters",
      xml_read: {name: "Clusters", kind: :list, elem: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " marker="
      @marker.inspect(io)
      io << ", clusters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # There is a conflict while updating the resource policy.
  class ConflictPolicyUpdateFault < ServiceError
    query_error
  end

  # A structure that defines the Amazon Redshift connect service integration
  # scope.
  class Connect
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Determines whether the Amazon Redshift connect integration is enabled
    # or disabled for the application.
    member authorization : (AWS::Redshift::ServiceAuthorization | ::String), "Authorization", required: true,
      query: {key: "Authorization", kind: :scalar},
      xml_read: {name: "Authorization", kind: :enum}

    define_shape_methods
  end

  class CopyClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier for the source snapshot.
    #
    # Constraints:
    #
    # - Must be the identifier for a valid automated snapshot whose state is
    #   `available`.
    member source_snapshot_identifier : ::String, "SourceSnapshotIdentifier", required: true,
      query: {key: "SourceSnapshotIdentifier", kind: :scalar}

    # The identifier of the cluster the source snapshot was created from.
    # This parameter is required if your IAM user has a policy containing a
    # snapshot resource element that specifies anything other than * for the
    # cluster name.
    #
    # Constraints:
    #
    # - Must be the identifier for a valid cluster.
    member source_snapshot_cluster_identifier : ::String, "SourceSnapshotClusterIdentifier",
      query: {key: "SourceSnapshotClusterIdentifier", kind: :scalar}

    # **Required.**
    # The identifier given to the new manual snapshot.
    #
    # Constraints:
    #
    # - Cannot be null, empty, or blank.
    # - Must contain from 1 to 255 alphanumeric characters or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    # - Must be unique for the Amazon Web Services account that is making
    #   the request.
    member target_snapshot_identifier : ::String, "TargetSnapshotIdentifier", required: true,
      query: {key: "TargetSnapshotIdentifier", kind: :scalar}

    # The number of days that a manual snapshot is retained. If the value is
    # -1, the manual snapshot is retained indefinitely.
    #
    # The value must be either -1 or an integer between 1 and 3,653.
    #
    # The default value is -1.
    member manual_snapshot_retention_period : ::Int32, "ManualSnapshotRetentionPeriod",
      query: {key: "ManualSnapshotRetentionPeriod", kind: :scalar}

    define_shape_methods
  end

  class CopyClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member snapshot : AWS::Redshift::Snapshot, "Snapshot",
      xml_read: {name: "Snapshot", kind: :struct}

    define_shape_methods
  end

  # Cross-region snapshot copy was temporarily disabled. Try your request
  # again.
  class CopyToRegionDisabledFault < ServiceError
    query_error
  end

  class CreateAuthenticationProfileMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the authentication profile to be created.
    member authentication_profile_name : ::String, "AuthenticationProfileName", required: true,
      query: {key: "AuthenticationProfileName", kind: :scalar}

    # **Required.**
    # The content of the authentication profile in JSON format. The maximum
    # length of the JSON string is determined by a quota for your account.
    member authentication_profile_content : ::String, "AuthenticationProfileContent", required: true,
      query: {key: "AuthenticationProfileContent", kind: :scalar}

    define_shape_methods
  end

  class CreateAuthenticationProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the authentication profile that was created.
    member authentication_profile_name : ::String, "AuthenticationProfileName",
      xml_read: {name: "AuthenticationProfileName", kind: :read_text}

    # The content of the authentication profile in JSON format.
    member authentication_profile_content : ::String, "AuthenticationProfileContent",
      xml_read: {name: "AuthenticationProfileContent", kind: :read_text}

    define_shape_methods
  end

  class CreateClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the first database to be created when the cluster is
    # created.
    #
    # To create additional databases after the cluster is created, connect
    # to the cluster with a SQL client and use SQL commands to create a
    # database. For more information, go to [Create a
    # Database](https://docs.aws.amazon.com/redshift/latest/dg/t_creating_database.html)
    # in the Amazon Redshift Database Developer Guide.
    #
    # Default: `dev`
    #
    # Constraints:
    #
    # - Must contain 1 to 64 alphanumeric characters.
    # - Must contain only lowercase letters.
    # - Cannot be a word that is reserved by the service. A list of reserved
    #   words can be found in [Reserved
    #   Words](https://docs.aws.amazon.com/redshift/latest/dg/r_pg_keywords.html)
    #   in the Amazon Redshift Database Developer Guide.
    member db_name : ::String, "DBName",
      query: {key: "DBName", kind: :scalar}

    # **Required.**
    # A unique identifier for the cluster. You use this identifier to refer
    # to the cluster for any subsequent cluster operations such as deleting
    # or modifying. The identifier also appears in the Amazon Redshift
    # console.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 alphanumeric characters or hyphens.
    # - Alphabetic characters must be lowercase.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    # - Must be unique for all clusters within an Amazon Web Services
    #   account.
    #
    # Example: `myexamplecluster`
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The type of the cluster. When cluster type is specified as
    #
    # - `single-node`, the **NumberOfNodes** parameter is not required.
    # - `multi-node`, the **NumberOfNodes** parameter is required.
    #
    # Valid Values: `multi-node` | `single-node`
    #
    # Default: `multi-node`
    member cluster_type : ::String, "ClusterType",
      query: {key: "ClusterType", kind: :scalar}

    # **Required.**
    # The node type to be provisioned for the cluster. For information about
    # node types, go to [Working with
    # Clusters](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html#how-many-nodes)
    # in the *Amazon Redshift Cluster Management Guide*.
    #
    # Valid Values: `dc2.large` | `dc2.8xlarge` | `rg.large` | `rg.xlarge` |
    # `rg.4xlarge` | `rg.12xlarge` | `ra3.large` | `ra3.xlplus` |
    # `ra3.4xlarge` | `ra3.16xlarge`
    member node_type : ::String, "NodeType", required: true,
      query: {key: "NodeType", kind: :scalar}

    # **Required.**
    # The user name associated with the admin user account for the cluster
    # that is being created.
    #
    # Constraints:
    #
    # - Must be 1 - 128 alphanumeric characters or hyphens. The user name
    #   can't be `PUBLIC`.
    # - Must contain only lowercase letters, numbers, underscore, plus sign,
    #   period (dot), at symbol (@), or hyphen.
    # - The first character must be a letter.
    # - Must not contain a colon (:) or a slash (/).
    # - Cannot be a reserved word. A list of reserved words can be found in
    #   [Reserved
    #   Words](https://docs.aws.amazon.com/redshift/latest/dg/r_pg_keywords.html)
    #   in the Amazon Redshift Database Developer Guide.
    member master_username : ::String, "MasterUsername", required: true,
      query: {key: "MasterUsername", kind: :scalar}

    # The password associated with the admin user account for the cluster
    # that is being created.
    #
    # You can't use `MasterUserPassword` if `ManageMasterPassword` is
    # `true`.
    #
    # Constraints:
    #
    # - Must be between 8 and 64 characters in length.
    # - Must contain at least one uppercase letter.
    # - Must contain at least one lowercase letter.
    # - Must contain one number.
    # - Can be any printable ASCII character (ASCII code 33-126) except `'`
    #   (single quote), `"` (double quote), `\`, `/`, or `@`.
    member master_user_password : ::String, "MasterUserPassword",
      query: {key: "MasterUserPassword", kind: :scalar}

    # A list of security groups to be associated with this cluster.
    #
    # Default: The default cluster security group for Amazon Redshift.
    member cluster_security_groups : ::Array(::String), "ClusterSecurityGroups",
      query: {key: "ClusterSecurityGroups", kind: :list, member_name: "ClusterSecurityGroupName"}

    # A list of Virtual Private Cloud (VPC) security groups to be associated
    # with the cluster.
    #
    # Default: The default VPC security group is associated with the
    # cluster.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # The name of a cluster subnet group to be associated with this cluster.
    #
    # If this parameter is not provided the resulting cluster will be
    # deployed outside virtual private cloud (VPC).
    member cluster_subnet_group_name : ::String, "ClusterSubnetGroupName",
      query: {key: "ClusterSubnetGroupName", kind: :scalar}

    # The EC2 Availability Zone (AZ) in which you want Amazon Redshift to
    # provision the cluster. For example, if you have several EC2 instances
    # running in a specific Availability Zone, then you might want the
    # cluster to be provisioned in the same zone in order to decrease
    # network latency.
    #
    # Default: A random, system-chosen Availability Zone in the region that
    # is specified by the endpoint.
    #
    # Example: `us-east-2d`
    #
    # Constraint: The specified Availability Zone must be in the same region
    # as the current endpoint.
    member availability_zone : ::String, "AvailabilityZone",
      query: {key: "AvailabilityZone", kind: :scalar}

    # The weekly time range (in UTC) during which automated cluster
    # maintenance can occur.
    #
    # Format: `ddd:hh24:mi-ddd:hh24:mi`
    #
    # Default: A 30-minute window selected at random from an 8-hour block of
    # time per region, occurring on a random day of the week. For more
    # information about the time blocks for each region, see [Maintenance
    # Windows](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html#rs-maintenance-windows)
    # in Amazon Redshift Cluster Management Guide.
    #
    # Valid Days: Mon | Tue | Wed | Thu | Fri | Sat | Sun
    #
    # Constraints: Minimum 30-minute window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # The name of the parameter group to be associated with this cluster.
    #
    # Default: The default Amazon Redshift cluster parameter group. For
    # information about the default parameter group, go to [Working with
    # Amazon Redshift Parameter
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-parameter-groups.html)
    #
    # Constraints:
    #
    # - Must be 1 to 255 alphanumeric characters or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    member cluster_parameter_group_name : ::String, "ClusterParameterGroupName",
      query: {key: "ClusterParameterGroupName", kind: :scalar}

    # The number of days that automated snapshots are retained. If the value
    # is 0, automated snapshots are disabled. Even if automated snapshots
    # are disabled, you can still create manual snapshots when you want with
    # CreateClusterSnapshot.
    #
    # You can't disable automated snapshots for RG or RA3 node types. Set
    # the automated retention period from 1-35 days.
    #
    # Default: `1`
    #
    # Constraints: Must be a value from 0 to 35.
    member automated_snapshot_retention_period : ::Int32, "AutomatedSnapshotRetentionPeriod",
      query: {key: "AutomatedSnapshotRetentionPeriod", kind: :scalar}

    # The default number of days to retain a manual snapshot. If the value
    # is -1, the snapshot is retained indefinitely. This setting doesn't
    # change the retention period of existing snapshots.
    #
    # The value must be either -1 or an integer between 1 and 3,653.
    member manual_snapshot_retention_period : ::Int32, "ManualSnapshotRetentionPeriod",
      query: {key: "ManualSnapshotRetentionPeriod", kind: :scalar}

    # The port number on which the cluster accepts incoming connections.
    #
    # The cluster is accessible only via the JDBC and ODBC connection
    # strings. Part of the connection string requires the port on which the
    # cluster will listen for incoming connections.
    #
    # Default: `5439`
    #
    # Valid Values:
    #
    # - For clusters with RG or RA3 nodes - Select a port within the ranges
    #   `5431-5455` or `8191-8215`. (If you have an existing cluster with RG
    #   or RA3 nodes, it isn't required that you change the port to these
    #   ranges.)
    # - For clusters with dc2 nodes - Select a port within the range
    #   `1150-65535`.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The version of the Amazon Redshift engine software that you want to
    # deploy on the cluster.
    #
    # The version selected runs on all the nodes in the cluster.
    #
    # Constraints: Only version 1.0 is currently available.
    #
    # Example: `1.0`
    member cluster_version : ::String, "ClusterVersion",
      query: {key: "ClusterVersion", kind: :scalar}

    # If `true`, major version upgrades can be applied during the
    # maintenance window to the Amazon Redshift engine that is running on
    # the cluster.
    #
    # When a new major version of the Amazon Redshift engine is released,
    # you can request that the service automatically apply upgrades during
    # the maintenance window to the Amazon Redshift engine that is running
    # on your cluster.
    #
    # Default: `true`
    member allow_version_upgrade : ::Bool, "AllowVersionUpgrade",
      query: {key: "AllowVersionUpgrade", kind: :scalar}

    # The number of compute nodes in the cluster. This parameter is required
    # when the **ClusterType** parameter is specified as `multi-node`.
    #
    # For information about determining how many nodes you need, go to
    # [Working with
    # Clusters](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html#how-many-nodes)
    # in the *Amazon Redshift Cluster Management Guide*.
    #
    # If you don't specify this parameter, you get a single-node cluster.
    # When requesting a multi-node cluster, you must specify the number of
    # nodes that you want in the cluster.
    #
    # Default: `1`
    #
    # Constraints: Value must be at least 1 and no more than 100.
    member number_of_nodes : ::Int32, "NumberOfNodes",
      query: {key: "NumberOfNodes", kind: :scalar}

    # If `true`, the cluster can be accessed from a public network.
    #
    # Default: false
    member publicly_accessible : ::Bool, "PubliclyAccessible",
      query: {key: "PubliclyAccessible", kind: :scalar}

    # If `true`, the data in the cluster is encrypted at rest. If you set
    # the value on this parameter to `false`, the request will fail.
    #
    # Default: true
    member encrypted : ::Bool, "Encrypted",
      query: {key: "Encrypted", kind: :scalar}

    # Specifies the name of the HSM client certificate the Amazon Redshift
    # cluster uses to retrieve the data encryption keys stored in an HSM.
    member hsm_client_certificate_identifier : ::String, "HsmClientCertificateIdentifier",
      query: {key: "HsmClientCertificateIdentifier", kind: :scalar}

    # Specifies the name of the HSM configuration that contains the
    # information the Amazon Redshift cluster can use to retrieve and store
    # keys in an HSM.
    member hsm_configuration_identifier : ::String, "HsmConfigurationIdentifier",
      query: {key: "HsmConfigurationIdentifier", kind: :scalar}

    # The Elastic IP (EIP) address for the cluster.
    #
    # Constraints: The cluster must be provisioned in EC2-VPC and
    # publicly-accessible through an Internet gateway. Don't specify the
    # Elastic IP address for a publicly accessible cluster with availability
    # zone relocation turned on. For more information about provisioning
    # clusters in EC2-VPC, go to [Supported Platforms to Launch Your
    # Cluster](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html#cluster-platforms)
    # in the Amazon Redshift Cluster Management Guide.
    member elastic_ip : ::String, "ElasticIp",
      query: {key: "ElasticIp", kind: :scalar}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # The Key Management Service (KMS) key ID of the encryption key that you
    # want to use to encrypt data in the cluster.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # An option that specifies whether to create the cluster with enhanced
    # VPC routing enabled. To create a cluster that uses enhanced VPC
    # routing, the cluster must be in a VPC. For more information, see
    # [Enhanced VPC
    # Routing](https://docs.aws.amazon.com/redshift/latest/mgmt/enhanced-vpc-routing.html)
    # in the Amazon Redshift Cluster Management Guide.
    #
    # If this option is `true`, enhanced VPC routing is enabled.
    #
    # Default: false
    member enhanced_vpc_routing : ::Bool, "EnhancedVpcRouting",
      query: {key: "EnhancedVpcRouting", kind: :scalar}

    # Reserved.
    member additional_info : ::String, "AdditionalInfo",
      query: {key: "AdditionalInfo", kind: :scalar}

    # A list of Identity and Access Management (IAM) roles that can be used
    # by the cluster to access other Amazon Web Services services. You must
    # supply the IAM roles in their Amazon Resource Name (ARN) format.
    #
    # The maximum number of IAM roles that you can associate is subject to a
    # quota. For more information, go to [Quotas and
    # limits](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    member iam_roles : ::Array(::String), "IamRoles",
      query: {key: "IamRoles", kind: :list, member_name: "IamRoleArn"}

    # An optional parameter for the name of the maintenance track for the
    # cluster. If you don't provide a maintenance track name, the cluster is
    # assigned to the `current` track.
    member maintenance_track_name : ::String, "MaintenanceTrackName",
      query: {key: "MaintenanceTrackName", kind: :scalar}

    # A unique identifier for the snapshot schedule.
    member snapshot_schedule_identifier : ::String, "SnapshotScheduleIdentifier",
      query: {key: "SnapshotScheduleIdentifier", kind: :scalar}

    # The option to enable relocation for an Amazon Redshift cluster between
    # Availability Zones after the cluster is created.
    member availability_zone_relocation : ::Bool, "AvailabilityZoneRelocation",
      query: {key: "AvailabilityZoneRelocation", kind: :scalar}

    # This parameter is retired. It does not set the AQUA configuration
    # status. Amazon Redshift automatically determines whether to use AQUA
    # (Advanced Query Accelerator).
    member aqua_configuration_status : (AWS::Redshift::AquaConfigurationStatus | ::String), "AquaConfigurationStatus",
      query: {key: "AquaConfigurationStatus", kind: :scalar}

    # The Amazon Resource Name (ARN) for the IAM role that was set as
    # default for the cluster when the cluster was created.
    member default_iam_role_arn : ::String, "DefaultIamRoleArn",
      query: {key: "DefaultIamRoleArn", kind: :scalar}

    # A flag that specifies whether to load sample data once the cluster is
    # created.
    member load_sample_data : ::String, "LoadSampleData",
      query: {key: "LoadSampleData", kind: :scalar}

    # If `true`, Amazon Redshift uses Secrets Manager to manage this
    # cluster's admin credentials. You can't use `MasterUserPassword` if
    # `ManageMasterPassword` is true. If `ManageMasterPassword` is false or
    # not set, Amazon Redshift uses `MasterUserPassword` for the admin user
    # account's password.
    member manage_master_password : ::Bool, "ManageMasterPassword",
      query: {key: "ManageMasterPassword", kind: :scalar}

    # The ID of the Key Management Service (KMS) key used to encrypt and
    # store the cluster's admin credentials secret. You can only use this
    # parameter if `ManageMasterPassword` is true.
    member master_password_secret_kms_key_id : ::String, "MasterPasswordSecretKmsKeyId",
      query: {key: "MasterPasswordSecretKmsKeyId", kind: :scalar}

    # The IP address types that the cluster supports. Possible values are
    # `ipv4` and `dualstack`.
    member ip_address_type : ::String, "IpAddressType",
      query: {key: "IpAddressType", kind: :scalar}

    # If true, Amazon Redshift will deploy the cluster in two Availability
    # Zones (AZ).
    member multi_az : ::Bool, "MultiAZ",
      query: {key: "MultiAZ", kind: :scalar}

    # The Amazon resource name (ARN) of the Amazon Redshift IAM Identity
    # Center application.
    member redshift_idc_application_arn : ::String, "RedshiftIdcApplicationArn",
      query: {key: "RedshiftIdcApplicationArn", kind: :scalar}

    # The name of the Glue data catalog that will be associated with the
    # cluster enabled with Amazon Redshift federated permissions.
    #
    # Constraints:
    #
    # - Must contain at least one lowercase letter.
    # - Can only contain lowercase letters (a-z), numbers (0-9), underscores
    #   (_), and hyphens (-).
    #
    # Pattern: `^[a-z0-9_-]*[a-z]+[a-z0-9_-]*$`
    #
    # Example: `my-catalog_01`
    member catalog_name : ::String, "CatalogName",
      query: {key: "CatalogName", kind: :scalar}

    # If `true`, allocates additional compute resources for running
    # automatic optimization operations.
    #
    # Default: false
    member extra_compute_for_automatic_optimization : ::Bool, "ExtraComputeForAutomaticOptimization",
      query: {key: "ExtraComputeForAutomaticOptimization", kind: :scalar}

    # The identity configuration for the cluster.
    member identity_configuration : AWS::Redshift::IdentityConfiguration, "IdentityConfiguration",
      query: {key: "IdentityConfiguration", kind: :nested}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " db_name="
      @db_name.inspect(io)
      io << ", cluster_identifier="
      @cluster_identifier.inspect(io)
      io << ", cluster_type="
      @cluster_type.inspect(io)
      io << ", node_type="
      @node_type.inspect(io)
      io << ", master_username="
      @master_username.inspect(io)
      io << ", master_user_password="
      io << "[REDACTED]"
      io << ", cluster_security_groups="
      @cluster_security_groups.inspect(io)
      io << ", vpc_security_group_ids="
      @vpc_security_group_ids.inspect(io)
      io << ", cluster_subnet_group_name="
      @cluster_subnet_group_name.inspect(io)
      io << ", availability_zone="
      @availability_zone.inspect(io)
      io << ", preferred_maintenance_window="
      @preferred_maintenance_window.inspect(io)
      io << ", cluster_parameter_group_name="
      @cluster_parameter_group_name.inspect(io)
      io << ", automated_snapshot_retention_period="
      @automated_snapshot_retention_period.inspect(io)
      io << ", manual_snapshot_retention_period="
      @manual_snapshot_retention_period.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", cluster_version="
      @cluster_version.inspect(io)
      io << ", allow_version_upgrade="
      @allow_version_upgrade.inspect(io)
      io << ", number_of_nodes="
      @number_of_nodes.inspect(io)
      io << ", publicly_accessible="
      @publicly_accessible.inspect(io)
      io << ", encrypted="
      @encrypted.inspect(io)
      io << ", hsm_client_certificate_identifier="
      @hsm_client_certificate_identifier.inspect(io)
      io << ", hsm_configuration_identifier="
      @hsm_configuration_identifier.inspect(io)
      io << ", elastic_ip="
      @elastic_ip.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", enhanced_vpc_routing="
      @enhanced_vpc_routing.inspect(io)
      io << ", additional_info="
      @additional_info.inspect(io)
      io << ", iam_roles="
      @iam_roles.inspect(io)
      io << ", maintenance_track_name="
      @maintenance_track_name.inspect(io)
      io << ", snapshot_schedule_identifier="
      @snapshot_schedule_identifier.inspect(io)
      io << ", availability_zone_relocation="
      @availability_zone_relocation.inspect(io)
      io << ", aqua_configuration_status="
      @aqua_configuration_status.inspect(io)
      io << ", default_iam_role_arn="
      @default_iam_role_arn.inspect(io)
      io << ", load_sample_data="
      @load_sample_data.inspect(io)
      io << ", manage_master_password="
      @manage_master_password.inspect(io)
      io << ", master_password_secret_kms_key_id="
      @master_password_secret_kms_key_id.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ", multi_az="
      @multi_az.inspect(io)
      io << ", redshift_idc_application_arn="
      @redshift_idc_application_arn.inspect(io)
      io << ", catalog_name="
      @catalog_name.inspect(io)
      io << ", extra_compute_for_automatic_optimization="
      @extra_compute_for_automatic_optimization.inspect(io)
      io << ", identity_configuration="
      @identity_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cluster parameter group.
    #
    # Constraints:
    #
    # - Must be 1 to 255 alphanumeric characters or hyphens
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    # - Must be unique withing your Amazon Web Services account.
    #
    # **Note:**
    #
    # This value is stored as a lower-case string.
    member parameter_group_name : ::String, "ParameterGroupName", required: true,
      query: {key: "ParameterGroupName", kind: :scalar}

    # **Required.**
    # The Amazon Redshift engine version to which the cluster parameter
    # group applies. The cluster engine version determines the set of
    # parameters.
    #
    # To get a list of valid parameter group family names, you can call
    # DescribeClusterParameterGroups. By default, Amazon Redshift returns a
    # list of all the parameter groups that are owned by your Amazon Web
    # Services account, including the default parameter groups for each
    # Amazon Redshift engine version. The parameter group family names
    # associated with the default parameter groups provide you the valid
    # values. For example, a valid family name is "redshift-1.0".
    member parameter_group_family : ::String, "ParameterGroupFamily", required: true,
      query: {key: "ParameterGroupFamily", kind: :scalar}

    # **Required.**
    # A description of the parameter group.
    member description : ::String, "Description", required: true,
      query: {key: "Description", kind: :scalar}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateClusterParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster_parameter_group : AWS::Redshift::ClusterParameterGroup, "ClusterParameterGroup",
      xml_read: {name: "ClusterParameterGroup", kind: :struct}

    define_shape_methods
  end

  class CreateClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateClusterSecurityGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name for the security group. Amazon Redshift stores the value as a
    # lowercase string.
    #
    # Constraints:
    #
    # - Must contain no more than 255 alphanumeric characters or hyphens.
    # - Must not be "Default".
    # - Must be unique for all security groups that are created by your
    #   Amazon Web Services account.
    #
    # Example: `examplesecuritygroup`
    member cluster_security_group_name : ::String, "ClusterSecurityGroupName", required: true,
      query: {key: "ClusterSecurityGroupName", kind: :scalar}

    # **Required.**
    # A description for the security group.
    member description : ::String, "Description", required: true,
      query: {key: "Description", kind: :scalar}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateClusterSecurityGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster_security_group : AWS::Redshift::ClusterSecurityGroup, "ClusterSecurityGroup",
      xml_read: {name: "ClusterSecurityGroup", kind: :struct}

    define_shape_methods
  end

  class CreateClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A unique identifier for the snapshot that you are requesting. This
    # identifier must be unique for all snapshots within the Amazon Web
    # Services account.
    #
    # Constraints:
    #
    # - Cannot be null, empty, or blank
    # - Must contain from 1 to 255 alphanumeric characters or hyphens
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    #
    # Example: `my-snapshot-id`
    member snapshot_identifier : ::String, "SnapshotIdentifier", required: true,
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # **Required.**
    # The cluster identifier for which you want a snapshot.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The number of days that a manual snapshot is retained. If the value is
    # -1, the manual snapshot is retained indefinitely.
    #
    # The value must be either -1 or an integer between 1 and 3,653.
    #
    # The default value is -1.
    member manual_snapshot_retention_period : ::Int32, "ManualSnapshotRetentionPeriod",
      query: {key: "ManualSnapshotRetentionPeriod", kind: :scalar}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member snapshot : AWS::Redshift::Snapshot, "Snapshot",
      xml_read: {name: "Snapshot", kind: :struct}

    define_shape_methods
  end

  class CreateClusterSubnetGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name for the subnet group. Amazon Redshift stores the value as a
    # lowercase string.
    #
    # Constraints:
    #
    # - Must contain no more than 255 alphanumeric characters or hyphens.
    # - Must not be "Default".
    # - Must be unique for all subnet groups that are created by your Amazon
    #   Web Services account.
    #
    # Example: `examplesubnetgroup`
    member cluster_subnet_group_name : ::String, "ClusterSubnetGroupName", required: true,
      query: {key: "ClusterSubnetGroupName", kind: :scalar}

    # **Required.**
    # A description for the subnet group.
    member description : ::String, "Description", required: true,
      query: {key: "Description", kind: :scalar}

    # **Required.**
    # An array of VPC subnet IDs. A maximum of 20 subnets can be modified in
    # a single request.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true,
      query: {key: "SubnetIds", kind: :list, member_name: "SubnetIdentifier"}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateClusterSubnetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster_subnet_group : AWS::Redshift::ClusterSubnetGroup, "ClusterSubnetGroup",
      xml_read: {name: "ClusterSubnetGroup", kind: :struct}

    define_shape_methods
  end

  class CreateCustomDomainAssociationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The custom domain name for a custom domain association.
    member custom_domain_name : ::String, "CustomDomainName", required: true,
      query: {key: "CustomDomainName", kind: :scalar}

    # **Required.**
    # The certificate Amazon Resource Name (ARN) for the custom domain name
    # association.
    member custom_domain_certificate_arn : ::String, "CustomDomainCertificateArn", required: true,
      query: {key: "CustomDomainCertificateArn", kind: :scalar}

    # **Required.**
    # The cluster identifier that the custom domain is associated with.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class CreateCustomDomainAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The custom domain name for the association result.
    member custom_domain_name : ::String, "CustomDomainName",
      xml_read: {name: "CustomDomainName", kind: :read_text}

    # The Amazon Resource Name (ARN) for the certificate associated with the
    # custom domain name.
    member custom_domain_certificate_arn : ::String, "CustomDomainCertificateArn",
      xml_read: {name: "CustomDomainCertificateArn", kind: :read_text}

    # The identifier of the cluster that the custom domain is associated
    # with.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The expiration time for the certificate for the custom domain.
    member custom_domain_cert_expiry_time : ::String, "CustomDomainCertExpiryTime",
      xml_read: {name: "CustomDomainCertExpiryTime", kind: :read_text}

    define_shape_methods
  end

  class CreateEndpointAccessMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The cluster identifier of the cluster to access.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The Amazon Web Services account ID of the owner of the cluster. This
    # is only required if the cluster is in another Amazon Web Services
    # account.
    member resource_owner : ::String, "ResourceOwner",
      query: {key: "ResourceOwner", kind: :scalar}

    # **Required.**
    # The Redshift-managed VPC endpoint name.
    #
    # An endpoint name must contain 1-30 characters. Valid characters are
    # A-Z, a-z, 0-9, and hyphen(-). The first character must be a letter.
    # The name can't contain two consecutive hyphens or end with a hyphen.
    member endpoint_name : ::String, "EndpointName", required: true,
      query: {key: "EndpointName", kind: :scalar}

    # **Required.**
    # The subnet group from which Amazon Redshift chooses the subnet to
    # deploy the endpoint.
    member subnet_group_name : ::String, "SubnetGroupName", required: true,
      query: {key: "SubnetGroupName", kind: :scalar}

    # The security group that defines the ports, protocols, and sources for
    # inbound traffic that you are authorizing into your endpoint.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    define_shape_methods
  end

  class CreateEventSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the event subscription to be created.
    #
    # Constraints:
    #
    # - Cannot be null, empty, or blank.
    # - Must contain from 1 to 255 alphanumeric characters or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS topic used to
    # transmit the event notifications. The ARN is created by Amazon SNS
    # when you create a topic and subscribe to it.
    member sns_topic_arn : ::String, "SnsTopicArn", required: true,
      query: {key: "SnsTopicArn", kind: :scalar}

    # The type of source that will be generating the events. For example, if
    # you want to be notified of events generated by a cluster, you would
    # set this parameter to cluster. If this value is not specified, events
    # are returned for all Amazon Redshift objects in your Amazon Web
    # Services account. You must specify a source type in order to specify
    # source IDs.
    #
    # Valid values: cluster, cluster-parameter-group,
    # cluster-security-group, cluster-snapshot, and scheduled-action.
    member source_type : ::String, "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # A list of one or more identifiers of Amazon Redshift source objects.
    # All of the objects must be of the same type as was specified in the
    # source type parameter. The event subscription will return only events
    # generated by the specified objects. If not specified, then events are
    # returned for all objects within the source type specified.
    #
    # Example: my-cluster-1, my-cluster-2
    #
    # Example: my-snapshot-20131010
    member source_ids : ::Array(::String), "SourceIds",
      query: {key: "SourceIds", kind: :list, member_name: "SourceId"}

    # Specifies the Amazon Redshift event categories to be published by the
    # event notification subscription.
    #
    # Values: configuration, management, monitoring, security, pending
    member event_categories : ::Array(::String), "EventCategories",
      query: {key: "EventCategories", kind: :list, member_name: "EventCategory"}

    # Specifies the Amazon Redshift event severity to be published by the
    # event notification subscription.
    #
    # Values: ERROR, INFO
    member severity : ::String, "Severity",
      query: {key: "Severity", kind: :scalar}

    # A boolean value; set to `true` to activate the subscription, and set
    # to `false` to create the subscription but not activate it.
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateEventSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::Redshift::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  class CreateHsmClientCertificateMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier to be assigned to the new HSM client certificate that
    # the cluster will use to connect to the HSM to use the database
    # encryption keys.
    member hsm_client_certificate_identifier : ::String, "HsmClientCertificateIdentifier", required: true,
      query: {key: "HsmClientCertificateIdentifier", kind: :scalar}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateHsmClientCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member hsm_client_certificate : AWS::Redshift::HsmClientCertificate, "HsmClientCertificate",
      xml_read: {name: "HsmClientCertificate", kind: :struct}

    define_shape_methods
  end

  class CreateHsmConfigurationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier to be assigned to the new Amazon Redshift HSM
    # configuration.
    member hsm_configuration_identifier : ::String, "HsmConfigurationIdentifier", required: true,
      query: {key: "HsmConfigurationIdentifier", kind: :scalar}

    # **Required.**
    # A text description of the HSM configuration to be created.
    member description : ::String, "Description", required: true,
      query: {key: "Description", kind: :scalar}

    # **Required.**
    # The IP address that the Amazon Redshift cluster must use to access the
    # HSM.
    member hsm_ip_address : ::String, "HsmIpAddress", required: true,
      query: {key: "HsmIpAddress", kind: :scalar}

    # **Required.**
    # The name of the partition in the HSM where the Amazon Redshift
    # clusters will store their database encryption keys.
    member hsm_partition_name : ::String, "HsmPartitionName", required: true,
      query: {key: "HsmPartitionName", kind: :scalar}

    # **Required.**
    # The password required to access the HSM partition.
    member hsm_partition_password : ::String, "HsmPartitionPassword", required: true,
      query: {key: "HsmPartitionPassword", kind: :scalar}

    # **Required.**
    # The HSMs public certificate file. When using Cloud HSM, the file name
    # is server.pem.
    member hsm_server_public_certificate : ::String, "HsmServerPublicCertificate", required: true,
      query: {key: "HsmServerPublicCertificate", kind: :scalar}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateHsmConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member hsm_configuration : AWS::Redshift::HsmConfiguration, "HsmConfiguration",
      xml_read: {name: "HsmConfiguration", kind: :struct}

    define_shape_methods
  end

  class CreateIntegrationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the database to use as the source
    # for replication.
    member source_arn : ::String, "SourceArn", required: true,
      query: {key: "SourceArn", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Redshift data warehouse
    # to use as the target for replication.
    member target_arn : ::String, "TargetArn", required: true,
      query: {key: "TargetArn", kind: :scalar}

    # **Required.**
    # The name of the integration.
    member integration_name : ::String, "IntegrationName", required: true,
      query: {key: "IntegrationName", kind: :scalar}

    # An Key Management Service (KMS) key identifier for the key to use to
    # encrypt the integration. If you don't specify an encryption key, the
    # default Amazon Web Services owned key is used.
    member kms_key_id : ::String, "KMSKeyId",
      query: {key: "KMSKeyId", kind: :scalar}

    # A list of tags.
    member tag_list : ::Array(AWS::Redshift::Tag), "TagList",
      query: {key: "TagList", kind: :list, member_name: "Tag"}

    # An optional set of non-secret key–value pairs that contains
    # additional contextual information about the data. For more
    # information, see [Encryption
    # context](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#encrypt_context)
    # in the *Amazon Web Services Key Management Service Developer Guide*.
    #
    # You can only include this parameter if you specify the `KMSKeyId`
    # parameter.
    member additional_encryption_context : ::Hash(::String, ::String), "AdditionalEncryptionContext",
      query: {key: "AdditionalEncryptionContext", kind: :map}

    # A description of the integration.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    define_shape_methods
  end

  class CreateQev2IdcApplicationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Identity Center instance
    # used to create the Amazon Redshift Query Editor (QEV2) managed
    # application.
    member idc_instance_arn : ::String, "IdcInstanceArn", required: true,
      query: {key: "IdcInstanceArn", kind: :scalar}

    # **Required.**
    # The name of the Amazon Redshift Query Editor (QEV2) application in IAM
    # Identity Center.
    member qev2_idc_application_name : ::String, "Qev2IdcApplicationName", required: true,
      query: {key: "Qev2IdcApplicationName", kind: :scalar}

    # **Required.**
    # The display name for the Amazon Redshift Query Editor (QEV2) IAM
    # Identity Center application. It appears in the console.
    member idc_display_name : ::String, "IdcDisplayName", required: true,
      query: {key: "IdcDisplayName", kind: :scalar}

    # A list of tags to associate with the application. Tags are key-value
    # pairs that you can use to organize and identify your resources.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateQev2IdcApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member qev2_idc_application : AWS::Redshift::Qev2IdcApplication, "Qev2IdcApplication",
      xml_read: {name: "Qev2IdcApplication", kind: :struct}

    define_shape_methods
  end

  class CreateRedshiftIdcApplicationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon resource name (ARN) of the IAM Identity Center instance
    # where Amazon Redshift creates a new managed application.
    member idc_instance_arn : ::String, "IdcInstanceArn", required: true,
      query: {key: "IdcInstanceArn", kind: :scalar}

    # **Required.**
    # The name of the Redshift application in IAM Identity Center.
    member redshift_idc_application_name : ::String, "RedshiftIdcApplicationName", required: true,
      query: {key: "RedshiftIdcApplicationName", kind: :scalar}

    # The namespace for the Amazon Redshift IAM Identity Center application
    # instance. It determines which managed application verifies the
    # connection token.
    member identity_namespace : ::String, "IdentityNamespace",
      query: {key: "IdentityNamespace", kind: :scalar}

    # **Required.**
    # The display name for the Amazon Redshift IAM Identity Center
    # application instance. It appears in the console.
    member idc_display_name : ::String, "IdcDisplayName", required: true,
      query: {key: "IdcDisplayName", kind: :scalar}

    # **Required.**
    # The IAM role ARN for the Amazon Redshift IAM Identity Center
    # application instance. It has the required permissions to be assumed
    # and invoke the IDC Identity Center API.
    member iam_role_arn : ::String, "IamRoleArn", required: true,
      query: {key: "IamRoleArn", kind: :scalar}

    # The token issuer list for the Amazon Redshift IAM Identity Center
    # application instance.
    member authorized_token_issuer_list : ::Array(AWS::Redshift::AuthorizedTokenIssuer), "AuthorizedTokenIssuerList",
      query: {key: "AuthorizedTokenIssuerList", kind: :list}

    # A collection of service integrations for the Redshift IAM Identity
    # Center application.
    member service_integrations : ::Array(AWS::Redshift::ServiceIntegrationsUnion::Type), "ServiceIntegrations",
      query: {key: "ServiceIntegrations", kind: :list}

    # The type of application being created. Valid values are `None` or
    # `Lakehouse`. Use `Lakehouse` to enable Amazon Redshift federated
    # permissions on cluster.
    member application_type : (AWS::Redshift::ApplicationType | ::String), "ApplicationType",
      query: {key: "ApplicationType", kind: :scalar}

    # A list of tags.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # A list of tags keys that Redshift Identity Center applications copy to
    # IAM Identity Center. For each input key, the tag corresponding to the
    # key-value pair is propagated.
    member sso_tag_keys : ::Array(::String), "SsoTagKeys",
      query: {key: "SsoTagKeys", kind: :list, member_name: "TagKey"}

    define_shape_methods
  end

  class CreateRedshiftIdcApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member redshift_idc_application : AWS::Redshift::RedshiftIdcApplication, "RedshiftIdcApplication",
      xml_read: {name: "RedshiftIdcApplication", kind: :struct}

    define_shape_methods
  end

  class CreateScheduledActionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the scheduled action. The name must be unique within an
    # account. For more information about this parameter, see
    # ScheduledAction.
    member scheduled_action_name : ::String, "ScheduledActionName", required: true,
      query: {key: "ScheduledActionName", kind: :scalar}

    # **Required.**
    # A JSON format string of the Amazon Redshift API operation with input
    # parameters. For more information about this parameter, see
    # ScheduledAction.
    member target_action : AWS::Redshift::ScheduledActionType, "TargetAction", required: true,
      query: {key: "TargetAction", kind: :nested}

    # **Required.**
    # The schedule in `at( )` or `cron( )` format. For more information
    # about this parameter, see ScheduledAction.
    member schedule : ::String, "Schedule", required: true,
      query: {key: "Schedule", kind: :scalar}

    # **Required.**
    # The IAM role to assume to run the target action. For more information
    # about this parameter, see ScheduledAction.
    member iam_role : ::String, "IamRole", required: true,
      query: {key: "IamRole", kind: :scalar}

    # The description of the scheduled action.
    member scheduled_action_description : ::String, "ScheduledActionDescription",
      query: {key: "ScheduledActionDescription", kind: :scalar}

    # The start time in UTC of the scheduled action. Before this time, the
    # scheduled action does not trigger. For more information about this
    # parameter, see ScheduledAction.
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # The end time in UTC of the scheduled action. After this time, the
    # scheduled action does not trigger. For more information about this
    # parameter, see ScheduledAction.
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # If true, the schedule is enabled. If false, the scheduled action does
    # not trigger. For more information about `state` of the scheduled
    # action, see ScheduledAction.
    member enable : ::Bool, "Enable",
      query: {key: "Enable", kind: :scalar}

    define_shape_methods
  end

  # The result of the `CreateSnapshotCopyGrant` action.
  class CreateSnapshotCopyGrantMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the snapshot copy grant. This name must be unique in the
    # region for the Amazon Web Services account.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 alphanumeric characters or hyphens.
    # - Alphabetic characters must be lowercase.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    # - Must be unique for all clusters within an Amazon Web Services
    #   account.
    member snapshot_copy_grant_name : ::String, "SnapshotCopyGrantName", required: true,
      query: {key: "SnapshotCopyGrantName", kind: :scalar}

    # The unique identifier of the encrypted symmetric key to which to grant
    # Amazon Redshift permission. If no key is specified, the default key is
    # used.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateSnapshotCopyGrantResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member snapshot_copy_grant : AWS::Redshift::SnapshotCopyGrant, "SnapshotCopyGrant",
      xml_read: {name: "SnapshotCopyGrant", kind: :struct}

    define_shape_methods
  end

  class CreateSnapshotScheduleMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The definition of the snapshot schedule. The definition is made up of
    # schedule expressions, for example "cron(30 12 *)" or "rate(12 hours)".
    member schedule_definitions : ::Array(::String), "ScheduleDefinitions",
      query: {key: "ScheduleDefinitions", kind: :list, member_name: "ScheduleDefinition"}

    # A unique identifier for a snapshot schedule. Only alphanumeric
    # characters are allowed for the identifier.
    member schedule_identifier : ::String, "ScheduleIdentifier",
      query: {key: "ScheduleIdentifier", kind: :scalar}

    # The description of the snapshot schedule.
    member schedule_description : ::String, "ScheduleDescription",
      query: {key: "ScheduleDescription", kind: :scalar}

    # An optional set of tags you can use to search for the schedule.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    member dry_run : ::Bool, "DryRun",
      query: {key: "DryRun", kind: :scalar}

    member next_invocations : ::Int32, "NextInvocations",
      query: {key: "NextInvocations", kind: :scalar}

    define_shape_methods
  end

  # Contains the output from the `CreateTags` action.
  class CreateTagsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) to which you want to add the tag or
    # tags. For example, `arn:aws:redshift:us-east-2:123456789:cluster:t1`.
    member resource_name : ::String, "ResourceName", required: true,
      query: {key: "ResourceName", kind: :scalar}

    # **Required.**
    # One or more name/value pairs to add as tags to the specified resource.
    # Each tag name is passed in with the parameter `Key` and the
    # corresponding value is passed in with the parameter `Value`. The `Key`
    # and `Value` parameters are separated by a comma (,). Separate multiple
    # tags with a space. For example, `--tags "Key"="owner","Value"="admin"
    # "Key"="environment","Value"="test" "Key"="version","Value"="1.0"`.
    member tags : ::Array(AWS::Redshift::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateUsageLimitMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster that you want to limit usage.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # **Required.**
    # The Amazon Redshift feature that you want to limit.
    member feature_type : (AWS::Redshift::UsageLimitFeatureType | ::String), "FeatureType", required: true,
      query: {key: "FeatureType", kind: :scalar}

    # **Required.**
    # The type of limit. Depending on the feature type, this can be based on
    # a time duration or data size. If `FeatureType` is `spectrum`, then
    # `LimitType` must be `data-scanned`. If `FeatureType` is
    # `concurrency-scaling`, then `LimitType` must be `time`. If
    # `FeatureType` is `cross-region-datasharing`, then `LimitType` must be
    # `data-scanned`. If `FeatureType` is
    # `extra-compute-for-automatic-optimization`, then `LimitType` must be
    # `time`.
    member limit_type : (AWS::Redshift::UsageLimitLimitType | ::String), "LimitType", required: true,
      query: {key: "LimitType", kind: :scalar}

    # **Required.**
    # The limit amount. If time-based, this amount is in minutes. If
    # data-based, this amount is in terabytes (TB). The value must be a
    # positive number.
    member amount : ::Int64, "Amount", required: true,
      query: {key: "Amount", kind: :scalar}

    # The time period that the amount applies to. A `weekly` period begins
    # on Sunday. The default is `monthly`.
    member period : (AWS::Redshift::UsageLimitPeriod | ::String), "Period",
      query: {key: "Period", kind: :scalar}

    # The action that Amazon Redshift takes when the limit is reached. The
    # default is log. For more information about this parameter, see
    # UsageLimit.
    member breach_action : (AWS::Redshift::UsageLimitBreachAction | ::String), "BreachAction",
      query: {key: "BreachAction", kind: :scalar}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  # An error occurred when an attempt was made to change the custom domain
  # association.
  class CustomCnameAssociationFault < ServiceError
    query_error
  end

  # An error occurred. The custom domain name couldn't be found.
  class CustomDomainAssociationNotFoundFault < ServiceError
    query_error
  end

  class CustomDomainAssociationsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The marker for the custom domain association.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # The associations for the custom domain.
    member associations : ::Array(AWS::Redshift::Association), "Associations",
      xml_read: {name: "Associations", kind: :list, elem: :struct}

    define_shape_methods
  end

  class CustomerStorageMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The total amount of storage currently used for snapshots.
    member total_backup_size_in_mega_bytes : ::Float64, "TotalBackupSizeInMegaBytes",
      xml_read: {name: "TotalBackupSizeInMegaBytes", kind: :read_f64}

    # The total amount of storage currently provisioned.
    member total_provisioned_storage_in_mega_bytes : ::Float64, "TotalProvisionedStorageInMegaBytes",
      xml_read: {name: "TotalProvisionedStorageInMegaBytes", kind: :read_f64}

    define_shape_methods
  end

  class DataShare
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the datashare that the consumer is
    # to use.
    member data_share_arn : ::String, "DataShareArn",
      xml_read: {name: "DataShareArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the producer namespace.
    member producer_arn : ::String, "ProducerArn",
      xml_read: {name: "ProducerArn", kind: :read_text}

    # A value that specifies whether the datashare can be shared to a
    # publicly accessible cluster.
    member allow_publicly_accessible_consumers : ::Bool, "AllowPubliclyAccessibleConsumers",
      xml_read: {name: "AllowPubliclyAccessibleConsumers", kind: :read_bool}

    # A value that specifies when the datashare has an association between
    # producer and data consumers.
    member data_share_associations : ::Array(AWS::Redshift::DataShareAssociation), "DataShareAssociations",
      xml_read: {name: "DataShareAssociations", kind: :list, elem: :struct}

    # The identifier of a datashare to show its managing entity.
    member managed_by : ::String, "ManagedBy",
      xml_read: {name: "ManagedBy", kind: :read_text}

    # The type of the datashare created by RegisterNamespace.
    member data_share_type : (AWS::Redshift::DataShareType | ::String), "DataShareType",
      xml_read: {name: "DataShareType", kind: :enum}

    define_shape_methods
  end

  # The association of a datashare from a producer account with a data
  # consumer.
  class DataShareAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the consumer accounts that have an association with a
    # producer datashare.
    member consumer_identifier : ::String, "ConsumerIdentifier",
      xml_read: {name: "ConsumerIdentifier", kind: :read_text}

    # The status of the datashare that is associated.
    member status : (AWS::Redshift::DataShareStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The Amazon Web Services Region of the consumer accounts that have an
    # association with a producer datashare.
    member consumer_region : ::String, "ConsumerRegion",
      xml_read: {name: "ConsumerRegion", kind: :read_text}

    # The creation date of the datashare that is associated.
    member created_date : ::Time, "CreatedDate",
      xml_read: {name: "CreatedDate", kind: :read_time}

    # The status change data of the datashare that is associated.
    member status_change_date : ::Time, "StatusChangeDate",
      xml_read: {name: "StatusChangeDate", kind: :read_time}

    # Specifies whether write operations were allowed during data share
    # authorization.
    member producer_allowed_writes : ::Bool, "ProducerAllowedWrites",
      xml_read: {name: "ProducerAllowedWrites", kind: :read_bool}

    # Specifies whether write operations were allowed during data share
    # association.
    member consumer_accepted_writes : ::Bool, "ConsumerAcceptedWrites",
      xml_read: {name: "ConsumerAcceptedWrites", kind: :read_bool}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::DataShareStatus, DataShareStatus,
    {Active, "ACTIVE", ""},
    {PendingAuthorization, "PENDING_AUTHORIZATION", ""},
    {Authorized, "AUTHORIZED", ""},
    {Deauthorized, "DEAUTHORIZED", ""},
    {Rejected, "REJECTED", ""},
    {Available, "AVAILABLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Redshift::DataShareStatusForConsumer, DataShareStatusForConsumer,
    {Active, "ACTIVE", ""},
    {Available, "AVAILABLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Redshift::DataShareStatusForProducer, DataShareStatusForProducer,
    {Active, "ACTIVE", ""},
    {Authorized, "AUTHORIZED", ""},
    {PendingAuthorization, "PENDING_AUTHORIZATION", ""},
    {Deauthorized, "DEAUTHORIZED", ""},
    {Rejected, "REJECTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Redshift::DataShareType, DataShareType,
    {Internal, "INTERNAL", ""},
  )

  # Describes the status of a cluster while it is in the process of resizing
  # with an incremental resize.
  class DataTransferProgress
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Describes the status of the cluster. While the transfer is in progress
    # the status is `transferringdata`.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # Describes the data transfer rate in MB's per second.
    member current_rate_in_mega_bytes_per_second : ::Float64, "CurrentRateInMegaBytesPerSecond",
      xml_read: {name: "CurrentRateInMegaBytesPerSecond", kind: :read_f64}

    # Describes the total amount of data to be transfered in megabytes.
    member total_data_in_mega_bytes : ::Int64, "TotalDataInMegaBytes",
      xml_read: {name: "TotalDataInMegaBytes", kind: :read_i64}

    # Describes the total amount of data that has been transfered in MB's.
    member data_transferred_in_mega_bytes : ::Int64, "DataTransferredInMegaBytes",
      xml_read: {name: "DataTransferredInMegaBytes", kind: :read_i64}

    # Describes the estimated number of seconds remaining to complete the
    # transfer.
    member estimated_time_to_completion_in_seconds : ::Int64, "EstimatedTimeToCompletionInSeconds",
      xml_read: {name: "EstimatedTimeToCompletionInSeconds", kind: :read_i64}

    # Describes the number of seconds that have elapsed during the data
    # transfer.
    member elapsed_time_in_seconds : ::Int64, "ElapsedTimeInSeconds",
      xml_read: {name: "ElapsedTimeInSeconds", kind: :read_i64}

    define_shape_methods
  end

  class DeauthorizeDataShareMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The namespace Amazon Resource Name (ARN) of the datashare to remove
    # authorization from.
    member data_share_arn : ::String, "DataShareArn", required: true,
      query: {key: "DataShareArn", kind: :scalar}

    # **Required.**
    # The identifier of the data consumer that is to have authorization
    # removed from the datashare. This identifier is an Amazon Web Services
    # account ID or a keyword, such as ADX.
    member consumer_identifier : ::String, "ConsumerIdentifier", required: true,
      query: {key: "ConsumerIdentifier", kind: :scalar}

    define_shape_methods
  end

  # Describes the default cluster parameters for a parameter group family.
  class DefaultClusterParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cluster parameter group family to which the engine
    # default parameters apply.
    member parameter_group_family : ::String, "ParameterGroupFamily",
      xml_read: {name: "ParameterGroupFamily", kind: :read_text}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # The list of cluster default parameters.
    member parameters : ::Array(AWS::Redshift::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes a deferred maintenance window
  class DeferredMaintenanceWindow
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique identifier for the maintenance window.
    member defer_maintenance_identifier : ::String, "DeferMaintenanceIdentifier",
      xml_read: {name: "DeferMaintenanceIdentifier", kind: :read_text}

    # A timestamp for the beginning of the time period when we defer
    # maintenance.
    member defer_maintenance_start_time : ::Time, "DeferMaintenanceStartTime",
      xml_read: {name: "DeferMaintenanceStartTime", kind: :read_time}

    # A timestamp for the end of the time period when we defer maintenance.
    member defer_maintenance_end_time : ::Time, "DeferMaintenanceEndTime",
      xml_read: {name: "DeferMaintenanceEndTime", kind: :read_time}

    define_shape_methods
  end

  class DeleteAuthenticationProfileMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the authentication profile to delete.
    member authentication_profile_name : ::String, "AuthenticationProfileName", required: true,
      query: {key: "AuthenticationProfileName", kind: :scalar}

    define_shape_methods
  end

  class DeleteAuthenticationProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the authentication profile that was deleted.
    member authentication_profile_name : ::String, "AuthenticationProfileName",
      xml_read: {name: "AuthenticationProfileName", kind: :read_text}

    define_shape_methods
  end

  class DeleteClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster to be deleted.
    #
    # Constraints:
    #
    # - Must contain lowercase characters.
    # - Must contain from 1 to 63 alphanumeric characters or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # Determines whether a final snapshot of the cluster is created before
    # Amazon Redshift deletes the cluster. If `true`, a final cluster
    # snapshot is not created. If `false`, a final cluster snapshot is
    # created before the cluster is deleted.
    #
    # **Note:**
    #
    # The *FinalClusterSnapshotIdentifier* parameter must be specified if
    # *SkipFinalClusterSnapshot* is `false`.
    #
    # Default: `false`
    member skip_final_cluster_snapshot : ::Bool, "SkipFinalClusterSnapshot",
      query: {key: "SkipFinalClusterSnapshot", kind: :scalar}

    # The identifier of the final snapshot that is to be created immediately
    # before deleting the cluster. If this parameter is provided,
    # *SkipFinalClusterSnapshot* must be `false`.
    #
    # Constraints:
    #
    # - Must be 1 to 255 alphanumeric characters.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    member final_cluster_snapshot_identifier : ::String, "FinalClusterSnapshotIdentifier",
      query: {key: "FinalClusterSnapshotIdentifier", kind: :scalar}

    # The number of days that a manual snapshot is retained. If the value is
    # -1, the manual snapshot is retained indefinitely.
    #
    # The value must be either -1 or an integer between 1 and 3,653.
    #
    # The default value is -1.
    member final_cluster_snapshot_retention_period : ::Int32, "FinalClusterSnapshotRetentionPeriod",
      query: {key: "FinalClusterSnapshotRetentionPeriod", kind: :scalar}

    define_shape_methods
  end

  class DeleteClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the parameter group to be deleted.
    #
    # Constraints:
    #
    # - Must be the name of an existing cluster parameter group.
    # - Cannot delete a default cluster parameter group.
    member parameter_group_name : ::String, "ParameterGroupName", required: true,
      query: {key: "ParameterGroupName", kind: :scalar}

    define_shape_methods
  end

  class DeleteClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteClusterSecurityGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cluster security group to be deleted.
    member cluster_security_group_name : ::String, "ClusterSecurityGroupName", required: true,
      query: {key: "ClusterSecurityGroupName", kind: :scalar}

    define_shape_methods
  end

  class DeleteClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the manual snapshot to be deleted.
    #
    # Constraints: Must be the name of an existing snapshot that is in the
    # `available`, `failed`, or `cancelled` state.
    member snapshot_identifier : ::String, "SnapshotIdentifier", required: true,
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # The unique identifier of the cluster the snapshot was created from.
    # This parameter is required if your IAM user has a policy containing a
    # snapshot resource element that specifies anything other than * for the
    # cluster name.
    #
    # Constraints: Must be the name of valid cluster.
    member snapshot_cluster_identifier : ::String, "SnapshotClusterIdentifier",
      query: {key: "SnapshotClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member snapshot : AWS::Redshift::Snapshot, "Snapshot",
      xml_read: {name: "Snapshot", kind: :struct}

    define_shape_methods
  end

  class DeleteClusterSubnetGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cluster subnet group name to be deleted.
    member cluster_subnet_group_name : ::String, "ClusterSubnetGroupName", required: true,
      query: {key: "ClusterSubnetGroupName", kind: :scalar}

    define_shape_methods
  end

  class DeleteCustomDomainAssociationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster to delete a custom domain association
    # for.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # **Required.**
    # The custom domain name for the custom domain association.
    member custom_domain_name : ::String, "CustomDomainName", required: true,
      query: {key: "CustomDomainName", kind: :scalar}

    define_shape_methods
  end

  class DeleteEndpointAccessMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Redshift-managed VPC endpoint to delete.
    member endpoint_name : ::String, "EndpointName", required: true,
      query: {key: "EndpointName", kind: :scalar}

    define_shape_methods
  end

  class DeleteEventSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Amazon Redshift event notification subscription to be
    # deleted.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    define_shape_methods
  end

  class DeleteHsmClientCertificateMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the HSM client certificate to be deleted.
    member hsm_client_certificate_identifier : ::String, "HsmClientCertificateIdentifier", required: true,
      query: {key: "HsmClientCertificateIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteHsmConfigurationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the Amazon Redshift HSM configuration to be deleted.
    member hsm_configuration_identifier : ::String, "HsmConfigurationIdentifier", required: true,
      query: {key: "HsmConfigurationIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteIntegrationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the integration to delete.
    member integration_arn : ::String, "IntegrationArn", required: true,
      query: {key: "IntegrationArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteQev2IdcApplicationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) for the Amazon Redshift Query Editor
    # (QEV2) IAM Identity Center application to delete.
    member qev2_idc_application_arn : ::String, "Qev2IdcApplicationArn", required: true,
      query: {key: "Qev2IdcApplicationArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteRedshiftIdcApplicationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN for a deleted Amazon Redshift IAM Identity Center application.
    member redshift_idc_application_arn : ::String, "RedshiftIdcApplicationArn", required: true,
      query: {key: "RedshiftIdcApplicationArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteResourcePolicyMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource of which its resource
    # policy is deleted.
    member resource_arn : ::String, "ResourceArn", required: true,
      query: {key: "ResourceArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteScheduledActionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the scheduled action to delete.
    member scheduled_action_name : ::String, "ScheduledActionName", required: true,
      query: {key: "ScheduledActionName", kind: :scalar}

    define_shape_methods
  end

  # The result of the `DeleteSnapshotCopyGrant` action.
  class DeleteSnapshotCopyGrantMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the snapshot copy grant to delete.
    member snapshot_copy_grant_name : ::String, "SnapshotCopyGrantName", required: true,
      query: {key: "SnapshotCopyGrantName", kind: :scalar}

    define_shape_methods
  end

  class DeleteSnapshotScheduleMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A unique identifier of the snapshot schedule to delete.
    member schedule_identifier : ::String, "ScheduleIdentifier", required: true,
      query: {key: "ScheduleIdentifier", kind: :scalar}

    define_shape_methods
  end

  # Contains the output from the `DeleteTags` action.
  class DeleteTagsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) from which you want to remove the tag
    # or tags. For example,
    # `arn:aws:redshift:us-east-2:123456789:cluster:t1`.
    member resource_name : ::String, "ResourceName", required: true,
      query: {key: "ResourceName", kind: :scalar}

    # **Required.**
    # The tag key that you want to delete.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    define_shape_methods
  end

  class DeleteUsageLimitMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the usage limit to delete.
    member usage_limit_id : ::String, "UsageLimitId", required: true,
      query: {key: "UsageLimitId", kind: :scalar}

    define_shape_methods
  end

  # A dependent service denied access for the integration.
  class DependentServiceAccessDeniedFault < ServiceError
    query_error
  end

  # The request cannot be completed because a dependent service is
  # throttling requests made by Amazon Redshift on your behalf. Wait and
  # retry the request.
  class DependentServiceRequestThrottlingFault < ServiceError
    query_error
  end

  # Your request cannot be completed because a dependent internal service is
  # temporarily unavailable. Wait 30 to 60 seconds and try again.
  class DependentServiceUnavailableFault < ServiceError
    query_error
  end

  class DeregisterNamespaceInputMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the cluster or serverless namespace that you
    # want to deregister.
    member namespace_identifier : AWS::Redshift::NamespaceIdentifierUnion::Type, "NamespaceIdentifier", required: true,
      query: {key: "NamespaceIdentifier", kind: :nested}

    # **Required.**
    # An array containing the ID of the consumer account that you want to
    # deregister the cluster or serverless namespace from.
    member consumer_identifiers : ::Array(::String), "ConsumerIdentifiers", required: true,
      query: {key: "ConsumerIdentifiers", kind: :list}

    define_shape_methods
  end

  class DeregisterNamespaceOutputMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The registration status of the cluster or serverless namespace.
    member status : (AWS::Redshift::NamespaceRegistrationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    define_shape_methods
  end

  class DescribeAccountAttributesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A list of attribute names.
    member attribute_names : ::Array(::String), "AttributeNames",
      query: {key: "AttributeNames", kind: :list, member_name: "AttributeName"}

    define_shape_methods
  end

  class DescribeAuthenticationProfilesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the authentication profile to describe. If not specified
    # then all authentication profiles owned by the account are listed.
    member authentication_profile_name : ::String, "AuthenticationProfileName",
      query: {key: "AuthenticationProfileName", kind: :scalar}

    define_shape_methods
  end

  class DescribeAuthenticationProfilesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The list of authentication profiles.
    member authentication_profiles : ::Array(AWS::Redshift::AuthenticationProfile), "AuthenticationProfiles",
      xml_read: {name: "AuthenticationProfiles", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeClusterDbRevisionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A unique identifier for a cluster whose `ClusterDbRevisions` you are
    # requesting. This parameter is case sensitive. All clusters defined for
    # an account are returned by default.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified MaxRecords
    # value, a value is returned in the `marker` field of the response. You
    # can retrieve the next set of response records by providing the
    # returned `marker` value in the `marker` parameter and retrying the
    # request.
    #
    # Default: 100
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point for returning
    # a set of response records. When the results of a
    # `DescribeClusterDbRevisions` request exceed the value specified in
    # `MaxRecords`, Amazon Redshift returns a value in the `marker` field of
    # the response. You can retrieve the next set of response records by
    # providing the returned `marker` value in the `marker` parameter and
    # retrying the request.
    #
    # Constraints: You can specify either the `ClusterIdentifier` parameter,
    # or the `marker` parameter, but not both.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeClusterParameterGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of a specific parameter group for which to return details. By
    # default, details about all parameter groups and the default parameter
    # group are returned.
    member parameter_group_name : ::String, "ParameterGroupName",
      query: {key: "ParameterGroupName", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeClusterParameterGroups request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # A tag key or keys for which you want to return all matching cluster
    # parameter groups that are associated with the specified key or keys.
    # For example, suppose that you have parameter groups that are tagged
    # with keys called `owner` and `environment`. If you specify both of
    # these tag keys in the request, Amazon Redshift returns a response with
    # the parameter groups that have either or both of these tag keys
    # associated with them.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # A tag value or values for which you want to return all matching
    # cluster parameter groups that are associated with the specified tag
    # value or values. For example, suppose that you have parameter groups
    # that are tagged with values called `admin` and `test`. If you specify
    # both of these tag values in the request, Amazon Redshift returns a
    # response with the parameter groups that have either or both of these
    # tag values associated with them.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    define_shape_methods
  end

  class DescribeClusterParametersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of a cluster parameter group for which to return details.
    member parameter_group_name : ::String, "ParameterGroupName", required: true,
      query: {key: "ParameterGroupName", kind: :scalar}

    # The parameter types to return. Specify `user` to show parameters that
    # are different form the default. Similarly, specify `engine-default` to
    # show parameters that are the same as the default parameter group.
    #
    # Default: All parameter types returned.
    #
    # Valid Values: `user` | `engine-default`
    member source : ::String, "Source",
      query: {key: "Source", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeClusterParameters request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeClusterSecurityGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of a cluster security group for which you are requesting
    # details. You must specify either the **Marker** parameter or a
    # **ClusterSecurityGroupName** parameter, but not both.
    #
    # Example: `securitygroup1`
    member cluster_security_group_name : ::String, "ClusterSecurityGroupName",
      query: {key: "ClusterSecurityGroupName", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeClusterSecurityGroups request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    #
    # Constraints: You must specify either the **ClusterSecurityGroupName**
    # parameter or the **Marker** parameter, but not both.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # A tag key or keys for which you want to return all matching cluster
    # security groups that are associated with the specified key or keys.
    # For example, suppose that you have security groups that are tagged
    # with keys called `owner` and `environment`. If you specify both of
    # these tag keys in the request, Amazon Redshift returns a response with
    # the security groups that have either or both of these tag keys
    # associated with them.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # A tag value or values for which you want to return all matching
    # cluster security groups that are associated with the specified tag
    # value or values. For example, suppose that you have security groups
    # that are tagged with values called `admin` and `test`. If you specify
    # both of these tag values in the request, Amazon Redshift returns a
    # response with the security groups that have either or both of these
    # tag values associated with them.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    define_shape_methods
  end

  class DescribeClusterSnapshotsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of the cluster which generated the requested snapshots.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The snapshot identifier of the snapshot about which to return
    # information.
    member snapshot_identifier : ::String, "SnapshotIdentifier",
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # The Amazon Resource Name (ARN) of the snapshot associated with the
    # message to describe cluster snapshots.
    member snapshot_arn : ::String, "SnapshotArn",
      query: {key: "SnapshotArn", kind: :scalar}

    # The type of snapshots for which you are requesting information. By
    # default, snapshots of all types are returned.
    #
    # Valid Values: `automated` | `manual`
    member snapshot_type : ::String, "SnapshotType",
      query: {key: "SnapshotType", kind: :scalar}

    # A value that requests only snapshots created at or after the specified
    # time. The time value is specified in ISO 8601 format. For more
    # information about ISO 8601, go to the [ISO8601 Wikipedia
    # page.](http://en.wikipedia.org/wiki/ISO_8601)
    #
    # Example: `2012-07-16T18:00:00Z`
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # A time value that requests only snapshots created at or before the
    # specified time. The time value is specified in ISO 8601 format. For
    # more information about ISO 8601, go to the [ISO8601 Wikipedia
    # page.](http://en.wikipedia.org/wiki/ISO_8601)
    #
    # Example: `2012-07-16T18:00:00Z`
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeClusterSnapshots request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The Amazon Web Services account used to create or copy the snapshot.
    # Use this field to filter the results to snapshots owned by a
    # particular account. To describe snapshots you own, either specify your
    # Amazon Web Services account, or do not specify the parameter.
    member owner_account : ::String, "OwnerAccount",
      query: {key: "OwnerAccount", kind: :scalar}

    # A tag key or keys for which you want to return all matching cluster
    # snapshots that are associated with the specified key or keys. For
    # example, suppose that you have snapshots that are tagged with keys
    # called `owner` and `environment`. If you specify both of these tag
    # keys in the request, Amazon Redshift returns a response with the
    # snapshots that have either or both of these tag keys associated with
    # them.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # A tag value or values for which you want to return all matching
    # cluster snapshots that are associated with the specified tag value or
    # values. For example, suppose that you have snapshots that are tagged
    # with values called `admin` and `test`. If you specify both of these
    # tag values in the request, Amazon Redshift returns a response with the
    # snapshots that have either or both of these tag values associated with
    # them.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    # A value that indicates whether to return snapshots only for an
    # existing cluster. You can perform table-level restore only by using a
    # snapshot of an existing cluster, that is, a cluster that has not been
    # deleted. Values for this parameter work as follows:
    #
    # - If `ClusterExists` is set to `true`, `ClusterIdentifier` is
    #   required.
    # - If `ClusterExists` is set to `false` and `ClusterIdentifier` isn't
    #   specified, all snapshots associated with deleted clusters (orphaned
    #   snapshots) are returned.
    # - If `ClusterExists` is set to `false` and `ClusterIdentifier` is
    #   specified for a deleted cluster, snapshots associated with that
    #   cluster are returned.
    # - If `ClusterExists` is set to `false` and `ClusterIdentifier` is
    #   specified for an existing cluster, no snapshots are returned.
    member cluster_exists : ::Bool, "ClusterExists",
      query: {key: "ClusterExists", kind: :scalar}

    member sorting_entities : ::Array(AWS::Redshift::SnapshotSortingEntity), "SortingEntities",
      query: {key: "SortingEntities", kind: :list, member_name: "SnapshotSortingEntity"}

    define_shape_methods
  end

  class DescribeClusterSubnetGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the cluster subnet group for which information is
    # requested.
    member cluster_subnet_group_name : ::String, "ClusterSubnetGroupName",
      query: {key: "ClusterSubnetGroupName", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeClusterSubnetGroups request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # A tag key or keys for which you want to return all matching cluster
    # subnet groups that are associated with the specified key or keys. For
    # example, suppose that you have subnet groups that are tagged with keys
    # called `owner` and `environment`. If you specify both of these tag
    # keys in the request, Amazon Redshift returns a response with the
    # subnet groups that have either or both of these tag keys associated
    # with them.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # A tag value or values for which you want to return all matching
    # cluster subnet groups that are associated with the specified tag value
    # or values. For example, suppose that you have subnet groups that are
    # tagged with values called `admin` and `test`. If you specify both of
    # these tag values in the request, Amazon Redshift returns a response
    # with the subnet groups that have either or both of these tag values
    # associated with them.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    define_shape_methods
  end

  class DescribeClusterTracksMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the maintenance track.
    member maintenance_track_name : ::String, "MaintenanceTrackName",
      query: {key: "MaintenanceTrackName", kind: :scalar}

    # An integer value for the maximum number of maintenance tracks to
    # return.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a `DescribeClusterTracks`
    # request exceed the value specified in `MaxRecords`, Amazon Redshift
    # returns a value in the `Marker` field of the response. You can
    # retrieve the next set of response records by providing the returned
    # marker value in the `Marker` parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeClusterVersionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The specific cluster version to return.
    #
    # Example: `1.0`
    member cluster_version : ::String, "ClusterVersion",
      query: {key: "ClusterVersion", kind: :scalar}

    # The name of a specific cluster parameter group family to return
    # details for.
    #
    # Constraints:
    #
    # - Must be 1 to 255 alphanumeric characters
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    member cluster_parameter_group_family : ::String, "ClusterParameterGroupFamily",
      query: {key: "ClusterParameterGroupFamily", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a DescribeClusterVersions
    # request exceed the value specified in `MaxRecords`, Amazon Web
    # Services returns a value in the `Marker` field of the response. You
    # can retrieve the next set of response records by providing the
    # returned marker value in the `Marker` parameter and retrying the
    # request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeClustersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The unique identifier of a cluster whose properties you are
    # requesting. This parameter is case sensitive.
    #
    # The default is that all clusters defined for an account are returned.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a DescribeClusters
    # request exceed the value specified in `MaxRecords`, Amazon Web
    # Services returns a value in the `Marker` field of the response. You
    # can retrieve the next set of response records by providing the
    # returned marker value in the `Marker` parameter and retrying the
    # request.
    #
    # Constraints: You can specify either the **ClusterIdentifier**
    # parameter or the **Marker** parameter, but not both.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # A tag key or keys for which you want to return all matching clusters
    # that are associated with the specified key or keys. For example,
    # suppose that you have clusters that are tagged with keys called
    # `owner` and `environment`. If you specify both of these tag keys in
    # the request, Amazon Redshift returns a response with the clusters that
    # have either or both of these tag keys associated with them.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # A tag value or values for which you want to return all matching
    # clusters that are associated with the specified tag value or values.
    # For example, suppose that you have clusters that are tagged with
    # values called `admin` and `test`. If you specify both of these tag
    # values in the request, Amazon Redshift returns a response with the
    # clusters that have either or both of these tag values associated with
    # them.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    define_shape_methods
  end

  class DescribeCustomDomainAssociationsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The custom domain name for the custom domain association.
    member custom_domain_name : ::String, "CustomDomainName",
      query: {key: "CustomDomainName", kind: :scalar}

    # The certificate Amazon Resource Name (ARN) for the custom domain
    # association.
    member custom_domain_certificate_arn : ::String, "CustomDomainCertificateArn",
      query: {key: "CustomDomainCertificateArn", kind: :scalar}

    # The maximum records setting for the associated custom domain.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # The marker for the custom domain association.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDataSharesForConsumerMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) of the consumer namespace that returns
    # in the list of datashares.
    member consumer_arn : ::String, "ConsumerArn",
      query: {key: "ConsumerArn", kind: :scalar}

    # An identifier giving the status of a datashare in the consumer
    # cluster. If this field is specified, Amazon Redshift returns the list
    # of datashares that have the specified status.
    member status : (AWS::Redshift::DataShareStatusForConsumer | ::String), "Status",
      query: {key: "Status", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeDataSharesForConsumer request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDataSharesForConsumerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Shows the results of datashares available for consumers.
    member data_shares : ::Array(AWS::Redshift::DataShare), "DataShares",
      xml_read: {name: "DataShares", kind: :list, elem: :struct}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeDataSharesForConsumer request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class DescribeDataSharesForProducerMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) of the producer namespace that returns
    # in the list of datashares.
    member producer_arn : ::String, "ProducerArn",
      query: {key: "ProducerArn", kind: :scalar}

    # An identifier giving the status of a datashare in the producer. If
    # this field is specified, Amazon Redshift returns the list of
    # datashares that have the specified status.
    member status : (AWS::Redshift::DataShareStatusForProducer | ::String), "Status",
      query: {key: "Status", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeDataSharesForProducer request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDataSharesForProducerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Shows the results of datashares available for producers.
    member data_shares : ::Array(AWS::Redshift::DataShare), "DataShares",
      xml_read: {name: "DataShares", kind: :list, elem: :struct}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeDataSharesForProducer request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class DescribeDataSharesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon resource name (ARN) of the datashare to describe details
    # of.
    member data_share_arn : ::String, "DataShareArn",
      query: {key: "DataShareArn", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a DescribeDataShares
    # request exceed the value specified in `MaxRecords`, Amazon Web
    # Services returns a value in the `Marker` field of the response. You
    # can retrieve the next set of response records by providing the
    # returned marker value in the `Marker` parameter and retrying the
    # request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDataSharesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The results returned from describing datashares.
    member data_shares : ::Array(AWS::Redshift::DataShare), "DataShares",
      xml_read: {name: "DataShares", kind: :list, elem: :struct}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a DescribeDataShares
    # request exceed the value specified in `MaxRecords`, Amazon Web
    # Services returns a value in the `Marker` field of the response. You
    # can retrieve the next set of response records by providing the
    # returned marker value in the `Marker` parameter and retrying the
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class DescribeDefaultClusterParametersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cluster parameter group family.
    member parameter_group_family : ::String, "ParameterGroupFamily", required: true,
      query: {key: "ParameterGroupFamily", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeDefaultClusterParameters request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDefaultClusterParametersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member default_cluster_parameters : AWS::Redshift::DefaultClusterParameters, "DefaultClusterParameters",
      xml_read: {name: "DefaultClusterParameters", kind: :struct}

    define_shape_methods
  end

  class DescribeEndpointAccessMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The cluster identifier associated with the described endpoint.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The Amazon Web Services account ID of the owner of the cluster.
    member resource_owner : ::String, "ResourceOwner",
      query: {key: "ResourceOwner", kind: :scalar}

    # The name of the endpoint to be described.
    member endpoint_name : ::String, "EndpointName",
      query: {key: "EndpointName", kind: :scalar}

    # The virtual private cloud (VPC) identifier with access to the cluster.
    member vpc_id : ::String, "VpcId",
      query: {key: "VpcId", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a `Marker` is included in the response so that the
    # remaining results can be retrieved.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeEndpointAccess` request. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by the `MaxRecords` parameter.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeEndpointAuthorizationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The cluster identifier of the cluster to access.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The Amazon Web Services account ID of either the cluster owner
    # (grantor) or grantee. If `Grantee` parameter is true, then the
    # `Account` value is of the grantor.
    member account : ::String, "Account",
      query: {key: "Account", kind: :scalar}

    # Indicates whether to check authorization from a grantor or grantee
    # point of view. If true, Amazon Redshift returns endpoint
    # authorizations that you've been granted. If false (default), checks
    # authorization from a grantor point of view.
    member grantee : ::Bool, "Grantee",
      query: {key: "Grantee", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a `Marker` is included in the response so that the
    # remaining results can be retrieved.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeEndpointAuthorization` request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by the `MaxRecords` parameter.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeEventCategoriesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The source type, such as cluster or parameter group, to which the
    # described event categories apply.
    #
    # Valid values: cluster, cluster-snapshot, cluster-parameter-group,
    # cluster-security-group, and scheduled-action.
    member source_type : ::String, "SourceType",
      query: {key: "SourceType", kind: :scalar}

    define_shape_methods
  end

  class DescribeEventSubscriptionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the Amazon Redshift event notification subscription to be
    # described.
    member subscription_name : ::String, "SubscriptionName",
      query: {key: "SubscriptionName", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeEventSubscriptions request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # A tag key or keys for which you want to return all matching event
    # notification subscriptions that are associated with the specified key
    # or keys. For example, suppose that you have subscriptions that are
    # tagged with keys called `owner` and `environment`. If you specify both
    # of these tag keys in the request, Amazon Redshift returns a response
    # with the subscriptions that have either or both of these tag keys
    # associated with them.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # A tag value or values for which you want to return all matching event
    # notification subscriptions that are associated with the specified tag
    # value or values. For example, suppose that you have subscriptions that
    # are tagged with values called `admin` and `test`. If you specify both
    # of these tag values in the request, Amazon Redshift returns a response
    # with the subscriptions that have either or both of these tag values
    # associated with them.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    define_shape_methods
  end

  class DescribeEventsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of the event source for which events will be returned.
    # If this parameter is not specified, then all sources are included in
    # the response.
    #
    # Constraints:
    #
    # If *SourceIdentifier* is supplied, *SourceType* must also be provided.
    #
    # - Specify a cluster identifier when *SourceType* is `cluster`.
    # - Specify a cluster security group name when *SourceType* is
    #   `cluster-security-group`.
    # - Specify a cluster parameter group name when *SourceType* is
    #   `cluster-parameter-group`.
    # - Specify a cluster snapshot identifier when *SourceType* is
    #   `cluster-snapshot`.
    member source_identifier : ::String, "SourceIdentifier",
      query: {key: "SourceIdentifier", kind: :scalar}

    # The event source to retrieve events for. If no value is specified, all
    # events are returned.
    #
    # Constraints:
    #
    # If *SourceType* is supplied, *SourceIdentifier* must also be provided.
    #
    # - Specify `cluster` when *SourceIdentifier* is a cluster identifier.
    # - Specify `cluster-security-group` when *SourceIdentifier* is a
    #   cluster security group name.
    # - Specify `cluster-parameter-group` when *SourceIdentifier* is a
    #   cluster parameter group name.
    # - Specify `cluster-snapshot` when *SourceIdentifier* is a cluster
    #   snapshot identifier.
    member source_type : (AWS::Redshift::SourceType | ::String), "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # The beginning of the time interval to retrieve events for, specified
    # in ISO 8601 format. For more information about ISO 8601, go to the
    # [ISO8601 Wikipedia page.](http://en.wikipedia.org/wiki/ISO_8601)
    #
    # Example: `2009-07-08T18:00Z`
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # The end of the time interval for which to retrieve events, specified
    # in ISO 8601 format. For more information about ISO 8601, go to the
    # [ISO8601 Wikipedia page.](http://en.wikipedia.org/wiki/ISO_8601)
    #
    # Example: `2009-07-08T18:00Z`
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # The number of minutes prior to the time of the request for which to
    # retrieve events. For example, if the request is sent at 18:00 and you
    # specify a duration of 60, then only events which have occurred after
    # 17:00 will be returned.
    #
    # Default: `60`
    member duration : ::Int32, "Duration",
      query: {key: "Duration", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a DescribeEvents request
    # exceed the value specified in `MaxRecords`, Amazon Web Services
    # returns a value in the `Marker` field of the response. You can
    # retrieve the next set of response records by providing the returned
    # marker value in the `Marker` parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeHsmClientCertificatesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of a specific HSM client certificate for which you want
    # information. If no identifier is specified, information is returned
    # for all HSM client certificates owned by your Amazon Web Services
    # account.
    member hsm_client_certificate_identifier : ::String, "HsmClientCertificateIdentifier",
      query: {key: "HsmClientCertificateIdentifier", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeHsmClientCertificates request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # A tag key or keys for which you want to return all matching HSM client
    # certificates that are associated with the specified key or keys. For
    # example, suppose that you have HSM client certificates that are tagged
    # with keys called `owner` and `environment`. If you specify both of
    # these tag keys in the request, Amazon Redshift returns a response with
    # the HSM client certificates that have either or both of these tag keys
    # associated with them.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # A tag value or values for which you want to return all matching HSM
    # client certificates that are associated with the specified tag value
    # or values. For example, suppose that you have HSM client certificates
    # that are tagged with values called `admin` and `test`. If you specify
    # both of these tag values in the request, Amazon Redshift returns a
    # response with the HSM client certificates that have either or both of
    # these tag values associated with them.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    define_shape_methods
  end

  class DescribeHsmConfigurationsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of a specific Amazon Redshift HSM configuration to be
    # described. If no identifier is specified, information is returned for
    # all HSM configurations owned by your Amazon Web Services account.
    member hsm_configuration_identifier : ::String, "HsmConfigurationIdentifier",
      query: {key: "HsmConfigurationIdentifier", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeHsmConfigurations request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # A tag key or keys for which you want to return all matching HSM
    # configurations that are associated with the specified key or keys. For
    # example, suppose that you have HSM configurations that are tagged with
    # keys called `owner` and `environment`. If you specify both of these
    # tag keys in the request, Amazon Redshift returns a response with the
    # HSM configurations that have either or both of these tag keys
    # associated with them.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # A tag value or values for which you want to return all matching HSM
    # configurations that are associated with the specified tag value or
    # values. For example, suppose that you have HSM configurations that are
    # tagged with values called `admin` and `test`. If you specify both of
    # these tag values in the request, Amazon Redshift returns a response
    # with the HSM configurations that have either or both of these tag
    # values associated with them.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    define_shape_methods
  end

  class DescribeInboundIntegrationsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) of the inbound integration.
    member integration_arn : ::String, "IntegrationArn",
      query: {key: "IntegrationArn", kind: :scalar}

    # The Amazon Resource Name (ARN) of the target of an inbound
    # integration.
    member target_arn : ::String, "TargetArn",
      query: {key: "TargetArn", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeInboundIntegrations request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # A set of elements to filter the returned integrations.
  class DescribeIntegrationsFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # Specifies the type of integration filter.
    member name : (AWS::Redshift::DescribeIntegrationsFilterName | ::String), "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # **Required.**
    # Specifies the values to filter on.
    member values : ::Array(::String), "Values", required: true,
      query: {key: "Values", kind: :list, member_name: "Value"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::DescribeIntegrationsFilterName, DescribeIntegrationsFilterName,
    {IntegrationArn, "integration-arn", ""},
    {SourceArn, "source-arn", ""},
    {SourceTypes, "source-types", ""},
    {Status, "status", ""},
  )

  class DescribeIntegrationsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The unique identifier of the integration.
    member integration_arn : ::String, "IntegrationArn",
      query: {key: "IntegrationArn", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeIntegrations` request. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # A filter that specifies one or more resources to return.
    member filters : ::Array(AWS::Redshift::DescribeIntegrationsFilter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "DescribeIntegrationsFilter"}

    define_shape_methods
  end

  class DescribeLoggingStatusMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster from which to get the logging status.
    #
    # Example: `examplecluster`
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DescribeNodeConfigurationOptionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The action type to evaluate for possible node configurations. Specify
    # "restore-cluster" to get configuration combinations based on an
    # existing snapshot. Specify "recommend-node-config" to get
    # configuration recommendations based on an existing cluster or
    # snapshot. Specify "resize-cluster" to get configuration combinations
    # for elastic resize based on an existing cluster.
    member action_type : (AWS::Redshift::ActionType | ::String), "ActionType", required: true,
      query: {key: "ActionType", kind: :scalar}

    # The identifier of the cluster to evaluate for possible node
    # configurations.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The identifier of the snapshot to evaluate for possible node
    # configurations.
    member snapshot_identifier : ::String, "SnapshotIdentifier",
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # The Amazon Resource Name (ARN) of the snapshot associated with the
    # message to describe node configuration.
    member snapshot_arn : ::String, "SnapshotArn",
      query: {key: "SnapshotArn", kind: :scalar}

    # The Amazon Web Services account used to create or copy the snapshot.
    # Required if you are restoring a snapshot you do not own, optional if
    # you own the snapshot.
    member owner_account : ::String, "OwnerAccount",
      query: {key: "OwnerAccount", kind: :scalar}

    # A set of name, operator, and value items to filter the results.
    member filters : ::Array(AWS::Redshift::NodeConfigurationOptionsFilter), "Filter",
      query: {key: "Filter", kind: :list, member_name: "NodeConfigurationOptionsFilter"}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeNodeConfigurationOptions request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `500`
    #
    # Constraints: minimum 100, maximum 500.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribeOrderableClusterOptionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The version filter value. Specify this parameter to show only the
    # available offerings matching the specified version.
    #
    # Default: All versions.
    #
    # Constraints: Must be one of the version returned from
    # DescribeClusterVersions.
    member cluster_version : ::String, "ClusterVersion",
      query: {key: "ClusterVersion", kind: :scalar}

    # The node type filter value. Specify this parameter to show only the
    # available offerings matching the specified node type.
    member node_type : ::String, "NodeType",
      query: {key: "NodeType", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeOrderableClusterOptions request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribePartnersInputMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Web Services account ID that owns the cluster.
    member account_id : ::String, "AccountId", required: true,
      query: {key: "AccountId", kind: :scalar}

    # **Required.**
    # The cluster identifier of the cluster whose partner integration is
    # being described.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The name of the database whose partner integration is being described.
    # If database name is not specified, then all databases in the cluster
    # are described.
    member database_name : ::String, "DatabaseName",
      query: {key: "DatabaseName", kind: :scalar}

    # The name of the partner that is being described. If partner name is
    # not specified, then all partner integrations are described.
    member partner_name : ::String, "PartnerName",
      query: {key: "PartnerName", kind: :scalar}

    define_shape_methods
  end

  class DescribePartnersOutputMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of partner integrations.
    member partner_integration_info_list : ::Array(AWS::Redshift::PartnerIntegrationInfo), "PartnerIntegrationInfoList",
      xml_read: {name: "PartnerIntegrationInfoList", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeQev2IdcApplicationsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) for the Amazon Redshift Query Editor
    # (QEV2) application that integrates with IAM Identity Center.
    member qev2_idc_application_arn : ::String, "Qev2IdcApplicationArn",
      query: {key: "Qev2IdcApplicationArn", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified MaxRecords
    # value, a value is returned in a marker field of the response. You can
    # retrieve the next set of records by retrying the command with the
    # returned marker value.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the Marker parameter and retrying the command. If the
    # Marker field is empty, all response records have been retrieved for
    # the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeQev2IdcApplicationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The list of Amazon Redshift Query Editor (QEV2) IAM Identity Center
    # applications.
    member qev2_idc_applications : ::Array(AWS::Redshift::Qev2IdcApplication), "Qev2IdcApplications",
      xml_read: {name: "Qev2IdcApplications", kind: :list, elem: :struct}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the Marker parameter and retrying the command. If the
    # Marker field is empty, all response records have been retrieved for
    # the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class DescribeRedshiftIdcApplicationsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ARN for the Redshift application that integrates with IAM Identity
    # Center.
    member redshift_idc_application_arn : ::String, "RedshiftIdcApplicationArn",
      query: {key: "RedshiftIdcApplicationArn", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified MaxRecords
    # value, a value is returned in a marker field of the response. You can
    # retrieve the next set of records by retrying the command with the
    # returned marker value.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the Marker parameter and retrying the command. If the
    # Marker field is empty, all response records have been retrieved for
    # the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeRedshiftIdcApplicationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The list of Amazon Redshift IAM Identity Center applications.
    member redshift_idc_applications : ::Array(AWS::Redshift::RedshiftIdcApplication), "RedshiftIdcApplications",
      xml_read: {name: "RedshiftIdcApplications", kind: :list, elem: :struct}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the Marker parameter and retrying the command. If the
    # Marker field is empty, all response records have been retrieved for
    # the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class DescribeReservedNodeExchangeStatusInputMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of the source reserved node in a reserved-node exchange
    # request.
    member reserved_node_id : ::String, "ReservedNodeId",
      query: {key: "ReservedNodeId", kind: :scalar}

    # The identifier of the reserved-node exchange request.
    member reserved_node_exchange_request_id : ::String, "ReservedNodeExchangeRequestId",
      query: {key: "ReservedNodeExchangeRequestId", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `Marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeReservedNodeExchangeStatus` request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by the `MaxRecords` parameter. You can retrieve
    # the next set of response records by providing the returned marker
    # value in the `Marker` parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeReservedNodeExchangeStatusOutputMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The details of the reserved-node exchange request, including the
    # status, request time, source reserved-node identifier, and additional
    # details.
    member reserved_node_exchange_status_details : ::Array(AWS::Redshift::ReservedNodeExchangeStatus), "ReservedNodeExchangeStatusDetails",
      xml_read: {name: "ReservedNodeExchangeStatusDetails", kind: :list, elem: :struct}

    # A pagination token provided by a previous
    # `DescribeReservedNodeExchangeStatus` request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class DescribeReservedNodeOfferingsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The unique identifier for the offering.
    member reserved_node_offering_id : ::String, "ReservedNodeOfferingId",
      query: {key: "ReservedNodeOfferingId", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeReservedNodeOfferings request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeReservedNodesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Identifier for the node reservation.
    member reserved_node_id : ::String, "ReservedNodeId",
      query: {key: "ReservedNodeId", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a DescribeReservedNodes
    # request exceed the value specified in `MaxRecords`, Amazon Web
    # Services returns a value in the `Marker` field of the response. You
    # can retrieve the next set of response records by providing the
    # returned marker value in the `Marker` parameter and retrying the
    # request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeResizeMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of a cluster whose resize progress you are
    # requesting. This parameter is case-sensitive.
    #
    # By default, resize operations for all clusters defined for an Amazon
    # Web Services account are returned.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DescribeScheduledActionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the scheduled action to retrieve.
    member scheduled_action_name : ::String, "ScheduledActionName",
      query: {key: "ScheduledActionName", kind: :scalar}

    # The type of the scheduled actions to retrieve.
    member target_action_type : (AWS::Redshift::ScheduledActionTypeValues | ::String), "TargetActionType",
      query: {key: "TargetActionType", kind: :scalar}

    # The start time in UTC of the scheduled actions to retrieve. Only
    # active scheduled actions that have invocations after this time are
    # retrieved.
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # The end time in UTC of the scheduled action to retrieve. Only active
    # scheduled actions that have invocations before this time are
    # retrieved.
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # If true, retrieve only active scheduled actions. If false, retrieve
    # only disabled scheduled actions.
    member active : ::Bool, "Active",
      query: {key: "Active", kind: :scalar}

    # List of scheduled action filters.
    member filters : ::Array(AWS::Redshift::ScheduledActionFilter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "ScheduledActionFilter"}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeScheduledActions request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  # The result of the `DescribeSnapshotCopyGrants` action.
  class DescribeSnapshotCopyGrantsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the snapshot copy grant.
    member snapshot_copy_grant_name : ::String, "SnapshotCopyGrantName",
      query: {key: "SnapshotCopyGrantName", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # `DescribeSnapshotCopyGrant` request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    #
    # Constraints: You can specify either the **SnapshotCopyGrantName**
    # parameter or the **Marker** parameter, but not both.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # A tag key or keys for which you want to return all matching resources
    # that are associated with the specified key or keys. For example,
    # suppose that you have resources tagged with keys called `owner` and
    # `environment`. If you specify both of these tag keys in the request,
    # Amazon Redshift returns a response with all resources that have either
    # or both of these tag keys associated with them.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # A tag value or values for which you want to return all matching
    # resources that are associated with the specified value or values. For
    # example, suppose that you have resources tagged with values called
    # `admin` and `test`. If you specify both of these tag values in the
    # request, Amazon Redshift returns a response with all resources that
    # have either or both of these tag values associated with them.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    define_shape_methods
  end

  class DescribeSnapshotSchedulesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The unique identifier for the cluster whose snapshot schedules you
    # want to view.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # A unique identifier for a snapshot schedule.
    member schedule_identifier : ::String, "ScheduleIdentifier",
      query: {key: "ScheduleIdentifier", kind: :scalar}

    # The key value for a snapshot schedule tag.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # The value corresponding to the key of the snapshot schedule tag.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `marker` parameter and retrying the command. If
    # the `marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number or response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned `marker` value.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribeSnapshotSchedulesOutputMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of SnapshotSchedules.
    member snapshot_schedules : ::Array(AWS::Redshift::SnapshotSchedule), "SnapshotSchedules",
      xml_read: {name: "SnapshotSchedules", kind: :list, elem: :struct}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `marker` parameter and retrying the command. If
    # the `marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class DescribeTableRestoreStatusMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Redshift cluster that the table is being restored to.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The identifier of the table restore request to return status for. If
    # you don't specify a `TableRestoreRequestId` value, then
    # `DescribeTableRestoreStatus` returns the status of all in-progress
    # table restore requests.
    member table_restore_request_id : ::String, "TableRestoreRequestId",
      query: {key: "TableRestoreRequestId", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeTableRestoreStatus` request. If this parameter is specified,
    # the response includes only records beyond the marker, up to the value
    # specified by the `MaxRecords` parameter.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeTagsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) for which you want to describe the tag
    # or tags. For example,
    # `arn:aws:redshift:us-east-2:123456789:cluster:t1`.
    member resource_name : ::String, "ResourceName",
      query: {key: "ResourceName", kind: :scalar}

    # The type of resource with which you want to view tags. Valid resource
    # types are:
    #
    # - Cluster
    # - CIDR/IP
    # - EC2 security group
    # - Snapshot
    # - Cluster security group
    # - Subnet group
    # - HSM connection
    # - HSM certificate
    # - Parameter group
    # - Snapshot copy grant
    # - Integration (zero-ETL integration or S3 event integration) To
    #   describe the tags associated with an `integration`, don't specify
    #   `ResourceType`, instead specify the `ResourceName` of the
    #   integration.
    #
    # For more information about Amazon Redshift resource types and
    # constructing ARNs, go to [Specifying Policy Elements: Actions,
    # Effects, Resources, and
    # Principals](https://docs.aws.amazon.com/redshift/latest/mgmt/redshift-iam-access-control-overview.html#redshift-iam-access-control-specify-actions)
    # in the Amazon Redshift Cluster Management Guide.
    member resource_type : ::String, "ResourceType",
      query: {key: "ResourceType", kind: :scalar}

    # The maximum number or response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned `marker` value.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `marker` parameter and retrying the command. If
    # the `marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # A tag key or keys for which you want to return all matching resources
    # that are associated with the specified key or keys. For example,
    # suppose that you have resources tagged with keys called `owner` and
    # `environment`. If you specify both of these tag keys in the request,
    # Amazon Redshift returns a response with all resources that have either
    # or both of these tag keys associated with them.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # A tag value or values for which you want to return all matching
    # resources that are associated with the specified value or values. For
    # example, suppose that you have resources tagged with values called
    # `admin` and `test`. If you specify both of these tag values in the
    # request, Amazon Redshift returns a response with all resources that
    # have either or both of these tag values associated with them.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    define_shape_methods
  end

  class DescribeUsageLimitsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of the usage limit to describe.
    member usage_limit_id : ::String, "UsageLimitId",
      query: {key: "UsageLimitId", kind: :scalar}

    # The identifier of the cluster for which you want to describe usage
    # limits.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The feature type for which you want to describe usage limits.
    member feature_type : (AWS::Redshift::UsageLimitFeatureType | ::String), "FeatureType",
      query: {key: "FeatureType", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    #
    # Default: `100`
    #
    # Constraints: minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a DescribeUsageLimits
    # request exceed the value specified in `MaxRecords`, Amazon Web
    # Services returns a value in the `Marker` field of the response. You
    # can retrieve the next set of response records by providing the
    # returned marker value in the `Marker` parameter and retrying the
    # request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # A tag key or keys for which you want to return all matching usage
    # limit objects that are associated with the specified key or keys. For
    # example, suppose that you have parameter groups that are tagged with
    # keys called `owner` and `environment`. If you specify both of these
    # tag keys in the request, Amazon Redshift returns a response with the
    # usage limit objects have either or both of these tag keys associated
    # with them.
    member tag_keys : ::Array(::String), "TagKeys",
      query: {key: "TagKeys", kind: :list, member_name: "TagKey"}

    # A tag value or values for which you want to return all matching usage
    # limit objects that are associated with the specified tag value or
    # values. For example, suppose that you have parameter groups that are
    # tagged with values called `admin` and `test`. If you specify both of
    # these tag values in the request, Amazon Redshift returns a response
    # with the usage limit objects that have either or both of these tag
    # values associated with them.
    member tag_values : ::Array(::String), "TagValues",
      query: {key: "TagValues", kind: :list, member_name: "TagValue"}

    define_shape_methods
  end

  class DisableLoggingMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster on which logging is to be stopped.
    #
    # Example: `examplecluster`
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The log destination type. An enum with possible values of `s3`,
    # `cloudwatch`, and `s3table`. When set to `s3table`, stops system table
    # publishing. When omitted, the operation disables audit logging.
    member log_destination_type : (AWS::Redshift::LogDestinationType | ::String), "LogDestinationType",
      query: {key: "LogDestinationType", kind: :scalar}

    # The collection of log types to stop exporting. When
    # `LogDestinationType` is `s3table`, the values are the names of the
    # system tables to stop publishing. Omitting this parameter or passing
    # `all` stops publishing all system tables.
    member log_exports : ::Array(::String), "LogExports",
      query: {key: "LogExports", kind: :list}

    define_shape_methods
  end

  class DisableSnapshotCopyMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the source cluster that you want to disable
    # copying of snapshots to a destination region.
    #
    # Constraints: Must be the valid name of an existing cluster that has
    # cross-region snapshot copy enabled.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DisableSnapshotCopyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociateDataShareConsumerMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the datashare to remove association
    # for.
    member data_share_arn : ::String, "DataShareArn", required: true,
      query: {key: "DataShareArn", kind: :scalar}

    # A value that specifies whether association for the datashare is
    # removed from the entire account.
    member disassociate_entire_account : ::Bool, "DisassociateEntireAccount",
      query: {key: "DisassociateEntireAccount", kind: :scalar}

    # The Amazon Resource Name (ARN) of the consumer namespace that
    # association for the datashare is removed from.
    member consumer_arn : ::String, "ConsumerArn",
      query: {key: "ConsumerArn", kind: :scalar}

    # From a datashare consumer account, removes association of a datashare
    # from all the existing and future namespaces in the specified Amazon
    # Web Services Region.
    member consumer_region : ::String, "ConsumerRegion",
      query: {key: "ConsumerRegion", kind: :scalar}

    define_shape_methods
  end

  # Describes an Amazon EC2 security group.
  class EC2SecurityGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status of the EC2 security group.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The name of the EC2 Security Group.
    member ec2_security_group_name : ::String, "EC2SecurityGroupName",
      xml_read: {name: "EC2SecurityGroupName", kind: :read_text}

    # The Amazon Web Services account ID of the owner of the EC2 security
    # group specified in the `EC2SecurityGroupName` field.
    member ec2_security_group_owner_id : ::String, "EC2SecurityGroupOwnerId",
      xml_read: {name: "EC2SecurityGroupOwnerId", kind: :read_text}

    # The list of tags for the EC2 security group.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes the status of the elastic IP (EIP) address.
  class ElasticIpStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The elastic IP (EIP) address for the cluster.
    member elastic_ip : ::String, "ElasticIp",
      xml_read: {name: "ElasticIp", kind: :read_text}

    # The status of the elastic IP (EIP) address.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  class EnableLoggingMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster on which logging is to be started.
    #
    # Example: `examplecluster`
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The name of an existing S3 bucket where the log files are to be
    # stored.
    #
    # Constraints:
    #
    # - Must be in the same region as the cluster
    # - The cluster must have read bucket and put object permissions
    member bucket_name : ::String, "BucketName",
      query: {key: "BucketName", kind: :scalar}

    # The prefix applied to the log file names.
    #
    # Valid characters are any letter from any language, any whitespace
    # character, any numeric character, and the following characters:
    # underscore (`_`), period (`.`), colon (`:`), slash (`/`), equal (`=`),
    # plus (`+`), backslash (`\`), hyphen (`-`), at symbol (`@`).
    member s3_key_prefix : ::String, "S3KeyPrefix",
      query: {key: "S3KeyPrefix", kind: :scalar}

    # The log destination type. An enum with possible values of `s3`,
    # `cloudwatch`, and `s3table`.
    member log_destination_type : (AWS::Redshift::LogDestinationType | ::String), "LogDestinationType",
      query: {key: "LogDestinationType", kind: :scalar}

    # The collection of exported log types. When `LogDestinationType` is
    # `s3` or `cloudwatch`, possible values are `connectionlog`,
    # `useractivitylog`, and `userlog`. When `LogDestinationType` is
    # `s3table`, the values are the names of the system tables to publish.
    # Omitting this parameter, passing an empty list, or including the value
    # `all` publishes all current and future system tables.
    member log_exports : ::Array(::String), "LogExports",
      query: {key: "LogExports", kind: :list}

    # The identifier of a customer managed KMS key used to encrypt the S3
    # tables. This parameter is valid only when `LogDestinationType` is
    # `s3table`.
    member s3_table_kms_key_id : ::String, "S3TableKmsKeyId",
      query: {key: "S3TableKmsKeyId", kind: :scalar}

    # The scope of system table publishing. Valid values are `cluster` and
    # `account`. A value of `cluster` scopes publishing to the individual
    # cluster. A value of `account` scopes publishing to the Amazon Web
    # Services account. This parameter is valid only when
    # `LogDestinationType` is `s3table`.
    member s3_table_granularity : ::String, "S3TableGranularity",
      query: {key: "S3TableGranularity", kind: :scalar}

    define_shape_methods
  end

  class EnableSnapshotCopyMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the source cluster to copy snapshots from.
    #
    # Constraints: Must be the valid name of an existing cluster that does
    # not already have cross-region snapshot copy enabled.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # **Required.**
    # The destination Amazon Web Services Region that you want to copy
    # snapshots to.
    #
    # Constraints: Must be the name of a valid Amazon Web Services Region.
    # For more information, see [Regions and
    # Endpoints](https://docs.aws.amazon.com/general/latest/gr/rande.html#redshift_region)
    # in the Amazon Web Services General Reference.
    member destination_region : ::String, "DestinationRegion", required: true,
      query: {key: "DestinationRegion", kind: :scalar}

    # The number of days to retain automated snapshots in the destination
    # region after they are copied from the source region.
    #
    # Default: 7.
    #
    # Constraints: Must be at least 1 and no more than 35.
    member retention_period : ::Int32, "RetentionPeriod",
      query: {key: "RetentionPeriod", kind: :scalar}

    # The name of the snapshot copy grant to use when snapshots of an Amazon
    # Web Services KMS-encrypted cluster are copied to the destination
    # region.
    member snapshot_copy_grant_name : ::String, "SnapshotCopyGrantName",
      query: {key: "SnapshotCopyGrantName", kind: :scalar}

    # The number of days to retain newly copied snapshots in the destination
    # Amazon Web Services Region after they are copied from the source
    # Amazon Web Services Region. If the value is -1, the manual snapshot is
    # retained indefinitely.
    #
    # The value must be either -1 or an integer between 1 and 3,653.
    member manual_snapshot_retention_period : ::Int32, "ManualSnapshotRetentionPeriod",
      query: {key: "ManualSnapshotRetentionPeriod", kind: :scalar}

    define_shape_methods
  end

  class EnableSnapshotCopyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes a connection endpoint.
  class Endpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The DNS address of the Cluster.
    member address : ::String, "Address",
      xml_read: {name: "Address", kind: :read_text}

    # The port that the database engine is listening on.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # Describes a connection endpoint.
    member vpc_endpoints : ::Array(AWS::Redshift::VpcEndpoint), "VpcEndpoints",
      xml_read: {name: "VpcEndpoints", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes a Redshift-managed VPC endpoint.
  class EndpointAccess
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The cluster identifier of the cluster associated with the endpoint.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The Amazon Web Services account ID of the owner of the cluster.
    member resource_owner : ::String, "ResourceOwner",
      xml_read: {name: "ResourceOwner", kind: :read_text}

    # The subnet group name where Amazon Redshift chooses to deploy the
    # endpoint.
    member subnet_group_name : ::String, "SubnetGroupName",
      xml_read: {name: "SubnetGroupName", kind: :read_text}

    # The status of the endpoint.
    member endpoint_status : ::String, "EndpointStatus",
      xml_read: {name: "EndpointStatus", kind: :read_text}

    # The name of the endpoint.
    member endpoint_name : ::String, "EndpointName",
      xml_read: {name: "EndpointName", kind: :read_text}

    # The time (UTC) that the endpoint was created.
    member endpoint_create_time : ::Time, "EndpointCreateTime",
      xml_read: {name: "EndpointCreateTime", kind: :read_time}

    # The port number on which the cluster accepts incoming connections.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # The DNS address of the endpoint.
    member address : ::String, "Address",
      xml_read: {name: "Address", kind: :read_text}

    # The security groups associated with the endpoint.
    member vpc_security_groups : ::Array(AWS::Redshift::VpcSecurityGroupMembership), "VpcSecurityGroups",
      xml_read: {name: "VpcSecurityGroups", kind: :list, elem: :struct}

    member vpc_endpoint : AWS::Redshift::VpcEndpoint, "VpcEndpoint",
      xml_read: {name: "VpcEndpoint", kind: :struct}

    define_shape_methods
  end

  class EndpointAccessList
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The list of endpoints with access to the cluster.
    member endpoint_access_list : ::Array(AWS::Redshift::EndpointAccess), "EndpointAccessList",
      xml_read: {name: "EndpointAccessList", kind: :list, elem: :struct}

    # An optional pagination token provided by a previous
    # `DescribeEndpointAccess` request. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by the `MaxRecords` parameter.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # The account already has a Redshift-managed VPC endpoint with the given
  # identifier.
  class EndpointAlreadyExistsFault < ServiceError
    query_error
  end

  # Describes an endpoint authorization for authorizing Redshift-managed VPC
  # endpoint access to a cluster across Amazon Web Services accounts.
  class EndpointAuthorization
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Web Services account ID of the cluster owner.
    member grantor : ::String, "Grantor",
      xml_read: {name: "Grantor", kind: :read_text}

    # The Amazon Web Services account ID of the grantee of the cluster.
    member grantee : ::String, "Grantee",
      xml_read: {name: "Grantee", kind: :read_text}

    # The cluster identifier.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The time (UTC) when the authorization was created.
    member authorize_time : ::Time, "AuthorizeTime",
      xml_read: {name: "AuthorizeTime", kind: :read_time}

    # The status of the cluster.
    member cluster_status : ::String, "ClusterStatus",
      xml_read: {name: "ClusterStatus", kind: :read_text}

    # The status of the authorization action.
    member status : (AWS::Redshift::AuthorizationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # Indicates whether all VPCs in the grantee account are allowed access
    # to the cluster.
    member allowed_all_vp_cs : ::Bool, "AllowedAllVPCs",
      xml_read: {name: "AllowedAllVPCs", kind: :read_bool}

    # The VPCs allowed access to the cluster.
    member allowed_vp_cs : ::Array(::String), "AllowedVPCs",
      xml_read: {name: "AllowedVPCs", kind: :list, elem: :read_text}

    # The number of Redshift-managed VPC endpoints created for the
    # authorization.
    member endpoint_count : ::Int32, "EndpointCount",
      xml_read: {name: "EndpointCount", kind: :read_i32}

    define_shape_methods
  end

  # The authorization already exists for this endpoint.
  class EndpointAuthorizationAlreadyExistsFault < ServiceError
    query_error
  end

  class EndpointAuthorizationList
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The authorizations to an endpoint.
    member endpoint_authorization_list : ::Array(AWS::Redshift::EndpointAuthorization), "EndpointAuthorizationList",
      xml_read: {name: "EndpointAuthorizationList", kind: :list, elem: :struct}

    # An optional pagination token provided by a previous
    # `DescribeEndpointAuthorization` request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by the `MaxRecords` parameter.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # The authorization for this endpoint can't be found.
  class EndpointAuthorizationNotFoundFault < ServiceError
    query_error
  end

  # The number of endpoint authorizations per cluster has exceeded its
  # limit.
  class EndpointAuthorizationsPerClusterLimitExceededFault < ServiceError
    query_error
  end

  # The endpoint name doesn't refer to an existing endpoint.
  class EndpointNotFoundFault < ServiceError
    query_error
  end

  # The number of Redshift-managed VPC endpoints per authorization has
  # exceeded its limit.
  class EndpointsPerAuthorizationLimitExceededFault < ServiceError
    query_error
  end

  # The number of Redshift-managed VPC endpoints per cluster has exceeded
  # its limit.
  class EndpointsPerClusterLimitExceededFault < ServiceError
    query_error
  end

  # Describes an event.
  class Event
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier for the source of the event.
    member source_identifier : ::String, "SourceIdentifier",
      xml_read: {name: "SourceIdentifier", kind: :read_text}

    # The source type for this event.
    member source_type : (AWS::Redshift::SourceType | ::String), "SourceType",
      xml_read: {name: "SourceType", kind: :enum}

    # The text of this event.
    member message : ::String, "Message",
      xml_read: {name: "Message", kind: :read_text}

    # A list of the event categories.
    #
    # Values: Configuration, Management, Monitoring, Security, Pending
    member event_categories : ::Array(::String), "EventCategories",
      xml_read: {name: "EventCategories", kind: :list, elem: :read_text}

    # The severity of the event.
    #
    # Values: ERROR, INFO
    member severity : ::String, "Severity",
      xml_read: {name: "Severity", kind: :read_text}

    # The date and time of the event.
    member date : ::Time, "Date",
      xml_read: {name: "Date", kind: :read_time}

    # The identifier of the event.
    member event_id : ::String, "EventId",
      xml_read: {name: "EventId", kind: :read_text}

    define_shape_methods
  end

  # Describes event categories.
  class EventCategoriesMap
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The source type, such as cluster or cluster-snapshot, that the
    # returned categories belong to.
    member source_type : ::String, "SourceType",
      xml_read: {name: "SourceType", kind: :read_text}

    # The events in the event category.
    member events : ::Array(AWS::Redshift::EventInfoMap), "Events",
      xml_read: {name: "Events", kind: :list, elem: :struct}

    define_shape_methods
  end

  class EventCategoriesMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of event categories descriptions.
    member event_categories_map_list : ::Array(AWS::Redshift::EventCategoriesMap), "EventCategoriesMapList",
      xml_read: {name: "EventCategoriesMapList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes event information.
  class EventInfoMap
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of an Amazon Redshift event.
    member event_id : ::String, "EventId",
      xml_read: {name: "EventId", kind: :read_text}

    # The category of an Amazon Redshift event.
    member event_categories : ::Array(::String), "EventCategories",
      xml_read: {name: "EventCategories", kind: :list, elem: :read_text}

    # The description of an Amazon Redshift event.
    member event_description : ::String, "EventDescription",
      xml_read: {name: "EventDescription", kind: :read_text}

    # The severity of the event.
    #
    # Values: ERROR, INFO
    member severity : ::String, "Severity",
      xml_read: {name: "Severity", kind: :read_text}

    define_shape_methods
  end

  # Describes event subscriptions.
  class EventSubscription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Web Services account associated with the Amazon Redshift
    # event notification subscription.
    member customer_aws_id : ::String, "CustomerAwsId",
      xml_read: {name: "CustomerAwsId", kind: :read_text}

    # The name of the Amazon Redshift event notification subscription.
    member cust_subscription_id : ::String, "CustSubscriptionId",
      xml_read: {name: "CustSubscriptionId", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Amazon SNS topic used by the
    # event notification subscription.
    member sns_topic_arn : ::String, "SnsTopicArn",
      xml_read: {name: "SnsTopicArn", kind: :read_text}

    # The status of the Amazon Redshift event notification subscription.
    #
    # Constraints:
    #
    # - Can be one of the following: active | no-permission |
    #   topic-not-exist
    # - The status "no-permission" indicates that Amazon Redshift no longer
    #   has permission to post to the Amazon SNS topic. The status
    #   "topic-not-exist" indicates that the topic was deleted after the
    #   subscription was created.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The date and time the Amazon Redshift event notification subscription
    # was created.
    member subscription_creation_time : ::Time, "SubscriptionCreationTime",
      xml_read: {name: "SubscriptionCreationTime", kind: :read_time}

    # The source type of the events returned by the Amazon Redshift event
    # notification, such as cluster, cluster-snapshot,
    # cluster-parameter-group, cluster-security-group, or scheduled-action.
    member source_type : ::String, "SourceType",
      xml_read: {name: "SourceType", kind: :read_text}

    # A list of the sources that publish events to the Amazon Redshift event
    # notification subscription.
    member source_ids_list : ::Array(::String), "SourceIdsList",
      xml_read: {name: "SourceIdsList", kind: :list, elem: :read_text}

    # The list of Amazon Redshift event categories specified in the event
    # notification subscription.
    #
    # Values: Configuration, Management, Monitoring, Security, Pending
    member event_categories_list : ::Array(::String), "EventCategoriesList",
      xml_read: {name: "EventCategoriesList", kind: :list, elem: :read_text}

    # The event severity specified in the Amazon Redshift event notification
    # subscription.
    #
    # Values: ERROR, INFO
    member severity : ::String, "Severity",
      xml_read: {name: "Severity", kind: :read_text}

    # A boolean value indicating whether the subscription is enabled; `true`
    # indicates that the subscription is enabled.
    member enabled : ::Bool, "Enabled",
      xml_read: {name: "Enabled", kind: :read_bool}

    # The list of tags for the event subscription.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The request would exceed the allowed number of event subscriptions for
  # this account. For information about increasing your quota, go to [Limits
  # in Amazon
  # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
  # in the *Amazon Redshift Cluster Management Guide*.
  class EventSubscriptionQuotaExceededFault < ServiceError
    query_error
  end

  class EventSubscriptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of event subscriptions.
    member event_subscriptions_list : ::Array(AWS::Redshift::EventSubscription), "EventSubscriptionsList",
      xml_read: {name: "EventSubscriptionsList", kind: :list, elem: :struct}

    define_shape_methods
  end

  class EventsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of `Event` instances.
    member events : ::Array(AWS::Redshift::Event), "Events",
      xml_read: {name: "Events", kind: :list, elem: :struct}

    define_shape_methods
  end

  class FailoverPrimaryComputeInputMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the cluster for which the primary compute
    # unit will be failed over to another Availability Zone.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class FailoverPrimaryComputeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request parameters to get cluster credentials.
  class GetClusterCredentialsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of a database user. If a user name matching `DbUser` exists
    # in the database, the temporary user credentials have the same
    # permissions as the existing user. If `DbUser` doesn't exist in the
    # database and `Autocreate` is `True`, a new user is created using the
    # value for `DbUser` with PUBLIC permissions. If a database user
    # matching the value for `DbUser` doesn't exist and `Autocreate` is
    # `False`, then the command succeeds but the connection attempt will
    # fail because the user doesn't exist in the database.
    #
    # For more information, see [CREATE
    # USER](https://docs.aws.amazon.com/redshift/latest/dg/r_CREATE_USER.html)
    # in the Amazon Redshift Database Developer Guide.
    #
    # Constraints:
    #
    # - Must be 1 to 64 alphanumeric characters or hyphens. The user name
    #   can't be `PUBLIC`.
    # - Must contain uppercase or lowercase letters, numbers, underscore,
    #   plus sign, period (dot), at symbol (@), or hyphen.
    # - First character must be a letter.
    # - Must not contain a colon ( : ) or slash ( / ).
    # - Cannot be a reserved word. A list of reserved words can be found in
    #   [Reserved
    #   Words](http://docs.aws.amazon.com/redshift/latest/dg/r_pg_keywords.html)
    #   in the Amazon Redshift Database Developer Guide.
    member db_user : ::String, "DbUser", required: true,
      query: {key: "DbUser", kind: :scalar}

    # The name of a database that `DbUser` is authorized to log on to. If
    # `DbName` is not specified, `DbUser` can log on to any existing
    # database.
    #
    # Constraints:
    #
    # - Must be 1 to 64 alphanumeric characters or hyphens
    # - Must contain uppercase or lowercase letters, numbers, underscore,
    #   plus sign, period (dot), at symbol (@), or hyphen.
    # - First character must be a letter.
    # - Must not contain a colon ( : ) or slash ( / ).
    # - Cannot be a reserved word. A list of reserved words can be found in
    #   [Reserved
    #   Words](http://docs.aws.amazon.com/redshift/latest/dg/r_pg_keywords.html)
    #   in the Amazon Redshift Database Developer Guide.
    member db_name : ::String, "DbName",
      query: {key: "DbName", kind: :scalar}

    # The unique identifier of the cluster that contains the database for
    # which you are requesting credentials. This parameter is case
    # sensitive.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The number of seconds until the returned temporary password expires.
    #
    # Constraint: minimum 900, maximum 3600.
    #
    # Default: 900
    member duration_seconds : ::Int32, "DurationSeconds",
      query: {key: "DurationSeconds", kind: :scalar}

    # Create a database user with the name specified for the user named in
    # `DbUser` if one does not exist.
    member auto_create : ::Bool, "AutoCreate",
      query: {key: "AutoCreate", kind: :scalar}

    # A list of the names of existing database groups that the user named in
    # `DbUser` will join for the current session, in addition to any group
    # memberships for an existing user. If not specified, a new user is
    # added only to PUBLIC.
    #
    # Database group name constraints
    #
    # - Must be 1 to 64 alphanumeric characters or hyphens
    # - Must contain only lowercase letters, numbers, underscore, plus sign,
    #   period (dot), at symbol (@), or hyphen.
    # - First character must be a letter.
    # - Must not contain a colon ( : ) or slash ( / ).
    # - Cannot be a reserved word. A list of reserved words can be found in
    #   [Reserved
    #   Words](http://docs.aws.amazon.com/redshift/latest/dg/r_pg_keywords.html)
    #   in the Amazon Redshift Database Developer Guide.
    member db_groups : ::Array(::String), "DbGroups",
      query: {key: "DbGroups", kind: :list, member_name: "DbGroup"}

    # The custom domain name for the cluster credentials.
    member custom_domain_name : ::String, "CustomDomainName",
      query: {key: "CustomDomainName", kind: :scalar}

    define_shape_methods
  end

  class GetClusterCredentialsWithIAMMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the database for which you are requesting credentials. If
    # the database name is specified, the IAM policy must allow access to
    # the resource `dbname` for the specified database name. If the database
    # name is not specified, access to all databases is allowed.
    member db_name : ::String, "DbName",
      query: {key: "DbName", kind: :scalar}

    # The unique identifier of the cluster that contains the database for
    # which you are requesting credentials.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The number of seconds until the returned temporary password expires.
    #
    # Range: 900-3600. Default: 900.
    member duration_seconds : ::Int32, "DurationSeconds",
      query: {key: "DurationSeconds", kind: :scalar}

    # The custom domain name for the IAM message cluster credentials.
    member custom_domain_name : ::String, "CustomDomainName",
      query: {key: "CustomDomainName", kind: :scalar}

    define_shape_methods
  end

  # The request parameters for `GetIdentityCenterAuthToken`.
  class GetIdentityCenterAuthTokenRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A list of cluster identifiers that the generated token can be used
    # with. The token will be scoped to only allow authentication to the
    # specified clusters.
    #
    # Constraints:
    #
    # - `ClusterIds` must contain at least 1 cluster identifier.
    # - `ClusterIds` can hold a maximum of 20 cluster identifiers.
    # - Cluster identifiers must be 1 to 63 characters in length.
    # - The characters accepted for cluster identifiers are the following:
    #   Alphanumeric characters
    # - Hyphens
    #
    # Cluster identifiers must start with a letter.
    #
    # Cluster identifiers can't end with a hyphen or contain two consecutive
    # hyphens.
    member cluster_ids : ::Array(::String), "ClusterIds", required: true,
      query: {key: "ClusterIds", kind: :list, member_name: "ClusterIdentifier"}

    define_shape_methods
  end

  # The response from GetIdentityCenterAuthToken containing the encrypted
  # authentication token and expiration time.
  class GetIdentityCenterAuthTokenResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The encrypted authentication token containing the caller's Amazon Web
    # Services IAM Identity Center identity information. This token is
    # encrypted using Key Management Service and can only be decrypted by
    # the specified Amazon Redshift clusters. Use this token with Amazon
    # Redshift drivers to authenticate using your Amazon Web Services IAM
    # Identity Center identity.
    member token : ::String, "Token",
      xml_read: {name: "Token", kind: :read_text}

    # The time (UTC) when the token expires. After this timestamp, the token
    # will no longer be valid for authentication.
    member expiration_time : ::Time, "ExpirationTime",
      xml_read: {name: "ExpirationTime", kind: :read_time}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token="
      io << "[REDACTED]"
      io << ", expiration_time="
      @expiration_time.inspect(io)
      io << ">"
    end
  end

  class GetReservedNodeExchangeConfigurationOptionsInputMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The action type of the reserved-node configuration. The action type
    # can be an exchange initiated from either a snapshot or a resize.
    member action_type : (AWS::Redshift::ReservedNodeExchangeActionType | ::String), "ActionType", required: true,
      query: {key: "ActionType", kind: :scalar}

    # The identifier for the cluster that is the source for a reserved-node
    # exchange.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The identifier for the snapshot that is the source for the
    # reserved-node exchange.
    member snapshot_identifier : ::String, "SnapshotIdentifier",
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified
    # `MaxRecords` value, a value is returned in a `Marker` field of the
    # response. You can retrieve the next set of records by retrying the
    # command with the returned marker value.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `GetReservedNodeExchangeConfigurationOptions` request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by the `MaxRecords` parameter. You
    # can retrieve the next set of response records by providing the
    # returned marker value in the `Marker` parameter and retrying the
    # request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class GetReservedNodeExchangeConfigurationOptionsOutputMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A pagination token provided by a previous
    # `GetReservedNodeExchangeConfigurationOptions` request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # the configuration options for the reserved-node exchange. These
    # options include information about the source reserved node and target
    # reserved node. Details include the node type, the price, the node
    # count, and the offering type.
    member reserved_node_configuration_option_list : ::Array(AWS::Redshift::ReservedNodeConfigurationOption), "ReservedNodeConfigurationOptionList",
      xml_read: {name: "ReservedNodeConfigurationOptionList", kind: :list, elem: :struct}

    define_shape_methods
  end

  class GetReservedNodeExchangeOfferingsInputMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A string representing the node identifier for the DC1 Reserved Node to
    # be exchanged.
    member reserved_node_id : ::String, "ReservedNodeId", required: true,
      query: {key: "ReservedNodeId", kind: :scalar}

    # An integer setting the maximum number of ReservedNodeOfferings to
    # retrieve.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # A value that indicates the starting point for the next set of
    # ReservedNodeOfferings.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class GetReservedNodeExchangeOfferingsOutputMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional parameter that specifies the starting point for returning
    # a set of response records. When the results of a
    # `GetReservedNodeExchangeOfferings` request exceed the value specified
    # in MaxRecords, Amazon Redshift returns a value in the marker field of
    # the response. You can retrieve the next set of response records by
    # providing the returned marker value in the marker parameter and
    # retrying the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Returns an array of ReservedNodeOffering objects.
    member reserved_node_offerings : ::Array(AWS::Redshift::ReservedNodeOffering), "ReservedNodeOfferings",
      xml_read: {name: "ReservedNodeOfferings", kind: :list, elem: :struct}

    define_shape_methods
  end

  class GetResourcePolicyMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource of which its resource
    # policy is fetched.
    member resource_arn : ::String, "ResourceArn", required: true,
      query: {key: "ResourceArn", kind: :scalar}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The content of the resource policy.
    member resource_policy : AWS::Redshift::ResourcePolicy, "ResourcePolicy",
      xml_read: {name: "ResourcePolicy", kind: :struct}

    define_shape_methods
  end

  # Returns information about an HSM client certificate. The certificate is
  # stored in a secure Hardware Storage Module (HSM), and used by the Amazon
  # Redshift cluster to encrypt data files.
  class HsmClientCertificate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of the HSM client certificate.
    member hsm_client_certificate_identifier : ::String, "HsmClientCertificateIdentifier",
      xml_read: {name: "HsmClientCertificateIdentifier", kind: :read_text}

    # The public key that the Amazon Redshift cluster will use to connect to
    # the HSM. You must register the public key in the HSM.
    member hsm_client_certificate_public_key : ::String, "HsmClientCertificatePublicKey",
      xml_read: {name: "HsmClientCertificatePublicKey", kind: :read_text}

    # The list of tags for the HSM client certificate.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # There is already an existing Amazon Redshift HSM client certificate with
  # the specified identifier.
  class HsmClientCertificateAlreadyExistsFault < ServiceError
    query_error
  end

  class HsmClientCertificateMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of the identifiers for one or more HSM client certificates used
    # by Amazon Redshift clusters to store and retrieve database encryption
    # keys in an HSM.
    member hsm_client_certificates : ::Array(AWS::Redshift::HsmClientCertificate), "HsmClientCertificates",
      xml_read: {name: "HsmClientCertificates", kind: :list, elem: :struct}

    define_shape_methods
  end

  # There is no Amazon Redshift HSM client certificate with the specified
  # identifier.
  class HsmClientCertificateNotFoundFault < ServiceError
    query_error
  end

  # The quota for HSM client certificates has been reached. For information
  # about increasing your quota, go to [Limits in Amazon
  # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
  # in the *Amazon Redshift Cluster Management Guide*.
  class HsmClientCertificateQuotaExceededFault < ServiceError
    query_error
  end

  # Returns information about an HSM configuration, which is an object that
  # describes to Amazon Redshift clusters the information they require to
  # connect to an HSM where they can store database encryption keys.
  class HsmConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Amazon Redshift HSM configuration.
    member hsm_configuration_identifier : ::String, "HsmConfigurationIdentifier",
      xml_read: {name: "HsmConfigurationIdentifier", kind: :read_text}

    # A text description of the HSM configuration.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The IP address that the Amazon Redshift cluster must use to access the
    # HSM.
    member hsm_ip_address : ::String, "HsmIpAddress",
      xml_read: {name: "HsmIpAddress", kind: :read_text}

    # The name of the partition in the HSM where the Amazon Redshift
    # clusters will store their database encryption keys.
    member hsm_partition_name : ::String, "HsmPartitionName",
      xml_read: {name: "HsmPartitionName", kind: :read_text}

    # The list of tags for the HSM configuration.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # There is already an existing Amazon Redshift HSM configuration with the
  # specified identifier.
  class HsmConfigurationAlreadyExistsFault < ServiceError
    query_error
  end

  class HsmConfigurationMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of `HsmConfiguration` objects.
    member hsm_configurations : ::Array(AWS::Redshift::HsmConfiguration), "HsmConfigurations",
      xml_read: {name: "HsmConfigurations", kind: :list, elem: :struct}

    define_shape_methods
  end

  # There is no Amazon Redshift HSM configuration with the specified
  # identifier.
  class HsmConfigurationNotFoundFault < ServiceError
    query_error
  end

  # The quota for HSM configurations has been reached. For information about
  # increasing your quota, go to [Limits in Amazon
  # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
  # in the *Amazon Redshift Cluster Management Guide*.
  class HsmConfigurationQuotaExceededFault < ServiceError
    query_error
  end

  # Describes the status of changes to HSM settings.
  class HsmStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the name of the HSM client certificate the Amazon Redshift
    # cluster uses to retrieve the data encryption keys stored in an HSM.
    member hsm_client_certificate_identifier : ::String, "HsmClientCertificateIdentifier",
      xml_read: {name: "HsmClientCertificateIdentifier", kind: :read_text}

    # Specifies the name of the HSM configuration that contains the
    # information the Amazon Redshift cluster can use to retrieve and store
    # keys in an HSM.
    member hsm_configuration_identifier : ::String, "HsmConfigurationIdentifier",
      xml_read: {name: "HsmConfigurationIdentifier", kind: :read_text}

    # Reports whether the Amazon Redshift cluster has finished applying any
    # HSM settings changes specified in a modify cluster command.
    #
    # Values: active, applying
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  # Describes an IP range used in a security group.
  class IPRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status of the IP range, for example, "authorized".
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The IP range in Classless Inter-Domain Routing (CIDR) notation.
    member cidrip : ::String, "CIDRIP",
      xml_read: {name: "CIDRIP", kind: :read_text}

    # The list of tags for the IP range.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The identity configuration of a cluster.
  class IdentityConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identity federation setting for the cluster, which controls how a
    # TIP for IAM federated user's login is handled.
    member identity_federation : AWS::Redshift::IdentityFederationSetting, "IdentityFederation",
      query: {key: "IdentityFederation", kind: :nested},
      xml_read: {name: "IdentityFederation", kind: :struct}

    # The system roles federation setting for the cluster, which controls
    # the Amazon Redshift system-defined roles that an identity provider
    # (IdP) group can grant.
    member system_roles_federation : AWS::Redshift::SystemRolesFederationSetting, "SystemRolesFederation",
      query: {key: "SystemRolesFederation", kind: :nested},
      xml_read: {name: "SystemRolesFederation", kind: :struct}

    define_shape_methods
  end

  # The identity federation setting for a cluster, which controls how a TIP
  # for IAM federated user's login is handled, and whether it is inherited
  # from the account.
  class IdentityFederationSetting
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identity federation mode for the cluster, which determines how a
    # TIP for IAM federated user's login is handled.
    #
    # Valid values are:
    #
    # - `DEFAULT` – Preserves existing IAM role-based access and records
    #   the IAM federated user's subject in
    #   [STL_CONNECTION_LOG](https://docs.aws.amazon.com/redshift/latest/dg/r_STL_CONNECTION_LOG.html).
    #   If the IAM role has no database user, the federated user logs in as
    #   the database user with the same name, which is created if it doesn't
    #   exist. The login fails if that database user exists but is not
    #   enabled for federation. Does not associate IdP groups with database
    #   roles.
    # - `FEDERATED` – Logs the IAM federated user in as the database user
    #   with the same name, or creates that user if none exists. Does not
    #   associate IdP groups with database roles.
    # - `FEDERATED_WITH_GROUPS` – Everything in `FEDERATED`. In addition,
    #   associates each IdP group with the existing database role with the
    #   same name. Associates a group with a system-defined role only if the
    #   system roles federation setting allows it.
    member mode : (AWS::Redshift::IdentityFederationValue | ::String), "Mode",
      query: {key: "Mode", kind: :scalar},
      xml_read: {name: "Mode", kind: :enum}

    # Whether the identity federation mode is inherited from the account. If
    # `false`, the account-level mode is overridden for this cluster.
    member inherited : ::Bool, "Inherited",
      query: {key: "Inherited", kind: :scalar},
      xml_read: {name: "Inherited", kind: :read_bool}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::IdentityFederationValue, IdentityFederationValue,
    {Default, "DEFAULT", ""},
    {Federated, "FEDERATED", ""},
    {FederatedWithGroups, "FEDERATED_WITH_GROUPS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ImpactRankingType, ImpactRankingType,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  # You have exceeded the allowed number of table restore requests. Wait for
  # your current table restore requests to complete before making a new
  # request.
  class InProgressTableRestoreQuotaExceededFault < ServiceError
    query_error
  end

  # The content of an inbound integration.
  class InboundIntegration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of an inbound integration.
    member integration_arn : ::String, "IntegrationArn",
      xml_read: {name: "IntegrationArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the source of an inbound
    # integration.
    member source_arn : ::String, "SourceArn",
      xml_read: {name: "SourceArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the target of an inbound
    # integration.
    member target_arn : ::String, "TargetArn",
      xml_read: {name: "TargetArn", kind: :read_text}

    # The status of an inbound integration.
    member status : (AWS::Redshift::ZeroETLIntegrationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The outstanding errors of an inbound integration. Each item is an
    # "IntegrationError". This is null if there is no error.
    member errors : ::Array(AWS::Redshift::IntegrationError), "Errors",
      xml_read: {name: "Errors", kind: :list, elem: :struct}

    # The creation time of an inbound integration.
    member create_time : ::Time, "CreateTime",
      xml_read: {name: "CreateTime", kind: :read_time}

    define_shape_methods
  end

  class InboundIntegrationsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of InboundIntegration instances.
    member inbound_integrations : ::Array(AWS::Redshift::InboundIntegration), "InboundIntegrations",
      xml_read: {name: "InboundIntegrations", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The specified options are incompatible.
  class IncompatibleOrderableOptions < ServiceError
    query_error
  end

  # The number of nodes specified exceeds the allotted capacity of the
  # cluster.
  class InsufficientClusterCapacityFault < ServiceError
    query_error
  end

  # The cluster does not have read bucket or put object permissions on the
  # S3 bucket specified when enabling logging.
  class InsufficientS3BucketPolicyFault < ServiceError
    query_error
  end

  class Integration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the integration.
    member integration_arn : ::String, "IntegrationArn",
      xml_read: {name: "IntegrationArn", kind: :read_text}

    # The name of the integration.
    member integration_name : ::String, "IntegrationName",
      xml_read: {name: "IntegrationName", kind: :read_text}

    # The Amazon Resource Name (ARN) of the database used as the source for
    # replication.
    member source_arn : ::String, "SourceArn",
      xml_read: {name: "SourceArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Amazon Redshift data warehouse
    # to use as the target for replication.
    member target_arn : ::String, "TargetArn",
      xml_read: {name: "TargetArn", kind: :read_text}

    # The current status of the integration.
    member status : (AWS::Redshift::ZeroETLIntegrationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # Any errors associated with the integration.
    member errors : ::Array(AWS::Redshift::IntegrationError), "Errors",
      xml_read: {name: "Errors", kind: :list, elem: :struct}

    # The time (UTC) when the integration was created.
    member create_time : ::Time, "CreateTime",
      xml_read: {name: "CreateTime", kind: :read_time}

    # The description of the integration.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The Key Management Service (KMS) key identifier for the key used to
    # encrypt the integration.
    member kms_key_id : ::String, "KMSKeyId",
      xml_read: {name: "KMSKeyId", kind: :read_text}

    # The encryption context for the integration. For more information, see
    # [Encryption
    # context](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#encrypt_context)
    # in the *Amazon Web Services Key Management Service Developer Guide*.
    member additional_encryption_context : ::Hash(::String, ::String), "AdditionalEncryptionContext",
      xml_read: {name: "AdditionalEncryptionContext", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })}

    # The list of tags associated with the integration.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The integration you are trying to create already exists.
  class IntegrationAlreadyExistsFault < ServiceError
    query_error
  end

  # A conflicting conditional operation is currently in progress against
  # this resource. This typically occurs when there are multiple requests
  # being made to the same resource at the same time, and these requests
  # conflict with each other.
  class IntegrationConflictOperationFault < ServiceError
    query_error
  end

  # The integration is in an invalid state and can't perform the requested
  # operation.
  class IntegrationConflictStateFault < ServiceError
    query_error
  end

  # The error of an inbound integration.
  class IntegrationError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The error code of an inbound integration error.
    member error_code : ::String, "ErrorCode", required: true,
      xml_read: {name: "ErrorCode", kind: :read_text}

    # The error message of an inbound integration error.
    member error_message : ::String, "ErrorMessage",
      xml_read: {name: "ErrorMessage", kind: :read_text}

    define_shape_methods
  end

  # The integration can't be found.
  class IntegrationNotFoundFault < ServiceError
    query_error
  end

  # You can't create any more zero-ETL or S3 event integrations because the
  # quota has been reached.
  class IntegrationQuotaExceededFault < ServiceError
    query_error
  end

  # The specified integration source can't be found.
  class IntegrationSourceNotFoundFault < ServiceError
    query_error
  end

  # The specified integration target can't be found.
  class IntegrationTargetNotFoundFault < ServiceError
    query_error
  end

  class IntegrationsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # List of integrations that are described.
    member integrations : ::Array(AWS::Redshift::Integration), "Integrations",
      xml_read: {name: "Integrations", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The authentication profile request is not valid. The profile name can't
  # be null or empty. The authentication profile API operation must be
  # available in the Amazon Web Services Region.
  class InvalidAuthenticationProfileRequestFault < ServiceError
    query_error
  end

  # The status of the authorization is not valid.
  class InvalidAuthorizationStateFault < ServiceError
    query_error
  end

  # The cluster parameter group action can not be completed because another
  # task is in progress that involves the parameter group. Wait a few
  # moments and try the operation again.
  class InvalidClusterParameterGroupStateFault < ServiceError
    query_error
  end

  # The state of the cluster security group is not `available`.
  class InvalidClusterSecurityGroupStateFault < ServiceError
    query_error
  end

  # The cluster snapshot schedule state is not valid.
  class InvalidClusterSnapshotScheduleStateFault < ServiceError
    query_error
  end

  # The specified cluster snapshot is not in the `available` state, or other
  # accounts are authorized to access the snapshot.
  class InvalidClusterSnapshotStateFault < ServiceError
    query_error
  end

  # The specified cluster is not in the `available` state.
  class InvalidClusterStateFault < ServiceError
    query_error
  end

  # The cluster subnet group cannot be deleted because it is in use.
  class InvalidClusterSubnetGroupStateFault < ServiceError
    query_error
  end

  # The state of the subnet is invalid.
  class InvalidClusterSubnetStateFault < ServiceError
    query_error
  end

  # The provided cluster track name is not valid.
  class InvalidClusterTrackFault < ServiceError
    query_error
  end

  # There is an error with the datashare.
  class InvalidDataShareFault < ServiceError
    query_error
  end

  # The Elastic IP (EIP) is invalid or cannot be found.
  class InvalidElasticIpFault < ServiceError
    query_error
  end

  # The status of the endpoint is not valid.
  class InvalidEndpointStateFault < ServiceError
    query_error
  end

  # The specified HSM client certificate is not in the `available` state, or
  # it is still in use by one or more Amazon Redshift clusters.
  class InvalidHsmClientCertificateStateFault < ServiceError
    query_error
  end

  # The specified HSM configuration is not in the `available` state, or it
  # is still in use by one or more Amazon Redshift clusters.
  class InvalidHsmConfigurationStateFault < ServiceError
    query_error
  end

  # The namespace isn't valid because the namespace doesn't exist. Provide a
  # valid namespace.
  class InvalidNamespaceFault < ServiceError
    query_error
  end

  # The resource policy isn't valid.
  class InvalidPolicyFault < ServiceError
    query_error
  end

  # Indicates that the Reserved Node being exchanged is not in an active
  # state.
  class InvalidReservedNodeStateFault < ServiceError
    query_error
  end

  # The restore is invalid.
  class InvalidRestoreFault < ServiceError
    query_error
  end

  # The retention period specified is either in the past or is not a valid
  # value.
  #
  # The value must be either -1 or an integer between 1 and 3,653.
  class InvalidRetentionPeriodFault < ServiceError
    query_error
  end

  # The S3 bucket name is invalid. For more information about naming rules,
  # go to [Bucket Restrictions and
  # Limitations](https://docs.aws.amazon.com/AmazonS3/latest/dev/BucketRestrictions.html)
  # in the Amazon Simple Storage Service (S3) Developer Guide.
  class InvalidS3BucketNameFault < ServiceError
    query_error
  end

  # The string specified for the logging S3 key prefix does not comply with
  # the documented constraints.
  class InvalidS3KeyPrefixFault < ServiceError
    query_error
  end

  # The schedule you submitted isn't valid.
  class InvalidScheduleFault < ServiceError
    query_error
  end

  # The scheduled action is not valid.
  class InvalidScheduledActionFault < ServiceError
    query_error
  end

  # The snapshot copy grant can't be deleted because it is used by one or
  # more clusters.
  class InvalidSnapshotCopyGrantStateFault < ServiceError
    query_error
  end

  # The requested subnet is not valid, or not all of the subnets are in the
  # same VPC.
  class InvalidSubnet < ServiceError
    query_error
  end

  # The subscription request is invalid because it is a duplicate request.
  # This subscription request is already in progress.
  class InvalidSubscriptionStateFault < ServiceError
    query_error
  end

  # The value specified for the `sourceDatabaseName`, `sourceSchemaName`, or
  # `sourceTableName` parameter, or a combination of these, doesn't exist in
  # the snapshot.
  class InvalidTableRestoreArgumentFault < ServiceError
    query_error
  end

  # The tag is invalid.
  class InvalidTagFault < ServiceError
    query_error
  end

  # The usage limit is not valid.
  class InvalidUsageLimitFault < ServiceError
    query_error
  end

  # The cluster subnet group does not cover all Availability Zones.
  class InvalidVPCNetworkStateFault < ServiceError
    query_error
  end

  # There are no subnets in your VPC with associated IPv6 CIDR blocks. To
  # use dual-stack mode, associate an IPv6 CIDR block with each subnet in
  # your VPC.
  class Ipv6CidrBlockNotFoundFault < ServiceError
    query_error
  end

  # The Lake Formation scope.
  class LakeFormationQuery
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Determines whether the query scope is enabled or disabled.
    member authorization : (AWS::Redshift::ServiceAuthorization | ::String), "Authorization", required: true,
      query: {key: "Authorization", kind: :scalar},
      xml_read: {name: "Authorization", kind: :enum}

    define_shape_methods
  end

  # A list of scopes set up for Lake Formation integration.
  module LakeFormationScopeUnion
    module Readers
      define_variant_readers(
        {as_lake_formation_query, Variants::LakeFormationQuery, AWS::Redshift::LakeFormationQuery},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
      include ::AWS::Core::QueryEncodable

      def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The Lake Formation scope.
      class LakeFormationQuery
        include ::AWS::Core::QueryEncodable
        getter value : AWS::Redshift::LakeFormationQuery

        def initialize(@value : AWS::Redshift::LakeFormationQuery)
        end

        include Readers
        override_variant_reader(as_lake_formation_query, AWS::Redshift::LakeFormationQuery)

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "LakeFormationQuery"])
        end
      end
    end

    alias Type = Variants::LakeFormationQuery | Unknown

    define_variant_factories(
      {lake_formation_query, LakeFormationQuery, AWS::Redshift::LakeFormationQuery},
    )

    def self.from_xml(reader : ::XML::Reader) : Type
      value : Type? = nil
      AWS::Core::XML.each_child_element(reader) do |__name|
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "LakeFormationScopeUnion",
            "multiple member elements on the wire (second element: #{__name.inspect})",
          )
        end
        case __name
        when "LakeFormationQuery" then value = Variants::LakeFormationQuery.new(AWS::Redshift::LakeFormationQuery.from_xml(reader))
        else
          AWS::Core::XML.skip_element(reader)
          value = Unknown.new
        end
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "LakeFormationScopeUnion",
          "no member elements on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end
  end

  # Contains configuration information for lakehouse integration, including
  # the cluster identifier, catalog ARN, and registration status.
  class LakehouseConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier of the cluster associated with this lakehouse
    # configuration.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The Amazon Resource Name (ARN) of the IAM Identity Center application
    # used for enabling Amazon Web Services IAM Identity Center trusted
    # identity propagation on a cluster enabled with Amazon Redshift
    # federated permissions.
    member lakehouse_idc_application_arn : ::String, "LakehouseIdcApplicationArn",
      xml_read: {name: "LakehouseIdcApplicationArn", kind: :read_text}

    # The current status of the lakehouse registration. Indicates whether
    # the cluster is successfully registered with the lakehouse.
    member lakehouse_registration_status : ::String, "LakehouseRegistrationStatus",
      xml_read: {name: "LakehouseRegistrationStatus", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Glue data catalog associated
    # with the lakehouse configuration.
    member catalog_arn : ::String, "CatalogArn",
      xml_read: {name: "CatalogArn", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::LakehouseIdcRegistration, LakehouseIdcRegistration,
    {Associate, "Associate", ""},
    {Disassociate, "Disassociate", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Redshift::LakehouseRegistration, LakehouseRegistration,
    {Register, "Register", ""},
    {Deregister, "Deregister", ""},
  )

  # The encryption key has exceeded its grant limit in Amazon Web Services
  # KMS.
  class LimitExceededFault < ServiceError
    query_error
  end

  class ListRecommendationsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The unique identifier of the Amazon Redshift cluster for which the
    # list of Advisor recommendations is returned. If the neither the
    # cluster identifier and the cluster namespace ARN parameters are
    # specified, then recommendations for all clusters in the account are
    # returned.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The Amazon Redshift cluster namespace Amazon Resource Name (ARN) for
    # which the list of Advisor recommendations is returned. If the neither
    # the cluster identifier and the cluster namespace ARN parameters are
    # specified, then recommendations for all clusters in the account are
    # returned.
    member namespace_arn : ::String, "NamespaceArn",
      query: {key: "NamespaceArn", kind: :scalar}

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified MaxRecords
    # value, a value is returned in a marker field of the response. You can
    # retrieve the next set of records by retrying the command with the
    # returned marker value.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the Marker parameter and retrying the command. If the
    # Marker field is empty, all response records have been retrieved for
    # the request.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class ListRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Advisor recommendations for action on the Amazon Redshift cluster.
    member recommendations : ::Array(AWS::Redshift::Recommendation), "Recommendations",
      xml_read: {name: "Recommendations", kind: :list, elem: :struct}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the Marker parameter and retrying the command. If the
    # Marker field is empty, all response records have been retrieved for
    # the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::LogDestinationType, LogDestinationType,
    {S3, "s3", ""},
    {Cloudwatch, "cloudwatch", ""},
    {S3Table, "s3table", ""},
  )

  # Describes the system table publishing status for a cluster.
  class LoggingPublishStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status of system table publishing to S3 Tables.
    member s3_tables : AWS::Redshift::S3TablePublishStatus, "S3Tables",
      xml_read: {name: "S3Tables", kind: :struct}

    define_shape_methods
  end

  # Describes the status of logging for a cluster.
  class LoggingStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # `true` if logging is on, `false` if logging is off.
    member logging_enabled : ::Bool, "LoggingEnabled",
      xml_read: {name: "LoggingEnabled", kind: :read_bool}

    # The name of the S3 bucket where the log files are stored.
    member bucket_name : ::String, "BucketName",
      xml_read: {name: "BucketName", kind: :read_text}

    # The prefix applied to the log file names.
    member s3_key_prefix : ::String, "S3KeyPrefix",
      xml_read: {name: "S3KeyPrefix", kind: :read_text}

    # The last time that logs were delivered.
    member last_successful_delivery_time : ::Time, "LastSuccessfulDeliveryTime",
      xml_read: {name: "LastSuccessfulDeliveryTime", kind: :read_time}

    # The last time when logs failed to be delivered.
    member last_failure_time : ::Time, "LastFailureTime",
      xml_read: {name: "LastFailureTime", kind: :read_time}

    # The message indicating that logs failed to be delivered.
    member last_failure_message : ::String, "LastFailureMessage",
      xml_read: {name: "LastFailureMessage", kind: :read_text}

    # The log destination type. An enum with possible values of `s3`,
    # `cloudwatch`, and `s3table`.
    member log_destination_type : (AWS::Redshift::LogDestinationType | ::String), "LogDestinationType",
      xml_read: {name: "LogDestinationType", kind: :enum}

    # The collection of exported log types. When `LogDestinationType` is
    # `s3` or `cloudwatch`, possible values are `connectionlog`,
    # `useractivitylog`, and `userlog`. When `LogDestinationType` is
    # `s3table`, the values are the names of the system tables being
    # published.
    member log_exports : ::Array(::String), "LogExports",
      xml_read: {name: "LogExports", kind: :list, elem: :read_text}

    # The status of system table publishing to S3 Tables. This field is
    # populated only when system table publishing is active.
    member s3_tables : AWS::Redshift::S3TablePublishStatus, "S3Tables",
      xml_read: {name: "S3Tables", kind: :struct}

    define_shape_methods
  end

  # Defines a maintenance track that determines which Amazon Redshift
  # version to apply during a maintenance window. If the value for
  # `MaintenanceTrack` is `current`, the cluster is updated to the most
  # recently certified maintenance release. If the value is `trailing`, the
  # cluster is updated to the previously certified maintenance release.
  class MaintenanceTrack
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the maintenance track. Possible values are `current` and
    # `trailing`.
    member maintenance_track_name : ::String, "MaintenanceTrackName",
      xml_read: {name: "MaintenanceTrackName", kind: :read_text}

    # The version number for the cluster release.
    member database_version : ::String, "DatabaseVersion",
      xml_read: {name: "DatabaseVersion", kind: :read_text}

    # An array of UpdateTarget objects to update with the maintenance track.
    member update_targets : ::Array(AWS::Redshift::UpdateTarget), "UpdateTargets",
      xml_read: {name: "UpdateTargets", kind: :list, elem: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::Mode, Mode,
    {Standard, "standard", ""},
    {HighPerformance, "high-performance", ""},
  )

  # The account-level settings to change.
  class ModifyAccountAttributesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identity configuration to apply to the account.
    member identity_configuration : AWS::Redshift::AccountIdentityConfiguration, "IdentityConfiguration",
      query: {key: "IdentityConfiguration", kind: :nested}

    define_shape_methods
  end

  # The account-level settings after the change.
  class ModifyAccountAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The account's identity configuration after the change.
    member identity_configuration : AWS::Redshift::AccountIdentityConfiguration, "IdentityConfiguration",
      xml_read: {name: "IdentityConfiguration", kind: :struct}

    define_shape_methods
  end

  class ModifyAquaInputMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster to be modified.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # This parameter is retired. Amazon Redshift automatically determines
    # whether to use AQUA (Advanced Query Accelerator).
    member aqua_configuration_status : (AWS::Redshift::AquaConfigurationStatus | ::String), "AquaConfigurationStatus",
      query: {key: "AquaConfigurationStatus", kind: :scalar}

    define_shape_methods
  end

  class ModifyAquaOutputMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # This parameter is retired. Amazon Redshift automatically determines
    # whether to use AQUA (Advanced Query Accelerator).
    member aqua_configuration : AWS::Redshift::AquaConfiguration, "AquaConfiguration",
      xml_read: {name: "AquaConfiguration", kind: :struct}

    define_shape_methods
  end

  class ModifyAuthenticationProfileMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the authentication profile to replace.
    member authentication_profile_name : ::String, "AuthenticationProfileName", required: true,
      query: {key: "AuthenticationProfileName", kind: :scalar}

    # **Required.**
    # The new content of the authentication profile in JSON format. The
    # maximum length of the JSON string is determined by a quota for your
    # account.
    member authentication_profile_content : ::String, "AuthenticationProfileContent", required: true,
      query: {key: "AuthenticationProfileContent", kind: :scalar}

    define_shape_methods
  end

  class ModifyAuthenticationProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the authentication profile that was replaced.
    member authentication_profile_name : ::String, "AuthenticationProfileName",
      xml_read: {name: "AuthenticationProfileName", kind: :read_text}

    # The updated content of the authentication profile in JSON format.
    member authentication_profile_content : ::String, "AuthenticationProfileContent",
      xml_read: {name: "AuthenticationProfileContent", kind: :read_text}

    define_shape_methods
  end

  class ModifyClusterDbRevisionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of a cluster whose database revision you want to
    # modify.
    #
    # Example: `examplecluster`
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # **Required.**
    # The identifier of the database revision. You can retrieve this value
    # from the response to the DescribeClusterDbRevisions request.
    member revision_target : ::String, "RevisionTarget", required: true,
      query: {key: "RevisionTarget", kind: :scalar}

    define_shape_methods
  end

  class ModifyClusterDbRevisionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ModifyClusterIamRolesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the cluster for which you want to associate
    # or disassociate IAM roles.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # Zero or more IAM roles to associate with the cluster. The roles must
    # be in their Amazon Resource Name (ARN) format.
    member add_iam_roles : ::Array(::String), "AddIamRoles",
      query: {key: "AddIamRoles", kind: :list, member_name: "IamRoleArn"}

    # Zero or more IAM roles in ARN format to disassociate from the cluster.
    member remove_iam_roles : ::Array(::String), "RemoveIamRoles",
      query: {key: "RemoveIamRoles", kind: :list, member_name: "IamRoleArn"}

    # The Amazon Resource Name (ARN) for the IAM role that was set as
    # default for the cluster when the cluster was last modified.
    member default_iam_role_arn : ::String, "DefaultIamRoleArn",
      query: {key: "DefaultIamRoleArn", kind: :scalar}

    define_shape_methods
  end

  class ModifyClusterIamRolesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ModifyClusterMaintenanceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A unique identifier for the cluster.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # A boolean indicating whether to enable the deferred maintenance
    # window.
    member defer_maintenance : ::Bool, "DeferMaintenance",
      query: {key: "DeferMaintenance", kind: :scalar}

    # A unique identifier for the deferred maintenance window.
    member defer_maintenance_identifier : ::String, "DeferMaintenanceIdentifier",
      query: {key: "DeferMaintenanceIdentifier", kind: :scalar}

    # A timestamp indicating the start time for the deferred maintenance
    # window.
    member defer_maintenance_start_time : ::Time, "DeferMaintenanceStartTime",
      query: {key: "DeferMaintenanceStartTime", kind: :scalar}

    # A timestamp indicating end time for the deferred maintenance window.
    # If you specify an end time, you can't specify a duration.
    member defer_maintenance_end_time : ::Time, "DeferMaintenanceEndTime",
      query: {key: "DeferMaintenanceEndTime", kind: :scalar}

    # An integer indicating the duration of the maintenance window in days.
    # If you specify a duration, you can't specify an end time. The duration
    # must be 60 days or less.
    member defer_maintenance_duration : ::Int32, "DeferMaintenanceDuration",
      query: {key: "DeferMaintenanceDuration", kind: :scalar}

    define_shape_methods
  end

  class ModifyClusterMaintenanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ModifyClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the cluster to be modified.
    #
    # Example: `examplecluster`
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The new cluster type.
    #
    # When you submit your cluster resize request, your existing cluster
    # goes into a read-only mode. After Amazon Redshift provisions a new
    # cluster based on your resize requirements, there will be outage for a
    # period while the old cluster is deleted and your connection is
    # switched to the new cluster. You can use DescribeResize to track the
    # progress of the resize request.
    #
    # Valid Values: `multi-node | single-node`
    member cluster_type : ::String, "ClusterType",
      query: {key: "ClusterType", kind: :scalar}

    # The new node type of the cluster. If you specify a new node type, you
    # must also specify the number of nodes parameter.
    #
    # For more information about resizing clusters, go to [Resizing Clusters
    # in Amazon
    # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/rs-resize-tutorial.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    #
    # Valid Values: `dc2.large` | `dc2.8xlarge` | `rg.large` | `rg.xlarge` |
    # `rg.4xlarge` | `rg.12xlarge` | `ra3.large` | `ra3.xlplus` |
    # `ra3.4xlarge` | `ra3.16xlarge`
    member node_type : ::String, "NodeType",
      query: {key: "NodeType", kind: :scalar}

    # The new number of nodes of the cluster. If you specify a new number of
    # nodes, you must also specify the node type parameter.
    #
    # For more information about resizing clusters, go to [Resizing Clusters
    # in Amazon
    # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/rs-resize-tutorial.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    #
    # Valid Values: Integer greater than `0`.
    member number_of_nodes : ::Int32, "NumberOfNodes",
      query: {key: "NumberOfNodes", kind: :scalar}

    # A list of cluster security groups to be authorized on this cluster.
    # This change is asynchronously applied as soon as possible.
    #
    # Security groups currently associated with the cluster, and not in the
    # list of groups to apply, will be revoked from the cluster.
    #
    # Constraints:
    #
    # - Must be 1 to 255 alphanumeric characters or hyphens
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    member cluster_security_groups : ::Array(::String), "ClusterSecurityGroups",
      query: {key: "ClusterSecurityGroups", kind: :list, member_name: "ClusterSecurityGroupName"}

    # A list of virtual private cloud (VPC) security groups to be associated
    # with the cluster. This change is asynchronously applied as soon as
    # possible.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # The new password for the cluster admin user. This change is
    # asynchronously applied as soon as possible. Between the time of the
    # request and the completion of the request, the `MasterUserPassword`
    # element exists in the `PendingModifiedValues` element of the operation
    # response.
    #
    # You can't use `MasterUserPassword` if `ManageMasterPassword` is
    # `true`.
    #
    # If your admin user account is locked, this operation also unlocks your
    # account and resets the failed-login counter. This option is available
    # only when account lockout security is enabled for the cluster.
    #
    # **Note:**
    #
    # Operations never return the password, so this operation provides a way
    # to regain access to the admin user account for a cluster if the
    # password is lost.
    #
    # Default: Uses existing setting.
    #
    # Constraints:
    #
    # - Must be between 8 and 64 characters in length.
    # - Must contain at least one uppercase letter.
    # - Must contain at least one lowercase letter.
    # - Must contain one number.
    # - Can be any printable ASCII character (ASCII code 33-126) except `'`
    #   (single quote), `"` (double quote), `\`, `/`, or `@`.
    member master_user_password : ::String, "MasterUserPassword",
      query: {key: "MasterUserPassword", kind: :scalar}

    # The name of the cluster parameter group to apply to this cluster. This
    # change is applied only after the cluster is rebooted. To reboot a
    # cluster use RebootCluster.
    #
    # Default: Uses existing setting.
    #
    # Constraints: The cluster parameter group must be in the same parameter
    # group family that matches the cluster version.
    member cluster_parameter_group_name : ::String, "ClusterParameterGroupName",
      query: {key: "ClusterParameterGroupName", kind: :scalar}

    # The number of days that automated snapshots are retained. If the value
    # is 0, automated snapshots are disabled. Even if automated snapshots
    # are disabled, you can still create manual snapshots when you want with
    # CreateClusterSnapshot.
    #
    # If you decrease the automated snapshot retention period from its
    # current value, existing automated snapshots that fall outside of the
    # new retention period will be immediately deleted.
    #
    # You can't disable automated snapshots for RG or RA3 node types. Set
    # the automated retention period from 1-35 days.
    #
    # Default: Uses existing setting.
    #
    # Constraints: Must be a value from 0 to 35.
    member automated_snapshot_retention_period : ::Int32, "AutomatedSnapshotRetentionPeriod",
      query: {key: "AutomatedSnapshotRetentionPeriod", kind: :scalar}

    # The default for number of days that a newly created manual snapshot is
    # retained. If the value is -1, the manual snapshot is retained
    # indefinitely. This value doesn't retroactively change the retention
    # periods of existing manual snapshots.
    #
    # The value must be either -1 or an integer between 1 and 3,653.
    #
    # The default value is -1.
    member manual_snapshot_retention_period : ::Int32, "ManualSnapshotRetentionPeriod",
      query: {key: "ManualSnapshotRetentionPeriod", kind: :scalar}

    # The weekly time range (in UTC) during which system maintenance can
    # occur, if necessary. If system maintenance is necessary during the
    # window, it may result in an outage.
    #
    # This maintenance window change is made immediately. If the new
    # maintenance window indicates the current time, there must be at least
    # 120 minutes between the current time and end of the window in order to
    # ensure that pending changes are applied.
    #
    # Default: Uses existing setting.
    #
    # Format: ddd:hh24:mi-ddd:hh24:mi, for example `wed:07:30-wed:08:00`.
    #
    # Valid Days: Mon | Tue | Wed | Thu | Fri | Sat | Sun
    #
    # Constraints: Must be at least 30 minutes.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # The new version number of the Amazon Redshift engine to upgrade to.
    #
    # For major version upgrades, if a non-default cluster parameter group
    # is currently in use, a new cluster parameter group in the cluster
    # parameter group family for the new version must be specified. The new
    # cluster parameter group can be the default for that cluster parameter
    # group family. For more information about parameters and parameter
    # groups, go to [Amazon Redshift Parameter
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-parameter-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    #
    # Example: `1.0`
    member cluster_version : ::String, "ClusterVersion",
      query: {key: "ClusterVersion", kind: :scalar}

    # If `true`, major version upgrades will be applied automatically to the
    # cluster during the maintenance window.
    #
    # Default: `false`
    member allow_version_upgrade : ::Bool, "AllowVersionUpgrade",
      query: {key: "AllowVersionUpgrade", kind: :scalar}

    # Specifies the name of the HSM client certificate the Amazon Redshift
    # cluster uses to retrieve the data encryption keys stored in an HSM.
    member hsm_client_certificate_identifier : ::String, "HsmClientCertificateIdentifier",
      query: {key: "HsmClientCertificateIdentifier", kind: :scalar}

    # Specifies the name of the HSM configuration that contains the
    # information the Amazon Redshift cluster can use to retrieve and store
    # keys in an HSM.
    member hsm_configuration_identifier : ::String, "HsmConfigurationIdentifier",
      query: {key: "HsmConfigurationIdentifier", kind: :scalar}

    # The new identifier for the cluster.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 alphanumeric characters or hyphens.
    # - Alphabetic characters must be lowercase.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    # - Must be unique for all clusters within an Amazon Web Services
    #   account.
    #
    # Example: `examplecluster`
    member new_cluster_identifier : ::String, "NewClusterIdentifier",
      query: {key: "NewClusterIdentifier", kind: :scalar}

    # If `true`, the cluster can be accessed from a public network. Only
    # clusters in VPCs can be set to be publicly available.
    #
    # Default: false
    member publicly_accessible : ::Bool, "PubliclyAccessible",
      query: {key: "PubliclyAccessible", kind: :scalar}

    # The Elastic IP (EIP) address for the cluster.
    #
    # Constraints: The cluster must be provisioned in EC2-VPC and
    # publicly-accessible through an Internet gateway. For more information
    # about provisioning clusters in EC2-VPC, go to [Supported Platforms to
    # Launch Your
    # Cluster](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html#cluster-platforms)
    # in the Amazon Redshift Cluster Management Guide.
    member elastic_ip : ::String, "ElasticIp",
      query: {key: "ElasticIp", kind: :scalar}

    # An option that specifies whether to create the cluster with enhanced
    # VPC routing enabled. To create a cluster that uses enhanced VPC
    # routing, the cluster must be in a VPC. For more information, see
    # [Enhanced VPC
    # Routing](https://docs.aws.amazon.com/redshift/latest/mgmt/enhanced-vpc-routing.html)
    # in the Amazon Redshift Cluster Management Guide.
    #
    # If this option is `true`, enhanced VPC routing is enabled.
    #
    # Default: false
    member enhanced_vpc_routing : ::Bool, "EnhancedVpcRouting",
      query: {key: "EnhancedVpcRouting", kind: :scalar}

    # The name for the maintenance track that you want to assign for the
    # cluster. This name change is asynchronous. The new track name stays in
    # the `PendingModifiedValues` for the cluster until the next maintenance
    # window. When the maintenance track changes, the cluster is switched to
    # the latest cluster release available for the maintenance track. At
    # this point, the maintenance track name is applied.
    member maintenance_track_name : ::String, "MaintenanceTrackName",
      query: {key: "MaintenanceTrackName", kind: :scalar}

    # Indicates whether the cluster is encrypted. If the value is encrypted
    # (true) and you provide a value for the `KmsKeyId` parameter, we
    # encrypt the cluster with the provided `KmsKeyId`. If you don't provide
    # a `KmsKeyId`, we encrypt with the default key.
    #
    # If the value is not encrypted (false), then the cluster is decrypted.
    member encrypted : ::Bool, "Encrypted",
      query: {key: "Encrypted", kind: :scalar}

    # The Key Management Service (KMS) key ID of the encryption key that you
    # want to use to encrypt data in the cluster.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # The option to enable relocation for an Amazon Redshift cluster between
    # Availability Zones after the cluster modification is complete.
    member availability_zone_relocation : ::Bool, "AvailabilityZoneRelocation",
      query: {key: "AvailabilityZoneRelocation", kind: :scalar}

    # The option to initiate relocation for an Amazon Redshift cluster to
    # the target Availability Zone.
    member availability_zone : ::String, "AvailabilityZone",
      query: {key: "AvailabilityZone", kind: :scalar}

    # The option to change the port of an Amazon Redshift cluster.
    #
    # Valid Values:
    #
    # - For clusters with RG or RA3 nodes - Select a port within the ranges
    #   `5431-5455` or `8191-8215`. (If you have an existing cluster with RG
    #   or RA3 nodes, it isn't required that you change the port to these
    #   ranges.)
    # - For clusters with dc2 nodes - Select a port within the range
    #   `1150-65535`.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # If `true`, Amazon Redshift uses Secrets Manager to manage this
    # cluster's admin credentials. You can't use `MasterUserPassword` if
    # `ManageMasterPassword` is true. If `ManageMasterPassword` is false or
    # not set, Amazon Redshift uses `MasterUserPassword` for the admin user
    # account's password.
    member manage_master_password : ::Bool, "ManageMasterPassword",
      query: {key: "ManageMasterPassword", kind: :scalar}

    # The ID of the Key Management Service (KMS) key used to encrypt and
    # store the cluster's admin credentials secret. You can only use this
    # parameter if `ManageMasterPassword` is true.
    member master_password_secret_kms_key_id : ::String, "MasterPasswordSecretKmsKeyId",
      query: {key: "MasterPasswordSecretKmsKeyId", kind: :scalar}

    # The IP address types that the cluster supports. Possible values are
    # `ipv4` and `dualstack`.
    member ip_address_type : ::String, "IpAddressType",
      query: {key: "IpAddressType", kind: :scalar}

    # If true and the cluster is currently only deployed in a single
    # Availability Zone, the cluster will be modified to be deployed in two
    # Availability Zones.
    member multi_az : ::Bool, "MultiAZ",
      query: {key: "MultiAZ", kind: :scalar}

    # If `true`, allocates additional compute resources for running
    # automatic optimization operations.
    #
    # Default: false
    member extra_compute_for_automatic_optimization : ::Bool, "ExtraComputeForAutomaticOptimization",
      query: {key: "ExtraComputeForAutomaticOptimization", kind: :scalar}

    # The identity configuration for the cluster.
    member identity_configuration : AWS::Redshift::IdentityConfiguration, "IdentityConfiguration",
      query: {key: "IdentityConfiguration", kind: :nested}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster_identifier="
      @cluster_identifier.inspect(io)
      io << ", cluster_type="
      @cluster_type.inspect(io)
      io << ", node_type="
      @node_type.inspect(io)
      io << ", number_of_nodes="
      @number_of_nodes.inspect(io)
      io << ", cluster_security_groups="
      @cluster_security_groups.inspect(io)
      io << ", vpc_security_group_ids="
      @vpc_security_group_ids.inspect(io)
      io << ", master_user_password="
      io << "[REDACTED]"
      io << ", cluster_parameter_group_name="
      @cluster_parameter_group_name.inspect(io)
      io << ", automated_snapshot_retention_period="
      @automated_snapshot_retention_period.inspect(io)
      io << ", manual_snapshot_retention_period="
      @manual_snapshot_retention_period.inspect(io)
      io << ", preferred_maintenance_window="
      @preferred_maintenance_window.inspect(io)
      io << ", cluster_version="
      @cluster_version.inspect(io)
      io << ", allow_version_upgrade="
      @allow_version_upgrade.inspect(io)
      io << ", hsm_client_certificate_identifier="
      @hsm_client_certificate_identifier.inspect(io)
      io << ", hsm_configuration_identifier="
      @hsm_configuration_identifier.inspect(io)
      io << ", new_cluster_identifier="
      @new_cluster_identifier.inspect(io)
      io << ", publicly_accessible="
      @publicly_accessible.inspect(io)
      io << ", elastic_ip="
      @elastic_ip.inspect(io)
      io << ", enhanced_vpc_routing="
      @enhanced_vpc_routing.inspect(io)
      io << ", maintenance_track_name="
      @maintenance_track_name.inspect(io)
      io << ", encrypted="
      @encrypted.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", availability_zone_relocation="
      @availability_zone_relocation.inspect(io)
      io << ", availability_zone="
      @availability_zone.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", manage_master_password="
      @manage_master_password.inspect(io)
      io << ", master_password_secret_kms_key_id="
      @master_password_secret_kms_key_id.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ", multi_az="
      @multi_az.inspect(io)
      io << ", extra_compute_for_automatic_optimization="
      @extra_compute_for_automatic_optimization.inspect(io)
      io << ", identity_configuration="
      @identity_configuration.inspect(io)
      io << ">"
    end
  end

  # Describes a modify cluster parameter group operation.
  class ModifyClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the parameter group to be modified.
    member parameter_group_name : ::String, "ParameterGroupName", required: true,
      query: {key: "ParameterGroupName", kind: :scalar}

    # **Required.**
    # An array of parameters to be modified. A maximum of 20 parameters can
    # be modified in a single request.
    #
    # For each parameter to be modified, you must supply at least the
    # parameter name and parameter value; other name-value pairs of the
    # parameter are optional.
    #
    # For the workload management (WLM) configuration, you must supply all
    # the name-value pairs in the wlm_json_configuration parameter.
    member parameters : ::Array(AWS::Redshift::Parameter), "Parameters", required: true,
      query: {key: "Parameters", kind: :list, member_name: "Parameter"}

    define_shape_methods
  end

  class ModifyClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ModifyClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the snapshot whose setting you want to modify.
    member snapshot_identifier : ::String, "SnapshotIdentifier", required: true,
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # The number of days that a manual snapshot is retained. If the value is
    # -1, the manual snapshot is retained indefinitely.
    #
    # If the manual snapshot falls outside of the new retention period, you
    # can specify the force option to immediately delete the snapshot.
    #
    # The value must be either -1 or an integer between 1 and 3,653.
    member manual_snapshot_retention_period : ::Int32, "ManualSnapshotRetentionPeriod",
      query: {key: "ManualSnapshotRetentionPeriod", kind: :scalar}

    # A Boolean option to override an exception if the retention period has
    # already passed.
    member force : ::Bool, "Force",
      query: {key: "Force", kind: :scalar}

    define_shape_methods
  end

  class ModifyClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member snapshot : AWS::Redshift::Snapshot, "Snapshot",
      xml_read: {name: "Snapshot", kind: :struct}

    define_shape_methods
  end

  class ModifyClusterSnapshotScheduleMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A unique identifier for the cluster whose snapshot schedule you want
    # to modify.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # A unique alphanumeric identifier for the schedule that you want to
    # associate with the cluster.
    member schedule_identifier : ::String, "ScheduleIdentifier",
      query: {key: "ScheduleIdentifier", kind: :scalar}

    # A boolean to indicate whether to remove the assoiciation between the
    # cluster and the schedule.
    member disassociate_schedule : ::Bool, "DisassociateSchedule",
      query: {key: "DisassociateSchedule", kind: :scalar}

    define_shape_methods
  end

  class ModifyClusterSubnetGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the subnet group to be modified.
    member cluster_subnet_group_name : ::String, "ClusterSubnetGroupName", required: true,
      query: {key: "ClusterSubnetGroupName", kind: :scalar}

    # A text description of the subnet group to be modified.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # **Required.**
    # An array of VPC subnet IDs. A maximum of 20 subnets can be modified in
    # a single request.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true,
      query: {key: "SubnetIds", kind: :list, member_name: "SubnetIdentifier"}

    define_shape_methods
  end

  class ModifyClusterSubnetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster_subnet_group : AWS::Redshift::ClusterSubnetGroup, "ClusterSubnetGroup",
      xml_read: {name: "ClusterSubnetGroup", kind: :struct}

    define_shape_methods
  end

  class ModifyCustomDomainAssociationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The custom domain name for a changed custom domain association.
    member custom_domain_name : ::String, "CustomDomainName", required: true,
      query: {key: "CustomDomainName", kind: :scalar}

    # **Required.**
    # The certificate Amazon Resource Name (ARN) for the changed custom
    # domain association.
    member custom_domain_certificate_arn : ::String, "CustomDomainCertificateArn", required: true,
      query: {key: "CustomDomainCertificateArn", kind: :scalar}

    # **Required.**
    # The identifier of the cluster to change a custom domain association
    # for.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class ModifyCustomDomainAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The custom domain name associated with the result for the changed
    # custom domain association.
    member custom_domain_name : ::String, "CustomDomainName",
      xml_read: {name: "CustomDomainName", kind: :read_text}

    # The certificate Amazon Resource Name (ARN) associated with the result
    # for the changed custom domain association.
    member custom_domain_certificate_arn : ::String, "CustomDomainCertificateArn",
      xml_read: {name: "CustomDomainCertificateArn", kind: :read_text}

    # The identifier of the cluster associated with the result for the
    # changed custom domain association.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The certificate expiration time associated with the result for the
    # changed custom domain association.
    member custom_domain_cert_expiry_time : ::String, "CustomDomainCertExpiryTime",
      xml_read: {name: "CustomDomainCertExpiryTime", kind: :read_text}

    define_shape_methods
  end

  class ModifyEndpointAccessMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The endpoint to be modified.
    member endpoint_name : ::String, "EndpointName", required: true,
      query: {key: "EndpointName", kind: :scalar}

    # The complete list of VPC security groups associated with the endpoint
    # after the endpoint is modified.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    define_shape_methods
  end

  class ModifyEventSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the modified Amazon Redshift event notification
    # subscription.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    # The Amazon Resource Name (ARN) of the SNS topic to be used by the
    # event notification subscription.
    member sns_topic_arn : ::String, "SnsTopicArn",
      query: {key: "SnsTopicArn", kind: :scalar}

    # The type of source that will be generating the events. For example, if
    # you want to be notified of events generated by a cluster, you would
    # set this parameter to cluster. If this value is not specified, events
    # are returned for all Amazon Redshift objects in your Amazon Web
    # Services account. You must specify a source type in order to specify
    # source IDs.
    #
    # Valid values: cluster, cluster-parameter-group,
    # cluster-security-group, cluster-snapshot, and scheduled-action.
    member source_type : ::String, "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # A list of one or more identifiers of Amazon Redshift source objects.
    # All of the objects must be of the same type as was specified in the
    # source type parameter. The event subscription will return only events
    # generated by the specified objects. If not specified, then events are
    # returned for all objects within the source type specified.
    #
    # Example: my-cluster-1, my-cluster-2
    #
    # Example: my-snapshot-20131010
    member source_ids : ::Array(::String), "SourceIds",
      query: {key: "SourceIds", kind: :list, member_name: "SourceId"}

    # Specifies the Amazon Redshift event categories to be published by the
    # event notification subscription.
    #
    # Values: configuration, management, monitoring, security, pending
    member event_categories : ::Array(::String), "EventCategories",
      query: {key: "EventCategories", kind: :list, member_name: "EventCategory"}

    # Specifies the Amazon Redshift event severity to be published by the
    # event notification subscription.
    #
    # Values: ERROR, INFO
    member severity : ::String, "Severity",
      query: {key: "Severity", kind: :scalar}

    # A Boolean value indicating if the subscription is enabled. `true`
    # indicates the subscription is enabled
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar}

    define_shape_methods
  end

  class ModifyEventSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::Redshift::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  class ModifyIntegrationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the integration to modify.
    member integration_arn : ::String, "IntegrationArn", required: true,
      query: {key: "IntegrationArn", kind: :scalar}

    # A new description for the integration.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # A new name for the integration.
    member integration_name : ::String, "IntegrationName",
      query: {key: "IntegrationName", kind: :scalar}

    define_shape_methods
  end

  class ModifyLakehouseConfigurationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the cluster whose lakehouse configuration you
    # want to modify.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # Specifies whether to register or deregister the cluster with Amazon
    # Redshift federated permissions. Valid values are `Register` or
    # `Deregister`.
    member lakehouse_registration : (AWS::Redshift::LakehouseRegistration | ::String), "LakehouseRegistration",
      query: {key: "LakehouseRegistration", kind: :scalar}

    # The name of the Glue data catalog that will be associated with the
    # cluster enabled with Amazon Redshift federated permissions.
    #
    # Constraints:
    #
    # - Must contain at least one lowercase letter.
    # - Can only contain lowercase letters (a-z), numbers (0-9), underscores
    #   (_), and hyphens (-).
    #
    # Pattern: `^[a-z0-9_-]*[a-z]+[a-z0-9_-]*$`
    #
    # Example: `my-catalog_01`
    member catalog_name : ::String, "CatalogName",
      query: {key: "CatalogName", kind: :scalar}

    # Modifies the Amazon Web Services IAM Identity Center trusted identity
    # propagation on a cluster enabled with Amazon Redshift federated
    # permissions. Valid values are `Associate` or `Disassociate`.
    member lakehouse_idc_registration : (AWS::Redshift::LakehouseIdcRegistration | ::String), "LakehouseIdcRegistration",
      query: {key: "LakehouseIdcRegistration", kind: :scalar}

    # The Amazon Resource Name (ARN) of the IAM Identity Center application
    # used for enabling Amazon Web Services IAM Identity Center trusted
    # identity propagation on a cluster enabled with Amazon Redshift
    # federated permissions.
    member lakehouse_idc_application_arn : ::String, "LakehouseIdcApplicationArn",
      query: {key: "LakehouseIdcApplicationArn", kind: :scalar}

    # A boolean value that, if `true`, validates the request without
    # actually modifying the lakehouse configuration. Use this to check for
    # errors before making changes.
    member dry_run : ::Bool, "DryRun",
      query: {key: "DryRun", kind: :scalar}

    define_shape_methods
  end

  class ModifyQev2IdcApplicationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) for the Amazon Redshift Query Editor
    # (QEV2) application that integrates with IAM Identity Center.
    member qev2_idc_application_arn : ::String, "Qev2IdcApplicationArn", required: true,
      query: {key: "Qev2IdcApplicationArn", kind: :scalar}

    # The display name for the Amazon Redshift Query Editor (QEV2) IAM
    # Identity Center application. It appears in the console.
    member idc_display_name : ::String, "IdcDisplayName",
      query: {key: "IdcDisplayName", kind: :scalar}

    define_shape_methods
  end

  class ModifyQev2IdcApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member qev2_idc_application : AWS::Redshift::Qev2IdcApplication, "Qev2IdcApplication",
      xml_read: {name: "Qev2IdcApplication", kind: :struct}

    define_shape_methods
  end

  class ModifyRedshiftIdcApplicationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN for the Redshift application that integrates with IAM Identity
    # Center.
    member redshift_idc_application_arn : ::String, "RedshiftIdcApplicationArn", required: true,
      query: {key: "RedshiftIdcApplicationArn", kind: :scalar}

    # The namespace for the Amazon Redshift IAM Identity Center application
    # to change. It determines which managed application verifies the
    # connection token.
    member identity_namespace : ::String, "IdentityNamespace",
      query: {key: "IdentityNamespace", kind: :scalar}

    # The IAM role ARN associated with the Amazon Redshift IAM Identity
    # Center application to change. It has the required permissions to be
    # assumed and invoke the IDC Identity Center API.
    member iam_role_arn : ::String, "IamRoleArn",
      query: {key: "IamRoleArn", kind: :scalar}

    # The display name for the Amazon Redshift IAM Identity Center
    # application to change. It appears on the console.
    member idc_display_name : ::String, "IdcDisplayName",
      query: {key: "IdcDisplayName", kind: :scalar}

    # The authorized token issuer list for the Amazon Redshift IAM Identity
    # Center application to change.
    member authorized_token_issuer_list : ::Array(AWS::Redshift::AuthorizedTokenIssuer), "AuthorizedTokenIssuerList",
      query: {key: "AuthorizedTokenIssuerList", kind: :list}

    # A collection of service integrations associated with the application.
    member service_integrations : ::Array(AWS::Redshift::ServiceIntegrationsUnion::Type), "ServiceIntegrations",
      query: {key: "ServiceIntegrations", kind: :list}

    define_shape_methods
  end

  class ModifyRedshiftIdcApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member redshift_idc_application : AWS::Redshift::RedshiftIdcApplication, "RedshiftIdcApplication",
      xml_read: {name: "RedshiftIdcApplication", kind: :struct}

    define_shape_methods
  end

  class ModifyScheduledActionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the scheduled action to modify.
    member scheduled_action_name : ::String, "ScheduledActionName", required: true,
      query: {key: "ScheduledActionName", kind: :scalar}

    # A modified JSON format of the scheduled action. For more information
    # about this parameter, see ScheduledAction.
    member target_action : AWS::Redshift::ScheduledActionType, "TargetAction",
      query: {key: "TargetAction", kind: :nested}

    # A modified schedule in either `at( )` or `cron( )` format. For more
    # information about this parameter, see ScheduledAction.
    member schedule : ::String, "Schedule",
      query: {key: "Schedule", kind: :scalar}

    # A different IAM role to assume to run the target action. For more
    # information about this parameter, see ScheduledAction.
    member iam_role : ::String, "IamRole",
      query: {key: "IamRole", kind: :scalar}

    # A modified description of the scheduled action.
    member scheduled_action_description : ::String, "ScheduledActionDescription",
      query: {key: "ScheduledActionDescription", kind: :scalar}

    # A modified start time of the scheduled action. For more information
    # about this parameter, see ScheduledAction.
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # A modified end time of the scheduled action. For more information
    # about this parameter, see ScheduledAction.
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # A modified enable flag of the scheduled action. If true, the scheduled
    # action is active. If false, the scheduled action is disabled.
    member enable : ::Bool, "Enable",
      query: {key: "Enable", kind: :scalar}

    define_shape_methods
  end

  class ModifySnapshotCopyRetentionPeriodMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the cluster for which you want to change the
    # retention period for either automated or manual snapshots that are
    # copied to a destination Amazon Web Services Region.
    #
    # Constraints: Must be the valid name of an existing cluster that has
    # cross-region snapshot copy enabled.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # **Required.**
    # The number of days to retain automated snapshots in the destination
    # Amazon Web Services Region after they are copied from the source
    # Amazon Web Services Region.
    #
    # By default, this only changes the retention period of copied automated
    # snapshots.
    #
    # If you decrease the retention period for automated snapshots that are
    # copied to a destination Amazon Web Services Region, Amazon Redshift
    # deletes any existing automated snapshots that were copied to the
    # destination Amazon Web Services Region and that fall outside of the
    # new retention period.
    #
    # Constraints: Must be at least 1 and no more than 35 for automated
    # snapshots.
    #
    # If you specify the `manual` option, only newly copied manual snapshots
    # will have the new retention period.
    #
    # If you specify the value of -1 newly copied manual snapshots are
    # retained indefinitely.
    #
    # Constraints: The number of days must be either -1 or an integer
    # between 1 and 3,653 for manual snapshots.
    member retention_period : ::Int32, "RetentionPeriod", required: true,
      query: {key: "RetentionPeriod", kind: :scalar}

    # Indicates whether to apply the snapshot retention period to newly
    # copied manual snapshots instead of automated snapshots.
    member manual : ::Bool, "Manual",
      query: {key: "Manual", kind: :scalar}

    define_shape_methods
  end

  class ModifySnapshotCopyRetentionPeriodResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ModifySnapshotScheduleMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A unique alphanumeric identifier of the schedule to modify.
    member schedule_identifier : ::String, "ScheduleIdentifier", required: true,
      query: {key: "ScheduleIdentifier", kind: :scalar}

    # **Required.**
    # An updated list of schedule definitions. A schedule definition is made
    # up of schedule expressions, for example, "cron(30 12 *)" or "rate(12
    # hours)".
    member schedule_definitions : ::Array(::String), "ScheduleDefinitions", required: true,
      query: {key: "ScheduleDefinitions", kind: :list, member_name: "ScheduleDefinition"}

    define_shape_methods
  end

  class ModifyUsageLimitMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the usage limit to modify.
    member usage_limit_id : ::String, "UsageLimitId", required: true,
      query: {key: "UsageLimitId", kind: :scalar}

    # The new limit amount. For more information about this parameter, see
    # UsageLimit.
    member amount : ::Int64, "Amount",
      query: {key: "Amount", kind: :scalar}

    # The new action that Amazon Redshift takes when the limit is reached.
    # For more information about this parameter, see UsageLimit.
    member breach_action : (AWS::Redshift::UsageLimitBreachAction | ::String), "BreachAction",
      query: {key: "BreachAction", kind: :scalar}

    define_shape_methods
  end

  # Object to store union of values for a provisioned cluster or serverless
  # namespace’s identifier.
  module NamespaceIdentifierUnion
    module Readers
      define_variant_readers(
        {as_serverless_identifier, Variants::ServerlessIdentifier, AWS::Redshift::ServerlessIdentifier},
        {as_provisioned_identifier, Variants::ProvisionedIdentifier, AWS::Redshift::ProvisionedIdentifier},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
      include ::AWS::Core::QueryEncodable

      def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The identifier for a serverless namespace.
      class ServerlessIdentifier
        include ::AWS::Core::QueryEncodable
        getter value : AWS::Redshift::ServerlessIdentifier

        def initialize(@value : AWS::Redshift::ServerlessIdentifier)
        end

        include Readers
        override_variant_reader(as_serverless_identifier, AWS::Redshift::ServerlessIdentifier)

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "ServerlessIdentifier"])
        end
      end

      # The identifier for a provisioned cluster.
      class ProvisionedIdentifier
        include ::AWS::Core::QueryEncodable
        getter value : AWS::Redshift::ProvisionedIdentifier

        def initialize(@value : AWS::Redshift::ProvisionedIdentifier)
        end

        include Readers
        override_variant_reader(as_provisioned_identifier, AWS::Redshift::ProvisionedIdentifier)

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "ProvisionedIdentifier"])
        end
      end
    end

    alias Type = Variants::ServerlessIdentifier | Variants::ProvisionedIdentifier | Unknown

    define_variant_factories(
      {serverless_identifier, ServerlessIdentifier, AWS::Redshift::ServerlessIdentifier},
      {provisioned_identifier, ProvisionedIdentifier, AWS::Redshift::ProvisionedIdentifier},
    )

    def self.from_xml(reader : ::XML::Reader) : Type
      value : Type? = nil
      AWS::Core::XML.each_child_element(reader) do |__name|
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NamespaceIdentifierUnion",
            "multiple member elements on the wire (second element: #{__name.inspect})",
          )
        end
        case __name
        when "ServerlessIdentifier"  then value = Variants::ServerlessIdentifier.new(AWS::Redshift::ServerlessIdentifier.from_xml(reader))
        when "ProvisionedIdentifier" then value = Variants::ProvisionedIdentifier.new(AWS::Redshift::ProvisionedIdentifier.from_xml(reader))
        else
          AWS::Core::XML.skip_element(reader)
          value = Unknown.new
        end
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NamespaceIdentifierUnion",
          "no member elements on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::NamespaceRegistrationStatus, NamespaceRegistrationStatus,
    {Registering, "Registering", ""},
    {Deregistering, "Deregistering", ""},
  )

  # Describes a network interface.
  class NetworkInterface
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The network interface identifier.
    member network_interface_id : ::String, "NetworkInterfaceId",
      xml_read: {name: "NetworkInterfaceId", kind: :read_text}

    # The subnet identifier.
    member subnet_id : ::String, "SubnetId",
      xml_read: {name: "SubnetId", kind: :read_text}

    # The IPv4 address of the network interface within the subnet.
    member private_ip_address : ::String, "PrivateIpAddress",
      xml_read: {name: "PrivateIpAddress", kind: :read_text}

    # The Availability Zone.
    member availability_zone : ::String, "AvailabilityZone",
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # The IPv6 address of the network interface within the subnet.
    member ipv6_address : ::String, "Ipv6Address",
      xml_read: {name: "Ipv6Address", kind: :read_text}

    define_shape_methods
  end

  # A list of node configurations.
  class NodeConfigurationOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The node type, such as, "ra3.4xlarge".
    member node_type : ::String, "NodeType",
      xml_read: {name: "NodeType", kind: :read_text}

    # The number of nodes.
    member number_of_nodes : ::Int32, "NumberOfNodes",
      xml_read: {name: "NumberOfNodes", kind: :read_i32}

    # The estimated disk utilizaton percentage.
    member estimated_disk_utilization_percent : ::Float64, "EstimatedDiskUtilizationPercent",
      xml_read: {name: "EstimatedDiskUtilizationPercent", kind: :read_f64}

    # The category of the node configuration recommendation.
    member mode : (AWS::Redshift::Mode | ::String), "Mode",
      xml_read: {name: "Mode", kind: :enum}

    define_shape_methods
  end

  # A set of elements to filter the returned node configurations.
  class NodeConfigurationOptionsFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the element to filter.
    member name : (AWS::Redshift::NodeConfigurationOptionsFilterName | ::String), "Name",
      query: {key: "Name", kind: :scalar}

    # The filter operator. If filter Name is NodeType only the 'in' operator
    # is supported. Provide one value to evaluate for 'eq', 'lt', 'le',
    # 'gt', and 'ge'. Provide two values to evaluate for 'between'. Provide
    # a list of values for 'in'.
    member operator : (AWS::Redshift::OperatorType | ::String), "Operator",
      query: {key: "Operator", kind: :scalar}

    # List of values. Compare Name using Operator to Values. If filter Name
    # is NumberOfNodes, then values can range from 0 to 200. If filter Name
    # is EstimatedDiskUtilizationPercent, then values can range from 0 to
    # 100. For example, filter NumberOfNodes (name) GT (operator) 3
    # (values).
    member values : ::Array(::String), "Value",
      query: {key: "Value", kind: :list, member_name: "item"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::NodeConfigurationOptionsFilterName, NodeConfigurationOptionsFilterName,
    {NodeType, "NodeType", ""},
    {NumNodes, "NumberOfNodes", ""},
    {EstimatedDiskUtilizationPercent, "EstimatedDiskUtilizationPercent", ""},
    {Mode, "Mode", ""},
  )

  class NodeConfigurationOptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of valid node configurations.
    member node_configuration_option_list : ::Array(AWS::Redshift::NodeConfigurationOption), "NodeConfigurationOptionList",
      xml_read: {name: "NodeConfigurationOptionList", kind: :list, elem: :struct}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # The operation would exceed the number of nodes allowed for a cluster.
  class NumberOfNodesPerClusterLimitExceededFault < ServiceError
    query_error
  end

  # The operation would exceed the number of nodes allotted to the account.
  #
  # For information about increasing your quota, go to [Limits in Amazon
  # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
  # in the *Amazon Redshift Cluster Management Guide*.
  class NumberOfNodesQuotaExceededFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::OperatorType, OperatorType,
    {Eq, "eq", ""},
    {Lt, "lt", ""},
    {Gt, "gt", ""},
    {Le, "le", ""},
    {Ge, "ge", ""},
    {In, "in", ""},
    {Between, "between", ""},
  )

  # Describes an orderable cluster option.
  class OrderableClusterOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The version of the orderable cluster.
    member cluster_version : ::String, "ClusterVersion",
      xml_read: {name: "ClusterVersion", kind: :read_text}

    # The cluster type, for example `multi-node`.
    member cluster_type : ::String, "ClusterType",
      xml_read: {name: "ClusterType", kind: :read_text}

    # The node type for the orderable cluster.
    member node_type : ::String, "NodeType",
      xml_read: {name: "NodeType", kind: :read_text}

    # A list of availability zones for the orderable cluster.
    member availability_zones : ::Array(AWS::Redshift::AvailabilityZone), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the output from the DescribeOrderableClusterOptions action.
  class OrderableClusterOptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An `OrderableClusterOption` structure containing information about
    # orderable options for the cluster.
    member orderable_cluster_options : ::Array(AWS::Redshift::OrderableClusterOption), "OrderableClusterOptions",
      xml_read: {name: "OrderableClusterOptions", kind: :list, elem: :struct}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # Describes a parameter in a cluster parameter group.
  class Parameter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the parameter.
    member parameter_name : ::String, "ParameterName",
      query: {key: "ParameterName", kind: :scalar},
      xml_read: {name: "ParameterName", kind: :read_text}

    # The value of the parameter. If `ParameterName` is
    # `wlm_json_configuration`, then the maximum size of `ParameterValue` is
    # 8000 characters.
    member parameter_value : ::String, "ParameterValue",
      query: {key: "ParameterValue", kind: :scalar},
      xml_read: {name: "ParameterValue", kind: :read_text}

    # A description of the parameter.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar},
      xml_read: {name: "Description", kind: :read_text}

    # The source of the parameter value, such as "engine-default" or "user".
    member source : ::String, "Source",
      query: {key: "Source", kind: :scalar},
      xml_read: {name: "Source", kind: :read_text}

    # The data type of the parameter.
    member data_type : ::String, "DataType",
      query: {key: "DataType", kind: :scalar},
      xml_read: {name: "DataType", kind: :read_text}

    # The valid range of values for the parameter.
    member allowed_values : ::String, "AllowedValues",
      query: {key: "AllowedValues", kind: :scalar},
      xml_read: {name: "AllowedValues", kind: :read_text}

    # Specifies how to apply the WLM configuration parameter. Some
    # properties can be applied dynamically, while other properties require
    # that any associated clusters be rebooted for the configuration changes
    # to be applied. For more information about parameters and parameter
    # groups, go to [Amazon Redshift Parameter
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-parameter-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    member apply_type : (AWS::Redshift::ParameterApplyType | ::String), "ApplyType",
      query: {key: "ApplyType", kind: :scalar},
      xml_read: {name: "ApplyType", kind: :enum}

    # If `true`, the parameter can be modified. Some parameters have
    # security or operational implications that prevent them from being
    # changed.
    member is_modifiable : ::Bool, "IsModifiable",
      query: {key: "IsModifiable", kind: :scalar},
      xml_read: {name: "IsModifiable", kind: :read_bool}

    # The earliest engine version to which the parameter can apply.
    member minimum_engine_version : ::String, "MinimumEngineVersion",
      query: {key: "MinimumEngineVersion", kind: :scalar},
      xml_read: {name: "MinimumEngineVersion", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ParameterApplyType, ParameterApplyType,
    {Static, "static", ""},
    {Dynamic, "dynamic", ""},
  )

  # Describes a partner integration.
  class PartnerIntegrationInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the database that receives data from a partner.
    member database_name : ::String, "DatabaseName",
      xml_read: {name: "DatabaseName", kind: :read_text}

    # The name of the partner.
    member partner_name : ::String, "PartnerName",
      xml_read: {name: "PartnerName", kind: :read_text}

    # The partner integration status.
    member status : (AWS::Redshift::PartnerIntegrationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The status message provided by the partner.
    member status_message : ::String, "StatusMessage",
      xml_read: {name: "StatusMessage", kind: :read_text}

    # The date (UTC) that the partner integration was created.
    member created_at : ::Time, "CreatedAt",
      xml_read: {name: "CreatedAt", kind: :read_time}

    # The date (UTC) that the partner integration status was last updated by
    # the partner.
    member updated_at : ::Time, "UpdatedAt",
      xml_read: {name: "UpdatedAt", kind: :read_time}

    define_shape_methods
  end

  class PartnerIntegrationInputMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Web Services account ID that owns the cluster.
    member account_id : ::String, "AccountId", required: true,
      query: {key: "AccountId", kind: :scalar}

    # **Required.**
    # The cluster identifier of the cluster that receives data from the
    # partner.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # **Required.**
    # The name of the database that receives data from the partner.
    member database_name : ::String, "DatabaseName", required: true,
      query: {key: "DatabaseName", kind: :scalar}

    # **Required.**
    # The name of the partner that is authorized to send data.
    member partner_name : ::String, "PartnerName", required: true,
      query: {key: "PartnerName", kind: :scalar}

    define_shape_methods
  end

  class PartnerIntegrationOutputMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the database that receives data from the partner.
    member database_name : ::String, "DatabaseName",
      xml_read: {name: "DatabaseName", kind: :read_text}

    # The name of the partner that is authorized to send data.
    member partner_name : ::String, "PartnerName",
      xml_read: {name: "PartnerName", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::PartnerIntegrationStatus, PartnerIntegrationStatus,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
    {RuntimeFailure, "RuntimeFailure", ""},
    {ConnectionFailure, "ConnectionFailure", ""},
  )

  # The name of the partner was not found.
  class PartnerNotFoundFault < ServiceError
    query_error
  end

  # Describes a pause cluster operation. For example, a scheduled action to
  # run the `PauseCluster` API operation.
  class PauseClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The identifier of the cluster to be paused.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar},
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    define_shape_methods
  end

  class PauseClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes cluster attributes that are in a pending state. A change to
  # one or more the attributes was requested and is in progress or will be
  # applied.
  class PendingModifiedValues
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The pending or in-progress change of the admin user password for the
    # cluster.
    member master_user_password : ::String, "MasterUserPassword",
      xml_read: {name: "MasterUserPassword", kind: :read_text}

    # The pending or in-progress change of the cluster's node type.
    member node_type : ::String, "NodeType",
      xml_read: {name: "NodeType", kind: :read_text}

    # The pending or in-progress change of the number of nodes in the
    # cluster.
    member number_of_nodes : ::Int32, "NumberOfNodes",
      xml_read: {name: "NumberOfNodes", kind: :read_i32}

    # The pending or in-progress change of the cluster type.
    member cluster_type : ::String, "ClusterType",
      xml_read: {name: "ClusterType", kind: :read_text}

    # The pending or in-progress change of the service version.
    member cluster_version : ::String, "ClusterVersion",
      xml_read: {name: "ClusterVersion", kind: :read_text}

    # The pending or in-progress change of the automated snapshot retention
    # period.
    member automated_snapshot_retention_period : ::Int32, "AutomatedSnapshotRetentionPeriod",
      xml_read: {name: "AutomatedSnapshotRetentionPeriod", kind: :read_i32}

    # The pending or in-progress change of the new identifier for the
    # cluster.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The pending or in-progress change of the ability to connect to the
    # cluster from the public network.
    member publicly_accessible : ::Bool, "PubliclyAccessible",
      xml_read: {name: "PubliclyAccessible", kind: :read_bool}

    # An option that specifies whether to create the cluster with enhanced
    # VPC routing enabled. To create a cluster that uses enhanced VPC
    # routing, the cluster must be in a VPC. For more information, see
    # [Enhanced VPC
    # Routing](https://docs.aws.amazon.com/redshift/latest/mgmt/enhanced-vpc-routing.html)
    # in the Amazon Redshift Cluster Management Guide.
    #
    # If this option is `true`, enhanced VPC routing is enabled.
    #
    # Default: false
    member enhanced_vpc_routing : ::Bool, "EnhancedVpcRouting",
      xml_read: {name: "EnhancedVpcRouting", kind: :read_bool}

    # The name of the maintenance track that the cluster will change to
    # during the next maintenance window.
    member maintenance_track_name : ::String, "MaintenanceTrackName",
      xml_read: {name: "MaintenanceTrackName", kind: :read_text}

    # The encryption type for a cluster. Possible values are: KMS and None.
    member encryption_type : ::String, "EncryptionType",
      xml_read: {name: "EncryptionType", kind: :read_text}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " master_user_password="
      io << "[REDACTED]"
      io << ", node_type="
      @node_type.inspect(io)
      io << ", number_of_nodes="
      @number_of_nodes.inspect(io)
      io << ", cluster_type="
      @cluster_type.inspect(io)
      io << ", cluster_version="
      @cluster_version.inspect(io)
      io << ", automated_snapshot_retention_period="
      @automated_snapshot_retention_period.inspect(io)
      io << ", cluster_identifier="
      @cluster_identifier.inspect(io)
      io << ", publicly_accessible="
      @publicly_accessible.inspect(io)
      io << ", enhanced_vpc_routing="
      @enhanced_vpc_routing.inspect(io)
      io << ", maintenance_track_name="
      @maintenance_track_name.inspect(io)
      io << ", encryption_type="
      @encryption_type.inspect(io)
      io << ">"
    end
  end

  # The identifier for a provisioned cluster.
  class ProvisionedIdentifier
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier for the provisioned cluster.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class PurchaseReservedNodeOfferingMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the reserved node offering you want to
    # purchase.
    member reserved_node_offering_id : ::String, "ReservedNodeOfferingId", required: true,
      query: {key: "ReservedNodeOfferingId", kind: :scalar}

    # The number of reserved nodes that you want to purchase.
    #
    # Default: `1`
    member node_count : ::Int32, "NodeCount",
      query: {key: "NodeCount", kind: :scalar}

    define_shape_methods
  end

  class PurchaseReservedNodeOfferingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member reserved_node : AWS::Redshift::ReservedNode, "ReservedNode",
      xml_read: {name: "ReservedNode", kind: :struct}

    define_shape_methods
  end

  class PutResourcePolicyMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource of which its resource
    # policy is updated.
    member resource_arn : ::String, "ResourceArn", required: true,
      query: {key: "ResourceArn", kind: :scalar}

    # **Required.**
    # The content of the resource policy being updated.
    member policy : ::String, "Policy", required: true,
      query: {key: "Policy", kind: :scalar}

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The content of the updated resource policy.
    member resource_policy : AWS::Redshift::ResourcePolicy, "ResourcePolicy",
      xml_read: {name: "ResourcePolicy", kind: :struct}

    define_shape_methods
  end

  # Contains configuration and status information for an Amazon Redshift
  # Query Editor (QEV2) application that is registered with IAM Identity
  # Center.
  class Qev2IdcApplication
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) for the IAM Identity Center instance
    # that the Amazon Redshift Query Editor (QEV2) application integrates
    # with.
    member idc_instance_arn : ::String, "IdcInstanceArn",
      xml_read: {name: "IdcInstanceArn", kind: :read_text}

    # The name of the Amazon Redshift Query Editor (QEV2) application in IAM
    # Identity Center.
    member qev2_idc_application_name : ::String, "Qev2IdcApplicationName",
      xml_read: {name: "Qev2IdcApplicationName", kind: :read_text}

    # The Amazon Resource Name (ARN) for the Amazon Redshift Query Editor
    # (QEV2) application that integrates with IAM Identity Center.
    member qev2_idc_application_arn : ::String, "Qev2IdcApplicationArn",
      xml_read: {name: "Qev2IdcApplicationArn", kind: :read_text}

    # The Amazon Resource Name (ARN) for the Amazon Redshift Query Editor
    # (QEV2) IAM Identity Center managed application.
    member idc_managed_application_arn : ::String, "IdcManagedApplicationArn",
      xml_read: {name: "IdcManagedApplicationArn", kind: :read_text}

    # The onboarding status for the Amazon Redshift Query Editor (QEV2) IAM
    # Identity Center application.
    member idc_onboard_status : ::String, "IdcOnboardStatus",
      xml_read: {name: "IdcOnboardStatus", kind: :read_text}

    # The display name for the Amazon Redshift Query Editor (QEV2) IAM
    # Identity Center application. It appears in the console.
    member idc_display_name : ::String, "IdcDisplayName",
      xml_read: {name: "IdcDisplayName", kind: :read_text}

    # A list of tags associated with the application. Tags are key-value
    # pairs that you can use to organize and identify your resources.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The Amazon Redshift Query Editor (QEV2) IAM Identity Center application
  # already exists. Use a different application name or describe existing
  # applications to find the ARN.
  class Qev2IdcApplicationAlreadyExistsFault < ServiceError
    query_error
  end

  # The specified Amazon Redshift Query Editor (QEV2) IAM Identity Center
  # application doesn't exist. Verify that the application ARN is correct
  # and that the application exists in this Region.
  class Qev2IdcApplicationNotExistsFault < ServiceError
    query_error
  end

  # The S3 Access Grants scope.
  class ReadWriteAccess
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Determines whether the read/write scope is enabled or disabled.
    member authorization : (AWS::Redshift::ServiceAuthorization | ::String), "Authorization", required: true,
      query: {key: "Authorization", kind: :scalar},
      xml_read: {name: "Authorization", kind: :enum}

    define_shape_methods
  end

  class RebootClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cluster identifier.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class RebootClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An Amazon Redshift Advisor recommended action on the Amazon Redshift
  # cluster.
  class Recommendation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique identifier of the Advisor recommendation.
    member id : ::String, "Id",
      xml_read: {name: "Id", kind: :read_text}

    # The unique identifier of the cluster for which the recommendation is
    # returned.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The Amazon Redshift cluster namespace ARN for which the
    # recommendations is returned.
    member namespace_arn : ::String, "NamespaceArn",
      xml_read: {name: "NamespaceArn", kind: :read_text}

    # The date and time (UTC) that the recommendation was created.
    member created_at : ::Time, "CreatedAt",
      xml_read: {name: "CreatedAt", kind: :read_time}

    # The type of Advisor recommendation.
    member recommendation_type : ::String, "RecommendationType",
      xml_read: {name: "RecommendationType", kind: :read_text}

    # The title of the recommendation.
    member title : ::String, "Title",
      xml_read: {name: "Title", kind: :read_text}

    # The description of the recommendation.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The description of what was observed about your cluster.
    member observation : ::String, "Observation",
      xml_read: {name: "Observation", kind: :read_text}

    # The scale of the impact that the Advisor recommendation has to the
    # performance and cost of the cluster.
    member impact_ranking : (AWS::Redshift::ImpactRankingType | ::String), "ImpactRanking",
      xml_read: {name: "ImpactRanking", kind: :enum}

    # The description of the recommendation.
    member recommendation_text : ::String, "RecommendationText",
      xml_read: {name: "RecommendationText", kind: :read_text}

    # List of Amazon Redshift recommended actions.
    member recommended_actions : ::Array(AWS::Redshift::RecommendedAction), "RecommendedActions",
      xml_read: {name: "RecommendedActions", kind: :list, elem: :struct}

    # List of helpful links for more information about the Advisor
    # recommendation.
    member reference_links : ::Array(AWS::Redshift::ReferenceLink), "ReferenceLinks",
      xml_read: {name: "ReferenceLinks", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The recommended action from the Amazon Redshift Advisor recommendation.
  class RecommendedAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The specific instruction about the command.
    member text : ::String, "Text",
      xml_read: {name: "Text", kind: :read_text}

    # The database name to perform the action on. Only applicable if the
    # type of command is SQL.
    member database : ::String, "Database",
      xml_read: {name: "Database", kind: :read_text}

    # The command to run.
    member command : ::String, "Command",
      xml_read: {name: "Command", kind: :read_text}

    # The type of command.
    member type_ : (AWS::Redshift::RecommendedActionType | ::String), "Type",
      xml_read: {name: "Type", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::RecommendedActionType, RecommendedActionType,
    {Sql, "SQL", ""},
    {Cli, "CLI", ""},
  )

  # Describes a recurring charge.
  class RecurringCharge
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The amount charged per the period of time specified by the recurring
    # charge frequency.
    member recurring_charge_amount : ::Float64, "RecurringChargeAmount",
      xml_read: {name: "RecurringChargeAmount", kind: :read_f64}

    # The frequency at which the recurring charge amount is applied.
    member recurring_charge_frequency : ::String, "RecurringChargeFrequency",
      xml_read: {name: "RecurringChargeFrequency", kind: :read_text}

    define_shape_methods
  end

  # Contains properties for the Redshift IDC application.
  class RedshiftIdcApplication
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ARN for the IAM Identity Center instance that Redshift integrates
    # with.
    member idc_instance_arn : ::String, "IdcInstanceArn",
      xml_read: {name: "IdcInstanceArn", kind: :read_text}

    # The name of the Redshift application in IAM Identity Center.
    member redshift_idc_application_name : ::String, "RedshiftIdcApplicationName",
      xml_read: {name: "RedshiftIdcApplicationName", kind: :read_text}

    # The ARN for the Redshift application that integrates with IAM Identity
    # Center.
    member redshift_idc_application_arn : ::String, "RedshiftIdcApplicationArn",
      xml_read: {name: "RedshiftIdcApplicationArn", kind: :read_text}

    # The identity namespace for the Amazon Redshift IAM Identity Center
    # application. It determines which managed application verifies the
    # connection token.
    member identity_namespace : ::String, "IdentityNamespace",
      xml_read: {name: "IdentityNamespace", kind: :read_text}

    # The display name for the Amazon Redshift IAM Identity Center
    # application. It appears on the console.
    member idc_display_name : ::String, "IdcDisplayName",
      xml_read: {name: "IdcDisplayName", kind: :read_text}

    # The ARN for the Amazon Redshift IAM Identity Center application. It
    # has the required permissions to be assumed and invoke the IDC Identity
    # Center API.
    member iam_role_arn : ::String, "IamRoleArn",
      xml_read: {name: "IamRoleArn", kind: :read_text}

    # The ARN for the Amazon Redshift IAM Identity Center application.
    member idc_managed_application_arn : ::String, "IdcManagedApplicationArn",
      xml_read: {name: "IdcManagedApplicationArn", kind: :read_text}

    # The onboarding status for the Amazon Redshift IAM Identity Center
    # application.
    member idc_onboard_status : ::String, "IdcOnboardStatus",
      xml_read: {name: "IdcOnboardStatus", kind: :read_text}

    # The authorized token issuer list for the Amazon Redshift IAM Identity
    # Center application.
    member authorized_token_issuer_list : ::Array(AWS::Redshift::AuthorizedTokenIssuer), "AuthorizedTokenIssuerList",
      xml_read: {name: "AuthorizedTokenIssuerList", kind: :list, elem: :struct}

    # A list of service integrations for the Redshift IAM Identity Center
    # application.
    member service_integrations : ::Array(AWS::Redshift::ServiceIntegrationsUnion::Type), "ServiceIntegrations",
      xml_read: {name: "ServiceIntegrations", kind: :expr, expr: (([] of ServiceIntegrationsUnion::Type).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << ServiceIntegrationsUnion.from_xml(reader) } })}

    # The type of application being created. Valid values are `None` or
    # `Lakehouse`. Use `Lakehouse` to enable Amazon Redshift federated
    # permissions on cluster.
    member application_type : (AWS::Redshift::ApplicationType | ::String), "ApplicationType",
      xml_read: {name: "ApplicationType", kind: :enum}

    # A list of tags.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A list of tags keys that Redshift Identity Center applications copy to
    # IAM Identity Center. For each input key, the tag corresponding to the
    # key-value pair is propagated.
    member sso_tag_keys : ::Array(::String), "SsoTagKeys",
      xml_read: {name: "SsoTagKeys", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The application you attempted to add already exists.
  class RedshiftIdcApplicationAlreadyExistsFault < ServiceError
    query_error
  end

  # The application you attempted to find doesn't exist.
  class RedshiftIdcApplicationNotExistsFault < ServiceError
    query_error
  end

  # The maximum number of Redshift IAM Identity Center applications was
  # exceeded.
  class RedshiftIdcApplicationQuotaExceededFault < ServiceError
    query_error
  end

  # The request contains one or more invalid parameters. This error occurs
  # when required parameters are missing, parameter values are outside
  # acceptable ranges, or parameter formats are incorrect.
  class RedshiftInvalidParameterFault < ServiceError
    query_error
  end

  # A union structure that defines the scope of Amazon Redshift service
  # integrations. Contains configuration for different integration types such
  # as Amazon Redshift.
  module RedshiftScopeUnion
    module Readers
      define_variant_readers(
        {as_connect, Variants::Connect, AWS::Redshift::Connect},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
      include ::AWS::Core::QueryEncodable

      def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The Amazon Redshift connect integration scope configuration. Defines
      # authorization settings for Amazon Redshift connect service
      # integration.
      class Connect
        include ::AWS::Core::QueryEncodable
        getter value : AWS::Redshift::Connect

        def initialize(@value : AWS::Redshift::Connect)
        end

        include Readers
        override_variant_reader(as_connect, AWS::Redshift::Connect)

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "Connect"])
        end
      end
    end

    alias Type = Variants::Connect | Unknown

    define_variant_factories(
      {connect, Connect, AWS::Redshift::Connect},
    )

    def self.from_xml(reader : ::XML::Reader) : Type
      value : Type? = nil
      AWS::Core::XML.each_child_element(reader) do |__name|
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RedshiftScopeUnion",
            "multiple member elements on the wire (second element: #{__name.inspect})",
          )
        end
        case __name
        when "Connect" then value = Variants::Connect.new(AWS::Redshift::Connect.from_xml(reader))
        else
          AWS::Core::XML.skip_element(reader)
          value = Unknown.new
        end
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RedshiftScopeUnion",
          "no member elements on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end
  end

  # A link to an Amazon Redshift Advisor reference for more information
  # about a recommendation.
  class ReferenceLink
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The hyperlink text that describes the link to more information.
    member text : ::String, "Text",
      xml_read: {name: "Text", kind: :read_text}

    # The URL address to find more information.
    member link : ::String, "Link",
      xml_read: {name: "Link", kind: :read_text}

    define_shape_methods
  end

  class RegisterNamespaceInputMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the cluster or serverless namespace that you
    # want to register.
    member namespace_identifier : AWS::Redshift::NamespaceIdentifierUnion::Type, "NamespaceIdentifier", required: true,
      query: {key: "NamespaceIdentifier", kind: :nested}

    # **Required.**
    # An array containing the ID of the consumer account that you want to
    # register the namespace to.
    member consumer_identifiers : ::Array(::String), "ConsumerIdentifiers", required: true,
      query: {key: "ConsumerIdentifiers", kind: :list}

    define_shape_methods
  end

  class RegisterNamespaceOutputMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The registration status of the cluster or serverless namespace.
    member status : (AWS::Redshift::NamespaceRegistrationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    define_shape_methods
  end

  class RejectDataShareMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the datashare to reject.
    member data_share_arn : ::String, "DataShareArn", required: true,
      query: {key: "DataShareArn", kind: :scalar}

    define_shape_methods
  end

  # Describes a reserved node. You can call the
  # DescribeReservedNodeOfferings API to obtain the available reserved node
  # offerings.
  class ReservedNode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier for the reservation.
    member reserved_node_id : ::String, "ReservedNodeId",
      xml_read: {name: "ReservedNodeId", kind: :read_text}

    # The identifier for the reserved node offering.
    member reserved_node_offering_id : ::String, "ReservedNodeOfferingId",
      xml_read: {name: "ReservedNodeOfferingId", kind: :read_text}

    # The node type of the reserved node.
    member node_type : ::String, "NodeType",
      xml_read: {name: "NodeType", kind: :read_text}

    # The time the reservation started. You purchase a reserved node
    # offering for a duration. This is the start time of that duration.
    member start_time : ::Time, "StartTime",
      xml_read: {name: "StartTime", kind: :read_time}

    # The duration of the node reservation in seconds.
    member duration : ::Int32, "Duration",
      xml_read: {name: "Duration", kind: :read_i32}

    # The fixed cost Amazon Redshift charges you for this reserved node.
    member fixed_price : ::Float64, "FixedPrice",
      xml_read: {name: "FixedPrice", kind: :read_f64}

    # The hourly rate Amazon Redshift charges you for this reserved node.
    member usage_price : ::Float64, "UsagePrice",
      xml_read: {name: "UsagePrice", kind: :read_f64}

    # The currency code for the reserved cluster.
    member currency_code : ::String, "CurrencyCode",
      xml_read: {name: "CurrencyCode", kind: :read_text}

    # The number of reserved compute nodes.
    member node_count : ::Int32, "NodeCount",
      xml_read: {name: "NodeCount", kind: :read_i32}

    # The state of the reserved compute node.
    #
    # Possible Values:
    #
    # - pending-payment-This reserved node has recently been purchased, and
    #   the sale has been approved, but payment has not yet been confirmed.
    # - active-This reserved node is owned by the caller and is available
    #   for use.
    # - payment-failed-Payment failed for the purchase attempt.
    # - retired-The reserved node is no longer available.
    # - exchanging-The owner is exchanging the reserved node for another
    #   reserved node.
    member state : ::String, "State",
      xml_read: {name: "State", kind: :read_text}

    # The anticipated utilization of the reserved node, as defined in the
    # reserved node offering.
    member offering_type : ::String, "OfferingType",
      xml_read: {name: "OfferingType", kind: :read_text}

    # The recurring charges for the reserved node.
    member recurring_charges : ::Array(AWS::Redshift::RecurringCharge), "RecurringCharges",
      xml_read: {name: "RecurringCharges", kind: :list, elem: :struct}

    member reserved_node_offering_type : (AWS::Redshift::ReservedNodeOfferingType | ::String), "ReservedNodeOfferingType",
      xml_read: {name: "ReservedNodeOfferingType", kind: :enum}

    define_shape_methods
  end

  # User already has a reservation with the given identifier.
  class ReservedNodeAlreadyExistsFault < ServiceError
    query_error
  end

  # Indicates that the reserved node has already been exchanged.
  class ReservedNodeAlreadyMigratedFault < ServiceError
    query_error
  end

  # Details for a reserved-node exchange. Examples include the node type for
  # a reserved node, the price for a node, the node's state, and other
  # details.
  class ReservedNodeConfigurationOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member source_reserved_node : AWS::Redshift::ReservedNode, "SourceReservedNode",
      xml_read: {name: "SourceReservedNode", kind: :struct}

    # The target reserved-node count.
    member target_reserved_node_count : ::Int32, "TargetReservedNodeCount",
      xml_read: {name: "TargetReservedNodeCount", kind: :read_i32}

    member target_reserved_node_offering : AWS::Redshift::ReservedNodeOffering, "TargetReservedNodeOffering",
      xml_read: {name: "TargetReservedNodeOffering", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ReservedNodeExchangeActionType, ReservedNodeExchangeActionType,
    {RestoreCluster, "restore-cluster", ""},
    {ResizeCluster, "resize-cluster", ""},
  )

  # The reserved-node exchange status wasn't found.
  class ReservedNodeExchangeNotFoundFault < ServiceError
    query_error
  end

  # Reserved-node status details, such as the source reserved-node
  # identifier, the target reserved-node identifier, the node type, the node
  # count, and other details.
  class ReservedNodeExchangeStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of the reserved-node exchange request.
    member reserved_node_exchange_request_id : ::String, "ReservedNodeExchangeRequestId",
      xml_read: {name: "ReservedNodeExchangeRequestId", kind: :read_text}

    # The status of the reserved-node exchange request. Statuses include
    # in-progress and requested.
    member status : (AWS::Redshift::ReservedNodeExchangeStatusType | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # A date and time that indicate when the reserved-node exchange was
    # requested.
    member request_time : ::Time, "RequestTime",
      xml_read: {name: "RequestTime", kind: :read_time}

    # The identifier of the source reserved node.
    member source_reserved_node_id : ::String, "SourceReservedNodeId",
      xml_read: {name: "SourceReservedNodeId", kind: :read_text}

    # The source reserved-node type, for example ra3.4xlarge.
    member source_reserved_node_type : ::String, "SourceReservedNodeType",
      xml_read: {name: "SourceReservedNodeType", kind: :read_text}

    # The source reserved-node count in the cluster.
    member source_reserved_node_count : ::Int32, "SourceReservedNodeCount",
      xml_read: {name: "SourceReservedNodeCount", kind: :read_i32}

    # The identifier of the target reserved node offering.
    member target_reserved_node_offering_id : ::String, "TargetReservedNodeOfferingId",
      xml_read: {name: "TargetReservedNodeOfferingId", kind: :read_text}

    # The node type of the target reserved node, for example ra3.4xlarge.
    member target_reserved_node_type : ::String, "TargetReservedNodeType",
      xml_read: {name: "TargetReservedNodeType", kind: :read_text}

    # The count of target reserved nodes in the cluster.
    member target_reserved_node_count : ::Int32, "TargetReservedNodeCount",
      xml_read: {name: "TargetReservedNodeCount", kind: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ReservedNodeExchangeStatusType, ReservedNodeExchangeStatusType,
    {Requested, "REQUESTED", ""},
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Retrying, "RETRYING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # The specified reserved compute node not found.
  class ReservedNodeNotFoundFault < ServiceError
    query_error
  end

  # Describes a reserved node offering.
  class ReservedNodeOffering
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The offering identifier.
    member reserved_node_offering_id : ::String, "ReservedNodeOfferingId",
      xml_read: {name: "ReservedNodeOfferingId", kind: :read_text}

    # The node type offered by the reserved node offering.
    member node_type : ::String, "NodeType",
      xml_read: {name: "NodeType", kind: :read_text}

    # The duration, in seconds, for which the offering will reserve the
    # node.
    member duration : ::Int32, "Duration",
      xml_read: {name: "Duration", kind: :read_i32}

    # The upfront fixed charge you will pay to purchase the specific
    # reserved node offering.
    member fixed_price : ::Float64, "FixedPrice",
      xml_read: {name: "FixedPrice", kind: :read_f64}

    # The rate you are charged for each hour the cluster that is using the
    # offering is running.
    member usage_price : ::Float64, "UsagePrice",
      xml_read: {name: "UsagePrice", kind: :read_f64}

    # The currency code for the compute nodes offering.
    member currency_code : ::String, "CurrencyCode",
      xml_read: {name: "CurrencyCode", kind: :read_text}

    # The anticipated utilization of the reserved node, as defined in the
    # reserved node offering.
    member offering_type : ::String, "OfferingType",
      xml_read: {name: "OfferingType", kind: :read_text}

    # The charge to your account regardless of whether you are creating any
    # clusters using the node offering. Recurring charges are only in effect
    # for heavy-utilization reserved nodes.
    member recurring_charges : ::Array(AWS::Redshift::RecurringCharge), "RecurringCharges",
      xml_read: {name: "RecurringCharges", kind: :list, elem: :struct}

    member reserved_node_offering_type : (AWS::Redshift::ReservedNodeOfferingType | ::String), "ReservedNodeOfferingType",
      xml_read: {name: "ReservedNodeOfferingType", kind: :enum}

    define_shape_methods
  end

  # Specified offering does not exist.
  class ReservedNodeOfferingNotFoundFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ReservedNodeOfferingType, ReservedNodeOfferingType,
    {Regular, "Regular", ""},
    {Upgradable, "Upgradable", ""},
  )

  class ReservedNodeOfferingsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of `ReservedNodeOffering` objects.
    member reserved_node_offerings : ::Array(AWS::Redshift::ReservedNodeOffering), "ReservedNodeOfferings",
      xml_read: {name: "ReservedNodeOfferings", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Request would exceed the user's compute node quota. For information
  # about increasing your quota, go to [Limits in Amazon
  # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
  # in the *Amazon Redshift Cluster Management Guide*.
  class ReservedNodeQuotaExceededFault < ServiceError
    query_error
  end

  class ReservedNodesMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # The list of `ReservedNode` objects.
    member reserved_nodes : ::Array(AWS::Redshift::ReservedNode), "ReservedNodes",
      xml_read: {name: "ReservedNodes", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ResetClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cluster parameter group to be reset.
    member parameter_group_name : ::String, "ParameterGroupName", required: true,
      query: {key: "ParameterGroupName", kind: :scalar}

    # If `true`, all parameters in the specified parameter group will be
    # reset to their default values.
    #
    # Default: `true`
    member reset_all_parameters : ::Bool, "ResetAllParameters",
      query: {key: "ResetAllParameters", kind: :scalar}

    # An array of names of parameters to be reset. If *ResetAllParameters*
    # option is not used, then at least one parameter name must be supplied.
    #
    # Constraints: A maximum of 20 parameters can be reset in a single
    # request.
    member parameters : ::Array(AWS::Redshift::Parameter), "Parameters",
      query: {key: "Parameters", kind: :list, member_name: "Parameter"}

    define_shape_methods
  end

  # Describes a resize cluster operation. For example, a scheduled action to
  # run the `ResizeCluster` API operation.
  class ResizeClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The unique identifier for the cluster to resize.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar},
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The new cluster type for the specified cluster.
    member cluster_type : ::String, "ClusterType",
      query: {key: "ClusterType", kind: :scalar},
      xml_read: {name: "ClusterType", kind: :read_text}

    # The new node type for the nodes you are adding. If not specified, the
    # cluster's current node type is used.
    member node_type : ::String, "NodeType",
      query: {key: "NodeType", kind: :scalar},
      xml_read: {name: "NodeType", kind: :read_text}

    # The new number of nodes for the cluster. If not specified, the
    # cluster's current number of nodes is used.
    member number_of_nodes : ::Int32, "NumberOfNodes",
      query: {key: "NumberOfNodes", kind: :scalar},
      xml_read: {name: "NumberOfNodes", kind: :read_i32}

    # A boolean value indicating whether the resize operation is using the
    # classic resize process. If you don't provide this parameter or set the
    # value to `false`, the resize type is elastic.
    member classic : ::Bool, "Classic",
      query: {key: "Classic", kind: :scalar},
      xml_read: {name: "Classic", kind: :read_bool}

    # The identifier of the reserved node.
    member reserved_node_id : ::String, "ReservedNodeId",
      query: {key: "ReservedNodeId", kind: :scalar},
      xml_read: {name: "ReservedNodeId", kind: :read_text}

    # The identifier of the target reserved node offering.
    member target_reserved_node_offering_id : ::String, "TargetReservedNodeOfferingId",
      query: {key: "TargetReservedNodeOfferingId", kind: :scalar},
      xml_read: {name: "TargetReservedNodeOfferingId", kind: :read_text}

    define_shape_methods
  end

  class ResizeClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes a resize operation.
  class ResizeInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Returns the value `ClassicResize`.
    member resize_type : ::String, "ResizeType",
      xml_read: {name: "ResizeType", kind: :read_text}

    # A boolean value indicating if the resize operation can be cancelled.
    member allow_cancel_resize : ::Bool, "AllowCancelResize",
      xml_read: {name: "AllowCancelResize", kind: :read_bool}

    define_shape_methods
  end

  # A resize operation for the specified cluster is not found.
  class ResizeNotFoundFault < ServiceError
    query_error
  end

  # Describes the result of a cluster resize operation.
  class ResizeProgressMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The node type that the cluster will have after the resize operation is
    # complete.
    member target_node_type : ::String, "TargetNodeType",
      xml_read: {name: "TargetNodeType", kind: :read_text}

    # The number of nodes that the cluster will have after the resize
    # operation is complete.
    member target_number_of_nodes : ::Int32, "TargetNumberOfNodes",
      xml_read: {name: "TargetNumberOfNodes", kind: :read_i32}

    # The cluster type after the resize operation is complete.
    #
    # Valid Values: `multi-node` | `single-node`
    member target_cluster_type : ::String, "TargetClusterType",
      xml_read: {name: "TargetClusterType", kind: :read_text}

    # The status of the resize operation.
    #
    # Valid Values: `NONE` | `IN_PROGRESS` | `FAILED` | `SUCCEEDED` |
    # `CANCELLING`
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The names of tables that have been completely imported .
    #
    # Valid Values: List of table names.
    member import_tables_completed : ::Array(::String), "ImportTablesCompleted",
      xml_read: {name: "ImportTablesCompleted", kind: :list, elem: :read_text}

    # The names of tables that are being currently imported.
    #
    # Valid Values: List of table names.
    member import_tables_in_progress : ::Array(::String), "ImportTablesInProgress",
      xml_read: {name: "ImportTablesInProgress", kind: :list, elem: :read_text}

    # The names of tables that have not been yet imported.
    #
    # Valid Values: List of table names
    member import_tables_not_started : ::Array(::String), "ImportTablesNotStarted",
      xml_read: {name: "ImportTablesNotStarted", kind: :list, elem: :read_text}

    # The average rate of the resize operation over the last few minutes,
    # measured in megabytes per second. After the resize operation
    # completes, this value shows the average rate of the entire resize
    # operation.
    member avg_resize_rate_in_mega_bytes_per_second : ::Float64, "AvgResizeRateInMegaBytesPerSecond",
      xml_read: {name: "AvgResizeRateInMegaBytesPerSecond", kind: :read_f64}

    # The estimated total amount of data, in megabytes, on the cluster
    # before the resize operation began.
    member total_resize_data_in_mega_bytes : ::Int64, "TotalResizeDataInMegaBytes",
      xml_read: {name: "TotalResizeDataInMegaBytes", kind: :read_i64}

    # While the resize operation is in progress, this value shows the
    # current amount of data, in megabytes, that has been processed so far.
    # When the resize operation is complete, this value shows the total
    # amount of data, in megabytes, on the cluster, which may be more or
    # less than TotalResizeDataInMegaBytes (the estimated total amount of
    # data before resize).
    member progress_in_mega_bytes : ::Int64, "ProgressInMegaBytes",
      xml_read: {name: "ProgressInMegaBytes", kind: :read_i64}

    # The amount of seconds that have elapsed since the resize operation
    # began. After the resize operation completes, this value shows the
    # total actual time, in seconds, for the resize operation.
    member elapsed_time_in_seconds : ::Int64, "ElapsedTimeInSeconds",
      xml_read: {name: "ElapsedTimeInSeconds", kind: :read_i64}

    # The estimated time remaining, in seconds, until the resize operation
    # is complete. This value is calculated based on the average resize rate
    # and the estimated amount of data remaining to be processed. Once the
    # resize operation is complete, this value will be 0.
    member estimated_time_to_completion_in_seconds : ::Int64, "EstimatedTimeToCompletionInSeconds",
      xml_read: {name: "EstimatedTimeToCompletionInSeconds", kind: :read_i64}

    # An enum with possible values of `ClassicResize` and `ElasticResize`.
    # These values describe the type of resize operation being performed.
    member resize_type : ::String, "ResizeType",
      xml_read: {name: "ResizeType", kind: :read_text}

    # An optional string to provide additional details about the resize
    # action.
    member message : ::String, "Message",
      xml_read: {name: "Message", kind: :read_text}

    # The type of encryption for the cluster after the resize is complete.
    #
    # Possible values are `KMS` and `None`.
    member target_encryption_type : ::String, "TargetEncryptionType",
      xml_read: {name: "TargetEncryptionType", kind: :read_text}

    # The percent of data transferred from source cluster to target cluster.
    member data_transfer_progress_percent : ::Float64, "DataTransferProgressPercent",
      xml_read: {name: "DataTransferProgressPercent", kind: :read_f64}

    define_shape_methods
  end

  # The resource could not be found.
  class ResourceNotFoundFault < ServiceError
    query_error
  end

  # The policy that is attached to a resource.
  class ResourcePolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The resources that a policy is attached to.
    member resource_arn : ::String, "ResourceArn",
      xml_read: {name: "ResourceArn", kind: :read_text}

    # The content of a resource policy.
    member policy : ::String, "Policy",
      xml_read: {name: "Policy", kind: :read_text}

    define_shape_methods
  end

  class RestoreFromClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster that will be created from restoring the
    # snapshot.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 alphanumeric characters or hyphens.
    # - Alphabetic characters must be lowercase.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    # - Must be unique for all clusters within an Amazon Web Services
    #   account.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The name of the snapshot from which to create the new cluster. This
    # parameter isn't case sensitive. You must specify this parameter or
    # `snapshotArn`, but not both.
    #
    # Example: `my-snapshot-id`
    member snapshot_identifier : ::String, "SnapshotIdentifier",
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # The Amazon Resource Name (ARN) of the snapshot associated with the
    # message to restore from a cluster. You must specify this parameter or
    # `snapshotIdentifier`, but not both.
    member snapshot_arn : ::String, "SnapshotArn",
      query: {key: "SnapshotArn", kind: :scalar}

    # The name of the cluster the source snapshot was created from. This
    # parameter is required if your IAM user has a policy containing a
    # snapshot resource element that specifies anything other than * for the
    # cluster name.
    member snapshot_cluster_identifier : ::String, "SnapshotClusterIdentifier",
      query: {key: "SnapshotClusterIdentifier", kind: :scalar}

    # The port number on which the cluster accepts connections.
    #
    # Default: The same port as the original cluster.
    #
    # Valid values: For clusters with DC2 nodes, must be within the range
    # `1150`-`65535`. For clusters with RG or RA3 nodes, must be within the
    # ranges `5431`-`5455` or `8191`-`8215`.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The Amazon EC2 Availability Zone in which to restore the cluster.
    #
    # Default: A random, system-chosen Availability Zone.
    #
    # Example: `us-east-2a`
    member availability_zone : ::String, "AvailabilityZone",
      query: {key: "AvailabilityZone", kind: :scalar}

    # If `true`, major version upgrades can be applied during the
    # maintenance window to the Amazon Redshift engine that is running on
    # the cluster.
    #
    # Default: `true`
    member allow_version_upgrade : ::Bool, "AllowVersionUpgrade",
      query: {key: "AllowVersionUpgrade", kind: :scalar}

    # The name of the subnet group where you want to cluster restored.
    #
    # A snapshot of cluster in VPC can be restored only in VPC. Therefore,
    # you must provide subnet group name where you want the cluster
    # restored.
    member cluster_subnet_group_name : ::String, "ClusterSubnetGroupName",
      query: {key: "ClusterSubnetGroupName", kind: :scalar}

    # If `true`, the cluster can be accessed from a public network.
    #
    # Default: false
    member publicly_accessible : ::Bool, "PubliclyAccessible",
      query: {key: "PubliclyAccessible", kind: :scalar}

    # The Amazon Web Services account used to create or copy the snapshot.
    # Required if you are restoring a snapshot you do not own, optional if
    # you own the snapshot.
    member owner_account : ::String, "OwnerAccount",
      query: {key: "OwnerAccount", kind: :scalar}

    # Specifies the name of the HSM client certificate the Amazon Redshift
    # cluster uses to retrieve the data encryption keys stored in an HSM.
    member hsm_client_certificate_identifier : ::String, "HsmClientCertificateIdentifier",
      query: {key: "HsmClientCertificateIdentifier", kind: :scalar}

    # Specifies the name of the HSM configuration that contains the
    # information the Amazon Redshift cluster can use to retrieve and store
    # keys in an HSM.
    member hsm_configuration_identifier : ::String, "HsmConfigurationIdentifier",
      query: {key: "HsmConfigurationIdentifier", kind: :scalar}

    # The Elastic IP (EIP) address for the cluster. Don't specify the
    # Elastic IP address for a publicly accessible cluster with availability
    # zone relocation turned on.
    member elastic_ip : ::String, "ElasticIp",
      query: {key: "ElasticIp", kind: :scalar}

    # The name of the parameter group to be associated with this cluster.
    #
    # Default: The default Amazon Redshift cluster parameter group. For
    # information about the default parameter group, go to [Working with
    # Amazon Redshift Parameter
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-parameter-groups.html).
    #
    # Constraints:
    #
    # - Must be 1 to 255 alphanumeric characters or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    member cluster_parameter_group_name : ::String, "ClusterParameterGroupName",
      query: {key: "ClusterParameterGroupName", kind: :scalar}

    # A list of security groups to be associated with this cluster.
    #
    # Default: The default cluster security group for Amazon Redshift.
    #
    # Cluster security groups only apply to clusters outside of VPCs.
    member cluster_security_groups : ::Array(::String), "ClusterSecurityGroups",
      query: {key: "ClusterSecurityGroups", kind: :list, member_name: "ClusterSecurityGroupName"}

    # A list of Virtual Private Cloud (VPC) security groups to be associated
    # with the cluster.
    #
    # Default: The default VPC security group is associated with the
    # cluster.
    #
    # VPC security groups only apply to clusters in VPCs.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # The weekly time range (in UTC) during which automated cluster
    # maintenance can occur.
    #
    # Format: `ddd:hh24:mi-ddd:hh24:mi`
    #
    # Default: The value selected for the cluster from which the snapshot
    # was taken. For more information about the time blocks for each region,
    # see [Maintenance
    # Windows](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html#rs-maintenance-windows)
    # in Amazon Redshift Cluster Management Guide.
    #
    # Valid Days: Mon | Tue | Wed | Thu | Fri | Sat | Sun
    #
    # Constraints: Minimum 30-minute window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # The number of days that automated snapshots are retained. If the value
    # is 0, automated snapshots are disabled. Even if automated snapshots
    # are disabled, you can still create manual snapshots when you want with
    # CreateClusterSnapshot.
    #
    # You can't disable automated snapshots for RG or RA3 node types. Set
    # the automated retention period from 1-35 days.
    #
    # Default: The value selected for the cluster from which the snapshot
    # was taken.
    #
    # Constraints: Must be a value from 0 to 35.
    member automated_snapshot_retention_period : ::Int32, "AutomatedSnapshotRetentionPeriod",
      query: {key: "AutomatedSnapshotRetentionPeriod", kind: :scalar}

    # The default number of days to retain a manual snapshot. If the value
    # is -1, the snapshot is retained indefinitely. This setting doesn't
    # change the retention period of existing snapshots.
    #
    # The value must be either -1 or an integer between 1 and 3,653.
    member manual_snapshot_retention_period : ::Int32, "ManualSnapshotRetentionPeriod",
      query: {key: "ManualSnapshotRetentionPeriod", kind: :scalar}

    # The Key Management Service (KMS) key ID of the encryption key that
    # encrypts data in the cluster restored from a shared snapshot. You can
    # also provide the key ID when you restore from an unencrypted snapshot
    # to an encrypted cluster in the same account. Additionally, you can
    # specify a new KMS key ID when you restore from an encrypted snapshot
    # in the same account in order to change it. In that case, the restored
    # cluster is encrypted with the new KMS key ID.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # The node type that the restored cluster will be provisioned with.
    #
    # If you have a DC instance type, you must restore into that same
    # instance type and size. In other words, you can only restore a
    # dc2.large node type into another dc2 type. For more information about
    # node types, see [About Clusters and
    # Nodes](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html#rs-about-clusters-and-nodes)
    # in the *Amazon Redshift Cluster Management Guide*.
    member node_type : ::String, "NodeType",
      query: {key: "NodeType", kind: :scalar}

    # An option that specifies whether to create the cluster with enhanced
    # VPC routing enabled. To create a cluster that uses enhanced VPC
    # routing, the cluster must be in a VPC. For more information, see
    # [Enhanced VPC
    # Routing](https://docs.aws.amazon.com/redshift/latest/mgmt/enhanced-vpc-routing.html)
    # in the Amazon Redshift Cluster Management Guide.
    #
    # If this option is `true`, enhanced VPC routing is enabled.
    #
    # Default: false
    member enhanced_vpc_routing : ::Bool, "EnhancedVpcRouting",
      query: {key: "EnhancedVpcRouting", kind: :scalar}

    # Reserved.
    member additional_info : ::String, "AdditionalInfo",
      query: {key: "AdditionalInfo", kind: :scalar}

    # A list of Identity and Access Management (IAM) roles that can be used
    # by the cluster to access other Amazon Web Services services. You must
    # supply the IAM roles in their Amazon Resource Name (ARN) format.
    #
    # The maximum number of IAM roles that you can associate is subject to a
    # quota. For more information, go to [Quotas and
    # limits](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    member iam_roles : ::Array(::String), "IamRoles",
      query: {key: "IamRoles", kind: :list, member_name: "IamRoleArn"}

    # The name of the maintenance track for the restored cluster. When you
    # take a snapshot, the snapshot inherits the `MaintenanceTrack` value
    # from the cluster. The snapshot might be on a different track than the
    # cluster that was the source for the snapshot. For example, suppose
    # that you take a snapshot of a cluster that is on the current track and
    # then change the cluster to be on the trailing track. In this case, the
    # snapshot and the source cluster are on different tracks.
    member maintenance_track_name : ::String, "MaintenanceTrackName",
      query: {key: "MaintenanceTrackName", kind: :scalar}

    # A unique identifier for the snapshot schedule.
    member snapshot_schedule_identifier : ::String, "SnapshotScheduleIdentifier",
      query: {key: "SnapshotScheduleIdentifier", kind: :scalar}

    # The number of nodes specified when provisioning the restored cluster.
    member number_of_nodes : ::Int32, "NumberOfNodes",
      query: {key: "NumberOfNodes", kind: :scalar}

    # The option to enable relocation for an Amazon Redshift cluster between
    # Availability Zones after the cluster is restored.
    member availability_zone_relocation : ::Bool, "AvailabilityZoneRelocation",
      query: {key: "AvailabilityZoneRelocation", kind: :scalar}

    # This parameter is retired. It does not set the AQUA configuration
    # status. Amazon Redshift automatically determines whether to use AQUA
    # (Advanced Query Accelerator).
    member aqua_configuration_status : (AWS::Redshift::AquaConfigurationStatus | ::String), "AquaConfigurationStatus",
      query: {key: "AquaConfigurationStatus", kind: :scalar}

    # The Amazon Resource Name (ARN) for the IAM role that was set as
    # default for the cluster when the cluster was last modified while it
    # was restored from a snapshot.
    member default_iam_role_arn : ::String, "DefaultIamRoleArn",
      query: {key: "DefaultIamRoleArn", kind: :scalar}

    # The identifier of the target reserved node offering.
    member reserved_node_id : ::String, "ReservedNodeId",
      query: {key: "ReservedNodeId", kind: :scalar}

    # The identifier of the target reserved node offering.
    member target_reserved_node_offering_id : ::String, "TargetReservedNodeOfferingId",
      query: {key: "TargetReservedNodeOfferingId", kind: :scalar}

    # Enables support for restoring an unencrypted snapshot to a cluster
    # encrypted with Key Management Service (KMS) and a customer managed
    # key.
    member encrypted : ::Bool, "Encrypted",
      query: {key: "Encrypted", kind: :scalar}

    # If `true`, Amazon Redshift uses Secrets Manager to manage the restored
    # cluster's admin credentials. If `ManageMasterPassword` is false or not
    # set, Amazon Redshift uses the admin credentials the cluster had at the
    # time the snapshot was taken.
    member manage_master_password : ::Bool, "ManageMasterPassword",
      query: {key: "ManageMasterPassword", kind: :scalar}

    # The ID of the Key Management Service (KMS) key used to encrypt and
    # store the cluster's admin credentials secret. You can only use this
    # parameter if `ManageMasterPassword` is true.
    member master_password_secret_kms_key_id : ::String, "MasterPasswordSecretKmsKeyId",
      query: {key: "MasterPasswordSecretKmsKeyId", kind: :scalar}

    # The IP address type for the cluster. Possible values are `ipv4` and
    # `dualstack`.
    member ip_address_type : ::String, "IpAddressType",
      query: {key: "IpAddressType", kind: :scalar}

    # If true, the snapshot will be restored to a cluster deployed in two
    # Availability Zones.
    member multi_az : ::Bool, "MultiAZ",
      query: {key: "MultiAZ", kind: :scalar}

    # The name of the Glue Data Catalog that will be associated with the
    # cluster enabled with Amazon Redshift federated permissions.
    #
    # Constraints:
    #
    # - Must contain at least one lowercase letter.
    # - Can only contain lowercase letters (a-z), numbers (0-9), underscores
    #   (_), and hyphens (-).
    #
    # Pattern: `^[a-z0-9_-]*[a-z]+[a-z0-9_-]*$`
    #
    # Example: `my-catalog_01`
    member catalog_name : ::String, "CatalogName",
      query: {key: "CatalogName", kind: :scalar}

    # The Amazon Resource Name (ARN) of the IAM Identity Center application
    # used for enabling Amazon Web Services IAM Identity Center trusted
    # identity propagation on a cluster enabled with Amazon Redshift
    # federated permissions.
    member redshift_idc_application_arn : ::String, "RedshiftIdcApplicationArn",
      query: {key: "RedshiftIdcApplicationArn", kind: :scalar}

    # The identity configuration for the restored cluster.
    member identity_configuration : AWS::Redshift::IdentityConfiguration, "IdentityConfiguration",
      query: {key: "IdentityConfiguration", kind: :nested}

    define_shape_methods
  end

  class RestoreFromClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the status of a cluster restore action. Returns null if the
  # cluster was not created by restoring a snapshot.
  class RestoreStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status of the restore action. Returns starting, restoring,
    # completed, or failed.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The number of megabytes per second being transferred from the backup
    # storage. Returns the average rate for a completed backup. This field
    # is only updated when you restore to DC2 node types.
    member current_restore_rate_in_mega_bytes_per_second : ::Float64, "CurrentRestoreRateInMegaBytesPerSecond",
      xml_read: {name: "CurrentRestoreRateInMegaBytesPerSecond", kind: :read_f64}

    # The size of the set of snapshot data used to restore the cluster. This
    # field is only updated when you restore to DC2 node types.
    member snapshot_size_in_mega_bytes : ::Int64, "SnapshotSizeInMegaBytes",
      xml_read: {name: "SnapshotSizeInMegaBytes", kind: :read_i64}

    # The number of megabytes that have been transferred from snapshot
    # storage. This field is only updated when you restore to DC2 node
    # types.
    member progress_in_mega_bytes : ::Int64, "ProgressInMegaBytes",
      xml_read: {name: "ProgressInMegaBytes", kind: :read_i64}

    # The amount of time an in-progress restore has been running, or the
    # amount of time it took a completed restore to finish. This field is
    # only updated when you restore to DC2 node types.
    member elapsed_time_in_seconds : ::Int64, "ElapsedTimeInSeconds",
      xml_read: {name: "ElapsedTimeInSeconds", kind: :read_i64}

    # The estimate of the time remaining before the restore will complete.
    # Returns 0 for a completed restore. This field is only updated when you
    # restore to DC2 node types.
    member estimated_time_to_completion_in_seconds : ::Int64, "EstimatedTimeToCompletionInSeconds",
      xml_read: {name: "EstimatedTimeToCompletionInSeconds", kind: :read_i64}

    define_shape_methods
  end

  class RestoreTableFromClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the Amazon Redshift cluster to restore the table to.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # **Required.**
    # The identifier of the snapshot to restore the table from. This
    # snapshot must have been created from the Amazon Redshift cluster
    # specified by the `ClusterIdentifier` parameter.
    member snapshot_identifier : ::String, "SnapshotIdentifier", required: true,
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # **Required.**
    # The name of the source database that contains the table to restore
    # from.
    member source_database_name : ::String, "SourceDatabaseName", required: true,
      query: {key: "SourceDatabaseName", kind: :scalar}

    # The name of the source schema that contains the table to restore from.
    # If you do not specify a `SourceSchemaName` value, the default is
    # `public`.
    member source_schema_name : ::String, "SourceSchemaName",
      query: {key: "SourceSchemaName", kind: :scalar}

    # **Required.**
    # The name of the source table to restore from.
    member source_table_name : ::String, "SourceTableName", required: true,
      query: {key: "SourceTableName", kind: :scalar}

    # The name of the database to restore the table to.
    member target_database_name : ::String, "TargetDatabaseName",
      query: {key: "TargetDatabaseName", kind: :scalar}

    # The name of the schema to restore the table to.
    member target_schema_name : ::String, "TargetSchemaName",
      query: {key: "TargetSchemaName", kind: :scalar}

    # **Required.**
    # The name of the table to create as a result of the current request.
    member new_table_name : ::String, "NewTableName", required: true,
      query: {key: "NewTableName", kind: :scalar}

    # Indicates whether name identifiers for database, schema, and table are
    # case sensitive. If `true`, the names are case sensitive. If `false`
    # (default), the names are not case sensitive.
    member enable_case_sensitive_identifier : ::Bool, "EnableCaseSensitiveIdentifier",
      query: {key: "EnableCaseSensitiveIdentifier", kind: :scalar}

    define_shape_methods
  end

  class RestoreTableFromClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member table_restore_status : AWS::Redshift::TableRestoreStatus, "TableRestoreStatus",
      xml_read: {name: "TableRestoreStatus", kind: :struct}

    define_shape_methods
  end

  # Describes a resume cluster operation. For example, a scheduled action to
  # run the `ResumeCluster` API operation.
  class ResumeClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The identifier of the cluster to be resumed.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar},
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    define_shape_methods
  end

  class ResumeClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes a `RevisionTarget`.
  class RevisionTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique string that identifies the version to update the cluster to.
    # You can use this value in ModifyClusterDbRevision.
    member database_revision : ::String, "DatabaseRevision",
      xml_read: {name: "DatabaseRevision", kind: :read_text}

    # A string that describes the changes and features that will be applied
    # to the cluster when it is updated to the corresponding
    # ClusterDbRevision.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The date on which the database revision was released.
    member database_revision_release_date : ::Time, "DatabaseRevisionReleaseDate",
      xml_read: {name: "DatabaseRevisionReleaseDate", kind: :read_time}

    define_shape_methods
  end

  class RevokeClusterSecurityGroupIngressMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the security Group from which to revoke the ingress rule.
    member cluster_security_group_name : ::String, "ClusterSecurityGroupName", required: true,
      query: {key: "ClusterSecurityGroupName", kind: :scalar}

    # The IP range for which to revoke access. This range must be a valid
    # Classless Inter-Domain Routing (CIDR) block of IP addresses. If
    # `CIDRIP` is specified, `EC2SecurityGroupName` and
    # `EC2SecurityGroupOwnerId` cannot be provided.
    member cidrip : ::String, "CIDRIP",
      query: {key: "CIDRIP", kind: :scalar}

    # The name of the EC2 Security Group whose access is to be revoked. If
    # `EC2SecurityGroupName` is specified, `EC2SecurityGroupOwnerId` must
    # also be provided and `CIDRIP` cannot be provided.
    member ec2_security_group_name : ::String, "EC2SecurityGroupName",
      query: {key: "EC2SecurityGroupName", kind: :scalar}

    # The Amazon Web Services account number of the owner of the security
    # group specified in the `EC2SecurityGroupName` parameter. The Amazon
    # Web Services access key ID is not an acceptable value. If
    # `EC2SecurityGroupOwnerId` is specified, `EC2SecurityGroupName` must
    # also be provided. and `CIDRIP` cannot be provided.
    #
    # Example: `111122223333`
    member ec2_security_group_owner_id : ::String, "EC2SecurityGroupOwnerId",
      query: {key: "EC2SecurityGroupOwnerId", kind: :scalar}

    define_shape_methods
  end

  class RevokeClusterSecurityGroupIngressResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster_security_group : AWS::Redshift::ClusterSecurityGroup, "ClusterSecurityGroup",
      xml_read: {name: "ClusterSecurityGroup", kind: :struct}

    define_shape_methods
  end

  class RevokeEndpointAccessMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The cluster to revoke access from.
    member cluster_identifier : ::String, "ClusterIdentifier",
      query: {key: "ClusterIdentifier", kind: :scalar}

    # The Amazon Web Services account ID whose access is to be revoked.
    member account : ::String, "Account",
      query: {key: "Account", kind: :scalar}

    # The virtual private cloud (VPC) identifiers for which access is to be
    # revoked.
    member vpc_ids : ::Array(::String), "VpcIds",
      query: {key: "VpcIds", kind: :list, member_name: "VpcIdentifier"}

    # Indicates whether to force the revoke action. If true, the
    # Redshift-managed VPC endpoints associated with the endpoint
    # authorization are also deleted.
    member force : ::Bool, "Force",
      query: {key: "Force", kind: :scalar}

    define_shape_methods
  end

  class RevokeSnapshotAccessMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of the snapshot that the account can no longer access.
    member snapshot_identifier : ::String, "SnapshotIdentifier",
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # The Amazon Resource Name (ARN) of the snapshot associated with the
    # message to revoke access.
    member snapshot_arn : ::String, "SnapshotArn",
      query: {key: "SnapshotArn", kind: :scalar}

    # The identifier of the cluster the snapshot was created from. This
    # parameter is required if your IAM user has a policy containing a
    # snapshot resource element that specifies anything other than * for the
    # cluster name.
    member snapshot_cluster_identifier : ::String, "SnapshotClusterIdentifier",
      query: {key: "SnapshotClusterIdentifier", kind: :scalar}

    # **Required.**
    # The identifier of the Amazon Web Services account that can no longer
    # restore the specified snapshot.
    member account_with_restore_access : ::String, "AccountWithRestoreAccess", required: true,
      query: {key: "AccountWithRestoreAccess", kind: :scalar}

    define_shape_methods
  end

  class RevokeSnapshotAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member snapshot : AWS::Redshift::Snapshot, "Snapshot",
      xml_read: {name: "Snapshot", kind: :struct}

    define_shape_methods
  end

  class RotateEncryptionKeyMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the cluster that you want to rotate the
    # encryption keys for.
    #
    # Constraints: Must be the name of valid cluster that has encryption
    # enabled.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class RotateEncryptionKeyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cluster : AWS::Redshift::Cluster, "Cluster",
      xml_read: {name: "Cluster", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A list of scopes set up for S3 Access Grants integration.
  module S3AccessGrantsScopeUnion
    module Readers
      define_variant_readers(
        {as_read_write_access, Variants::ReadWriteAccess, AWS::Redshift::ReadWriteAccess},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
      include ::AWS::Core::QueryEncodable

      def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The S3 Access Grants scope.
      class ReadWriteAccess
        include ::AWS::Core::QueryEncodable
        getter value : AWS::Redshift::ReadWriteAccess

        def initialize(@value : AWS::Redshift::ReadWriteAccess)
        end

        include Readers
        override_variant_reader(as_read_write_access, AWS::Redshift::ReadWriteAccess)

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "ReadWriteAccess"])
        end
      end
    end

    alias Type = Variants::ReadWriteAccess | Unknown

    define_variant_factories(
      {read_write_access, ReadWriteAccess, AWS::Redshift::ReadWriteAccess},
    )

    def self.from_xml(reader : ::XML::Reader) : Type
      value : Type? = nil
      AWS::Core::XML.each_child_element(reader) do |__name|
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "S3AccessGrantsScopeUnion",
            "multiple member elements on the wire (second element: #{__name.inspect})",
          )
        end
        case __name
        when "ReadWriteAccess" then value = Variants::ReadWriteAccess.new(AWS::Redshift::ReadWriteAccess.from_xml(reader))
        else
          AWS::Core::XML.skip_element(reader)
          value = Unknown.new
        end
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "S3AccessGrantsScopeUnion",
          "no member elements on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end
  end

  # Describes the status of system table publishing to S3 Tables for a
  # cluster.
  class S3TablePublishStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The system tables currently being published.
    member s3_tables : ::Array(::String), "S3Tables",
      xml_read: {name: "S3Tables", kind: :list, elem: :read_text}

    # The namespace in the S3 table bucket that holds the published tables.
    member s3_table_namespace : ::String, "S3TableNamespace",
      xml_read: {name: "S3TableNamespace", kind: :read_text}

    # The scope of system table publishing in effect. Possible values are
    # `cluster` and `account`.
    member s3_table_granularity : ::String, "S3TableGranularity",
      xml_read: {name: "S3TableGranularity", kind: :read_text}

    # `true` if the cluster is enrolled in all current and future system
    # tables rather than an explicit subset.
    member enabled_all : ::Bool, "EnabledAll",
      xml_read: {name: "EnabledAll", kind: :read_bool}

    # A map whose keys are the names of the published system tables and
    # whose values are the time each table last received data. Use this to
    # judge data freshness.
    member last_ingestion_times : ::Hash(::String, ::String), "LastIngestionTimes",
      xml_read: {name: "LastIngestionTimes", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })}

    define_shape_methods
  end

  # Amazon SNS has responded that there is a problem with the specified
  # Amazon SNS topic.
  class SNSInvalidTopicFault < ServiceError
    query_error
  end

  # You do not have permission to publish to the specified Amazon SNS topic.
  class SNSNoAuthorizationFault < ServiceError
    query_error
  end

  # An Amazon SNS topic with the specified Amazon Resource Name (ARN) does
  # not exist.
  class SNSTopicArnNotFoundFault < ServiceError
    query_error
  end

  # The definition you submitted is not supported.
  class ScheduleDefinitionTypeUnsupportedFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ScheduleState, ScheduleState,
    {Modifying, "MODIFYING", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
  )

  # Describes a scheduled action. You can use a scheduled action to trigger
  # some Amazon Redshift API operations on a schedule. For information about
  # which API operations can be scheduled, see ScheduledActionType.
  class ScheduledAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the scheduled action.
    member scheduled_action_name : ::String, "ScheduledActionName",
      xml_read: {name: "ScheduledActionName", kind: :read_text}

    # A JSON format string of the Amazon Redshift API operation with input
    # parameters.
    #
    # "`{\"ResizeCluster\":{\"NodeType\":\"ra3.4xlarge\",\"ClusterIdentifier\":\"my-test-cluster\",\"NumberOfNodes\":3}}`".
    member target_action : AWS::Redshift::ScheduledActionType, "TargetAction",
      xml_read: {name: "TargetAction", kind: :struct}

    # The schedule for a one-time (at format) or recurring (cron format)
    # scheduled action. Schedule invocations must be separated by at least
    # one hour.
    #
    # Format of at expressions is "`at(yyyy-mm-ddThh:mm:ss)`". For example,
    # "`at(2016-03-04T17:27:00)`".
    #
    # Format of cron expressions is "`cron(Minutes Hours Day-of-month Month
    # Day-of-week Year)`". For example, "`cron(0 10 ? * MON *)`". For more
    # information, see [Cron
    # Expressions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/events/ScheduledEvents.html#CronExpressions)
    # in the *Amazon CloudWatch Events User Guide*.
    member schedule : ::String, "Schedule",
      xml_read: {name: "Schedule", kind: :read_text}

    # The IAM role to assume to run the scheduled action. This IAM role must
    # have permission to run the Amazon Redshift API operation in the
    # scheduled action. This IAM role must allow the Amazon Redshift
    # scheduler (Principal scheduler.redshift.amazonaws.com) to assume
    # permissions on your behalf.
    #
    # For more information about the IAM role to use with the Amazon
    # Redshift scheduler, see [Using Identity-Based Policies for Amazon
    # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/redshift-iam-access-control-identity-based.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    member iam_role : ::String, "IamRole",
      xml_read: {name: "IamRole", kind: :read_text}

    # The description of the scheduled action.
    member scheduled_action_description : ::String, "ScheduledActionDescription",
      xml_read: {name: "ScheduledActionDescription", kind: :read_text}

    # The state of the scheduled action. For example, `DISABLED`.
    member state : (AWS::Redshift::ScheduledActionState | ::String), "State",
      xml_read: {name: "State", kind: :enum}

    # List of times when the scheduled action will run.
    member next_invocations : ::Array(::Time), "NextInvocations",
      xml_read: {name: "NextInvocations", kind: :list, elem: :read_time}

    # The start time in UTC when the schedule is active. Before this time,
    # the scheduled action does not trigger.
    member start_time : ::Time, "StartTime",
      xml_read: {name: "StartTime", kind: :read_time}

    # The end time in UTC when the schedule is no longer active. After this
    # time, the scheduled action does not trigger.
    member end_time : ::Time, "EndTime",
      xml_read: {name: "EndTime", kind: :read_time}

    define_shape_methods
  end

  # The scheduled action already exists.
  class ScheduledActionAlreadyExistsFault < ServiceError
    query_error
  end

  # A set of elements to filter the returned scheduled actions.
  class ScheduledActionFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The type of element to filter.
    member name : (AWS::Redshift::ScheduledActionFilterName | ::String), "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # **Required.**
    # List of values. Compare if the value (of type defined by `Name`)
    # equals an item in the list of scheduled actions.
    member values : ::Array(::String), "Values", required: true,
      query: {key: "Values", kind: :list, member_name: "item"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ScheduledActionFilterName, ScheduledActionFilterName,
    {ClusterIdentifier, "cluster-identifier", ""},
    {IamRole, "iam-role", ""},
  )

  # The scheduled action cannot be found.
  class ScheduledActionNotFoundFault < ServiceError
    query_error
  end

  # The quota for scheduled actions exceeded.
  class ScheduledActionQuotaExceededFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ScheduledActionState, ScheduledActionState,
    {Active, "ACTIVE", ""},
    {Disabled, "DISABLED", ""},
  )

  # The action type that specifies an Amazon Redshift API operation that is
  # supported by the Amazon Redshift scheduler.
  class ScheduledActionType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An action that runs a `ResizeCluster` API operation.
    member resize_cluster : AWS::Redshift::ResizeClusterMessage, "ResizeCluster",
      query: {key: "ResizeCluster", kind: :nested},
      xml_read: {name: "ResizeCluster", kind: :struct}

    # An action that runs a `PauseCluster` API operation.
    member pause_cluster : AWS::Redshift::PauseClusterMessage, "PauseCluster",
      query: {key: "PauseCluster", kind: :nested},
      xml_read: {name: "PauseCluster", kind: :struct}

    # An action that runs a `ResumeCluster` API operation.
    member resume_cluster : AWS::Redshift::ResumeClusterMessage, "ResumeCluster",
      query: {key: "ResumeCluster", kind: :nested},
      xml_read: {name: "ResumeCluster", kind: :struct}

    define_shape_methods
  end

  # The action type specified for a scheduled action is not supported.
  class ScheduledActionTypeUnsupportedFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ScheduledActionTypeValues, ScheduledActionTypeValues,
    {ResizeCluster, "ResizeCluster", ""},
    {PauseCluster, "PauseCluster", ""},
    {ResumeCluster, "ResumeCluster", ""},
  )

  class ScheduledActionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # DescribeScheduledActions request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # List of retrieved scheduled actions.
    member scheduled_actions : ::Array(AWS::Redshift::ScheduledAction), "ScheduledActions",
      xml_read: {name: "ScheduledActions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The AvailabilityZone and ClusterNodes information of the secondary
  # compute unit.
  class SecondaryClusterInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Availability Zone in which the secondary compute unit
    # of the cluster is located.
    member availability_zone : ::String, "AvailabilityZone",
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # The nodes in the secondary compute unit.
    member cluster_nodes : ::Array(AWS::Redshift::ClusterNode), "ClusterNodes",
      xml_read: {name: "ClusterNodes", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The identifier for a serverless namespace.
  class ServerlessIdentifier
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier for the serverless namespace.
    member namespace_identifier : ::String, "NamespaceIdentifier", required: true,
      query: {key: "NamespaceIdentifier", kind: :scalar}

    # **Required.**
    # The unique identifier for the workgroup associated with the serverless
    # namespace.
    member workgroup_identifier : ::String, "WorkgroupIdentifier", required: true,
      query: {key: "WorkgroupIdentifier", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ServiceAuthorization, ServiceAuthorization,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  # A list of service integrations.
  module ServiceIntegrationsUnion
    module Readers
      define_variant_readers(
        {as_lake_formation, Variants::LakeFormation, ::Array(AWS::Redshift::LakeFormationScopeUnion::Type)},
        {as_s3_access_grants, Variants::S3AccessGrants, ::Array(AWS::Redshift::S3AccessGrantsScopeUnion::Type)},
        {as_redshift, Variants::Redshift, ::Array(AWS::Redshift::RedshiftScopeUnion::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
      include ::AWS::Core::QueryEncodable

      def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A list of scopes set up for Lake Formation integration.
      class LakeFormation
        include ::AWS::Core::QueryEncodable
        getter value : ::Array(AWS::Redshift::LakeFormationScopeUnion::Type)

        def initialize(@value : ::Array(AWS::Redshift::LakeFormationScopeUnion::Type))
        end

        include Readers
        override_variant_reader(as_lake_formation, ::Array(AWS::Redshift::LakeFormationScopeUnion::Type))

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "LakeFormation"])
        end
      end

      # A list of scopes set up for S3 Access Grants integration.
      class S3AccessGrants
        include ::AWS::Core::QueryEncodable
        getter value : ::Array(AWS::Redshift::S3AccessGrantsScopeUnion::Type)

        def initialize(@value : ::Array(AWS::Redshift::S3AccessGrantsScopeUnion::Type))
        end

        include Readers
        override_variant_reader(as_s3_access_grants, ::Array(AWS::Redshift::S3AccessGrantsScopeUnion::Type))

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "S3AccessGrants"])
        end
      end

      # A list of scopes set up for Amazon Redshift integration.
      class Redshift
        include ::AWS::Core::QueryEncodable
        getter value : ::Array(AWS::Redshift::RedshiftScopeUnion::Type)

        def initialize(@value : ::Array(AWS::Redshift::RedshiftScopeUnion::Type))
        end

        include Readers
        override_variant_reader(as_redshift, ::Array(AWS::Redshift::RedshiftScopeUnion::Type))

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "Redshift"])
        end
      end
    end

    alias Type = Variants::LakeFormation | Variants::S3AccessGrants | Variants::Redshift | Unknown

    define_variant_factories(
      {lake_formation, LakeFormation, ::Array(AWS::Redshift::LakeFormationScopeUnion::Type)},
      {s3_access_grants, S3AccessGrants, ::Array(AWS::Redshift::S3AccessGrantsScopeUnion::Type)},
      {redshift, Redshift, ::Array(AWS::Redshift::RedshiftScopeUnion::Type)},
    )

    def self.from_xml(reader : ::XML::Reader) : Type
      value : Type? = nil
      AWS::Core::XML.each_child_element(reader) do |__name|
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ServiceIntegrationsUnion",
            "multiple member elements on the wire (second element: #{__name.inspect})",
          )
        end
        case __name
        when "LakeFormation"  then value = Variants::LakeFormation.new((([] of LakeFormationScopeUnion::Type).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << LakeFormationScopeUnion.from_xml(reader) } }))
        when "S3AccessGrants" then value = Variants::S3AccessGrants.new((([] of S3AccessGrantsScopeUnion::Type).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << S3AccessGrantsScopeUnion.from_xml(reader) } }))
        when "Redshift"       then value = Variants::Redshift.new((([] of RedshiftScopeUnion::Type).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << RedshiftScopeUnion.from_xml(reader) } }))
        else
          AWS::Core::XML.skip_element(reader)
          value = Unknown.new
        end
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ServiceIntegrationsUnion",
          "no member elements on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end
  end

  # Describes a snapshot.
  class Snapshot
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The snapshot identifier that is provided in the request.
    member snapshot_identifier : ::String, "SnapshotIdentifier",
      xml_read: {name: "SnapshotIdentifier", kind: :read_text}

    # The identifier of the cluster for which the snapshot was taken.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The time (in UTC format) when Amazon Redshift began the snapshot. A
    # snapshot contains a copy of the cluster data as of this exact time.
    member snapshot_create_time : ::Time, "SnapshotCreateTime",
      xml_read: {name: "SnapshotCreateTime", kind: :read_time}

    # The snapshot status. The value of the status depends on the API
    # operation used:
    #
    # - CreateClusterSnapshot and CopyClusterSnapshot returns status as
    #   "creating".
    # - DescribeClusterSnapshots returns status as "creating", "available",
    #   "final snapshot", or "failed".
    # - DeleteClusterSnapshot returns status as "deleted".
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The port that the cluster is listening on.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # The Availability Zone in which the cluster was created.
    member availability_zone : ::String, "AvailabilityZone",
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # The time (UTC) when the cluster was originally created.
    member cluster_create_time : ::Time, "ClusterCreateTime",
      xml_read: {name: "ClusterCreateTime", kind: :read_time}

    # The admin user name for the cluster.
    member master_username : ::String, "MasterUsername",
      xml_read: {name: "MasterUsername", kind: :read_text}

    # The version ID of the Amazon Redshift engine that is running on the
    # cluster.
    member cluster_version : ::String, "ClusterVersion",
      xml_read: {name: "ClusterVersion", kind: :read_text}

    # The cluster version of the cluster used to create the snapshot. For
    # example, 1.0.15503.
    member engine_full_version : ::String, "EngineFullVersion",
      xml_read: {name: "EngineFullVersion", kind: :read_text}

    # The snapshot type. Snapshots created using CreateClusterSnapshot and
    # CopyClusterSnapshot are of type "manual".
    member snapshot_type : ::String, "SnapshotType",
      xml_read: {name: "SnapshotType", kind: :read_text}

    # The node type of the nodes in the cluster.
    member node_type : ::String, "NodeType",
      xml_read: {name: "NodeType", kind: :read_text}

    # The number of nodes in the cluster.
    member number_of_nodes : ::Int32, "NumberOfNodes",
      xml_read: {name: "NumberOfNodes", kind: :read_i32}

    # The name of the database that was created when the cluster was
    # created.
    member db_name : ::String, "DBName",
      xml_read: {name: "DBName", kind: :read_text}

    # The VPC identifier of the cluster if the snapshot is from a cluster in
    # a VPC. Otherwise, this field is not in the output.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # If `true`, the data in the snapshot is encrypted at rest.
    member encrypted : ::Bool, "Encrypted",
      xml_read: {name: "Encrypted", kind: :read_bool}

    # The Key Management Service (KMS) key ID of the encryption key that was
    # used to encrypt data in the cluster from which the snapshot was taken.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # A boolean that indicates whether the snapshot data is encrypted using
    # the HSM keys of the source cluster. `true` indicates that the data is
    # encrypted using HSM keys.
    member encrypted_with_hsm : ::Bool, "EncryptedWithHSM",
      xml_read: {name: "EncryptedWithHSM", kind: :read_bool}

    # A list of the Amazon Web Services accounts authorized to restore the
    # snapshot. Returns `null` if no accounts are authorized. Visible only
    # to the snapshot owner.
    member accounts_with_restore_access : ::Array(AWS::Redshift::AccountWithRestoreAccess), "AccountsWithRestoreAccess",
      xml_read: {name: "AccountsWithRestoreAccess", kind: :list, elem: :struct}

    # For manual snapshots, the Amazon Web Services account used to create
    # or copy the snapshot. For automatic snapshots, the owner of the
    # cluster. The owner can perform all snapshot actions, such as sharing a
    # manual snapshot.
    member owner_account : ::String, "OwnerAccount",
      xml_read: {name: "OwnerAccount", kind: :read_text}

    # The size of the complete set of backup data that would be used to
    # restore the cluster.
    member total_backup_size_in_mega_bytes : ::Float64, "TotalBackupSizeInMegaBytes",
      xml_read: {name: "TotalBackupSizeInMegaBytes", kind: :read_f64}

    # The size of the incremental backup.
    member actual_incremental_backup_size_in_mega_bytes : ::Float64, "ActualIncrementalBackupSizeInMegaBytes",
      xml_read: {name: "ActualIncrementalBackupSizeInMegaBytes", kind: :read_f64}

    # The number of megabytes that have been transferred to the snapshot
    # backup.
    member backup_progress_in_mega_bytes : ::Float64, "BackupProgressInMegaBytes",
      xml_read: {name: "BackupProgressInMegaBytes", kind: :read_f64}

    # The number of megabytes per second being transferred to the snapshot
    # backup. Returns `0` for a completed backup.
    member current_backup_rate_in_mega_bytes_per_second : ::Float64, "CurrentBackupRateInMegaBytesPerSecond",
      xml_read: {name: "CurrentBackupRateInMegaBytesPerSecond", kind: :read_f64}

    # The estimate of the time remaining before the snapshot backup will
    # complete. Returns `0` for a completed backup.
    member estimated_seconds_to_completion : ::Int64, "EstimatedSecondsToCompletion",
      xml_read: {name: "EstimatedSecondsToCompletion", kind: :read_i64}

    # The amount of time an in-progress snapshot backup has been running, or
    # the amount of time it took a completed backup to finish.
    member elapsed_time_in_seconds : ::Int64, "ElapsedTimeInSeconds",
      xml_read: {name: "ElapsedTimeInSeconds", kind: :read_i64}

    # The source region from which the snapshot was copied.
    member source_region : ::String, "SourceRegion",
      xml_read: {name: "SourceRegion", kind: :read_text}

    # The list of tags for the cluster snapshot.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # The list of node types that this cluster snapshot is able to restore
    # into.
    member restorable_node_types : ::Array(::String), "RestorableNodeTypes",
      xml_read: {name: "RestorableNodeTypes", kind: :list, elem: :read_text}

    # An option that specifies whether to create the cluster with enhanced
    # VPC routing enabled. To create a cluster that uses enhanced VPC
    # routing, the cluster must be in a VPC. For more information, see
    # [Enhanced VPC
    # Routing](https://docs.aws.amazon.com/redshift/latest/mgmt/enhanced-vpc-routing.html)
    # in the Amazon Redshift Cluster Management Guide.
    #
    # If this option is `true`, enhanced VPC routing is enabled.
    #
    # Default: false
    member enhanced_vpc_routing : ::Bool, "EnhancedVpcRouting",
      xml_read: {name: "EnhancedVpcRouting", kind: :read_bool}

    # The name of the maintenance track for the snapshot.
    member maintenance_track_name : ::String, "MaintenanceTrackName",
      xml_read: {name: "MaintenanceTrackName", kind: :read_text}

    # The number of days that a manual snapshot is retained. If the value is
    # -1, the manual snapshot is retained indefinitely.
    #
    # The value must be either -1 or an integer between 1 and 3,653.
    member manual_snapshot_retention_period : ::Int32, "ManualSnapshotRetentionPeriod",
      xml_read: {name: "ManualSnapshotRetentionPeriod", kind: :read_i32}

    # The number of days until a manual snapshot will pass its retention
    # period.
    member manual_snapshot_remaining_days : ::Int32, "ManualSnapshotRemainingDays",
      xml_read: {name: "ManualSnapshotRemainingDays", kind: :read_i32}

    # A timestamp representing the start of the retention period for the
    # snapshot.
    member snapshot_retention_start_time : ::Time, "SnapshotRetentionStartTime",
      xml_read: {name: "SnapshotRetentionStartTime", kind: :read_time}

    # The Amazon Resource Name (ARN) for the cluster's admin user
    # credentials secret.
    member master_password_secret_arn : ::String, "MasterPasswordSecretArn",
      xml_read: {name: "MasterPasswordSecretArn", kind: :read_text}

    # The ID of the Key Management Service (KMS) key used to encrypt and
    # store the cluster's admin credentials secret.
    member master_password_secret_kms_key_id : ::String, "MasterPasswordSecretKmsKeyId",
      xml_read: {name: "MasterPasswordSecretKmsKeyId", kind: :read_text}

    # The Amazon Resource Name (ARN) of the snapshot.
    member snapshot_arn : ::String, "SnapshotArn",
      xml_read: {name: "SnapshotArn", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::SnapshotAttributeToSortBy, SnapshotAttributeToSortBy,
    {SourceType, "SOURCE_TYPE", ""},
    {TotalSize, "TOTAL_SIZE", ""},
    {CreateTime, "CREATE_TIME", ""},
  )

  # The cluster already has cross-region snapshot copy disabled.
  class SnapshotCopyAlreadyDisabledFault < ServiceError
    query_error
  end

  # The cluster already has cross-region snapshot copy enabled.
  class SnapshotCopyAlreadyEnabledFault < ServiceError
    query_error
  end

  # Cross-region snapshot copy was temporarily disabled. Try your request
  # again.
  class SnapshotCopyDisabledFault < ServiceError
    query_error
  end

  # The snapshot copy grant that grants Amazon Redshift permission to
  # encrypt copied snapshots with the specified encrypted symmetric key from
  # Amazon Web Services KMS in the destination region.
  #
  # For more information about managing snapshot copy grants, go to [Amazon
  # Redshift Database
  # Encryption](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-db-encryption.html)
  # in the *Amazon Redshift Cluster Management Guide*.
  class SnapshotCopyGrant
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the snapshot copy grant.
    member snapshot_copy_grant_name : ::String, "SnapshotCopyGrantName",
      xml_read: {name: "SnapshotCopyGrantName", kind: :read_text}

    # The unique identifier of the encrypted symmetric key in Amazon Web
    # Services KMS to which Amazon Redshift is granted permission.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The snapshot copy grant can't be created because a grant with the same
  # name already exists.
  class SnapshotCopyGrantAlreadyExistsFault < ServiceError
    query_error
  end

  class SnapshotCopyGrantMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional parameter that specifies the starting point to return a
    # set of response records. When the results of a
    # `DescribeSnapshotCopyGrant` request exceed the value specified in
    # `MaxRecords`, Amazon Web Services returns a value in the `Marker`
    # field of the response. You can retrieve the next set of response
    # records by providing the returned marker value in the `Marker`
    # parameter and retrying the request.
    #
    # Constraints: You can specify either the **SnapshotCopyGrantName**
    # parameter or the **Marker** parameter, but not both.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # The list of `SnapshotCopyGrant` objects.
    member snapshot_copy_grants : ::Array(AWS::Redshift::SnapshotCopyGrant), "SnapshotCopyGrants",
      xml_read: {name: "SnapshotCopyGrants", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The specified snapshot copy grant can't be found. Make sure that the
  # name is typed correctly and that the grant exists in the destination
  # region.
  class SnapshotCopyGrantNotFoundFault < ServiceError
    query_error
  end

  # The Amazon Web Services account has exceeded the maximum number of
  # snapshot copy grants in this region.
  class SnapshotCopyGrantQuotaExceededFault < ServiceError
    query_error
  end

  # Describes the errors returned by a snapshot.
  class SnapshotErrorMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique identifier for the snapshot returning the error.
    member snapshot_identifier : ::String, "SnapshotIdentifier",
      xml_read: {name: "SnapshotIdentifier", kind: :read_text}

    # A unique identifier for the cluster.
    member snapshot_cluster_identifier : ::String, "SnapshotClusterIdentifier",
      xml_read: {name: "SnapshotClusterIdentifier", kind: :read_text}

    # The failure code for the error.
    member failure_code : ::String, "FailureCode",
      xml_read: {name: "FailureCode", kind: :read_text}

    # The text message describing the error.
    member failure_reason : ::String, "FailureReason",
      xml_read: {name: "FailureReason", kind: :read_text}

    define_shape_methods
  end

  # Contains the output from the DescribeClusterSnapshots action.
  class SnapshotMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of Snapshot instances.
    member snapshots : ::Array(AWS::Redshift::Snapshot), "Snapshots",
      xml_read: {name: "Snapshots", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes a snapshot schedule. You can set a regular interval for
  # creating snapshots of a cluster. You can also schedule snapshots for
  # specific dates.
  class SnapshotSchedule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of ScheduleDefinitions.
    member schedule_definitions : ::Array(::String), "ScheduleDefinitions",
      xml_read: {name: "ScheduleDefinitions", kind: :list, elem: :read_text}

    # A unique identifier for the schedule.
    member schedule_identifier : ::String, "ScheduleIdentifier",
      xml_read: {name: "ScheduleIdentifier", kind: :read_text}

    # The description of the schedule.
    member schedule_description : ::String, "ScheduleDescription",
      xml_read: {name: "ScheduleDescription", kind: :read_text}

    # An optional set of tags describing the schedule.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    member next_invocations : ::Array(::Time), "NextInvocations",
      xml_read: {name: "NextInvocations", kind: :list, elem: :read_time}

    # The number of clusters associated with the schedule.
    member associated_cluster_count : ::Int32, "AssociatedClusterCount",
      xml_read: {name: "AssociatedClusterCount", kind: :read_i32}

    # A list of clusters associated with the schedule. A maximum of 100
    # clusters is returned.
    member associated_clusters : ::Array(AWS::Redshift::ClusterAssociatedToSchedule), "AssociatedClusters",
      xml_read: {name: "AssociatedClusters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The specified snapshot schedule already exists.
  class SnapshotScheduleAlreadyExistsFault < ServiceError
    query_error
  end

  # We could not find the specified snapshot schedule.
  class SnapshotScheduleNotFoundFault < ServiceError
    query_error
  end

  # You have exceeded the quota of snapshot schedules.
  class SnapshotScheduleQuotaExceededFault < ServiceError
    query_error
  end

  # The specified snapshot schedule is already being updated.
  class SnapshotScheduleUpdateInProgressFault < ServiceError
    query_error
  end

  # Describes a sorting entity
  class SnapshotSortingEntity
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The category for sorting the snapshots.
    member attribute : (AWS::Redshift::SnapshotAttributeToSortBy | ::String), "Attribute", required: true,
      query: {key: "Attribute", kind: :scalar}

    # The order for listing the attributes.
    member sort_order : (AWS::Redshift::SortByOrder | ::String), "SortOrder",
      query: {key: "SortOrder", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::SortByOrder, SortByOrder,
    {Ascending, "ASC", ""},
    {Descending, "DESC", ""},
  )

  # The specified Amazon Redshift event source could not be found.
  class SourceNotFoundFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::SourceType, SourceType,
    {Cluster, "cluster", ""},
    {ClusterParameterGroup, "cluster-parameter-group", ""},
    {ClusterSecurityGroup, "cluster-security-group", ""},
    {ClusterSnapshot, "cluster-snapshot", ""},
    {ScheduledAction, "scheduled-action", ""},
  )

  # Describes a subnet.
  class Subnet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of the subnet.
    member subnet_identifier : ::String, "SubnetIdentifier",
      xml_read: {name: "SubnetIdentifier", kind: :read_text}

    member subnet_availability_zone : AWS::Redshift::AvailabilityZone, "SubnetAvailabilityZone",
      xml_read: {name: "SubnetAvailabilityZone", kind: :struct}

    # The status of the subnet.
    member subnet_status : ::String, "SubnetStatus",
      xml_read: {name: "SubnetStatus", kind: :read_text}

    define_shape_methods
  end

  # A specified subnet is already in use by another cluster.
  class SubnetAlreadyInUse < ServiceError
    query_error
  end

  # There is already an existing event notification subscription with the
  # specified name.
  class SubscriptionAlreadyExistFault < ServiceError
    query_error
  end

  # The value specified for the event category was not one of the allowed
  # values, or it specified a category that does not apply to the specified
  # source type. The allowed values are Configuration, Management,
  # Monitoring, and Security.
  class SubscriptionCategoryNotFoundFault < ServiceError
    query_error
  end

  # An Amazon Redshift event with the specified event ID does not exist.
  class SubscriptionEventIdNotFoundFault < ServiceError
    query_error
  end

  # An Amazon Redshift event notification subscription with the specified
  # name does not exist.
  class SubscriptionNotFoundFault < ServiceError
    query_error
  end

  # The value specified for the event severity was not one of the allowed
  # values, or it specified a severity that does not apply to the specified
  # source type. The allowed values are ERROR and INFO.
  class SubscriptionSeverityNotFoundFault < ServiceError
    query_error
  end

  # Describes the operations that are allowed on a maintenance track.
  class SupportedOperation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of the supported operations.
    member operation_name : ::String, "OperationName",
      xml_read: {name: "OperationName", kind: :read_text}

    define_shape_methods
  end

  # A list of supported platforms for orderable clusters.
  class SupportedPlatform
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  # The system roles federation setting for a cluster, which controls the
  # Amazon Redshift system-defined roles that an identity provider (IdP)
  # group can grant to a TIP for IAM federated user with groups, and whether
  # it is inherited from the account.
  class SystemRolesFederationSetting
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Redshift system-defined roles that an IdP group can grant
    # to a TIP for IAM federated user with groups. An empty list means no
    # system-defined roles. For the available roles, see [System-defined
    # roles](https://docs.aws.amazon.com/redshift/latest/dg/r_roles-default.html)
    # in the Amazon Redshift Database Developer Guide.
    member roles : ::Array(::String), "Roles",
      query: {key: "Roles", kind: :list, member_name: "SystemRoleName"},
      xml_read: {name: "Roles", kind: :list, elem: :read_text}

    # Whether the system roles federation setting is inherited from the
    # account. If `false`, the account-level setting is overridden for this
    # cluster.
    member inherited : ::Bool, "Inherited",
      query: {key: "Inherited", kind: :scalar},
      xml_read: {name: "Inherited", kind: :read_bool}

    define_shape_methods
  end

  # The number of tables in the cluster exceeds the limit for the requested
  # new cluster node type.
  class TableLimitExceededFault < ServiceError
    query_error
  end

  # The specified `TableRestoreRequestId` value was not found.
  class TableRestoreNotFoundFault < ServiceError
    query_error
  end

  # Describes the status of a RestoreTableFromClusterSnapshot operation.
  class TableRestoreStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier for the table restore request.
    member table_restore_request_id : ::String, "TableRestoreRequestId",
      xml_read: {name: "TableRestoreRequestId", kind: :read_text}

    # A value that describes the current state of the table restore request.
    #
    # Valid Values: `SUCCEEDED`, `FAILED`, `CANCELED`, `PENDING`,
    # `IN_PROGRESS`
    member status : (AWS::Redshift::TableRestoreStatusType | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # A description of the status of the table restore request. Status
    # values include `SUCCEEDED`, `FAILED`, `CANCELED`, `PENDING`,
    # `IN_PROGRESS`.
    member message : ::String, "Message",
      xml_read: {name: "Message", kind: :read_text}

    # The time that the table restore request was made, in Universal
    # Coordinated Time (UTC).
    member request_time : ::Time, "RequestTime",
      xml_read: {name: "RequestTime", kind: :read_time}

    # The amount of data restored to the new table so far, in megabytes
    # (MB).
    member progress_in_mega_bytes : ::Int64, "ProgressInMegaBytes",
      xml_read: {name: "ProgressInMegaBytes", kind: :read_i64}

    # The total amount of data to restore to the new table, in megabytes
    # (MB).
    member total_data_in_mega_bytes : ::Int64, "TotalDataInMegaBytes",
      xml_read: {name: "TotalDataInMegaBytes", kind: :read_i64}

    # The identifier of the Amazon Redshift cluster that the table is being
    # restored to.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The identifier of the snapshot that the table is being restored from.
    member snapshot_identifier : ::String, "SnapshotIdentifier",
      xml_read: {name: "SnapshotIdentifier", kind: :read_text}

    # The name of the source database that contains the table being
    # restored.
    member source_database_name : ::String, "SourceDatabaseName",
      xml_read: {name: "SourceDatabaseName", kind: :read_text}

    # The name of the source schema that contains the table being restored.
    member source_schema_name : ::String, "SourceSchemaName",
      xml_read: {name: "SourceSchemaName", kind: :read_text}

    # The name of the source table being restored.
    member source_table_name : ::String, "SourceTableName",
      xml_read: {name: "SourceTableName", kind: :read_text}

    # The name of the database to restore the table to.
    member target_database_name : ::String, "TargetDatabaseName",
      xml_read: {name: "TargetDatabaseName", kind: :read_text}

    # The name of the schema to restore the table to.
    member target_schema_name : ::String, "TargetSchemaName",
      xml_read: {name: "TargetSchemaName", kind: :read_text}

    # The name of the table to create as a result of the table restore
    # request.
    member new_table_name : ::String, "NewTableName",
      xml_read: {name: "NewTableName", kind: :read_text}

    define_shape_methods
  end

  class TableRestoreStatusMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of status details for one or more table restore requests.
    member table_restore_status_details : ::Array(AWS::Redshift::TableRestoreStatus), "TableRestoreStatusDetails",
      xml_read: {name: "TableRestoreStatusDetails", kind: :list, elem: :struct}

    # A pagination token that can be used in a subsequent
    # DescribeTableRestoreStatus request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::TableRestoreStatusType, TableRestoreStatusType,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
  )

  # A tag consisting of a name/value pair for a resource.
  class Tag
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The key, or name, for the resource tag.
    member key : ::String, "Key",
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # The value for the resource tag.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # You have exceeded the number of tags allowed.
  class TagLimitExceededFault < ServiceError
    query_error
  end

  # A tag and its associated resource.
  class TaggedResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The tag for the resource.
    member tag : AWS::Redshift::Tag, "Tag",
      xml_read: {name: "Tag", kind: :struct}

    # The Amazon Resource Name (ARN) with which the tag is associated, for
    # example: `arn:aws:redshift:us-east-2:123456789:cluster:t1`.
    member resource_name : ::String, "ResourceName",
      xml_read: {name: "ResourceName", kind: :read_text}

    # The type of resource with which the tag is associated. Valid resource
    # types are:
    #
    # - Cluster
    # - CIDR/IP
    # - EC2 security group
    # - Snapshot
    # - Cluster security group
    # - Subnet group
    # - HSM connection
    # - HSM certificate
    # - Parameter group
    #
    # For more information about Amazon Redshift resource types and
    # constructing ARNs, go to [Constructing an Amazon Redshift Amazon
    # Resource Name
    # (ARN)](https://docs.aws.amazon.com/redshift/latest/mgmt/redshift-iam-access-control-overview.html#redshift-iam-access-control-specify-actions)
    # in the Amazon Redshift Cluster Management Guide.
    member resource_type : ::String, "ResourceType",
      xml_read: {name: "ResourceType", kind: :read_text}

    define_shape_methods
  end

  class TaggedResourceListMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of tags with their associated resources.
    member tagged_resources : ::Array(AWS::Redshift::TaggedResource), "TaggedResources",
      xml_read: {name: "TaggedResources", kind: :list, elem: :struct}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class TrackListMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of maintenance tracks output by the `DescribeClusterTracks`
    # operation.
    member maintenance_tracks : ::Array(AWS::Redshift::MaintenanceTrack), "MaintenanceTracks",
      xml_read: {name: "MaintenanceTracks", kind: :list, elem: :struct}

    # The starting point to return a set of response tracklist records. You
    # can retrieve the next set of response records by providing the
    # returned marker value in the `Marker` parameter and retrying the
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # Your account is not authorized to perform the requested operation.
  class UnauthorizedOperation < ServiceError
    query_error
  end

  # The partner integration is not authorized.
  class UnauthorizedPartnerIntegrationFault < ServiceError
    query_error
  end

  # The specified region is incorrect or does not exist.
  class UnknownSnapshotCopyRegionFault < ServiceError
    query_error
  end

  # The requested operation isn't supported.
  class UnsupportedOperationFault < ServiceError
    query_error
  end

  # A request option was specified that is not supported.
  class UnsupportedOptionFault < ServiceError
    query_error
  end

  class UpdatePartnerStatusInputMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Web Services account ID that owns the cluster.
    member account_id : ::String, "AccountId", required: true,
      query: {key: "AccountId", kind: :scalar}

    # **Required.**
    # The cluster identifier of the cluster whose partner integration status
    # is being updated.
    member cluster_identifier : ::String, "ClusterIdentifier", required: true,
      query: {key: "ClusterIdentifier", kind: :scalar}

    # **Required.**
    # The name of the database whose partner integration status is being
    # updated.
    member database_name : ::String, "DatabaseName", required: true,
      query: {key: "DatabaseName", kind: :scalar}

    # **Required.**
    # The name of the partner whose integration status is being updated.
    member partner_name : ::String, "PartnerName", required: true,
      query: {key: "PartnerName", kind: :scalar}

    # **Required.**
    # The value of the updated status.
    member status : (AWS::Redshift::PartnerIntegrationStatus | ::String), "Status", required: true,
      query: {key: "Status", kind: :scalar}

    # The status message provided by the partner.
    member status_message : ::String, "StatusMessage",
      query: {key: "StatusMessage", kind: :scalar}

    define_shape_methods
  end

  # A maintenance track that you can switch the current track to.
  class UpdateTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the new maintenance track.
    member maintenance_track_name : ::String, "MaintenanceTrackName",
      xml_read: {name: "MaintenanceTrackName", kind: :read_text}

    # The cluster version for the new maintenance track.
    member database_version : ::String, "DatabaseVersion",
      xml_read: {name: "DatabaseVersion", kind: :read_text}

    # A list of operations supported by the maintenance track.
    member supported_operations : ::Array(AWS::Redshift::SupportedOperation), "SupportedOperations",
      xml_read: {name: "SupportedOperations", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes a usage limit object for a cluster.
  class UsageLimit
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of the usage limit.
    member usage_limit_id : ::String, "UsageLimitId",
      xml_read: {name: "UsageLimitId", kind: :read_text}

    # The identifier of the cluster with a usage limit.
    member cluster_identifier : ::String, "ClusterIdentifier",
      xml_read: {name: "ClusterIdentifier", kind: :read_text}

    # The Amazon Redshift feature to which the limit applies.
    member feature_type : (AWS::Redshift::UsageLimitFeatureType | ::String), "FeatureType",
      xml_read: {name: "FeatureType", kind: :enum}

    # The type of limit. Depending on the feature type, this can be based on
    # a time duration or data size.
    member limit_type : (AWS::Redshift::UsageLimitLimitType | ::String), "LimitType",
      xml_read: {name: "LimitType", kind: :enum}

    # The limit amount. If time-based, this amount is in minutes. If
    # data-based, this amount is in terabytes (TB).
    member amount : ::Int64, "Amount",
      xml_read: {name: "Amount", kind: :read_i64}

    # The time period that the amount applies to. A `weekly` period begins
    # on Sunday. The default is `monthly`.
    member period : (AWS::Redshift::UsageLimitPeriod | ::String), "Period",
      xml_read: {name: "Period", kind: :enum}

    # The action that Amazon Redshift takes when the limit is reached.
    # Possible values are:
    #
    # - **log** - To log an event in a system table. The default is log.
    # - **emit-metric** - To emit CloudWatch metrics.
    # - **disable** - To disable the feature until the next usage period
    #   begins.
    member breach_action : (AWS::Redshift::UsageLimitBreachAction | ::String), "BreachAction",
      xml_read: {name: "BreachAction", kind: :enum}

    # A list of tag instances.
    member tags : ::Array(AWS::Redshift::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The usage limit already exists.
  class UsageLimitAlreadyExistsFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::UsageLimitBreachAction, UsageLimitBreachAction,
    {Log, "log", ""},
    {EmitMetric, "emit-metric", ""},
    {Disable, "disable", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Redshift::UsageLimitFeatureType, UsageLimitFeatureType,
    {Spectrum, "spectrum", ""},
    {ConcurrencyScaling, "concurrency-scaling", ""},
    {CrossRegionDatasharing, "cross-region-datasharing", ""},
    {ExtraComputeForAutomaticOptimization, "extra-compute-for-automatic-optimization", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Redshift::UsageLimitLimitType, UsageLimitLimitType,
    {Time, "time", ""},
    {DataScanned, "data-scanned", ""},
  )

  class UsageLimitList
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Contains the output from the DescribeUsageLimits action.
    member usage_limits : ::Array(AWS::Redshift::UsageLimit), "UsageLimits",
      xml_read: {name: "UsageLimits", kind: :list, elem: :struct}

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # marker value in the `Marker` parameter and retrying the command. If
    # the `Marker` field is empty, all response records have been retrieved
    # for the request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # The usage limit identifier can't be found.
  class UsageLimitNotFoundFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::UsageLimitPeriod, UsageLimitPeriod,
    {Daily, "daily", ""},
    {Weekly, "weekly", ""},
    {Monthly, "monthly", ""},
  )

  # The connection endpoint for connecting to an Amazon Redshift cluster
  # through the proxy.
  class VpcEndpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The connection endpoint ID for connecting an Amazon Redshift cluster
    # through the proxy.
    member vpc_endpoint_id : ::String, "VpcEndpointId",
      xml_read: {name: "VpcEndpointId", kind: :read_text}

    # The VPC identifier that the endpoint is associated.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # One or more network interfaces of the endpoint. Also known as an
    # interface endpoint.
    member network_interfaces : ::Array(AWS::Redshift::NetworkInterface), "NetworkInterfaces",
      xml_read: {name: "NetworkInterfaces", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Describes the members of a VPC security group.
  class VpcSecurityGroupMembership
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of the VPC security group.
    member vpc_security_group_id : ::String, "VpcSecurityGroupId",
      xml_read: {name: "VpcSecurityGroupId", kind: :read_text}

    # The status of the VPC security group.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Redshift::ZeroETLIntegrationStatus, ZeroETLIntegrationStatus,
    {Creating, "creating", ""},
    {Active, "active", ""},
    {Modifying, "modifying", ""},
    {Failed, "failed", ""},
    {Deleting, "deleting", ""},
    {Syncing, "syncing", ""},
    {NeedsAttention, "needs_attention", ""},
  )
end
