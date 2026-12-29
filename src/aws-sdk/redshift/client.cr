require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::Redshift
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("redshift", "2012-12-01", config, sdk_id: "Redshift")
    end

    # Exchanges a DC1 Reserved Node for a DC2 Reserved Node with no changes
    # to the configuration (term, payment type, or number of nodes) and no
    # additional costs.
    query_operation accept_reserved_node_exchange, "AcceptReservedNodeExchange", ::AWS::Redshift::AcceptReservedNodeExchangeInputMessage, ::AWS::Redshift::AcceptReservedNodeExchangeOutputMessage,
      errors: [DependentServiceUnavailableFault, {InvalidReservedNodeStateFault, "InvalidReservedNodeState", "InvalidReservedNodeStateFault"}, {ReservedNodeAlreadyExistsFault, "ReservedNodeAlreadyExists", "ReservedNodeAlreadyExistsFault"}, {ReservedNodeAlreadyMigratedFault, "ReservedNodeAlreadyMigrated", "ReservedNodeAlreadyMigratedFault"}, {ReservedNodeNotFoundFault, "ReservedNodeNotFound", "ReservedNodeNotFoundFault"}, {ReservedNodeOfferingNotFoundFault, "ReservedNodeOfferingNotFound", "ReservedNodeOfferingNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Adds a partner integration to a cluster. This operation authorizes a
    # partner to push status updates for the specified database. To complete
    # the integration, you also set up the integration on the partner
    # website.
    query_operation add_partner, "AddPartner", ::AWS::Redshift::PartnerIntegrationInputMessage, ::AWS::Redshift::PartnerIntegrationOutputMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {PartnerNotFoundFault, "PartnerNotFound", "PartnerNotFoundFault"}, {UnauthorizedPartnerIntegrationFault, "UnauthorizedPartnerIntegration", "UnauthorizedPartnerIntegrationFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # From a datashare consumer account, associates a datashare with the
    # account (AssociateEntireAccount) or the specified namespace
    # (ConsumerArn). If you make this association, the consumer can consume
    # the datashare.
    query_operation associate_data_share_consumer, "AssociateDataShareConsumer", ::AWS::Redshift::AssociateDataShareConsumerMessage, ::AWS::Redshift::DataShare,
      errors: [InvalidDataShareFault, InvalidNamespaceFault]

    # Adds an inbound (ingress) rule to an Amazon Redshift security group.
    # Depending on whether the application accessing your cluster is running
    # on the Internet or an Amazon EC2 instance, you can authorize inbound
    # access to either a Classless Interdomain Routing (CIDR)/Internet
    # Protocol (IP) range or to an Amazon EC2 security group. You can add as
    # many as 20 ingress rules to an Amazon Redshift security group.
    #
    # If you authorize access to an Amazon EC2 security group, specify
    # *EC2SecurityGroupName* and *EC2SecurityGroupOwnerId*. The Amazon EC2
    # security group and Amazon Redshift cluster must be in the same Amazon
    # Web Services Region.
    #
    # If you authorize access to a CIDR/IP address range, specify *CIDRIP*.
    # For an overview of CIDR blocks, see the Wikipedia article on
    # [Classless Inter-Domain
    # Routing](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
    #
    # You must also associate the security group with a cluster so that
    # clients running on these IP addresses or the EC2 instance are
    # authorized to connect to the cluster. For information about managing
    # security groups, go to [Working with Security
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-security-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation authorize_cluster_security_group_ingress, "AuthorizeClusterSecurityGroupIngress", ::AWS::Redshift::AuthorizeClusterSecurityGroupIngressMessage, ::AWS::Redshift::AuthorizeClusterSecurityGroupIngressResponse,
      errors: [{AuthorizationAlreadyExistsFault, "AuthorizationAlreadyExists", "AuthorizationAlreadyExistsFault"}, {AuthorizationQuotaExceededFault, "AuthorizationQuotaExceeded", "AuthorizationQuotaExceededFault"}, {ClusterSecurityGroupNotFoundFault, "ClusterSecurityGroupNotFound", "ClusterSecurityGroupNotFoundFault"}, {InvalidClusterSecurityGroupStateFault, "InvalidClusterSecurityGroupState", "InvalidClusterSecurityGroupStateFault"}]

    # From a data producer account, authorizes the sharing of a datashare
    # with one or more consumer accounts or managing entities. To authorize
    # a datashare for a data consumer, the producer account must have the
    # correct access permissions.
    query_operation authorize_data_share, "AuthorizeDataShare", ::AWS::Redshift::AuthorizeDataShareMessage, ::AWS::Redshift::DataShare,
      errors: [InvalidDataShareFault]

    # Grants access to a cluster.
    query_operation authorize_endpoint_access, "AuthorizeEndpointAccess", ::AWS::Redshift::AuthorizeEndpointAccessMessage, ::AWS::Redshift::EndpointAuthorization,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {EndpointAuthorizationAlreadyExistsFault, "EndpointAuthorizationAlreadyExists", "EndpointAuthorizationAlreadyExistsFault"}, {EndpointAuthorizationsPerClusterLimitExceededFault, "EndpointAuthorizationsPerClusterLimitExceeded", "EndpointAuthorizationsPerClusterLimitExceededFault"}, {InvalidAuthorizationStateFault, "InvalidAuthorizationState", "InvalidAuthorizationStateFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Authorizes the specified Amazon Web Services account to restore the
    # specified snapshot.
    #
    # For more information about working with snapshots, go to [Amazon
    # Redshift
    # Snapshots](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-snapshots.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation authorize_snapshot_access, "AuthorizeSnapshotAccess", ::AWS::Redshift::AuthorizeSnapshotAccessMessage, ::AWS::Redshift::AuthorizeSnapshotAccessResponse,
      errors: [{AuthorizationAlreadyExistsFault, "AuthorizationAlreadyExists", "AuthorizationAlreadyExistsFault"}, {AuthorizationQuotaExceededFault, "AuthorizationQuotaExceeded", "AuthorizationQuotaExceededFault"}, {ClusterSnapshotNotFoundFault, "ClusterSnapshotNotFound", "ClusterSnapshotNotFoundFault"}, DependentServiceRequestThrottlingFault, {InvalidClusterSnapshotStateFault, "InvalidClusterSnapshotState", "InvalidClusterSnapshotStateFault"}, LimitExceededFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Deletes a set of cluster snapshots.
    query_operation batch_delete_cluster_snapshots, "BatchDeleteClusterSnapshots", ::AWS::Redshift::BatchDeleteClusterSnapshotsRequest, ::AWS::Redshift::BatchDeleteClusterSnapshotsResponse,
      errors: [{BatchDeleteRequestSizeExceededFault, "BatchDeleteRequestSizeExceeded", "BatchDeleteRequestSizeExceededFault"}]

    # Modifies the settings for a set of cluster snapshots.
    query_operation batch_modify_cluster_snapshots, "BatchModifyClusterSnapshots", ::AWS::Redshift::BatchModifyClusterSnapshotsMessage, ::AWS::Redshift::BatchModifyClusterSnapshotsOutputMessage,
      errors: [BatchModifyClusterSnapshotsLimitExceededFault, InvalidRetentionPeriodFault]

    # Cancels a resize operation for a cluster.
    query_operation cancel_resize, "CancelResize", ::AWS::Redshift::CancelResizeMessage, ::AWS::Redshift::ResizeProgressMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {ResizeNotFoundFault, "ResizeNotFound", "ResizeNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Copies the specified automated cluster snapshot to a new manual
    # cluster snapshot. The source must be an automated snapshot and it must
    # be in the available state.
    #
    # When you delete a cluster, Amazon Redshift deletes any automated
    # snapshots of the cluster. Also, when the retention period of the
    # snapshot expires, Amazon Redshift automatically deletes it. If you
    # want to keep an automated snapshot for a longer period, you can make a
    # manual copy of the snapshot. Manual snapshots are retained until you
    # delete them.
    #
    # For more information about working with snapshots, go to [Amazon
    # Redshift
    # Snapshots](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-snapshots.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation copy_cluster_snapshot, "CopyClusterSnapshot", ::AWS::Redshift::CopyClusterSnapshotMessage, ::AWS::Redshift::CopyClusterSnapshotResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {ClusterSnapshotAlreadyExistsFault, "ClusterSnapshotAlreadyExists", "ClusterSnapshotAlreadyExistsFault"}, {ClusterSnapshotNotFoundFault, "ClusterSnapshotNotFound", "ClusterSnapshotNotFoundFault"}, {ClusterSnapshotQuotaExceededFault, "ClusterSnapshotQuotaExceeded", "ClusterSnapshotQuotaExceededFault"}, {InvalidClusterSnapshotStateFault, "InvalidClusterSnapshotState", "InvalidClusterSnapshotStateFault"}, InvalidRetentionPeriodFault]

    # Creates an authentication profile with the specified parameters.
    query_operation create_authentication_profile, "CreateAuthenticationProfile", ::AWS::Redshift::CreateAuthenticationProfileMessage, ::AWS::Redshift::CreateAuthenticationProfileResponse,
      errors: [AuthenticationProfileAlreadyExistsFault, AuthenticationProfileQuotaExceededFault, InvalidAuthenticationProfileRequestFault]

    # Creates a new cluster with the specified parameters.
    #
    # To create a cluster in Virtual Private Cloud (VPC), you must provide a
    # cluster subnet group name. The cluster subnet group identifies the
    # subnets of your VPC that Amazon Redshift uses when creating the
    # cluster. For more information about managing clusters, go to [Amazon
    # Redshift
    # Clusters](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    #
    # VPC Block Public Access (BPA) enables you to block resources in VPCs
    # and subnets that you own in a Region from reaching or being reached
    # from the internet through internet gateways and egress-only internet
    # gateways. If a subnet group for a provisioned cluster is in an account
    # with VPC BPA turned on, the following capabilities are blocked:
    #
    # - Creating a public cluster
    # - Restoring a public cluster
    # - Modifying a private cluster to be public
    # - Adding a subnet with VPC BPA turned on to the subnet group when
    #   there's at least one public cluster within the group
    #
    # For more information about VPC BPA, see [Block public access to VPCs
    # and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/security-vpc-bpa.html)
    # in the *Amazon VPC User Guide*.
    query_operation create_cluster, "CreateCluster", ::AWS::Redshift::CreateClusterMessage, ::AWS::Redshift::CreateClusterResponse,
      errors: [{ClusterAlreadyExistsFault, "ClusterAlreadyExists", "ClusterAlreadyExistsFault"}, {ClusterParameterGroupNotFoundFault, "ClusterParameterGroupNotFound", "ClusterParameterGroupNotFoundFault"}, {ClusterQuotaExceededFault, "ClusterQuotaExceeded", "ClusterQuotaExceededFault"}, {ClusterSecurityGroupNotFoundFault, "ClusterSecurityGroupNotFound", "ClusterSecurityGroupNotFoundFault"}, ClusterSubnetGroupNotFoundFault, {DependentServiceAccessDeniedFault, "DependentServiceAccessDenied", "DependentServiceAccessDeniedFault"}, DependentServiceRequestThrottlingFault, DependentServiceUnavailableFault, HsmClientCertificateNotFoundFault, HsmConfigurationNotFoundFault, {InsufficientClusterCapacityFault, "InsufficientClusterCapacity", "InsufficientClusterCapacityFault"}, InvalidClusterSubnetGroupStateFault, {InvalidClusterTrackFault, "InvalidClusterTrack", "InvalidClusterTrackFault"}, InvalidElasticIpFault, InvalidRetentionPeriodFault, InvalidSubnet, InvalidTagFault, InvalidVPCNetworkStateFault, Ipv6CidrBlockNotFoundFault, LimitExceededFault, {NumberOfNodesPerClusterLimitExceededFault, "NumberOfNodesPerClusterLimitExceeded", "NumberOfNodesPerClusterLimitExceededFault"}, {NumberOfNodesQuotaExceededFault, "NumberOfNodesQuotaExceeded", "NumberOfNodesQuotaExceededFault"}, {RedshiftIdcApplicationNotExistsFault, "RedshiftIdcApplicationNotExists", "RedshiftIdcApplicationNotExistsFault"}, {SnapshotScheduleNotFoundFault, "SnapshotScheduleNotFound", "SnapshotScheduleNotFoundFault"}, TagLimitExceededFault, UnauthorizedOperation, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}],
      traits: {response_contains_sensitive: true}

    # Creates an Amazon Redshift parameter group.
    #
    # Creating parameter groups is independent of creating clusters. You can
    # associate a cluster with a parameter group when you create the
    # cluster. You can also associate an existing cluster with a parameter
    # group after the cluster is created by using ModifyCluster.
    #
    # Parameters in the parameter group define specific behavior that
    # applies to the databases you create on the cluster. For more
    # information about parameters and parameter groups, go to [Amazon
    # Redshift Parameter
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-parameter-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation create_cluster_parameter_group, "CreateClusterParameterGroup", ::AWS::Redshift::CreateClusterParameterGroupMessage, ::AWS::Redshift::CreateClusterParameterGroupResponse,
      errors: [{ClusterParameterGroupAlreadyExistsFault, "ClusterParameterGroupAlreadyExists", "ClusterParameterGroupAlreadyExistsFault"}, {ClusterParameterGroupQuotaExceededFault, "ClusterParameterGroupQuotaExceeded", "ClusterParameterGroupQuotaExceededFault"}, InvalidTagFault, TagLimitExceededFault]

    # Creates a new Amazon Redshift security group. You use security groups
    # to control access to non-VPC clusters.
    #
    # For information about managing security groups, go to [Amazon Redshift
    # Cluster Security
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-security-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation create_cluster_security_group, "CreateClusterSecurityGroup", ::AWS::Redshift::CreateClusterSecurityGroupMessage, ::AWS::Redshift::CreateClusterSecurityGroupResponse,
      errors: [{ClusterSecurityGroupAlreadyExistsFault, "ClusterSecurityGroupAlreadyExists", "ClusterSecurityGroupAlreadyExistsFault"}, {ClusterSecurityGroupQuotaExceededFault, "QuotaExceeded.ClusterSecurityGroup", "ClusterSecurityGroupQuotaExceededFault"}, InvalidTagFault, TagLimitExceededFault]

    # Creates a manual snapshot of the specified cluster. The cluster must
    # be in the `available` state.
    #
    # For more information about working with snapshots, go to [Amazon
    # Redshift
    # Snapshots](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-snapshots.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation create_cluster_snapshot, "CreateClusterSnapshot", ::AWS::Redshift::CreateClusterSnapshotMessage, ::AWS::Redshift::CreateClusterSnapshotResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {ClusterSnapshotAlreadyExistsFault, "ClusterSnapshotAlreadyExists", "ClusterSnapshotAlreadyExistsFault"}, {ClusterSnapshotQuotaExceededFault, "ClusterSnapshotQuotaExceeded", "ClusterSnapshotQuotaExceededFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, InvalidRetentionPeriodFault, InvalidTagFault, TagLimitExceededFault]

    # Creates a new Amazon Redshift subnet group. You must provide a list of
    # one or more subnets in your existing Amazon Virtual Private Cloud
    # (Amazon VPC) when creating Amazon Redshift subnet group.
    #
    # For information about subnet groups, go to [Amazon Redshift Cluster
    # Subnet
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-cluster-subnet-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation create_cluster_subnet_group, "CreateClusterSubnetGroup", ::AWS::Redshift::CreateClusterSubnetGroupMessage, ::AWS::Redshift::CreateClusterSubnetGroupResponse,
      errors: [{ClusterSubnetGroupAlreadyExistsFault, "ClusterSubnetGroupAlreadyExists", "ClusterSubnetGroupAlreadyExistsFault"}, {ClusterSubnetGroupQuotaExceededFault, "ClusterSubnetGroupQuotaExceeded", "ClusterSubnetGroupQuotaExceededFault"}, ClusterSubnetQuotaExceededFault, DependentServiceRequestThrottlingFault, InvalidSubnet, InvalidTagFault, TagLimitExceededFault, UnauthorizedOperation]

    # Used to create a custom domain name for a cluster. Properties include
    # the custom domain name, the cluster the custom domain is associated
    # with, and the certificate Amazon Resource Name (ARN).
    query_operation create_custom_domain_association, "CreateCustomDomainAssociation", ::AWS::Redshift::CreateCustomDomainAssociationMessage, ::AWS::Redshift::CreateCustomDomainAssociationResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, CustomCnameAssociationFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Creates a Redshift-managed VPC endpoint.
    query_operation create_endpoint_access, "CreateEndpointAccess", ::AWS::Redshift::CreateEndpointAccessMessage, ::AWS::Redshift::EndpointAccess,
      errors: [{AccessToClusterDeniedFault, "AccessToClusterDenied", "AccessToClusterDeniedFault"}, {ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, ClusterSubnetGroupNotFoundFault, {EndpointAlreadyExistsFault, "EndpointAlreadyExists", "EndpointAlreadyExistsFault"}, {EndpointsPerAuthorizationLimitExceededFault, "EndpointsPerAuthorizationLimitExceeded", "EndpointsPerAuthorizationLimitExceededFault"}, {EndpointsPerClusterLimitExceededFault, "EndpointsPerClusterLimitExceeded", "EndpointsPerClusterLimitExceededFault"}, {InvalidClusterSecurityGroupStateFault, "InvalidClusterSecurityGroupState", "InvalidClusterSecurityGroupStateFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, UnauthorizedOperation, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Creates an Amazon Redshift event notification subscription. This
    # action requires an ARN (Amazon Resource Name) of an Amazon SNS topic
    # created by either the Amazon Redshift console, the Amazon SNS console,
    # or the Amazon SNS API. To obtain an ARN with Amazon SNS, you must
    # create a topic in Amazon SNS and subscribe to the topic. The ARN is
    # displayed in the SNS console.
    #
    # You can specify the source type, and lists of Amazon Redshift source
    # IDs, event categories, and event severities. Notifications will be
    # sent for all events you want that match those criteria. For example,
    # you can specify source type = cluster, source ID = my-cluster-1 and
    # mycluster2, event categories = Availability, Backup, and severity =
    # ERROR. The subscription will only send notifications for those ERROR
    # events in the Availability and Backup categories for the specified
    # clusters.
    #
    # If you specify both the source type and source IDs, such as source
    # type = cluster and source identifier = my-cluster-1, notifications
    # will be sent for all the cluster events for my-cluster-1. If you
    # specify a source type but do not specify a source identifier, you will
    # receive notice of the events for the objects of that type in your
    # Amazon Web Services account. If you do not specify either the
    # SourceType nor the SourceIdentifier, you will be notified of events
    # generated from all Amazon Redshift sources belonging to your Amazon
    # Web Services account. You must specify a source type if you specify a
    # source ID.
    query_operation create_event_subscription, "CreateEventSubscription", ::AWS::Redshift::CreateEventSubscriptionMessage, ::AWS::Redshift::CreateEventSubscriptionResponse,
      errors: [{EventSubscriptionQuotaExceededFault, "EventSubscriptionQuotaExceeded", "EventSubscriptionQuotaExceededFault"}, InvalidTagFault, {SNSInvalidTopicFault, "SNSInvalidTopic", "SNSInvalidTopicFault"}, {SNSNoAuthorizationFault, "SNSNoAuthorization", "SNSNoAuthorizationFault"}, {SNSTopicArnNotFoundFault, "SNSTopicArnNotFound", "SNSTopicArnNotFoundFault"}, {SourceNotFoundFault, "SourceNotFound", "SourceNotFoundFault"}, {SubscriptionAlreadyExistFault, "SubscriptionAlreadyExist", "SubscriptionAlreadyExistFault"}, {SubscriptionCategoryNotFoundFault, "SubscriptionCategoryNotFound", "SubscriptionCategoryNotFoundFault"}, {SubscriptionEventIdNotFoundFault, "SubscriptionEventIdNotFound", "SubscriptionEventIdNotFoundFault"}, {SubscriptionSeverityNotFoundFault, "SubscriptionSeverityNotFound", "SubscriptionSeverityNotFoundFault"}, TagLimitExceededFault]

    # Creates an HSM client certificate that an Amazon Redshift cluster will
    # use to connect to the client's HSM in order to store and retrieve the
    # keys used to encrypt the cluster databases.
    #
    # The command returns a public key, which you must store in the HSM. In
    # addition to creating the HSM certificate, you must create an Amazon
    # Redshift HSM configuration that provides a cluster the information
    # needed to store and use encryption keys in the HSM. For more
    # information, go to [Hardware Security
    # Modules](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-db-encryption.html#working-with-HSM)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation create_hsm_client_certificate, "CreateHsmClientCertificate", ::AWS::Redshift::CreateHsmClientCertificateMessage, ::AWS::Redshift::CreateHsmClientCertificateResponse,
      errors: [HsmClientCertificateAlreadyExistsFault, HsmClientCertificateQuotaExceededFault, InvalidTagFault, TagLimitExceededFault]

    # Creates an HSM configuration that contains the information required by
    # an Amazon Redshift cluster to store and use database encryption keys
    # in a Hardware Security Module (HSM). After creating the HSM
    # configuration, you can specify it as a parameter when creating a
    # cluster. The cluster will then store its encryption keys in the HSM.
    #
    # In addition to creating an HSM configuration, you must also create an
    # HSM client certificate. For more information, go to [Hardware Security
    # Modules](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-HSM.html)
    # in the Amazon Redshift Cluster Management Guide.
    query_operation create_hsm_configuration, "CreateHsmConfiguration", ::AWS::Redshift::CreateHsmConfigurationMessage, ::AWS::Redshift::CreateHsmConfigurationResponse,
      errors: [HsmConfigurationAlreadyExistsFault, HsmConfigurationQuotaExceededFault, InvalidTagFault, TagLimitExceededFault]

    # Creates a zero-ETL integration or S3 event integration with Amazon
    # Redshift.
    query_operation create_integration, "CreateIntegration", ::AWS::Redshift::CreateIntegrationMessage, ::AWS::Redshift::Integration,
      errors: [IntegrationAlreadyExistsFault, IntegrationConflictOperationFault, IntegrationQuotaExceededFault, IntegrationSourceNotFoundFault, IntegrationTargetNotFoundFault, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, InvalidTagFault, TagLimitExceededFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Creates an Amazon Redshift Query Editor (QEV2) IAM Identity Center
    # application.
    query_operation create_qev2_idc_application, "CreateQev2IdcApplication", ::AWS::Redshift::CreateQev2IdcApplicationMessage, ::AWS::Redshift::CreateQev2IdcApplicationResponse,
      errors: [{DependentServiceAccessDeniedFault, "DependentServiceAccessDenied", "DependentServiceAccessDeniedFault"}, DependentServiceUnavailableFault, {Qev2IdcApplicationAlreadyExistsFault, "Qev2IdcApplicationAlreadyExists", "Qev2IdcApplicationAlreadyExistsFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Creates an Amazon Redshift application for use with IAM Identity
    # Center.
    query_operation create_redshift_idc_application, "CreateRedshiftIdcApplication", ::AWS::Redshift::CreateRedshiftIdcApplicationMessage, ::AWS::Redshift::CreateRedshiftIdcApplicationResponse,
      errors: [{DependentServiceAccessDeniedFault, "DependentServiceAccessDenied", "DependentServiceAccessDeniedFault"}, DependentServiceUnavailableFault, InvalidTagFault, {RedshiftIdcApplicationAlreadyExistsFault, "RedshiftIdcApplicationAlreadyExists", "RedshiftIdcApplicationAlreadyExistsFault"}, {RedshiftIdcApplicationQuotaExceededFault, "RedshiftIdcApplicationQuotaExceeded", "RedshiftIdcApplicationQuotaExceededFault"}, TagLimitExceededFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Creates a scheduled action. A scheduled action contains a schedule and
    # an Amazon Redshift API action. For example, you can create a schedule
    # of when to run the `ResizeCluster` API operation.
    query_operation create_scheduled_action, "CreateScheduledAction", ::AWS::Redshift::CreateScheduledActionMessage, ::AWS::Redshift::ScheduledAction,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidScheduledActionFault, "InvalidScheduledAction", "InvalidScheduledActionFault"}, {InvalidScheduleFault, "InvalidSchedule", "InvalidScheduleFault"}, {ScheduledActionAlreadyExistsFault, "ScheduledActionAlreadyExists", "ScheduledActionAlreadyExistsFault"}, {ScheduledActionQuotaExceededFault, "ScheduledActionQuotaExceeded", "ScheduledActionQuotaExceededFault"}, {ScheduledActionTypeUnsupportedFault, "ScheduledActionTypeUnsupported", "ScheduledActionTypeUnsupportedFault"}, UnauthorizedOperation, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Creates a snapshot copy grant that permits Amazon Redshift to use an
    # encrypted symmetric key from Key Management Service (KMS) to encrypt
    # copied snapshots in a destination region.
    #
    # For more information about managing snapshot copy grants, go to
    # [Amazon Redshift Database
    # Encryption](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-db-encryption.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation create_snapshot_copy_grant, "CreateSnapshotCopyGrant", ::AWS::Redshift::CreateSnapshotCopyGrantMessage, ::AWS::Redshift::CreateSnapshotCopyGrantResponse,
      errors: [DependentServiceRequestThrottlingFault, InvalidTagFault, LimitExceededFault, SnapshotCopyGrantAlreadyExistsFault, SnapshotCopyGrantQuotaExceededFault, TagLimitExceededFault]

    # Create a snapshot schedule that can be associated to a cluster and
    # which overrides the default system backup schedule.
    query_operation create_snapshot_schedule, "CreateSnapshotSchedule", ::AWS::Redshift::CreateSnapshotScheduleMessage, ::AWS::Redshift::SnapshotSchedule,
      errors: [{InvalidScheduleFault, "InvalidSchedule", "InvalidScheduleFault"}, InvalidTagFault, {ScheduleDefinitionTypeUnsupportedFault, "ScheduleDefinitionTypeUnsupported", "ScheduleDefinitionTypeUnsupportedFault"}, {SnapshotScheduleAlreadyExistsFault, "SnapshotScheduleAlreadyExists", "SnapshotScheduleAlreadyExistsFault"}, {SnapshotScheduleQuotaExceededFault, "SnapshotScheduleQuotaExceeded", "SnapshotScheduleQuotaExceededFault"}, TagLimitExceededFault]

    # Adds tags to a cluster.
    #
    # A resource can have up to 50 tags. If you try to create more than 50
    # tags for a resource, you will receive an error and the attempt will
    # fail.
    #
    # If you specify a key that already exists for the resource, the value
    # for that key will be updated with the new value.
    query_operation create_tags, "CreateTags", ::AWS::Redshift::CreateTagsMessage, nil, return_type: Nil,
      errors: [{InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, InvalidTagFault, ResourceNotFoundFault, TagLimitExceededFault]

    # Creates a usage limit for a specified Amazon Redshift feature on a
    # cluster. The usage limit is identified by the returned usage limit
    # identifier.
    query_operation create_usage_limit, "CreateUsageLimit", ::AWS::Redshift::CreateUsageLimitMessage, ::AWS::Redshift::UsageLimit,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {InvalidUsageLimitFault, "InvalidUsageLimit", "InvalidUsageLimitFault"}, LimitExceededFault, TagLimitExceededFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}, {UsageLimitAlreadyExistsFault, "UsageLimitAlreadyExists", "UsageLimitAlreadyExistsFault"}]

    # From a datashare producer account, removes authorization from the
    # specified datashare.
    query_operation deauthorize_data_share, "DeauthorizeDataShare", ::AWS::Redshift::DeauthorizeDataShareMessage, ::AWS::Redshift::DataShare,
      errors: [InvalidDataShareFault]

    # Deletes an authentication profile.
    query_operation delete_authentication_profile, "DeleteAuthenticationProfile", ::AWS::Redshift::DeleteAuthenticationProfileMessage, ::AWS::Redshift::DeleteAuthenticationProfileResponse,
      errors: [AuthenticationProfileNotFoundFault, InvalidAuthenticationProfileRequestFault]

    # Deletes a previously provisioned cluster without its final snapshot
    # being created. A successful response from the web service indicates
    # that the request was received correctly. Use DescribeClusters to
    # monitor the status of the deletion. The delete operation cannot be
    # canceled or reverted once submitted. For more information about
    # managing clusters, go to [Amazon Redshift
    # Clusters](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    #
    # If you want to shut down the cluster and retain it for future use, set
    # *SkipFinalClusterSnapshot* to `false` and specify a name for
    # *FinalClusterSnapshotIdentifier*. You can later restore this snapshot
    # to resume using the cluster. If a final cluster snapshot is requested,
    # the status of the cluster will be "final-snapshot" while the snapshot
    # is being taken, then it's "deleting" once Amazon Redshift begins
    # deleting the cluster.
    #
    # For more information about managing clusters, go to [Amazon Redshift
    # Clusters](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation delete_cluster, "DeleteCluster", ::AWS::Redshift::DeleteClusterMessage, ::AWS::Redshift::DeleteClusterResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {ClusterSnapshotAlreadyExistsFault, "ClusterSnapshotAlreadyExists", "ClusterSnapshotAlreadyExistsFault"}, {ClusterSnapshotQuotaExceededFault, "ClusterSnapshotQuotaExceeded", "ClusterSnapshotQuotaExceededFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, InvalidRetentionPeriodFault],
      traits: {response_contains_sensitive: true}

    # Deletes a specified Amazon Redshift parameter group.
    #
    # **Note:**
    #
    # You cannot delete a parameter group if it is associated with a
    # cluster.
    query_operation delete_cluster_parameter_group, "DeleteClusterParameterGroup", ::AWS::Redshift::DeleteClusterParameterGroupMessage, nil, return_type: Nil,
      errors: [{ClusterParameterGroupNotFoundFault, "ClusterParameterGroupNotFound", "ClusterParameterGroupNotFoundFault"}, {InvalidClusterParameterGroupStateFault, "InvalidClusterParameterGroupState", "InvalidClusterParameterGroupStateFault"}]

    # Deletes an Amazon Redshift security group.
    #
    # **Note:**
    #
    # You cannot delete a security group that is associated with any
    # clusters. You cannot delete the default security group.
    #
    # For information about managing security groups, go to [Amazon Redshift
    # Cluster Security
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-security-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation delete_cluster_security_group, "DeleteClusterSecurityGroup", ::AWS::Redshift::DeleteClusterSecurityGroupMessage, nil, return_type: Nil,
      errors: [{ClusterSecurityGroupNotFoundFault, "ClusterSecurityGroupNotFound", "ClusterSecurityGroupNotFoundFault"}, {InvalidClusterSecurityGroupStateFault, "InvalidClusterSecurityGroupState", "InvalidClusterSecurityGroupStateFault"}]

    # Deletes the specified manual snapshot. The snapshot must be in the
    # `available` state, with no other users authorized to access the
    # snapshot.
    #
    # Unlike automated snapshots, manual snapshots are retained even after
    # you delete your cluster. Amazon Redshift does not delete your manual
    # snapshots. You must delete manual snapshot explicitly to avoid getting
    # charged. If other accounts are authorized to access the snapshot, you
    # must revoke all of the authorizations before you can delete the
    # snapshot.
    query_operation delete_cluster_snapshot, "DeleteClusterSnapshot", ::AWS::Redshift::DeleteClusterSnapshotMessage, ::AWS::Redshift::DeleteClusterSnapshotResponse,
      errors: [{ClusterSnapshotNotFoundFault, "ClusterSnapshotNotFound", "ClusterSnapshotNotFoundFault"}, {InvalidClusterSnapshotStateFault, "InvalidClusterSnapshotState", "InvalidClusterSnapshotStateFault"}]

    # Deletes the specified cluster subnet group.
    query_operation delete_cluster_subnet_group, "DeleteClusterSubnetGroup", ::AWS::Redshift::DeleteClusterSubnetGroupMessage, nil, return_type: Nil,
      errors: [ClusterSubnetGroupNotFoundFault, InvalidClusterSubnetGroupStateFault, InvalidClusterSubnetStateFault]

    # Contains information about deleting a custom domain association for a
    # cluster.
    query_operation delete_custom_domain_association, "DeleteCustomDomainAssociation", ::AWS::Redshift::DeleteCustomDomainAssociationMessage, nil, return_type: Nil,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, CustomCnameAssociationFault, CustomDomainAssociationNotFoundFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Deletes a Redshift-managed VPC endpoint.
    query_operation delete_endpoint_access, "DeleteEndpointAccess", ::AWS::Redshift::DeleteEndpointAccessMessage, ::AWS::Redshift::EndpointAccess,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {EndpointNotFoundFault, "EndpointNotFound", "EndpointNotFoundFault"}, {InvalidClusterSecurityGroupStateFault, "InvalidClusterSecurityGroupState", "InvalidClusterSecurityGroupStateFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {InvalidEndpointStateFault, "InvalidEndpointState", "InvalidEndpointStateFault"}]

    # Deletes an Amazon Redshift event notification subscription.
    query_operation delete_event_subscription, "DeleteEventSubscription", ::AWS::Redshift::DeleteEventSubscriptionMessage, nil, return_type: Nil,
      errors: [InvalidSubscriptionStateFault, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Deletes the specified HSM client certificate.
    query_operation delete_hsm_client_certificate, "DeleteHsmClientCertificate", ::AWS::Redshift::DeleteHsmClientCertificateMessage, nil, return_type: Nil,
      errors: [HsmClientCertificateNotFoundFault, InvalidHsmClientCertificateStateFault]

    # Deletes the specified Amazon Redshift HSM configuration.
    query_operation delete_hsm_configuration, "DeleteHsmConfiguration", ::AWS::Redshift::DeleteHsmConfigurationMessage, nil, return_type: Nil,
      errors: [HsmConfigurationNotFoundFault, InvalidHsmConfigurationStateFault]

    # Deletes a zero-ETL integration or S3 event integration with Amazon
    # Redshift.
    query_operation delete_integration, "DeleteIntegration", ::AWS::Redshift::DeleteIntegrationMessage, ::AWS::Redshift::Integration,
      errors: [IntegrationConflictOperationFault, IntegrationConflictStateFault, IntegrationNotFoundFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Deletes a partner integration from a cluster. Data can still flow to
    # the cluster until the integration is deleted at the partner's website.
    query_operation delete_partner, "DeletePartner", ::AWS::Redshift::PartnerIntegrationInputMessage, ::AWS::Redshift::PartnerIntegrationOutputMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {PartnerNotFoundFault, "PartnerNotFound", "PartnerNotFoundFault"}, {UnauthorizedPartnerIntegrationFault, "UnauthorizedPartnerIntegration", "UnauthorizedPartnerIntegrationFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Deletes an Amazon Redshift Query Editor (QEV2) IAM Identity Center
    # application.
    query_operation delete_qev2_idc_application, "DeleteQev2IdcApplication", ::AWS::Redshift::DeleteQev2IdcApplicationMessage, nil, return_type: Nil,
      errors: [{DependentServiceAccessDeniedFault, "DependentServiceAccessDenied", "DependentServiceAccessDeniedFault"}, DependentServiceUnavailableFault, {Qev2IdcApplicationNotExistsFault, "Qev2IdcApplicationNotExists", "Qev2IdcApplicationNotExistsFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Deletes an Amazon Redshift IAM Identity Center application.
    query_operation delete_redshift_idc_application, "DeleteRedshiftIdcApplication", ::AWS::Redshift::DeleteRedshiftIdcApplicationMessage, nil, return_type: Nil,
      errors: [{DependentServiceAccessDeniedFault, "DependentServiceAccessDenied", "DependentServiceAccessDeniedFault"}, DependentServiceUnavailableFault, {RedshiftIdcApplicationNotExistsFault, "RedshiftIdcApplicationNotExists", "RedshiftIdcApplicationNotExistsFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Deletes the resource policy for a specified resource.
    query_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::Redshift::DeleteResourcePolicyMessage, nil, return_type: Nil,
      errors: [ResourceNotFoundFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Deletes a scheduled action.
    query_operation delete_scheduled_action, "DeleteScheduledAction", ::AWS::Redshift::DeleteScheduledActionMessage, nil, return_type: Nil,
      errors: [{ScheduledActionNotFoundFault, "ScheduledActionNotFound", "ScheduledActionNotFoundFault"}, UnauthorizedOperation]

    # Deletes the specified snapshot copy grant.
    query_operation delete_snapshot_copy_grant, "DeleteSnapshotCopyGrant", ::AWS::Redshift::DeleteSnapshotCopyGrantMessage, nil, return_type: Nil,
      errors: [InvalidSnapshotCopyGrantStateFault, SnapshotCopyGrantNotFoundFault]

    # Deletes a snapshot schedule.
    query_operation delete_snapshot_schedule, "DeleteSnapshotSchedule", ::AWS::Redshift::DeleteSnapshotScheduleMessage, nil, return_type: Nil,
      errors: [{InvalidClusterSnapshotScheduleStateFault, "InvalidClusterSnapshotScheduleState", "InvalidClusterSnapshotScheduleStateFault"}, {SnapshotScheduleNotFoundFault, "SnapshotScheduleNotFound", "SnapshotScheduleNotFoundFault"}]

    # Deletes tags from a resource. You must provide the ARN of the resource
    # from which you want to delete the tag or tags.
    query_operation delete_tags, "DeleteTags", ::AWS::Redshift::DeleteTagsMessage, nil, return_type: Nil,
      errors: [InvalidTagFault, ResourceNotFoundFault]

    # Deletes a usage limit from a cluster.
    query_operation delete_usage_limit, "DeleteUsageLimit", ::AWS::Redshift::DeleteUsageLimitMessage, nil, return_type: Nil,
      errors: [{UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}, {UsageLimitNotFoundFault, "UsageLimitNotFound", "UsageLimitNotFoundFault"}]

    # Deregisters a cluster or serverless namespace from the Amazon Web
    # Services Glue Data Catalog.
    query_operation deregister_namespace, "DeregisterNamespace", ::AWS::Redshift::DeregisterNamespaceInputMessage, ::AWS::Redshift::DeregisterNamespaceOutputMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, InvalidNamespaceFault]

    # Returns the attributes and account-level settings of your Amazon
    # Redshift account, grouped by functional area.
    query_operation describe_account_attributes, "DescribeAccountAttributes", ::AWS::Redshift::DescribeAccountAttributesMessage, ::AWS::Redshift::AccountAttributeList

    # Describes an authentication profile.
    query_operation describe_authentication_profiles, "DescribeAuthenticationProfiles", ::AWS::Redshift::DescribeAuthenticationProfilesMessage, ::AWS::Redshift::DescribeAuthenticationProfilesResponse,
      errors: [AuthenticationProfileNotFoundFault, InvalidAuthenticationProfileRequestFault]

    # Returns an array of `ClusterDbRevision` objects.
    query_operation describe_cluster_db_revisions, "DescribeClusterDbRevisions", ::AWS::Redshift::DescribeClusterDbRevisionsMessage, ::AWS::Redshift::ClusterDbRevisionsMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}]

    # Returns a list of Amazon Redshift parameter groups, including
    # parameter groups you created and the default parameter group. For each
    # parameter group, the response includes the parameter group name,
    # description, and parameter group family name. You can optionally
    # specify a name to retrieve the description of a specific parameter
    # group.
    #
    # For more information about parameters and parameter groups, go to
    # [Amazon Redshift Parameter
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-parameter-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    #
    # If you specify both tag keys and tag values in the same request,
    # Amazon Redshift returns all parameter groups that match any
    # combination of the specified keys and values. For example, if you have
    # `owner` and `environment` for tag keys, and `admin` and `test` for tag
    # values, all parameter groups that have any combination of those values
    # are returned.
    #
    # If both tag keys and values are omitted from the request, parameter
    # groups are returned regardless of whether they have tag keys or values
    # associated with them.
    query_operation describe_cluster_parameter_groups, "DescribeClusterParameterGroups", ::AWS::Redshift::DescribeClusterParameterGroupsMessage, ::AWS::Redshift::ClusterParameterGroupsMessage,
      errors: [{ClusterParameterGroupNotFoundFault, "ClusterParameterGroupNotFound", "ClusterParameterGroupNotFoundFault"}, InvalidTagFault]

    # Returns a detailed list of parameters contained within the specified
    # Amazon Redshift parameter group. For each parameter the response
    # includes information such as parameter name, description, data type,
    # value, whether the parameter value is modifiable, and so on.
    #
    # You can specify *source* filter to retrieve parameters of only
    # specific type. For example, to retrieve parameters that were modified
    # by a user action such as from ModifyClusterParameterGroup, you can
    # specify *source* equal to *user*.
    #
    # For more information about parameters and parameter groups, go to
    # [Amazon Redshift Parameter
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-parameter-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation describe_cluster_parameters, "DescribeClusterParameters", ::AWS::Redshift::DescribeClusterParametersMessage, ::AWS::Redshift::ClusterParameterGroupDetails,
      errors: [{ClusterParameterGroupNotFoundFault, "ClusterParameterGroupNotFound", "ClusterParameterGroupNotFoundFault"}]

    # Returns properties of provisioned clusters including general cluster
    # properties, cluster database properties, maintenance and backup
    # properties, and security and access properties. This operation
    # supports pagination. For more information about managing clusters, go
    # to [Amazon Redshift
    # Clusters](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    #
    # If you specify both tag keys and tag values in the same request,
    # Amazon Redshift returns all clusters that match any combination of the
    # specified keys and values. For example, if you have `owner` and
    # `environment` for tag keys, and `admin` and `test` for tag values, all
    # clusters that have any combination of those values are returned.
    #
    # If both tag keys and values are omitted from the request, clusters are
    # returned regardless of whether they have tag keys or values associated
    # with them.
    query_operation describe_clusters, "DescribeClusters", ::AWS::Redshift::DescribeClustersMessage, ::AWS::Redshift::ClustersMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, InvalidTagFault],
      traits: {response_contains_sensitive: true}

    # Returns information about Amazon Redshift security groups. If the name
    # of a security group is specified, the response will contain only
    # information about only that security group.
    #
    # For information about managing security groups, go to [Amazon Redshift
    # Cluster Security
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-security-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    #
    # If you specify both tag keys and tag values in the same request,
    # Amazon Redshift returns all security groups that match any combination
    # of the specified keys and values. For example, if you have `owner` and
    # `environment` for tag keys, and `admin` and `test` for tag values, all
    # security groups that have any combination of those values are
    # returned.
    #
    # If both tag keys and values are omitted from the request, security
    # groups are returned regardless of whether they have tag keys or values
    # associated with them.
    query_operation describe_cluster_security_groups, "DescribeClusterSecurityGroups", ::AWS::Redshift::DescribeClusterSecurityGroupsMessage, ::AWS::Redshift::ClusterSecurityGroupMessage,
      errors: [{ClusterSecurityGroupNotFoundFault, "ClusterSecurityGroupNotFound", "ClusterSecurityGroupNotFoundFault"}, InvalidTagFault]

    # Returns one or more snapshot objects, which contain metadata about
    # your cluster snapshots. By default, this operation returns information
    # about all snapshots of all clusters that are owned by your Amazon Web
    # Services account. No information is returned for snapshots owned by
    # inactive Amazon Web Services accounts.
    #
    # If you specify both tag keys and tag values in the same request,
    # Amazon Redshift returns all snapshots that match any combination of
    # the specified keys and values. For example, if you have `owner` and
    # `environment` for tag keys, and `admin` and `test` for tag values, all
    # snapshots that have any combination of those values are returned. Only
    # snapshots that you own are returned in the response; shared snapshots
    # are not returned with the tag key and tag value request parameters.
    #
    # If both tag keys and values are omitted from the request, snapshots
    # are returned regardless of whether they have tag keys or values
    # associated with them.
    query_operation describe_cluster_snapshots, "DescribeClusterSnapshots", ::AWS::Redshift::DescribeClusterSnapshotsMessage, ::AWS::Redshift::SnapshotMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {ClusterSnapshotNotFoundFault, "ClusterSnapshotNotFound", "ClusterSnapshotNotFoundFault"}, InvalidTagFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Returns one or more cluster subnet group objects, which contain
    # metadata about your cluster subnet groups. By default, this operation
    # returns information about all cluster subnet groups that are defined
    # in your Amazon Web Services account.
    #
    # If you specify both tag keys and tag values in the same request,
    # Amazon Redshift returns all subnet groups that match any combination
    # of the specified keys and values. For example, if you have `owner` and
    # `environment` for tag keys, and `admin` and `test` for tag values, all
    # subnet groups that have any combination of those values are returned.
    #
    # If both tag keys and values are omitted from the request, subnet
    # groups are returned regardless of whether they have tag keys or values
    # associated with them.
    query_operation describe_cluster_subnet_groups, "DescribeClusterSubnetGroups", ::AWS::Redshift::DescribeClusterSubnetGroupsMessage, ::AWS::Redshift::ClusterSubnetGroupMessage,
      errors: [ClusterSubnetGroupNotFoundFault, InvalidTagFault]

    # Returns a list of all the available maintenance tracks.
    query_operation describe_cluster_tracks, "DescribeClusterTracks", ::AWS::Redshift::DescribeClusterTracksMessage, ::AWS::Redshift::TrackListMessage,
      errors: [{InvalidClusterTrackFault, "InvalidClusterTrack", "InvalidClusterTrackFault"}, UnauthorizedOperation]

    # Returns descriptions of the available Amazon Redshift cluster
    # versions. You can call this operation even before creating any
    # clusters to learn more about the Amazon Redshift versions.
    #
    # For more information about managing clusters, go to [Amazon Redshift
    # Clusters](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation describe_cluster_versions, "DescribeClusterVersions", ::AWS::Redshift::DescribeClusterVersionsMessage, ::AWS::Redshift::ClusterVersionsMessage

    # Contains information about custom domain associations for a cluster.
    query_operation describe_custom_domain_associations, "DescribeCustomDomainAssociations", ::AWS::Redshift::DescribeCustomDomainAssociationsMessage, ::AWS::Redshift::CustomDomainAssociationsMessage,
      errors: [CustomDomainAssociationNotFoundFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Shows the status of any inbound or outbound datashares available in
    # the specified account.
    query_operation describe_data_shares, "DescribeDataShares", ::AWS::Redshift::DescribeDataSharesMessage, ::AWS::Redshift::DescribeDataSharesResponse,
      errors: [InvalidDataShareFault]

    # Returns a list of datashares where the account identifier being called
    # is a consumer account identifier.
    query_operation describe_data_shares_for_consumer, "DescribeDataSharesForConsumer", ::AWS::Redshift::DescribeDataSharesForConsumerMessage, ::AWS::Redshift::DescribeDataSharesForConsumerResponse,
      errors: [InvalidNamespaceFault]

    # Returns a list of datashares when the account identifier being called
    # is a producer account identifier.
    query_operation describe_data_shares_for_producer, "DescribeDataSharesForProducer", ::AWS::Redshift::DescribeDataSharesForProducerMessage, ::AWS::Redshift::DescribeDataSharesForProducerResponse,
      errors: [InvalidNamespaceFault]

    # Returns a list of parameter settings for the specified parameter group
    # family.
    #
    # For more information about parameters and parameter groups, go to
    # [Amazon Redshift Parameter
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-parameter-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation describe_default_cluster_parameters, "DescribeDefaultClusterParameters", ::AWS::Redshift::DescribeDefaultClusterParametersMessage, ::AWS::Redshift::DescribeDefaultClusterParametersResponse

    # Describes a Redshift-managed VPC endpoint.
    query_operation describe_endpoint_access, "DescribeEndpointAccess", ::AWS::Redshift::DescribeEndpointAccessMessage, ::AWS::Redshift::EndpointAccessList,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {EndpointNotFoundFault, "EndpointNotFound", "EndpointNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}]

    # Describes an endpoint authorization.
    query_operation describe_endpoint_authorization, "DescribeEndpointAuthorization", ::AWS::Redshift::DescribeEndpointAuthorizationMessage, ::AWS::Redshift::EndpointAuthorizationList,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Displays a list of event categories for all event source types, or for
    # a specified source type. For a list of the event categories and source
    # types, go to [Amazon Redshift Event
    # Notifications](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-event-notifications.html).
    query_operation describe_event_categories, "DescribeEventCategories", ::AWS::Redshift::DescribeEventCategoriesMessage, ::AWS::Redshift::EventCategoriesMessage

    # Returns events related to clusters, security groups, snapshots, and
    # parameter groups for the past 14 days. Events specific to a particular
    # cluster, security group, snapshot or parameter group can be obtained
    # by providing the name as a parameter. By default, the past hour of
    # events are returned.
    query_operation describe_events, "DescribeEvents", ::AWS::Redshift::DescribeEventsMessage, ::AWS::Redshift::EventsMessage

    # Lists descriptions of all the Amazon Redshift event notification
    # subscriptions for a customer account. If you specify a subscription
    # name, lists the description for that subscription.
    #
    # If you specify both tag keys and tag values in the same request,
    # Amazon Redshift returns all event notification subscriptions that
    # match any combination of the specified keys and values. For example,
    # if you have `owner` and `environment` for tag keys, and `admin` and
    # `test` for tag values, all subscriptions that have any combination of
    # those values are returned.
    #
    # If both tag keys and values are omitted from the request,
    # subscriptions are returned regardless of whether they have tag keys or
    # values associated with them.
    query_operation describe_event_subscriptions, "DescribeEventSubscriptions", ::AWS::Redshift::DescribeEventSubscriptionsMessage, ::AWS::Redshift::EventSubscriptionsMessage,
      errors: [InvalidTagFault, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Returns information about the specified HSM client certificate. If no
    # certificate ID is specified, returns information about all the HSM
    # certificates owned by your Amazon Web Services account.
    #
    # If you specify both tag keys and tag values in the same request,
    # Amazon Redshift returns all HSM client certificates that match any
    # combination of the specified keys and values. For example, if you have
    # `owner` and `environment` for tag keys, and `admin` and `test` for tag
    # values, all HSM client certificates that have any combination of those
    # values are returned.
    #
    # If both tag keys and values are omitted from the request, HSM client
    # certificates are returned regardless of whether they have tag keys or
    # values associated with them.
    query_operation describe_hsm_client_certificates, "DescribeHsmClientCertificates", ::AWS::Redshift::DescribeHsmClientCertificatesMessage, ::AWS::Redshift::HsmClientCertificateMessage,
      errors: [HsmClientCertificateNotFoundFault, InvalidTagFault]

    # Returns information about the specified Amazon Redshift HSM
    # configuration. If no configuration ID is specified, returns
    # information about all the HSM configurations owned by your Amazon Web
    # Services account.
    #
    # If you specify both tag keys and tag values in the same request,
    # Amazon Redshift returns all HSM connections that match any combination
    # of the specified keys and values. For example, if you have `owner` and
    # `environment` for tag keys, and `admin` and `test` for tag values, all
    # HSM connections that have any combination of those values are
    # returned.
    #
    # If both tag keys and values are omitted from the request, HSM
    # connections are returned regardless of whether they have tag keys or
    # values associated with them.
    query_operation describe_hsm_configurations, "DescribeHsmConfigurations", ::AWS::Redshift::DescribeHsmConfigurationsMessage, ::AWS::Redshift::HsmConfigurationMessage,
      errors: [HsmConfigurationNotFoundFault, InvalidTagFault]

    # Returns a list of inbound integrations.
    query_operation describe_inbound_integrations, "DescribeInboundIntegrations", ::AWS::Redshift::DescribeInboundIntegrationsMessage, ::AWS::Redshift::InboundIntegrationsMessage,
      errors: [IntegrationNotFoundFault, InvalidNamespaceFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Describes one or more zero-ETL or S3 event integrations with Amazon
    # Redshift.
    query_operation describe_integrations, "DescribeIntegrations", ::AWS::Redshift::DescribeIntegrationsMessage, ::AWS::Redshift::IntegrationsMessage,
      errors: [IntegrationNotFoundFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Describes whether information, such as queries and connection
    # attempts, is being logged for the specified Amazon Redshift cluster.
    query_operation describe_logging_status, "DescribeLoggingStatus", ::AWS::Redshift::DescribeLoggingStatusMessage, ::AWS::Redshift::LoggingStatus,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Returns properties of possible node configurations such as node type,
    # number of nodes, and disk usage for the specified action type.
    query_operation describe_node_configuration_options, "DescribeNodeConfigurationOptions", ::AWS::Redshift::DescribeNodeConfigurationOptionsMessage, ::AWS::Redshift::NodeConfigurationOptionsMessage,
      errors: [{AccessToSnapshotDeniedFault, "AccessToSnapshotDenied", "AccessToSnapshotDeniedFault"}, {ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {ClusterSnapshotNotFoundFault, "ClusterSnapshotNotFound", "ClusterSnapshotNotFoundFault"}, {InvalidClusterSnapshotStateFault, "InvalidClusterSnapshotState", "InvalidClusterSnapshotStateFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Returns a list of orderable cluster options. Before you create a new
    # cluster you can use this operation to find what options are available,
    # such as the EC2 Availability Zones (AZ) in the specific Amazon Web
    # Services Region that you can specify, and the node types you can
    # request. The node types differ by available storage, memory, CPU and
    # price. With the cost involved you might want to obtain a list of
    # cluster options in the specific region and specify values when
    # creating a cluster. For more information about managing clusters, go
    # to [Amazon Redshift
    # Clusters](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation describe_orderable_cluster_options, "DescribeOrderableClusterOptions", ::AWS::Redshift::DescribeOrderableClusterOptionsMessage, ::AWS::Redshift::OrderableClusterOptionsMessage

    # Returns information about the partner integrations defined for a
    # cluster.
    query_operation describe_partners, "DescribePartners", ::AWS::Redshift::DescribePartnersInputMessage, ::AWS::Redshift::DescribePartnersOutputMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {UnauthorizedPartnerIntegrationFault, "UnauthorizedPartnerIntegration", "UnauthorizedPartnerIntegrationFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Lists the Amazon Redshift Query Editor (QEV2) IAM Identity Center
    # applications. To retrieve additional results, use the MaxRecords and
    # Marker parameters.
    query_operation describe_qev2_idc_applications, "DescribeQev2IdcApplications", ::AWS::Redshift::DescribeQev2IdcApplicationsMessage, ::AWS::Redshift::DescribeQev2IdcApplicationsResponse,
      errors: [{DependentServiceAccessDeniedFault, "DependentServiceAccessDenied", "DependentServiceAccessDeniedFault"}, DependentServiceUnavailableFault, {Qev2IdcApplicationNotExistsFault, "Qev2IdcApplicationNotExists", "Qev2IdcApplicationNotExistsFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Lists the Amazon Redshift IAM Identity Center applications.
    query_operation describe_redshift_idc_applications, "DescribeRedshiftIdcApplications", ::AWS::Redshift::DescribeRedshiftIdcApplicationsMessage, ::AWS::Redshift::DescribeRedshiftIdcApplicationsResponse,
      errors: [{DependentServiceAccessDeniedFault, "DependentServiceAccessDenied", "DependentServiceAccessDeniedFault"}, DependentServiceUnavailableFault, {RedshiftIdcApplicationNotExistsFault, "RedshiftIdcApplicationNotExists", "RedshiftIdcApplicationNotExistsFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Returns exchange status details and associated metadata for a
    # reserved-node exchange. Statuses include such values as in progress
    # and requested.
    query_operation describe_reserved_node_exchange_status, "DescribeReservedNodeExchangeStatus", ::AWS::Redshift::DescribeReservedNodeExchangeStatusInputMessage, ::AWS::Redshift::DescribeReservedNodeExchangeStatusOutputMessage,
      errors: [{ReservedNodeExchangeNotFoundFault, "ReservedNodeExchangeNotFond", "ReservedNodeExchangeNotFoundFault"}, {ReservedNodeNotFoundFault, "ReservedNodeNotFound", "ReservedNodeNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Returns a list of the available reserved node offerings by Amazon
    # Redshift with their descriptions including the node type, the fixed
    # and recurring costs of reserving the node and duration the node will
    # be reserved for you. These descriptions help you determine which
    # reserve node offering you want to purchase. You then use the unique
    # offering ID in you call to PurchaseReservedNodeOffering to reserve one
    # or more nodes for your Amazon Redshift cluster.
    #
    # For more information about reserved node offerings, go to [Purchasing
    # Reserved
    # Nodes](https://docs.aws.amazon.com/redshift/latest/mgmt/purchase-reserved-node-instance.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation describe_reserved_node_offerings, "DescribeReservedNodeOfferings", ::AWS::Redshift::DescribeReservedNodeOfferingsMessage, ::AWS::Redshift::ReservedNodeOfferingsMessage,
      errors: [DependentServiceUnavailableFault, {ReservedNodeOfferingNotFoundFault, "ReservedNodeOfferingNotFound", "ReservedNodeOfferingNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Returns the descriptions of the reserved nodes.
    query_operation describe_reserved_nodes, "DescribeReservedNodes", ::AWS::Redshift::DescribeReservedNodesMessage, ::AWS::Redshift::ReservedNodesMessage,
      errors: [DependentServiceUnavailableFault, {ReservedNodeNotFoundFault, "ReservedNodeNotFound", "ReservedNodeNotFoundFault"}]

    # Returns information about the last resize operation for the specified
    # cluster. If no resize operation has ever been initiated for the
    # specified cluster, a `HTTP 404` error is returned. If a resize
    # operation was initiated and completed, the status of the resize
    # remains as `SUCCEEDED` until the next resize.
    #
    # A resize operation can be requested using ModifyCluster and specifying
    # a different number or type of nodes for the cluster.
    query_operation describe_resize, "DescribeResize", ::AWS::Redshift::DescribeResizeMessage, ::AWS::Redshift::ResizeProgressMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {ResizeNotFoundFault, "ResizeNotFound", "ResizeNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Describes properties of scheduled actions.
    query_operation describe_scheduled_actions, "DescribeScheduledActions", ::AWS::Redshift::DescribeScheduledActionsMessage, ::AWS::Redshift::ScheduledActionsMessage,
      errors: [{ScheduledActionNotFoundFault, "ScheduledActionNotFound", "ScheduledActionNotFoundFault"}, UnauthorizedOperation]

    # Returns a list of snapshot copy grants owned by the Amazon Web
    # Services account in the destination region.
    #
    # For more information about managing snapshot copy grants, go to
    # [Amazon Redshift Database
    # Encryption](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-db-encryption.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation describe_snapshot_copy_grants, "DescribeSnapshotCopyGrants", ::AWS::Redshift::DescribeSnapshotCopyGrantsMessage, ::AWS::Redshift::SnapshotCopyGrantMessage,
      errors: [InvalidTagFault, SnapshotCopyGrantNotFoundFault]

    # Returns a list of snapshot schedules.
    query_operation describe_snapshot_schedules, "DescribeSnapshotSchedules", ::AWS::Redshift::DescribeSnapshotSchedulesMessage, ::AWS::Redshift::DescribeSnapshotSchedulesOutputMessage

    # Returns account level backups storage size and provisional storage.
    query_operation describe_storage, "DescribeStorage", nil, ::AWS::Redshift::CustomerStorageMessage

    # Lists the status of one or more table restore requests made using the
    # RestoreTableFromClusterSnapshot API action. If you don't specify a
    # value for the `TableRestoreRequestId` parameter, then
    # `DescribeTableRestoreStatus` returns the status of all table restore
    # requests ordered by the date and time of the request in ascending
    # order. Otherwise `DescribeTableRestoreStatus` returns the status of
    # the table specified by `TableRestoreRequestId`.
    query_operation describe_table_restore_status, "DescribeTableRestoreStatus", ::AWS::Redshift::DescribeTableRestoreStatusMessage, ::AWS::Redshift::TableRestoreStatusMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, TableRestoreNotFoundFault]

    # Returns a list of tags. You can return tags from a specific resource
    # by specifying an ARN, or you can return all tags for a given type of
    # resource, such as clusters, snapshots, and so on.
    #
    # The following are limitations for `DescribeTags`:
    #
    # - You cannot specify an ARN and a resource-type value together in the
    #   same request.
    # - You cannot use the `MaxRecords` and `Marker` parameters together
    #   with the ARN parameter.
    # - The `MaxRecords` parameter can be a range from 10 to 50 results to
    #   return in a request.
    #
    # If you specify both tag keys and tag values in the same request,
    # Amazon Redshift returns all resources that match any combination of
    # the specified keys and values. For example, if you have `owner` and
    # `environment` for tag keys, and `admin` and `test` for tag values, all
    # resources that have any combination of those values are returned.
    #
    # If both tag keys and values are omitted from the request, resources
    # are returned regardless of whether they have tag keys or values
    # associated with them.
    query_operation describe_tags, "DescribeTags", ::AWS::Redshift::DescribeTagsMessage, ::AWS::Redshift::TaggedResourceListMessage,
      errors: [InvalidTagFault, ResourceNotFoundFault]

    # Shows usage limits on a cluster. Results are filtered based on the
    # combination of input usage limit identifier, cluster identifier, and
    # feature type parameters:
    #
    # - If usage limit identifier, cluster identifier, and feature type are
    #   not provided, then all usage limit objects for the current account
    #   in the current region are returned.
    # - If usage limit identifier is provided, then the corresponding usage
    #   limit object is returned.
    # - If cluster identifier is provided, then all usage limit objects for
    #   the specified cluster are returned.
    # - If cluster identifier and feature type are provided, then all usage
    #   limit objects for the combination of cluster and feature are
    #   returned.
    query_operation describe_usage_limits, "DescribeUsageLimits", ::AWS::Redshift::DescribeUsageLimitsMessage, ::AWS::Redshift::UsageLimitList,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Stops logging information, such as queries and connection attempts,
    # for the specified Amazon Redshift cluster.
    query_operation disable_logging, "DisableLogging", ::AWS::Redshift::DisableLoggingMessage, ::AWS::Redshift::LoggingStatus,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Disables the automatic copying of snapshots from one region to another
    # region for a specified cluster.
    #
    # If your cluster and its snapshots are encrypted using an encrypted
    # symmetric key from Key Management Service, use DeleteSnapshotCopyGrant
    # to delete the grant that grants Amazon Redshift permission to the key
    # in the destination region.
    query_operation disable_snapshot_copy, "DisableSnapshotCopy", ::AWS::Redshift::DisableSnapshotCopyMessage, ::AWS::Redshift::DisableSnapshotCopyResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, SnapshotCopyAlreadyDisabledFault, UnauthorizedOperation, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}],
      traits: {response_contains_sensitive: true}

    # From a datashare consumer account, remove association for the
    # specified datashare.
    query_operation disassociate_data_share_consumer, "DisassociateDataShareConsumer", ::AWS::Redshift::DisassociateDataShareConsumerMessage, ::AWS::Redshift::DataShare,
      errors: [InvalidDataShareFault, InvalidNamespaceFault]

    # Starts logging information, such as queries and connection attempts,
    # for the specified Amazon Redshift cluster.
    query_operation enable_logging, "EnableLogging", ::AWS::Redshift::EnableLoggingMessage, ::AWS::Redshift::LoggingStatus,
      errors: [BucketNotFoundFault, {ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, InsufficientS3BucketPolicyFault, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, InvalidS3BucketNameFault, InvalidS3KeyPrefixFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Enables the automatic copy of snapshots from one region to another
    # region for a specified cluster.
    query_operation enable_snapshot_copy, "EnableSnapshotCopy", ::AWS::Redshift::EnableSnapshotCopyMessage, ::AWS::Redshift::EnableSnapshotCopyResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, CopyToRegionDisabledFault, DependentServiceRequestThrottlingFault, IncompatibleOrderableOptions, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, InvalidRetentionPeriodFault, LimitExceededFault, SnapshotCopyAlreadyEnabledFault, SnapshotCopyGrantNotFoundFault, UnauthorizedOperation, UnknownSnapshotCopyRegionFault],
      traits: {response_contains_sensitive: true}

    # Fails over the primary compute unit of the specified Multi-AZ cluster
    # to another Availability Zone.
    query_operation failover_primary_compute, "FailoverPrimaryCompute", ::AWS::Redshift::FailoverPrimaryComputeInputMessage, ::AWS::Redshift::FailoverPrimaryComputeResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, UnauthorizedOperation, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}],
      traits: {response_contains_sensitive: true}

    # Returns a database user name and temporary password with temporary
    # authorization to log on to an Amazon Redshift database. The action
    # returns the database user name prefixed with `IAM:` if `AutoCreate` is
    # `False` or `IAMA:` if `AutoCreate` is `True`. You can optionally
    # specify one or more database user groups that the user will join at
    # log on. By default, the temporary credentials expire in 900 seconds.
    # You can optionally specify a duration between 900 seconds (15 minutes)
    # and 3600 seconds (60 minutes). For more information, see [Using IAM
    # Authentication to Generate Database User
    # Credentials](https://docs.aws.amazon.com/redshift/latest/mgmt/generating-user-credentials.html)
    # in the Amazon Redshift Cluster Management Guide.
    #
    # The Identity and Access Management (IAM) user or role that runs
    # GetClusterCredentials must have an IAM policy attached that allows
    # access to all necessary actions and resources. For more information
    # about permissions, see [Resource Policies for
    # GetClusterCredentials](https://docs.aws.amazon.com/redshift/latest/mgmt/redshift-iam-access-control-identity-based.html#redshift-policy-resources.getclustercredentials-resources)
    # in the Amazon Redshift Cluster Management Guide.
    #
    # If the `DbGroups` parameter is specified, the IAM policy must allow
    # the `redshift:JoinGroup` action with access to the listed `dbgroups`.
    #
    # In addition, if the `AutoCreate` parameter is set to `True`, then the
    # policy must include the `redshift:CreateClusterUser` permission.
    #
    # If the `DbName` parameter is specified, the IAM policy must allow
    # access to the resource `dbname` for the specified database name.
    query_operation get_cluster_credentials, "GetClusterCredentials", ::AWS::Redshift::GetClusterCredentialsMessage, ::AWS::Redshift::ClusterCredentials,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}],
      traits: {response_contains_sensitive: true}

    # Returns a database user name and temporary password with temporary
    # authorization to log in to an Amazon Redshift database. The database
    # user is mapped 1:1 to the source Identity and Access Management (IAM)
    # identity. For more information about IAM identities, see [IAM
    # Identities (users, user groups, and
    # roles)](https://docs.aws.amazon.com/IAM/latest/UserGuide/id.html) in
    # the Amazon Web Services Identity and Access Management User Guide.
    #
    # The Identity and Access Management (IAM) identity that runs this
    # operation must have an IAM policy attached that allows access to all
    # necessary actions and resources. For more information about
    # permissions, see [Using identity-based policies (IAM
    # policies)](https://docs.aws.amazon.com/redshift/latest/mgmt/redshift-iam-access-control-identity-based.html)
    # in the Amazon Redshift Cluster Management Guide.
    query_operation get_cluster_credentials_with_iam, "GetClusterCredentialsWithIAM", ::AWS::Redshift::GetClusterCredentialsWithIAMMessage, ::AWS::Redshift::ClusterExtendedCredentials,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}],
      traits: {response_contains_sensitive: true}

    # Generates an encrypted authentication token that propagates the
    # caller's Amazon Web Services IAM Identity Center identity to Amazon
    # Redshift clusters. This API extracts the Amazon Web Services IAM
    # Identity Center identity from enhanced credentials and creates a
    # secure token that Amazon Redshift drivers can use for authentication.
    #
    # The token is encrypted using Key Management Service (KMS) and can only
    # be decrypted by the specified Amazon Redshift clusters. The token
    # contains the caller's Amazon Web Services IAM Identity Center identity
    # information and is valid for a limited time period.
    #
    # This API is exclusively for use with Amazon Web Services IAM Identity
    # Center enhanced credentials. If the caller is not using enhanced
    # credentials with embedded Amazon Web Services IAM Identity Center
    # identity, the API will return an error.
    query_operation get_identity_center_auth_token, "GetIdentityCenterAuthToken", ::AWS::Redshift::GetIdentityCenterAuthTokenRequest, ::AWS::Redshift::GetIdentityCenterAuthTokenResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {RedshiftInvalidParameterFault, "RedshiftInvalidParameter", "RedshiftInvalidParameterFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}],
      traits: {response_contains_sensitive: true}

    # Gets the configuration options for the reserved-node exchange. These
    # options include information about the source reserved node and target
    # reserved node offering. Details include the node type, the price, the
    # node count, and the offering type.
    query_operation get_reserved_node_exchange_configuration_options, "GetReservedNodeExchangeConfigurationOptions", ::AWS::Redshift::GetReservedNodeExchangeConfigurationOptionsInputMessage, ::AWS::Redshift::GetReservedNodeExchangeConfigurationOptionsOutputMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {ClusterSnapshotNotFoundFault, "ClusterSnapshotNotFound", "ClusterSnapshotNotFoundFault"}, DependentServiceUnavailableFault, {InvalidReservedNodeStateFault, "InvalidReservedNodeState", "InvalidReservedNodeStateFault"}, {ReservedNodeAlreadyMigratedFault, "ReservedNodeAlreadyMigrated", "ReservedNodeAlreadyMigratedFault"}, {ReservedNodeNotFoundFault, "ReservedNodeNotFound", "ReservedNodeNotFoundFault"}, {ReservedNodeOfferingNotFoundFault, "ReservedNodeOfferingNotFound", "ReservedNodeOfferingNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Returns an array of DC2 ReservedNodeOfferings that matches the payment
    # type, term, and usage price of the given DC1 reserved node.
    query_operation get_reserved_node_exchange_offerings, "GetReservedNodeExchangeOfferings", ::AWS::Redshift::GetReservedNodeExchangeOfferingsInputMessage, ::AWS::Redshift::GetReservedNodeExchangeOfferingsOutputMessage,
      errors: [DependentServiceUnavailableFault, {InvalidReservedNodeStateFault, "InvalidReservedNodeState", "InvalidReservedNodeStateFault"}, {ReservedNodeAlreadyMigratedFault, "ReservedNodeAlreadyMigrated", "ReservedNodeAlreadyMigratedFault"}, {ReservedNodeNotFoundFault, "ReservedNodeNotFound", "ReservedNodeNotFoundFault"}, {ReservedNodeOfferingNotFoundFault, "ReservedNodeOfferingNotFound", "ReservedNodeOfferingNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Get the resource policy for a specified resource.
    query_operation get_resource_policy, "GetResourcePolicy", ::AWS::Redshift::GetResourcePolicyMessage, ::AWS::Redshift::GetResourcePolicyResponse,
      errors: [InvalidPolicyFault, ResourceNotFoundFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # List the Amazon Redshift Advisor recommendations for one or multiple
    # Amazon Redshift clusters in an Amazon Web Services account.
    query_operation list_recommendations, "ListRecommendations", ::AWS::Redshift::ListRecommendationsMessage, ::AWS::Redshift::ListRecommendationsResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Modifies the account-level settings for Amazon Redshift in the current
    # Amazon Web Services Region. Account-level settings are the default for
    # provisioned clusters and Redshift Serverless namespaces in the Region
    # that don't override them.
    query_operation modify_account_attributes, "ModifyAccountAttributes", ::AWS::Redshift::ModifyAccountAttributesMessage, ::AWS::Redshift::ModifyAccountAttributesResponse,
      errors: [UnauthorizedOperation, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # This operation is retired. Calling this operation does not change AQUA
    # configuration. Amazon Redshift automatically determines whether to use
    # AQUA (Advanced Query Accelerator).
    query_operation modify_aqua_configuration, "ModifyAquaConfiguration", ::AWS::Redshift::ModifyAquaInputMessage, ::AWS::Redshift::ModifyAquaOutputMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Modifies an authentication profile.
    query_operation modify_authentication_profile, "ModifyAuthenticationProfile", ::AWS::Redshift::ModifyAuthenticationProfileMessage, ::AWS::Redshift::ModifyAuthenticationProfileResponse,
      errors: [AuthenticationProfileNotFoundFault, AuthenticationProfileQuotaExceededFault, InvalidAuthenticationProfileRequestFault]

    # Modifies the settings for a cluster.
    #
    # You can also change node type and the number of nodes to scale up or
    # down the cluster. When resizing a cluster, you must specify both the
    # number of nodes and the node type even if one of the parameters does
    # not change.
    #
    # You can add another security or parameter group, or change the admin
    # user password. Resetting a cluster password or modifying the security
    # groups associated with a cluster do not need a reboot. However,
    # modifying a parameter group requires a reboot for parameters to take
    # effect. For more information about managing clusters, go to [Amazon
    # Redshift
    # Clusters](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    #
    # VPC Block Public Access (BPA) enables you to block resources in VPCs
    # and subnets that you own in a Region from reaching or being reached
    # from the internet through internet gateways and egress-only internet
    # gateways. If a subnet group for a provisioned cluster is in an account
    # with VPC BPA turned on, the following capabilities are blocked:
    #
    # - Creating a public cluster
    # - Restoring a public cluster
    # - Modifying a private cluster to be public
    # - Adding a subnet with VPC BPA turned on to the subnet group when
    #   there's at least one public cluster within the group
    #
    # For more information about VPC BPA, see [Block public access to VPCs
    # and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/security-vpc-bpa.html)
    # in the *Amazon VPC User Guide*.
    query_operation modify_cluster, "ModifyCluster", ::AWS::Redshift::ModifyClusterMessage, ::AWS::Redshift::ModifyClusterResponse,
      errors: [{ClusterAlreadyExistsFault, "ClusterAlreadyExists", "ClusterAlreadyExistsFault"}, {ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {ClusterParameterGroupNotFoundFault, "ClusterParameterGroupNotFound", "ClusterParameterGroupNotFoundFault"}, {ClusterSecurityGroupNotFoundFault, "ClusterSecurityGroupNotFound", "ClusterSecurityGroupNotFoundFault"}, CustomCnameAssociationFault, DependentServiceRequestThrottlingFault, HsmClientCertificateNotFoundFault, HsmConfigurationNotFoundFault, {InsufficientClusterCapacityFault, "InsufficientClusterCapacity", "InsufficientClusterCapacityFault"}, {InvalidClusterSecurityGroupStateFault, "InvalidClusterSecurityGroupState", "InvalidClusterSecurityGroupStateFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {InvalidClusterTrackFault, "InvalidClusterTrack", "InvalidClusterTrackFault"}, InvalidElasticIpFault, InvalidRetentionPeriodFault, Ipv6CidrBlockNotFoundFault, LimitExceededFault, {NumberOfNodesPerClusterLimitExceededFault, "NumberOfNodesPerClusterLimitExceeded", "NumberOfNodesPerClusterLimitExceededFault"}, {NumberOfNodesQuotaExceededFault, "NumberOfNodesQuotaExceeded", "NumberOfNodesQuotaExceededFault"}, {TableLimitExceededFault, "TableLimitExceeded", "TableLimitExceededFault"}, UnauthorizedOperation, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}, UnsupportedOptionFault],
      traits: {response_contains_sensitive: true}

    # Modifies the database revision of a cluster. The database revision is
    # a unique revision of the database running in a cluster.
    query_operation modify_cluster_db_revision, "ModifyClusterDbRevision", ::AWS::Redshift::ModifyClusterDbRevisionMessage, ::AWS::Redshift::ModifyClusterDbRevisionResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {ClusterOnLatestRevisionFault, "ClusterOnLatestRevision", "ClusterOnLatestRevisionFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}],
      traits: {response_contains_sensitive: true}

    # Modifies the list of Identity and Access Management (IAM) roles that
    # can be used by the cluster to access other Amazon Web Services
    # services.
    #
    # The maximum number of IAM roles that you can associate is subject to a
    # quota. For more information, go to [Quotas and
    # limits](https://docs.aws.amazon.com/redshift/latest/mgmt/amazon-redshift-limits.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation modify_cluster_iam_roles, "ModifyClusterIamRoles", ::AWS::Redshift::ModifyClusterIamRolesMessage, ::AWS::Redshift::ModifyClusterIamRolesResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}],
      traits: {response_contains_sensitive: true}

    # Modifies the maintenance settings of a cluster.
    query_operation modify_cluster_maintenance, "ModifyClusterMaintenance", ::AWS::Redshift::ModifyClusterMaintenanceMessage, ::AWS::Redshift::ModifyClusterMaintenanceResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}],
      traits: {response_contains_sensitive: true}

    # Modifies the parameters of a parameter group. For the parameters
    # parameter, it can't contain ASCII characters.
    #
    # For more information about parameters and parameter groups, go to
    # [Amazon Redshift Parameter
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-parameter-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation modify_cluster_parameter_group, "ModifyClusterParameterGroup", ::AWS::Redshift::ModifyClusterParameterGroupMessage, ::AWS::Redshift::ClusterParameterGroupNameMessage,
      errors: [{ClusterParameterGroupNotFoundFault, "ClusterParameterGroupNotFound", "ClusterParameterGroupNotFoundFault"}, {InvalidClusterParameterGroupStateFault, "InvalidClusterParameterGroupState", "InvalidClusterParameterGroupStateFault"}]

    # Modifies the settings for a snapshot.
    #
    # This exanmple modifies the manual retention period setting for a
    # cluster snapshot.
    query_operation modify_cluster_snapshot, "ModifyClusterSnapshot", ::AWS::Redshift::ModifyClusterSnapshotMessage, ::AWS::Redshift::ModifyClusterSnapshotResponse,
      errors: [{ClusterSnapshotNotFoundFault, "ClusterSnapshotNotFound", "ClusterSnapshotNotFoundFault"}, {InvalidClusterSnapshotStateFault, "InvalidClusterSnapshotState", "InvalidClusterSnapshotStateFault"}, InvalidRetentionPeriodFault]

    # Modifies a snapshot schedule for a cluster.
    query_operation modify_cluster_snapshot_schedule, "ModifyClusterSnapshotSchedule", ::AWS::Redshift::ModifyClusterSnapshotScheduleMessage, nil, return_type: Nil,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterSnapshotScheduleStateFault, "InvalidClusterSnapshotScheduleState", "InvalidClusterSnapshotScheduleStateFault"}, {SnapshotScheduleNotFoundFault, "SnapshotScheduleNotFound", "SnapshotScheduleNotFoundFault"}]

    # Modifies a cluster subnet group to include the specified list of VPC
    # subnets. The operation replaces the existing list of subnets with the
    # new list of subnets.
    #
    # VPC Block Public Access (BPA) enables you to block resources in VPCs
    # and subnets that you own in a Region from reaching or being reached
    # from the internet through internet gateways and egress-only internet
    # gateways. If a subnet group for a provisioned cluster is in an account
    # with VPC BPA turned on, the following capabilities are blocked:
    #
    # - Creating a public cluster
    # - Restoring a public cluster
    # - Modifying a private cluster to be public
    # - Adding a subnet with VPC BPA turned on to the subnet group when
    #   there's at least one public cluster within the group
    #
    # For more information about VPC BPA, see [Block public access to VPCs
    # and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/security-vpc-bpa.html)
    # in the *Amazon VPC User Guide*.
    query_operation modify_cluster_subnet_group, "ModifyClusterSubnetGroup", ::AWS::Redshift::ModifyClusterSubnetGroupMessage, ::AWS::Redshift::ModifyClusterSubnetGroupResponse,
      errors: [ClusterSubnetGroupNotFoundFault, ClusterSubnetQuotaExceededFault, DependentServiceRequestThrottlingFault, InvalidSubnet, SubnetAlreadyInUse, UnauthorizedOperation]

    # Contains information for changing a custom domain association.
    query_operation modify_custom_domain_association, "ModifyCustomDomainAssociation", ::AWS::Redshift::ModifyCustomDomainAssociationMessage, ::AWS::Redshift::ModifyCustomDomainAssociationResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, CustomCnameAssociationFault, CustomDomainAssociationNotFoundFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Modifies a Redshift-managed VPC endpoint.
    query_operation modify_endpoint_access, "ModifyEndpointAccess", ::AWS::Redshift::ModifyEndpointAccessMessage, ::AWS::Redshift::EndpointAccess,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {EndpointNotFoundFault, "EndpointNotFound", "EndpointNotFoundFault"}, {InvalidClusterSecurityGroupStateFault, "InvalidClusterSecurityGroupState", "InvalidClusterSecurityGroupStateFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {InvalidEndpointStateFault, "InvalidEndpointState", "InvalidEndpointStateFault"}, UnauthorizedOperation]

    # Modifies an existing Amazon Redshift event notification subscription.
    query_operation modify_event_subscription, "ModifyEventSubscription", ::AWS::Redshift::ModifyEventSubscriptionMessage, ::AWS::Redshift::ModifyEventSubscriptionResponse,
      errors: [InvalidSubscriptionStateFault, {SNSInvalidTopicFault, "SNSInvalidTopic", "SNSInvalidTopicFault"}, {SNSNoAuthorizationFault, "SNSNoAuthorization", "SNSNoAuthorizationFault"}, {SNSTopicArnNotFoundFault, "SNSTopicArnNotFound", "SNSTopicArnNotFoundFault"}, {SourceNotFoundFault, "SourceNotFound", "SourceNotFoundFault"}, {SubscriptionCategoryNotFoundFault, "SubscriptionCategoryNotFound", "SubscriptionCategoryNotFoundFault"}, {SubscriptionEventIdNotFoundFault, "SubscriptionEventIdNotFound", "SubscriptionEventIdNotFoundFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}, {SubscriptionSeverityNotFoundFault, "SubscriptionSeverityNotFound", "SubscriptionSeverityNotFoundFault"}]

    # Modifies a zero-ETL integration or S3 event integration with Amazon
    # Redshift.
    query_operation modify_integration, "ModifyIntegration", ::AWS::Redshift::ModifyIntegrationMessage, ::AWS::Redshift::Integration,
      errors: [IntegrationAlreadyExistsFault, IntegrationConflictOperationFault, IntegrationConflictStateFault, IntegrationNotFoundFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Modifies the lakehouse configuration for a cluster. This operation
    # allows you to manage Amazon Redshift federated permissions and Amazon
    # Web Services IAM Identity Center trusted identity propagation.
    query_operation modify_lakehouse_configuration, "ModifyLakehouseConfiguration", ::AWS::Redshift::ModifyLakehouseConfigurationMessage, ::AWS::Redshift::LakehouseConfiguration,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {DependentServiceAccessDeniedFault, "DependentServiceAccessDenied", "DependentServiceAccessDeniedFault"}, DependentServiceUnavailableFault, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {RedshiftIdcApplicationNotExistsFault, "RedshiftIdcApplicationNotExists", "RedshiftIdcApplicationNotExistsFault"}, UnauthorizedOperation, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Modifies an Amazon Redshift Query Editor (QEV2) IAM Identity Center
    # application.
    query_operation modify_qev2_idc_application, "ModifyQev2IdcApplication", ::AWS::Redshift::ModifyQev2IdcApplicationMessage, ::AWS::Redshift::ModifyQev2IdcApplicationResponse,
      errors: [{DependentServiceAccessDeniedFault, "DependentServiceAccessDenied", "DependentServiceAccessDeniedFault"}, DependentServiceUnavailableFault, {Qev2IdcApplicationNotExistsFault, "Qev2IdcApplicationNotExists", "Qev2IdcApplicationNotExistsFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Changes an existing Amazon Redshift IAM Identity Center application.
    query_operation modify_redshift_idc_application, "ModifyRedshiftIdcApplication", ::AWS::Redshift::ModifyRedshiftIdcApplicationMessage, ::AWS::Redshift::ModifyRedshiftIdcApplicationResponse,
      errors: [{DependentServiceAccessDeniedFault, "DependentServiceAccessDenied", "DependentServiceAccessDeniedFault"}, DependentServiceUnavailableFault, {RedshiftIdcApplicationNotExistsFault, "RedshiftIdcApplicationNotExists", "RedshiftIdcApplicationNotExistsFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Modifies a scheduled action.
    query_operation modify_scheduled_action, "ModifyScheduledAction", ::AWS::Redshift::ModifyScheduledActionMessage, ::AWS::Redshift::ScheduledAction,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidScheduledActionFault, "InvalidScheduledAction", "InvalidScheduledActionFault"}, {InvalidScheduleFault, "InvalidSchedule", "InvalidScheduleFault"}, {ScheduledActionNotFoundFault, "ScheduledActionNotFound", "ScheduledActionNotFoundFault"}, {ScheduledActionTypeUnsupportedFault, "ScheduledActionTypeUnsupported", "ScheduledActionTypeUnsupportedFault"}, UnauthorizedOperation, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Modifies the number of days to retain snapshots in the destination
    # Amazon Web Services Region after they are copied from the source
    # Amazon Web Services Region. By default, this operation only changes
    # the retention period of copied automated snapshots. The retention
    # periods for both new and existing copied automated snapshots are
    # updated with the new retention period. You can set the manual option
    # to change only the retention periods of copied manual snapshots. If
    # you set this option, only newly copied manual snapshots have the new
    # retention period.
    query_operation modify_snapshot_copy_retention_period, "ModifySnapshotCopyRetentionPeriod", ::AWS::Redshift::ModifySnapshotCopyRetentionPeriodMessage, ::AWS::Redshift::ModifySnapshotCopyRetentionPeriodResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, InvalidRetentionPeriodFault, SnapshotCopyDisabledFault, UnauthorizedOperation],
      traits: {response_contains_sensitive: true}

    # Modifies a snapshot schedule. Any schedule associated with a cluster
    # is modified asynchronously.
    query_operation modify_snapshot_schedule, "ModifySnapshotSchedule", ::AWS::Redshift::ModifySnapshotScheduleMessage, ::AWS::Redshift::SnapshotSchedule,
      errors: [{InvalidScheduleFault, "InvalidSchedule", "InvalidScheduleFault"}, {SnapshotScheduleNotFoundFault, "SnapshotScheduleNotFound", "SnapshotScheduleNotFoundFault"}, {SnapshotScheduleUpdateInProgressFault, "SnapshotScheduleUpdateInProgress", "SnapshotScheduleUpdateInProgressFault"}]

    # Modifies a usage limit in a cluster. You can't modify the feature type
    # or period of a usage limit.
    query_operation modify_usage_limit, "ModifyUsageLimit", ::AWS::Redshift::ModifyUsageLimitMessage, ::AWS::Redshift::UsageLimit,
      errors: [{InvalidUsageLimitFault, "InvalidUsageLimit", "InvalidUsageLimitFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}, {UsageLimitNotFoundFault, "UsageLimitNotFound", "UsageLimitNotFoundFault"}]

    # Pauses a cluster.
    query_operation pause_cluster, "PauseCluster", ::AWS::Redshift::PauseClusterMessage, ::AWS::Redshift::PauseClusterResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}],
      traits: {response_contains_sensitive: true}

    # Allows you to purchase reserved nodes. Amazon Redshift offers a
    # predefined set of reserved node offerings. You can purchase one or
    # more of the offerings. You can call the DescribeReservedNodeOfferings
    # API to obtain the available reserved node offerings. You can call this
    # API by providing a specific reserved node offering and the number of
    # nodes you want to reserve.
    #
    # For more information about reserved node offerings, go to [Purchasing
    # Reserved
    # Nodes](https://docs.aws.amazon.com/redshift/latest/mgmt/purchase-reserved-node-instance.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation purchase_reserved_node_offering, "PurchaseReservedNodeOffering", ::AWS::Redshift::PurchaseReservedNodeOfferingMessage, ::AWS::Redshift::PurchaseReservedNodeOfferingResponse,
      errors: [{ReservedNodeAlreadyExistsFault, "ReservedNodeAlreadyExists", "ReservedNodeAlreadyExistsFault"}, {ReservedNodeOfferingNotFoundFault, "ReservedNodeOfferingNotFound", "ReservedNodeOfferingNotFoundFault"}, {ReservedNodeQuotaExceededFault, "ReservedNodeQuotaExceeded", "ReservedNodeQuotaExceededFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Updates the resource policy for a specified resource.
    query_operation put_resource_policy, "PutResourcePolicy", ::AWS::Redshift::PutResourcePolicyMessage, ::AWS::Redshift::PutResourcePolicyResponse,
      errors: [ConflictPolicyUpdateFault, InvalidPolicyFault, ResourceNotFoundFault, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Reboots a cluster. This action is taken as soon as possible. It
    # results in a momentary outage to the cluster, during which the cluster
    # status is set to `rebooting`. A cluster event is created when the
    # reboot is completed. Any pending cluster modifications (see
    # ModifyCluster) are applied at this reboot. For more information about
    # managing clusters, go to [Amazon Redshift
    # Clusters](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-clusters.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation reboot_cluster, "RebootCluster", ::AWS::Redshift::RebootClusterMessage, ::AWS::Redshift::RebootClusterResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}],
      traits: {response_contains_sensitive: true}

    # Registers a cluster or serverless namespace to the Amazon Web Services
    # Glue Data Catalog.
    query_operation register_namespace, "RegisterNamespace", ::AWS::Redshift::RegisterNamespaceInputMessage, ::AWS::Redshift::RegisterNamespaceOutputMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, InvalidNamespaceFault]

    # From a datashare consumer account, rejects the specified datashare.
    query_operation reject_data_share, "RejectDataShare", ::AWS::Redshift::RejectDataShareMessage, ::AWS::Redshift::DataShare,
      errors: [InvalidDataShareFault]

    # Sets one or more parameters of the specified parameter group to their
    # default values and sets the source values of the parameters to
    # "engine-default". To reset the entire parameter group specify the
    # *ResetAllParameters* parameter. For parameter changes to take effect
    # you must reboot any associated clusters.
    query_operation reset_cluster_parameter_group, "ResetClusterParameterGroup", ::AWS::Redshift::ResetClusterParameterGroupMessage, ::AWS::Redshift::ClusterParameterGroupNameMessage,
      errors: [{ClusterParameterGroupNotFoundFault, "ClusterParameterGroupNotFound", "ClusterParameterGroupNotFoundFault"}, {InvalidClusterParameterGroupStateFault, "InvalidClusterParameterGroupState", "InvalidClusterParameterGroupStateFault"}]

    # Changes the size of the cluster. You can change the cluster's type, or
    # change the number or type of nodes. The default behavior is to use the
    # elastic resize method. With an elastic resize, your cluster is
    # available for read and write operations more quickly than with the
    # classic resize method.
    #
    # Elastic resize operations have the following restrictions:
    #
    # - You can only resize clusters of the following types: dc2.large
    # - dc2.8xlarge
    # - rg.large
    # - rg.xlarge
    # - rg.4xlarge
    # - rg.12xlarge
    # - ra3.large
    # - ra3.xlplus
    # - ra3.4xlarge
    # - ra3.16xlarge
    #
    # The type of nodes that you add must match the node type for the
    # cluster.
    query_operation resize_cluster, "ResizeCluster", ::AWS::Redshift::ResizeClusterMessage, ::AWS::Redshift::ResizeClusterResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, DependentServiceUnavailableFault, {InsufficientClusterCapacityFault, "InsufficientClusterCapacity", "InsufficientClusterCapacityFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {InvalidReservedNodeStateFault, "InvalidReservedNodeState", "InvalidReservedNodeStateFault"}, LimitExceededFault, {NumberOfNodesPerClusterLimitExceededFault, "NumberOfNodesPerClusterLimitExceeded", "NumberOfNodesPerClusterLimitExceededFault"}, {NumberOfNodesQuotaExceededFault, "NumberOfNodesQuotaExceeded", "NumberOfNodesQuotaExceededFault"}, {ReservedNodeAlreadyExistsFault, "ReservedNodeAlreadyExists", "ReservedNodeAlreadyExistsFault"}, {ReservedNodeAlreadyMigratedFault, "ReservedNodeAlreadyMigrated", "ReservedNodeAlreadyMigratedFault"}, {ReservedNodeNotFoundFault, "ReservedNodeNotFound", "ReservedNodeNotFoundFault"}, {ReservedNodeOfferingNotFoundFault, "ReservedNodeOfferingNotFound", "ReservedNodeOfferingNotFoundFault"}, UnauthorizedOperation, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}, UnsupportedOptionFault],
      traits: {response_contains_sensitive: true}

    # Creates a new cluster from a snapshot. By default, Amazon Redshift
    # creates the resulting cluster with the same configuration as the
    # original cluster from which the snapshot was created, except that the
    # new cluster is created with the default cluster security and parameter
    # groups. After Amazon Redshift creates the cluster, you can use the
    # ModifyCluster API to associate a different security group and
    # different parameter group with the restored cluster. If you are using
    # a DS node type, you can also choose to change to another DS node type
    # of the same size during restore.
    #
    # If you restore a cluster into a VPC, you must provide a cluster subnet
    # group where you want the cluster restored.
    #
    # VPC Block Public Access (BPA) enables you to block resources in VPCs
    # and subnets that you own in a Region from reaching or being reached
    # from the internet through internet gateways and egress-only internet
    # gateways. If a subnet group for a provisioned cluster is in an account
    # with VPC BPA turned on, the following capabilities are blocked:
    #
    # - Creating a public cluster
    # - Restoring a public cluster
    # - Modifying a private cluster to be public
    # - Adding a subnet with VPC BPA turned on to the subnet group when
    #   there's at least one public cluster within the group
    #
    # For more information about VPC BPA, see [Block public access to VPCs
    # and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/security-vpc-bpa.html)
    # in the *Amazon VPC User Guide*.
    #
    # For more information about working with snapshots, go to [Amazon
    # Redshift
    # Snapshots](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-snapshots.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation restore_from_cluster_snapshot, "RestoreFromClusterSnapshot", ::AWS::Redshift::RestoreFromClusterSnapshotMessage, ::AWS::Redshift::RestoreFromClusterSnapshotResponse,
      errors: [{AccessToSnapshotDeniedFault, "AccessToSnapshotDenied", "AccessToSnapshotDeniedFault"}, {ClusterAlreadyExistsFault, "ClusterAlreadyExists", "ClusterAlreadyExistsFault"}, {ClusterParameterGroupNotFoundFault, "ClusterParameterGroupNotFound", "ClusterParameterGroupNotFoundFault"}, {ClusterQuotaExceededFault, "ClusterQuotaExceeded", "ClusterQuotaExceededFault"}, {ClusterSecurityGroupNotFoundFault, "ClusterSecurityGroupNotFound", "ClusterSecurityGroupNotFoundFault"}, {ClusterSnapshotNotFoundFault, "ClusterSnapshotNotFound", "ClusterSnapshotNotFoundFault"}, ClusterSubnetGroupNotFoundFault, {DependentServiceAccessDeniedFault, "DependentServiceAccessDenied", "DependentServiceAccessDeniedFault"}, DependentServiceRequestThrottlingFault, DependentServiceUnavailableFault, HsmClientCertificateNotFoundFault, HsmConfigurationNotFoundFault, {InsufficientClusterCapacityFault, "InsufficientClusterCapacity", "InsufficientClusterCapacityFault"}, {InvalidClusterSnapshotStateFault, "InvalidClusterSnapshotState", "InvalidClusterSnapshotStateFault"}, InvalidClusterSubnetGroupStateFault, {InvalidClusterTrackFault, "InvalidClusterTrack", "InvalidClusterTrackFault"}, InvalidElasticIpFault, {InvalidReservedNodeStateFault, "InvalidReservedNodeState", "InvalidReservedNodeStateFault"}, {InvalidRestoreFault, "InvalidRestore", "InvalidRestoreFault"}, InvalidSubnet, InvalidTagFault, InvalidVPCNetworkStateFault, Ipv6CidrBlockNotFoundFault, LimitExceededFault, {NumberOfNodesPerClusterLimitExceededFault, "NumberOfNodesPerClusterLimitExceeded", "NumberOfNodesPerClusterLimitExceededFault"}, {NumberOfNodesQuotaExceededFault, "NumberOfNodesQuotaExceeded", "NumberOfNodesQuotaExceededFault"}, {RedshiftIdcApplicationNotExistsFault, "RedshiftIdcApplicationNotExists", "RedshiftIdcApplicationNotExistsFault"}, {ReservedNodeAlreadyExistsFault, "ReservedNodeAlreadyExists", "ReservedNodeAlreadyExistsFault"}, {ReservedNodeAlreadyMigratedFault, "ReservedNodeAlreadyMigrated", "ReservedNodeAlreadyMigratedFault"}, {ReservedNodeNotFoundFault, "ReservedNodeNotFound", "ReservedNodeNotFoundFault"}, {ReservedNodeOfferingNotFoundFault, "ReservedNodeOfferingNotFound", "ReservedNodeOfferingNotFoundFault"}, {SnapshotScheduleNotFoundFault, "SnapshotScheduleNotFound", "SnapshotScheduleNotFoundFault"}, TagLimitExceededFault, UnauthorizedOperation, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}],
      traits: {response_contains_sensitive: true}

    # Creates a new table from a table in an Amazon Redshift cluster
    # snapshot. You must create the new table within the Amazon Redshift
    # cluster that the snapshot was taken from.
    #
    # You cannot use `RestoreTableFromClusterSnapshot` to restore a table
    # with the same name as an existing table in an Amazon Redshift cluster.
    # That is, you cannot overwrite an existing table in a cluster with a
    # restored table. If you want to replace your original table with a new,
    # restored table, then rename or drop your original table before you
    # call `RestoreTableFromClusterSnapshot`. When you have renamed your
    # original table, then you can pass the original name of the table as
    # the `NewTableName` parameter value in the call to
    # `RestoreTableFromClusterSnapshot`. This way, you can replace the
    # original table with the table created from the snapshot.
    #
    # You can't use this operation to restore tables with [interleaved sort
    # keys](https://docs.aws.amazon.com/redshift/latest/dg/t_Sorting_data.html#t_Sorting_data-interleaved).
    query_operation restore_table_from_cluster_snapshot, "RestoreTableFromClusterSnapshot", ::AWS::Redshift::RestoreTableFromClusterSnapshotMessage, ::AWS::Redshift::RestoreTableFromClusterSnapshotResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {ClusterSnapshotNotFoundFault, "ClusterSnapshotNotFound", "ClusterSnapshotNotFoundFault"}, InProgressTableRestoreQuotaExceededFault, {InvalidClusterSnapshotStateFault, "InvalidClusterSnapshotState", "InvalidClusterSnapshotStateFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {InvalidTableRestoreArgumentFault, "InvalidTableRestoreArgument", "InvalidTableRestoreArgumentFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Resumes a paused cluster.
    query_operation resume_cluster, "ResumeCluster", ::AWS::Redshift::ResumeClusterMessage, ::AWS::Redshift::ResumeClusterResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {InsufficientClusterCapacityFault, "InsufficientClusterCapacity", "InsufficientClusterCapacityFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}],
      traits: {response_contains_sensitive: true}

    # Revokes an ingress rule in an Amazon Redshift security group for a
    # previously authorized IP range or Amazon EC2 security group. To add an
    # ingress rule, see AuthorizeClusterSecurityGroupIngress. For
    # information about managing security groups, go to [Amazon Redshift
    # Cluster Security
    # Groups](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-security-groups.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation revoke_cluster_security_group_ingress, "RevokeClusterSecurityGroupIngress", ::AWS::Redshift::RevokeClusterSecurityGroupIngressMessage, ::AWS::Redshift::RevokeClusterSecurityGroupIngressResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, {ClusterSecurityGroupNotFoundFault, "ClusterSecurityGroupNotFound", "ClusterSecurityGroupNotFoundFault"}, {InvalidClusterSecurityGroupStateFault, "InvalidClusterSecurityGroupState", "InvalidClusterSecurityGroupStateFault"}]

    # Revokes access to a cluster.
    query_operation revoke_endpoint_access, "RevokeEndpointAccess", ::AWS::Redshift::RevokeEndpointAccessMessage, ::AWS::Redshift::EndpointAuthorization,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {EndpointAuthorizationNotFoundFault, "EndpointAuthorizationNotFound", "EndpointAuthorizationNotFoundFault"}, {EndpointNotFoundFault, "EndpointNotFound", "EndpointNotFoundFault"}, {InvalidAuthorizationStateFault, "InvalidAuthorizationState", "InvalidAuthorizationStateFault"}, {InvalidClusterSecurityGroupStateFault, "InvalidClusterSecurityGroupState", "InvalidClusterSecurityGroupStateFault"}, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {InvalidEndpointStateFault, "InvalidEndpointState", "InvalidEndpointStateFault"}]

    # Removes the ability of the specified Amazon Web Services account to
    # restore the specified snapshot. If the account is currently restoring
    # the snapshot, the restore will run to completion.
    #
    # For more information about working with snapshots, go to [Amazon
    # Redshift
    # Snapshots](https://docs.aws.amazon.com/redshift/latest/mgmt/working-with-snapshots.html)
    # in the *Amazon Redshift Cluster Management Guide*.
    query_operation revoke_snapshot_access, "RevokeSnapshotAccess", ::AWS::Redshift::RevokeSnapshotAccessMessage, ::AWS::Redshift::RevokeSnapshotAccessResponse,
      errors: [{AccessToSnapshotDeniedFault, "AccessToSnapshotDenied", "AccessToSnapshotDeniedFault"}, {AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, {ClusterSnapshotNotFoundFault, "ClusterSnapshotNotFound", "ClusterSnapshotNotFoundFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    # Rotates the encryption keys for a cluster.
    query_operation rotate_encryption_key, "RotateEncryptionKey", ::AWS::Redshift::RotateEncryptionKeyMessage, ::AWS::Redshift::RotateEncryptionKeyResponse,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, DependentServiceRequestThrottlingFault, {InvalidClusterStateFault, "InvalidClusterState", "InvalidClusterStateFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}],
      traits: {response_contains_sensitive: true}

    # Updates the status of a partner integration.
    query_operation update_partner_status, "UpdatePartnerStatus", ::AWS::Redshift::UpdatePartnerStatusInputMessage, ::AWS::Redshift::PartnerIntegrationOutputMessage,
      errors: [{ClusterNotFoundFault, "ClusterNotFound", "ClusterNotFoundFault"}, {PartnerNotFoundFault, "PartnerNotFound", "PartnerNotFoundFault"}, {UnauthorizedPartnerIntegrationFault, "UnauthorizedPartnerIntegration", "UnauthorizedPartnerIntegrationFault"}, {UnsupportedOperationFault, "UnsupportedOperation", "UnsupportedOperationFault"}]

    def describe_cluster_db_revisions_pages(input : DescribeClusterDbRevisionsMessage) : ::Iterator(ClusterDbRevisionsMessage)
      Paginators::DescribeClusterDbRevisions.new(self, input)
    end

    define_kwargs_overload(:describe_cluster_db_revisions_pages, DescribeClusterDbRevisionsMessage, ::Iterator(ClusterDbRevisionsMessage))

    def describe_cluster_db_revisions_each_item(input : DescribeClusterDbRevisionsMessage) : ::Iterator(ClusterDbRevision)
      describe_cluster_db_revisions_pages(input).flat_map do |page|
        page.cluster_db_revisions || ::Array(ClusterDbRevision?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cluster_db_revisions_each_item, DescribeClusterDbRevisionsMessage, ::Iterator(ClusterDbRevision))

    def describe_cluster_parameter_groups_pages(input : DescribeClusterParameterGroupsMessage) : ::Iterator(ClusterParameterGroupsMessage)
      Paginators::DescribeClusterParameterGroups.new(self, input)
    end

    define_kwargs_overload(:describe_cluster_parameter_groups_pages, DescribeClusterParameterGroupsMessage, ::Iterator(ClusterParameterGroupsMessage))

    def describe_cluster_parameter_groups_each_item(input : DescribeClusterParameterGroupsMessage) : ::Iterator(ClusterParameterGroup)
      describe_cluster_parameter_groups_pages(input).flat_map do |page|
        page.parameter_groups || ::Array(ClusterParameterGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cluster_parameter_groups_each_item, DescribeClusterParameterGroupsMessage, ::Iterator(ClusterParameterGroup))

    def describe_cluster_parameters_pages(input : DescribeClusterParametersMessage) : ::Iterator(ClusterParameterGroupDetails)
      Paginators::DescribeClusterParameters.new(self, input)
    end

    define_kwargs_overload(:describe_cluster_parameters_pages, DescribeClusterParametersMessage, ::Iterator(ClusterParameterGroupDetails))

    def describe_cluster_parameters_each_item(input : DescribeClusterParametersMessage) : ::Iterator(Parameter)
      describe_cluster_parameters_pages(input).flat_map do |page|
        page.parameters || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cluster_parameters_each_item, DescribeClusterParametersMessage, ::Iterator(Parameter))

    def describe_clusters_pages(input : DescribeClustersMessage) : ::Iterator(ClustersMessage)
      Paginators::DescribeClusters.new(self, input)
    end

    define_kwargs_overload(:describe_clusters_pages, DescribeClustersMessage, ::Iterator(ClustersMessage))

    def describe_clusters_each_item(input : DescribeClustersMessage) : ::Iterator(Cluster)
      describe_clusters_pages(input).flat_map do |page|
        page.clusters || ::Array(Cluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_clusters_each_item, DescribeClustersMessage, ::Iterator(Cluster))

    def describe_cluster_security_groups_pages(input : DescribeClusterSecurityGroupsMessage) : ::Iterator(ClusterSecurityGroupMessage)
      Paginators::DescribeClusterSecurityGroups.new(self, input)
    end

    define_kwargs_overload(:describe_cluster_security_groups_pages, DescribeClusterSecurityGroupsMessage, ::Iterator(ClusterSecurityGroupMessage))

    def describe_cluster_security_groups_each_item(input : DescribeClusterSecurityGroupsMessage) : ::Iterator(ClusterSecurityGroup)
      describe_cluster_security_groups_pages(input).flat_map do |page|
        page.cluster_security_groups || ::Array(ClusterSecurityGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cluster_security_groups_each_item, DescribeClusterSecurityGroupsMessage, ::Iterator(ClusterSecurityGroup))

    def describe_cluster_snapshots_pages(input : DescribeClusterSnapshotsMessage) : ::Iterator(SnapshotMessage)
      Paginators::DescribeClusterSnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_cluster_snapshots_pages, DescribeClusterSnapshotsMessage, ::Iterator(SnapshotMessage))

    def describe_cluster_snapshots_each_item(input : DescribeClusterSnapshotsMessage) : ::Iterator(Snapshot)
      describe_cluster_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(Snapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cluster_snapshots_each_item, DescribeClusterSnapshotsMessage, ::Iterator(Snapshot))

    def describe_cluster_subnet_groups_pages(input : DescribeClusterSubnetGroupsMessage) : ::Iterator(ClusterSubnetGroupMessage)
      Paginators::DescribeClusterSubnetGroups.new(self, input)
    end

    define_kwargs_overload(:describe_cluster_subnet_groups_pages, DescribeClusterSubnetGroupsMessage, ::Iterator(ClusterSubnetGroupMessage))

    def describe_cluster_subnet_groups_each_item(input : DescribeClusterSubnetGroupsMessage) : ::Iterator(ClusterSubnetGroup)
      describe_cluster_subnet_groups_pages(input).flat_map do |page|
        page.cluster_subnet_groups || ::Array(ClusterSubnetGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cluster_subnet_groups_each_item, DescribeClusterSubnetGroupsMessage, ::Iterator(ClusterSubnetGroup))

    def describe_cluster_tracks_pages(input : DescribeClusterTracksMessage) : ::Iterator(TrackListMessage)
      Paginators::DescribeClusterTracks.new(self, input)
    end

    define_kwargs_overload(:describe_cluster_tracks_pages, DescribeClusterTracksMessage, ::Iterator(TrackListMessage))

    def describe_cluster_tracks_each_item(input : DescribeClusterTracksMessage) : ::Iterator(MaintenanceTrack)
      describe_cluster_tracks_pages(input).flat_map do |page|
        page.maintenance_tracks || ::Array(MaintenanceTrack?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cluster_tracks_each_item, DescribeClusterTracksMessage, ::Iterator(MaintenanceTrack))

    def describe_cluster_versions_pages(input : DescribeClusterVersionsMessage) : ::Iterator(ClusterVersionsMessage)
      Paginators::DescribeClusterVersions.new(self, input)
    end

    define_kwargs_overload(:describe_cluster_versions_pages, DescribeClusterVersionsMessage, ::Iterator(ClusterVersionsMessage))

    def describe_cluster_versions_each_item(input : DescribeClusterVersionsMessage) : ::Iterator(ClusterVersion)
      describe_cluster_versions_pages(input).flat_map do |page|
        page.cluster_versions || ::Array(ClusterVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cluster_versions_each_item, DescribeClusterVersionsMessage, ::Iterator(ClusterVersion))

    def describe_custom_domain_associations_pages(input : DescribeCustomDomainAssociationsMessage) : ::Iterator(CustomDomainAssociationsMessage)
      Paginators::DescribeCustomDomainAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_custom_domain_associations_pages, DescribeCustomDomainAssociationsMessage, ::Iterator(CustomDomainAssociationsMessage))

    def describe_custom_domain_associations_each_item(input : DescribeCustomDomainAssociationsMessage) : ::Iterator(Association)
      describe_custom_domain_associations_pages(input).flat_map do |page|
        page.associations || ::Array(Association?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_custom_domain_associations_each_item, DescribeCustomDomainAssociationsMessage, ::Iterator(Association))

    def describe_data_shares_pages(input : DescribeDataSharesMessage) : ::Iterator(DescribeDataSharesResponse)
      Paginators::DescribeDataShares.new(self, input)
    end

    define_kwargs_overload(:describe_data_shares_pages, DescribeDataSharesMessage, ::Iterator(DescribeDataSharesResponse))

    def describe_data_shares_each_item(input : DescribeDataSharesMessage) : ::Iterator(DataShare)
      describe_data_shares_pages(input).flat_map do |page|
        page.data_shares || ::Array(DataShare?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_data_shares_each_item, DescribeDataSharesMessage, ::Iterator(DataShare))

    def describe_data_shares_for_consumer_pages(input : DescribeDataSharesForConsumerMessage) : ::Iterator(DescribeDataSharesForConsumerResponse)
      Paginators::DescribeDataSharesForConsumer.new(self, input)
    end

    define_kwargs_overload(:describe_data_shares_for_consumer_pages, DescribeDataSharesForConsumerMessage, ::Iterator(DescribeDataSharesForConsumerResponse))

    def describe_data_shares_for_consumer_each_item(input : DescribeDataSharesForConsumerMessage) : ::Iterator(DataShare)
      describe_data_shares_for_consumer_pages(input).flat_map do |page|
        page.data_shares || ::Array(DataShare?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_data_shares_for_consumer_each_item, DescribeDataSharesForConsumerMessage, ::Iterator(DataShare))

    def describe_data_shares_for_producer_pages(input : DescribeDataSharesForProducerMessage) : ::Iterator(DescribeDataSharesForProducerResponse)
      Paginators::DescribeDataSharesForProducer.new(self, input)
    end

    define_kwargs_overload(:describe_data_shares_for_producer_pages, DescribeDataSharesForProducerMessage, ::Iterator(DescribeDataSharesForProducerResponse))

    def describe_data_shares_for_producer_each_item(input : DescribeDataSharesForProducerMessage) : ::Iterator(DataShare)
      describe_data_shares_for_producer_pages(input).flat_map do |page|
        page.data_shares || ::Array(DataShare?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_data_shares_for_producer_each_item, DescribeDataSharesForProducerMessage, ::Iterator(DataShare))

    def describe_default_cluster_parameters_pages(input : DescribeDefaultClusterParametersMessage) : ::Iterator(DescribeDefaultClusterParametersResponse)
      Paginators::DescribeDefaultClusterParameters.new(self, input)
    end

    define_kwargs_overload(:describe_default_cluster_parameters_pages, DescribeDefaultClusterParametersMessage, ::Iterator(DescribeDefaultClusterParametersResponse))

    def describe_default_cluster_parameters_each_item(input : DescribeDefaultClusterParametersMessage) : ::Iterator(Parameter)
      describe_default_cluster_parameters_pages(input).flat_map do |page|
        page.default_cluster_parameters.try(&.parameters) || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_default_cluster_parameters_each_item, DescribeDefaultClusterParametersMessage, ::Iterator(Parameter))

    def describe_endpoint_access_pages(input : DescribeEndpointAccessMessage) : ::Iterator(EndpointAccessList)
      Paginators::DescribeEndpointAccess.new(self, input)
    end

    define_kwargs_overload(:describe_endpoint_access_pages, DescribeEndpointAccessMessage, ::Iterator(EndpointAccessList))

    def describe_endpoint_access_each_item(input : DescribeEndpointAccessMessage) : ::Iterator(EndpointAccess)
      describe_endpoint_access_pages(input).flat_map do |page|
        page.endpoint_access_list || ::Array(EndpointAccess?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_endpoint_access_each_item, DescribeEndpointAccessMessage, ::Iterator(EndpointAccess))

    def describe_endpoint_authorization_pages(input : DescribeEndpointAuthorizationMessage) : ::Iterator(EndpointAuthorizationList)
      Paginators::DescribeEndpointAuthorization.new(self, input)
    end

    define_kwargs_overload(:describe_endpoint_authorization_pages, DescribeEndpointAuthorizationMessage, ::Iterator(EndpointAuthorizationList))

    def describe_endpoint_authorization_each_item(input : DescribeEndpointAuthorizationMessage) : ::Iterator(EndpointAuthorization)
      describe_endpoint_authorization_pages(input).flat_map do |page|
        page.endpoint_authorization_list || ::Array(EndpointAuthorization?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_endpoint_authorization_each_item, DescribeEndpointAuthorizationMessage, ::Iterator(EndpointAuthorization))

    def describe_events_pages(input : DescribeEventsMessage) : ::Iterator(EventsMessage)
      Paginators::DescribeEvents.new(self, input)
    end

    define_kwargs_overload(:describe_events_pages, DescribeEventsMessage, ::Iterator(EventsMessage))

    def describe_events_each_item(input : DescribeEventsMessage) : ::Iterator(Event)
      describe_events_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_events_each_item, DescribeEventsMessage, ::Iterator(Event))

    def describe_event_subscriptions_pages(input : DescribeEventSubscriptionsMessage) : ::Iterator(EventSubscriptionsMessage)
      Paginators::DescribeEventSubscriptions.new(self, input)
    end

    define_kwargs_overload(:describe_event_subscriptions_pages, DescribeEventSubscriptionsMessage, ::Iterator(EventSubscriptionsMessage))

    def describe_event_subscriptions_each_item(input : DescribeEventSubscriptionsMessage) : ::Iterator(EventSubscription)
      describe_event_subscriptions_pages(input).flat_map do |page|
        page.event_subscriptions_list || ::Array(EventSubscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_event_subscriptions_each_item, DescribeEventSubscriptionsMessage, ::Iterator(EventSubscription))

    def describe_hsm_client_certificates_pages(input : DescribeHsmClientCertificatesMessage) : ::Iterator(HsmClientCertificateMessage)
      Paginators::DescribeHsmClientCertificates.new(self, input)
    end

    define_kwargs_overload(:describe_hsm_client_certificates_pages, DescribeHsmClientCertificatesMessage, ::Iterator(HsmClientCertificateMessage))

    def describe_hsm_client_certificates_each_item(input : DescribeHsmClientCertificatesMessage) : ::Iterator(HsmClientCertificate)
      describe_hsm_client_certificates_pages(input).flat_map do |page|
        page.hsm_client_certificates || ::Array(HsmClientCertificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_hsm_client_certificates_each_item, DescribeHsmClientCertificatesMessage, ::Iterator(HsmClientCertificate))

    def describe_hsm_configurations_pages(input : DescribeHsmConfigurationsMessage) : ::Iterator(HsmConfigurationMessage)
      Paginators::DescribeHsmConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_hsm_configurations_pages, DescribeHsmConfigurationsMessage, ::Iterator(HsmConfigurationMessage))

    def describe_hsm_configurations_each_item(input : DescribeHsmConfigurationsMessage) : ::Iterator(HsmConfiguration)
      describe_hsm_configurations_pages(input).flat_map do |page|
        page.hsm_configurations || ::Array(HsmConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_hsm_configurations_each_item, DescribeHsmConfigurationsMessage, ::Iterator(HsmConfiguration))

    def describe_inbound_integrations_pages(input : DescribeInboundIntegrationsMessage) : ::Iterator(InboundIntegrationsMessage)
      Paginators::DescribeInboundIntegrations.new(self, input)
    end

    define_kwargs_overload(:describe_inbound_integrations_pages, DescribeInboundIntegrationsMessage, ::Iterator(InboundIntegrationsMessage))

    def describe_inbound_integrations_each_item(input : DescribeInboundIntegrationsMessage) : ::Iterator(InboundIntegration)
      describe_inbound_integrations_pages(input).flat_map do |page|
        page.inbound_integrations || ::Array(InboundIntegration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_inbound_integrations_each_item, DescribeInboundIntegrationsMessage, ::Iterator(InboundIntegration))

    def describe_integrations_pages(input : DescribeIntegrationsMessage) : ::Iterator(IntegrationsMessage)
      Paginators::DescribeIntegrations.new(self, input)
    end

    define_kwargs_overload(:describe_integrations_pages, DescribeIntegrationsMessage, ::Iterator(IntegrationsMessage))

    def describe_integrations_each_item(input : DescribeIntegrationsMessage) : ::Iterator(Integration)
      describe_integrations_pages(input).flat_map do |page|
        page.integrations || ::Array(Integration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_integrations_each_item, DescribeIntegrationsMessage, ::Iterator(Integration))

    def describe_node_configuration_options_pages(input : DescribeNodeConfigurationOptionsMessage) : ::Iterator(NodeConfigurationOptionsMessage)
      Paginators::DescribeNodeConfigurationOptions.new(self, input)
    end

    define_kwargs_overload(:describe_node_configuration_options_pages, DescribeNodeConfigurationOptionsMessage, ::Iterator(NodeConfigurationOptionsMessage))

    def describe_node_configuration_options_each_item(input : DescribeNodeConfigurationOptionsMessage) : ::Iterator(NodeConfigurationOption)
      describe_node_configuration_options_pages(input).flat_map do |page|
        page.node_configuration_option_list || ::Array(NodeConfigurationOption?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_node_configuration_options_each_item, DescribeNodeConfigurationOptionsMessage, ::Iterator(NodeConfigurationOption))

    def describe_orderable_cluster_options_pages(input : DescribeOrderableClusterOptionsMessage) : ::Iterator(OrderableClusterOptionsMessage)
      Paginators::DescribeOrderableClusterOptions.new(self, input)
    end

    define_kwargs_overload(:describe_orderable_cluster_options_pages, DescribeOrderableClusterOptionsMessage, ::Iterator(OrderableClusterOptionsMessage))

    def describe_orderable_cluster_options_each_item(input : DescribeOrderableClusterOptionsMessage) : ::Iterator(OrderableClusterOption)
      describe_orderable_cluster_options_pages(input).flat_map do |page|
        page.orderable_cluster_options || ::Array(OrderableClusterOption?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_orderable_cluster_options_each_item, DescribeOrderableClusterOptionsMessage, ::Iterator(OrderableClusterOption))

    def describe_qev2_idc_applications_pages(input : DescribeQev2IdcApplicationsMessage) : ::Iterator(DescribeQev2IdcApplicationsResponse)
      Paginators::DescribeQev2IdcApplications.new(self, input)
    end

    define_kwargs_overload(:describe_qev2_idc_applications_pages, DescribeQev2IdcApplicationsMessage, ::Iterator(DescribeQev2IdcApplicationsResponse))

    def describe_qev2_idc_applications_each_item(input : DescribeQev2IdcApplicationsMessage) : ::Iterator(Qev2IdcApplication)
      describe_qev2_idc_applications_pages(input).flat_map do |page|
        page.qev2_idc_applications || ::Array(Qev2IdcApplication?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_qev2_idc_applications_each_item, DescribeQev2IdcApplicationsMessage, ::Iterator(Qev2IdcApplication))

    def describe_redshift_idc_applications_pages(input : DescribeRedshiftIdcApplicationsMessage) : ::Iterator(DescribeRedshiftIdcApplicationsResponse)
      Paginators::DescribeRedshiftIdcApplications.new(self, input)
    end

    define_kwargs_overload(:describe_redshift_idc_applications_pages, DescribeRedshiftIdcApplicationsMessage, ::Iterator(DescribeRedshiftIdcApplicationsResponse))

    def describe_redshift_idc_applications_each_item(input : DescribeRedshiftIdcApplicationsMessage) : ::Iterator(RedshiftIdcApplication)
      describe_redshift_idc_applications_pages(input).flat_map do |page|
        page.redshift_idc_applications || ::Array(RedshiftIdcApplication?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_redshift_idc_applications_each_item, DescribeRedshiftIdcApplicationsMessage, ::Iterator(RedshiftIdcApplication))

    def describe_reserved_node_exchange_status_pages(input : DescribeReservedNodeExchangeStatusInputMessage) : ::Iterator(DescribeReservedNodeExchangeStatusOutputMessage)
      Paginators::DescribeReservedNodeExchangeStatus.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_node_exchange_status_pages, DescribeReservedNodeExchangeStatusInputMessage, ::Iterator(DescribeReservedNodeExchangeStatusOutputMessage))

    def describe_reserved_node_exchange_status_each_item(input : DescribeReservedNodeExchangeStatusInputMessage) : ::Iterator(ReservedNodeExchangeStatus)
      describe_reserved_node_exchange_status_pages(input).flat_map do |page|
        page.reserved_node_exchange_status_details || ::Array(ReservedNodeExchangeStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_node_exchange_status_each_item, DescribeReservedNodeExchangeStatusInputMessage, ::Iterator(ReservedNodeExchangeStatus))

    def describe_reserved_node_offerings_pages(input : DescribeReservedNodeOfferingsMessage) : ::Iterator(ReservedNodeOfferingsMessage)
      Paginators::DescribeReservedNodeOfferings.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_node_offerings_pages, DescribeReservedNodeOfferingsMessage, ::Iterator(ReservedNodeOfferingsMessage))

    def describe_reserved_node_offerings_each_item(input : DescribeReservedNodeOfferingsMessage) : ::Iterator(ReservedNodeOffering)
      describe_reserved_node_offerings_pages(input).flat_map do |page|
        page.reserved_node_offerings || ::Array(ReservedNodeOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_node_offerings_each_item, DescribeReservedNodeOfferingsMessage, ::Iterator(ReservedNodeOffering))

    def describe_reserved_nodes_pages(input : DescribeReservedNodesMessage) : ::Iterator(ReservedNodesMessage)
      Paginators::DescribeReservedNodes.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_nodes_pages, DescribeReservedNodesMessage, ::Iterator(ReservedNodesMessage))

    def describe_reserved_nodes_each_item(input : DescribeReservedNodesMessage) : ::Iterator(ReservedNode)
      describe_reserved_nodes_pages(input).flat_map do |page|
        page.reserved_nodes || ::Array(ReservedNode?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_nodes_each_item, DescribeReservedNodesMessage, ::Iterator(ReservedNode))

    def describe_scheduled_actions_pages(input : DescribeScheduledActionsMessage) : ::Iterator(ScheduledActionsMessage)
      Paginators::DescribeScheduledActions.new(self, input)
    end

    define_kwargs_overload(:describe_scheduled_actions_pages, DescribeScheduledActionsMessage, ::Iterator(ScheduledActionsMessage))

    def describe_scheduled_actions_each_item(input : DescribeScheduledActionsMessage) : ::Iterator(ScheduledAction)
      describe_scheduled_actions_pages(input).flat_map do |page|
        page.scheduled_actions || ::Array(ScheduledAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_scheduled_actions_each_item, DescribeScheduledActionsMessage, ::Iterator(ScheduledAction))

    def describe_snapshot_copy_grants_pages(input : DescribeSnapshotCopyGrantsMessage) : ::Iterator(SnapshotCopyGrantMessage)
      Paginators::DescribeSnapshotCopyGrants.new(self, input)
    end

    define_kwargs_overload(:describe_snapshot_copy_grants_pages, DescribeSnapshotCopyGrantsMessage, ::Iterator(SnapshotCopyGrantMessage))

    def describe_snapshot_copy_grants_each_item(input : DescribeSnapshotCopyGrantsMessage) : ::Iterator(SnapshotCopyGrant)
      describe_snapshot_copy_grants_pages(input).flat_map do |page|
        page.snapshot_copy_grants || ::Array(SnapshotCopyGrant?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_snapshot_copy_grants_each_item, DescribeSnapshotCopyGrantsMessage, ::Iterator(SnapshotCopyGrant))

    def describe_snapshot_schedules_pages(input : DescribeSnapshotSchedulesMessage) : ::Iterator(DescribeSnapshotSchedulesOutputMessage)
      Paginators::DescribeSnapshotSchedules.new(self, input)
    end

    define_kwargs_overload(:describe_snapshot_schedules_pages, DescribeSnapshotSchedulesMessage, ::Iterator(DescribeSnapshotSchedulesOutputMessage))

    def describe_snapshot_schedules_each_item(input : DescribeSnapshotSchedulesMessage) : ::Iterator(SnapshotSchedule)
      describe_snapshot_schedules_pages(input).flat_map do |page|
        page.snapshot_schedules || ::Array(SnapshotSchedule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_snapshot_schedules_each_item, DescribeSnapshotSchedulesMessage, ::Iterator(SnapshotSchedule))

    def describe_table_restore_status_pages(input : DescribeTableRestoreStatusMessage) : ::Iterator(TableRestoreStatusMessage)
      Paginators::DescribeTableRestoreStatus.new(self, input)
    end

    define_kwargs_overload(:describe_table_restore_status_pages, DescribeTableRestoreStatusMessage, ::Iterator(TableRestoreStatusMessage))

    def describe_table_restore_status_each_item(input : DescribeTableRestoreStatusMessage) : ::Iterator(TableRestoreStatus)
      describe_table_restore_status_pages(input).flat_map do |page|
        page.table_restore_status_details || ::Array(TableRestoreStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_table_restore_status_each_item, DescribeTableRestoreStatusMessage, ::Iterator(TableRestoreStatus))

    def describe_tags_pages(input : DescribeTagsMessage) : ::Iterator(TaggedResourceListMessage)
      Paginators::DescribeTags.new(self, input)
    end

    define_kwargs_overload(:describe_tags_pages, DescribeTagsMessage, ::Iterator(TaggedResourceListMessage))

    def describe_tags_each_item(input : DescribeTagsMessage) : ::Iterator(TaggedResource)
      describe_tags_pages(input).flat_map do |page|
        page.tagged_resources || ::Array(TaggedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_tags_each_item, DescribeTagsMessage, ::Iterator(TaggedResource))

    def describe_usage_limits_pages(input : DescribeUsageLimitsMessage) : ::Iterator(UsageLimitList)
      Paginators::DescribeUsageLimits.new(self, input)
    end

    define_kwargs_overload(:describe_usage_limits_pages, DescribeUsageLimitsMessage, ::Iterator(UsageLimitList))

    def describe_usage_limits_each_item(input : DescribeUsageLimitsMessage) : ::Iterator(UsageLimit)
      describe_usage_limits_pages(input).flat_map do |page|
        page.usage_limits || ::Array(UsageLimit?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_usage_limits_each_item, DescribeUsageLimitsMessage, ::Iterator(UsageLimit))

    def get_reserved_node_exchange_configuration_options_pages(input : GetReservedNodeExchangeConfigurationOptionsInputMessage) : ::Iterator(GetReservedNodeExchangeConfigurationOptionsOutputMessage)
      Paginators::GetReservedNodeExchangeConfigurationOptions.new(self, input)
    end

    define_kwargs_overload(:get_reserved_node_exchange_configuration_options_pages, GetReservedNodeExchangeConfigurationOptionsInputMessage, ::Iterator(GetReservedNodeExchangeConfigurationOptionsOutputMessage))

    def get_reserved_node_exchange_configuration_options_each_item(input : GetReservedNodeExchangeConfigurationOptionsInputMessage) : ::Iterator(ReservedNodeConfigurationOption)
      get_reserved_node_exchange_configuration_options_pages(input).flat_map do |page|
        page.reserved_node_configuration_option_list || ::Array(ReservedNodeConfigurationOption?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_reserved_node_exchange_configuration_options_each_item, GetReservedNodeExchangeConfigurationOptionsInputMessage, ::Iterator(ReservedNodeConfigurationOption))

    def get_reserved_node_exchange_offerings_pages(input : GetReservedNodeExchangeOfferingsInputMessage) : ::Iterator(GetReservedNodeExchangeOfferingsOutputMessage)
      Paginators::GetReservedNodeExchangeOfferings.new(self, input)
    end

    define_kwargs_overload(:get_reserved_node_exchange_offerings_pages, GetReservedNodeExchangeOfferingsInputMessage, ::Iterator(GetReservedNodeExchangeOfferingsOutputMessage))

    def get_reserved_node_exchange_offerings_each_item(input : GetReservedNodeExchangeOfferingsInputMessage) : ::Iterator(ReservedNodeOffering)
      get_reserved_node_exchange_offerings_pages(input).flat_map do |page|
        page.reserved_node_offerings || ::Array(ReservedNodeOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_reserved_node_exchange_offerings_each_item, GetReservedNodeExchangeOfferingsInputMessage, ::Iterator(ReservedNodeOffering))

    def list_recommendations_pages(input : ListRecommendationsMessage) : ::Iterator(ListRecommendationsResponse)
      Paginators::ListRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_recommendations_pages, ListRecommendationsMessage, ::Iterator(ListRecommendationsResponse))

    def list_recommendations_each_item(input : ListRecommendationsMessage) : ::Iterator(Recommendation)
      list_recommendations_pages(input).flat_map do |page|
        page.recommendations || ::Array(Recommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendations_each_item, ListRecommendationsMessage, ::Iterator(Recommendation))

    def wait_until_cluster_available(input : DescribeClustersMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ClustersMessage
      AWS::Waiters.poll(
        waiter_name: "ClusterAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 120.seconds,
      ) do
        __output : ClustersMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_clusters(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.clusters).try(&.map { |__el| __el.try(&.cluster_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.clusters).try(&.map { |__el| __el.try(&.cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "ClusterNotFound" || __error_code == "ClusterNotFoundFault")))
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
      end.as(ClustersMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_available, DescribeClustersMessage, ClustersMessage)

    def wait_until_cluster_deleted(input : DescribeClustersMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ClusterDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 120.seconds,
      ) do
        __output : ClustersMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_clusters(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && (__error_code == "ClusterNotFound" || __error_code == "ClusterNotFoundFault")))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.clusters).try(&.map { |__el| __el.try(&.cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "creating" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.clusters).try(&.map { |__el| __el.try(&.cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "modifying" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_deleted, DescribeClustersMessage, ::Nil)

    def wait_until_cluster_restored(input : DescribeClustersMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ClustersMessage
      AWS::Waiters.poll(
        waiter_name: "ClusterRestored",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 120.seconds,
      ) do
        __output : ClustersMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_clusters(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.clusters).try(&.map { |__el| __el.try(&.restore_status) }).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.clusters).try(&.map { |__el| __el.try(&.cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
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
      end.as(ClustersMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_restored, DescribeClustersMessage, ClustersMessage)

    def wait_until_snapshot_available(input : DescribeClusterSnapshotsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : SnapshotMessage
      AWS::Waiters.poll(
        waiter_name: "SnapshotAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : SnapshotMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_cluster_snapshots(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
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
      end.as(SnapshotMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_snapshot_available, DescribeClusterSnapshotsMessage, SnapshotMessage)
    OPERATIONS = {
      {name: :accept_reserved_node_exchange, input: AcceptReservedNodeExchangeInputMessage, output: AcceptReservedNodeExchangeOutputMessage, kind: :request},
      {name: :add_partner, input: PartnerIntegrationInputMessage, output: PartnerIntegrationOutputMessage, kind: :request},
      {name: :associate_data_share_consumer, input: AssociateDataShareConsumerMessage, output: DataShare, kind: :request},
      {name: :authorize_cluster_security_group_ingress, input: AuthorizeClusterSecurityGroupIngressMessage, output: AuthorizeClusterSecurityGroupIngressResponse, kind: :request},
      {name: :authorize_data_share, input: AuthorizeDataShareMessage, output: DataShare, kind: :request},
      {name: :authorize_endpoint_access, input: AuthorizeEndpointAccessMessage, output: EndpointAuthorization, kind: :request},
      {name: :authorize_snapshot_access, input: AuthorizeSnapshotAccessMessage, output: AuthorizeSnapshotAccessResponse, kind: :request},
      {name: :batch_delete_cluster_snapshots, input: BatchDeleteClusterSnapshotsRequest, output: BatchDeleteClusterSnapshotsResponse, kind: :request},
      {name: :batch_modify_cluster_snapshots, input: BatchModifyClusterSnapshotsMessage, output: BatchModifyClusterSnapshotsOutputMessage, kind: :request},
      {name: :cancel_resize, input: CancelResizeMessage, output: ResizeProgressMessage, kind: :request},
      {name: :copy_cluster_snapshot, input: CopyClusterSnapshotMessage, output: CopyClusterSnapshotResponse, kind: :request},
      {name: :create_authentication_profile, input: CreateAuthenticationProfileMessage, output: CreateAuthenticationProfileResponse, kind: :request},
      {name: :create_cluster, input: CreateClusterMessage, output: CreateClusterResponse, kind: :request},
      {name: :create_cluster_parameter_group, input: CreateClusterParameterGroupMessage, output: CreateClusterParameterGroupResponse, kind: :request},
      {name: :create_cluster_security_group, input: CreateClusterSecurityGroupMessage, output: CreateClusterSecurityGroupResponse, kind: :request},
      {name: :create_cluster_snapshot, input: CreateClusterSnapshotMessage, output: CreateClusterSnapshotResponse, kind: :request},
      {name: :create_cluster_subnet_group, input: CreateClusterSubnetGroupMessage, output: CreateClusterSubnetGroupResponse, kind: :request},
      {name: :create_custom_domain_association, input: CreateCustomDomainAssociationMessage, output: CreateCustomDomainAssociationResponse, kind: :request},
      {name: :create_endpoint_access, input: CreateEndpointAccessMessage, output: EndpointAccess, kind: :request},
      {name: :create_event_subscription, input: CreateEventSubscriptionMessage, output: CreateEventSubscriptionResponse, kind: :request},
      {name: :create_hsm_client_certificate, input: CreateHsmClientCertificateMessage, output: CreateHsmClientCertificateResponse, kind: :request},
      {name: :create_hsm_configuration, input: CreateHsmConfigurationMessage, output: CreateHsmConfigurationResponse, kind: :request},
      {name: :create_integration, input: CreateIntegrationMessage, output: Integration, kind: :request},
      {name: :create_qev2_idc_application, input: CreateQev2IdcApplicationMessage, output: CreateQev2IdcApplicationResponse, kind: :request},
      {name: :create_redshift_idc_application, input: CreateRedshiftIdcApplicationMessage, output: CreateRedshiftIdcApplicationResponse, kind: :request},
      {name: :create_scheduled_action, input: CreateScheduledActionMessage, output: ScheduledAction, kind: :request},
      {name: :create_snapshot_copy_grant, input: CreateSnapshotCopyGrantMessage, output: CreateSnapshotCopyGrantResponse, kind: :request},
      {name: :create_snapshot_schedule, input: CreateSnapshotScheduleMessage, output: SnapshotSchedule, kind: :request},
      {name: :create_tags, input: CreateTagsMessage, output: Nil, kind: :request},
      {name: :create_usage_limit, input: CreateUsageLimitMessage, output: UsageLimit, kind: :request},
      {name: :deauthorize_data_share, input: DeauthorizeDataShareMessage, output: DataShare, kind: :request},
      {name: :delete_authentication_profile, input: DeleteAuthenticationProfileMessage, output: DeleteAuthenticationProfileResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterMessage, output: DeleteClusterResponse, kind: :request},
      {name: :delete_cluster_parameter_group, input: DeleteClusterParameterGroupMessage, output: Nil, kind: :request},
      {name: :delete_cluster_security_group, input: DeleteClusterSecurityGroupMessage, output: Nil, kind: :request},
      {name: :delete_cluster_snapshot, input: DeleteClusterSnapshotMessage, output: DeleteClusterSnapshotResponse, kind: :request},
      {name: :delete_cluster_subnet_group, input: DeleteClusterSubnetGroupMessage, output: Nil, kind: :request},
      {name: :delete_custom_domain_association, input: DeleteCustomDomainAssociationMessage, output: Nil, kind: :request},
      {name: :delete_endpoint_access, input: DeleteEndpointAccessMessage, output: EndpointAccess, kind: :request},
      {name: :delete_event_subscription, input: DeleteEventSubscriptionMessage, output: Nil, kind: :request},
      {name: :delete_hsm_client_certificate, input: DeleteHsmClientCertificateMessage, output: Nil, kind: :request},
      {name: :delete_hsm_configuration, input: DeleteHsmConfigurationMessage, output: Nil, kind: :request},
      {name: :delete_integration, input: DeleteIntegrationMessage, output: Integration, kind: :request},
      {name: :delete_partner, input: PartnerIntegrationInputMessage, output: PartnerIntegrationOutputMessage, kind: :request},
      {name: :delete_qev2_idc_application, input: DeleteQev2IdcApplicationMessage, output: Nil, kind: :request},
      {name: :delete_redshift_idc_application, input: DeleteRedshiftIdcApplicationMessage, output: Nil, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyMessage, output: Nil, kind: :request},
      {name: :delete_scheduled_action, input: DeleteScheduledActionMessage, output: Nil, kind: :request},
      {name: :delete_snapshot_copy_grant, input: DeleteSnapshotCopyGrantMessage, output: Nil, kind: :request},
      {name: :delete_snapshot_schedule, input: DeleteSnapshotScheduleMessage, output: Nil, kind: :request},
      {name: :delete_tags, input: DeleteTagsMessage, output: Nil, kind: :request},
      {name: :delete_usage_limit, input: DeleteUsageLimitMessage, output: Nil, kind: :request},
      {name: :deregister_namespace, input: DeregisterNamespaceInputMessage, output: DeregisterNamespaceOutputMessage, kind: :request},
      {name: :describe_account_attributes, input: DescribeAccountAttributesMessage, output: AccountAttributeList, kind: :request},
      {name: :describe_authentication_profiles, input: DescribeAuthenticationProfilesMessage, output: DescribeAuthenticationProfilesResponse, kind: :request},
      {name: :describe_cluster_db_revisions, input: DescribeClusterDbRevisionsMessage, output: ClusterDbRevisionsMessage, kind: :request},
      {name: :describe_cluster_parameter_groups, input: DescribeClusterParameterGroupsMessage, output: ClusterParameterGroupsMessage, kind: :request},
      {name: :describe_cluster_parameters, input: DescribeClusterParametersMessage, output: ClusterParameterGroupDetails, kind: :request},
      {name: :describe_clusters, input: DescribeClustersMessage, output: ClustersMessage, kind: :request},
      {name: :describe_cluster_security_groups, input: DescribeClusterSecurityGroupsMessage, output: ClusterSecurityGroupMessage, kind: :request},
      {name: :describe_cluster_snapshots, input: DescribeClusterSnapshotsMessage, output: SnapshotMessage, kind: :request},
      {name: :describe_cluster_subnet_groups, input: DescribeClusterSubnetGroupsMessage, output: ClusterSubnetGroupMessage, kind: :request},
      {name: :describe_cluster_tracks, input: DescribeClusterTracksMessage, output: TrackListMessage, kind: :request},
      {name: :describe_cluster_versions, input: DescribeClusterVersionsMessage, output: ClusterVersionsMessage, kind: :request},
      {name: :describe_custom_domain_associations, input: DescribeCustomDomainAssociationsMessage, output: CustomDomainAssociationsMessage, kind: :request},
      {name: :describe_data_shares, input: DescribeDataSharesMessage, output: DescribeDataSharesResponse, kind: :request},
      {name: :describe_data_shares_for_consumer, input: DescribeDataSharesForConsumerMessage, output: DescribeDataSharesForConsumerResponse, kind: :request},
      {name: :describe_data_shares_for_producer, input: DescribeDataSharesForProducerMessage, output: DescribeDataSharesForProducerResponse, kind: :request},
      {name: :describe_default_cluster_parameters, input: DescribeDefaultClusterParametersMessage, output: DescribeDefaultClusterParametersResponse, kind: :request},
      {name: :describe_endpoint_access, input: DescribeEndpointAccessMessage, output: EndpointAccessList, kind: :request},
      {name: :describe_endpoint_authorization, input: DescribeEndpointAuthorizationMessage, output: EndpointAuthorizationList, kind: :request},
      {name: :describe_event_categories, input: DescribeEventCategoriesMessage, output: EventCategoriesMessage, kind: :request},
      {name: :describe_events, input: DescribeEventsMessage, output: EventsMessage, kind: :request},
      {name: :describe_event_subscriptions, input: DescribeEventSubscriptionsMessage, output: EventSubscriptionsMessage, kind: :request},
      {name: :describe_hsm_client_certificates, input: DescribeHsmClientCertificatesMessage, output: HsmClientCertificateMessage, kind: :request},
      {name: :describe_hsm_configurations, input: DescribeHsmConfigurationsMessage, output: HsmConfigurationMessage, kind: :request},
      {name: :describe_inbound_integrations, input: DescribeInboundIntegrationsMessage, output: InboundIntegrationsMessage, kind: :request},
      {name: :describe_integrations, input: DescribeIntegrationsMessage, output: IntegrationsMessage, kind: :request},
      {name: :describe_logging_status, input: DescribeLoggingStatusMessage, output: LoggingStatus, kind: :request},
      {name: :describe_node_configuration_options, input: DescribeNodeConfigurationOptionsMessage, output: NodeConfigurationOptionsMessage, kind: :request},
      {name: :describe_orderable_cluster_options, input: DescribeOrderableClusterOptionsMessage, output: OrderableClusterOptionsMessage, kind: :request},
      {name: :describe_partners, input: DescribePartnersInputMessage, output: DescribePartnersOutputMessage, kind: :request},
      {name: :describe_qev2_idc_applications, input: DescribeQev2IdcApplicationsMessage, output: DescribeQev2IdcApplicationsResponse, kind: :request},
      {name: :describe_redshift_idc_applications, input: DescribeRedshiftIdcApplicationsMessage, output: DescribeRedshiftIdcApplicationsResponse, kind: :request},
      {name: :describe_reserved_node_exchange_status, input: DescribeReservedNodeExchangeStatusInputMessage, output: DescribeReservedNodeExchangeStatusOutputMessage, kind: :request},
      {name: :describe_reserved_node_offerings, input: DescribeReservedNodeOfferingsMessage, output: ReservedNodeOfferingsMessage, kind: :request},
      {name: :describe_reserved_nodes, input: DescribeReservedNodesMessage, output: ReservedNodesMessage, kind: :request},
      {name: :describe_resize, input: DescribeResizeMessage, output: ResizeProgressMessage, kind: :request},
      {name: :describe_scheduled_actions, input: DescribeScheduledActionsMessage, output: ScheduledActionsMessage, kind: :request},
      {name: :describe_snapshot_copy_grants, input: DescribeSnapshotCopyGrantsMessage, output: SnapshotCopyGrantMessage, kind: :request},
      {name: :describe_snapshot_schedules, input: DescribeSnapshotSchedulesMessage, output: DescribeSnapshotSchedulesOutputMessage, kind: :request},
      {name: :describe_storage, input: ::Nil, output: CustomerStorageMessage, kind: :unit_input},
      {name: :describe_table_restore_status, input: DescribeTableRestoreStatusMessage, output: TableRestoreStatusMessage, kind: :request},
      {name: :describe_tags, input: DescribeTagsMessage, output: TaggedResourceListMessage, kind: :request},
      {name: :describe_usage_limits, input: DescribeUsageLimitsMessage, output: UsageLimitList, kind: :request},
      {name: :disable_logging, input: DisableLoggingMessage, output: LoggingStatus, kind: :request},
      {name: :disable_snapshot_copy, input: DisableSnapshotCopyMessage, output: DisableSnapshotCopyResponse, kind: :request},
      {name: :disassociate_data_share_consumer, input: DisassociateDataShareConsumerMessage, output: DataShare, kind: :request},
      {name: :enable_logging, input: EnableLoggingMessage, output: LoggingStatus, kind: :request},
      {name: :enable_snapshot_copy, input: EnableSnapshotCopyMessage, output: EnableSnapshotCopyResponse, kind: :request},
      {name: :failover_primary_compute, input: FailoverPrimaryComputeInputMessage, output: FailoverPrimaryComputeResponse, kind: :request},
      {name: :get_cluster_credentials, input: GetClusterCredentialsMessage, output: ClusterCredentials, kind: :request},
      {name: :get_cluster_credentials_with_iam, input: GetClusterCredentialsWithIAMMessage, output: ClusterExtendedCredentials, kind: :request},
      {name: :get_identity_center_auth_token, input: GetIdentityCenterAuthTokenRequest, output: GetIdentityCenterAuthTokenResponse, kind: :request},
      {name: :get_reserved_node_exchange_configuration_options, input: GetReservedNodeExchangeConfigurationOptionsInputMessage, output: GetReservedNodeExchangeConfigurationOptionsOutputMessage, kind: :request},
      {name: :get_reserved_node_exchange_offerings, input: GetReservedNodeExchangeOfferingsInputMessage, output: GetReservedNodeExchangeOfferingsOutputMessage, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyMessage, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_recommendations, input: ListRecommendationsMessage, output: ListRecommendationsResponse, kind: :request},
      {name: :modify_account_attributes, input: ModifyAccountAttributesMessage, output: ModifyAccountAttributesResponse, kind: :request},
      {name: :modify_aqua_configuration, input: ModifyAquaInputMessage, output: ModifyAquaOutputMessage, kind: :request},
      {name: :modify_authentication_profile, input: ModifyAuthenticationProfileMessage, output: ModifyAuthenticationProfileResponse, kind: :request},
      {name: :modify_cluster, input: ModifyClusterMessage, output: ModifyClusterResponse, kind: :request},
      {name: :modify_cluster_db_revision, input: ModifyClusterDbRevisionMessage, output: ModifyClusterDbRevisionResponse, kind: :request},
      {name: :modify_cluster_iam_roles, input: ModifyClusterIamRolesMessage, output: ModifyClusterIamRolesResponse, kind: :request},
      {name: :modify_cluster_maintenance, input: ModifyClusterMaintenanceMessage, output: ModifyClusterMaintenanceResponse, kind: :request},
      {name: :modify_cluster_parameter_group, input: ModifyClusterParameterGroupMessage, output: ClusterParameterGroupNameMessage, kind: :request},
      {name: :modify_cluster_snapshot, input: ModifyClusterSnapshotMessage, output: ModifyClusterSnapshotResponse, kind: :request},
      {name: :modify_cluster_snapshot_schedule, input: ModifyClusterSnapshotScheduleMessage, output: Nil, kind: :request},
      {name: :modify_cluster_subnet_group, input: ModifyClusterSubnetGroupMessage, output: ModifyClusterSubnetGroupResponse, kind: :request},
      {name: :modify_custom_domain_association, input: ModifyCustomDomainAssociationMessage, output: ModifyCustomDomainAssociationResponse, kind: :request},
      {name: :modify_endpoint_access, input: ModifyEndpointAccessMessage, output: EndpointAccess, kind: :request},
      {name: :modify_event_subscription, input: ModifyEventSubscriptionMessage, output: ModifyEventSubscriptionResponse, kind: :request},
      {name: :modify_integration, input: ModifyIntegrationMessage, output: Integration, kind: :request},
      {name: :modify_lakehouse_configuration, input: ModifyLakehouseConfigurationMessage, output: LakehouseConfiguration, kind: :request},
      {name: :modify_qev2_idc_application, input: ModifyQev2IdcApplicationMessage, output: ModifyQev2IdcApplicationResponse, kind: :request},
      {name: :modify_redshift_idc_application, input: ModifyRedshiftIdcApplicationMessage, output: ModifyRedshiftIdcApplicationResponse, kind: :request},
      {name: :modify_scheduled_action, input: ModifyScheduledActionMessage, output: ScheduledAction, kind: :request},
      {name: :modify_snapshot_copy_retention_period, input: ModifySnapshotCopyRetentionPeriodMessage, output: ModifySnapshotCopyRetentionPeriodResponse, kind: :request},
      {name: :modify_snapshot_schedule, input: ModifySnapshotScheduleMessage, output: SnapshotSchedule, kind: :request},
      {name: :modify_usage_limit, input: ModifyUsageLimitMessage, output: UsageLimit, kind: :request},
      {name: :pause_cluster, input: PauseClusterMessage, output: PauseClusterResponse, kind: :request},
      {name: :purchase_reserved_node_offering, input: PurchaseReservedNodeOfferingMessage, output: PurchaseReservedNodeOfferingResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyMessage, output: PutResourcePolicyResponse, kind: :request},
      {name: :reboot_cluster, input: RebootClusterMessage, output: RebootClusterResponse, kind: :request},
      {name: :register_namespace, input: RegisterNamespaceInputMessage, output: RegisterNamespaceOutputMessage, kind: :request},
      {name: :reject_data_share, input: RejectDataShareMessage, output: DataShare, kind: :request},
      {name: :reset_cluster_parameter_group, input: ResetClusterParameterGroupMessage, output: ClusterParameterGroupNameMessage, kind: :request},
      {name: :resize_cluster, input: ResizeClusterMessage, output: ResizeClusterResponse, kind: :request},
      {name: :restore_from_cluster_snapshot, input: RestoreFromClusterSnapshotMessage, output: RestoreFromClusterSnapshotResponse, kind: :request},
      {name: :restore_table_from_cluster_snapshot, input: RestoreTableFromClusterSnapshotMessage, output: RestoreTableFromClusterSnapshotResponse, kind: :request},
      {name: :resume_cluster, input: ResumeClusterMessage, output: ResumeClusterResponse, kind: :request},
      {name: :revoke_cluster_security_group_ingress, input: RevokeClusterSecurityGroupIngressMessage, output: RevokeClusterSecurityGroupIngressResponse, kind: :request},
      {name: :revoke_endpoint_access, input: RevokeEndpointAccessMessage, output: EndpointAuthorization, kind: :request},
      {name: :revoke_snapshot_access, input: RevokeSnapshotAccessMessage, output: RevokeSnapshotAccessResponse, kind: :request},
      {name: :rotate_encryption_key, input: RotateEncryptionKeyMessage, output: RotateEncryptionKeyResponse, kind: :request},
      {name: :update_partner_status, input: UpdatePartnerStatusInputMessage, output: PartnerIntegrationOutputMessage, kind: :request},
    }
  end
end
