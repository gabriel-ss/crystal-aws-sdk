require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MediaPackageVod
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("mediapackage-vod", config, sdk_id: "MediaPackage Vod")
    end

    # Changes the packaging group's properities to configure log
    # subscription
    rest_operation configure_logs, "ConfigureLogs", ::AWS::MediaPackageVod::ConfigureLogsRequest, ::AWS::MediaPackageVod::ConfigureLogsResponse, "PUT", "/packaging_groups/{Id}/configure_logs", path_shape: "ConfigureLogsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Creates a new MediaPackage VOD Asset resource.
    rest_operation create_asset, "CreateAsset", ::AWS::MediaPackageVod::CreateAssetRequest, ::AWS::MediaPackageVod::CreateAssetResponse, "POST", "/assets",
      body: input.to_json, content_type: "application/json",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Creates a new MediaPackage VOD PackagingConfiguration resource.
    rest_operation create_packaging_configuration, "CreatePackagingConfiguration", ::AWS::MediaPackageVod::CreatePackagingConfigurationRequest, ::AWS::MediaPackageVod::CreatePackagingConfigurationResponse, "POST", "/packaging_configurations",
      body: input.to_json, content_type: "application/json",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Creates a new MediaPackage VOD PackagingGroup resource.
    rest_operation create_packaging_group, "CreatePackagingGroup", ::AWS::MediaPackageVod::CreatePackagingGroupRequest, ::AWS::MediaPackageVod::CreatePackagingGroupResponse, "POST", "/packaging_groups",
      body: input.to_json, content_type: "application/json",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Deletes an existing MediaPackage VOD Asset resource.
    rest_operation delete_asset, "DeleteAsset", ::AWS::MediaPackageVod::DeleteAssetRequest, ::AWS::MediaPackageVod::DeleteAssetResponse, "DELETE", "/assets/{Id}", path_shape: "DeleteAssetRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Deletes a MediaPackage VOD PackagingConfiguration resource.
    rest_operation delete_packaging_configuration, "DeletePackagingConfiguration", ::AWS::MediaPackageVod::DeletePackagingConfigurationRequest, ::AWS::MediaPackageVod::DeletePackagingConfigurationResponse, "DELETE", "/packaging_configurations/{Id}", path_shape: "DeletePackagingConfigurationRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Deletes a MediaPackage VOD PackagingGroup resource.
    rest_operation delete_packaging_group, "DeletePackagingGroup", ::AWS::MediaPackageVod::DeletePackagingGroupRequest, ::AWS::MediaPackageVod::DeletePackagingGroupResponse, "DELETE", "/packaging_groups/{Id}", path_shape: "DeletePackagingGroupRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Returns a description of a MediaPackage VOD Asset resource.
    rest_operation describe_asset, "DescribeAsset", ::AWS::MediaPackageVod::DescribeAssetRequest, ::AWS::MediaPackageVod::DescribeAssetResponse, "GET", "/assets/{Id}", path_shape: "DescribeAssetRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Returns a description of a MediaPackage VOD PackagingConfiguration
    # resource.
    rest_operation describe_packaging_configuration, "DescribePackagingConfiguration", ::AWS::MediaPackageVod::DescribePackagingConfigurationRequest, ::AWS::MediaPackageVod::DescribePackagingConfigurationResponse, "GET", "/packaging_configurations/{Id}", path_shape: "DescribePackagingConfigurationRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Returns a description of a MediaPackage VOD PackagingGroup resource.
    rest_operation describe_packaging_group, "DescribePackagingGroup", ::AWS::MediaPackageVod::DescribePackagingGroupRequest, ::AWS::MediaPackageVod::DescribePackagingGroupResponse, "GET", "/packaging_groups/{Id}", path_shape: "DescribePackagingGroupRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Returns a collection of MediaPackage VOD Asset resources.
    rest_operation list_assets, "ListAssets", ::AWS::MediaPackageVod::ListAssetsRequest, ::AWS::MediaPackageVod::ListAssetsResponse, "GET", "/assets",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Returns a collection of MediaPackage VOD PackagingConfiguration
    # resources.
    rest_operation list_packaging_configurations, "ListPackagingConfigurations", ::AWS::MediaPackageVod::ListPackagingConfigurationsRequest, ::AWS::MediaPackageVod::ListPackagingConfigurationsResponse, "GET", "/packaging_configurations",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Returns a collection of MediaPackage VOD PackagingGroup resources.
    rest_operation list_packaging_groups, "ListPackagingGroups", ::AWS::MediaPackageVod::ListPackagingGroupsRequest, ::AWS::MediaPackageVod::ListPackagingGroupsResponse, "GET", "/packaging_groups",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Returns a list of the tags assigned to the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MediaPackageVod::ListTagsForResourceRequest, ::AWS::MediaPackageVod::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest"

    # Adds tags to the specified resource. You can specify one or more tags
    # to add.
    rest_operation tag_resource, "TagResource", ::AWS::MediaPackageVod::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json"

    # Removes tags from the specified resource. You can specify one or more
    # tags to remove.
    rest_operation untag_resource, "UntagResource", ::AWS::MediaPackageVod::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest"

    # Updates a specific packaging group. You can't change the id attribute
    # or any other system-generated attributes.
    rest_operation update_packaging_group, "UpdatePackagingGroup", ::AWS::MediaPackageVod::UpdatePackagingGroupRequest, ::AWS::MediaPackageVod::UpdatePackagingGroupResponse, "PUT", "/packaging_groups/{Id}", path_shape: "UpdatePackagingGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    def list_assets_pages(input : ListAssetsRequest) : ::Iterator(ListAssetsResponse)
      Paginators::ListAssets.new(self, input)
    end

    define_kwargs_overload(:list_assets_pages, ListAssetsRequest, ::Iterator(ListAssetsResponse))

    def list_assets_each_item(input : ListAssetsRequest) : ::Iterator(AssetShallow)
      list_assets_pages(input).flat_map do |page|
        page.assets || ::Array(AssetShallow?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assets_each_item, ListAssetsRequest, ::Iterator(AssetShallow))

    def list_packaging_configurations_pages(input : ListPackagingConfigurationsRequest) : ::Iterator(ListPackagingConfigurationsResponse)
      Paginators::ListPackagingConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_packaging_configurations_pages, ListPackagingConfigurationsRequest, ::Iterator(ListPackagingConfigurationsResponse))

    def list_packaging_configurations_each_item(input : ListPackagingConfigurationsRequest) : ::Iterator(PackagingConfiguration)
      list_packaging_configurations_pages(input).flat_map do |page|
        page.packaging_configurations || ::Array(PackagingConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_packaging_configurations_each_item, ListPackagingConfigurationsRequest, ::Iterator(PackagingConfiguration))

    def list_packaging_groups_pages(input : ListPackagingGroupsRequest) : ::Iterator(ListPackagingGroupsResponse)
      Paginators::ListPackagingGroups.new(self, input)
    end

    define_kwargs_overload(:list_packaging_groups_pages, ListPackagingGroupsRequest, ::Iterator(ListPackagingGroupsResponse))

    def list_packaging_groups_each_item(input : ListPackagingGroupsRequest) : ::Iterator(PackagingGroup)
      list_packaging_groups_pages(input).flat_map do |page|
        page.packaging_groups || ::Array(PackagingGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_packaging_groups_each_item, ListPackagingGroupsRequest, ::Iterator(PackagingGroup))
    OPERATIONS = {
      {name: :configure_logs, input: ConfigureLogsRequest, output: ConfigureLogsResponse, kind: :request},
      {name: :create_asset, input: CreateAssetRequest, output: CreateAssetResponse, kind: :request},
      {name: :create_packaging_configuration, input: CreatePackagingConfigurationRequest, output: CreatePackagingConfigurationResponse, kind: :request},
      {name: :create_packaging_group, input: CreatePackagingGroupRequest, output: CreatePackagingGroupResponse, kind: :request},
      {name: :delete_asset, input: DeleteAssetRequest, output: DeleteAssetResponse, kind: :request},
      {name: :delete_packaging_configuration, input: DeletePackagingConfigurationRequest, output: DeletePackagingConfigurationResponse, kind: :request},
      {name: :delete_packaging_group, input: DeletePackagingGroupRequest, output: DeletePackagingGroupResponse, kind: :request},
      {name: :describe_asset, input: DescribeAssetRequest, output: DescribeAssetResponse, kind: :request},
      {name: :describe_packaging_configuration, input: DescribePackagingConfigurationRequest, output: DescribePackagingConfigurationResponse, kind: :request},
      {name: :describe_packaging_group, input: DescribePackagingGroupRequest, output: DescribePackagingGroupResponse, kind: :request},
      {name: :list_assets, input: ListAssetsRequest, output: ListAssetsResponse, kind: :request},
      {name: :list_packaging_configurations, input: ListPackagingConfigurationsRequest, output: ListPackagingConfigurationsResponse, kind: :request},
      {name: :list_packaging_groups, input: ListPackagingGroupsRequest, output: ListPackagingGroupsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_packaging_group, input: UpdatePackagingGroupRequest, output: UpdatePackagingGroupResponse, kind: :request},
    }
  end
end
