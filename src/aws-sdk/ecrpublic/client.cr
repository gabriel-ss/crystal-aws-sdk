require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ECRPublic
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("SpencerFrontendService", "api.ecr-public", "1.1", config, signing_name: "ecr-public", sdk_id: "ECR PUBLIC")
    end

    # Associates a repository with another repository of a different type in
    # the same public registry, so that the Amazon ECR Public Gallery shows
    # them side by side. One repository must be `FREE` and the other must be
    # `PREMIUM`. Both repositories must already exist, and each repository
    # can have at most one associated repository.
    json_operation associate_repositories, "AssociateRepositories", ::AWS::ECRPublic::AssociateRepositoriesRequest, ::AWS::ECRPublic::AssociateRepositoriesResponse,
      errors: [AssociationAlreadyExistsException, InvalidParameterException, LimitExceededException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Checks the availability of one or more image layers that are within a
    # repository in a public registry. When an image is pushed to a
    # repository, each image layer is checked to verify if it has been
    # uploaded before. If it has been uploaded, then the image layer is
    # skipped.
    #
    # **Note:**
    #
    # This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    json_operation batch_check_layer_availability, "BatchCheckLayerAvailability", ::AWS::ECRPublic::BatchCheckLayerAvailabilityRequest, ::AWS::ECRPublic::BatchCheckLayerAvailabilityResponse,
      errors: [InvalidParameterException, RegistryNotFoundException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Deletes a list of specified images that are within a repository in a
    # public registry. Images are specified with either an `imageTag` or
    # `imageDigest`.
    #
    # You can remove a tag from an image by specifying the image's tag in
    # your request. When you remove the last tag from an image, the image is
    # deleted from your repository.
    #
    # You can completely delete an image (and all of its tags) by specifying
    # the digest of the image in your request.
    json_operation batch_delete_image, "BatchDeleteImage", ::AWS::ECRPublic::BatchDeleteImageRequest, ::AWS::ECRPublic::BatchDeleteImageResponse,
      errors: [DeletionNotAllowedException, InvalidParameterException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Informs Amazon ECR that the image layer upload is complete for a
    # specified public registry, repository name, and upload ID. You can
    # optionally provide a `sha256` digest of the image layer for data
    # validation purposes.
    #
    # When an image is pushed, the CompleteLayerUpload API is called once
    # for each new image layer to verify that the upload is complete.
    #
    # **Note:**
    #
    # This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    json_operation complete_layer_upload, "CompleteLayerUpload", ::AWS::ECRPublic::CompleteLayerUploadRequest, ::AWS::ECRPublic::CompleteLayerUploadResponse,
      errors: [EmptyUploadException, InvalidLayerException, InvalidParameterException, LayerAlreadyExistsException, LayerPartTooSmallException, RegistryNotFoundException, RepositoryNotFoundException, ServerException, UnsupportedCommandException, UploadNotFoundException]

    # Creates a premium repository in a public registry for paid content
    # that's sold through Amazon Web Services Marketplace. Your registry
    # must be verified and have an approved custom registry alias;
    # otherwise, the request fails with `ValidationException`. The
    # repository starts in the `DRAFT` state, and you make it available with
    # `SetRepositoryState`.
    json_operation create_premium_repository, "CreatePremiumRepository", ::AWS::ECRPublic::CreatePremiumRepositoryRequest, ::AWS::ECRPublic::CreatePremiumRepositoryResponse,
      errors: [InvalidParameterException, InvalidTagParameterException, LimitExceededException, RepositoryAlreadyExistsException, ServerException, TooManyTagsException, UnsupportedCommandException, ValidationException]

    # Creates a repository in a public registry. For more information, see
    # [Public
    # repositories](https://docs.aws.amazon.com/AmazonECR/latest/public/public-repositories.html)
    # in the *Amazon Elastic Container Registry Public User Guide*.
    json_operation create_repository, "CreateRepository", ::AWS::ECRPublic::CreateRepositoryRequest, ::AWS::ECRPublic::CreateRepositoryResponse,
      errors: [InvalidParameterException, InvalidTagParameterException, LimitExceededException, RepositoryAlreadyExistsException, ServerException, TooManyTagsException, UnsupportedCommandException]

    # Deletes a premium repository in a public registry. The repository must
    # be empty before you can delete it. While the repository is in the
    # `DRAFT` state, you can remove images with `BatchDeleteImage`; after it
    # leaves the `DRAFT` state, deprecate images with `SetImageStatus`.
    json_operation delete_premium_repository, "DeletePremiumRepository", ::AWS::ECRPublic::DeletePremiumRepositoryRequest, ::AWS::ECRPublic::DeletePremiumRepositoryResponse,
      errors: [InvalidParameterException, LimitExceededException, RepositoryNotEmptyException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Deletes the repository policy that's associated with the specified
    # premium repository.
    json_operation delete_premium_repository_policy, "DeletePremiumRepositoryPolicy", ::AWS::ECRPublic::DeletePremiumRepositoryPolicyRequest, ::AWS::ECRPublic::DeletePremiumRepositoryPolicyResponse,
      errors: [InvalidParameterException, LimitExceededException, RepositoryNotFoundException, RepositoryPolicyNotFoundException, ServerException, UnsupportedCommandException]

    # Deletes a repository in a public registry. If the repository contains
    # images, you must either manually delete all images in the repository
    # or use the `force` option. This option deletes all images on your
    # behalf before deleting the repository.
    json_operation delete_repository, "DeleteRepository", ::AWS::ECRPublic::DeleteRepositoryRequest, ::AWS::ECRPublic::DeleteRepositoryResponse,
      errors: [InvalidParameterException, RepositoryNotEmptyException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Deletes the repository policy that's associated with the specified
    # repository.
    json_operation delete_repository_policy, "DeleteRepositoryPolicy", ::AWS::ECRPublic::DeleteRepositoryPolicyRequest, ::AWS::ECRPublic::DeleteRepositoryPolicyResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, RepositoryPolicyNotFoundException, ServerException, UnsupportedCommandException]

    # Returns metadata about the images in a premium repository that you're
    # entitled to through an Amazon Web Services Marketplace purchase.
    json_operation describe_entitled_images, "DescribeEntitledImages", ::AWS::ECRPublic::DescribeEntitledImagesRequest, ::AWS::ECRPublic::DescribeEntitledImagesResponse,
      errors: [EntitlementNotFoundException, ImageNotFoundException, InvalidParameterException, LimitExceededException, ServerException, UnsupportedCommandException]

    # Returns the image tag details for a premium repository that you're
    # entitled to through an Amazon Web Services Marketplace purchase.
    json_operation describe_entitled_image_tags, "DescribeEntitledImageTags", ::AWS::ECRPublic::DescribeEntitledImageTagsRequest, ::AWS::ECRPublic::DescribeEntitledImageTagsResponse,
      errors: [EntitlementNotFoundException, InvalidParameterException, LimitExceededException, ServerException, UnsupportedCommandException]

    # Returns the premium repositories that you're entitled to through your
    # active Amazon Web Services Marketplace purchases. Amazon ECR looks up
    # your purchases by calling the Amazon Web Services Marketplace
    # `SearchAgreements` operation on your behalf, so you need permission
    # for the `aws-marketplace:SearchAgreements` action in addition to
    # `ecr-public:DescribeEntitledRepositories`.
    json_operation describe_entitled_repositories, "DescribeEntitledRepositories", ::AWS::ECRPublic::DescribeEntitledRepositoriesRequest, ::AWS::ECRPublic::DescribeEntitledRepositoriesResponse,
      errors: [InvalidParameterException, LimitExceededException, ServerException, UnsupportedCommandException]

    # Returns metadata that's related to the images in a repository in a
    # public registry.
    #
    # **Note:**
    #
    # Beginning with Docker version 1.9, the Docker client compresses image
    # layers before pushing them to a V2 Docker registry. The output of the
    # `docker images` command shows the uncompressed image size. Therefore,
    # it might return a larger image size than the image sizes that are
    # returned by `DescribeImages`.
    json_operation describe_images, "DescribeImages", ::AWS::ECRPublic::DescribeImagesRequest, ::AWS::ECRPublic::DescribeImagesResponse,
      errors: [ImageNotFoundException, InvalidParameterException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Returns the scan status and vulnerability findings for an image in a
    # premium repository. Images in premium repositories are scanned
    # automatically when they're pushed, and are rescanned as new
    # vulnerabilities are published. Image scanning isn't currently
    # supported for free repositories.
    json_operation describe_image_scan_findings, "DescribeImageScanFindings", ::AWS::ECRPublic::DescribeImageScanFindingsRequest, ::AWS::ECRPublic::DescribeImageScanFindingsResponse,
      errors: [ImageNotFoundException, InvalidParameterException, RepositoryNotFoundException, ScanNotFoundException, ServerException, ValidationException]

    # Returns the image tag details for a repository in a public registry.
    json_operation describe_image_tags, "DescribeImageTags", ::AWS::ECRPublic::DescribeImageTagsRequest, ::AWS::ECRPublic::DescribeImageTagsResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Describes the premium repositories in a public registry, including
    # their Amazon Web Services Marketplace products, associated
    # repositories, and state. Repositories in the `DRAFT`, `AVAILABLE`, and
    # `HIDDEN` states are returned.
    json_operation describe_premium_repositories, "DescribePremiumRepositories", ::AWS::ECRPublic::DescribePremiumRepositoriesRequest, ::AWS::ECRPublic::DescribePremiumRepositoriesResponse,
      errors: [InvalidParameterException, LimitExceededException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Returns details for a public registry.
    json_operation describe_registries, "DescribeRegistries", ::AWS::ECRPublic::DescribeRegistriesRequest, ::AWS::ECRPublic::DescribeRegistriesResponse,
      errors: [InvalidParameterException, ServerException, UnsupportedCommandException]

    # Describes repositories that are in a public registry.
    json_operation describe_repositories, "DescribeRepositories", ::AWS::ECRPublic::DescribeRepositoriesRequest, ::AWS::ECRPublic::DescribeRepositoriesResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Removes the association between two repositories in a public registry.
    # One repository must be `FREE` and the other must be `PREMIUM`.
    json_operation disassociate_repositories, "DisassociateRepositories", ::AWS::ECRPublic::DisassociateRepositoriesRequest, ::AWS::ECRPublic::DisassociateRepositoriesResponse,
      errors: [AssociationNotFoundException, InvalidParameterException, LimitExceededException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Retrieves an authorization token. An authorization token represents
    # your IAM authentication credentials. You can use it to access any
    # Amazon ECR registry that your IAM principal has access to. The
    # authorization token is valid for 12 hours. This API requires the
    # `ecr-public:GetAuthorizationToken` and `sts:GetServiceBearerToken`
    # permissions.
    json_operation get_authorization_token, "GetAuthorizationToken", ::AWS::ECRPublic::GetAuthorizationTokenRequest, ::AWS::ECRPublic::GetAuthorizationTokenResponse,
      errors: [InvalidParameterException, ServerException, UnsupportedCommandException]

    # Returns a URL that you can use to download a publisher report as a
    # compressed CSV file. You can download only reports for your own
    # account. Use `ListPublisherReports` to get the report IDs.
    json_operation get_download_url_for_publisher_report, "GetDownloadUrlForPublisherReport", ::AWS::ECRPublic::GetDownloadUrlForPublisherReportRequest, ::AWS::ECRPublic::GetDownloadUrlForPublisherReportResponse,
      errors: [InvalidParameterException, LimitExceededException, PublisherReportNotFoundException, ServerException, UnsupportedCommandException]

    # Retrieves the catalog data that's associated with a premium
    # repository.
    json_operation get_premium_repository_catalog_data, "GetPremiumRepositoryCatalogData", ::AWS::ECRPublic::GetPremiumRepositoryCatalogDataRequest, ::AWS::ECRPublic::GetPremiumRepositoryCatalogDataResponse,
      errors: [InvalidParameterException, LimitExceededException, RepositoryCatalogDataNotFoundException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Retrieves the repository policy for the specified premium repository.
    json_operation get_premium_repository_policy, "GetPremiumRepositoryPolicy", ::AWS::ECRPublic::GetPremiumRepositoryPolicyRequest, ::AWS::ECRPublic::GetPremiumRepositoryPolicyResponse,
      errors: [InvalidParameterException, LimitExceededException, RepositoryNotFoundException, RepositoryPolicyNotFoundException, ServerException, UnsupportedCommandException]

    # Retrieves catalog metadata for a public registry.
    json_operation get_registry_catalog_data, "GetRegistryCatalogData", ::AWS::ECRPublic::GetRegistryCatalogDataRequest, ::AWS::ECRPublic::GetRegistryCatalogDataResponse,
      errors: [ServerException, UnsupportedCommandException]

    # Retrieve catalog metadata for a repository in a public registry. This
    # metadata is displayed publicly in the Amazon ECR Public Gallery.
    json_operation get_repository_catalog_data, "GetRepositoryCatalogData", ::AWS::ECRPublic::GetRepositoryCatalogDataRequest, ::AWS::ECRPublic::GetRepositoryCatalogDataResponse,
      errors: [InvalidParameterException, RepositoryCatalogDataNotFoundException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Retrieves the repository policy for the specified repository.
    json_operation get_repository_policy, "GetRepositoryPolicy", ::AWS::ECRPublic::GetRepositoryPolicyRequest, ::AWS::ECRPublic::GetRepositoryPolicyResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, RepositoryPolicyNotFoundException, ServerException, UnsupportedCommandException]

    # Notifies Amazon ECR that you intend to upload an image layer.
    #
    # When an image is pushed, the InitiateLayerUpload API is called once
    # for each image layer that hasn't already been uploaded. Whether an
    # image layer uploads is determined by the BatchCheckLayerAvailability
    # API action.
    #
    # **Note:**
    #
    # This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    json_operation initiate_layer_upload, "InitiateLayerUpload", ::AWS::ECRPublic::InitiateLayerUploadRequest, ::AWS::ECRPublic::InitiateLayerUploadResponse,
      errors: [InvalidParameterException, RegistryNotFoundException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Lists the publisher reports for your public registry that were created
    # in the last 365 days. Each report is a compressed CSV file. Reports
    # include images in your premium repositories and in free repositories
    # that are associated with a premium repository.
    json_operation list_publisher_reports, "ListPublisherReports", ::AWS::ECRPublic::ListPublisherReportsRequest, ::AWS::ECRPublic::ListPublisherReportsResponse,
      errors: [InvalidParameterException, LimitExceededException, ServerException, UnsupportedCommandException]

    # List the tags for an Amazon ECR Public resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ECRPublic::ListTagsForResourceRequest, ::AWS::ECRPublic::ListTagsForResourceResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Creates or updates the image manifest and tags that are associated
    # with an image.
    #
    # When an image is pushed and all new image layers have been uploaded,
    # the PutImage API is called once to create or update the image manifest
    # and the tags that are associated with the image.
    #
    # **Note:**
    #
    # This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    json_operation put_image, "PutImage", ::AWS::ECRPublic::PutImageRequest, ::AWS::ECRPublic::PutImageResponse,
      errors: [ConflictException, ImageAlreadyExistsException, ImageDigestDoesNotMatchException, ImageTagAlreadyExistsException, InvalidParameterException, LayersNotFoundException, LimitExceededException, ReferencedImagesNotFoundException, RegistryNotFoundException, RepositoryNotFoundException, ServerException, UnsupportedCommandException, ValidationException]

    # Updates the catalog data for a premium repository. Fields that you
    # include replace the stored values, and fields that you leave out
    # aren't changed. A premium repository is listed in the Amazon ECR
    # Public Gallery when it's `AVAILABLE` and at least one of its Amazon
    # Web Services Marketplace products is public.
    json_operation put_premium_repository_catalog_data, "PutPremiumRepositoryCatalogData", ::AWS::ECRPublic::PutPremiumRepositoryCatalogDataRequest, ::AWS::ECRPublic::PutPremiumRepositoryCatalogDataResponse,
      errors: [InvalidParameterException, LimitExceededException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Replaces the list of Amazon Web Services Marketplace products for a
    # premium repository. You must specify the full list of products, from
    # one to five. To add a product, include it with the existing products.
    #
    # You can remove a product only while the repository is in the `DRAFT`
    # state. After the repository leaves the `DRAFT` state, you can only add
    # products. A request that leaves out an existing product fails with
    # `InvalidParameterException`.
    json_operation put_premium_repository_products, "PutPremiumRepositoryProducts", ::AWS::ECRPublic::PutPremiumRepositoryProductsRequest, ::AWS::ECRPublic::PutPremiumRepositoryProductsResponse,
      errors: [InvalidParameterException, LimitExceededException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Create or update the catalog data for a public registry.
    json_operation put_registry_catalog_data, "PutRegistryCatalogData", ::AWS::ECRPublic::PutRegistryCatalogDataRequest, ::AWS::ECRPublic::PutRegistryCatalogDataResponse,
      errors: [InvalidParameterException, ServerException, UnsupportedCommandException]

    # Creates or updates the catalog data for a repository in a public
    # registry.
    json_operation put_repository_catalog_data, "PutRepositoryCatalogData", ::AWS::ECRPublic::PutRepositoryCatalogDataRequest, ::AWS::ECRPublic::PutRepositoryCatalogDataResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Sets the status of an image in a premium repository to `ACTIVE` or
    # `DEPRECATED`. When you deprecate an image, Amazon ECR deletes it after
    # the deprecation period ends. You can't use this operation while the
    # repository is in the `DRAFT` state.
    json_operation set_image_status, "SetImageStatus", ::AWS::ECRPublic::SetImageStatusRequest, ::AWS::ECRPublic::SetImageStatusResponse,
      errors: [ConflictException, ImageNotFoundException, InvalidParameterException, RepositoryNotFoundException, ServerException, UnsupportedCommandException, ValidationException]

    # Applies a repository policy to the specified premium repository to
    # control access permissions. For more information, see [Amazon ECR
    # repository
    # policies](https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html)
    # in the *Amazon Elastic Container Registry Public User Guide*.
    json_operation set_premium_repository_policy, "SetPremiumRepositoryPolicy", ::AWS::ECRPublic::SetPremiumRepositoryPolicyRequest, ::AWS::ECRPublic::SetPremiumRepositoryPolicyResponse,
      errors: [InvalidParameterException, LimitExceededException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Applies a repository policy to the specified public repository to
    # control access permissions. For more information, see [Amazon ECR
    # repository
    # policies](https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html)
    # in the *Amazon Elastic Container Registry Public User Guide*.
    json_operation set_repository_policy, "SetRepositoryPolicy", ::AWS::ECRPublic::SetRepositoryPolicyRequest, ::AWS::ECRPublic::SetRepositoryPolicyResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Sets the state of a premium repository. Use the state to control
    # whether the repository is shown in the Amazon ECR Public Gallery. A
    # premium repository is listed in the Amazon ECR Public Gallery when
    # it's `AVAILABLE` and at least one of its Amazon Web Services
    # Marketplace products is public.
    json_operation set_repository_state, "SetRepositoryState", ::AWS::ECRPublic::SetRepositoryStateRequest, ::AWS::ECRPublic::SetRepositoryStateResponse,
      errors: [InvalidParameterException, LimitExceededException, RepositoryNotFoundException, ServerException, UnsupportedCommandException]

    # Associates the specified tags to a resource with the specified
    # `resourceArn`. If existing tags on a resource aren't specified in the
    # request parameters, they aren't changed. When a resource is deleted,
    # the tags associated with that resource are also deleted.
    json_operation tag_resource, "TagResource", ::AWS::ECRPublic::TagResourceRequest, ::AWS::ECRPublic::TagResourceResponse,
      errors: [InvalidParameterException, InvalidTagParameterException, RepositoryNotFoundException, ServerException, TooManyTagsException, UnsupportedCommandException]

    # Deletes specified tags from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::ECRPublic::UntagResourceRequest, ::AWS::ECRPublic::UntagResourceResponse,
      errors: [InvalidParameterException, InvalidTagParameterException, RepositoryNotFoundException, ServerException, TooManyTagsException, UnsupportedCommandException]

    # Uploads an image layer part to Amazon ECR.
    #
    # When an image is pushed, each new image layer is uploaded in parts.
    # The maximum size of each image layer part can be 20971520 bytes (about
    # 20MB). The UploadLayerPart API is called once for each new image layer
    # part.
    #
    # **Note:**
    #
    # This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    json_operation upload_layer_part, "UploadLayerPart", ::AWS::ECRPublic::UploadLayerPartRequest, ::AWS::ECRPublic::UploadLayerPartResponse,
      errors: [InvalidLayerPartException, InvalidParameterException, LimitExceededException, RegistryNotFoundException, RepositoryNotFoundException, ServerException, UnsupportedCommandException, UploadNotFoundException]

    def describe_entitled_images_pages(input : DescribeEntitledImagesRequest) : ::Iterator(DescribeEntitledImagesResponse)
      Paginators::DescribeEntitledImages.new(self, input)
    end

    define_kwargs_overload(:describe_entitled_images_pages, DescribeEntitledImagesRequest, ::Iterator(DescribeEntitledImagesResponse))

    def describe_entitled_images_each_item(input : DescribeEntitledImagesRequest) : ::Iterator(EntitledImageDetail)
      describe_entitled_images_pages(input).flat_map do |page|
        page.image_details || ::Array(EntitledImageDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_entitled_images_each_item, DescribeEntitledImagesRequest, ::Iterator(EntitledImageDetail))

    def describe_entitled_image_tags_pages(input : DescribeEntitledImageTagsRequest) : ::Iterator(DescribeEntitledImageTagsResponse)
      Paginators::DescribeEntitledImageTags.new(self, input)
    end

    define_kwargs_overload(:describe_entitled_image_tags_pages, DescribeEntitledImageTagsRequest, ::Iterator(DescribeEntitledImageTagsResponse))

    def describe_entitled_image_tags_each_item(input : DescribeEntitledImageTagsRequest) : ::Iterator(EntitledImageTagDetail)
      describe_entitled_image_tags_pages(input).flat_map do |page|
        page.image_tag_details || ::Array(EntitledImageTagDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_entitled_image_tags_each_item, DescribeEntitledImageTagsRequest, ::Iterator(EntitledImageTagDetail))

    def describe_entitled_repositories_pages(input : DescribeEntitledRepositoriesRequest) : ::Iterator(DescribeEntitledRepositoriesResponse)
      Paginators::DescribeEntitledRepositories.new(self, input)
    end

    define_kwargs_overload(:describe_entitled_repositories_pages, DescribeEntitledRepositoriesRequest, ::Iterator(DescribeEntitledRepositoriesResponse))

    def describe_entitled_repositories_each_item(input : DescribeEntitledRepositoriesRequest) : ::Iterator(EntitledRepository)
      describe_entitled_repositories_pages(input).flat_map do |page|
        page.repositories || ::Array(EntitledRepository?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_entitled_repositories_each_item, DescribeEntitledRepositoriesRequest, ::Iterator(EntitledRepository))

    def describe_images_pages(input : DescribeImagesRequest) : ::Iterator(DescribeImagesResponse)
      Paginators::DescribeImages.new(self, input)
    end

    define_kwargs_overload(:describe_images_pages, DescribeImagesRequest, ::Iterator(DescribeImagesResponse))

    def describe_images_each_item(input : DescribeImagesRequest) : ::Iterator(ImageDetail)
      describe_images_pages(input).flat_map do |page|
        page.image_details || ::Array(ImageDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_images_each_item, DescribeImagesRequest, ::Iterator(ImageDetail))

    def describe_image_scan_findings_pages(input : DescribeImageScanFindingsRequest) : ::Iterator(DescribeImageScanFindingsResponse)
      Paginators::DescribeImageScanFindings.new(self, input)
    end

    define_kwargs_overload(:describe_image_scan_findings_pages, DescribeImageScanFindingsRequest, ::Iterator(DescribeImageScanFindingsResponse))

    def describe_image_scan_findings_each_item(input : DescribeImageScanFindingsRequest) : ::Iterator(ImageScanFinding)
      describe_image_scan_findings_pages(input).flat_map do |page|
        page.image_scan_findings.try(&.findings) || ::Array(ImageScanFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_image_scan_findings_each_item, DescribeImageScanFindingsRequest, ::Iterator(ImageScanFinding))

    def describe_image_tags_pages(input : DescribeImageTagsRequest) : ::Iterator(DescribeImageTagsResponse)
      Paginators::DescribeImageTags.new(self, input)
    end

    define_kwargs_overload(:describe_image_tags_pages, DescribeImageTagsRequest, ::Iterator(DescribeImageTagsResponse))

    def describe_image_tags_each_item(input : DescribeImageTagsRequest) : ::Iterator(ImageTagDetail)
      describe_image_tags_pages(input).flat_map do |page|
        page.image_tag_details || ::Array(ImageTagDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_image_tags_each_item, DescribeImageTagsRequest, ::Iterator(ImageTagDetail))

    def describe_premium_repositories_pages(input : DescribePremiumRepositoriesRequest) : ::Iterator(DescribePremiumRepositoriesResponse)
      Paginators::DescribePremiumRepositories.new(self, input)
    end

    define_kwargs_overload(:describe_premium_repositories_pages, DescribePremiumRepositoriesRequest, ::Iterator(DescribePremiumRepositoriesResponse))

    def describe_premium_repositories_each_item(input : DescribePremiumRepositoriesRequest) : ::Iterator(PremiumRepository)
      describe_premium_repositories_pages(input).flat_map do |page|
        page.repositories || ::Array(PremiumRepository?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_premium_repositories_each_item, DescribePremiumRepositoriesRequest, ::Iterator(PremiumRepository))

    def describe_registries_pages(input : DescribeRegistriesRequest) : ::Iterator(DescribeRegistriesResponse)
      Paginators::DescribeRegistries.new(self, input)
    end

    define_kwargs_overload(:describe_registries_pages, DescribeRegistriesRequest, ::Iterator(DescribeRegistriesResponse))

    def describe_registries_each_item(input : DescribeRegistriesRequest) : ::Iterator(Registry)
      describe_registries_pages(input).flat_map do |page|
        page.registries || ::Array(Registry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_registries_each_item, DescribeRegistriesRequest, ::Iterator(Registry))

    def describe_repositories_pages(input : DescribeRepositoriesRequest) : ::Iterator(DescribeRepositoriesResponse)
      Paginators::DescribeRepositories.new(self, input)
    end

    define_kwargs_overload(:describe_repositories_pages, DescribeRepositoriesRequest, ::Iterator(DescribeRepositoriesResponse))

    def describe_repositories_each_item(input : DescribeRepositoriesRequest) : ::Iterator(Repository)
      describe_repositories_pages(input).flat_map do |page|
        page.repositories || ::Array(Repository?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_repositories_each_item, DescribeRepositoriesRequest, ::Iterator(Repository))

    def list_publisher_reports_pages(input : ListPublisherReportsRequest) : ::Iterator(ListPublisherReportsResponse)
      Paginators::ListPublisherReports.new(self, input)
    end

    define_kwargs_overload(:list_publisher_reports_pages, ListPublisherReportsRequest, ::Iterator(ListPublisherReportsResponse))

    def list_publisher_reports_each_item(input : ListPublisherReportsRequest) : ::Iterator(PublisherReport)
      list_publisher_reports_pages(input).flat_map do |page|
        page.reports || ::Array(PublisherReport?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_publisher_reports_each_item, ListPublisherReportsRequest, ::Iterator(PublisherReport))

    # Wait until an image scan is complete and findings can be accessed
    def wait_until_image_scan_complete(input : DescribeImageScanFindingsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeImageScanFindingsResponse
      AWS::Waiters.poll(
        waiter_name: "ImageScanComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeImageScanFindingsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_image_scan_findings(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_scan_status).try(&.status).try { |__v| __v.to_s == "COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_scan_status).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ScanNotFoundException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_scan_status).try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_scan_status).try(&.status).try { |__v| __v.to_s == "UNSUPPORTED_IMAGE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_scan_status).try(&.status).try { |__v| __v.to_s == "SCAN_ELIGIBILITY_EXPIRED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_scan_status).try(&.status).try { |__v| __v.to_s == "FINDINGS_UNAVAILABLE" }))))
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
      end.as(DescribeImageScanFindingsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_image_scan_complete, DescribeImageScanFindingsRequest, DescribeImageScanFindingsResponse)
    OPERATIONS = {
      {name: :associate_repositories, input: AssociateRepositoriesRequest, output: AssociateRepositoriesResponse, kind: :request},
      {name: :batch_check_layer_availability, input: BatchCheckLayerAvailabilityRequest, output: BatchCheckLayerAvailabilityResponse, kind: :request},
      {name: :batch_delete_image, input: BatchDeleteImageRequest, output: BatchDeleteImageResponse, kind: :request},
      {name: :complete_layer_upload, input: CompleteLayerUploadRequest, output: CompleteLayerUploadResponse, kind: :request},
      {name: :create_premium_repository, input: CreatePremiumRepositoryRequest, output: CreatePremiumRepositoryResponse, kind: :request},
      {name: :create_repository, input: CreateRepositoryRequest, output: CreateRepositoryResponse, kind: :request},
      {name: :delete_premium_repository, input: DeletePremiumRepositoryRequest, output: DeletePremiumRepositoryResponse, kind: :request},
      {name: :delete_premium_repository_policy, input: DeletePremiumRepositoryPolicyRequest, output: DeletePremiumRepositoryPolicyResponse, kind: :request},
      {name: :delete_repository, input: DeleteRepositoryRequest, output: DeleteRepositoryResponse, kind: :request},
      {name: :delete_repository_policy, input: DeleteRepositoryPolicyRequest, output: DeleteRepositoryPolicyResponse, kind: :request},
      {name: :describe_entitled_images, input: DescribeEntitledImagesRequest, output: DescribeEntitledImagesResponse, kind: :request},
      {name: :describe_entitled_image_tags, input: DescribeEntitledImageTagsRequest, output: DescribeEntitledImageTagsResponse, kind: :request},
      {name: :describe_entitled_repositories, input: DescribeEntitledRepositoriesRequest, output: DescribeEntitledRepositoriesResponse, kind: :request},
      {name: :describe_images, input: DescribeImagesRequest, output: DescribeImagesResponse, kind: :request},
      {name: :describe_image_scan_findings, input: DescribeImageScanFindingsRequest, output: DescribeImageScanFindingsResponse, kind: :request},
      {name: :describe_image_tags, input: DescribeImageTagsRequest, output: DescribeImageTagsResponse, kind: :request},
      {name: :describe_premium_repositories, input: DescribePremiumRepositoriesRequest, output: DescribePremiumRepositoriesResponse, kind: :request},
      {name: :describe_registries, input: DescribeRegistriesRequest, output: DescribeRegistriesResponse, kind: :request},
      {name: :describe_repositories, input: DescribeRepositoriesRequest, output: DescribeRepositoriesResponse, kind: :request},
      {name: :disassociate_repositories, input: DisassociateRepositoriesRequest, output: DisassociateRepositoriesResponse, kind: :request},
      {name: :get_authorization_token, input: GetAuthorizationTokenRequest, output: GetAuthorizationTokenResponse, kind: :request},
      {name: :get_download_url_for_publisher_report, input: GetDownloadUrlForPublisherReportRequest, output: GetDownloadUrlForPublisherReportResponse, kind: :request},
      {name: :get_premium_repository_catalog_data, input: GetPremiumRepositoryCatalogDataRequest, output: GetPremiumRepositoryCatalogDataResponse, kind: :request},
      {name: :get_premium_repository_policy, input: GetPremiumRepositoryPolicyRequest, output: GetPremiumRepositoryPolicyResponse, kind: :request},
      {name: :get_registry_catalog_data, input: GetRegistryCatalogDataRequest, output: GetRegistryCatalogDataResponse, kind: :request},
      {name: :get_repository_catalog_data, input: GetRepositoryCatalogDataRequest, output: GetRepositoryCatalogDataResponse, kind: :request},
      {name: :get_repository_policy, input: GetRepositoryPolicyRequest, output: GetRepositoryPolicyResponse, kind: :request},
      {name: :initiate_layer_upload, input: InitiateLayerUploadRequest, output: InitiateLayerUploadResponse, kind: :request},
      {name: :list_publisher_reports, input: ListPublisherReportsRequest, output: ListPublisherReportsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_image, input: PutImageRequest, output: PutImageResponse, kind: :request},
      {name: :put_premium_repository_catalog_data, input: PutPremiumRepositoryCatalogDataRequest, output: PutPremiumRepositoryCatalogDataResponse, kind: :request},
      {name: :put_premium_repository_products, input: PutPremiumRepositoryProductsRequest, output: PutPremiumRepositoryProductsResponse, kind: :request},
      {name: :put_registry_catalog_data, input: PutRegistryCatalogDataRequest, output: PutRegistryCatalogDataResponse, kind: :request},
      {name: :put_repository_catalog_data, input: PutRepositoryCatalogDataRequest, output: PutRepositoryCatalogDataResponse, kind: :request},
      {name: :set_image_status, input: SetImageStatusRequest, output: SetImageStatusResponse, kind: :request},
      {name: :set_premium_repository_policy, input: SetPremiumRepositoryPolicyRequest, output: SetPremiumRepositoryPolicyResponse, kind: :request},
      {name: :set_repository_policy, input: SetRepositoryPolicyRequest, output: SetRepositoryPolicyResponse, kind: :request},
      {name: :set_repository_state, input: SetRepositoryStateRequest, output: SetRepositoryStateResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :upload_layer_part, input: UploadLayerPartRequest, output: UploadLayerPartResponse, kind: :request},
    }
  end
end
