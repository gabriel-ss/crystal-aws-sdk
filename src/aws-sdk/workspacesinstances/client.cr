require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::WorkspacesInstances
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("EUCMIFrontendAPIService", "workspaces-instances", config, sdk_id: "Workspaces Instances")
    end

    private RETRYABLE_ERRORS_ASSOCIATEVOLUME          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEVOLUME         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEVOLUME             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEVOLUME            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWORKSPACEINSTANCE  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEWORKSPACEINSTANCE = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEVOLUME             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEVOLUME            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKSPACEINSTANCE  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEWORKSPACEINSTANCE = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEVOLUME       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEVOLUME      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWORKSPACEINSTANCE     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWORKSPACEINSTANCE    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTINSTANCETYPES        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTINSTANCETYPES       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREGIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREGIONS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKSPACEINSTANCES   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWORKSPACEINSTANCES  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_MODIFYVOLUME             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_MODIFYVOLUME            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE           = ::Set(::String){"ThrottlingException"}
    # Attaches a volume to a WorkSpace Instance.
    cbor_operation associate_volume, "AssociateVolume", ::AWS::WorkspacesInstances::AssociateVolumeRequest, ::AWS::WorkspacesInstances::AssociateVolumeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEVOLUME, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEVOLUME}

    # Creates a new volume for WorkSpace Instances.
    cbor_operation create_volume, "CreateVolume", ::AWS::WorkspacesInstances::CreateVolumeRequest, ::AWS::WorkspacesInstances::CreateVolumeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEVOLUME, throttling_error_codes: THROTTLING_ERRORS_CREATEVOLUME},
      idempotency_token: true

    # Launches a new WorkSpace Instance with specified configuration
    # parameters, enabling programmatic workspace deployment.
    cbor_operation create_workspace_instance, "CreateWorkspaceInstance", ::AWS::WorkspacesInstances::CreateWorkspaceInstanceRequest, ::AWS::WorkspacesInstances::CreateWorkspaceInstanceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKSPACEINSTANCE, throttling_error_codes: THROTTLING_ERRORS_CREATEWORKSPACEINSTANCE},
      idempotency_token: true

    # Deletes a specified volume.
    cbor_operation delete_volume, "DeleteVolume", ::AWS::WorkspacesInstances::DeleteVolumeRequest, ::AWS::WorkspacesInstances::DeleteVolumeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVOLUME, throttling_error_codes: THROTTLING_ERRORS_DELETEVOLUME}

    # Deletes the specified WorkSpace
    #
    # **Important:**
    #
    # Usage of this API will result in deletion of the resource in question.
    cbor_operation delete_workspace_instance, "DeleteWorkspaceInstance", ::AWS::WorkspacesInstances::DeleteWorkspaceInstanceRequest, ::AWS::WorkspacesInstances::DeleteWorkspaceInstanceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKSPACEINSTANCE, throttling_error_codes: THROTTLING_ERRORS_DELETEWORKSPACEINSTANCE}

    # Detaches a volume from a WorkSpace Instance.
    cbor_operation disassociate_volume, "DisassociateVolume", ::AWS::WorkspacesInstances::DisassociateVolumeRequest, ::AWS::WorkspacesInstances::DisassociateVolumeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEVOLUME, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEVOLUME}

    # Retrieves detailed information about a specific WorkSpace Instance.
    cbor_operation get_workspace_instance, "GetWorkspaceInstance", ::AWS::WorkspacesInstances::GetWorkspaceInstanceRequest, ::AWS::WorkspacesInstances::GetWorkspaceInstanceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWORKSPACEINSTANCE, throttling_error_codes: THROTTLING_ERRORS_GETWORKSPACEINSTANCE}

    # Retrieves a list of instance types supported by Amazon WorkSpaces
    # Instances, enabling precise workspace infrastructure configuration.
    cbor_operation list_instance_types, "ListInstanceTypes", ::AWS::WorkspacesInstances::ListInstanceTypesRequest, ::AWS::WorkspacesInstances::ListInstanceTypesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTINSTANCETYPES, throttling_error_codes: THROTTLING_ERRORS_LISTINSTANCETYPES}

    # Retrieves a list of AWS regions supported by Amazon WorkSpaces
    # Instances, enabling region discovery for workspace deployments.
    cbor_operation list_regions, "ListRegions", ::AWS::WorkspacesInstances::ListRegionsRequest, ::AWS::WorkspacesInstances::ListRegionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTREGIONS, throttling_error_codes: THROTTLING_ERRORS_LISTREGIONS}

    # Retrieves tags for a WorkSpace Instance.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::WorkspacesInstances::ListTagsForResourceRequest, ::AWS::WorkspacesInstances::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Retrieves a collection of WorkSpaces Instances based on specified
    # filters.
    cbor_operation list_workspace_instances, "ListWorkspaceInstances", ::AWS::WorkspacesInstances::ListWorkspaceInstancesRequest, ::AWS::WorkspacesInstances::ListWorkspaceInstancesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTWORKSPACEINSTANCES, throttling_error_codes: THROTTLING_ERRORS_LISTWORKSPACEINSTANCES}

    # Modifies the size, volume type, IOPS (input/output operations per
    # second), or throughput of a volume. When you modify a volume, you must
    # specify at least one of these parameters. You can modify a volume only
    # after any previous modification for that volume has finished.
    #
    # To track the progress of a modification, use the Amazon EC2
    # [DescribeVolumesModifications](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeVolumesModifications.html)
    # operation. For more information, see [Monitor the progress of Amazon
    # EBS volume
    # modifications](https://docs.aws.amazon.com/ebs/latest/userguide/monitoring-volume-modifications.html)
    # in the *Amazon EBS User Guide*.
    #
    # After you increase the size of a volume, you must extend the partition
    # and file system to use the new storage capacity. For more information,
    # see [Extend the file system after resizing an Amazon EBS
    # volume](https://docs.aws.amazon.com/ebs/latest/userguide/recognize-expanded-volume-linux.html)
    # in the *Amazon EBS User Guide*, which covers both
    # [Linux](https://docs.aws.amazon.com/ebs/latest/userguide/recognize-expanded-volume-linux.html#extend-linux)
    # and
    # [Windows](https://docs.aws.amazon.com/ebs/latest/userguide/recognize-expanded-volume-linux.html#extend-windows)
    # instances.
    cbor_operation modify_volume, "ModifyVolume", ::AWS::WorkspacesInstances::ModifyVolumeRequest, ::AWS::WorkspacesInstances::ModifyVolumeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, VolumeModificationRateExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_MODIFYVOLUME, throttling_error_codes: THROTTLING_ERRORS_MODIFYVOLUME},
      idempotency_token: true

    # Adds tags to a WorkSpace Instance.
    cbor_operation tag_resource, "TagResource", ::AWS::WorkspacesInstances::TagResourceRequest, ::AWS::WorkspacesInstances::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from a WorkSpace Instance.
    cbor_operation untag_resource, "UntagResource", ::AWS::WorkspacesInstances::UntagResourceRequest, ::AWS::WorkspacesInstances::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    def list_instance_types_pages(input : ListInstanceTypesRequest) : ::Iterator(ListInstanceTypesResponse)
      Paginators::ListInstanceTypes.new(self, input)
    end

    define_kwargs_overload(:list_instance_types_pages, ListInstanceTypesRequest, ::Iterator(ListInstanceTypesResponse))

    def list_instance_types_each_item(input : ListInstanceTypesRequest) : ::Iterator(InstanceTypeInfo)
      list_instance_types_pages(input).flat_map do |page|
        page.instance_types || ::Array(InstanceTypeInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instance_types_each_item, ListInstanceTypesRequest, ::Iterator(InstanceTypeInfo))

    def list_regions_pages(input : ListRegionsRequest) : ::Iterator(ListRegionsResponse)
      Paginators::ListRegions.new(self, input)
    end

    define_kwargs_overload(:list_regions_pages, ListRegionsRequest, ::Iterator(ListRegionsResponse))

    def list_regions_each_item(input : ListRegionsRequest) : ::Iterator(Region)
      list_regions_pages(input).flat_map do |page|
        page.regions || ::Array(Region?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_regions_each_item, ListRegionsRequest, ::Iterator(Region))

    def list_workspace_instances_pages(input : ListWorkspaceInstancesRequest) : ::Iterator(ListWorkspaceInstancesResponse)
      Paginators::ListWorkspaceInstances.new(self, input)
    end

    define_kwargs_overload(:list_workspace_instances_pages, ListWorkspaceInstancesRequest, ::Iterator(ListWorkspaceInstancesResponse))

    def list_workspace_instances_each_item(input : ListWorkspaceInstancesRequest) : ::Iterator(WorkspaceInstance)
      list_workspace_instances_pages(input).flat_map do |page|
        page.workspace_instances || ::Array(WorkspaceInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workspace_instances_each_item, ListWorkspaceInstancesRequest, ::Iterator(WorkspaceInstance))
    OPERATIONS = {
      {name: :associate_volume, input: AssociateVolumeRequest, output: AssociateVolumeResponse, kind: :request},
      {name: :create_volume, input: CreateVolumeRequest, output: CreateVolumeResponse, kind: :request},
      {name: :create_workspace_instance, input: CreateWorkspaceInstanceRequest, output: CreateWorkspaceInstanceResponse, kind: :request},
      {name: :delete_volume, input: DeleteVolumeRequest, output: DeleteVolumeResponse, kind: :request},
      {name: :delete_workspace_instance, input: DeleteWorkspaceInstanceRequest, output: DeleteWorkspaceInstanceResponse, kind: :request},
      {name: :disassociate_volume, input: DisassociateVolumeRequest, output: DisassociateVolumeResponse, kind: :request},
      {name: :get_workspace_instance, input: GetWorkspaceInstanceRequest, output: GetWorkspaceInstanceResponse, kind: :request},
      {name: :list_instance_types, input: ListInstanceTypesRequest, output: ListInstanceTypesResponse, kind: :request},
      {name: :list_regions, input: ListRegionsRequest, output: ListRegionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_workspace_instances, input: ListWorkspaceInstancesRequest, output: ListWorkspaceInstancesResponse, kind: :request},
      {name: :modify_volume, input: ModifyVolumeRequest, output: ModifyVolumeResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
