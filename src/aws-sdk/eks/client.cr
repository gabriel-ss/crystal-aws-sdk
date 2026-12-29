require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::EKS
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("eks", config, sdk_id: "EKS")
    end

    # Activates a successor certificate authority (CA) as the signing
    # certificate authority for your cluster, completing a CA rotation.
    #
    # When you activate a successor CA, Amazon EKS promotes it to be the
    # cluster's signer (its `signingStatus` becomes `IN_USE`) and the
    # outgoing CA is retired (`NOT_USED`). The outgoing CA remains in the
    # cluster's trust bundle but no longer signs certificates. The successor
    # CA you activate must already be present on the cluster and fully
    # distributed (its `distributionStatus` must be `COMPLETE`). This is an
    # asynchronous operation that returns an `update` object you can track
    # with
    # [`DescribeUpdate`](https://docs.aws.amazon.com/eks/latest/APIReference/API_DescribeUpdate.html).
    #
    # Before you activate the successor CA, make sure the worker nodes you
    # manage and your external clients have been updated to trust it, so
    # they maintain connectivity to the API server after activation. For a
    # limited period after activation, CA rollback is available to revert to
    # the outgoing CA if needed. If you don't activate the successor CA
    # yourself, Amazon EKS activates it automatically as the expiration
    # deadline approaches. For more information, see [Rotate the Amazon EKS
    # cluster certificate
    # authority](https://docs.aws.amazon.com/eks/latest/userguide/certificate-authority-rotation.html)
    # in the *Amazon EKS User Guide*.
    rest_operation activate_certificate_authority, "ActivateCertificateAuthority", ::AWS::EKS::ActivateCertificateAuthorityRequest, ::AWS::EKS::ActivateCertificateAuthorityResponse, "POST", "/clusters/{clusterName}/certificate-authorities/{certificateAuthorityId}/activate", path_shape: "ActivateCertificateAuthorityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, ResourceNotFoundException, ServerException, ServiceUnavailableException],
      idempotency_token: true

    # Associates an access policy and its scope to an access entry. For more
    # information about associating access policies, see [Associating and
    # disassociating access policies to and from access
    # entries](https://docs.aws.amazon.com/eks/latest/userguide/access-policies.html)
    # in the *Amazon EKS User Guide*.
    rest_operation associate_access_policy, "AssociateAccessPolicy", ::AWS::EKS::AssociateAccessPolicyRequest, ::AWS::EKS::AssociateAccessPolicyResponse, "POST", "/clusters/{clusterName}/access-entries/{principalArn}/access-policies", path_shape: "AssociateAccessPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Associates an encryption configuration to an existing cluster.
    #
    # Use this API to enable encryption on existing clusters that don't
    # already have encryption enabled. This allows you to implement a
    # defense-in-depth security strategy without migrating applications to
    # new Amazon EKS clusters.
    rest_operation associate_encryption_config, "AssociateEncryptionConfig", ::AWS::EKS::AssociateEncryptionConfigRequest, ::AWS::EKS::AssociateEncryptionConfigResponse, "POST", "/clusters/{clusterName}/encryption-config/associate", path_shape: "AssociateEncryptionConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServerException, ThrottlingException],
      idempotency_token: true

    # Associates an identity provider configuration to a cluster.
    #
    # If you want to authenticate identities using an identity provider, you
    # can create an identity provider configuration and associate it to your
    # cluster. After configuring authentication to your cluster you can
    # create Kubernetes `Role` and `ClusterRole` objects, assign permissions
    # to them, and then bind them to the identities using Kubernetes
    # `RoleBinding` and `ClusterRoleBinding` objects. For more information
    # see [Using RBAC
    # Authorization](https://kubernetes.io/docs/reference/access-authn-authz/rbac/)
    # in the Kubernetes documentation.
    rest_operation associate_identity_provider_config, "AssociateIdentityProviderConfig", ::AWS::EKS::AssociateIdentityProviderConfigRequest, ::AWS::EKS::AssociateIdentityProviderConfigResponse, "POST", "/clusters/{clusterName}/identity-provider-configs/associate", path_shape: "AssociateIdentityProviderConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServerException, ThrottlingException],
      idempotency_token: true

    # Cancels an in-progress update to an Amazon EKS cluster on a
    # best-effort basis. Cancellation is only performed if the update can be
    # cancelled. Currently, this is supported for `VersionRollback` update
    # types on EKS Auto Mode clusters when nodes are rolling back.
    #
    # A successful cancellation stops the node rollback. After cancellation,
    # nodes converge to the current cluster version honoring configured
    # disruption controls. If the control plane rollback has already begun,
    # the cancellation request fails.
    rest_operation cancel_update, "CancelUpdate", ::AWS::EKS::CancelUpdateRequest, ::AWS::EKS::CancelUpdateResponse, "POST", "/clusters/{name}/updates/{updateId}/cancel-update", path_shape: "CancelUpdateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, InvalidStateException, ResourceInUseException, ResourceNotFoundException, ServerException, ThrottlingException],
      idempotency_token: true

    # Creates an access entry.
    #
    # An access entry allows an IAM principal to access your cluster. Access
    # entries can replace the need to maintain entries in the `aws-auth`
    # `ConfigMap` for authentication. You have the following options for
    # authorizing an IAM principal to access Kubernetes objects on your
    # cluster: Kubernetes role-based access control (RBAC), Amazon EKS, or
    # both. Kubernetes RBAC authorization requires you to create and manage
    # Kubernetes `Role`, `ClusterRole`, `RoleBinding`, and
    # `ClusterRoleBinding` objects, in addition to managing access entries.
    # If you use Amazon EKS authorization exclusively, you don't need to
    # create and manage Kubernetes `Role`, `ClusterRole`, `RoleBinding`, and
    # `ClusterRoleBinding` objects.
    #
    # For more information about access entries, see [Access
    # entries](https://docs.aws.amazon.com/eks/latest/userguide/access-entries.html)
    # in the *Amazon EKS User Guide*.
    rest_operation create_access_entry, "CreateAccessEntry", ::AWS::EKS::CreateAccessEntryRequest, ::AWS::EKS::CreateAccessEntryResponse, "POST", "/clusters/{clusterName}/access-entries", path_shape: "CreateAccessEntryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceLimitExceededException, ResourceNotFoundException, ServerException],
      idempotency_token: true

    # Creates an Amazon EKS add-on.
    #
    # Amazon EKS add-ons help to automate the provisioning and lifecycle
    # management of common operational software for Amazon EKS clusters. For
    # more information, see [Amazon EKS
    # add-ons](https://docs.aws.amazon.com/eks/latest/userguide/eks-add-ons.html)
    # in the *Amazon EKS User Guide*.
    rest_operation create_addon, "CreateAddon", ::AWS::EKS::CreateAddonRequest, ::AWS::EKS::CreateAddonResponse, "POST", "/clusters/{clusterName}/addons", path_shape: "CreateAddonRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServerException],
      idempotency_token: true

    # Creates a managed capability resource for an Amazon EKS cluster.
    #
    # Capabilities provide fully managed capabilities to build and scale
    # with Kubernetes. When you create a capability, Amazon EKSprovisions
    # and manages the infrastructure required to run the capability outside
    # of your cluster. This approach reduces operational overhead and
    # preserves cluster resources.
    #
    # You can only create one Capability of each type on a given Amazon EKS
    # cluster. Valid types are Argo CD for declarative GitOps deployment,
    # Amazon Web Services Controllers for Kubernetes (ACK) for resource
    # management, and Kube Resource Orchestrator (KRO) for Kubernetes custom
    # resource orchestration.
    #
    # For more information, see [EKS
    # Capabilities](https://docs.aws.amazon.com/eks/latest/userguide/capabilities.html)
    # in the *Amazon EKS User Guide*.
    rest_operation create_capability, "CreateCapability", ::AWS::EKS::CreateCapabilityRequest, ::AWS::EKS::CreateCapabilityResponse, "POST", "/clusters/{clusterName}/capabilities", path_shape: "CreateCapabilityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceLimitExceededException, ServerException, ThrottlingException],
      idempotency_token: true

    # Appends a successor certificate authority (CA) to your cluster,
    # beginning the CA rotation process.
    #
    # A cluster certificate authority is the root of trust for your
    # cluster's control plane. It signs the certificates that secure
    # communication between the Kubernetes API server and its clients, and
    # its public certificate is distributed to your cluster's trust bundle
    # so that worker nodes and clients can verify the API server's identity.
    # Each cluster can have at most two certificate authorities at a time:
    # the outgoing CA that's currently signing (its `signingStatus` is
    # `IN_USE`) and one successor CA (`signingStatus` of `NOT_USED`) that
    # you can later activate to complete the rotation.
    #
    # Appending a successor CA adds its public certificate to the cluster's
    # trust bundle so that the cluster trusts both CAs simultaneously (the
    # dual trust period), but it doesn't begin signing certificates. Amazon
    # EKS then distributes the successor CA to the Amazon Web Services
    # managed components in your cluster; you can track this through the
    # CA's `distributionStatus`. The successor CA can't be activated until
    # its `distributionStatus` is `COMPLETE`. To activate it as the
    # cluster's signer, use
    # [`ActivateCertificateAuthority`](https://docs.aws.amazon.com/eks/latest/APIReference/API_ActivateCertificateAuthority.html).
    # This is an asynchronous operation that returns an `update` object. If
    # you don't append a successor CA yourself, Amazon EKS appends one
    # automatically before the outgoing CA approaches expiration.
    #
    # For more information, see [Rotate the Amazon EKS cluster certificate
    # authority](https://docs.aws.amazon.com/eks/latest/userguide/certificate-authority-rotation.html)
    # in the *Amazon EKS User Guide*.
    rest_operation create_certificate_authority, "CreateCertificateAuthority", ::AWS::EKS::CreateCertificateAuthorityRequest, ::AWS::EKS::CreateCertificateAuthorityResponse, "POST", "/clusters/{clusterName}/certificate-authorities", path_shape: "CreateCertificateAuthorityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, ResourceInUseException, ResourceLimitExceededException, ResourceNotFoundException, ServerException, ServiceUnavailableException],
      idempotency_token: true

    # Creates an Amazon EKS control plane.
    #
    # The Amazon EKS control plane consists of control plane instances that
    # run the Kubernetes software, such as `etcd` and the API server. The
    # control plane runs in an account managed by Amazon Web Services, and
    # the Kubernetes API is exposed by the Amazon EKS API server endpoint.
    # Each Amazon EKS cluster control plane is single tenant and unique. It
    # runs on its own set of Amazon EC2 instances.
    #
    # The cluster control plane is provisioned across multiple Availability
    # Zones and fronted by an Elastic Load Balancing Network Load Balancer.
    # Amazon EKS also provisions elastic network interfaces in your VPC
    # subnets to provide connectivity from the control plane instances to
    # the nodes (for example, to support `kubectl exec`, `logs`, and `proxy`
    # data flows).
    #
    # Amazon EKS nodes run in your Amazon Web Services account and connect
    # to your cluster's control plane over the Kubernetes API server
    # endpoint and a certificate file that is created for your cluster.
    #
    # You can use the `endpointPublicAccess` and `endpointPrivateAccess`
    # parameters to enable or disable public and private access to your
    # cluster's Kubernetes API server endpoint. By default, public access is
    # enabled, and private access is disabled. The endpoint domain name and
    # IP address family depends on the value of the `ipFamily` for the
    # cluster. For more information, see [Amazon EKS Cluster Endpoint Access
    # Control](https://docs.aws.amazon.com/eks/latest/userguide/cluster-endpoint.html)
    # in the *Amazon EKS User Guide* .
    #
    # You can use the `logging` parameter to enable or disable exporting the
    # Kubernetes control plane logs for your cluster to CloudWatch Logs. By
    # default, cluster control plane logs aren't exported to CloudWatch
    # Logs. For more information, see [Amazon EKS Cluster Control Plane
    # Logs](https://docs.aws.amazon.com/eks/latest/userguide/control-plane-logs.html)
    # in the *Amazon EKS User Guide* .
    #
    # **Note:**
    #
    # CloudWatch Logs ingestion, archive storage, and data scanning rates
    # apply to exported control plane logs. For more information, see
    # [CloudWatch Pricing](http://aws.amazon.com/cloudwatch/pricing/).
    #
    # In most cases, it takes several minutes to create a cluster. After you
    # create an Amazon EKS cluster, you must configure your Kubernetes
    # tooling to communicate with the API server and launch nodes into your
    # cluster. For more information, see [Allowing users to access your
    # cluster](https://docs.aws.amazon.com/eks/latest/userguide/cluster-auth.html)
    # and [Launching Amazon EKS
    # nodes](https://docs.aws.amazon.com/eks/latest/userguide/launch-workers.html)
    # in the *Amazon EKS User Guide*.
    rest_operation create_cluster, "CreateCluster", ::AWS::EKS::CreateClusterRequest, ::AWS::EKS::CreateClusterResponse, "POST", "/clusters",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, ResourceInUseException, ResourceLimitExceededException, ServerException, ServiceUnavailableException, UnsupportedAvailabilityZoneException],
      idempotency_token: true

    # Creates an EKS Anywhere subscription. When a subscription is created,
    # it is a contract agreement for the length of the term specified in the
    # request. Licenses that are used to validate support are provisioned in
    # Amazon Web Services License Manager and the caller account is granted
    # access to EKS Anywhere Curated Packages.
    rest_operation create_eks_anywhere_subscription, "CreateEksAnywhereSubscription", ::AWS::EKS::CreateEksAnywhereSubscriptionRequest, ::AWS::EKS::CreateEksAnywhereSubscriptionResponse, "POST", "/eks-anywhere-subscriptions",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, ResourceLimitExceededException, ServerException, ServiceUnavailableException],
      idempotency_token: true

    # Creates an Fargate profile for your Amazon EKS cluster. You must have
    # at least one Fargate profile in a cluster to be able to run pods on
    # Fargate.
    #
    # The Fargate profile allows an administrator to declare which pods run
    # on Fargate and specify which pods run on which Fargate profile. This
    # declaration is done through the profile's selectors. Each profile can
    # have up to five selectors that contain a namespace and labels. A
    # namespace is required for every selector. The label field consists of
    # multiple optional key-value pairs. Pods that match the selectors are
    # scheduled on Fargate. If a to-be-scheduled pod matches any of the
    # selectors in the Fargate profile, then that pod is run on Fargate.
    #
    # When you create a Fargate profile, you must specify a pod execution
    # role to use with the pods that are scheduled with the profile. This
    # role is added to the cluster's Kubernetes [Role Based Access
    # Control](https://kubernetes.io/docs/reference/access-authn-authz/rbac/)
    # (RBAC) for authorization so that the `kubelet` that is running on the
    # Fargate infrastructure can register with your Amazon EKS cluster so
    # that it can appear in your cluster as a node. The pod execution role
    # also provides IAM permissions to the Fargate infrastructure to allow
    # read access to Amazon ECR image repositories. For more information,
    # see [Pod Execution
    # Role](https://docs.aws.amazon.com/eks/latest/userguide/pod-execution-role.html)
    # in the *Amazon EKS User Guide*.
    #
    # Fargate profiles are immutable. However, you can create a new updated
    # profile to replace an existing profile and then delete the original
    # after the updated profile has finished creating.
    #
    # If any Fargate profiles in a cluster are in the `DELETING` status, you
    # must wait for that Fargate profile to finish deleting before you can
    # create any other profiles in that cluster.
    #
    # For more information, see [Fargate
    # profile](https://docs.aws.amazon.com/eks/latest/userguide/fargate-profile.html)
    # in the *Amazon EKS User Guide*.
    rest_operation create_fargate_profile, "CreateFargateProfile", ::AWS::EKS::CreateFargateProfileRequest, ::AWS::EKS::CreateFargateProfileResponse, "POST", "/clusters/{clusterName}/fargate-profiles", path_shape: "CreateFargateProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceLimitExceededException, ServerException, UnsupportedAvailabilityZoneException],
      idempotency_token: true

    # Creates a managed node group for an Amazon EKS cluster.
    #
    # You can only create a node group for your cluster that is equal to the
    # current Kubernetes version for the cluster. All node groups are
    # created with the latest AMI release version for the respective minor
    # Kubernetes version of the cluster, unless you deploy a custom AMI
    # using a launch template.
    #
    # For later updates, you will only be able to update a node group using
    # a launch template only if it was originally deployed with a launch
    # template. Additionally, the launch template ID or name must match what
    # was used when the node group was created. You can update the launch
    # template version with necessary changes. For more information about
    # using launch templates, see [Customizing managed nodes with launch
    # templates](https://docs.aws.amazon.com/eks/latest/userguide/launch-templates.html).
    #
    # An Amazon EKS managed node group is an Amazon EC2 Auto Scaling group
    # and associated Amazon EC2 instances that are managed by Amazon Web
    # Services for an Amazon EKS cluster. For more information, see [Managed
    # node
    # groups](https://docs.aws.amazon.com/eks/latest/userguide/managed-node-groups.html)
    # in the *Amazon EKS User Guide*.
    #
    # **Note:**
    #
    # Windows AMI types are only supported for commercial Amazon Web
    # Services Regions that support Windows on Amazon EKS.
    rest_operation create_nodegroup, "CreateNodegroup", ::AWS::EKS::CreateNodegroupRequest, ::AWS::EKS::CreateNodegroupResponse, "POST", "/clusters/{clusterName}/node-groups", path_shape: "CreateNodegroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceLimitExceededException, ServerException, ServiceUnavailableException],
      idempotency_token: true

    # Creates an EKS Pod Identity association between a service account in
    # an Amazon EKS cluster and an IAM role with *EKS Pod Identity*. Use EKS
    # Pod Identity to give temporary IAM credentials to Pods and the
    # credentials are rotated automatically.
    #
    # Amazon EKS Pod Identity associations provide the ability to manage
    # credentials for your applications, similar to the way that Amazon EC2
    # instance profiles provide credentials to Amazon EC2 instances.
    #
    # If a Pod uses a service account that has an association, Amazon EKS
    # sets environment variables in the containers of the Pod. The
    # environment variables configure the Amazon Web Services SDKs,
    # including the Command Line Interface, to use the EKS Pod Identity
    # credentials.
    #
    # EKS Pod Identity is a simpler method than *IAM roles for service
    # accounts*, as this method doesn't use OIDC identity providers.
    # Additionally, you can configure a role for EKS Pod Identity once, and
    # reuse it across clusters.
    #
    # Similar to Amazon Web Services IAM behavior, EKS Pod Identity
    # associations are eventually consistent, and may take several seconds
    # to be effective after the initial API call returns successfully. You
    # must design your applications to account for these potential delays.
    # We recommend that you don’t include association create/updates in
    # the critical, high-availability code paths of your application.
    # Instead, make changes in a separate initialization or setup routine
    # that you run less frequently.
    #
    # You can set a *target IAM role* in the same or a different account for
    # advanced scenarios. With a target role, EKS Pod Identity automatically
    # performs two role assumptions in sequence: first assuming the role in
    # the association that is in this account, then using those credentials
    # to assume the target IAM role. This process provides your Pod with
    # temporary credentials that have the permissions defined in the target
    # role, allowing secure access to resources in another Amazon Web
    # Services account.
    rest_operation create_pod_identity_association, "CreatePodIdentityAssociation", ::AWS::EKS::CreatePodIdentityAssociationRequest, ::AWS::EKS::CreatePodIdentityAssociationResponse, "POST", "/clusters/{clusterName}/pod-identity-associations", path_shape: "CreatePodIdentityAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceLimitExceededException, ResourceNotFoundException, ServerException],
      idempotency_token: true

    # Deletes an access entry.
    #
    # Deleting an access entry of a type other than `Standard` can cause
    # your cluster to function improperly. If you delete an access entry in
    # error, you can recreate it.
    rest_operation delete_access_entry, "DeleteAccessEntry", ::AWS::EKS::DeleteAccessEntryRequest, ::AWS::EKS::DeleteAccessEntryResponse, "DELETE", "/clusters/{clusterName}/access-entries/{principalArn}", path_shape: "DeleteAccessEntryRequest",
      errors: [InvalidRequestException, ResourceNotFoundException, ServerException]

    # Deletes an Amazon EKS add-on.
    #
    # When you remove an add-on, it's deleted from the cluster. You can
    # always manually start an add-on on the cluster using the Kubernetes
    # API.
    rest_operation delete_addon, "DeleteAddon", ::AWS::EKS::DeleteAddonRequest, ::AWS::EKS::DeleteAddonResponse, "DELETE", "/clusters/{clusterName}/addons/{addonName}", path_shape: "DeleteAddonRequest",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Deletes a managed capability from your Amazon EKS cluster. When you
    # delete a capability, Amazon EKS removes the capability infrastructure
    # but retains all resources that were managed by the capability.
    #
    # Before deleting a capability, you should delete all Kubernetes
    # resources that were created by the capability. After the capability is
    # deleted, these resources become difficult to manage because the
    # controller that managed them is no longer available. To delete
    # resources before removing the capability, use `kubectl delete` or
    # remove them through your GitOps workflow.
    rest_operation delete_capability, "DeleteCapability", ::AWS::EKS::DeleteCapabilityRequest, ::AWS::EKS::DeleteCapabilityResponse, "DELETE", "/clusters/{clusterName}/capabilities/{capabilityName}", path_shape: "DeleteCapabilityRequest",
      errors: [AccessDeniedException, InvalidParameterException, ResourceInUseException, ResourceNotFoundException, ServerException]

    # Deletes a certificate authority (CA) from your cluster.
    #
    # Deleting a certificate authority removes its public certificate from
    # the cluster's trust bundle. You can't delete the certificate authority
    # that's currently signing certificates for the cluster (its
    # `signingStatus` is `IN_USE`) — to remove the outgoing CA, first
    # activate the successor CA with
    # [`ActivateCertificateAuthority`](https://docs.aws.amazon.com/eks/latest/APIReference/API_ActivateCertificateAuthority.html).
    # Amazon EKS also protects a successor CA from deletion in certain cases
    # to keep a valid rotation path — for example, a successor that Amazon
    # EKS appended can't be deleted while it's the only successor on the
    # cluster. This is an asynchronous operation that returns an `update`
    # object.
    rest_operation delete_certificate_authority, "DeleteCertificateAuthority", ::AWS::EKS::DeleteCertificateAuthorityRequest, ::AWS::EKS::DeleteCertificateAuthorityResponse, "DELETE", "/clusters/{clusterName}/certificate-authorities/{certificateAuthorityId}", path_shape: "DeleteCertificateAuthorityRequest",
      errors: [InvalidParameterException, ResourceInUseException, ResourceNotFoundException, ServerException, ServiceUnavailableException],
      idempotency_token: true

    # Deletes an Amazon EKS cluster control plane.
    #
    # If you have active services and ingress resources in your cluster that
    # are associated with a load balancer, you must delete those services
    # before deleting the cluster so that the load balancers are deleted
    # properly. Otherwise, you can have orphaned resources in your VPC that
    # prevent you from being able to delete the VPC. For more information,
    # see [Deleting a
    # cluster](https://docs.aws.amazon.com/eks/latest/userguide/delete-cluster.html)
    # in the *Amazon EKS User Guide*.
    #
    # If you have managed node groups or Fargate profiles attached to the
    # cluster, you must delete them first. For more information, see
    # `DeleteNodgroup` and `DeleteFargateProfile`.
    rest_operation delete_cluster, "DeleteCluster", ::AWS::EKS::DeleteClusterRequest, ::AWS::EKS::DeleteClusterResponse, "DELETE", "/clusters/{name}", path_shape: "DeleteClusterRequest",
      errors: [ClientException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServerException, ServiceUnavailableException]

    # Deletes an expired or inactive subscription. Deleting inactive
    # subscriptions removes them from the Amazon Web Services Management
    # Console view and from list/describe API responses. Subscriptions can
    # only be cancelled within 7 days of creation and are cancelled by
    # creating a ticket in the Amazon Web Services Support Center.
    rest_operation delete_eks_anywhere_subscription, "DeleteEksAnywhereSubscription", ::AWS::EKS::DeleteEksAnywhereSubscriptionRequest, ::AWS::EKS::DeleteEksAnywhereSubscriptionResponse, "DELETE", "/eks-anywhere-subscriptions/{id}", path_shape: "DeleteEksAnywhereSubscriptionRequest",
      errors: [ClientException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Deletes an Fargate profile.
    #
    # When you delete a Fargate profile, any `Pod` running on Fargate that
    # was created with the profile is deleted. If the `Pod` matches another
    # Fargate profile, then it is scheduled on Fargate with that profile. If
    # it no longer matches any Fargate profiles, then it's not scheduled on
    # Fargate and may remain in a pending state.
    #
    # Only one Fargate profile in a cluster can be in the `DELETING` status
    # at a time. You must wait for a Fargate profile to finish deleting
    # before you can delete any other profiles in that cluster.
    rest_operation delete_fargate_profile, "DeleteFargateProfile", ::AWS::EKS::DeleteFargateProfileRequest, ::AWS::EKS::DeleteFargateProfileResponse, "DELETE", "/clusters/{clusterName}/fargate-profiles/{fargateProfileName}", path_shape: "DeleteFargateProfileRequest",
      errors: [ClientException, InvalidParameterException, ResourceNotFoundException, ServerException]

    # Deletes a managed node group.
    rest_operation delete_nodegroup, "DeleteNodegroup", ::AWS::EKS::DeleteNodegroupRequest, ::AWS::EKS::DeleteNodegroupResponse, "DELETE", "/clusters/{clusterName}/node-groups/{nodegroupName}", path_shape: "DeleteNodegroupRequest",
      errors: [ClientException, InvalidParameterException, ResourceInUseException, ResourceNotFoundException, ServerException, ServiceUnavailableException]

    # Deletes a EKS Pod Identity association.
    #
    # The temporary Amazon Web Services credentials from the previous IAM
    # role session might still be valid until the session expiry. If you
    # need to immediately revoke the temporary session credentials, then go
    # to the role in the IAM console.
    rest_operation delete_pod_identity_association, "DeletePodIdentityAssociation", ::AWS::EKS::DeletePodIdentityAssociationRequest, ::AWS::EKS::DeletePodIdentityAssociationResponse, "DELETE", "/clusters/{clusterName}/pod-identity-associations/{associationId}", path_shape: "DeletePodIdentityAssociationRequest",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Deregisters a connected cluster to remove it from the Amazon EKS
    # control plane.
    #
    # A connected cluster is a Kubernetes cluster that you've connected to
    # your control plane using the [Amazon EKS
    # Connector](https://docs.aws.amazon.com/eks/latest/userguide/eks-connector.html).
    rest_operation deregister_cluster, "DeregisterCluster", ::AWS::EKS::DeregisterClusterRequest, ::AWS::EKS::DeregisterClusterResponse, "DELETE", "/cluster-registrations/{name}", path_shape: "DeregisterClusterRequest",
      errors: [AccessDeniedException, ClientException, ResourceInUseException, ResourceNotFoundException, ServerException, ServiceUnavailableException]

    # Describes an access entry.
    rest_operation describe_access_entry, "DescribeAccessEntry", ::AWS::EKS::DescribeAccessEntryRequest, ::AWS::EKS::DescribeAccessEntryResponse, "GET", "/clusters/{clusterName}/access-entries/{principalArn}", path_shape: "DescribeAccessEntryRequest",
      errors: [InvalidRequestException, ResourceNotFoundException, ServerException]

    # Describes an Amazon EKS add-on.
    rest_operation describe_addon, "DescribeAddon", ::AWS::EKS::DescribeAddonRequest, ::AWS::EKS::DescribeAddonResponse, "GET", "/clusters/{clusterName}/addons/{addonName}", path_shape: "DescribeAddonRequest",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Returns configuration options.
    rest_operation describe_addon_configuration, "DescribeAddonConfiguration", ::AWS::EKS::DescribeAddonConfigurationRequest, ::AWS::EKS::DescribeAddonConfigurationResponse, "GET", "/addons/configuration-schemas",
      errors: [InvalidParameterException, ResourceNotFoundException, ServerException]

    # Describes the versions for an add-on.
    #
    # Information such as the Kubernetes versions that you can use the
    # add-on with, the `owner`, `publisher`, and the `type` of the add-on
    # are returned.
    rest_operation describe_addon_versions, "DescribeAddonVersions", ::AWS::EKS::DescribeAddonVersionsRequest, ::AWS::EKS::DescribeAddonVersionsResponse, "GET", "/addons/supported-versions",
      errors: [InvalidParameterException, ResourceNotFoundException, ServerException]

    # Returns detailed information about a specific managed capability in
    # your Amazon EKS cluster, including its current status, configuration,
    # health information, and any issues that may be affecting its
    # operation.
    rest_operation describe_capability, "DescribeCapability", ::AWS::EKS::DescribeCapabilityRequest, ::AWS::EKS::DescribeCapabilityResponse, "GET", "/clusters/{clusterName}/capabilities/{capabilityName}", path_shape: "DescribeCapabilityRequest",
      errors: [AccessDeniedException, InvalidParameterException, ResourceNotFoundException, ServerException]

    # Returns detailed information about a certificate authority (CA) in
    # your cluster, including its validity period, signing and distribution
    # status, provenance, scheduled auto-activation events, and public
    # certificate data.
    rest_operation describe_certificate_authority, "DescribeCertificateAuthority", ::AWS::EKS::DescribeCertificateAuthorityRequest, ::AWS::EKS::DescribeCertificateAuthorityResponse, "GET", "/clusters/{clusterName}/certificate-authorities/{certificateAuthorityId}", path_shape: "DescribeCertificateAuthorityRequest",
      errors: [ResourceNotFoundException, ServerException, ServiceUnavailableException]

    # Describes an Amazon EKS cluster.
    #
    # The API server endpoint and certificate authority data returned by
    # this operation are required for `kubelet` and `kubectl` to communicate
    # with your Kubernetes API server. For more information, see [Creating
    # or updating a `kubeconfig` file for an Amazon EKS
    # cluster](https://docs.aws.amazon.com/eks/latest/userguide/create-kubeconfig.html).
    #
    # **Note:**
    #
    # The API server endpoint and certificate authority data aren't
    # available until the cluster reaches the `ACTIVE` state.
    rest_operation describe_cluster, "DescribeCluster", ::AWS::EKS::DescribeClusterRequest, ::AWS::EKS::DescribeClusterResponse, "GET", "/clusters/{name}", path_shape: "DescribeClusterRequest",
      errors: [ClientException, ResourceNotFoundException, ServerException, ServiceUnavailableException]

    # Lists available Kubernetes versions for Amazon EKS clusters.
    rest_operation describe_cluster_versions, "DescribeClusterVersions", ::AWS::EKS::DescribeClusterVersionsRequest, ::AWS::EKS::DescribeClusterVersionsResponse, "GET", "/cluster-versions",
      errors: [InvalidParameterException, InvalidRequestException, ServerException]

    # Returns descriptive information about a subscription.
    rest_operation describe_eks_anywhere_subscription, "DescribeEksAnywhereSubscription", ::AWS::EKS::DescribeEksAnywhereSubscriptionRequest, ::AWS::EKS::DescribeEksAnywhereSubscriptionResponse, "GET", "/eks-anywhere-subscriptions/{id}", path_shape: "DescribeEksAnywhereSubscriptionRequest",
      errors: [ClientException, ResourceNotFoundException, ServerException, ServiceUnavailableException]

    # Describes an Fargate profile.
    rest_operation describe_fargate_profile, "DescribeFargateProfile", ::AWS::EKS::DescribeFargateProfileRequest, ::AWS::EKS::DescribeFargateProfileResponse, "GET", "/clusters/{clusterName}/fargate-profiles/{fargateProfileName}", path_shape: "DescribeFargateProfileRequest",
      errors: [ClientException, InvalidParameterException, ResourceNotFoundException, ServerException]

    # Describes an identity provider configuration.
    rest_operation describe_identity_provider_config, "DescribeIdentityProviderConfig", ::AWS::EKS::DescribeIdentityProviderConfigRequest, ::AWS::EKS::DescribeIdentityProviderConfigResponse, "POST", "/clusters/{clusterName}/identity-provider-configs/describe", path_shape: "DescribeIdentityProviderConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, ResourceNotFoundException, ServerException, ServiceUnavailableException]

    # Returns details about an insight that you specify using its ID.
    rest_operation describe_insight, "DescribeInsight", ::AWS::EKS::DescribeInsightRequest, ::AWS::EKS::DescribeInsightResponse, "GET", "/clusters/{clusterName}/insights/{id}", path_shape: "DescribeInsightRequest",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Returns the status of the latest on-demand cluster insights refresh
    # operation.
    rest_operation describe_insights_refresh, "DescribeInsightsRefresh", ::AWS::EKS::DescribeInsightsRefreshRequest, ::AWS::EKS::DescribeInsightsRefreshResponse, "GET", "/clusters/{clusterName}/insights-refresh", path_shape: "DescribeInsightsRefreshRequest",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Describes a managed node group.
    rest_operation describe_nodegroup, "DescribeNodegroup", ::AWS::EKS::DescribeNodegroupRequest, ::AWS::EKS::DescribeNodegroupResponse, "GET", "/clusters/{clusterName}/node-groups/{nodegroupName}", path_shape: "DescribeNodegroupRequest",
      errors: [ClientException, InvalidParameterException, ResourceNotFoundException, ServerException, ServiceUnavailableException]

    # Returns descriptive information about an EKS Pod Identity association.
    #
    # This action requires the ID of the association. You can get the ID
    # from the response to the `CreatePodIdentityAssocation` for newly
    # created associations. Or, you can list the IDs for associations with
    # `ListPodIdentityAssociations` and filter the list by namespace or
    # service account.
    rest_operation describe_pod_identity_association, "DescribePodIdentityAssociation", ::AWS::EKS::DescribePodIdentityAssociationRequest, ::AWS::EKS::DescribePodIdentityAssociationResponse, "GET", "/clusters/{clusterName}/pod-identity-associations/{associationId}", path_shape: "DescribePodIdentityAssociationRequest",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Describes an update to an Amazon EKS resource.
    #
    # When the status of the update is `Successful`, the update is complete.
    # If an update fails, the status is `Failed`, and an error detail
    # explains the reason for the failure.
    rest_operation describe_update, "DescribeUpdate", ::AWS::EKS::DescribeUpdateRequest, ::AWS::EKS::DescribeUpdateResponse, "GET", "/clusters/{name}/updates/{updateId}", path_shape: "DescribeUpdateRequest",
      errors: [ClientException, InvalidParameterException, ResourceNotFoundException, ServerException]

    # Disassociates an access policy from an access entry.
    rest_operation disassociate_access_policy, "DisassociateAccessPolicy", ::AWS::EKS::DisassociateAccessPolicyRequest, ::AWS::EKS::DisassociateAccessPolicyResponse, "DELETE", "/clusters/{clusterName}/access-entries/{principalArn}/access-policies/{policyArn}", path_shape: "DisassociateAccessPolicyRequest",
      errors: [InvalidRequestException, ResourceNotFoundException, ServerException]

    # Disassociates an identity provider configuration from a cluster.
    #
    # If you disassociate an identity provider from your cluster, users
    # included in the provider can no longer access the cluster. However,
    # you can still access the cluster with IAM principals.
    rest_operation disassociate_identity_provider_config, "DisassociateIdentityProviderConfig", ::AWS::EKS::DisassociateIdentityProviderConfigRequest, ::AWS::EKS::DisassociateIdentityProviderConfigResponse, "POST", "/clusters/{clusterName}/identity-provider-configs/disassociate", path_shape: "DisassociateIdentityProviderConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServerException, ThrottlingException],
      idempotency_token: true

    # Lists the access entries for your cluster.
    rest_operation list_access_entries, "ListAccessEntries", ::AWS::EKS::ListAccessEntriesRequest, ::AWS::EKS::ListAccessEntriesResponse, "GET", "/clusters/{clusterName}/access-entries", path_shape: "ListAccessEntriesRequest",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Lists the available access policies.
    rest_operation list_access_policies, "ListAccessPolicies", ::AWS::EKS::ListAccessPoliciesRequest, ::AWS::EKS::ListAccessPoliciesResponse, "GET", "/access-policies",
      errors: [ServerException]

    # Lists the installed add-ons.
    rest_operation list_addons, "ListAddons", ::AWS::EKS::ListAddonsRequest, ::AWS::EKS::ListAddonsResponse, "GET", "/clusters/{clusterName}/addons", path_shape: "ListAddonsRequest",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Lists the access policies associated with an access entry.
    rest_operation list_associated_access_policies, "ListAssociatedAccessPolicies", ::AWS::EKS::ListAssociatedAccessPoliciesRequest, ::AWS::EKS::ListAssociatedAccessPoliciesResponse, "GET", "/clusters/{clusterName}/access-entries/{principalArn}/access-policies", path_shape: "ListAssociatedAccessPoliciesRequest",
      errors: [InvalidRequestException, ResourceNotFoundException, ServerException]

    # Lists all managed capabilities in your Amazon EKS cluster. You can use
    # this operation to get an overview of all capabilities and their
    # current status.
    rest_operation list_capabilities, "ListCapabilities", ::AWS::EKS::ListCapabilitiesRequest, ::AWS::EKS::ListCapabilitiesResponse, "GET", "/clusters/{clusterName}/capabilities", path_shape: "ListCapabilitiesRequest",
      errors: [InvalidParameterException, ServerException]

    # Lists the certificate authorities (CAs) for your cluster. A cluster
    # has at most two certificate authorities: the outgoing CA that's
    # currently signing and, during a rotation, one successor CA.
    rest_operation list_certificate_authorities, "ListCertificateAuthorities", ::AWS::EKS::ListCertificateAuthoritiesRequest, ::AWS::EKS::ListCertificateAuthoritiesResponse, "GET", "/clusters/{clusterName}/certificate-authorities", path_shape: "ListCertificateAuthoritiesRequest",
      errors: [InvalidParameterException, ResourceNotFoundException, ServerException, ServiceUnavailableException]

    # Lists the Amazon EKS clusters in your Amazon Web Services account in
    # the specified Amazon Web Services Region.
    rest_operation list_clusters, "ListClusters", ::AWS::EKS::ListClustersRequest, ::AWS::EKS::ListClustersResponse, "GET", "/clusters",
      errors: [ClientException, InvalidParameterException, ServerException, ServiceUnavailableException]

    # Displays the full description of the subscription.
    rest_operation list_eks_anywhere_subscriptions, "ListEksAnywhereSubscriptions", ::AWS::EKS::ListEksAnywhereSubscriptionsRequest, ::AWS::EKS::ListEksAnywhereSubscriptionsResponse, "GET", "/eks-anywhere-subscriptions",
      errors: [ClientException, InvalidParameterException, ServerException, ServiceUnavailableException]

    # Lists the Fargate profiles associated with the specified cluster in
    # your Amazon Web Services account in the specified Amazon Web Services
    # Region.
    rest_operation list_fargate_profiles, "ListFargateProfiles", ::AWS::EKS::ListFargateProfilesRequest, ::AWS::EKS::ListFargateProfilesResponse, "GET", "/clusters/{clusterName}/fargate-profiles", path_shape: "ListFargateProfilesRequest",
      errors: [ClientException, InvalidParameterException, ResourceNotFoundException, ServerException]

    # Lists the identity provider configurations for your cluster.
    rest_operation list_identity_provider_configs, "ListIdentityProviderConfigs", ::AWS::EKS::ListIdentityProviderConfigsRequest, ::AWS::EKS::ListIdentityProviderConfigsResponse, "GET", "/clusters/{clusterName}/identity-provider-configs", path_shape: "ListIdentityProviderConfigsRequest",
      errors: [ClientException, InvalidParameterException, ResourceNotFoundException, ServerException, ServiceUnavailableException]

    # Returns a list of all insights checked for against the specified
    # cluster. You can filter which insights are returned by category,
    # associated Kubernetes version, and status. The default filter lists
    # all categories and every status.
    #
    # The following lists the available categories:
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
    rest_operation list_insights, "ListInsights", ::AWS::EKS::ListInsightsRequest, ::AWS::EKS::ListInsightsResponse, "POST", "/clusters/{clusterName}/insights", path_shape: "ListInsightsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Lists the managed node groups associated with the specified cluster in
    # your Amazon Web Services account in the specified Amazon Web Services
    # Region. Self-managed node groups aren't listed.
    rest_operation list_nodegroups, "ListNodegroups", ::AWS::EKS::ListNodegroupsRequest, ::AWS::EKS::ListNodegroupsResponse, "GET", "/clusters/{clusterName}/node-groups", path_shape: "ListNodegroupsRequest",
      errors: [ClientException, InvalidParameterException, ResourceNotFoundException, ServerException, ServiceUnavailableException]

    # List the EKS Pod Identity associations in a cluster. You can filter
    # the list by the namespace that the association is in or the service
    # account that the association uses.
    rest_operation list_pod_identity_associations, "ListPodIdentityAssociations", ::AWS::EKS::ListPodIdentityAssociationsRequest, ::AWS::EKS::ListPodIdentityAssociationsResponse, "GET", "/clusters/{clusterName}/pod-identity-associations", path_shape: "ListPodIdentityAssociationsRequest",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # List the tags for an Amazon EKS resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::EKS::ListTagsForResourceRequest, ::AWS::EKS::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, NotFoundException]

    # Lists the updates associated with an Amazon EKS resource in your
    # Amazon Web Services account, in the specified Amazon Web Services
    # Region.
    rest_operation list_updates, "ListUpdates", ::AWS::EKS::ListUpdatesRequest, ::AWS::EKS::ListUpdatesResponse, "GET", "/clusters/{name}/updates", path_shape: "ListUpdatesRequest",
      errors: [ClientException, InvalidParameterException, ResourceNotFoundException, ServerException]

    # Connects a Kubernetes cluster to the Amazon EKS control plane.
    #
    # Any Kubernetes cluster can be connected to the Amazon EKS control
    # plane to view current information about the cluster and its nodes.
    #
    # Cluster connection requires two steps. First, send a
    # [`RegisterClusterRequest`](https://docs.aws.amazon.com/eks/latest/APIReference/API_RegisterClusterRequest.html)
    # to add it to the Amazon EKS control plane.
    #
    # Second, a
    # [Manifest](https://amazon-eks.s3.us-west-2.amazonaws.com/eks-connector/manifests/eks-connector/latest/eks-connector.yaml)
    # containing the `activationID` and `activationCode` must be applied to
    # the Kubernetes cluster through it's native provider to provide
    # visibility.
    #
    # After the manifest is updated and applied, the connected cluster is
    # visible to the Amazon EKS control plane. If the manifest isn't applied
    # within three days, the connected cluster will no longer be visible and
    # must be deregistered using `DeregisterCluster`.
    rest_operation register_cluster, "RegisterCluster", ::AWS::EKS::RegisterClusterRequest, ::AWS::EKS::RegisterClusterResponse, "POST", "/cluster-registrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ResourceInUseException, ResourceLimitExceededException, ResourcePropagationDelayException, ServerException, ServiceUnavailableException],
      idempotency_token: true

    # Initiates an on-demand refresh operation for cluster insights, getting
    # the latest analysis outside of the standard refresh schedule.
    rest_operation start_insights_refresh, "StartInsightsRefresh", ::AWS::EKS::StartInsightsRefreshRequest, ::AWS::EKS::StartInsightsRefreshResponse, "POST", "/clusters/{clusterName}/insights-refresh", path_shape: "StartInsightsRefreshRequest",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException]

    # Associates the specified tags to an Amazon EKS resource with the
    # specified `resourceArn`. If existing tags on a resource are not
    # specified in the request parameters, they aren't changed. When a
    # resource is deleted, the tags associated with that resource are also
    # deleted. Tags that you create for Amazon EKS resources don't propagate
    # to any other resources associated with the cluster. For example, if
    # you tag a cluster with this operation, that tag doesn't automatically
    # propagate to the subnets and nodes associated with the cluster.
    rest_operation tag_resource, "TagResource", ::AWS::EKS::TagResourceRequest, ::AWS::EKS::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException]

    # Deletes specified tags from an Amazon EKS resource.
    rest_operation untag_resource, "UntagResource", ::AWS::EKS::UntagResourceRequest, ::AWS::EKS::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [BadRequestException, NotFoundException]

    # Updates an access entry.
    rest_operation update_access_entry, "UpdateAccessEntry", ::AWS::EKS::UpdateAccessEntryRequest, ::AWS::EKS::UpdateAccessEntryResponse, "POST", "/clusters/{clusterName}/access-entries/{principalArn}", path_shape: "UpdateAccessEntryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException],
      idempotency_token: true

    # Updates an Amazon EKS add-on.
    rest_operation update_addon, "UpdateAddon", ::AWS::EKS::UpdateAddonRequest, ::AWS::EKS::UpdateAddonResponse, "POST", "/clusters/{clusterName}/addons/{addonName}/update", path_shape: "UpdateAddonRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServerException],
      idempotency_token: true

    # Updates the configuration of a managed capability in your Amazon EKS
    # cluster. You can update the IAM role, configuration settings, and
    # delete propagation policy for a capability.
    #
    # When you update a capability, Amazon EKS applies the changes and may
    # restart capability components as needed. The capability remains
    # available during the update process, but some operations may be
    # temporarily unavailable.
    rest_operation update_capability, "UpdateCapability", ::AWS::EKS::UpdateCapabilityRequest, ::AWS::EKS::UpdateCapabilityResponse, "POST", "/clusters/{clusterName}/capabilities/{capabilityName}", path_shape: "UpdateCapabilityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidParameterException, ResourceInUseException, ResourceNotFoundException, ServerException],
      idempotency_token: true

    # Updates an Amazon EKS cluster configuration. Your cluster continues to
    # function during the update. The response output includes an update ID
    # that you can use to track the status of your cluster update with
    # `DescribeUpdate`.
    #
    # You can use this operation to do the following actions:
    #
    # - You can use this API operation to enable or disable exporting the
    #   Kubernetes control plane logs for your cluster to CloudWatch Logs.
    #   By default, cluster control plane logs aren't exported to CloudWatch
    #   Logs. For more information, see [Amazon EKS Cluster control plane
    #   logs](https://docs.aws.amazon.com/eks/latest/userguide/control-plane-logs.html)
    #   in the *Amazon EKS User Guide* . CloudWatch Logs ingestion, archive
    #   storage, and data scanning rates apply to exported control plane
    #   logs. For more information, see [CloudWatch
    #   Pricing](http://aws.amazon.com/cloudwatch/pricing/).
    # - You can also use this API operation to enable or disable public and
    #   private access to your cluster's Kubernetes API server endpoint. By
    #   default, public access is enabled, and private access is disabled.
    #   For more information, see [Cluster API server
    #   endpoint](https://docs.aws.amazon.com/eks/latest/userguide/cluster-endpoint.html)
    #   in the *Amazon EKS User Guide* .
    # - You can also use this API operation to choose different subnets and
    #   security groups for the cluster. You must specify at least two
    #   subnets that are in different Availability Zones. You can't change
    #   which VPC the subnets are from, the subnets must be in the same VPC
    #   as the subnets that the cluster was created with. For more
    #   information about the VPC requirements, see
    #   [https://docs.aws.amazon.com/eks/latest/userguide/network_reqs.html](https://docs.aws.amazon.com/eks/latest/userguide/network_reqs.html)
    #   in the *Amazon EKS User Guide* .
    # - You can also use this API operation to enable or disable ARC zonal
    #   shift. If zonal shift is enabled, Amazon Web Services configures
    #   zonal autoshift for the cluster.
    # - You can also use this API operation to add, change, or remove the
    #   configuration in the cluster for EKS Hybrid Nodes. To remove the
    #   configuration, use the `remoteNetworkConfig` key with an object
    #   containing both subkeys with empty arrays for each. Here is an
    #   inline example: `"remoteNetworkConfig": { "remoteNodeNetworks": [],
    #   "remotePodNetworks": [] }`.
    #
    # Cluster updates are asynchronous, and they should finish within a few
    # minutes. During an update, the cluster status moves to `UPDATING`
    # (this status transition is eventually consistent). When the update is
    # complete (either `Failed` or `Successful`), the cluster status moves
    # to `Active`.
    rest_operation update_cluster_config, "UpdateClusterConfig", ::AWS::EKS::UpdateClusterConfigRequest, ::AWS::EKS::UpdateClusterConfigResponse, "POST", "/clusters/{name}/update-config", path_shape: "UpdateClusterConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServerException, ThrottlingException],
      idempotency_token: true

    # Updates an Amazon EKS cluster to the specified Kubernetes version.
    # Your cluster continues to function during the update. The response
    # output includes an update ID that you can use to track the status of
    # your cluster update with the
    # [`DescribeUpdate`](https://docs.aws.amazon.com/eks/latest/APIReference/API_DescribeUpdate.html)
    # API operation.
    #
    # Cluster updates are asynchronous, and they should finish within a few
    # minutes. During an update, the cluster status moves to `UPDATING`
    # (this status transition is eventually consistent). When the update is
    # complete (either `Failed` or `Successful`), the cluster status moves
    # to `Active`.
    #
    # If your cluster has managed node groups attached to it, all of your
    # node groups' Kubernetes versions must match the cluster's Kubernetes
    # version in order to update the cluster to a new Kubernetes version.
    rest_operation update_cluster_version, "UpdateClusterVersion", ::AWS::EKS::UpdateClusterVersionRequest, ::AWS::EKS::UpdateClusterVersionResponse, "POST", "/clusters/{name}/updates", path_shape: "UpdateClusterVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, InvalidStateException, ResourceInUseException, ResourceNotFoundException, ServerException, ThrottlingException],
      idempotency_token: true

    # Update an EKS Anywhere Subscription. Only auto renewal and tags can be
    # updated after subscription creation.
    rest_operation update_eks_anywhere_subscription, "UpdateEksAnywhereSubscription", ::AWS::EKS::UpdateEksAnywhereSubscriptionRequest, ::AWS::EKS::UpdateEksAnywhereSubscriptionResponse, "POST", "/eks-anywhere-subscriptions/{id}", path_shape: "UpdateEksAnywhereSubscriptionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException],
      idempotency_token: true

    # Updates an Amazon EKS managed node group configuration. Your node
    # group continues to function during the update. The response output
    # includes an update ID that you can use to track the status of your
    # node group update with the
    # [`DescribeUpdate`](https://docs.aws.amazon.com/eks/latest/APIReference/API_DescribeUpdate.html)
    # API operation. You can update the Kubernetes labels and taints for a
    # node group and the scaling and version update configuration.
    rest_operation update_nodegroup_config, "UpdateNodegroupConfig", ::AWS::EKS::UpdateNodegroupConfigRequest, ::AWS::EKS::UpdateNodegroupConfigResponse, "POST", "/clusters/{clusterName}/node-groups/{nodegroupName}/update-config", path_shape: "UpdateNodegroupConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServerException],
      idempotency_token: true

    # Updates the Kubernetes version or AMI version of an Amazon EKS managed
    # node group.
    #
    # You can update a node group using a launch template only if the node
    # group was originally deployed with a launch template. Additionally,
    # the launch template ID or name must match what was used when the node
    # group was created. You can update the launch template version with
    # necessary changes.
    #
    # If you need to update a custom AMI in a node group that was deployed
    # with a launch template, then update your custom AMI, specify the new
    # ID in a new version of the launch template, and then update the node
    # group to the new version of the launch template.
    #
    # If you update without a launch template, then you can update to the
    # latest available AMI version of a node group's current Kubernetes
    # version by not specifying a Kubernetes version in the request. You can
    # update to the latest AMI version of your cluster's current Kubernetes
    # version by specifying your cluster's Kubernetes version in the
    # request. For information about Linux versions, see [Amazon EKS
    # optimized Amazon Linux AMI
    # versions](https://docs.aws.amazon.com/eks/latest/userguide/eks-linux-ami-versions.html)
    # in the *Amazon EKS User Guide*. For information about Windows
    # versions, see [Amazon EKS optimized Windows AMI
    # versions](https://docs.aws.amazon.com/eks/latest/userguide/eks-ami-versions-windows.html)
    # in the *Amazon EKS User Guide*.
    #
    # You cannot roll back a node group to an earlier Kubernetes version or
    # AMI version.
    #
    # When a node in a managed node group is terminated due to a scaling
    # action or update, every `Pod` on that node is drained first. Amazon
    # EKS attempts to drain the nodes gracefully and will fail if it is
    # unable to do so. You can `force` the update if Amazon EKS is unable to
    # drain the nodes as a result of a `Pod` disruption budget issue.
    rest_operation update_nodegroup_version, "UpdateNodegroupVersion", ::AWS::EKS::UpdateNodegroupVersionRequest, ::AWS::EKS::UpdateNodegroupVersionResponse, "POST", "/clusters/{clusterName}/node-groups/{nodegroupName}/update-version", path_shape: "UpdateNodegroupVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServerException],
      idempotency_token: true

    # Updates a EKS Pod Identity association. In an update, you can change
    # the IAM role, the target IAM role, `disableSessionTags`, or
    # `workloadIdentityConfig`. You must change at least one of these in an
    # update. An association can't be moved between clusters, namespaces, or
    # service accounts. If you need to edit the namespace or service
    # account, you need to delete the association and then create a new
    # association with your desired settings.
    #
    # Similar to Amazon Web Services IAM behavior, EKS Pod Identity
    # associations are eventually consistent, and may take several seconds
    # to be effective after the initial API call returns successfully. You
    # must design your applications to account for these potential delays.
    # We recommend that you don’t include association create/updates in
    # the critical, high-availability code paths of your application.
    # Instead, make changes in a separate initialization or setup routine
    # that you run less frequently.
    #
    # You can set a *target IAM role* in the same or a different account for
    # advanced scenarios. With a target role, EKS Pod Identity automatically
    # performs two role assumptions in sequence: first assuming the role in
    # the association that is in this account, then using those credentials
    # to assume the target IAM role. This process provides your Pod with
    # temporary credentials that have the permissions defined in the target
    # role, allowing secure access to resources in another Amazon Web
    # Services account.
    rest_operation update_pod_identity_association, "UpdatePodIdentityAssociation", ::AWS::EKS::UpdatePodIdentityAssociationRequest, ::AWS::EKS::UpdatePodIdentityAssociationResponse, "POST", "/clusters/{clusterName}/pod-identity-associations/{associationId}", path_shape: "UpdatePodIdentityAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServerException],
      idempotency_token: true

    def describe_addon_versions_pages(input : DescribeAddonVersionsRequest) : ::Iterator(DescribeAddonVersionsResponse)
      Paginators::DescribeAddonVersions.new(self, input)
    end

    define_kwargs_overload(:describe_addon_versions_pages, DescribeAddonVersionsRequest, ::Iterator(DescribeAddonVersionsResponse))

    def describe_addon_versions_each_item(input : DescribeAddonVersionsRequest) : ::Iterator(AddonInfo)
      describe_addon_versions_pages(input).flat_map do |page|
        page.addons || ::Array(AddonInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_addon_versions_each_item, DescribeAddonVersionsRequest, ::Iterator(AddonInfo))

    def describe_cluster_versions_pages(input : DescribeClusterVersionsRequest) : ::Iterator(DescribeClusterVersionsResponse)
      Paginators::DescribeClusterVersions.new(self, input)
    end

    define_kwargs_overload(:describe_cluster_versions_pages, DescribeClusterVersionsRequest, ::Iterator(DescribeClusterVersionsResponse))

    def describe_cluster_versions_each_item(input : DescribeClusterVersionsRequest) : ::Iterator(ClusterVersionInformation)
      describe_cluster_versions_pages(input).flat_map do |page|
        page.cluster_versions || ::Array(ClusterVersionInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cluster_versions_each_item, DescribeClusterVersionsRequest, ::Iterator(ClusterVersionInformation))

    def list_access_entries_pages(input : ListAccessEntriesRequest) : ::Iterator(ListAccessEntriesResponse)
      Paginators::ListAccessEntries.new(self, input)
    end

    define_kwargs_overload(:list_access_entries_pages, ListAccessEntriesRequest, ::Iterator(ListAccessEntriesResponse))

    def list_access_entries_each_item(input : ListAccessEntriesRequest) : ::Iterator(::String)
      list_access_entries_pages(input).flat_map do |page|
        page.access_entries || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_entries_each_item, ListAccessEntriesRequest, ::Iterator(::String))

    def list_access_policies_pages(input : ListAccessPoliciesRequest) : ::Iterator(ListAccessPoliciesResponse)
      Paginators::ListAccessPolicies.new(self, input)
    end

    define_kwargs_overload(:list_access_policies_pages, ListAccessPoliciesRequest, ::Iterator(ListAccessPoliciesResponse))

    def list_access_policies_each_item(input : ListAccessPoliciesRequest) : ::Iterator(AccessPolicy)
      list_access_policies_pages(input).flat_map do |page|
        page.access_policies || ::Array(AccessPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_policies_each_item, ListAccessPoliciesRequest, ::Iterator(AccessPolicy))

    def list_addons_pages(input : ListAddonsRequest) : ::Iterator(ListAddonsResponse)
      Paginators::ListAddons.new(self, input)
    end

    define_kwargs_overload(:list_addons_pages, ListAddonsRequest, ::Iterator(ListAddonsResponse))

    def list_addons_each_item(input : ListAddonsRequest) : ::Iterator(::String)
      list_addons_pages(input).flat_map do |page|
        page.addons || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_addons_each_item, ListAddonsRequest, ::Iterator(::String))

    def list_associated_access_policies_pages(input : ListAssociatedAccessPoliciesRequest) : ::Iterator(ListAssociatedAccessPoliciesResponse)
      Paginators::ListAssociatedAccessPolicies.new(self, input)
    end

    define_kwargs_overload(:list_associated_access_policies_pages, ListAssociatedAccessPoliciesRequest, ::Iterator(ListAssociatedAccessPoliciesResponse))

    def list_associated_access_policies_each_item(input : ListAssociatedAccessPoliciesRequest) : ::Iterator(AssociatedAccessPolicy)
      list_associated_access_policies_pages(input).flat_map do |page|
        page.associated_access_policies || ::Array(AssociatedAccessPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associated_access_policies_each_item, ListAssociatedAccessPoliciesRequest, ::Iterator(AssociatedAccessPolicy))

    def list_capabilities_pages(input : ListCapabilitiesRequest) : ::Iterator(ListCapabilitiesResponse)
      Paginators::ListCapabilities.new(self, input)
    end

    define_kwargs_overload(:list_capabilities_pages, ListCapabilitiesRequest, ::Iterator(ListCapabilitiesResponse))

    def list_capabilities_each_item(input : ListCapabilitiesRequest) : ::Iterator(CapabilitySummary)
      list_capabilities_pages(input).flat_map do |page|
        page.capabilities || ::Array(CapabilitySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_capabilities_each_item, ListCapabilitiesRequest, ::Iterator(CapabilitySummary))

    def list_certificate_authorities_pages(input : ListCertificateAuthoritiesRequest) : ::Iterator(ListCertificateAuthoritiesResponse)
      Paginators::ListCertificateAuthorities.new(self, input)
    end

    define_kwargs_overload(:list_certificate_authorities_pages, ListCertificateAuthoritiesRequest, ::Iterator(ListCertificateAuthoritiesResponse))

    def list_certificate_authorities_each_item(input : ListCertificateAuthoritiesRequest) : ::Iterator(CertificateAuthoritySummary)
      list_certificate_authorities_pages(input).flat_map do |page|
        page.certificate_authorities || ::Array(CertificateAuthoritySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificate_authorities_each_item, ListCertificateAuthoritiesRequest, ::Iterator(CertificateAuthoritySummary))

    def list_clusters_pages(input : ListClustersRequest) : ::Iterator(ListClustersResponse)
      Paginators::ListClusters.new(self, input)
    end

    define_kwargs_overload(:list_clusters_pages, ListClustersRequest, ::Iterator(ListClustersResponse))

    def list_clusters_each_item(input : ListClustersRequest) : ::Iterator(::String)
      list_clusters_pages(input).flat_map do |page|
        page.clusters || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_clusters_each_item, ListClustersRequest, ::Iterator(::String))

    def list_eks_anywhere_subscriptions_pages(input : ListEksAnywhereSubscriptionsRequest) : ::Iterator(ListEksAnywhereSubscriptionsResponse)
      Paginators::ListEksAnywhereSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_eks_anywhere_subscriptions_pages, ListEksAnywhereSubscriptionsRequest, ::Iterator(ListEksAnywhereSubscriptionsResponse))

    def list_eks_anywhere_subscriptions_each_item(input : ListEksAnywhereSubscriptionsRequest) : ::Iterator(EksAnywhereSubscription)
      list_eks_anywhere_subscriptions_pages(input).flat_map do |page|
        page.subscriptions || ::Array(EksAnywhereSubscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_eks_anywhere_subscriptions_each_item, ListEksAnywhereSubscriptionsRequest, ::Iterator(EksAnywhereSubscription))

    def list_fargate_profiles_pages(input : ListFargateProfilesRequest) : ::Iterator(ListFargateProfilesResponse)
      Paginators::ListFargateProfiles.new(self, input)
    end

    define_kwargs_overload(:list_fargate_profiles_pages, ListFargateProfilesRequest, ::Iterator(ListFargateProfilesResponse))

    def list_fargate_profiles_each_item(input : ListFargateProfilesRequest) : ::Iterator(::String)
      list_fargate_profiles_pages(input).flat_map do |page|
        page.fargate_profile_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fargate_profiles_each_item, ListFargateProfilesRequest, ::Iterator(::String))

    def list_identity_provider_configs_pages(input : ListIdentityProviderConfigsRequest) : ::Iterator(ListIdentityProviderConfigsResponse)
      Paginators::ListIdentityProviderConfigs.new(self, input)
    end

    define_kwargs_overload(:list_identity_provider_configs_pages, ListIdentityProviderConfigsRequest, ::Iterator(ListIdentityProviderConfigsResponse))

    def list_identity_provider_configs_each_item(input : ListIdentityProviderConfigsRequest) : ::Iterator(IdentityProviderConfig)
      list_identity_provider_configs_pages(input).flat_map do |page|
        page.identity_provider_configs || ::Array(IdentityProviderConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_identity_provider_configs_each_item, ListIdentityProviderConfigsRequest, ::Iterator(IdentityProviderConfig))

    def list_insights_pages(input : ListInsightsRequest) : ::Iterator(ListInsightsResponse)
      Paginators::ListInsights.new(self, input)
    end

    define_kwargs_overload(:list_insights_pages, ListInsightsRequest, ::Iterator(ListInsightsResponse))

    def list_insights_each_item(input : ListInsightsRequest) : ::Iterator(InsightSummary)
      list_insights_pages(input).flat_map do |page|
        page.insights || ::Array(InsightSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_insights_each_item, ListInsightsRequest, ::Iterator(InsightSummary))

    def list_nodegroups_pages(input : ListNodegroupsRequest) : ::Iterator(ListNodegroupsResponse)
      Paginators::ListNodegroups.new(self, input)
    end

    define_kwargs_overload(:list_nodegroups_pages, ListNodegroupsRequest, ::Iterator(ListNodegroupsResponse))

    def list_nodegroups_each_item(input : ListNodegroupsRequest) : ::Iterator(::String)
      list_nodegroups_pages(input).flat_map do |page|
        page.nodegroups || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_nodegroups_each_item, ListNodegroupsRequest, ::Iterator(::String))

    def list_pod_identity_associations_pages(input : ListPodIdentityAssociationsRequest) : ::Iterator(ListPodIdentityAssociationsResponse)
      Paginators::ListPodIdentityAssociations.new(self, input)
    end

    define_kwargs_overload(:list_pod_identity_associations_pages, ListPodIdentityAssociationsRequest, ::Iterator(ListPodIdentityAssociationsResponse))

    def list_pod_identity_associations_each_item(input : ListPodIdentityAssociationsRequest) : ::Iterator(PodIdentityAssociationSummary)
      list_pod_identity_associations_pages(input).flat_map do |page|
        page.associations || ::Array(PodIdentityAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pod_identity_associations_each_item, ListPodIdentityAssociationsRequest, ::Iterator(PodIdentityAssociationSummary))

    def list_updates_pages(input : ListUpdatesRequest) : ::Iterator(ListUpdatesResponse)
      Paginators::ListUpdates.new(self, input)
    end

    define_kwargs_overload(:list_updates_pages, ListUpdatesRequest, ::Iterator(ListUpdatesResponse))

    def list_updates_each_item(input : ListUpdatesRequest) : ::Iterator(::String)
      list_updates_pages(input).flat_map do |page|
        page.update_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_updates_each_item, ListUpdatesRequest, ::Iterator(::String))

    def wait_until_addon_active(input : DescribeAddonRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeAddonResponse
      AWS::Waiters.poll(
        waiter_name: "AddonActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeAddonResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_addon(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.addon).try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.addon).try(&.status).try { |__v| __v.to_s == "DEGRADED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.addon).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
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
      end.as(DescribeAddonResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_addon_active, DescribeAddonRequest, DescribeAddonResponse)

    def wait_until_addon_deleted(input : DescribeAddonRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "AddonDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeAddonResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_addon(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.addon).try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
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

    define_kwargs_overload_for_waiter(:wait_until_addon_deleted, DescribeAddonRequest, ::Nil)

    def wait_until_cluster_active(input : DescribeClusterRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeClusterResponse
      AWS::Waiters.poll(
        waiter_name: "ClusterActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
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
      end.as(DescribeClusterResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_active, DescribeClusterRequest, DescribeClusterResponse)

    def wait_until_cluster_deleted(input : DescribeClusterRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ClusterDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try { |__v| __v.to_s == "PENDING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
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

    define_kwargs_overload_for_waiter(:wait_until_cluster_deleted, DescribeClusterRequest, ::Nil)

    def wait_until_fargate_profile_active(input : DescribeFargateProfileRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeFargateProfileResponse
      AWS::Waiters.poll(
        waiter_name: "FargateProfileActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFargateProfileResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_fargate_profile(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.fargate_profile).try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.fargate_profile).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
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
      end.as(DescribeFargateProfileResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_fargate_profile_active, DescribeFargateProfileRequest, DescribeFargateProfileResponse)

    def wait_until_fargate_profile_deleted(input : DescribeFargateProfileRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "FargateProfileDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFargateProfileResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_fargate_profile(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.fargate_profile).try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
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

    define_kwargs_overload_for_waiter(:wait_until_fargate_profile_deleted, DescribeFargateProfileRequest, ::Nil)

    def wait_until_nodegroup_active(input : DescribeNodegroupRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeNodegroupResponse
      AWS::Waiters.poll(
        waiter_name: "NodegroupActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeNodegroupResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_nodegroup(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.nodegroup).try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.nodegroup).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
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
      end.as(DescribeNodegroupResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_nodegroup_active, DescribeNodegroupRequest, DescribeNodegroupResponse)

    def wait_until_nodegroup_deleted(input : DescribeNodegroupRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "NodegroupDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeNodegroupResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_nodegroup(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.nodegroup).try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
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

    define_kwargs_overload_for_waiter(:wait_until_nodegroup_deleted, DescribeNodegroupRequest, ::Nil)

    def wait_until_certificate_authority_update_complete(input : DescribeUpdateRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeUpdateResponse
      AWS::Waiters.poll(
        waiter_name: "CertificateAuthorityUpdateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeUpdateResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_update(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.update).try(&.status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.update).try(&.status).try { |__v| __v.to_s == "Cancelled" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.update).try(&.status).try { |__v| __v.to_s == "Successful" }))))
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
      end.as(DescribeUpdateResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_certificate_authority_update_complete, DescribeUpdateRequest, DescribeUpdateResponse)
    OPERATIONS = {
      {name: :activate_certificate_authority, input: ActivateCertificateAuthorityRequest, output: ActivateCertificateAuthorityResponse, kind: :request},
      {name: :associate_access_policy, input: AssociateAccessPolicyRequest, output: AssociateAccessPolicyResponse, kind: :request},
      {name: :associate_encryption_config, input: AssociateEncryptionConfigRequest, output: AssociateEncryptionConfigResponse, kind: :request},
      {name: :associate_identity_provider_config, input: AssociateIdentityProviderConfigRequest, output: AssociateIdentityProviderConfigResponse, kind: :request},
      {name: :cancel_update, input: CancelUpdateRequest, output: CancelUpdateResponse, kind: :request},
      {name: :create_access_entry, input: CreateAccessEntryRequest, output: CreateAccessEntryResponse, kind: :request},
      {name: :create_addon, input: CreateAddonRequest, output: CreateAddonResponse, kind: :request},
      {name: :create_capability, input: CreateCapabilityRequest, output: CreateCapabilityResponse, kind: :request},
      {name: :create_certificate_authority, input: CreateCertificateAuthorityRequest, output: CreateCertificateAuthorityResponse, kind: :request},
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :create_eks_anywhere_subscription, input: CreateEksAnywhereSubscriptionRequest, output: CreateEksAnywhereSubscriptionResponse, kind: :request},
      {name: :create_fargate_profile, input: CreateFargateProfileRequest, output: CreateFargateProfileResponse, kind: :request},
      {name: :create_nodegroup, input: CreateNodegroupRequest, output: CreateNodegroupResponse, kind: :request},
      {name: :create_pod_identity_association, input: CreatePodIdentityAssociationRequest, output: CreatePodIdentityAssociationResponse, kind: :request},
      {name: :delete_access_entry, input: DeleteAccessEntryRequest, output: DeleteAccessEntryResponse, kind: :request},
      {name: :delete_addon, input: DeleteAddonRequest, output: DeleteAddonResponse, kind: :request},
      {name: :delete_capability, input: DeleteCapabilityRequest, output: DeleteCapabilityResponse, kind: :request},
      {name: :delete_certificate_authority, input: DeleteCertificateAuthorityRequest, output: DeleteCertificateAuthorityResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :delete_eks_anywhere_subscription, input: DeleteEksAnywhereSubscriptionRequest, output: DeleteEksAnywhereSubscriptionResponse, kind: :request},
      {name: :delete_fargate_profile, input: DeleteFargateProfileRequest, output: DeleteFargateProfileResponse, kind: :request},
      {name: :delete_nodegroup, input: DeleteNodegroupRequest, output: DeleteNodegroupResponse, kind: :request},
      {name: :delete_pod_identity_association, input: DeletePodIdentityAssociationRequest, output: DeletePodIdentityAssociationResponse, kind: :request},
      {name: :deregister_cluster, input: DeregisterClusterRequest, output: DeregisterClusterResponse, kind: :request},
      {name: :describe_access_entry, input: DescribeAccessEntryRequest, output: DescribeAccessEntryResponse, kind: :request},
      {name: :describe_addon, input: DescribeAddonRequest, output: DescribeAddonResponse, kind: :request},
      {name: :describe_addon_configuration, input: DescribeAddonConfigurationRequest, output: DescribeAddonConfigurationResponse, kind: :request},
      {name: :describe_addon_versions, input: DescribeAddonVersionsRequest, output: DescribeAddonVersionsResponse, kind: :request},
      {name: :describe_capability, input: DescribeCapabilityRequest, output: DescribeCapabilityResponse, kind: :request},
      {name: :describe_certificate_authority, input: DescribeCertificateAuthorityRequest, output: DescribeCertificateAuthorityResponse, kind: :request},
      {name: :describe_cluster, input: DescribeClusterRequest, output: DescribeClusterResponse, kind: :request},
      {name: :describe_cluster_versions, input: DescribeClusterVersionsRequest, output: DescribeClusterVersionsResponse, kind: :request},
      {name: :describe_eks_anywhere_subscription, input: DescribeEksAnywhereSubscriptionRequest, output: DescribeEksAnywhereSubscriptionResponse, kind: :request},
      {name: :describe_fargate_profile, input: DescribeFargateProfileRequest, output: DescribeFargateProfileResponse, kind: :request},
      {name: :describe_identity_provider_config, input: DescribeIdentityProviderConfigRequest, output: DescribeIdentityProviderConfigResponse, kind: :request},
      {name: :describe_insight, input: DescribeInsightRequest, output: DescribeInsightResponse, kind: :request},
      {name: :describe_insights_refresh, input: DescribeInsightsRefreshRequest, output: DescribeInsightsRefreshResponse, kind: :request},
      {name: :describe_nodegroup, input: DescribeNodegroupRequest, output: DescribeNodegroupResponse, kind: :request},
      {name: :describe_pod_identity_association, input: DescribePodIdentityAssociationRequest, output: DescribePodIdentityAssociationResponse, kind: :request},
      {name: :describe_update, input: DescribeUpdateRequest, output: DescribeUpdateResponse, kind: :request},
      {name: :disassociate_access_policy, input: DisassociateAccessPolicyRequest, output: DisassociateAccessPolicyResponse, kind: :request},
      {name: :disassociate_identity_provider_config, input: DisassociateIdentityProviderConfigRequest, output: DisassociateIdentityProviderConfigResponse, kind: :request},
      {name: :list_access_entries, input: ListAccessEntriesRequest, output: ListAccessEntriesResponse, kind: :request},
      {name: :list_access_policies, input: ListAccessPoliciesRequest, output: ListAccessPoliciesResponse, kind: :request},
      {name: :list_addons, input: ListAddonsRequest, output: ListAddonsResponse, kind: :request},
      {name: :list_associated_access_policies, input: ListAssociatedAccessPoliciesRequest, output: ListAssociatedAccessPoliciesResponse, kind: :request},
      {name: :list_capabilities, input: ListCapabilitiesRequest, output: ListCapabilitiesResponse, kind: :request},
      {name: :list_certificate_authorities, input: ListCertificateAuthoritiesRequest, output: ListCertificateAuthoritiesResponse, kind: :request},
      {name: :list_clusters, input: ListClustersRequest, output: ListClustersResponse, kind: :request},
      {name: :list_eks_anywhere_subscriptions, input: ListEksAnywhereSubscriptionsRequest, output: ListEksAnywhereSubscriptionsResponse, kind: :request},
      {name: :list_fargate_profiles, input: ListFargateProfilesRequest, output: ListFargateProfilesResponse, kind: :request},
      {name: :list_identity_provider_configs, input: ListIdentityProviderConfigsRequest, output: ListIdentityProviderConfigsResponse, kind: :request},
      {name: :list_insights, input: ListInsightsRequest, output: ListInsightsResponse, kind: :request},
      {name: :list_nodegroups, input: ListNodegroupsRequest, output: ListNodegroupsResponse, kind: :request},
      {name: :list_pod_identity_associations, input: ListPodIdentityAssociationsRequest, output: ListPodIdentityAssociationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_updates, input: ListUpdatesRequest, output: ListUpdatesResponse, kind: :request},
      {name: :register_cluster, input: RegisterClusterRequest, output: RegisterClusterResponse, kind: :request},
      {name: :start_insights_refresh, input: StartInsightsRefreshRequest, output: StartInsightsRefreshResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_access_entry, input: UpdateAccessEntryRequest, output: UpdateAccessEntryResponse, kind: :request},
      {name: :update_addon, input: UpdateAddonRequest, output: UpdateAddonResponse, kind: :request},
      {name: :update_capability, input: UpdateCapabilityRequest, output: UpdateCapabilityResponse, kind: :request},
      {name: :update_cluster_config, input: UpdateClusterConfigRequest, output: UpdateClusterConfigResponse, kind: :request},
      {name: :update_cluster_version, input: UpdateClusterVersionRequest, output: UpdateClusterVersionResponse, kind: :request},
      {name: :update_eks_anywhere_subscription, input: UpdateEksAnywhereSubscriptionRequest, output: UpdateEksAnywhereSubscriptionResponse, kind: :request},
      {name: :update_nodegroup_config, input: UpdateNodegroupConfigRequest, output: UpdateNodegroupConfigResponse, kind: :request},
      {name: :update_nodegroup_version, input: UpdateNodegroupVersionRequest, output: UpdateNodegroupVersionResponse, kind: :request},
      {name: :update_pod_identity_association, input: UpdatePodIdentityAssociationRequest, output: UpdatePodIdentityAssociationResponse, kind: :request},
    }
  end
end
