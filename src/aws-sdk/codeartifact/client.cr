require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CodeArtifact
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("codeartifact", config, sdk_id: "codeartifact")
    end

    # Adds an existing external connection to a repository. One external
    # connection is allowed per repository.
    #
    # **Note:**
    #
    # A repository can have one or more upstream repositories, or an
    # external connection.
    rest_operation associate_external_connection, "AssociateExternalConnection", ::AWS::CodeArtifact::AssociateExternalConnectionRequest, ::AWS::CodeArtifact::AssociateExternalConnectionResponse, "POST", "/v1/repository/external-connection",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Copies package versions from one repository to another repository in
    # the same domain.
    #
    # **Note:**
    #
    # You must specify `versions` or `versionRevisions`. You cannot specify
    # both.
    rest_operation copy_package_versions, "CopyPackageVersions", ::AWS::CodeArtifact::CopyPackageVersionsRequest, ::AWS::CodeArtifact::CopyPackageVersionsResponse, "POST", "/v1/package/versions/copy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a domain. CodeArtifact *domains* make it easier to manage
    # multiple repositories across an organization. You can use a domain to
    # apply permissions across many repositories owned by different Amazon
    # Web Services accounts. An asset is stored only once in a domain, even
    # if it's in multiple repositories.
    #
    # Although you can have multiple domains, we recommend a single
    # production domain that contains all published artifacts so that your
    # development teams can find and share packages. You can use a second
    # pre-production domain to test changes to the production domain
    # configuration.
    rest_operation create_domain, "CreateDomain", ::AWS::CodeArtifact::CreateDomainRequest, ::AWS::CodeArtifact::CreateDomainResponse, "POST", "/v1/domain",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a package group. For more information about creating package
    # groups, including example CLI commands, see [Create a package
    # group](https://docs.aws.amazon.com/codeartifact/latest/ug/create-package-group.html)
    # in the *CodeArtifact User Guide*.
    rest_operation create_package_group, "CreatePackageGroup", ::AWS::CodeArtifact::CreatePackageGroupRequest, ::AWS::CodeArtifact::CreatePackageGroupResponse, "POST", "/v1/package-group",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a repository.
    rest_operation create_repository, "CreateRepository", ::AWS::CodeArtifact::CreateRepositoryRequest, ::AWS::CodeArtifact::CreateRepositoryResponse, "POST", "/v1/repository",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes a domain. You cannot delete a domain that contains
    # repositories. If you want to delete a domain with repositories, first
    # delete its repositories.
    rest_operation delete_domain, "DeleteDomain", ::AWS::CodeArtifact::DeleteDomainRequest, ::AWS::CodeArtifact::DeleteDomainResponse, "DELETE", "/v1/domain",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes the resource policy set on a domain.
    rest_operation delete_domain_permissions_policy, "DeleteDomainPermissionsPolicy", ::AWS::CodeArtifact::DeleteDomainPermissionsPolicyRequest, ::AWS::CodeArtifact::DeleteDomainPermissionsPolicyResponse, "DELETE", "/v1/domain/permissions/policy",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a package and all associated package versions. A deleted
    # package cannot be restored. To delete one or more package versions,
    # use the
    # [DeletePackageVersions](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_DeletePackageVersions.html)
    # API.
    rest_operation delete_package, "DeletePackage", ::AWS::CodeArtifact::DeletePackageRequest, ::AWS::CodeArtifact::DeletePackageResponse, "DELETE", "/v1/package",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a package group. Deleting a package group does not delete
    # packages or package versions associated with the package group. When a
    # package group is deleted, the direct child package groups will become
    # children of the package group's direct parent package group.
    # Therefore, if any of the child groups are inheriting any settings from
    # the parent, those settings could change.
    rest_operation delete_package_group, "DeletePackageGroup", ::AWS::CodeArtifact::DeletePackageGroupRequest, ::AWS::CodeArtifact::DeletePackageGroupResponse, "DELETE", "/v1/package-group",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes one or more versions of a package. A deleted package version
    # cannot be restored in your repository. If you want to remove a package
    # version from your repository and be able to restore it later, set its
    # status to `Archived`. Archived packages cannot be downloaded from a
    # repository and don't show up with list package APIs (for example,
    # [ListPackageVersions](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_ListPackageVersions.html)),
    # but you can restore them using
    # [UpdatePackageVersionsStatus](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_UpdatePackageVersionsStatus.html).
    rest_operation delete_package_versions, "DeletePackageVersions", ::AWS::CodeArtifact::DeletePackageVersionsRequest, ::AWS::CodeArtifact::DeletePackageVersionsResponse, "POST", "/v1/package/versions/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a repository.
    rest_operation delete_repository, "DeleteRepository", ::AWS::CodeArtifact::DeleteRepositoryRequest, ::AWS::CodeArtifact::DeleteRepositoryResponse, "DELETE", "/v1/repository",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the resource policy that is set on a repository. After a
    # resource policy is deleted, the permissions allowed and denied by the
    # deleted policy are removed. The effect of deleting a resource policy
    # might not be immediate.
    #
    # **Important:**
    #
    # Use `DeleteRepositoryPermissionsPolicy` with caution. After a policy
    # is deleted, Amazon Web Services users, roles, and accounts lose
    # permissions to perform the repository actions granted by the deleted
    # policy.
    rest_operation delete_repository_permissions_policy, "DeleteRepositoryPermissionsPolicy", ::AWS::CodeArtifact::DeleteRepositoryPermissionsPolicyRequest, ::AWS::CodeArtifact::DeleteRepositoryPermissionsPolicyResponse, "DELETE", "/v1/repository/permissions/policies",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a
    # [DomainDescription](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_DomainDescription.html)
    # object that contains information about the requested domain.
    rest_operation describe_domain, "DescribeDomain", ::AWS::CodeArtifact::DescribeDomainRequest, ::AWS::CodeArtifact::DescribeDomainResponse, "GET", "/v1/domain",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a
    # [PackageDescription](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageDescription.html)
    # object that contains information about the requested package.
    rest_operation describe_package, "DescribePackage", ::AWS::CodeArtifact::DescribePackageRequest, ::AWS::CodeArtifact::DescribePackageResponse, "GET", "/v1/package",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a
    # [PackageGroupDescription](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageGroupDescription.html)
    # object that contains information about the requested package group.
    rest_operation describe_package_group, "DescribePackageGroup", ::AWS::CodeArtifact::DescribePackageGroupRequest, ::AWS::CodeArtifact::DescribePackageGroupResponse, "GET", "/v1/package-group",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a
    # [PackageVersionDescription](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageVersionDescription.html)
    # object that contains information about the requested package version.
    rest_operation describe_package_version, "DescribePackageVersion", ::AWS::CodeArtifact::DescribePackageVersionRequest, ::AWS::CodeArtifact::DescribePackageVersionResponse, "GET", "/v1/package/version",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a `RepositoryDescription` object that contains detailed
    # information about the requested repository.
    rest_operation describe_repository, "DescribeRepository", ::AWS::CodeArtifact::DescribeRepositoryRequest, ::AWS::CodeArtifact::DescribeRepositoryResponse, "GET", "/v1/repository",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes an existing external connection from a repository.
    rest_operation disassociate_external_connection, "DisassociateExternalConnection", ::AWS::CodeArtifact::DisassociateExternalConnectionRequest, ::AWS::CodeArtifact::DisassociateExternalConnectionResponse, "DELETE", "/v1/repository/external-connection",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes the assets in package versions and sets the package versions'
    # status to `Disposed`. A disposed package version cannot be restored in
    # your repository because its assets are deleted.
    #
    # To view all disposed package versions in a repository, use
    # [ListPackageVersions](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_ListPackageVersions.html)
    # and set the
    # [status](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_ListPackageVersions.html#API_ListPackageVersions_RequestSyntax)
    # parameter to `Disposed`.
    #
    # To view information about a disposed package version, use
    # [DescribePackageVersion](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_DescribePackageVersion.html).
    rest_operation dispose_package_versions, "DisposePackageVersions", ::AWS::CodeArtifact::DisposePackageVersionsRequest, ::AWS::CodeArtifact::DisposePackageVersionsResponse, "POST", "/v1/package/versions/dispose",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the most closely associated package group to the specified
    # package. This API does not require that the package exist in any
    # repository in the domain. As such, `GetAssociatedPackageGroup` can be
    # used to see which package group's origin configuration applies to a
    # package before that package is in a repository. This can be helpful to
    # check if public packages are blocked without ingesting them.
    #
    # For information package group association and matching, see [Package
    # group definition syntax and matching
    # behavior](https://docs.aws.amazon.com/codeartifact/latest/ug/package-group-definition-syntax-matching-behavior.html)
    # in the *CodeArtifact User Guide*.
    rest_operation get_associated_package_group, "GetAssociatedPackageGroup", ::AWS::CodeArtifact::GetAssociatedPackageGroupRequest, ::AWS::CodeArtifact::GetAssociatedPackageGroupResponse, "GET", "/v1/get-associated-package-group",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Generates a temporary authorization token for accessing repositories
    # in the domain. This API requires the
    # `codeartifact:GetAuthorizationToken` and `sts:GetServiceBearerToken`
    # permissions. For more information about authorization tokens, see
    # [CodeArtifact authentication and
    # tokens](https://docs.aws.amazon.com/codeartifact/latest/ug/tokens-authentication.html).
    #
    # **Note:**
    #
    # CodeArtifact authorization tokens are valid for a period of 12 hours
    # when created with the `login` command. You can call `login`
    # periodically to refresh the token. When you create an authorization
    # token with the `GetAuthorizationToken` API, you can set a custom
    # authorization period, up to a maximum of 12 hours, with the
    # `durationSeconds` parameter.
    #
    # The authorization period begins after `login` or
    # `GetAuthorizationToken` is called. If `login` or
    # `GetAuthorizationToken` is called while assuming a role, the token
    # lifetime is independent of the maximum session duration of the role.
    # For example, if you call `sts assume-role` and specify a session
    # duration of 15 minutes, then generate a CodeArtifact authorization
    # token, the token will be valid for the full authorization period even
    # though this is longer than the 15-minute session duration.
    #
    # See [Using IAM
    # Roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use.html)
    # for more information on controlling session duration.
    rest_operation get_authorization_token, "GetAuthorizationToken", ::AWS::CodeArtifact::GetAuthorizationTokenRequest, ::AWS::CodeArtifact::GetAuthorizationTokenResponse, "POST", "/v1/authorization-token",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns the resource policy attached to the specified domain.
    #
    # **Note:**
    #
    # The policy is a resource-based policy, not an identity-based policy.
    # For more information, see [Identity-based policies and resource-based
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_identity-vs-resource.html)
    # in the *IAM User Guide*.
    rest_operation get_domain_permissions_policy, "GetDomainPermissionsPolicy", ::AWS::CodeArtifact::GetDomainPermissionsPolicyRequest, ::AWS::CodeArtifact::GetDomainPermissionsPolicyResponse, "GET", "/v1/domain/permissions/policy",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns an asset (or file) that is in a package. For example, for a
    # Maven package version, use `GetPackageVersionAsset` to download a
    # `JAR` file, a `POM` file, or any other assets in the package version.
    def get_package_version_asset(input : GetPackageVersionAssetRequest, &__user_block : GetPackageVersionAssetResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = "/v1/package/version/asset"
      headers = input.make_headers
      body = nil
      stream_exec("GET", path, "GetPackageVersionAsset", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::CodeArtifact::Client::EndpointParams.new, static_endpoint_params: ::AWS::CodeArtifact::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(GetPackageVersionAssetResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_package_version_asset, ::AWS::CodeArtifact::GetPackageVersionAssetRequest, ::AWS::CodeArtifact::GetPackageVersionAssetResponse)

    def get_package_version_asset(input : GetPackageVersionAssetRequest) : GetPackageVersionAssetResponse
      input.validate! if @config.validate_input?
      path = "/v1/package/version/asset"
      headers = input.make_headers
      body = nil
      __captured : GetPackageVersionAssetResponse? = nil
      stream_exec("GET", path, "GetPackageVersionAsset", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::CodeArtifact::Client::EndpointParams.new, static_endpoint_params: ::AWS::CodeArtifact::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = GetPackageVersionAssetResponse.from_streaming_response(__response)
          if __body = __resp.asset
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.asset = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:get_package_version_asset, ::AWS::CodeArtifact::GetPackageVersionAssetRequest, ::AWS::CodeArtifact::GetPackageVersionAssetResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_package_version_asset_request_parts(input : GetPackageVersionAssetRequest) : ::AWS::PreparedRequest(::AWS::CodeArtifact::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v1/package/version/asset"
      ::AWS::PreparedRequest(::AWS::CodeArtifact::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetPackageVersionAsset",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::CodeArtifact::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets the readme file or descriptive text for a package version.
    #
    # The returned text might contain formatting. For example, it might
    # contain formatting for Markdown or reStructuredText.
    rest_operation get_package_version_readme, "GetPackageVersionReadme", ::AWS::CodeArtifact::GetPackageVersionReadmeRequest, ::AWS::CodeArtifact::GetPackageVersionReadmeResponse, "GET", "/v1/package/version/readme",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the endpoint of a repository for a specific package format. A
    # repository has one endpoint for each package format:
    #
    # - `cargo`
    # - `generic`
    # - `maven`
    # - `npm`
    # - `nuget`
    # - `pypi`
    # - `ruby`
    # - `swift`
    rest_operation get_repository_endpoint, "GetRepositoryEndpoint", ::AWS::CodeArtifact::GetRepositoryEndpointRequest, ::AWS::CodeArtifact::GetRepositoryEndpointResponse, "GET", "/v1/repository/endpoint",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the resource policy that is set on a repository.
    rest_operation get_repository_permissions_policy, "GetRepositoryPermissionsPolicy", ::AWS::CodeArtifact::GetRepositoryPermissionsPolicyRequest, ::AWS::CodeArtifact::GetRepositoryPermissionsPolicyResponse, "GET", "/v1/repository/permissions/policy",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the repositories in the added repositories list of the specified
    # restriction type for a package group. For more information about
    # restriction types and added repository lists, see [Package group
    # origin
    # controls](https://docs.aws.amazon.com/codeartifact/latest/ug/package-group-origin-controls.html)
    # in the *CodeArtifact User Guide*.
    rest_operation list_allowed_repositories_for_group, "ListAllowedRepositoriesForGroup", ::AWS::CodeArtifact::ListAllowedRepositoriesForGroupRequest, ::AWS::CodeArtifact::ListAllowedRepositoriesForGroupResponse, "GET", "/v1/package-group-allowed-repositories",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns a list of packages associated with the requested package
    # group. For information package group association and matching, see
    # [Package group definition syntax and matching
    # behavior](https://docs.aws.amazon.com/codeartifact/latest/ug/package-group-definition-syntax-matching-behavior.html)
    # in the *CodeArtifact User Guide*.
    rest_operation list_associated_packages, "ListAssociatedPackages", ::AWS::CodeArtifact::ListAssociatedPackagesRequest, ::AWS::CodeArtifact::ListAssociatedPackagesResponse, "GET", "/v1/list-associated-packages",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns a list of
    # [DomainSummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageVersionDescription.html)
    # objects for all domains owned by the Amazon Web Services account that
    # makes this call. Each returned `DomainSummary` object contains
    # information about a domain.
    rest_operation list_domains, "ListDomains", ::AWS::CodeArtifact::ListDomainsRequest, ::AWS::CodeArtifact::ListDomainsResponse, "POST", "/v1/domains",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of package groups in the requested domain.
    rest_operation list_package_groups, "ListPackageGroups", ::AWS::CodeArtifact::ListPackageGroupsRequest, ::AWS::CodeArtifact::ListPackageGroupsResponse, "POST", "/v1/package-groups",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of
    # [PackageSummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageSummary.html)
    # objects for packages in a repository that match the request
    # parameters.
    rest_operation list_packages, "ListPackages", ::AWS::CodeArtifact::ListPackagesRequest, ::AWS::CodeArtifact::ListPackagesResponse, "POST", "/v1/packages",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of
    # [AssetSummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_AssetSummary.html)
    # objects for assets in a package version.
    rest_operation list_package_version_assets, "ListPackageVersionAssets", ::AWS::CodeArtifact::ListPackageVersionAssetsRequest, ::AWS::CodeArtifact::ListPackageVersionAssetsResponse, "POST", "/v1/package/version/assets",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the direct dependencies for a package version. The
    # dependencies are returned as
    # [PackageDependency](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageDependency.html)
    # objects. CodeArtifact extracts the dependencies for a package version
    # from the metadata file for the package format (for example, the
    # `package.json` file for npm packages and the `pom.xml` file for
    # Maven). Any package version dependencies that are not listed in the
    # configuration file are not returned.
    rest_operation list_package_version_dependencies, "ListPackageVersionDependencies", ::AWS::CodeArtifact::ListPackageVersionDependenciesRequest, ::AWS::CodeArtifact::ListPackageVersionDependenciesResponse, "POST", "/v1/package/version/dependencies",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of
    # [PackageVersionSummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_PackageVersionSummary.html)
    # objects for package versions in a repository that match the request
    # parameters. Package versions of all statuses will be returned by
    # default when calling `list-package-versions` with no `--status`
    # parameter.
    rest_operation list_package_versions, "ListPackageVersions", ::AWS::CodeArtifact::ListPackageVersionsRequest, ::AWS::CodeArtifact::ListPackageVersionsResponse, "POST", "/v1/package/versions",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of
    # [RepositorySummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_RepositorySummary.html)
    # objects. Each `RepositorySummary` contains information about a
    # repository in the specified Amazon Web Services account and that
    # matches the input parameters.
    rest_operation list_repositories, "ListRepositories", ::AWS::CodeArtifact::ListRepositoriesRequest, ::AWS::CodeArtifact::ListRepositoriesResponse, "POST", "/v1/repositories",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of
    # [RepositorySummary](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_RepositorySummary.html)
    # objects. Each `RepositorySummary` contains information about a
    # repository in the specified domain and that matches the input
    # parameters.
    rest_operation list_repositories_in_domain, "ListRepositoriesInDomain", ::AWS::CodeArtifact::ListRepositoriesInDomainRequest, ::AWS::CodeArtifact::ListRepositoriesInDomainResponse, "POST", "/v1/domain/repositories",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of direct children of the specified package group.
    #
    # For information package group hierarchy, see [Package group definition
    # syntax and matching
    # behavior](https://docs.aws.amazon.com/codeartifact/latest/ug/package-group-definition-syntax-matching-behavior.html)
    # in the *CodeArtifact User Guide*.
    rest_operation list_sub_package_groups, "ListSubPackageGroups", ::AWS::CodeArtifact::ListSubPackageGroupsRequest, ::AWS::CodeArtifact::ListSubPackageGroupsResponse, "POST", "/v1/package-groups/sub-groups",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about Amazon Web Services tags for a specified Amazon
    # Resource Name (ARN) in CodeArtifact.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CodeArtifact::ListTagsForResourceRequest, ::AWS::CodeArtifact::ListTagsForResourceResponse, "POST", "/v1/tags",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new package version containing one or more assets (or
    # files).
    #
    # The `unfinished` flag can be used to keep the package version in the
    # `Unfinished` state until all of its assets have been uploaded (see
    # [Package version
    # status](https://docs.aws.amazon.com/codeartifact/latest/ug/packages-overview.html#package-version-status.html#package-version-status)
    # in the *CodeArtifact user guide*). To set the package version’s
    # status to `Published`, omit the `unfinished` flag when uploading the
    # final asset, or set the status using
    # [UpdatePackageVersionStatus](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_UpdatePackageVersionsStatus.html).
    # Once a package version’s status is set to `Published`, it cannot
    # change back to `Unfinished`.
    #
    # **Note:**
    #
    # Only generic packages can be published using this API. For more
    # information, see [Using generic
    # packages](https://docs.aws.amazon.com/codeartifact/latest/ug/using-generic.html)
    # in the *CodeArtifact User Guide*.
    rest_operation publish_package_version, "PublishPackageVersion", ::AWS::CodeArtifact::PublishPackageVersionRequest, ::AWS::CodeArtifact::PublishPackageVersionResponse, "POST", "/v1/package/version/publish",
      body: input.asset_content, content_type: "application/octet-stream",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {request_streaming: true}

    # Sets a resource policy on a domain that specifies permissions to
    # access it.
    #
    # When you call `PutDomainPermissionsPolicy`, the resource policy on the
    # domain is ignored when evaluting permissions. This ensures that the
    # owner of a domain cannot lock themselves out of the domain, which
    # would prevent them from being able to update the resource policy.
    rest_operation put_domain_permissions_policy, "PutDomainPermissionsPolicy", ::AWS::CodeArtifact::PutDomainPermissionsPolicyRequest, ::AWS::CodeArtifact::PutDomainPermissionsPolicyResponse, "PUT", "/v1/domain/permissions/policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Sets the package origin configuration for a package.
    #
    # The package origin configuration determines how new versions of a
    # package can be added to a repository. You can allow or block direct
    # publishing of new package versions, or ingestion and retaining of new
    # package versions from an external connection or upstream source. For
    # more information about package origin controls and configuration, see
    # [Editing package origin
    # controls](https://docs.aws.amazon.com/codeartifact/latest/ug/package-origin-controls.html)
    # in the *CodeArtifact User Guide*.
    #
    # `PutPackageOriginConfiguration` can be called on a package that
    # doesn't yet exist in the repository. When called on a package that
    # does not exist, a package is created in the repository with no
    # versions and the requested restrictions are set on the package. This
    # can be used to preemptively block ingesting or retaining any versions
    # from external connections or upstream repositories, or to block
    # publishing any versions of the package into the repository before
    # connecting any package managers or publishers to the repository.
    rest_operation put_package_origin_configuration, "PutPackageOriginConfiguration", ::AWS::CodeArtifact::PutPackageOriginConfigurationRequest, ::AWS::CodeArtifact::PutPackageOriginConfigurationResponse, "POST", "/v1/package",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Sets the resource policy on a repository that specifies permissions to
    # access it.
    #
    # When you call `PutRepositoryPermissionsPolicy`, the resource policy on
    # the repository is ignored when evaluting permissions. This ensures
    # that the owner of a repository cannot lock themselves out of the
    # repository, which would prevent them from being able to update the
    # resource policy.
    rest_operation put_repository_permissions_policy, "PutRepositoryPermissionsPolicy", ::AWS::CodeArtifact::PutRepositoryPermissionsPolicyRequest, ::AWS::CodeArtifact::PutRepositoryPermissionsPolicyResponse, "PUT", "/v1/repository/permissions/policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Adds or updates tags for a resource in CodeArtifact.
    rest_operation tag_resource, "TagResource", ::AWS::CodeArtifact::TagResourceRequest, ::AWS::CodeArtifact::TagResourceResponse, "POST", "/v1/tag",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes tags from a resource in CodeArtifact.
    rest_operation untag_resource, "UntagResource", ::AWS::CodeArtifact::UntagResourceRequest, ::AWS::CodeArtifact::UntagResourceResponse, "POST", "/v1/untag",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a package group. This API cannot be used to update a package
    # group's origin configuration or pattern. To update a package group's
    # origin configuration, use
    # [UpdatePackageGroupOriginConfiguration](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_UpdatePackageGroupOriginConfiguration.html).
    rest_operation update_package_group, "UpdatePackageGroup", ::AWS::CodeArtifact::UpdatePackageGroupRequest, ::AWS::CodeArtifact::UpdatePackageGroupResponse, "PUT", "/v1/package-group",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the package origin configuration for a package group.
    #
    # The package origin configuration determines how new versions of a
    # package can be added to a repository. You can allow or block direct
    # publishing of new package versions, or ingestion and retaining of new
    # package versions from an external connection or upstream source. For
    # more information about package group origin controls and
    # configuration, see [Package group origin
    # controls](https://docs.aws.amazon.com/codeartifact/latest/ug/package-group-origin-controls.html)
    # in the *CodeArtifact User Guide*.
    rest_operation update_package_group_origin_configuration, "UpdatePackageGroupOriginConfiguration", ::AWS::CodeArtifact::UpdatePackageGroupOriginConfigurationRequest, ::AWS::CodeArtifact::UpdatePackageGroupOriginConfigurationResponse, "PUT", "/v1/package-group-origin-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the status of one or more versions of a package. Using
    # `UpdatePackageVersionsStatus`, you can update the status of package
    # versions to `Archived`, `Published`, or `Unlisted`. To set the status
    # of a package version to `Disposed`, use
    # [DisposePackageVersions](https://docs.aws.amazon.com/codeartifact/latest/APIReference/API_DisposePackageVersions.html).
    rest_operation update_package_versions_status, "UpdatePackageVersionsStatus", ::AWS::CodeArtifact::UpdatePackageVersionsStatusRequest, ::AWS::CodeArtifact::UpdatePackageVersionsStatusResponse, "POST", "/v1/package/versions/update_status",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update the properties of a repository.
    rest_operation update_repository, "UpdateRepository", ::AWS::CodeArtifact::UpdateRepositoryRequest, ::AWS::CodeArtifact::UpdateRepositoryResponse, "PUT", "/v1/repository",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    def list_allowed_repositories_for_group_pages(input : ListAllowedRepositoriesForGroupRequest) : ::Iterator(ListAllowedRepositoriesForGroupResponse)
      Paginators::ListAllowedRepositoriesForGroup.new(self, input)
    end

    define_kwargs_overload(:list_allowed_repositories_for_group_pages, ListAllowedRepositoriesForGroupRequest, ::Iterator(ListAllowedRepositoriesForGroupResponse))

    def list_allowed_repositories_for_group_each_item(input : ListAllowedRepositoriesForGroupRequest) : ::Iterator(::String)
      list_allowed_repositories_for_group_pages(input).flat_map do |page|
        page.allowed_repositories || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_allowed_repositories_for_group_each_item, ListAllowedRepositoriesForGroupRequest, ::Iterator(::String))

    def list_associated_packages_pages(input : ListAssociatedPackagesRequest) : ::Iterator(ListAssociatedPackagesResponse)
      Paginators::ListAssociatedPackages.new(self, input)
    end

    define_kwargs_overload(:list_associated_packages_pages, ListAssociatedPackagesRequest, ::Iterator(ListAssociatedPackagesResponse))

    def list_associated_packages_each_item(input : ListAssociatedPackagesRequest) : ::Iterator(AssociatedPackage)
      list_associated_packages_pages(input).flat_map do |page|
        page.packages || ::Array(AssociatedPackage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associated_packages_each_item, ListAssociatedPackagesRequest, ::Iterator(AssociatedPackage))

    def list_domains_pages(input : ListDomainsRequest) : ::Iterator(ListDomainsResponse)
      Paginators::ListDomains.new(self, input)
    end

    define_kwargs_overload(:list_domains_pages, ListDomainsRequest, ::Iterator(ListDomainsResponse))

    def list_domains_each_item(input : ListDomainsRequest) : ::Iterator(DomainSummary)
      list_domains_pages(input).flat_map do |page|
        page.domains || ::Array(DomainSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domains_each_item, ListDomainsRequest, ::Iterator(DomainSummary))

    def list_package_groups_pages(input : ListPackageGroupsRequest) : ::Iterator(ListPackageGroupsResponse)
      Paginators::ListPackageGroups.new(self, input)
    end

    define_kwargs_overload(:list_package_groups_pages, ListPackageGroupsRequest, ::Iterator(ListPackageGroupsResponse))

    def list_package_groups_each_item(input : ListPackageGroupsRequest) : ::Iterator(PackageGroupSummary)
      list_package_groups_pages(input).flat_map do |page|
        page.package_groups || ::Array(PackageGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_package_groups_each_item, ListPackageGroupsRequest, ::Iterator(PackageGroupSummary))

    def list_packages_pages(input : ListPackagesRequest) : ::Iterator(ListPackagesResponse)
      Paginators::ListPackages.new(self, input)
    end

    define_kwargs_overload(:list_packages_pages, ListPackagesRequest, ::Iterator(ListPackagesResponse))

    def list_packages_each_item(input : ListPackagesRequest) : ::Iterator(PackageSummary)
      list_packages_pages(input).flat_map do |page|
        page.packages || ::Array(PackageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_packages_each_item, ListPackagesRequest, ::Iterator(PackageSummary))

    def list_package_version_assets_pages(input : ListPackageVersionAssetsRequest) : ::Iterator(ListPackageVersionAssetsResponse)
      Paginators::ListPackageVersionAssets.new(self, input)
    end

    define_kwargs_overload(:list_package_version_assets_pages, ListPackageVersionAssetsRequest, ::Iterator(ListPackageVersionAssetsResponse))

    def list_package_version_assets_each_item(input : ListPackageVersionAssetsRequest) : ::Iterator(AssetSummary)
      list_package_version_assets_pages(input).flat_map do |page|
        page.assets || ::Array(AssetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_package_version_assets_each_item, ListPackageVersionAssetsRequest, ::Iterator(AssetSummary))

    def list_package_versions_pages(input : ListPackageVersionsRequest) : ::Iterator(ListPackageVersionsResponse)
      Paginators::ListPackageVersions.new(self, input)
    end

    define_kwargs_overload(:list_package_versions_pages, ListPackageVersionsRequest, ::Iterator(ListPackageVersionsResponse))

    def list_package_versions_each_item(input : ListPackageVersionsRequest) : ::Iterator(PackageVersionSummary)
      list_package_versions_pages(input).flat_map do |page|
        page.versions || ::Array(PackageVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_package_versions_each_item, ListPackageVersionsRequest, ::Iterator(PackageVersionSummary))

    def list_repositories_pages(input : ListRepositoriesRequest) : ::Iterator(ListRepositoriesResponse)
      Paginators::ListRepositories.new(self, input)
    end

    define_kwargs_overload(:list_repositories_pages, ListRepositoriesRequest, ::Iterator(ListRepositoriesResponse))

    def list_repositories_each_item(input : ListRepositoriesRequest) : ::Iterator(RepositorySummary)
      list_repositories_pages(input).flat_map do |page|
        page.repositories || ::Array(RepositorySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_repositories_each_item, ListRepositoriesRequest, ::Iterator(RepositorySummary))

    def list_repositories_in_domain_pages(input : ListRepositoriesInDomainRequest) : ::Iterator(ListRepositoriesInDomainResponse)
      Paginators::ListRepositoriesInDomain.new(self, input)
    end

    define_kwargs_overload(:list_repositories_in_domain_pages, ListRepositoriesInDomainRequest, ::Iterator(ListRepositoriesInDomainResponse))

    def list_repositories_in_domain_each_item(input : ListRepositoriesInDomainRequest) : ::Iterator(RepositorySummary)
      list_repositories_in_domain_pages(input).flat_map do |page|
        page.repositories || ::Array(RepositorySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_repositories_in_domain_each_item, ListRepositoriesInDomainRequest, ::Iterator(RepositorySummary))

    def list_sub_package_groups_pages(input : ListSubPackageGroupsRequest) : ::Iterator(ListSubPackageGroupsResponse)
      Paginators::ListSubPackageGroups.new(self, input)
    end

    define_kwargs_overload(:list_sub_package_groups_pages, ListSubPackageGroupsRequest, ::Iterator(ListSubPackageGroupsResponse))

    def list_sub_package_groups_each_item(input : ListSubPackageGroupsRequest) : ::Iterator(PackageGroupSummary)
      list_sub_package_groups_pages(input).flat_map do |page|
        page.package_groups || ::Array(PackageGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sub_package_groups_each_item, ListSubPackageGroupsRequest, ::Iterator(PackageGroupSummary))
    OPERATIONS = {
      {name: :associate_external_connection, input: AssociateExternalConnectionRequest, output: AssociateExternalConnectionResponse, kind: :request},
      {name: :copy_package_versions, input: CopyPackageVersionsRequest, output: CopyPackageVersionsResponse, kind: :request},
      {name: :create_domain, input: CreateDomainRequest, output: CreateDomainResponse, kind: :request},
      {name: :create_package_group, input: CreatePackageGroupRequest, output: CreatePackageGroupResponse, kind: :request},
      {name: :create_repository, input: CreateRepositoryRequest, output: CreateRepositoryResponse, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: DeleteDomainResponse, kind: :request},
      {name: :delete_domain_permissions_policy, input: DeleteDomainPermissionsPolicyRequest, output: DeleteDomainPermissionsPolicyResponse, kind: :request},
      {name: :delete_package, input: DeletePackageRequest, output: DeletePackageResponse, kind: :request},
      {name: :delete_package_group, input: DeletePackageGroupRequest, output: DeletePackageGroupResponse, kind: :request},
      {name: :delete_package_versions, input: DeletePackageVersionsRequest, output: DeletePackageVersionsResponse, kind: :request},
      {name: :delete_repository, input: DeleteRepositoryRequest, output: DeleteRepositoryResponse, kind: :request},
      {name: :delete_repository_permissions_policy, input: DeleteRepositoryPermissionsPolicyRequest, output: DeleteRepositoryPermissionsPolicyResponse, kind: :request},
      {name: :describe_domain, input: DescribeDomainRequest, output: DescribeDomainResponse, kind: :request},
      {name: :describe_package, input: DescribePackageRequest, output: DescribePackageResponse, kind: :request},
      {name: :describe_package_group, input: DescribePackageGroupRequest, output: DescribePackageGroupResponse, kind: :request},
      {name: :describe_package_version, input: DescribePackageVersionRequest, output: DescribePackageVersionResponse, kind: :request},
      {name: :describe_repository, input: DescribeRepositoryRequest, output: DescribeRepositoryResponse, kind: :request},
      {name: :disassociate_external_connection, input: DisassociateExternalConnectionRequest, output: DisassociateExternalConnectionResponse, kind: :request},
      {name: :dispose_package_versions, input: DisposePackageVersionsRequest, output: DisposePackageVersionsResponse, kind: :request},
      {name: :get_associated_package_group, input: GetAssociatedPackageGroupRequest, output: GetAssociatedPackageGroupResponse, kind: :request},
      {name: :get_authorization_token, input: GetAuthorizationTokenRequest, output: GetAuthorizationTokenResponse, kind: :request},
      {name: :get_domain_permissions_policy, input: GetDomainPermissionsPolicyRequest, output: GetDomainPermissionsPolicyResponse, kind: :request},
      {name: :get_package_version_asset, input: GetPackageVersionAssetRequest, output: GetPackageVersionAssetResponse, kind: :streaming},
      {name: :get_package_version_readme, input: GetPackageVersionReadmeRequest, output: GetPackageVersionReadmeResponse, kind: :request},
      {name: :get_repository_endpoint, input: GetRepositoryEndpointRequest, output: GetRepositoryEndpointResponse, kind: :request},
      {name: :get_repository_permissions_policy, input: GetRepositoryPermissionsPolicyRequest, output: GetRepositoryPermissionsPolicyResponse, kind: :request},
      {name: :list_allowed_repositories_for_group, input: ListAllowedRepositoriesForGroupRequest, output: ListAllowedRepositoriesForGroupResponse, kind: :request},
      {name: :list_associated_packages, input: ListAssociatedPackagesRequest, output: ListAssociatedPackagesResponse, kind: :request},
      {name: :list_domains, input: ListDomainsRequest, output: ListDomainsResponse, kind: :request},
      {name: :list_package_groups, input: ListPackageGroupsRequest, output: ListPackageGroupsResponse, kind: :request},
      {name: :list_packages, input: ListPackagesRequest, output: ListPackagesResponse, kind: :request},
      {name: :list_package_version_assets, input: ListPackageVersionAssetsRequest, output: ListPackageVersionAssetsResponse, kind: :request},
      {name: :list_package_version_dependencies, input: ListPackageVersionDependenciesRequest, output: ListPackageVersionDependenciesResponse, kind: :request},
      {name: :list_package_versions, input: ListPackageVersionsRequest, output: ListPackageVersionsResponse, kind: :request},
      {name: :list_repositories, input: ListRepositoriesRequest, output: ListRepositoriesResponse, kind: :request},
      {name: :list_repositories_in_domain, input: ListRepositoriesInDomainRequest, output: ListRepositoriesInDomainResponse, kind: :request},
      {name: :list_sub_package_groups, input: ListSubPackageGroupsRequest, output: ListSubPackageGroupsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :publish_package_version, input: PublishPackageVersionRequest, output: PublishPackageVersionResponse, kind: :request},
      {name: :put_domain_permissions_policy, input: PutDomainPermissionsPolicyRequest, output: PutDomainPermissionsPolicyResponse, kind: :request},
      {name: :put_package_origin_configuration, input: PutPackageOriginConfigurationRequest, output: PutPackageOriginConfigurationResponse, kind: :request},
      {name: :put_repository_permissions_policy, input: PutRepositoryPermissionsPolicyRequest, output: PutRepositoryPermissionsPolicyResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_package_group, input: UpdatePackageGroupRequest, output: UpdatePackageGroupResponse, kind: :request},
      {name: :update_package_group_origin_configuration, input: UpdatePackageGroupOriginConfigurationRequest, output: UpdatePackageGroupOriginConfigurationResponse, kind: :request},
      {name: :update_package_versions_status, input: UpdatePackageVersionsStatusRequest, output: UpdatePackageVersionsStatusResponse, kind: :request},
      {name: :update_repository, input: UpdateRepositoryRequest, output: UpdateRepositoryResponse, kind: :request},
    }
  end
end
