require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::S3Files
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("s3files", config, sdk_id: "S3Files")
    end

    # Creates an S3 File System Access Point for application-specific access
    # with POSIX user identity and root directory enforcement. Access points
    # provide a way to manage access to shared datasets in multi-tenant
    # scenarios.
    rest_operation create_access_point, "CreateAccessPoint", ::AWS::S3Files::CreateAccessPointRequest, ::AWS::S3Files::CreateAccessPointResponse, "PUT", "/access-points",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, ThrottlingException],
      idempotency_token: true

    # Creates an S3 File System resource scoped to a bucket or prefix within
    # a bucket, enabling file system access to S3 data. To create a file
    # system, you need an S3 bucket and an IAM role that grants the service
    # permission to access the bucket.
    rest_operation create_file_system, "CreateFileSystem", ::AWS::S3Files::CreateFileSystemRequest, ::AWS::S3Files::CreateFileSystemResponse, "PUT", "/file-systems",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, ThrottlingException],
      idempotency_token: true

    # Creates a mount session for an S3 File System and returns a set of
    # endpoints that you can use to mount the file system. Each endpoint
    # includes an IP address, a port, and a mount token that a client
    # presents when it connects to the endpoint.
    rest_operation create_mount_session, "CreateMountSession", ::AWS::S3Files::CreateMountSessionRequest, ::AWS::S3Files::CreateMountSessionResponse, "POST", "/file-systems/{fileSystemId}/mount-sessions", path_shape: "CreateMountSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Creates a mount target resource as an endpoint for mounting the S3
    # File System from compute resources in a specific Availability Zone and
    # VPC. Mount targets provide network access to the file system.
    rest_operation create_mount_target, "CreateMountTarget", ::AWS::S3Files::CreateMountTargetRequest, ::AWS::S3Files::CreateMountTargetResponse, "PUT", "/mount-targets",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, ThrottlingException]

    # Deletes an S3 File System Access Point. This operation is
    # irreversible.
    rest_operation delete_access_point, "DeleteAccessPoint", ::AWS::S3Files::DeleteAccessPointRequest, nil, "DELETE", "/access-points/{accessPointId}", return_type: Nil, path_shape: "DeleteAccessPointRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Deletes an S3 File System. You can optionally force deletion of a file
    # system that has pending export data.
    rest_operation delete_file_system, "DeleteFileSystem", ::AWS::S3Files::DeleteFileSystemRequest, nil, "DELETE", "/file-systems/{fileSystemId}", return_type: Nil, path_shape: "DeleteFileSystemRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Deletes the IAM resource policy of an S3 File System.
    rest_operation delete_file_system_policy, "DeleteFileSystemPolicy", ::AWS::S3Files::DeleteFileSystemPolicyRequest, nil, "DELETE", "/file-systems/{fileSystemId}/policy", return_type: Nil, path_shape: "DeleteFileSystemPolicyRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Deletes the specified mount target. This operation is irreversible.
    rest_operation delete_mount_target, "DeleteMountTarget", ::AWS::S3Files::DeleteMountTargetRequest, nil, "DELETE", "/mount-targets/{mountTargetId}", return_type: Nil, path_shape: "DeleteMountTargetRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Returns resource information for an S3 File System Access Point.
    rest_operation get_access_point, "GetAccessPoint", ::AWS::S3Files::GetAccessPointRequest, ::AWS::S3Files::GetAccessPointResponse, "GET", "/access-points/{accessPointId}", path_shape: "GetAccessPointRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Returns resource information for the specified S3 File System
    # including status, configuration, and metadata.
    rest_operation get_file_system, "GetFileSystem", ::AWS::S3Files::GetFileSystemRequest, ::AWS::S3Files::GetFileSystemResponse, "GET", "/file-systems/{fileSystemId}", path_shape: "GetFileSystemRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Returns the IAM resource policy of an S3 File System.
    rest_operation get_file_system_policy, "GetFileSystemPolicy", ::AWS::S3Files::GetFileSystemPolicyRequest, ::AWS::S3Files::GetFileSystemPolicyResponse, "GET", "/file-systems/{fileSystemId}/policy", path_shape: "GetFileSystemPolicyRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Returns detailed resource information for the specified mount target
    # including network configuration.
    rest_operation get_mount_target, "GetMountTarget", ::AWS::S3Files::GetMountTargetRequest, ::AWS::S3Files::GetMountTargetResponse, "GET", "/mount-targets/{mountTargetId}", path_shape: "GetMountTargetRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Returns the synchronization configuration for the specified S3 File
    # System, including import data rules and expiration data rules.
    rest_operation get_synchronization_configuration, "GetSynchronizationConfiguration", ::AWS::S3Files::GetSynchronizationConfigurationRequest, ::AWS::S3Files::GetSynchronizationConfigurationResponse, "GET", "/file-systems/{fileSystemId}/synchronization-configuration", path_shape: "GetSynchronizationConfigurationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Returns resource information for all S3 File System Access Points
    # associated with the specified S3 File System.
    rest_operation list_access_points, "ListAccessPoints", ::AWS::S3Files::ListAccessPointsRequest, ::AWS::S3Files::ListAccessPointsResponse, "GET", "/access-points",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Returns a list of all S3 File Systems owned by the account with
    # optional filtering by bucket.
    rest_operation list_file_systems, "ListFileSystems", ::AWS::S3Files::ListFileSystemsRequest, ::AWS::S3Files::ListFileSystemsResponse, "GET", "/file-systems",
      errors: [InternalServerException, ValidationException, ThrottlingException]

    # Returns resource information for all mount targets with optional
    # filtering by file system, access point, and VPC.
    rest_operation list_mount_targets, "ListMountTargets", ::AWS::S3Files::ListMountTargetsRequest, ::AWS::S3Files::ListMountTargetsResponse, "GET", "/mount-targets",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Lists all tags for S3 Files resources.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::S3Files::ListTagsForResourceRequest, ::AWS::S3Files::ListTagsForResourceResponse, "GET", "/resource-tags/{resourceId}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Creates or replaces the IAM resource policy for an S3 File System to
    # control access permissions.
    rest_operation put_file_system_policy, "PutFileSystemPolicy", ::AWS::S3Files::PutFileSystemPolicyRequest, ::AWS::S3Files::PutFileSystemPolicyResponse, "PUT", "/file-systems/{fileSystemId}/policy", path_shape: "PutFileSystemPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Creates or updates the synchronization configuration for the specified
    # S3 File System, including import data rules and expiration data rules.
    rest_operation put_synchronization_configuration, "PutSynchronizationConfiguration", ::AWS::S3Files::PutSynchronizationConfigurationRequest, ::AWS::S3Files::PutSynchronizationConfigurationResponse, "PUT", "/file-systems/{fileSystemId}/synchronization-configuration", path_shape: "PutSynchronizationConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Creates tags for S3 Files resources using standard Amazon Web Services
    # tagging APIs.
    rest_operation tag_resource, "TagResource", ::AWS::S3Files::TagResourceRequest, nil, "POST", "/resource-tags/{resourceId}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Removes tags from S3 Files resources.
    rest_operation untag_resource, "UntagResource", ::AWS::S3Files::UntagResourceRequest, nil, "DELETE", "/resource-tags/{resourceId}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    # Updates the mount target resource, specifically security group
    # configurations.
    rest_operation update_mount_target, "UpdateMountTarget", ::AWS::S3Files::UpdateMountTargetRequest, ::AWS::S3Files::UpdateMountTargetResponse, "PUT", "/mount-targets/{mountTargetId}", path_shape: "UpdateMountTargetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException, ThrottlingException]

    def list_access_points_pages(input : ListAccessPointsRequest) : ::Iterator(ListAccessPointsResponse)
      Paginators::ListAccessPoints.new(self, input)
    end

    define_kwargs_overload(:list_access_points_pages, ListAccessPointsRequest, ::Iterator(ListAccessPointsResponse))

    def list_access_points_each_item(input : ListAccessPointsRequest) : ::Iterator(ListAccessPointsDescription)
      list_access_points_pages(input).flat_map do |page|
        page.access_points || ::Array(ListAccessPointsDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_points_each_item, ListAccessPointsRequest, ::Iterator(ListAccessPointsDescription))

    def list_file_systems_pages(input : ListFileSystemsRequest) : ::Iterator(ListFileSystemsResponse)
      Paginators::ListFileSystems.new(self, input)
    end

    define_kwargs_overload(:list_file_systems_pages, ListFileSystemsRequest, ::Iterator(ListFileSystemsResponse))

    def list_file_systems_each_item(input : ListFileSystemsRequest) : ::Iterator(ListFileSystemsDescription)
      list_file_systems_pages(input).flat_map do |page|
        page.file_systems || ::Array(ListFileSystemsDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_file_systems_each_item, ListFileSystemsRequest, ::Iterator(ListFileSystemsDescription))

    def list_mount_targets_pages(input : ListMountTargetsRequest) : ::Iterator(ListMountTargetsResponse)
      Paginators::ListMountTargets.new(self, input)
    end

    define_kwargs_overload(:list_mount_targets_pages, ListMountTargetsRequest, ::Iterator(ListMountTargetsResponse))

    def list_mount_targets_each_item(input : ListMountTargetsRequest) : ::Iterator(ListMountTargetsDescription)
      list_mount_targets_pages(input).flat_map do |page|
        page.mount_targets || ::Array(ListMountTargetsDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_mount_targets_each_item, ListMountTargetsRequest, ::Iterator(ListMountTargetsDescription))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))
    OPERATIONS = {
      {name: :create_access_point, input: CreateAccessPointRequest, output: CreateAccessPointResponse, kind: :request},
      {name: :create_file_system, input: CreateFileSystemRequest, output: CreateFileSystemResponse, kind: :request},
      {name: :create_mount_session, input: CreateMountSessionRequest, output: CreateMountSessionResponse, kind: :request},
      {name: :create_mount_target, input: CreateMountTargetRequest, output: CreateMountTargetResponse, kind: :request},
      {name: :delete_access_point, input: DeleteAccessPointRequest, output: Nil, kind: :request},
      {name: :delete_file_system, input: DeleteFileSystemRequest, output: Nil, kind: :request},
      {name: :delete_file_system_policy, input: DeleteFileSystemPolicyRequest, output: Nil, kind: :request},
      {name: :delete_mount_target, input: DeleteMountTargetRequest, output: Nil, kind: :request},
      {name: :get_access_point, input: GetAccessPointRequest, output: GetAccessPointResponse, kind: :request},
      {name: :get_file_system, input: GetFileSystemRequest, output: GetFileSystemResponse, kind: :request},
      {name: :get_file_system_policy, input: GetFileSystemPolicyRequest, output: GetFileSystemPolicyResponse, kind: :request},
      {name: :get_mount_target, input: GetMountTargetRequest, output: GetMountTargetResponse, kind: :request},
      {name: :get_synchronization_configuration, input: GetSynchronizationConfigurationRequest, output: GetSynchronizationConfigurationResponse, kind: :request},
      {name: :list_access_points, input: ListAccessPointsRequest, output: ListAccessPointsResponse, kind: :request},
      {name: :list_file_systems, input: ListFileSystemsRequest, output: ListFileSystemsResponse, kind: :request},
      {name: :list_mount_targets, input: ListMountTargetsRequest, output: ListMountTargetsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_file_system_policy, input: PutFileSystemPolicyRequest, output: PutFileSystemPolicyResponse, kind: :request},
      {name: :put_synchronization_configuration, input: PutSynchronizationConfigurationRequest, output: PutSynchronizationConfigurationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_mount_target, input: UpdateMountTargetRequest, output: UpdateMountTargetResponse, kind: :request},
    }
  end
end
