require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::CloudHSMV2
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("BaldrApiService", "cloudhsmv2", config, signing_name: "cloudhsm", sdk_id: "CloudHSM V2")
    end

    # Copy an CloudHSM cluster backup to a different region.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM backup in a different Amazon Web Services account.
    cbor_operation copy_backup_to_region, "CopyBackupToRegion", ::AWS::CloudHSMV2::CopyBackupToRegionRequest, ::AWS::CloudHSMV2::CopyBackupToRegionResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException, CloudHsmTagException]

    # Creates a new CloudHSM cluster.
    #
    # **Cross-account use:** Yes. To perform this operation with an CloudHSM
    # backup in a different AWS account, specify the full backup ARN in the
    # value of the SourceBackupId parameter.
    cbor_operation create_cluster, "CreateCluster", ::AWS::CloudHSMV2::CreateClusterRequest, ::AWS::CloudHSMV2::CreateClusterResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException, CloudHsmTagException]

    # Creates a new hardware security module (HSM) in the specified CloudHSM
    # cluster.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM cluster in a different Amazon Web Service account.
    cbor_operation create_hsm, "CreateHsm", ::AWS::CloudHSMV2::CreateHsmRequest, ::AWS::CloudHSMV2::CreateHsmResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException]

    # Deletes a specified CloudHSM backup. A backup can be restored up to 7
    # days after the DeleteBackup request is made. For more information on
    # restoring a backup, see RestoreBackup.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM backup in a different Amazon Web Services account.
    cbor_operation delete_backup, "DeleteBackup", ::AWS::CloudHSMV2::DeleteBackupRequest, ::AWS::CloudHSMV2::DeleteBackupResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException]

    # Deletes the specified CloudHSM cluster. Before you can delete a
    # cluster, you must delete all HSMs in the cluster. To see if the
    # cluster contains any HSMs, use DescribeClusters. To delete an HSM, use
    # DeleteHsm.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM cluster in a different Amazon Web Services account.
    cbor_operation delete_cluster, "DeleteCluster", ::AWS::CloudHSMV2::DeleteClusterRequest, ::AWS::CloudHSMV2::DeleteClusterResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException, CloudHsmTagException]

    # Deletes the specified HSM. To specify an HSM, you can use its
    # identifier (ID), the IP address of the HSM's elastic network interface
    # (ENI), or the ID of the HSM's ENI. You need to specify only one of
    # these values. To find these values, use DescribeClusters.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM hsm in a different Amazon Web Services account.
    cbor_operation delete_hsm, "DeleteHsm", ::AWS::CloudHSMV2::DeleteHsmRequest, ::AWS::CloudHSMV2::DeleteHsmResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException]

    # Deletes an CloudHSM resource policy. Deleting a resource policy will
    # result in the resource being unshared and removed from any RAM
    # resource shares. Deleting the resource policy attached to a backup
    # will not impact any clusters created from that backup.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM resource in a different Amazon Web Services account.
    cbor_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::CloudHSMV2::DeleteResourcePolicyRequest, ::AWS::CloudHSMV2::DeleteResourcePolicyResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException]

    # Gets information about backups of CloudHSM clusters. Lists either the
    # backups you own or the backups shared with you when the Shared
    # parameter is true.
    #
    # This is a paginated operation, which means that each response might
    # contain only a subset of all the backups. When the response contains
    # only a subset of backups, it includes a `NextToken` value. Use this
    # value in a subsequent `DescribeBackups` request to get more backups.
    # When you receive a response with no `NextToken` (or an empty or null
    # value), that means there are no more backups to get.
    #
    # **Cross-account use:** Yes. Customers can describe backups in other
    # Amazon Web Services accounts that are shared with them.
    cbor_operation describe_backups, "DescribeBackups", ::AWS::CloudHSMV2::DescribeBackupsRequest, ::AWS::CloudHSMV2::DescribeBackupsResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException, CloudHsmTagException]

    # Gets information about CloudHSM clusters.
    #
    # This is a paginated operation, which means that each response might
    # contain only a subset of all the clusters. When the response contains
    # only a subset of clusters, it includes a `NextToken` value. Use this
    # value in a subsequent `DescribeClusters` request to get more clusters.
    # When you receive a response with no `NextToken` (or an empty or null
    # value), that means there are no more clusters to get.
    #
    # **Cross-account use:** No. You cannot perform this operation on
    # CloudHSM clusters in a different Amazon Web Services account.
    cbor_operation describe_clusters, "DescribeClusters", ::AWS::CloudHSMV2::DescribeClustersRequest, ::AWS::CloudHSMV2::DescribeClustersResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmServiceException, CloudHsmTagException]

    # Retrieves the resource policy document attached to a given resource.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM resource in a different Amazon Web Services account.
    cbor_operation get_resource_policy, "GetResourcePolicy", ::AWS::CloudHSMV2::GetResourcePolicyRequest, ::AWS::CloudHSMV2::GetResourcePolicyResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException]

    # Claims an CloudHSM cluster by submitting the cluster certificate
    # issued by your issuing certificate authority (CA) and the CA's root
    # certificate. Before you can claim a cluster, you must sign the
    # cluster's certificate signing request (CSR) with your issuing CA. To
    # get the cluster's CSR, use DescribeClusters.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM cluster in a different Amazon Web Services account.
    cbor_operation initialize_cluster, "InitializeCluster", ::AWS::CloudHSMV2::InitializeClusterRequest, ::AWS::CloudHSMV2::InitializeClusterResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException]

    # Gets a list of tags for the specified CloudHSM cluster.
    #
    # This is a paginated operation, which means that each response might
    # contain only a subset of all the tags. When the response contains only
    # a subset of tags, it includes a `NextToken` value. Use this value in a
    # subsequent `ListTags` request to get more tags. When you receive a
    # response with no `NextToken` (or an empty or null value), that means
    # there are no more tags to get.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM resource in a different Amazon Web Services account.
    cbor_operation list_tags, "ListTags", ::AWS::CloudHSMV2::ListTagsRequest, ::AWS::CloudHSMV2::ListTagsResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException, CloudHsmTagException]

    # Modifies attributes for CloudHSM backup.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM backup in a different Amazon Web Services account.
    cbor_operation modify_backup_attributes, "ModifyBackupAttributes", ::AWS::CloudHSMV2::ModifyBackupAttributesRequest, ::AWS::CloudHSMV2::ModifyBackupAttributesResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException]

    # Modifies CloudHSM cluster.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM cluster in a different Amazon Web Services account.
    cbor_operation modify_cluster, "ModifyCluster", ::AWS::CloudHSMV2::ModifyClusterRequest, ::AWS::CloudHSMV2::ModifyClusterResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException]

    # Creates or updates an CloudHSM resource policy. A resource policy
    # helps you to define the IAM entity (for example, an Amazon Web
    # Services account) that can manage your CloudHSM resources. The
    # following resources support CloudHSM resource policies:
    #
    # - Backup - The resource policy allows you to describe the backup and
    #   restore a cluster from the backup in another Amazon Web Services
    #   account.
    #
    # In order to share a backup, it must be in a 'READY' state and you must
    # own it.
    #
    # **Important:**
    #
    # While you can share a backup using the CloudHSM PutResourcePolicy
    # operation, we recommend using Resource Access Manager (RAM) instead.
    # Using RAM provides multiple benefits as it creates the policy for you,
    # allows multiple resources to be shared at one time, and increases the
    # discoverability of shared resources. If you use PutResourcePolicy and
    # want consumers to be able to describe the backups you share with them,
    # you must promote the backup to a standard RAM Resource Share using the
    # RAM PromoteResourceShareCreatedFromPolicy API operation.
    #
    # For more information, see [Working with shared
    # backups](https://docs.aws.amazon.com/cloudhsm/latest/userguide/sharing.html)
    # in the CloudHSM User Guide
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM resource in a different Amazon Web Services account.
    cbor_operation put_resource_policy, "PutResourcePolicy", ::AWS::CloudHSMV2::PutResourcePolicyRequest, ::AWS::CloudHSMV2::PutResourcePolicyResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException]

    # Restores a specified CloudHSM backup that is in the `PENDING_DELETION`
    # state. For more information on deleting a backup, see DeleteBackup.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM backup in a different Amazon Web Services account.
    cbor_operation restore_backup, "RestoreBackup", ::AWS::CloudHSMV2::RestoreBackupRequest, ::AWS::CloudHSMV2::RestoreBackupResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException]

    # Adds or overwrites one or more tags for the specified CloudHSM
    # cluster.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM resource in a different Amazon Web Services account.
    cbor_operation tag_resource, "TagResource", ::AWS::CloudHSMV2::TagResourceRequest, ::AWS::CloudHSMV2::TagResourceResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceLimitExceededException, CloudHsmResourceNotFoundException, CloudHsmServiceException, CloudHsmTagException]

    # Removes the specified tag or tags from the specified CloudHSM cluster.
    #
    # **Cross-account use:** No. You cannot perform this operation on an
    # CloudHSM resource in a different Amazon Web Services account.
    cbor_operation untag_resource, "UntagResource", ::AWS::CloudHSMV2::UntagResourceRequest, ::AWS::CloudHSMV2::UntagResourceResponse,
      errors: [CloudHsmAccessDeniedException, CloudHsmInternalFailureException, CloudHsmInvalidRequestException, CloudHsmResourceNotFoundException, CloudHsmServiceException, CloudHsmTagException]

    def describe_backups_pages(input : DescribeBackupsRequest) : ::Iterator(DescribeBackupsResponse)
      Paginators::DescribeBackups.new(self, input)
    end

    define_kwargs_overload(:describe_backups_pages, DescribeBackupsRequest, ::Iterator(DescribeBackupsResponse))

    def describe_backups_each_item(input : DescribeBackupsRequest) : ::Iterator(Backup)
      describe_backups_pages(input).flat_map do |page|
        page.backups || ::Array(Backup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_backups_each_item, DescribeBackupsRequest, ::Iterator(Backup))

    def describe_clusters_pages(input : DescribeClustersRequest) : ::Iterator(DescribeClustersResponse)
      Paginators::DescribeClusters.new(self, input)
    end

    define_kwargs_overload(:describe_clusters_pages, DescribeClustersRequest, ::Iterator(DescribeClustersResponse))

    def describe_clusters_each_item(input : DescribeClustersRequest) : ::Iterator(Cluster)
      describe_clusters_pages(input).flat_map do |page|
        page.clusters || ::Array(Cluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_clusters_each_item, DescribeClustersRequest, ::Iterator(Cluster))

    def list_tags_pages(input : ListTagsRequest) : ::Iterator(ListTagsResponse)
      Paginators::ListTags.new(self, input)
    end

    define_kwargs_overload(:list_tags_pages, ListTagsRequest, ::Iterator(ListTagsResponse))

    def list_tags_each_item(input : ListTagsRequest) : ::Iterator(Tag)
      list_tags_pages(input).flat_map do |page|
        page.tag_list || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_each_item, ListTagsRequest, ::Iterator(Tag))
    OPERATIONS = {
      {name: :copy_backup_to_region, input: CopyBackupToRegionRequest, output: CopyBackupToRegionResponse, kind: :request},
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :create_hsm, input: CreateHsmRequest, output: CreateHsmResponse, kind: :request},
      {name: :delete_backup, input: DeleteBackupRequest, output: DeleteBackupResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :delete_hsm, input: DeleteHsmRequest, output: DeleteHsmResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :describe_backups, input: DescribeBackupsRequest, output: DescribeBackupsResponse, kind: :request},
      {name: :describe_clusters, input: DescribeClustersRequest, output: DescribeClustersResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :initialize_cluster, input: InitializeClusterRequest, output: InitializeClusterResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :modify_backup_attributes, input: ModifyBackupAttributesRequest, output: ModifyBackupAttributesResponse, kind: :request},
      {name: :modify_cluster, input: ModifyClusterRequest, output: ModifyClusterResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :restore_backup, input: RestoreBackupRequest, output: RestoreBackupResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
