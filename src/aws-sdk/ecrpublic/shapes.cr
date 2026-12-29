require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ECRPublic
  class AssociateRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the repositories to associate. If you do not
    # specify a registry, the default public registry is assumed. You can
    # specify only your own account ID. Cross-account access through a
    # repository policy isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the source repository.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The type of the source repository. Valid values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType, required: true

    # **Required.**
    # The name of the repository to associate with the source repository.
    member associated_repository_name : ::String, "associatedRepositoryName", required: true

    # **Required.**
    # The type of the repository to associate with the source repository.
    # This must be different from the type of the source repository. Valid
    # values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member associated_repository_type : (AWS::ECRPublic::RepositoryType | ::String), "associatedRepositoryType", converter: AWS::ECRPublic::Converters::RepositoryType, required: true

    define_shape_methods
  end

  class AssociateRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The name of the source repository.
    member repository_name : ::String, "repositoryName"

    # The type of the source repository.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # The name of the repository that's associated with the source
    # repository.
    member associated_repository_name : ::String, "associatedRepositoryName"

    # The type of the repository that's associated with the source
    # repository.
    member associated_repository_type : (AWS::ECRPublic::RepositoryType | ::String), "associatedRepositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    define_shape_methods
  end

  # An object that identifies a repository that's associated with another
  # repository.
  class AssociatedRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the associated repository.
    member repository_name : ::String, "repositoryName"

    # The type of the associated repository.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    define_shape_methods
  end

  struct AssociationAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # One of the specified repositories is already associated with another
  # repository. A repository can have only one associated repository. Use
  # `DisassociateRepositories` to remove the existing association, then try
  # again.
  class AssociationAlreadyExistsException < ServiceError
    json_error AssociationAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct AssociationNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified repositories aren't associated. Check the repository names
  # and types, and use `DescribePremiumRepositories` or
  # `DescribeRepositories` to check the current association.
  class AssociationNotFoundException < ServiceError
    json_error AssociationNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An authorization token data object that corresponds to a public
  # registry.
  class AuthorizationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A base64-encoded string that contains authorization data for a public
    # Amazon ECR registry. When the string is decoded, it's presented in the
    # format `user:password` for public registry authentication using
    # `docker login`.
    member authorization_token : ::String, "authorizationToken"

    # The Unix time in seconds and milliseconds when the authorization token
    # expires. Authorization tokens are valid for 12 hours.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class BatchCheckLayerAvailabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID, or registry alias, associated with
    # the public registry that contains the image layers to check. If you do
    # not specify a registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that's associated with the image layers to
    # check.
    member repository_name : ::String, "repositoryName", required: true

    # The type of the repository. If you don't specify a type, Amazon ECR
    # uses `FREE`. Valid values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # **Required.**
    # The digests of the image layers to check.
    member layer_digests : ::Array(::String), "layerDigests", required: true

    define_shape_methods
  end

  class BatchCheckLayerAvailabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of image layer objects that correspond to the image layer
    # references in the request.
    member layers : ::Array(AWS::ECRPublic::Layer), "layers"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECRPublic::LayerFailure), "failures"

    define_shape_methods
  end

  class BatchDeleteImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID, or registry alias, that's
    # associated with the registry that contains the image to delete. If you
    # do not specify a registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The repository in a public registry that contains the image to delete.
    member repository_name : ::String, "repositoryName", required: true

    # The type of the repository. If you don't specify a type, Amazon ECR
    # uses `FREE`. Valid values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # **Required.**
    # A list of image ID references that correspond to images to delete. The
    # format of the `imageIds` reference is `imageTag=tag` or
    # `imageDigest=digest`.
    member image_ids : ::Array(AWS::ECRPublic::ImageIdentifier), "imageIds", required: true

    define_shape_methods
  end

  class BatchDeleteImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The image IDs of the deleted images.
    member image_ids : ::Array(AWS::ECRPublic::ImageIdentifier), "imageIds"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECRPublic::ImageFailure), "failures"

    define_shape_methods
  end

  class CompleteLayerUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID, or registry alias, associated with
    # the registry where layers are uploaded. If you do not specify a
    # registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository in a public registry to associate with the
    # image layer.
    member repository_name : ::String, "repositoryName", required: true

    # The type of the repository. If you don't specify a type, Amazon ECR
    # uses `FREE`. Valid values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # **Required.**
    # The upload ID from a previous `InitiateLayerUpload` operation to
    # associate with the image layer.
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The `sha256` digest of the image layer.
    member layer_digests : ::Array(::String), "layerDigests", required: true

    define_shape_methods
  end

  class CompleteLayerUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The public registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The type of the repository.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # The upload ID that's associated with the layer.
    member upload_id : ::String, "uploadId"

    # The `sha256` digest of the image layer.
    member layer_digest : ::String, "layerDigest"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # Another operation is in progress on the same resource. Wait and then
  # retry the request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # An object that contains details about the container image involved in a
  # finding.
  class ContainerImageDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The architecture of the image.
    member architecture : ::String, "architecture"

    # The image author.
    member author : ::String, "author"

    # The digest of the image.
    member image_hash : ::String, "imageHash"

    # The image tags that are associated with the image.
    member image_tags : ::Array(::String), "imageTags"

    # The platform of the image.
    member platform : ::String, "platform"

    # The date and time the image was pushed.
    member pushed_at : ::Time, "pushedAt", converter: AWS::JSON::EpochSecondsConverter

    # The registry that the image is in.
    member registry : ::String, "registry"

    # The name of the repository that the image is in.
    member repository_name : ::String, "repositoryName"

    define_shape_methods
  end

  class CreatePremiumRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name to use for the premium repository. You can specify the name
    # on its own (for example `nginx-web-app`) or prepend a namespace to
    # group the repository into a category (for example
    # `project-a/nginx-web-app`). You can give a premium repository the same
    # name as a free repository in the same registry.
    member repository_name : ::String, "repositoryName", required: true

    # The details about the premium repository that are publicly visible in
    # the Amazon ECR Public Gallery. A premium repository is listed in the
    # Amazon ECR Public Gallery when it's `AVAILABLE` and at least one of
    # its Amazon Web Services Marketplace products is public.
    member catalog_data : AWS::ECRPublic::RepositoryCatalogDataInput, "catalogData"

    # **Required.**
    # The list of Amazon Web Services Marketplace product IDs for the
    # premium repository. You can specify from one to five product IDs. Your
    # account must own each product, and each product must have an Amazon
    # ECR Public Premium delivery option. You can't specify the same product
    # ID more than once.
    member marketplace_products : ::Array(::String), "marketplaceProducts", required: true

    # The metadata that you apply to the premium repository to help
    # categorize and organize your repositories. Each tag consists of a key
    # and an optional value. You define both of them. Tag keys can have a
    # maximum character length of 128 characters, and tag values can have a
    # maximum length of 256 characters.
    member tags : ::Array(AWS::ECRPublic::Tag), "tags"

    define_shape_methods
  end

  class CreatePremiumRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The premium repository that was created.
    member premium_repository : AWS::ECRPublic::PremiumRepository, "premiumRepository"

    # The catalog data for the premium repository that was created.
    member catalog_data : AWS::ECRPublic::RepositoryCatalogData, "catalogData"

    define_shape_methods
  end

  class CreateRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name to use for the repository. This appears publicly in the
    # Amazon ECR Public Gallery. The repository name can be specified on its
    # own (for example `nginx-web-app`) or prepended with a namespace to
    # group the repository into a category (for example
    # `project-a/nginx-web-app`).
    member repository_name : ::String, "repositoryName", required: true

    # The details about the repository that are publicly visible in the
    # Amazon ECR Public Gallery.
    member catalog_data : AWS::ECRPublic::RepositoryCatalogDataInput, "catalogData"

    # The metadata that you apply to each repository to help categorize and
    # organize your repositories. Each tag consists of a key and an optional
    # value. You define both of them. Tag keys can have a maximum character
    # length of 128 characters, and tag values can have a maximum length of
    # 256 characters.
    member tags : ::Array(AWS::ECRPublic::Tag), "tags"

    define_shape_methods
  end

  class CreateRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository that was created.
    member repository : AWS::ECRPublic::Repository, "repository"

    # The catalog data for the repository that was created.
    member catalog_data : AWS::ECRPublic::RepositoryCatalogData, "catalogData"

    define_shape_methods
  end

  # Contains a CVSS score for a finding, including the base score, scoring
  # vector, CVSS version, and the source of the score.
  class CvssScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The base CVSS score that's used for the finding.
    member base_score : ::Float64, "baseScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # The vector string of the CVSS score.
    member scoring_vector : ::String, "scoringVector"

    # The source of the CVSS score.
    member source : ::String, "source"

    # The version of CVSS that's used for the score.
    member version : ::String, "version"

    define_shape_methods
  end

  # Details about an adjustment that Amazon Inspector made to the CVSS score
  # of a finding.
  class CvssScoreAdjustment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metric that was used to adjust the CVSS score.
    member metric : ::String, "metric"

    # The reason that the CVSS score was adjusted.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Contains the CVSS score that Amazon Inspector used for a finding,
  # including its scoring vector, version, source, and any adjustments.
  class CvssScoreDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the adjustments to the CVSS
    # score.
    member adjustments : ::Array(AWS::ECRPublic::CvssScoreAdjustment), "adjustments"

    # The CVSS score.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter

    # The source of the CVSS data.
    member score_source : ::String, "scoreSource"

    # The vector for the CVSS score.
    member scoring_vector : ::String, "scoringVector"

    # The CVSS version that's used in scoring.
    member version : ::String, "version"

    define_shape_methods
  end

  class DeletePremiumRepositoryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the premium repository policy to delete. If you
    # do not specify a registry, the default public registry is assumed. You
    # can specify only your own account ID. Cross-account access through a
    # repository policy isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the premium repository that's associated with the
    # repository policy to delete.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class DeletePremiumRepositoryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The premium repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON repository policy that was deleted from the premium
    # repository.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  class DeletePremiumRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the premium repository to delete. If you do not
    # specify a registry, the default public registry is assumed. You can
    # specify only your own account ID. Cross-account access through a
    # repository policy isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the premium repository to delete.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class DeletePremiumRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The premium repository that was deleted. Only the `registryId`,
    # `repositoryName`, `repositoryArn`, `repositoryUri`, and `createdAt`
    # fields are returned.
    member premium_repository : AWS::ECRPublic::PremiumRepository, "premiumRepository"

    define_shape_methods
  end

  class DeleteRepositoryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the repository policy to delete. If you do not
    # specify a registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that's associated with the repository
    # policy to delete.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class DeleteRepositoryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON repository policy that was deleted from the repository.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  class DeleteRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the repository to delete. If you do not specify
    # a registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to delete.
    member repository_name : ::String, "repositoryName", required: true

    # The force option can be used to delete a repository that contains
    # images. If the force option is not used, the repository must be empty
    # prior to deletion.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class DeleteRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository that was deleted.
    member repository : AWS::ECRPublic::Repository, "repository"

    define_shape_methods
  end

  struct DeletionNotAllowedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You can't delete this image directly because the premium repository is
  # no longer in the `DRAFT` state. To remove the image, use
  # `SetImageStatus` to deprecate it.
  class DeletionNotAllowedException < ServiceError
    json_error DeletionNotAllowedExceptionPayload, message: message, message_key: "message"
  end

  class DescribeEntitledImageTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the premium repository that contains the image tags to
    # describe.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The registry alias of the publisher that owns the premium repository.
    # The alias is the first part of the premium repository URI.
    member registry_alias : ::String, "registryAlias", required: true

    # The `nextToken` value that's returned from a previous paginated
    # `DescribeEntitledImageTags` request where you used `maxResults` and
    # the results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. If there are no more results to return, this value is `null`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of results that `DescribeEntitledImageTags` returns
    # in paginated output. When you use this parameter,
    # `DescribeEntitledImageTags` returns only `maxResults` results in a
    # single page along with a `nextToken` response element. To see the
    # remaining results, send another `DescribeEntitledImageTags` request
    # with the returned `nextToken` value. You can specify a value between 1
    # and 1000. If you don't use this parameter, `DescribeEntitledImageTags`
    # returns up to 100 results and a `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeEntitledImageTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The image tag details for the images in the premium repository.
    member image_tag_details : ::Array(AWS::ECRPublic::EntitledImageTagDetail), "imageTagDetails", required: true

    # The name of the premium repository that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The registry alias that's associated with the request.
    member registry_alias : ::String, "registryAlias"

    # The `nextToken` value to include in a future
    # `DescribeEntitledImageTags` request. When the results of a
    # `DescribeEntitledImageTags` request exceed `maxResults`, you can use
    # this value to retrieve the next page of results. If there are no more
    # results to return, this value is `null`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeEntitledImagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the premium repository that contains the images to
    # describe.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The registry alias of the publisher that owns the premium repository.
    # The alias is the first part of the premium repository URI.
    member registry_alias : ::String, "registryAlias", required: true

    # The list of image IDs for the requested premium repository. If you
    # specify images with `imageIds`, you can't use `maxResults` or
    # `nextToken`.
    member image_ids : ::Array(AWS::ECRPublic::ImageIdentifier), "imageIds"

    # The `nextToken` value that's returned from a previous paginated
    # `DescribeEntitledImages` request where you used `maxResults` and the
    # results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. If there are no more results to return, this value is `null`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of results that `DescribeEntitledImages` returns in
    # paginated output. When you use this parameter,
    # `DescribeEntitledImages` returns only `maxResults` results in a single
    # page along with a `nextToken` response element. To see the remaining
    # results, send another `DescribeEntitledImages` request with the
    # returned `nextToken` value. You can specify a value between 1 and
    # 1000. If you don't use this parameter, `DescribeEntitledImages`
    # returns up to 100 results and a `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeEntitledImagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `EntitledImageDetail` objects that contain data about the
    # images.
    member image_details : ::Array(AWS::ECRPublic::EntitledImageDetail), "imageDetails", required: true

    # The name of the premium repository that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The registry alias that's associated with the request.
    member registry_alias : ::String, "registryAlias"

    # The `nextToken` value to include in a future `DescribeEntitledImages`
    # request. When the results of a `DescribeEntitledImages` request exceed
    # `maxResults`, you can use this value to retrieve the next page of
    # results. If there are no more results to return, this value is `null`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeEntitledRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `nextToken` value that's returned from a previous paginated
    # `DescribeEntitledRepositories` request. Pagination continues from the
    # end of the previous results. A `nextToken` is valid only for the
    # account that received it. If the request fails with
    # `InvalidParameterException` because the token no longer matches, start
    # again without a `nextToken`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of results that `DescribeEntitledRepositories`
    # returns in paginated output. You can specify a value between 1 and
    # 1000. If you don't use this parameter, `DescribeEntitledRepositories`
    # returns up to 100 results. A page can contain fewer than `maxResults`
    # results, or none, and still return a `nextToken`. Keep sending
    # requests until `nextToken` is `null`.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeEntitledRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of premium repositories that you're entitled to. Each entry is
    # a repository and product pair. A repository that you can access
    # through more than one product appears once for each product, and the
    # same pair can appear on more than one page. Group entries by
    # `repositoryArn`.
    member repositories : ::Array(AWS::ECRPublic::EntitledRepository), "repositories", required: true

    # The `nextToken` value to include in a future
    # `DescribeEntitledRepositories` request. When the results of a
    # `DescribeEntitledRepositories` request exceed `maxResults`, you can
    # use this value to retrieve the next page of results. If there are no
    # more results to return, this value is `null`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeImageScanFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the repository where the image is. If you do
    # not specify a registry, the default public registry is assumed. You
    # can specify only your own account ID. Cross-account access through a
    # repository policy isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The repository that contains the image to describe scan findings for.
    member repository_name : ::String, "repositoryName", required: true

    # The type of the repository. Currently, image scanning is supported
    # only for premium repositories, so you must specify `PREMIUM`. If you
    # don't specify a type, Amazon ECR uses `FREE`, and the request fails
    # with `ValidationException`.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # **Required.**
    # The image ID of the image to describe scan findings for.
    member image_id : AWS::ECRPublic::ImageIdentifier, "imageId", required: true

    # The `nextToken` value that's returned from a previous paginated
    # `DescribeImageScanFindings` request where you used `maxResults` and
    # the results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. If there are no more results to return, this value is `null`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of results that `DescribeImageScanFindings` returns
    # in paginated output. When you use this parameter,
    # `DescribeImageScanFindings` returns only `maxResults` results in a
    # single page along with a `nextToken` response element. To see the
    # remaining results, send another `DescribeImageScanFindings` request
    # with the returned `nextToken` value. You can specify a value between 1
    # and 100. If you don't use this parameter, `DescribeImageScanFindings`
    # returns up to 100 results and a `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeImageScanFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current state of the scan.
    member image_scan_status : AWS::ECRPublic::ImageScanStatus, "imageScanStatus", required: true

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The image ID that's associated with the request.
    member image_id : AWS::ECRPublic::ImageIdentifier, "imageId"

    # The information about the last completed image scan.
    member image_scan_findings : AWS::ECRPublic::ImageScanFindings, "imageScanFindings"

    # The `nextToken` value to include in a future
    # `DescribeImageScanFindings` request. When the results of a
    # `DescribeImageScanFindings` request exceed `maxResults`, you can use
    # this value to retrieve the next page of results. If there are no more
    # results to return, this value is `null`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeImageTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the repository where images are described. If
    # you do not specify a registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that contains the image tag details to
    # describe.
    member repository_name : ::String, "repositoryName", required: true

    # The type of the repository. If you don't specify a type, Amazon ECR
    # uses `FREE`. Valid values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # The `nextToken` value that's returned from a previous paginated
    # `DescribeImageTags` request where `maxResults` was used and the
    # results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. If there are no more results to return, this value is `null`.
    # If you specify images with `imageIds`, you can't use this option.
    member next_token : ::String, "nextToken"

    # The maximum number of repository results that's returned by
    # `DescribeImageTags` in paginated output. When this parameter is used,
    # `DescribeImageTags` only returns `maxResults` results in a single page
    # along with a `nextToken` response element. You can see the remaining
    # results of the initial request by sending another `DescribeImageTags`
    # request with the returned `nextToken` value. This value can be between
    # 1 and 1000. If this parameter isn't used, then `DescribeImageTags`
    # returns up to 100 results and a `nextToken` value, if applicable. If
    # you specify images with `imageIds`, you can't use this option.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeImageTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The image tag details for the images in the requested repository.
    member image_tag_details : ::Array(AWS::ECRPublic::ImageTagDetail), "imageTagDetails"

    # The `nextToken` value to include in a future `DescribeImageTags`
    # request. When the results of a `DescribeImageTags` request exceed
    # `maxResults`, you can use this value to retrieve the next page of
    # results. If there are no more results to return, this value is `null`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeImagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the repository where images are described. If
    # you do not specify a registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The repository that contains the images to describe.
    member repository_name : ::String, "repositoryName", required: true

    # The type of the repository. If you don't specify a type, Amazon ECR
    # uses `FREE`. Valid values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # The list of image IDs for the requested repository.
    member image_ids : ::Array(AWS::ECRPublic::ImageIdentifier), "imageIds"

    # The `nextToken` value that's returned from a previous paginated
    # `DescribeImages` request where `maxResults` was used and the results
    # exceeded the value of that parameter. Pagination continues from the
    # end of the previous results that returned the `nextToken` value. If
    # there are no more results to return, this value is `null`. If you
    # specify images with `imageIds`, you can't use this option.
    member next_token : ::String, "nextToken"

    # The maximum number of repository results that's returned by
    # `DescribeImages` in paginated output. When this parameter is used,
    # `DescribeImages` only returns `maxResults` results in a single page
    # along with a `nextToken` response element. You can see the remaining
    # results of the initial request by sending another `DescribeImages`
    # request with the returned `nextToken` value. This value can be between
    # 1 and 1000. If this parameter isn't used, then `DescribeImages`
    # returns up to 100 results and a `nextToken` value, if applicable. If
    # you specify images with `imageIds`, you can't use this option.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeImagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `ImageDetail` objects that contain data about the image.
    member image_details : ::Array(AWS::ECRPublic::ImageDetail), "imageDetails"

    # The `nextToken` value to include in a future `DescribeImages` request.
    # When the results of a `DescribeImages` request exceed `maxResults`,
    # you can use this value to retrieve the next page of results. If there
    # are no more results to return, this value is `null`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribePremiumRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the premium repositories to describe. If you do
    # not specify a registry, the default public registry is assumed. You
    # can specify only your own account ID. Cross-account access through a
    # repository policy isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # The names of the premium repositories to describe. If this parameter
    # isn't specified, all premium repositories in the registry are
    # described. If you specify repository names, you can't use `maxResults`
    # or `nextToken`.
    member repository_names : ::Array(::String), "repositoryNames"

    # The maximum number of results that `DescribePremiumRepositories`
    # returns in paginated output. When you use this parameter,
    # `DescribePremiumRepositories` returns only `maxResults` results in a
    # single page along with a `nextToken` response element. To see the
    # remaining results, send another `DescribePremiumRepositories` request
    # with the returned `nextToken` value. You can specify a value between 1
    # and 1000. If you don't use this parameter,
    # `DescribePremiumRepositories` returns up to 100 results and a
    # `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value that's returned from a previous paginated
    # `DescribePremiumRepositories` request where you used `maxResults` and
    # the results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. If there are no more results to return, this value is `null`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribePremiumRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of premium repository objects that describe the premium
    # repositories.
    member repositories : ::Array(AWS::ECRPublic::PremiumRepository), "repositories", required: true

    # The `nextToken` value to include in a future
    # `DescribePremiumRepositories` request. When the results of a
    # `DescribePremiumRepositories` request exceed `maxResults`, you can use
    # this value to retrieve the next page of results. If there are no more
    # results to return, this value is `null`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeRegistriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `nextToken` value that's returned from a previous paginated
    # `DescribeRegistries` request where `maxResults` was used and the
    # results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. If there are no more results to return, this value is `null`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of repository results that's returned by
    # `DescribeRegistries` in paginated output. When this parameter is used,
    # `DescribeRegistries` only returns `maxResults` results in a single
    # page along with a `nextToken` response element. The remaining results
    # of the initial request can be seen by sending another
    # `DescribeRegistries` request with the returned `nextToken` value. This
    # value can be between 1 and 1000. If this parameter isn't used, then
    # `DescribeRegistries` returns up to 100 results and a `nextToken`
    # value, if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeRegistriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that contains the details for a public registry.
    member registries : ::Array(AWS::ECRPublic::Registry), "registries", required: true

    # The `nextToken` value to include in a future `DescribeRepositories`
    # request. If the results of a `DescribeRepositories` request exceed
    # `maxResults`, you can use this value to retrieve the next page of
    # results. If there are no more results, this value is `null`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the registry
    # that contains the repositories to be described. If you do not specify
    # a registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # A list of repositories to describe. If this parameter is omitted, then
    # all repositories in a registry are described.
    member repository_names : ::Array(::String), "repositoryNames"

    # The `nextToken` value that's returned from a previous paginated
    # `DescribeRepositories` request where `maxResults` was used and the
    # results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. If there are no more results to return, this value is `null`.
    # If you specify repositories with `repositoryNames`, you can't use this
    # option.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of repository results that's returned by
    # `DescribeRepositories` in paginated output. When this parameter is
    # used, `DescribeRepositories` only returns `maxResults` results in a
    # single page along with a `nextToken` response element. You can see the
    # remaining results of the initial request by sending another
    # `DescribeRepositories` request with the returned `nextToken` value.
    # This value can be between 1 and 1000. If this parameter isn't used,
    # then `DescribeRepositories` returns up to 100 results and a
    # `nextToken` value, if applicable. If you specify repositories with
    # `repositoryNames`, you can't use this option.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of repository objects corresponding to valid repositories.
    member repositories : ::Array(AWS::ECRPublic::Repository), "repositories"

    # The `nextToken` value to include in a future `DescribeRepositories`
    # request. When the results of a `DescribeRepositories` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. If there are no more results to return, this value is `null`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DisassociateRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the repositories to disassociate. If you do not
    # specify a registry, the default public registry is assumed. You can
    # specify only your own account ID. Cross-account access through a
    # repository policy isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the source repository.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The type of the source repository. Valid values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType, required: true

    # **Required.**
    # The name of the repository to disassociate from the source repository.
    member associated_repository_name : ::String, "associatedRepositoryName", required: true

    # **Required.**
    # The type of the repository to disassociate from the source repository.
    # Valid values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member associated_repository_type : (AWS::ECRPublic::RepositoryType | ::String), "associatedRepositoryType", converter: AWS::ECRPublic::Converters::RepositoryType, required: true

    define_shape_methods
  end

  class DisassociateRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The name of the source repository.
    member repository_name : ::String, "repositoryName"

    # The type of the source repository.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # The name of the repository that was disassociated from the source
    # repository.
    member associated_repository_name : ::String, "associatedRepositoryName"

    # The type of the repository that was disassociated from the source
    # repository.
    member associated_repository_type : (AWS::ECRPublic::RepositoryType | ::String), "associatedRepositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    define_shape_methods
  end

  struct EmptyUploadExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified layer upload doesn't contain any layer parts.
  class EmptyUploadException < ServiceError
    json_error EmptyUploadExceptionPayload, message: message, message_key: "message"
  end

  # An object that describes an image in a premium repository that you're
  # entitled to. It's returned by a `DescribeEntitledImages` operation.
  class EntitledImageDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the premium repository where this image belongs.
    member repository_name : ::String, "repositoryName"

    # The `sha256` digest of the image manifest.
    member image_digest : ::String, "imageDigest"

    # The list of tags that's associated with this image.
    member image_tags : ::Array(::String), "imageTags"

    # The size, in bytes, of the image in the repository. If the image is a
    # manifest list, this is the max size of all manifests in the list.
    member image_size_in_bytes : ::Int64, "imageSizeInBytes"

    # The date and time that the image was pushed to the repository.
    member image_pushed_at : ::Time, "imagePushedAt", converter: AWS::JSON::EpochSecondsConverter

    # The media type of the image manifest.
    member image_manifest_media_type : ::String, "imageManifestMediaType"

    # The artifact media type of the image.
    member artifact_media_type : ::String, "artifactMediaType"

    # The status of the image. Valid values:
    #
    # - `ACTIVE`: The image isn't scheduled for deletion.
    # - `DEPRECATED`: The image is scheduled for deletion. Entitled buyers
    #   can still pull it until it's deleted.
    member image_status : (AWS::ECRPublic::ImageStatus | ::String), "imageStatus", converter: AWS::ECRPublic::Converters::ImageStatus

    # The date and time that the deprecated image is scheduled for deletion.
    # This is the time of the `SetImageStatus` request plus the deprecation
    # period. Amazon ECR deletes the image within 24 hours after this time.
    # Amazon ECR returns this value only when the image status is
    # `DEPRECATED`.
    member scheduled_deletion_at : ::Time, "scheduledDeletionAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An object that represents the image tag details for an image in a
  # premium repository that you're entitled to.
  class EntitledImageTagDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag that's associated with the image.
    member image_tag : ::String, "imageTag"

    # The time stamp that indicates when the image tag was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # An object that describes the details of the image.
    member image_detail : AWS::ECRPublic::ReferencedImageDetail, "imageDetail"

    define_shape_methods
  end

  # An object that describes a premium repository that you're entitled to
  # through an Amazon Web Services Marketplace purchase.
  class EntitledRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry alias of the publisher that owns the premium repository.
    member registry_alias : ::String, "registryAlias"

    # The name of the premium repository.
    member repository_name : ::String, "repositoryName"

    # The ARN of the premium repository. This ARN doesn't contain an account
    # ID. It has the format
    # `arn:aws:ecr-public:::entitled-repository/registry-alias/repository-name`.
    member repository_arn : ::String, "repositoryArn"

    # The URI of the premium repository. Use this URI to pull images from
    # the repository.
    member repository_uri : ::String, "repositoryUri"

    # The state of the premium repository. Valid values:
    #
    # - `AVAILABLE`: The repository is shown in the Amazon ECR Public
    #   Gallery, and you can pull from it.
    # - `HIDDEN`: The repository isn't shown in the Amazon ECR Public
    #   Gallery, but because you have an active entitlement, you can still
    #   pull from it.
    member state : (AWS::ECRPublic::RepositoryState | ::String), "state", converter: AWS::ECRPublic::Converters::RepositoryState

    # The ID of the Amazon Web Services Marketplace product that gives you
    # access to the premium repository.
    member entitled_via_product_id : ::String, "entitledViaProductId"

    # The display name of the publisher's registry. This value can be empty.
    member registry_display_name : ::String, "registryDisplayName"

    define_shape_methods
  end

  struct EntitlementNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have an active Amazon Web Services Marketplace entitlement for
  # the specified premium repository, the repository doesn't exist, or the
  # repository isn't available yet. Check the registry alias and repository
  # name, and use `DescribeEntitledRepositories` to list the premium
  # repositories that you're entitled to.
  class EntitlementNotFoundException < ServiceError
    json_error EntitlementNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::FindingSeverity, FindingSeverity,
    {Informational, "INFORMATIONAL", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Critical, "CRITICAL", ""},
    {Undefined, "UNDEFINED", ""},
  )

  class GetAuthorizationTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetAuthorizationTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An authorization token data object that corresponds to a public
    # registry.
    member authorization_data : AWS::ECRPublic::AuthorizationData, "authorizationData"

    define_shape_methods
  end

  class GetDownloadUrlForPublisherReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the publisher report to download.
    member report_id : ::String, "reportId", required: true

    define_shape_methods
  end

  class GetDownloadUrlForPublisherReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the publisher report.
    member report_id : ::String, "reportId", required: true

    # **Required.**
    # The URL that you can use to download the publisher report. The URL is
    # valid for up to one hour and can expire sooner. If the download fails,
    # call `GetDownloadUrlForPublisherReport` again.
    member download_url : ::String, "downloadUrl", required: true

    define_shape_methods
  end

  class GetPremiumRepositoryCatalogDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the premium repository. If you do not specify a
    # registry, the default public registry is assumed. You can specify only
    # your own account ID. Cross-account access through a repository policy
    # isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the premium repository to retrieve the catalog data for.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class GetPremiumRepositoryCatalogDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The premium repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The catalog data that's associated with the premium repository.
    member catalog_data : AWS::ECRPublic::RepositoryCatalogData, "catalogData"

    define_shape_methods
  end

  class GetPremiumRepositoryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the premium repository. If you do not specify a
    # registry, the default public registry is assumed. You can specify only
    # your own account ID. Cross-account access through a repository policy
    # isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the premium repository with the policy to retrieve.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class GetPremiumRepositoryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The premium repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The repository policy text that's associated with the premium
    # repository. The policy text is in JSON format.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  class GetRegistryCatalogDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetRegistryCatalogDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog metadata for the public registry.
    member registry_catalog_data : AWS::ECRPublic::RegistryCatalogData, "registryCatalogData", required: true

    define_shape_methods
  end

  class GetRepositoryCatalogDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the registry
    # that contains the repositories to be described. If you do not specify
    # a registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to retrieve the catalog metadata for.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class GetRepositoryCatalogDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The catalog metadata for the repository.
    member catalog_data : AWS::ECRPublic::RepositoryCatalogData, "catalogData"

    define_shape_methods
  end

  class GetRepositoryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the repository. If you do not specify a
    # registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository with the policy to retrieve.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class GetRepositoryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The repository policy text that's associated with the repository. The
    # policy text will be in JSON format.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  # An object that represents an Amazon ECR image.
  class Image
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the registry
    # containing the image.
    member registry_id : ::String, "registryId"

    # The name of the repository that's associated with the image.
    member repository_name : ::String, "repositoryName"

    # The type of the repository.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # An object that contains the image tag and image digest associated with
    # an image.
    member image_id : AWS::ECRPublic::ImageIdentifier, "imageId"

    # The image manifest that's associated with the image.
    member image_manifest : ::String, "imageManifest"

    # The manifest media type of the image.
    member image_manifest_media_type : ::String, "imageManifestMediaType"

    # The digest of the manifest that this image refers to as its subject.
    member subject_manifest_digest : ::String, "subjectManifestDigest"

    define_shape_methods
  end

  struct ImageAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified image has already been pushed, and there were no changes
  # to the manifest or image tag after the last push.
  class ImageAlreadyExistsException < ServiceError
    json_error ImageAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  # An object that describes an image that's returned by a `DescribeImages`
  # operation.
  class ImageDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry where this image belongs.
    member registry_id : ::String, "registryId"

    # The name of the repository where this image belongs.
    member repository_name : ::String, "repositoryName"

    # The type of the repository.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # The `sha256` digest of the image manifest.
    member image_digest : ::String, "imageDigest"

    # The list of tags that's associated with this image.
    member image_tags : ::Array(::String), "imageTags"

    # The size, in bytes, of the image in the repository.
    #
    # If the image is a manifest list, this is the max size of all manifests
    # in the list.
    #
    # **Note:**
    #
    # Beginning with Docker version 1.9, the Docker client compresses image
    # layers before pushing them to a V2 Docker registry. The output of the
    # `docker images` command shows the uncompressed image size, so it might
    # return a larger image size than the image sizes that are returned by
    # `DescribeImages`.
    member image_size_in_bytes : ::Int64, "imageSizeInBytes"

    # The date and time, expressed in standard JavaScript date format, that
    # the current image was pushed to the repository at.
    member image_pushed_at : ::Time, "imagePushedAt", converter: AWS::JSON::EpochSecondsConverter

    # The media type of the image manifest.
    member image_manifest_media_type : ::String, "imageManifestMediaType"

    # The artifact media type of the image.
    member artifact_media_type : ::String, "artifactMediaType"

    # The digest of the manifest that this image refers to as its subject.
    member subject_manifest_digest : ::String, "subjectManifestDigest"

    # The status of the image. Valid values:
    #
    # - `ACTIVE`: The image isn't scheduled for deletion.
    # - `DEPRECATED`: The image is scheduled for deletion. Entitled buyers
    #   can still pull it until it's deleted.
    member image_status : (AWS::ECRPublic::ImageStatus | ::String), "imageStatus", converter: AWS::ECRPublic::Converters::ImageStatus

    # The date and time that the deprecated image is scheduled for deletion.
    # This is the time of the `SetImageStatus` request plus the deprecation
    # period. Amazon ECR deletes the image within 24 hours after this time.
    # Amazon ECR returns this value only when the image status is
    # `DEPRECATED`.
    member scheduled_deletion_at : ::Time, "scheduledDeletionAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ImageDigestDoesNotMatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified image digest doesn't match the digest that Amazon ECR
  # calculated for the image.
  class ImageDigestDoesNotMatchException < ServiceError
    json_error ImageDigestDoesNotMatchExceptionPayload, message: message, message_key: "message"
  end

  # An object that represents an Amazon ECR image failure.
  class ImageFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The image ID that's associated with the failure.
    member image_id : AWS::ECRPublic::ImageIdentifier, "imageId"

    # The code that's associated with the failure.
    member failure_code : (AWS::ECRPublic::ImageFailureCode | ::String), "failureCode", converter: AWS::ECRPublic::Converters::ImageFailureCode

    # The reason for the failure.
    member failure_reason : ::String, "failureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::ImageFailureCode, ImageFailureCode,
    {InvalidImageDigest, "InvalidImageDigest", ""},
    {InvalidImageTag, "InvalidImageTag", ""},
    {ImageTagDoesNotMatchDigest, "ImageTagDoesNotMatchDigest", ""},
    {ImageNotFound, "ImageNotFound", ""},
    {MissingDigestAndTag, "MissingDigestAndTag", ""},
    {ImageReferencedByManifestList, "ImageReferencedByManifestList", ""},
    {KmsError, "KmsError", ""},
    {ImageNotEligibleForDeletion, "ImageNotEligibleForDeletion", ""},
  )

  # An object with identifying information for an Amazon ECR image.
  class ImageIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `sha256` digest of the image manifest.
    member image_digest : ::String, "imageDigest"

    # The tag that's used for the image.
    member image_tag : ::String, "imageTag"

    define_shape_methods
  end

  struct ImageNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The image requested doesn't exist in the specified repository. Check the
  # image tag or digest. To list the images in a repository, use
  # `DescribeImages` or `DescribeImageTags`, or for a premium repository
  # that you're entitled to, `DescribeEntitledImages` or
  # `DescribeEntitledImageTags`.
  class ImageNotFoundException < ServiceError
    json_error ImageNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Contains the details of one vulnerability found in an image, including
  # its severity, score, affected packages, and remediation.
  class ImageScanFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the image.
    member aws_account_id : ::String, "awsAccountId"

    # The ID of the finding.
    member finding_id : ::String, "findingId"

    # The description of the finding.
    member description : ::String, "description"

    # The date and time that the finding was first observed.
    member first_observed_at : ::Time, "firstObservedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the finding was last observed.
    member last_observed_at : ::Time, "lastObservedAt", converter: AWS::JSON::EpochSecondsConverter

    # An object that contains the details of a package vulnerability
    # finding.
    member package_vulnerability_details : AWS::ECRPublic::PackageVulnerabilityDetails, "packageVulnerabilityDetails"

    # An object that contains the details about how to remediate a finding.
    member remediation : AWS::ECRPublic::Remediation, "remediation"

    # Contains information about the resources involved in a finding.
    member resources : ::Array(AWS::ECRPublic::Resource), "resources"

    # The Amazon Inspector score that's assigned to the finding.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter

    # An object that contains the details of the Amazon Inspector score.
    member score_details : AWS::ECRPublic::ScoreDetails, "scoreDetails"

    # The severity of the finding.
    member severity : ::String, "severity"

    # The status of the finding.
    member status : ::String, "status"

    # The title of the finding.
    member title : ::String, "title"

    # The type of the finding.
    member type_ : ::String, "type"

    # The date and time the finding was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Details on whether a fix is available through a version update. This
    # value can be `YES`, `NO`, or `PARTIAL`. A `PARTIAL` fix means that
    # some, but not all, of the packages identified in the finding have
    # fixes available through updated versions.
    member fix_available : ::String, "fixAvailable"

    # If a finding discovered in your environment has an exploit available.
    # This value can be `YES` or `NO`.
    member exploit_available : ::String, "exploitAvailable"

    define_shape_methods
  end

  # Contains the results of an image scan, including the findings, the
  # counts of findings by severity, and when the scan completed.
  class ImageScanFindings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the last image scan was completed.
    member image_scan_completed_at : ::Time, "imageScanCompletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the vulnerability data was last scanned.
    member vulnerability_source_updated_at : ::Time, "vulnerabilitySourceUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The image vulnerability counts, sorted by severity.
    member finding_severity_counts : ::Hash((AWS::ECRPublic::FindingSeverity | ::String), ::Int32), "findingSeverityCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ECRPublic::FindingSeverity, AWS::JSON::IdentityConverter(::Int32))

    # The findings from the image scan.
    member findings : ::Array(AWS::ECRPublic::ImageScanFinding), "findings"

    define_shape_methods
  end

  # Contains the current status of an image scan and a description of that
  # status.
  class ImageScanStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the image scan. Valid values:
    #
    # - `ACTIVE`: The scan is complete and the findings are available.
    #   Amazon ECR keeps the findings up to date as new vulnerabilities are
    #   published.
    # - `PENDING`: The scan is in progress, and the findings aren't
    #   available yet.
    # - `COMPLETE`: The scan completed successfully.
    # - `FAILED`: The scan failed.
    # - `UNSUPPORTED_IMAGE`: The image can't be scanned because its media
    #   type, operating system, or package manager isn't supported.
    # - `FINDINGS_UNAVAILABLE`: The findings aren't available for the image.
    # - `SCAN_ELIGIBILITY_EXPIRED`: The image is no longer eligible for
    #   scanning, so its findings aren't updated.
    member status : (AWS::ECRPublic::ScanStatus | ::String), "status", converter: AWS::ECRPublic::Converters::ScanStatus

    # The description of the image scan status.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::ImageStatus, ImageStatus,
    {Active, "ACTIVE", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  struct ImageTagAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified image is tagged with a tag that already exists. The
  # repository is configured for tag immutability.
  class ImageTagAlreadyExistsException < ServiceError
    json_error ImageTagAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  # An object that represents the image tag details for an image.
  class ImageTagDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag that's associated with the image.
    member image_tag : ::String, "imageTag"

    # The time stamp that indicates when the image tag was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # An object that describes the details of an image.
    member image_detail : AWS::ECRPublic::ReferencedImageDetail, "imageDetail"

    define_shape_methods
  end

  class InitiateLayerUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID, or registry alias, that's
    # associated with the registry to which you intend to upload layers. If
    # you do not specify a registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that you want to upload layers to.
    member repository_name : ::String, "repositoryName", required: true

    # The type of the repository. If you don't specify a type, Amazon ECR
    # uses `FREE`. Valid values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    define_shape_methods
  end

  class InitiateLayerUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The upload ID for the layer upload. This parameter is passed to
    # further `UploadLayerPart` and `CompleteLayerUpload` operations.
    member upload_id : ::String, "uploadId"

    # The size, in bytes, that Amazon ECR expects future layer part uploads
    # to be.
    member part_size : ::Int64, "partSize"

    define_shape_methods
  end

  struct InvalidLayerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The layer digest calculation performed by Amazon ECR when the image
  # layer doesn't match the digest specified.
  class InvalidLayerException < ServiceError
    json_error InvalidLayerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidLayerPartExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the layer
    # part.
    member registry_id : ::String, "registryId"

    # The name of the repository.
    member repository_name : ::String, "repositoryName"

    # The upload ID that's associated with the layer part.
    member upload_id : ::String, "uploadId"

    # The position of the last byte of the layer part.
    member last_valid_byte_received : ::Int64, "lastValidByteReceived"

    member message : ::String, "message"

    define_shape_methods
  end

  # The layer part size isn't valid, or the first byte specified isn't
  # consecutive to the last byte of a previous layer part upload.
  class InvalidLayerPartException < ServiceError
    json_error InvalidLayerPartExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified parameter is invalid. Review the available parameters for
  # the API request.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTagParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An invalid parameter has been specified. Tag keys can have a maximum
  # character length of 128 characters, and tag values can have a maximum
  # length of 256 characters.
  class InvalidTagParameterException < ServiceError
    json_error InvalidTagParameterExceptionPayload, message: message, message_key: "message"
  end

  # An object that represents an Amazon ECR image layer.
  class Layer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `sha256` digest of the image layer.
    member layer_digest : ::String, "layerDigest"

    # The availability status of the image layer.
    member layer_availability : (AWS::ECRPublic::LayerAvailability | ::String), "layerAvailability", converter: AWS::ECRPublic::Converters::LayerAvailability

    # The size, in bytes, of the image layer.
    member layer_size : ::Int64, "layerSize"

    # The media type of the layer, such as
    # `application/vnd.docker.image.rootfs.diff.tar.gzip` or
    # `application/vnd.oci.image.layer.v1.tar+gzip`.
    member media_type : ::String, "mediaType"

    define_shape_methods
  end

  struct LayerAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The image layer already exists in the associated repository.
  class LayerAlreadyExistsException < ServiceError
    json_error LayerAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::LayerAvailability, LayerAvailability,
    {Available, "AVAILABLE", ""},
    {Unavailable, "UNAVAILABLE", ""},
  )

  # An object that represents an Amazon ECR image layer failure.
  class LayerFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The layer digest that's associated with the failure.
    member layer_digest : ::String, "layerDigest"

    # The failure code that's associated with the failure.
    member failure_code : (AWS::ECRPublic::LayerFailureCode | ::String), "failureCode", converter: AWS::ECRPublic::Converters::LayerFailureCode

    # The reason for the failure.
    member failure_reason : ::String, "failureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::LayerFailureCode, LayerFailureCode,
    {InvalidLayerDigest, "InvalidLayerDigest", ""},
    {MissingLayerDigest, "MissingLayerDigest", ""},
  )

  struct LayerPartTooSmallExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Layer parts must be at least 5 MiB in size.
  class LayerPartTooSmallException < ServiceError
    json_error LayerPartTooSmallExceptionPayload, message: message, message_key: "message"
  end

  struct LayersNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified layers can't be found, or the specified layer isn't valid
  # for this repository.
  class LayersNotFoundException < ServiceError
    json_error LayersNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation didn't succeed because it would have exceeded a service
  # limit for your account. For more information, see [Amazon ECR Public
  # service
  # quotas](https://docs.aws.amazon.com/AmazonECR/latest/public/public-service-quotas.html)
  # in the Amazon Elastic Container Registry Public User Guide.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListPublisherReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of report to list. If you don't specify a type, reports of
    # all types are listed. Valid values:
    #
    # - `SUMMARY`: The number of pulls and version checks for each image.
    # - `TRENDS`: The same counts for each image, broken down by the
    #   country, cloud provider, client, domain and company of the puller.
    member report_type : (AWS::ECRPublic::PublisherReportType | ::String), "reportType", converter: AWS::ECRPublic::Converters::PublisherReportType

    # The time period that each report covers. If you don't specify a
    # granularity, reports of all granularities are listed. Valid values:
    #
    # - `WEEKLY`: Each report covers one week, from Monday to Sunday.
    # - `MONTHLY`: Each report covers one calendar month.
    member granularity : (AWS::ECRPublic::PublisherReportGranularity | ::String), "granularity", converter: AWS::ECRPublic::Converters::PublisherReportGranularity

    # The maximum number of results that `ListPublisherReports` returns in
    # paginated output. When you use this parameter, `ListPublisherReports`
    # returns only `maxResults` results in a single page along with a
    # `nextToken` response element. To see the remaining results, send
    # another `ListPublisherReports` request with the returned `nextToken`
    # value. You can specify a value between 1 and 1000. If you don't use
    # this parameter, `ListPublisherReports` returns up to 100 results and a
    # `nextToken` value, if applicable. A page can contain fewer than
    # `maxResults` reports, so use `nextToken` to check for more.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value that's returned from a previous paginated
    # `ListPublisherReports` request. Pagination continues from the end of
    # the previous results. You must specify the same `reportType` and
    # `granularity` values as the request that returned the token;
    # otherwise, the request fails with `InvalidParameterException`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPublisherReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of publisher reports.
    member reports : ::Array(AWS::ECRPublic::PublisherReport), "reports", required: true

    # The `nextToken` value to include in a future `ListPublisherReports`
    # request. When the results of a `ListPublisherReports` request exceed
    # `maxResults`, you can use this value to retrieve the next page of
    # results. If there are no more results to return, this value is `null`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource to list
    # the tags for. Currently, the supported resource is an Amazon ECR
    # Public repository.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Array(AWS::ECRPublic::Tag), "tags"

    define_shape_methods
  end

  # Contains the details of a package vulnerability, including its ID, CVSS
  # scores, vendor severity, and the packages it affects.
  class PackageVulnerabilityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the CVSS score of a finding.
    member cvss : ::Array(AWS::ECRPublic::CvssScore), "cvss"

    # One or more URLs that contain details about this vulnerability type.
    member reference_urls : ::Array(::String), "referenceUrls"

    # One or more vulnerabilities related to the one identified in this
    # finding.
    member related_vulnerabilities : ::Array(::String), "relatedVulnerabilities"

    # The source of the vulnerability information.
    member source : ::String, "source"

    # A URL to the source of the vulnerability information.
    member source_url : ::String, "sourceUrl"

    # The date and time that this vulnerability was first added to the
    # vendor's database.
    member vendor_created_at : ::Time, "vendorCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The severity the vendor has given to this vulnerability type.
    member vendor_severity : ::String, "vendorSeverity"

    # The date and time the vendor last updated this vulnerability in their
    # database.
    member vendor_updated_at : ::Time, "vendorUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ID given to this vulnerability.
    member vulnerability_id : ::String, "vulnerabilityId"

    # The packages impacted by this vulnerability.
    member vulnerable_packages : ::Array(AWS::ECRPublic::VulnerablePackage), "vulnerablePackages"

    define_shape_methods
  end

  # An object that represents a premium repository.
  class PremiumRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the premium repository. The ARN has the format
    # `arn:aws:ecr-public::012345678910:premium-repository/repository-name`.
    member repository_arn : ::String, "repositoryArn"

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the premium repository.
    member registry_id : ::String, "registryId"

    # The name of the premium repository.
    member repository_name : ::String, "repositoryName"

    # The URI of the premium repository. You can use this URI for image
    # `push` and `pull` operations.
    member repository_uri : ::String, "repositoryUri"

    # The date and time, in JavaScript date format, when the premium
    # repository was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Marketplace product IDs for the premium
    # repository.
    member marketplace_products : ::Array(::String), "marketplaceProducts"

    # The repositories that are associated with the premium repository.
    member associated_repositories : ::Array(AWS::ECRPublic::AssociatedRepository), "associatedRepositories"

    # The state of the premium repository. A premium repository in the
    # `DRAFT` state is only accessible to you. A premium repository in the
    # `AVAILABLE` state is listed in the Amazon ECR Public Gallery when at
    # least one of its Amazon Web Services Marketplace products is public. A
    # premium repository in the `HIDDEN` state isn't listed in the Amazon
    # ECR Public Gallery, but buyers with an active entitlement can still
    # pull from it.
    member state : (AWS::ECRPublic::RepositoryState | ::String), "state", converter: AWS::ECRPublic::Converters::RepositoryState

    define_shape_methods
  end

  # An object that describes a publisher report for a public registry.
  class PublisherReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the report. Use this ID with
    # `GetDownloadUrlForPublisherReport` to download the report.
    member report_id : ::String, "reportId", required: true

    # **Required.**
    # The type of the report. Valid values:
    #
    # - `SUMMARY`: The number of pulls and version checks for each image.
    # - `TRENDS`: The same counts for each image, broken down by the
    #   country, cloud provider, client, domain and company of the puller.
    member report_type : (AWS::ECRPublic::PublisherReportType | ::String), "reportType", converter: AWS::ECRPublic::Converters::PublisherReportType, required: true

    # **Required.**
    # The time period that the report covers. Valid values:
    #
    # - `WEEKLY`: Each report covers one week, from Monday to Sunday.
    # - `MONTHLY`: Each report covers one calendar month.
    member granularity : (AWS::ECRPublic::PublisherReportGranularity | ::String), "granularity", converter: AWS::ECRPublic::Converters::PublisherReportGranularity, required: true

    # **Required.**
    # The first and last dates of the time period that the report covers.
    member period : AWS::ECRPublic::PublisherReportPeriod, "period", required: true

    # **Required.**
    # The size of the compressed report file, in bytes.
    member size_in_bytes : ::Int64, "sizeInBytes", required: true

    # **Required.**
    # The date and time that the report was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::PublisherReportGranularity, PublisherReportGranularity,
    {Weekly, "WEEKLY", ""},
    {Monthly, "MONTHLY", ""},
  )

  struct PublisherReportNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified publisher report can't be found. Check the report ID, and
  # use `ListPublisherReports` to list the available reports.
  class PublisherReportNotFoundException < ServiceError
    json_error PublisherReportNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The first and last dates of the time period that a publisher report
  # covers. Both dates are included in the period.
  class PublisherReportPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The first date of the period, in UTC, in the format `YYYY-MM-DD`. For
    # example, `2026-10-01`.
    member start_date : ::String, "startDate", required: true

    # **Required.**
    # The last date of the period, in UTC, in the format `YYYY-MM-DD`. For
    # example, `2026-10-31`.
    member end_date : ::String, "endDate", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::PublisherReportType, PublisherReportType,
    {Summary, "SUMMARY", ""},
    {Trends, "TRENDS", ""},
  )

  class PutImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID, or registry alias, that's
    # associated with the public registry that contains the repository where
    # the image is put. If you do not specify a registry, the default public
    # registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository where the image is put.
    member repository_name : ::String, "repositoryName", required: true

    # The type of the repository. If you don't specify a type, Amazon ECR
    # uses `FREE`. Valid values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # **Required.**
    # The image manifest that corresponds to the image to be uploaded.
    member image_manifest : ::String, "imageManifest", required: true

    # The media type of the image manifest. If you push an image manifest
    # that doesn't contain the `mediaType` field, you must specify the
    # `imageManifestMediaType` in the request.
    member image_manifest_media_type : ::String, "imageManifestMediaType"

    # The tag to associate with the image. This parameter is optional.
    member image_tag : ::String, "imageTag"

    # The image digest of the image manifest that corresponds to the image.
    member image_digest : ::String, "imageDigest"

    define_shape_methods
  end

  class PutImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the image uploaded.
    member image : AWS::ECRPublic::Image, "image"

    define_shape_methods
  end

  class PutPremiumRepositoryCatalogDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the premium repository. If you do not specify a
    # registry, the default public registry is assumed. You can specify only
    # your own account ID. Cross-account access through a repository policy
    # isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the premium repository to create or update the catalog
    # data for.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # An object that contains the catalog data to update for the premium
    # repository. Fields that you leave out aren't changed. To remove the
    # logo, specify an empty `logoImageBlob`.
    member catalog_data : AWS::ECRPublic::RepositoryCatalogDataInput, "catalogData", required: true

    define_shape_methods
  end

  class PutPremiumRepositoryCatalogDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The premium repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The full catalog data of the premium repository after the update.
    member catalog_data : AWS::ECRPublic::RepositoryCatalogData, "catalogData"

    define_shape_methods
  end

  class PutPremiumRepositoryProductsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the premium repository. If you do not specify a
    # registry, the default public registry is assumed. You can specify only
    # your own account ID. Cross-account access through a repository policy
    # isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the premium repository to set the products for.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The full list of Amazon Web Services Marketplace product IDs for the
    # premium repository. This list replaces the existing list. You can
    # specify from one to five product IDs. Your account must own each
    # product, and each product must have an Amazon ECR Public Premium
    # delivery option. You can't specify the same product ID more than once.
    member marketplace_products : ::Array(::String), "marketplaceProducts", required: true

    define_shape_methods
  end

  class PutPremiumRepositoryProductsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The premium repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The list of Amazon Web Services Marketplace product IDs that's now set
    # on the premium repository.
    member marketplace_products : ::Array(::String), "marketplaceProducts"

    define_shape_methods
  end

  class PutRegistryCatalogDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The display name for a public registry. The display name is shown as
    # the repository author in the Amazon ECR Public Gallery.
    #
    # **Note:**
    #
    # The registry display name is only publicly visible in the Amazon ECR
    # Public Gallery for verified accounts.
    member display_name : ::String, "displayName"

    # A description of the public registry. This description is shown in the
    # Amazon ECR Public Gallery.
    member description : ::String, "description"

    # The base64-encoded logo image for the public registry. This logo is
    # shown in the Amazon ECR Public Gallery.
    member logo_image_blob : ::Bytes, "logoImageBlob", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  class PutRegistryCatalogDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog data for the public registry.
    member registry_catalog_data : AWS::ECRPublic::RegistryCatalogData, "registryCatalogData", required: true

    define_shape_methods
  end

  class PutRepositoryCatalogDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry the repository is in. If you do not specify a registry, the
    # default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to create or update the catalog data for.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # An object containing the catalog data for a repository. This data is
    # publicly visible in the Amazon ECR Public Gallery.
    member catalog_data : AWS::ECRPublic::RepositoryCatalogDataInput, "catalogData", required: true

    define_shape_methods
  end

  class PutRepositoryCatalogDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The catalog data for the repository.
    member catalog_data : AWS::ECRPublic::RepositoryCatalogData, "catalogData"

    define_shape_methods
  end

  # Contains the recommended action to remediate a finding and a URL with
  # more information about it.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL address to the CVE remediation recommendations.
    member url : ::String, "url"

    # The recommended course of action to remediate the finding.
    member text : ::String, "text"

    define_shape_methods
  end

  # An object that describes the image tag details that are returned by a
  # `DescribeImageTags` action.
  class ReferencedImageDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `sha256` digest of the image manifest.
    member image_digest : ::String, "imageDigest"

    # The size, in bytes, of the image in the repository.
    #
    # If the image is a manifest list, this is the max size of all manifests
    # in the list.
    #
    # **Note:**
    #
    # Beginning with Docker version 1.9, the Docker client compresses image
    # layers before pushing them to a V2 Docker registry. The output of the
    # `docker images` command shows the uncompressed image size, so it might
    # return a larger image size than the image sizes that are returned by
    # `DescribeImages`.
    member image_size_in_bytes : ::Int64, "imageSizeInBytes"

    # The date and time, expressed in standard JavaScript date format, which
    # the current image tag was pushed to the repository at.
    member image_pushed_at : ::Time, "imagePushedAt", converter: AWS::JSON::EpochSecondsConverter

    # The media type of the image manifest.
    member image_manifest_media_type : ::String, "imageManifestMediaType"

    # The artifact media type of the image.
    member artifact_media_type : ::String, "artifactMediaType"

    # The status of the image. Valid values:
    #
    # - `ACTIVE`: The image isn't scheduled for deletion.
    # - `DEPRECATED`: The image is scheduled for deletion. Entitled buyers
    #   can still pull it until it's deleted.
    member image_status : (AWS::ECRPublic::ImageStatus | ::String), "imageStatus", converter: AWS::ECRPublic::Converters::ImageStatus

    # The date and time that the deprecated image is scheduled for deletion.
    # This is the time of the `SetImageStatus` request plus the deprecation
    # period. Amazon ECR deletes the image within 24 hours after this time.
    # Amazon ECR returns this value only when the image status is
    # `DEPRECATED`.
    member scheduled_deletion_at : ::Time, "scheduledDeletionAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ReferencedImagesNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The manifest list is referencing an image that doesn't exist.
  class ReferencedImagesNotFoundException < ServiceError
    json_error ReferencedImagesNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The details of a public registry.
  class Registry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID that's associated with the
    # registry. If you do not specify a registry, the default public
    # registry is assumed.
    member registry_id : ::String, "registryId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the public registry.
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # The URI of a public registry. The URI contains a universal prefix and
    # the registry alias.
    member registry_uri : ::String, "registryUri", required: true

    # **Required.**
    # Indicates whether the account is a verified Amazon Web Services
    # Marketplace vendor. If an account is verified, each public repository
    # receives a verified account badge on the Amazon ECR Public Gallery.
    member verified : ::Bool, "verified", required: true

    # **Required.**
    # An array of objects that represents the aliases for a public registry.
    member aliases : ::Array(AWS::ECRPublic::RegistryAlias), "aliases", required: true

    # Indicates whether the registry is enabled for premium repositories.
    member premium_status : (AWS::ECRPublic::RegistryPremiumStatus | ::String), "premiumStatus", converter: AWS::ECRPublic::Converters::RegistryPremiumStatus

    # The URI of the endpoint for the premium repositories in the registry.
    member premium_registry_uri : ::String, "premiumRegistryUri"

    define_shape_methods
  end

  # An object representing the aliases for a public registry. A public
  # registry is given an alias when it's created. However, a custom alias
  # can be set using the Amazon ECR console. For more information, see
  # [Public
  # registries](https://docs.aws.amazon.com/AmazonECR/latest/public/public-registries.html)
  # in the *Amazon Elastic Container Registry Public User Guide*.
  class RegistryAlias
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the registry alias.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the registry alias.
    member status : (AWS::ECRPublic::RegistryAliasStatus | ::String), "status", converter: AWS::ECRPublic::Converters::RegistryAliasStatus, required: true

    # **Required.**
    # Indicates whether the registry alias is the primary alias for the
    # registry. If true, the alias is the primary registry alias and is
    # displayed in both the repository URL and the image URI used in the
    # `docker pull` commands on the Amazon ECR Public Gallery.
    #
    # **Note:**
    #
    # A registry alias that isn't the primary registry alias can be used in
    # the repository URI in a `docker pull` command.
    member primary_registry_alias : ::Bool, "primaryRegistryAlias", default: false, required: true

    # **Required.**
    # Indicates whether the registry alias is the default alias for the
    # registry. When the first public repository is created, your public
    # registry is assigned a default registry alias.
    member default_registry_alias : ::Bool, "defaultRegistryAlias", default: false, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::RegistryAliasStatus, RegistryAliasStatus,
    {Active, "ACTIVE", ""},
    {Pending, "PENDING", ""},
    {Rejected, "REJECTED", ""},
  )

  # The metadata for a public registry.
  class RegistryCatalogData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The display name for a public registry. This appears on the Amazon ECR
    # Public Gallery.
    #
    # **Important:**
    #
    # Only accounts that have the verified account badge can have a registry
    # display name.
    member display_name : ::String, "displayName"

    # The description of the public registry.
    member description : ::String, "description"

    # The URL of the logo for the public registry.
    member logo_url : ::String, "logoUrl"

    define_shape_methods
  end

  struct RegistryNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The registry doesn't exist.
  class RegistryNotFoundException < ServiceError
    json_error RegistryNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::RegistryPremiumStatus, RegistryPremiumStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains details about how to remediate a finding, including the
  # recommended action and a URL with more information.
  class Remediation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about the recommended course of
    # action to remediate the finding.
    member recommendation : AWS::ECRPublic::Recommendation, "recommendation"

    define_shape_methods
  end

  # An object representing a repository.
  class Repository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that identifies the repository. The ARN
    # contains the `arn:aws:ecr` namespace, followed by the region of the
    # repository, Amazon Web Services account ID of the repository owner,
    # repository namespace, and repository name. For example,
    # `arn:aws:ecr:region:012345678910:repository/test`.
    member repository_arn : ::String, "repositoryArn"

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the repository.
    member registry_id : ::String, "registryId"

    # The name of the repository.
    member repository_name : ::String, "repositoryName"

    # The URI for the repository. You can use this URI for container image
    # `push` and `pull` operations.
    member repository_uri : ::String, "repositoryUri"

    # The date and time, in JavaScript date format, when the repository was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The repositories that are associated with this repository.
    member associated_repositories : ::Array(AWS::ECRPublic::AssociatedRepository), "associatedRepositories"

    define_shape_methods
  end

  struct RepositoryAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified repository already exists in the specified registry.
  # Choose a different repository name, or use the existing repository.
  class RepositoryAlreadyExistsException < ServiceError
    json_error RepositoryAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::RepositoryArtifactType, RepositoryArtifactType,
    {Image, "IMAGE", ""},
    {Helm, "HELM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::RepositoryBadge, RepositoryBadge,
    {Fips, "FIPS", ""},
    {Stig, "STIG", ""},
    {Signed, "SIGNED", ""},
    {Sbom, "SBOM", ""},
    {Cis, "CIS", ""},
  )

  # The catalog data for a repository. This data is publicly visible in the
  # Amazon ECR Public Gallery.
  class RepositoryCatalogData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The short description of the repository.
    member description : ::String, "description"

    # The architecture tags that are associated with the repository.
    #
    # **Note:**
    #
    # Only supported operating system tags appear publicly in the Amazon ECR
    # Public Gallery. For more information, see
    # `RepositoryCatalogDataInput`.
    member architectures : ::Array(::String), "architectures"

    # The operating system tags that are associated with the repository.
    #
    # **Note:**
    #
    # Only supported operating system tags appear publicly in the Amazon ECR
    # Public Gallery. For more information, see
    # `RepositoryCatalogDataInput`.
    member operating_systems : ::Array(::String), "operatingSystems"

    # The URL that contains the logo that's associated with the repository.
    member logo_url : ::String, "logoUrl"

    # The longform description of the contents of the repository. This text
    # appears in the repository details on the Amazon ECR Public Gallery.
    member about_text : ::String, "aboutText"

    # The longform usage details of the contents of the repository. The
    # usage text provides context for users of the repository.
    member usage_text : ::String, "usageText"

    # Indicates whether the repository is certified by Amazon Web Services
    # Marketplace.
    member marketplace_certified : ::Bool, "marketplaceCertified"

    # The categories that the repository belongs to in the Amazon ECR Public
    # Gallery.
    member categories : ::Array((AWS::ECRPublic::RepositoryCategory | ::String)), "categories", converter: ::JSON::ArrayConverter(AWS::ECRPublic::Converters::RepositoryCategory)

    # The badges that apply to the repository, such as `FIPS` or `SBOM`.
    member badges : ::Array((AWS::ECRPublic::RepositoryBadge | ::String)), "badges", converter: ::JSON::ArrayConverter(AWS::ECRPublic::Converters::RepositoryBadge)

    # The types of artifacts that the repository contains, such as `IMAGE`
    # or `HELM`.
    member artifact_types : ::Array((AWS::ECRPublic::RepositoryArtifactType | ::String)), "artifactTypes", converter: ::JSON::ArrayConverter(AWS::ECRPublic::Converters::RepositoryArtifactType)

    define_shape_methods
  end

  # An object that contains the catalog data for a repository. This data is
  # publicly visible in the Amazon ECR Public Gallery.
  class RepositoryCatalogDataInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A short description of the contents of the repository. This text
    # appears in both the image details and also when searching for
    # repositories on the Amazon ECR Public Gallery.
    member description : ::String, "description"

    # The system architecture that the images in the repository are
    # compatible with. On the Amazon ECR Public Gallery, the following
    # supported architectures appear as badges on the repository and are
    # used as search filters.
    #
    # **Note:**
    #
    # If an unsupported tag is added to your repository catalog data, it's
    # associated with the repository and can be retrieved using the API but
    # isn't discoverable in the Amazon ECR Public Gallery.
    #
    # - `ARM`
    # - `ARM 64`
    # - `x86`
    # - `x86-64`
    member architectures : ::Array(::String), "architectures"

    # The operating systems that the images in the repository are compatible
    # with. On the Amazon ECR Public Gallery, the following supported
    # operating systems appear as badges on the repository and are used as
    # search filters.
    #
    # **Note:**
    #
    # If an unsupported tag is added to your repository catalog data, it's
    # associated with the repository and can be retrieved using the API but
    # isn't discoverable in the Amazon ECR Public Gallery.
    #
    # - `Linux`
    # - `Windows`
    member operating_systems : ::Array(::String), "operatingSystems"

    # The base64-encoded repository logo payload.
    #
    # **Note:**
    #
    # The repository logo is only publicly visible in the Amazon ECR Public
    # Gallery for verified accounts.
    member logo_image_blob : ::Bytes, "logoImageBlob", converter: AWS::JSON::Base64Converter

    # A detailed description of the contents of the repository. It's
    # publicly visible in the Amazon ECR Public Gallery. The text must be in
    # markdown format.
    member about_text : ::String, "aboutText"

    # Detailed information about how to use the contents of the repository.
    # It's publicly visible in the Amazon ECR Public Gallery. The usage text
    # provides context, support information, and additional usage details
    # for users of the repository. The text must be in markdown format.
    member usage_text : ::String, "usageText"

    # The categories that the repository belongs to in the Amazon ECR Public
    # Gallery. You can specify up to three categories, and each category can
    # only be specified once.
    member categories : ::Array((AWS::ECRPublic::RepositoryCategory | ::String)), "categories", converter: ::JSON::ArrayConverter(AWS::ECRPublic::Converters::RepositoryCategory)

    define_shape_methods
  end

  struct RepositoryCatalogDataNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The repository catalog data doesn't exist. Use
  # `PutRepositoryCatalogData` or `PutPremiumRepositoryCatalogData` to set
  # the catalog data for the repository.
  class RepositoryCatalogDataNotFoundException < ServiceError
    json_error RepositoryCatalogDataNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::RepositoryCategory, RepositoryCategory,
    {BaseImages, "BASE_IMAGES", ""},
    {ApplicationRuntimes, "APPLICATION_RUNTIMES", ""},
    {Databases, "DATABASES", ""},
    {AiMl, "AI_ML", ""},
    {Networking, "NETWORKING", ""},
    {Security, "SECURITY", ""},
    {Monitoring, "MONITORING", ""},
    {CiCdTools, "CI_CD_TOOLS", ""},
    {KubernetesExtensions, "KUBERNETES_EXTENSIONS", ""},
    {WebServers, "WEB_SERVERS", ""},
    {Streaming, "STREAMING", ""},
  )

  struct RepositoryNotEmptyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified repository contains images. Remove the images from the
  # repository, then try again. For a free repository, you can also delete
  # the repository and its images with the `force` parameter of
  # `DeleteRepository`. `DeletePremiumRepository` doesn't support `force`.
  class RepositoryNotEmptyException < ServiceError
    json_error RepositoryNotEmptyExceptionPayload, message: message, message_key: "message"
  end

  struct RepositoryNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified repository can't be found. Check the spelling of the
  # specified repository and ensure that you're performing operations on the
  # correct registry.
  class RepositoryNotFoundException < ServiceError
    json_error RepositoryNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct RepositoryPolicyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified repository and registry combination doesn't have an
  # associated repository policy. Use `SetRepositoryPolicy` or
  # `SetPremiumRepositoryPolicy` to set a policy on the repository.
  class RepositoryPolicyNotFoundException < ServiceError
    json_error RepositoryPolicyNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::RepositoryState, RepositoryState,
    {Draft, "DRAFT", ""},
    {Available, "AVAILABLE", ""},
    {Hidden, "HIDDEN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::RepositoryType, RepositoryType,
    {Free, "FREE", ""},
    {Premium, "PREMIUM", ""},
  )

  # Contains the type of the resource involved in a finding and details
  # about it, such as the container image.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the resource involved in a
    # finding.
    member details : AWS::ECRPublic::ResourceDetails, "details"

    # The type of resource.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # Contains details about the resource involved in a finding. For an image
  # scan finding, this is the container image.
  class ResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the container image involved in
    # the finding.
    member container_image : AWS::ECRPublic::ContainerImageDetails, "containerImage"

    define_shape_methods
  end

  struct ScanNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified image scan can't be found. Make sure that the image has
  # been scanned.
  class ScanNotFoundException < ServiceError
    json_error ScanNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECRPublic::ScanStatus, ScanStatus,
    {Failed, "FAILED", ""},
    {UnsupportedImage, "UNSUPPORTED_IMAGE", ""},
    {Active, "ACTIVE", ""},
    {Complete, "COMPLETE", ""},
    {Pending, "PENDING", ""},
    {ScanEligibilityExpired, "SCAN_ELIGIBILITY_EXPIRED", ""},
    {FindingsUnavailable, "FINDINGS_UNAVAILABLE", ""},
  )

  # Contains the CVSS score details, including the scoring vector, version,
  # and any adjustments, that Amazon Inspector used to score a finding.
  class ScoreDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the CVSS score given to a
    # finding.
    member cvss : AWS::ECRPublic::CvssScoreDetails, "cvss"

    define_shape_methods
  end

  struct ServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # These errors are usually caused by a server-side issue. Retry the
  # request. If it continues to fail, contact Amazon Web Services Support.
  class ServerException < ServiceError
    json_error ServerExceptionPayload, message: message, message_key: "message"
  end

  class SetImageStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the image. If you do not specify a registry,
    # the default public registry is assumed. You can specify only your own
    # account ID. Cross-account access through a repository policy isn't
    # supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that contains the image.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The type of the repository. You can set the image status only in a
    # `PREMIUM` repository.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType, required: true

    # **Required.**
    # The image ID of the image to set the status for. If you specify a tag,
    # the tag is resolved to the digest of the image that it currently
    # points to, and the status is set on that image.
    member image_id : AWS::ECRPublic::ImageIdentifier, "imageId", required: true

    # **Required.**
    # The status to set on the image. Valid values:
    #
    # - `ACTIVE`: Cancels a pending deletion. You can do this only before
    #   the scheduled deletion time.
    # - `DEPRECATED`: Schedules the image for deletion after the deprecation
    #   period.
    #
    # After the scheduled deletion time, you can't change the status of the
    # image.
    #
    # If the image is part of a manifest list, Amazon ECR requires that a
    # manifest list is deleted before the images that it references. To
    # deprecate an image that a manifest list references, deprecate the
    # manifest list first, with a scheduled deletion time before the
    # image's. You can't set a manifest list to `ACTIVE` while it references
    # deprecated images. Requests that break these rules fail with
    # `ValidationException`.
    member status : (AWS::ECRPublic::ImageStatus | ::String), "status", converter: AWS::ECRPublic::Converters::ImageStatus, required: true

    # The number of days that Amazon ECR waits before it deletes the
    # deprecated image. You can specify a value between 90 and 365. This
    # parameter is required when you set `status` to `DEPRECATED`. Don't
    # specify it when you set `status` to `ACTIVE`.
    member deprecation_period_days : ::Int32, "deprecationPeriodDays"

    define_shape_methods
  end

  class SetImageStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The type of the repository.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # The image ID of the image that the status was set on.
    member image_id : AWS::ECRPublic::ImageIdentifier, "imageId"

    # The status of the image. Valid values:
    #
    # - `ACTIVE`: The image isn't scheduled for deletion.
    # - `DEPRECATED`: The image is scheduled for deletion. Entitled buyers
    #   can still pull it until it's deleted.
    member status : (AWS::ECRPublic::ImageStatus | ::String), "status", converter: AWS::ECRPublic::Converters::ImageStatus

    # The date and time that the deprecated image is scheduled for deletion.
    # This is the time of the `SetImageStatus` request plus the deprecation
    # period. Amazon ECR deletes the image within 24 hours after this time.
    # Amazon ECR returns this value only when the image status is
    # `DEPRECATED`.
    member scheduled_deletion_at : ::Time, "scheduledDeletionAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class SetPremiumRepositoryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the premium repository. If you do not specify a
    # registry, the default public registry is assumed. You can specify only
    # your own account ID. Cross-account access through a repository policy
    # isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the premium repository to receive the policy.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The JSON repository policy text to apply to the premium repository.
    # For more information, see [Amazon ECR repository
    # policies](https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html)
    # in the *Amazon Elastic Container Registry Public User Guide*.
    member policy_text : ::String, "policyText", required: true

    # If the policy that you want to set on a premium repository policy
    # would prevent you from setting another policy in the future, you must
    # force the `SetPremiumRepositoryPolicy` operation. This prevents
    # accidental premium repository lockouts.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class SetPremiumRepositoryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The premium repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON repository policy text that's applied to the premium
    # repository.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  class SetRepositoryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the registry
    # that contains the repository. If you do not specify a registry, the
    # default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to receive the policy.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The JSON repository policy text to apply to the repository. For more
    # information, see [Amazon ECR repository
    # policies](https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html)
    # in the *Amazon Elastic Container Registry Public User Guide*.
    member policy_text : ::String, "policyText", required: true

    # If the policy that you want to set on a repository policy would
    # prevent you from setting another policy in the future, you must force
    # the `SetRepositoryPolicy` operation. This prevents accidental
    # repository lockouts.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class SetRepositoryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON repository policy text that's applied to the repository.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  class SetRepositoryStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the public
    # registry that contains the repository. If you do not specify a
    # registry, the default public registry is assumed. You can specify only
    # your own account ID. Cross-account access through a repository policy
    # isn't supported for this operation.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to set the state for.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The type of the repository. Currently, you can set the state only for
    # a `PREMIUM` repository. `FREE` isn't supported, and the request fails
    # with `InvalidParameterException`.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType, required: true

    # **Required.**
    # The state to set on the repository. Valid values:
    #
    # - `AVAILABLE`: Entitled buyers can pull from the repository, and it's
    #   listed in the Amazon ECR Public Gallery when at least one of its
    #   Amazon Web Services Marketplace products is public.
    # - `HIDDEN`: The repository isn't listed in the Amazon ECR Public
    #   Gallery. Buyers with an active entitlement can still pull from it.
    #
    # A repository can move from `DRAFT` to `AVAILABLE`, and between
    # `AVAILABLE` and `HIDDEN`. It can't return to `DRAFT`. Other changes
    # fail with `InvalidParameterException`. If you specify the current
    # state, the request succeeds and nothing changes.
    member state : (AWS::ECRPublic::RepositoryState | ::String), "state", converter: AWS::ECRPublic::Converters::RepositoryState, required: true

    define_shape_methods
  end

  class SetRepositoryStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The type of the repository.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # The state of the repository after the update. Valid values:
    #
    # - `AVAILABLE`: Entitled buyers can pull from the repository, and it's
    #   listed in the Amazon ECR Public Gallery when at least one of its
    #   Amazon Web Services Marketplace products is public.
    # - `HIDDEN`: The repository isn't listed in the Amazon ECR Public
    #   Gallery. Buyers with an active entitlement can still pull from it.
    member state : (AWS::ECRPublic::RepositoryState | ::String), "state", converter: AWS::ECRPublic::Converters::RepositoryState

    define_shape_methods
  end

  # The metadata that you apply to a resource to help you categorize and
  # organize them. Each tag consists of a key and an optional value. You
  # define both. Tag keys can have a maximum character length of 128
  # characters, and tag values can have a maximum length of 256 characters.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One part of a key-value pair that make up a tag. A `key` is a general
    # label that acts like a category for more specific tag values.
    member key : ::String, "Key"

    # The optional part of a key-value pair that make up a tag. A `value`
    # acts as a descriptor within a tag category (key).
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to add tags to.
    # Currently, the supported resource is an Amazon ECR Public repository.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to add to the resource. A tag is an array of key-value pairs.
    # Tag keys can have a maximum character length of 128 characters, and
    # tag values can have a maximum length of 256 characters.
    member tags : ::Array(AWS::ECRPublic::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The list of tags on the repository is over the limit. A repository can
  # have up to 50 tags. Remove tags with `UntagResource`, or specify fewer
  # tags, then try again.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedCommandExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The action isn't supported in this Region. Check that the action is
  # available in the Amazon Web Services Region that you're using, and try
  # again in a supported Region.
  class UnsupportedCommandException < ServiceError
    json_error UnsupportedCommandExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to delete tags from.
    # Currently, the supported resource is an Amazon ECR Public repository.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The keys of the tags to be removed.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UploadLayerPartRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID, or registry alias, that's
    # associated with the registry that you're uploading layer parts to. If
    # you do not specify a registry, the default public registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that you're uploading layer parts to.
    member repository_name : ::String, "repositoryName", required: true

    # The type of the repository. If you don't specify a type, Amazon ECR
    # uses `FREE`. Valid values:
    #
    # - `FREE`: A free repository.
    # - `PREMIUM`: A premium repository that holds paid content.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # **Required.**
    # The upload ID from a previous `InitiateLayerUpload` operation to
    # associate with the layer part upload.
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The position of the first byte of the layer part witin the overall
    # image layer.
    member part_first_byte : ::Int64, "partFirstByte", required: true

    # **Required.**
    # The position of the last byte of the layer part within the overall
    # image layer.
    member part_last_byte : ::Int64, "partLastByte", required: true

    # **Required.**
    # The base64-encoded layer part payload.
    member layer_part_blob : ::Bytes, "layerPartBlob", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  class UploadLayerPartResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID that's associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name that's associated with the request.
    member repository_name : ::String, "repositoryName"

    # The type of the repository.
    member repository_type : (AWS::ECRPublic::RepositoryType | ::String), "repositoryType", converter: AWS::ECRPublic::Converters::RepositoryType

    # The upload ID that's associated with the request.
    member upload_id : ::String, "uploadId"

    # The integer value of the last byte that's received in the request.
    member last_byte_received : ::Int64, "lastByteReceived"

    define_shape_methods
  end

  struct UploadNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The upload can't be found, or the specified upload ID isn't valid for
  # this repository.
  class UploadNotFoundException < ServiceError
    json_error UploadNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # There was an error validating the request. Check the request parameters
  # and try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about a vulnerable package in the image, including
  # its name, version, architecture, and source layer, and the version that
  # fixes the vulnerability.
  class VulnerablePackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The architecture of the vulnerable package.
    member arch : ::String, "arch"

    # The epoch of the vulnerable package.
    member epoch : ::Int32, "epoch"

    # The file path of the vulnerable package.
    member file_path : ::String, "filePath"

    # The name of the vulnerable package.
    member name : ::String, "name"

    # The package manager of the vulnerable package.
    member package_manager : ::String, "packageManager"

    # The release of the vulnerable package.
    member release : ::String, "release"

    # The source layer hash of the vulnerable package.
    member source_layer_hash : ::String, "sourceLayerHash"

    # The version of the vulnerable package.
    member version : ::String, "version"

    # The version of the package that contains the vulnerability fix.
    member fixed_in_version : ::String, "fixedInVersion"

    define_shape_methods
  end
end
