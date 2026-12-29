require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ECR
  ::AWS::Core.define_aws_enum(::AWS::ECR::ArtifactStatus, ArtifactStatus,
    {Active, "ACTIVE", ""},
    {Archived, "ARCHIVED", ""},
    {Activating, "ACTIVATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECR::ArtifactStatusFilter, ArtifactStatusFilter,
    {Active, "ACTIVE", ""},
    {Archived, "ARCHIVED", ""},
    {Activating, "ACTIVATING", ""},
    {Any, "ANY", ""},
  )

  # This data type is used in the ImageScanFinding data type.
  class Attribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The attribute key.
    member key : ::String, "key", required: true

    # The value assigned to the attribute key.
    member value : ::String, "value"

    define_shape_methods
  end

  # An object representing authorization data for an Amazon ECR registry.
  class AuthorizationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A base64-encoded string that contains authorization data for the
    # specified Amazon ECR registry. When the string is decoded, it is
    # presented in the format `user:password` for private registry
    # authentication using `docker login`.
    member authorization_token : ::String, "authorizationToken"

    # The Unix time in seconds and milliseconds when the authorization token
    # expires. Authorization tokens are valid for 12 hours.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The registry URL to use for this authorization token in a `docker
    # login` command. The Amazon ECR registry URL format is
    # `https://aws_account_id.dkr.ecr.region.amazonaws.com`. For example,
    # `https://012345678910.dkr.ecr.us-east-1.amazonaws.com`..
    member proxy_endpoint : ::String, "proxyEndpoint"

    define_shape_methods
  end

  # The image details of the Amazon ECR container image.
  class AwsEcrContainerImageDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The architecture of the Amazon ECR container image.
    member architecture : ::String, "architecture"

    # The image author of the Amazon ECR container image.
    member author : ::String, "author"

    # The image hash of the Amazon ECR container image.
    member image_hash : ::String, "imageHash"

    # The image tags attached to the Amazon ECR container image.
    member image_tags : ::Array(::String), "imageTags"

    # The platform of the Amazon ECR container image.
    member platform : ::String, "platform"

    # The date and time the Amazon ECR container image was pushed.
    member pushed_at : ::Time, "pushedAt", converter: AWS::JSON::EpochSecondsConverter

    # The most recent date and time a cluster was running the image.
    member last_in_use_at : ::Time, "lastInUseAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of Amazon ECS or Amazon EKS clusters currently running the
    # image.
    member in_use_count : ::Int64, "inUseCount"

    # The registry the Amazon ECR container image belongs to.
    member registry : ::String, "registry"

    # The name of the repository the Amazon ECR container image resides in.
    member repository_name : ::String, "repositoryName"

    define_shape_methods
  end

  class BatchCheckLayerAvailabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the image layers to check. If you do not specify a registry,
    # the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that is associated with the image layers to
    # check.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The digests of the image layers to check.
    member layer_digests : ::Array(::String), "layerDigests", required: true

    define_shape_methods
  end

  class BatchCheckLayerAvailabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of image layer objects corresponding to the image layer
    # references in the request.
    member layers : ::Array(AWS::ECR::Layer), "layers"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECR::LayerFailure), "failures"

    define_shape_methods
  end

  # Deletes specified images within a specified repository. Images are
  # specified with either the `imageTag` or `imageDigest`.
  class BatchDeleteImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the image to delete. If you do not specify a registry, the
    # default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The repository that contains the image to delete.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # A list of image ID references that correspond to images to delete. The
    # format of the `imageIds` reference is `imageTag=tag` or
    # `imageDigest=digest`.
    member image_ids : ::Array(AWS::ECR::ImageIdentifier), "imageIds", required: true

    define_shape_methods
  end

  class BatchDeleteImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The image IDs of the deleted images.
    member image_ids : ::Array(AWS::ECR::ImageIdentifier), "imageIds"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECR::ImageFailure), "failures"

    define_shape_methods
  end

  class BatchGetImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the images to describe. If you do not specify a registry, the
    # default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The repository that contains the images to describe.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # A list of image ID references that correspond to images to describe.
    # The format of the `imageIds` reference is `imageTag=tag` or
    # `imageDigest=digest`.
    member image_ids : ::Array(AWS::ECR::ImageIdentifier), "imageIds", required: true

    # The accepted media types for the request.
    #
    # Valid values: `application/vnd.docker.distribution.manifest.v1+json` |
    # `application/vnd.docker.distribution.manifest.v2+json` |
    # `application/vnd.oci.image.manifest.v1+json`
    member accepted_media_types : ::Array(::String), "acceptedMediaTypes"

    define_shape_methods
  end

  class BatchGetImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of image objects corresponding to the image references in the
    # request.
    member images : ::Array(AWS::ECR::Image), "images"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECR::ImageFailure), "failures"

    define_shape_methods
  end

  class BatchGetRepositoryScanningConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more repository names to get the scanning configuration for.
    member repository_names : ::Array(::String), "repositoryNames", required: true

    define_shape_methods
  end

  class BatchGetRepositoryScanningConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scanning configuration for the requested repositories.
    member scanning_configurations : ::Array(AWS::ECR::RepositoryScanningConfiguration), "scanningConfigurations"

    # Any failures associated with the call.
    member failures : ::Array(AWS::ECR::RepositoryScanningConfigurationFailure), "failures"

    define_shape_methods
  end

  struct BlockedByOrganizationPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation did not succeed because the account is managed by a
  # organization policy.
  class BlockedByOrganizationPolicyException < ServiceError
    json_error BlockedByOrganizationPolicyExceptionPayload, message: message, message_key: "message"
  end

  class CompleteLayerUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry to
    # which to upload layers. If you do not specify a registry, the default
    # registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to associate with the image layer.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The upload ID from a previous InitiateLayerUpload operation to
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

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The upload ID associated with the layer.
    member upload_id : ::String, "uploadId"

    # The `sha256` digest of the image layer.
    member layer_digest : ::String, "layerDigest"

    define_shape_methods
  end

  class CreatePullThroughCacheRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository name prefix to use when caching images from the source
    # registry.
    #
    # **Important:**
    #
    # There is always an assumed `/` applied to the end of the prefix. If
    # you specify `ecr-public` as the prefix, Amazon ECR treats that as
    # `ecr-public/`.
    member ecr_repository_prefix : ::String, "ecrRepositoryPrefix", required: true

    # **Required.**
    # The registry URL of the upstream public registry to use as the source
    # for the pull through cache rule. The following is the syntax to use
    # for each supported upstream registry.
    #
    # - Amazon ECR (`ecr`) – `.dkr.ecr..amazonaws.com`
    # - Amazon ECR Public (`ecr-public`) – `public.ecr.aws`
    # - Amazon ECR Public Premium (`ecr-public-premium`) –
    #   `ecr-premium.aws.com`, the registry endpoint for Amazon ECR Public
    #   Premium images
    # - Docker Hub (`docker-hub`) – `registry-1.docker.io`
    # - GitHub Container Registry (`github-container-registry`) –
    #   `ghcr.io`
    # - GitLab Container Registry (`gitlab-container-registry`) –
    #   `registry.gitlab.com`
    # - Kubernetes (`k8s`) – `registry.k8s.io`
    # - Microsoft Azure Container Registry (`azure-container-registry`) –
    #   `.azurecr.io`
    # - Quay (`quay`) – `quay.io`
    member upstream_registry_url : ::String, "upstreamRegistryUrl", required: true

    # The Amazon Web Services account ID associated with the registry to
    # create the pull through cache rule for. If you do not specify a
    # registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # The name of the upstream registry.
    member upstream_registry : (AWS::ECR::UpstreamRegistry | ::String), "upstreamRegistry", converter: AWS::ECR::Converters::UpstreamRegistry

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret that identifies the credentials to authenticate to the
    # upstream registry. You can't use this parameter with the Amazon ECR
    # Public Premium upstream registry.
    member credential_arn : ::String, "credentialArn"

    # The Amazon Resource Name (ARN) of the IAM role that Amazon ECR assumes
    # to authenticate to the upstream registry. This role must be in the
    # same account as the registry that you are configuring.
    #
    # For an Amazon ECR Public Premium upstream registry, specify this role
    # together with `upstreamRoleArn`. If you specify neither role, Amazon
    # ECR uses its service-linked role.
    member custom_role_arn : ::String, "customRoleArn"

    # The Amazon Resource Name (ARN) of the IAM role in the `aws` partition
    # that Amazon ECR assumes through `customRoleArn` to authenticate to the
    # Amazon ECR Public Premium upstream registry. You can use this
    # parameter only for the Amazon ECR Public Premium upstream registry,
    # and it requires `customRoleArn`.
    member upstream_role_arn : ::String, "upstreamRoleArn"

    # The repository name prefix of the upstream registry to match with the
    # upstream repository name. When this field isn't specified, Amazon ECR
    # will use the `ROOT`.
    member upstream_repository_prefix : ::String, "upstreamRepositoryPrefix"

    define_shape_methods
  end

  class CreatePullThroughCacheRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon ECR repository prefix associated with the pull through
    # cache rule.
    member ecr_repository_prefix : ::String, "ecrRepositoryPrefix"

    # The upstream registry URL associated with the pull through cache rule.
    member upstream_registry_url : ::String, "upstreamRegistryUrl"

    # The date and time, in JavaScript date format, when the pull through
    # cache rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The name of the upstream registry associated with the pull through
    # cache rule.
    member upstream_registry : (AWS::ECR::UpstreamRegistry | ::String), "upstreamRegistry", converter: AWS::ECR::Converters::UpstreamRegistry

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret associated with the pull through cache rule.
    member credential_arn : ::String, "credentialArn"

    # The ARN of the IAM role associated with the pull through cache rule.
    member custom_role_arn : ::String, "customRoleArn"

    # The ARN of the IAM role that Amazon ECR assumes to authenticate to the
    # Amazon ECR Public Premium upstream registry.
    member upstream_role_arn : ::String, "upstreamRoleArn"

    # The upstream repository prefix associated with the pull through cache
    # rule.
    member upstream_repository_prefix : ::String, "upstreamRepositoryPrefix"

    define_shape_methods
  end

  class CreateRepositoryCreationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository namespace prefix to associate with the template. All
    # repositories created using this namespace prefix will have the
    # settings defined in this template applied. For example, a prefix of
    # `prod` would apply to all repositories beginning with `prod/`.
    # Similarly, a prefix of `prod/team` would apply to all repositories
    # beginning with `prod/team/`.
    #
    # To apply a template to all repositories in your registry that don't
    # have an associated creation template, you can use `ROOT` as the
    # prefix.
    #
    # **Important:**
    #
    # There is always an assumed `/` applied to the end of the prefix. If
    # you specify `ecr-public` as the prefix, Amazon ECR treats that as
    # `ecr-public/`. When using a pull through cache rule, the repository
    # prefix you specify during rule creation is what you should specify as
    # your repository creation template prefix as well.
    member prefix : ::String, "prefix", required: true

    # A description for the repository creation template.
    member description : ::String, "description"

    # The encryption configuration to use for repositories created using the
    # template.
    member encryption_configuration : AWS::ECR::EncryptionConfigurationForRepositoryCreationTemplate, "encryptionConfiguration"

    # The metadata to apply to the repository to help you categorize and
    # organize. Each tag consists of a key and an optional value, both of
    # which you define. Tag keys can have a maximum character length of 128
    # characters, and tag values can have a maximum length of 256
    # characters.
    member resource_tags : ::Array(AWS::ECR::Tag), "resourceTags"

    # The tag mutability setting for the repository. If this parameter is
    # omitted, the default setting of `MUTABLE` will be used which will
    # allow image tags to be overwritten. If `IMMUTABLE` is specified, all
    # image tags within the repository will be immutable which will prevent
    # them from being overwritten.
    member image_tag_mutability : (AWS::ECR::ImageTagMutability | ::String), "imageTagMutability", converter: AWS::ECR::Converters::ImageTagMutability

    # A list of filters that specify which image tags should be excluded
    # from the repository creation template's image tag mutability setting.
    member image_tag_mutability_exclusion_filters : ::Array(AWS::ECR::ImageTagMutabilityExclusionFilter), "imageTagMutabilityExclusionFilters"

    # The repository policy to apply to repositories created using the
    # template. A repository policy is a permissions policy associated with
    # a repository to control access permissions.
    member repository_policy : ::String, "repositoryPolicy"

    # The lifecycle policy to use for repositories created using the
    # template.
    member lifecycle_policy : ::String, "lifecyclePolicy"

    # **Required.**
    # A list of enumerable strings representing the Amazon ECR repository
    # creation scenarios that this template will apply towards. The
    # supported scenarios are `PULL_THROUGH_CACHE`, `REPLICATION`, and
    # `CREATE_ON_PUSH`
    member applied_for : ::Array((AWS::ECR::RCTAppliedFor | ::String)), "appliedFor", converter: ::JSON::ArrayConverter(AWS::ECR::Converters::RCTAppliedFor), required: true

    # The ARN of the role to be assumed by Amazon ECR. This role must be in
    # the same account as the registry that you are configuring. Amazon ECR
    # will assume your supplied role when the customRoleArn is specified.
    # When this field isn't specified, Amazon ECR will use the
    # service-linked role for the repository creation template.
    member custom_role_arn : ::String, "customRoleArn"

    define_shape_methods
  end

  class CreateRepositoryCreationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The details of the repository creation template associated with the
    # request.
    member repository_creation_template : AWS::ECR::RepositoryCreationTemplate, "repositoryCreationTemplate"

    define_shape_methods
  end

  class CreateRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry to
    # create the repository. If you do not specify a registry, the default
    # registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name to use for the repository. The repository name may be
    # specified on its own (such as `nginx-web-app`) or it can be prepended
    # with a namespace to group the repository into a category (such as
    # `project-a/nginx-web-app`).
    #
    # The repository name must start with a letter and can only contain
    # lowercase letters, numbers, hyphens, underscores, and forward slashes.
    member repository_name : ::String, "repositoryName", required: true

    # The metadata that you apply to the repository to help you categorize
    # and organize them. Each tag consists of a key and an optional value,
    # both of which you define. Tag keys can have a maximum character length
    # of 128 characters, and tag values can have a maximum length of 256
    # characters.
    member tags : ::Array(AWS::ECR::Tag), "tags"

    # The tag mutability setting for the repository. If this parameter is
    # omitted, the default setting of `MUTABLE` will be used which will
    # allow image tags to be overwritten. If `IMMUTABLE` is specified, all
    # image tags within the repository will be immutable which will prevent
    # them from being overwritten.
    member image_tag_mutability : (AWS::ECR::ImageTagMutability | ::String), "imageTagMutability", converter: AWS::ECR::Converters::ImageTagMutability

    # A list of filters that specify which image tags should be excluded
    # from the repository's image tag mutability setting.
    member image_tag_mutability_exclusion_filters : ::Array(AWS::ECR::ImageTagMutabilityExclusionFilter), "imageTagMutabilityExclusionFilters"

    # **Important:**
    #
    # The `imageScanningConfiguration` parameter is being deprecated, in
    # favor of specifying the image scanning configuration at the registry
    # level. For more information, see `PutRegistryScanningConfiguration`.
    #
    # The image scanning configuration for the repository. This determines
    # whether images are scanned for known vulnerabilities after being
    # pushed to the repository.
    member image_scanning_configuration : AWS::ECR::ImageScanningConfiguration, "imageScanningConfiguration"

    # The encryption configuration for the repository. This determines how
    # the contents of your repository are encrypted at rest.
    member encryption_configuration : AWS::ECR::EncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods
  end

  class CreateRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository that was created.
    member repository : AWS::ECR::Repository, "repository"

    define_shape_methods
  end

  # The CVSS score for a finding.
  class CvssScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The base CVSS score used for the finding.
    member base_score : ::Float64, "baseScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # The vector string of the CVSS score.
    member scoring_vector : ::String, "scoringVector"

    # The source of the CVSS score.
    member source : ::String, "source"

    # The version of CVSS used for the score.
    member version : ::String, "version"

    define_shape_methods
  end

  # Details on adjustments Amazon Inspector made to the CVSS score for a
  # finding.
  class CvssScoreAdjustment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metric used to adjust the CVSS score.
    member metric : ::String, "metric"

    # The reason the CVSS score has been adjustment.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Information about the CVSS score.
  class CvssScoreDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about adjustment Amazon Inspector made
    # to the CVSS score.
    member adjustments : ::Array(AWS::ECR::CvssScoreAdjustment), "adjustments"

    # The CVSS score.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter

    # The source for the CVSS score.
    member score_source : ::String, "scoreSource"

    # The vector for the CVSS score.
    member scoring_vector : ::String, "scoringVector"

    # The CVSS version used in scoring.
    member version : ::String, "version"

    define_shape_methods
  end

  class DeleteLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository. If you do not specify a registry, the default
    # registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class DeleteLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON lifecycle policy text.
    member lifecycle_policy_text : ::String, "lifecyclePolicyText"

    # The time stamp of the last time that the lifecycle policy was run.
    member last_evaluated_at : ::Time, "lastEvaluatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeletePullThroughCacheRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon ECR repository prefix associated with the pull through
    # cache rule to delete.
    member ecr_repository_prefix : ::String, "ecrRepositoryPrefix", required: true

    # The Amazon Web Services account ID associated with the registry that
    # contains the pull through cache rule. If you do not specify a
    # registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    define_shape_methods
  end

  class DeletePullThroughCacheRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon ECR repository prefix associated with the request.
    member ecr_repository_prefix : ::String, "ecrRepositoryPrefix"

    # The upstream registry URL associated with the pull through cache rule.
    member upstream_registry_url : ::String, "upstreamRegistryUrl"

    # The timestamp associated with the pull through cache rule.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret associated with the pull through cache rule.
    member credential_arn : ::String, "credentialArn"

    # The ARN of the IAM role associated with the pull through cache rule.
    member custom_role_arn : ::String, "customRoleArn"

    # The ARN of the IAM role that Amazon ECR assumes to authenticate to the
    # Amazon ECR Public Premium upstream registry.
    member upstream_role_arn : ::String, "upstreamRoleArn"

    # The upstream repository prefix associated with the pull through cache
    # rule.
    member upstream_repository_prefix : ::String, "upstreamRepositoryPrefix"

    define_shape_methods
  end

  class DeleteRegistryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRegistryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The contents of the registry permissions policy that was deleted.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  # The delete replication configuration for a replication rule. When delete
  # replication is enabled, the service replicates image deletions and image
  # tag removals in the source registry to the replication destinations.
  class DeleteReplication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether delete replication is enabled. If set to `true`, the
    # service replicates image deletions and image tag removals from the
    # source registry to each replication destination. If set to `false`,
    # the service does not replicate image deletions or image tag removals.
    member enabled : ::Bool, "enabled", default: false, required: true

    define_shape_methods
  end

  class DeleteRepositoryCreationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository namespace prefix associated with the repository
    # creation template.
    member prefix : ::String, "prefix", required: true

    define_shape_methods
  end

  class DeleteRepositoryCreationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The details of the repository creation template that was deleted.
    member repository_creation_template : AWS::ECR::RepositoryCreationTemplate, "repositoryCreationTemplate"

    define_shape_methods
  end

  class DeleteRepositoryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository policy to delete. If you do not specify a
    # registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that is associated with the repository
    # policy to delete.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class DeleteRepositoryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON repository policy that was deleted from the repository.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  class DeleteRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository to delete. If you do not specify a registry,
    # the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to delete.
    member repository_name : ::String, "repositoryName", required: true

    # If true, deleting the repository force deletes the contents of the
    # repository. If false, the repository must be empty before attempting
    # to delete it.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class DeleteRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository that was deleted.
    member repository : AWS::ECR::Repository, "repository"

    define_shape_methods
  end

  class DeleteSigningConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSigningConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry.
    member registry_id : ::String, "registryId"

    # The registry's deleted signing configuration.
    member signing_configuration : AWS::ECR::SigningConfiguration, "signingConfiguration"

    define_shape_methods
  end

  class DeregisterPullTimeUpdateExclusionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM principal to remove from the pull time update
    # exclusion list.
    member principal_arn : ::String, "principalArn", required: true

    define_shape_methods
  end

  class DeregisterPullTimeUpdateExclusionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the IAM principal that was removed from the pull time
    # update exclusion list.
    member principal_arn : ::String, "principalArn"

    define_shape_methods
  end

  class DescribeImageReplicationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that the image is in.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    member image_id : AWS::ECR::ImageIdentifier, "imageId", required: true

    # The Amazon Web Services account ID associated with the registry. If
    # you do not specify a registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    define_shape_methods
  end

  class DescribeImageReplicationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    member image_id : AWS::ECR::ImageIdentifier, "imageId"

    # The replication status details for the images in the specified
    # repository.
    member replication_statuses : ::Array(AWS::ECR::ImageReplicationStatus), "replicationStatuses"

    define_shape_methods
  end

  class DescribeImageScanFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository in which to describe the image scan findings
    # for. If you do not specify a registry, the default registry is
    # assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The repository for the image for which to describe the scan findings.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    member image_id : AWS::ECR::ImageIdentifier, "imageId", required: true

    # The `nextToken` value returned from a previous paginated
    # `DescribeImageScanFindings` request where `maxResults` was used and
    # the results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    # The maximum number of image scan results returned by
    # `DescribeImageScanFindings` in paginated output. When this parameter
    # is used, `DescribeImageScanFindings` only returns `maxResults` results
    # in a single page along with a `nextToken` response element. The
    # remaining results of the initial request can be seen by sending
    # another `DescribeImageScanFindings` request with the returned
    # `nextToken` value. This value can be between 1 and 1000. If this
    # parameter is not used, then `DescribeImageScanFindings` returns up to
    # 100 results and a `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeImageScanFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    member image_id : AWS::ECR::ImageIdentifier, "imageId"

    # The current state of the scan.
    member image_scan_status : AWS::ECR::ImageScanStatus, "imageScanStatus"

    # The information contained in the image scan findings.
    member image_scan_findings : AWS::ECR::ImageScanFindings, "imageScanFindings"

    # The `nextToken` value to include in a future
    # `DescribeImageScanFindings` request. When the results of a
    # `DescribeImageScanFindings` request exceed `maxResults`, this value
    # can be used to retrieve the next page of results. This value is null
    # when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeImageSigningStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the image.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # An object containing identifying information for an image.
    member image_id : AWS::ECR::ImageIdentifier, "imageId", required: true

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository. If you do not specify a registry, the default
    # registry is assumed.
    member registry_id : ::String, "registryId"

    define_shape_methods
  end

  class DescribeImageSigningStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository.
    member repository_name : ::String, "repositoryName"

    # An object with identifying information for the image.
    member image_id : AWS::ECR::ImageIdentifier, "imageId"

    # The Amazon Web Services account ID associated with the registry.
    member registry_id : ::String, "registryId"

    # A list of signing statuses for the specified image. Each status
    # corresponds to a signing profile.
    member signing_statuses : ::Array(AWS::ECR::ImageSigningStatus), "signingStatuses"

    define_shape_methods
  end

  # An object representing a filter on a DescribeImages operation.
  class DescribeImagesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag status with which to filter your DescribeImages results. You
    # can filter results based on whether they are `TAGGED` or `UNTAGGED`.
    member tag_status : (AWS::ECR::TagStatus | ::String), "tagStatus", converter: AWS::ECR::Converters::TagStatus

    # The image status with which to filter your DescribeImages results.
    # Valid values are `ACTIVE`, `ARCHIVED`, and `ACTIVATING`. If not
    # specified, only images with `ACTIVE` status are returned.
    member image_status : (AWS::ECR::ImageStatusFilter | ::String), "imageStatus", converter: AWS::ECR::Converters::ImageStatusFilter

    define_shape_methods
  end

  class DescribeImagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository in which to describe images. If you do not
    # specify a registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The repository that contains the images to describe.
    member repository_name : ::String, "repositoryName", required: true

    # The list of image IDs for the requested repository.
    member image_ids : ::Array(AWS::ECR::ImageIdentifier), "imageIds"

    # The `nextToken` value returned from a previous paginated
    # `DescribeImages` request where `maxResults` was used and the results
    # exceeded the value of that parameter. Pagination continues from the
    # end of the previous results that returned the `nextToken` value. This
    # value is `null` when there are no more results to return. This option
    # cannot be used when you specify images with `imageIds`.
    member next_token : ::String, "nextToken"

    # The maximum number of repository results returned by `DescribeImages`
    # in paginated output. When this parameter is used, `DescribeImages`
    # only returns `maxResults` results in a single page along with a
    # `nextToken` response element. The remaining results of the initial
    # request can be seen by sending another `DescribeImages` request with
    # the returned `nextToken` value. This value can be between 1 and 1000.
    # If this parameter is not used, then `DescribeImages` returns up to 100
    # results and a `nextToken` value, if applicable. This option cannot be
    # used when you specify images with `imageIds`.
    member max_results : ::Int32, "maxResults"

    # The filter key and value with which to filter your `DescribeImages`
    # results.
    member filter : AWS::ECR::DescribeImagesFilter, "filter"

    define_shape_methods
  end

  class DescribeImagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of ImageDetail objects that contain data about the image.
    member image_details : ::Array(AWS::ECR::ImageDetail), "imageDetails"

    # The `nextToken` value to include in a future `DescribeImages` request.
    # When the results of a `DescribeImages` request exceed `maxResults`,
    # this value can be used to retrieve the next page of results. This
    # value is `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribePullThroughCacheRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry to
    # return the pull through cache rules for. If you do not specify a
    # registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # The Amazon ECR repository prefixes associated with the pull through
    # cache rules to return. If no repository prefix value is specified, all
    # pull through cache rules are returned.
    member ecr_repository_prefixes : ::Array(::String), "ecrRepositoryPrefixes"

    # The `nextToken` value returned from a previous paginated
    # `DescribePullThroughCacheRulesRequest` request where `maxResults` was
    # used and the results exceeded the value of that parameter. Pagination
    # continues from the end of the previous results that returned the
    # `nextToken` value. This value is null when there are no more results
    # to return.
    member next_token : ::String, "nextToken"

    # The maximum number of pull through cache rules returned by
    # `DescribePullThroughCacheRulesRequest` in paginated output. When this
    # parameter is used, `DescribePullThroughCacheRulesRequest` only returns
    # `maxResults` results in a single page along with a `nextToken`
    # response element. The remaining results of the initial request can be
    # seen by sending another `DescribePullThroughCacheRulesRequest` request
    # with the returned `nextToken` value. This value can be between 1 and
    # 1000. If this parameter is not used, then
    # `DescribePullThroughCacheRulesRequest` returns up to 100 results and a
    # `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribePullThroughCacheRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the pull through cache rules.
    member pull_through_cache_rules : ::Array(AWS::ECR::PullThroughCacheRule), "pullThroughCacheRules"

    # The `nextToken` value to include in a future
    # `DescribePullThroughCacheRulesRequest` request. When the results of a
    # `DescribePullThroughCacheRulesRequest` request exceed `maxResults`,
    # this value can be used to retrieve the next page of results. This
    # value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeRegistryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeRegistryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The replication configuration for the registry.
    member replication_configuration : AWS::ECR::ReplicationConfiguration, "replicationConfiguration"

    define_shape_methods
  end

  class DescribeReplicationBackfillResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the replication backfill to describe. If you do not specify a
    # registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The ID of the replication backfill to describe.
    member replication_backfill_id : ::String, "replicationBackfillId", required: true

    # The status used to filter the returned results. Each result has a
    # status of `COMPLETE` or `FAILED`. If you omit this parameter, results
    # with both statuses are returned.
    member result_status_filter : (AWS::ECR::ReplicationBackfillResultStatus | ::String), "resultStatusFilter", converter: AWS::ECR::Converters::ReplicationBackfillResultStatus

    # The maximum number of replication backfill results returned by
    # `DescribeReplicationBackfillResults` in paginated output. When this
    # parameter is used, `DescribeReplicationBackfillResults` only returns
    # `maxResults` results in a single page along with a `nextToken`
    # response element. The remaining results of the initial request can be
    # seen by sending another `DescribeReplicationBackfillResults` request
    # with the returned `nextToken` value. This value can be between 1 and
    # 1000. If this parameter is not used, then
    # `DescribeReplicationBackfillResults` returns up to 100 results and a
    # `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a previous paginated
    # `DescribeReplicationBackfillResults` request where `maxResults` was
    # used and the results exceeded the value of that parameter. Pagination
    # continues from the end of the previous results that returned the
    # `nextToken` value. This value is `null` when there are no more results
    # to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeReplicationBackfillResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The ID of the replication backfill.
    member replication_backfill_id : ::String, "replicationBackfillId"

    # The destination Region and registry to which the images are
    # replicated.
    member destination : AWS::ECR::ReplicationDestination, "destination"

    # The current status of the replication backfill.
    member status : (AWS::ECR::ReplicationBackfillStatus | ::String), "status", converter: AWS::ECR::Converters::ReplicationBackfillStatus

    # The failure code for a replication backfill that has failed.
    member failure_code : ::String, "failureCode"

    # The progress of the replication backfill, including the total,
    # completed, and failed replication counts. This value is `null` until
    # the replication backfill finishes preparing the set of images to
    # replicate. It is therefore `null` while the replication backfill is
    # `PREPARING`, and remains `null` if the replication backfill is stopped
    # before preparation completes.
    member progress : AWS::ECR::ReplicationBackfillProgress, "progress"

    # The per-image results for the replication backfill. Results are
    # available only after the replication backfill reaches a terminal
    # status.
    member results : ::Array(AWS::ECR::ReplicationBackfillResult), "results"

    # The date and time, in JavaScript date format, when the replication
    # backfill was started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time, in JavaScript date format, when the replication
    # backfill ended. This value is `null` while the replication backfill is
    # still in progress.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The `nextToken` value to include in a future
    # `DescribeReplicationBackfillResults` request. When the results of a
    # `DescribeReplicationBackfillResults` request exceed `maxResults`, this
    # value can be used to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repositories to be described. If you do not specify a
    # registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # A list of repositories to describe. If this parameter is omitted, then
    # all repositories in a registry are described.
    member repository_names : ::Array(::String), "repositoryNames"

    # The `nextToken` value returned from a previous paginated
    # `DescribeRepositories` request where `maxResults` was used and the
    # results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. This value is `null` when there are no more results to return.
    # This option cannot be used when you specify repositories with
    # `repositoryNames`.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of repository results returned by
    # `DescribeRepositories` in paginated output. When this parameter is
    # used, `DescribeRepositories` only returns `maxResults` results in a
    # single page along with a `nextToken` response element. The remaining
    # results of the initial request can be seen by sending another
    # `DescribeRepositories` request with the returned `nextToken` value.
    # This value can be between 1 and 1000. If this parameter is not used,
    # then `DescribeRepositories` returns up to 100 results and a
    # `nextToken` value, if applicable. This option cannot be used when you
    # specify repositories with `repositoryNames`.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of repository objects corresponding to valid repositories.
    member repositories : ::Array(AWS::ECR::Repository), "repositories"

    # The `nextToken` value to include in a future `DescribeRepositories`
    # request. When the results of a `DescribeRepositories` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. This value is `null` when there are no more results to
    # return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeRepositoryCreationTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository namespace prefixes associated with the repository
    # creation templates to describe. If this value is not specified, all
    # repository creation templates are returned.
    member prefixes : ::Array(::String), "prefixes"

    # The `nextToken` value returned from a previous paginated
    # `DescribeRepositoryCreationTemplates` request where `maxResults` was
    # used and the results exceeded the value of that parameter. Pagination
    # continues from the end of the previous results that returned the
    # `nextToken` value. This value is `null` when there are no more results
    # to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of repository results returned by
    # `DescribeRepositoryCreationTemplatesRequest` in paginated output. When
    # this parameter is used, `DescribeRepositoryCreationTemplatesRequest`
    # only returns `maxResults` results in a single page along with a
    # `nextToken` response element. The remaining results of the initial
    # request can be seen by sending another
    # `DescribeRepositoryCreationTemplatesRequest` request with the returned
    # `nextToken` value. This value can be between 1 and 1000. If this
    # parameter is not used, then
    # `DescribeRepositoryCreationTemplatesRequest` returns up to 100 results
    # and a `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeRepositoryCreationTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The details of the repository creation templates.
    member repository_creation_templates : ::Array(AWS::ECR::RepositoryCreationTemplate), "repositoryCreationTemplates"

    # The `nextToken` value to include in a future
    # `DescribeRepositoryCreationTemplates` request. When the results of a
    # `DescribeRepositoryCreationTemplates` request exceed `maxResults`,
    # this value can be used to retrieve the next page of results. This
    # value is `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct EmptyUploadExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified layer upload does not contain any layer parts.
  class EmptyUploadException < ServiceError
    json_error EmptyUploadExceptionPayload, message: message, message_key: "message"
  end

  # The encryption configuration for the repository. This determines how the
  # contents of your repository are encrypted at rest.
  #
  # By default, when no encryption configuration is set or the `AES256`
  # encryption type is used, Amazon ECR uses server-side encryption with
  # Amazon S3-managed encryption keys which encrypts your data at rest using
  # an AES256 encryption algorithm. This does not require any action on your
  # part.
  #
  # For more control over the encryption of the contents of your repository,
  # you can use server-side encryption with Key Management Service key
  # stored in Key Management Service (KMS) to encrypt your images. For more
  # information, see [Amazon ECR encryption at
  # rest](https://docs.aws.amazon.com/AmazonECR/latest/userguide/encryption-at-rest.html)
  # in the *Amazon Elastic Container Registry User Guide*.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The encryption type to use.
    #
    # If you use the `KMS` encryption type, the contents of the repository
    # will be encrypted using server-side encryption with Key Management
    # Service key stored in KMS. When you use KMS to encrypt your data, you
    # can either use the default Amazon Web Services managed KMS key for
    # Amazon ECR, or specify your own KMS key, which you already created.
    #
    # If you use the `KMS_DSSE` encryption type, the contents of the
    # repository will be encrypted with two layers of encryption using
    # server-side encryption with the KMS Management Service key stored in
    # KMS. Similar to the `KMS` encryption type, you can either use the
    # default Amazon Web Services managed KMS key for Amazon ECR, or specify
    # your own KMS key, which you've already created.
    #
    # If you use the `AES256` encryption type, Amazon ECR uses server-side
    # encryption with Amazon S3-managed encryption keys which encrypts the
    # images in the repository using an AES256 encryption algorithm.
    #
    # For more information, see [Amazon ECR encryption at
    # rest](https://docs.aws.amazon.com/AmazonECR/latest/userguide/encryption-at-rest.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    member encryption_type : (AWS::ECR::EncryptionType | ::String), "encryptionType", converter: AWS::ECR::Converters::EncryptionType, required: true

    # If you use the `KMS` encryption type, specify the KMS key to use for
    # encryption. The alias, key ID, or full ARN of the KMS key can be
    # specified. The key must exist in the same Region as the repository. If
    # no key is specified, the default Amazon Web Services managed KMS key
    # for Amazon ECR will be used.
    member kms_key : ::String, "kmsKey"

    define_shape_methods
  end

  # The encryption configuration to associate with the repository creation
  # template.
  class EncryptionConfigurationForRepositoryCreationTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The encryption type to use.
    #
    # If you use the `KMS` encryption type, the contents of the repository
    # will be encrypted using server-side encryption with Key Management
    # Service key stored in KMS. When you use KMS to encrypt your data, you
    # can either use the default Amazon Web Services managed KMS key for
    # Amazon ECR, or specify your own KMS key, which you already created.
    # For more information, see [Protecting data using server-side
    # encryption with an KMS key stored in Key Management Service
    # (SSE-KMS)](https://docs.aws.amazon.com/AmazonS3/latest/dev/UsingKMSEncryption.html)
    # in the *Amazon Simple Storage Service Console Developer Guide*.
    #
    # If you use the `AES256` encryption type, Amazon ECR uses server-side
    # encryption with Amazon S3-managed encryption keys which encrypts the
    # images in the repository using an AES256 encryption algorithm. For
    # more information, see [Protecting data using server-side encryption
    # with Amazon S3-managed encryption keys
    # (SSE-S3)](https://docs.aws.amazon.com/AmazonS3/latest/dev/UsingServerSideEncryption.html)
    # in the *Amazon Simple Storage Service Console Developer Guide*.
    member encryption_type : (AWS::ECR::EncryptionType | ::String), "encryptionType", converter: AWS::ECR::Converters::EncryptionType, required: true

    # If you use the `KMS` encryption type, specify the KMS key to use for
    # encryption. The full ARN of the KMS key must be specified. The key
    # must exist in the same Region as the repository. If no key is
    # specified, the default Amazon Web Services managed KMS key for Amazon
    # ECR will be used.
    member kms_key : ::String, "kmsKey"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::EncryptionType, EncryptionType,
    {Aes256, "AES256", ""},
    {Kms, "KMS", ""},
    {KmsDsse, "KMS_DSSE", ""},
  )

  # The details of an enhanced image scan. This is returned when enhanced
  # scanning is enabled for your private registry.
  class EnhancedImageScanFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the image.
    member aws_account_id : ::String, "awsAccountId"

    # The description of the finding.
    member description : ::String, "description"

    # The Amazon Resource Number (ARN) of the finding.
    member finding_arn : ::String, "findingArn"

    # The date and time that the finding was first observed.
    member first_observed_at : ::Time, "firstObservedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the finding was last observed.
    member last_observed_at : ::Time, "lastObservedAt", converter: AWS::JSON::EpochSecondsConverter

    # An object that contains the details of a package vulnerability
    # finding.
    member package_vulnerability_details : AWS::ECR::PackageVulnerabilityDetails, "packageVulnerabilityDetails"

    # An object that contains the details about how to remediate a finding.
    member remediation : AWS::ECR::Remediation, "remediation"

    # Contains information on the resources involved in a finding.
    member resources : ::Array(AWS::ECR::Resource), "resources"

    # The Amazon Inspector score given to the finding.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter

    # An object that contains details of the Amazon Inspector score.
    member score_details : AWS::ECR::ScoreDetails, "scoreDetails"

    # The severity of the finding.
    member severity : ::String, "severity"

    # The status of the finding.
    member status : ::String, "status"

    # The title of the finding.
    member title : ::String, "title"

    # The type of the finding.
    member type_ : ::String, "type"

    # The date and time the finding was last updated at.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Details on whether a fix is available through a version update. This
    # value can be `YES`, `NO`, or `PARTIAL`. A `PARTIAL` fix means that
    # some, but not all, of the packages identified in the finding have
    # fixes available through updated versions.
    member fix_available : ::String, "fixAvailable"

    # If a finding discovered in your environment has an exploit available.
    member exploit_available : ::String, "exploitAvailable"

    define_shape_methods
  end

  struct ExclusionAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified pull time update exclusion already exists for the
  # registry.
  class ExclusionAlreadyExistsException < ServiceError
    json_error ExclusionAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct ExclusionNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified pull time update exclusion was not found.
  class ExclusionNotFoundException < ServiceError
    json_error ExclusionNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::FindingSeverity, FindingSeverity,
    {Informational, "INFORMATIONAL", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Critical, "CRITICAL", ""},
    {Undefined, "UNDEFINED", ""},
  )

  class GetAccountSettingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the account setting, such as `BASIC_SCAN_TYPE_VERSION`,
    # `REGISTRY_POLICY_SCOPE`, or `BLOB_MOUNTING`.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetAccountSettingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieves the name of the account setting.
    member name : ::String, "name"

    # The setting value for the setting name. Valid value for basic scan
    # type: `AWS_NATIVE`. Valid values for registry policy scope: `V2`.
    # Valid values for blob mounting: `ENABLED` or `DISABLED`.
    member value : ::String, "value"

    define_shape_methods
  end

  class GetAuthorizationTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** This field is deprecated. The returned authorization
    # token can be used to access any Amazon ECR registry that the IAM
    # principal has access to, specifying a registry ID doesn't change the
    # permissions scope of the authorization token.
    #
    # A list of Amazon Web Services account IDs that are associated with the
    # registries for which to get AuthorizationData objects. If you do not
    # specify a registry, the default registry is assumed.
    member registry_ids : ::Array(::String), "registryIds"

    define_shape_methods
  end

  class GetAuthorizationTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of authorization token data objects that correspond to the
    # `registryIds` values in the request.
    #
    # **Note:**
    #
    # The size of the authorization token returned by Amazon ECR is not
    # fixed. We recommend that you don't make assumptions about the maximum
    # size.
    member authorization_data : ::Array(AWS::ECR::AuthorizationData), "authorizationData"

    define_shape_methods
  end

  class GetDownloadUrlForLayerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the image layer to download. If you do not specify a
    # registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that is associated with the image layer to
    # download.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The digest of the image layer to download.
    member layer_digest : ::String, "layerDigest", required: true

    define_shape_methods
  end

  class GetDownloadUrlForLayerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pre-signed Amazon S3 download URL for the requested layer.
    member download_url : ::String, "downloadUrl"

    # The digest of the image layer to download.
    member layer_digest : ::String, "layerDigest"

    define_shape_methods
  end

  class GetLifecyclePolicyPreviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository. If you do not specify a registry, the default
    # registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository.
    member repository_name : ::String, "repositoryName", required: true

    # The list of imageIDs to be included.
    member image_ids : ::Array(AWS::ECR::ImageIdentifier), "imageIds"

    # The `nextToken` value returned from a previous paginated
    # `GetLifecyclePolicyPreviewRequest` request where `maxResults` was used
    # and the  results exceeded the value of that parameter. Pagination
    # continues from the end of the  previous results that returned the
    # `nextToken` value. This value is  `null` when there are no more
    # results to return. This option cannot be used when you specify images
    # with `imageIds`.
    member next_token : ::String, "nextToken"

    # The maximum number of repository results returned by
    # `GetLifecyclePolicyPreviewRequest` in  paginated output. When this
    # parameter is used, `GetLifecyclePolicyPreviewRequest` only returns
    # `maxResults` results in a single page along with a `nextToken`
    # response element. The remaining results of the initial request can be
    # seen by sending  another `GetLifecyclePolicyPreviewRequest` request
    # with the returned `nextToken`  value. This value can be between 1
    # and 100. If this  parameter is not used, then
    # `GetLifecyclePolicyPreviewRequest` returns up to 100 results and a
    # `nextToken` value, if  applicable. This option cannot be used when
    # you specify images with `imageIds`.
    member max_results : ::Int32, "maxResults"

    # An optional parameter that filters results based on image tag status
    # and all tags, if tagged.
    member filter : AWS::ECR::LifecyclePolicyPreviewFilter, "filter"

    define_shape_methods
  end

  class GetLifecyclePolicyPreviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON lifecycle policy text.
    member lifecycle_policy_text : ::String, "lifecyclePolicyText"

    # The status of the lifecycle policy preview request.
    member status : (AWS::ECR::LifecyclePolicyPreviewStatus | ::String), "status", converter: AWS::ECR::Converters::LifecyclePolicyPreviewStatus

    # The `nextToken` value to include in a future
    # `GetLifecyclePolicyPreview` request. When the results of a
    # `GetLifecyclePolicyPreview` request exceed `maxResults`, this value
    # can be used to retrieve the next page of results. This value is `null`
    # when there are no more results to return.
    member next_token : ::String, "nextToken"

    # The results of the lifecycle policy preview request.
    member preview_results : ::Array(AWS::ECR::LifecyclePolicyPreviewResult), "previewResults"

    # The list of images that is returned as a result of the action.
    member summary : AWS::ECR::LifecyclePolicyPreviewSummary, "summary"

    define_shape_methods
  end

  class GetLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository. If you do not specify a registry, the default
    # registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class GetLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON lifecycle policy text.
    member lifecycle_policy_text : ::String, "lifecyclePolicyText"

    # The time stamp of the last time that the lifecycle policy was run.
    member last_evaluated_at : ::Time, "lastEvaluatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetRegistryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetRegistryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The JSON text of the permissions policy for a registry.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  class GetRegistryScanningConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetRegistryScanningConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The scanning configuration for the registry.
    member scanning_configuration : AWS::ECR::RegistryScanningConfiguration, "scanningConfiguration"

    define_shape_methods
  end

  class GetRepositoryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository. If you do not specify a registry, the default
    # registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository with the policy to retrieve.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class GetRepositoryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON repository policy text associated with the repository.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  class GetSigningConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetSigningConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry.
    member registry_id : ::String, "registryId"

    # The registry's signing configuration.
    member signing_configuration : AWS::ECR::SigningConfiguration, "signingConfiguration"

    define_shape_methods
  end

  # An object representing an Amazon ECR image.
  class Image
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry
    # containing the image.
    member registry_id : ::String, "registryId"

    # The name of the repository associated with the image.
    member repository_name : ::String, "repositoryName"

    # An object containing the image tag and image digest associated with an
    # image.
    member image_id : AWS::ECR::ImageIdentifier, "imageId"

    # The image manifest associated with the image.
    member image_manifest : ::String, "imageManifest"

    # The manifest media type of the image.
    member image_manifest_media_type : ::String, "imageManifestMediaType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::ImageActionType, ImageActionType,
    {Expire, "EXPIRE", ""},
    {Transition, "TRANSITION", ""},
  )

  struct ImageAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified image has already been pushed, and there were no changes
  # to the manifest or image tag after the last push.
  class ImageAlreadyExistsException < ServiceError
    json_error ImageAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct ImageArchivedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified image is archived and cannot be scanned.
  class ImageArchivedException < ServiceError
    json_error ImageArchivedExceptionPayload, message: message, message_key: "message"
  end

  # An object that describes an image returned by a DescribeImages
  # operation.
  class ImageDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry to
    # which this image belongs.
    member registry_id : ::String, "registryId"

    # The name of the repository to which this image belongs.
    member repository_name : ::String, "repositoryName"

    # The `sha256` digest of the image manifest.
    member image_digest : ::String, "imageDigest"

    # The list of tags associated with this image.
    member image_tags : ::Array(::String), "imageTags"

    # The size, in bytes, of the image in the repository.
    #
    # If the image is a manifest list, this will be the max size of all
    # manifests in the list.
    #
    # **Note:**
    #
    # Starting with Docker version 1.9, the Docker client compresses image
    # layers before pushing them to a V2 Docker registry. The output of the
    # `docker images` command shows the uncompressed image size. Therefore,
    # Docker might return a larger image than the image shown in the Amazon
    # Web Services Management Console.
    member image_size_in_bytes : ::Int64, "imageSizeInBytes"

    # The date and time, expressed in standard JavaScript date format, at
    # which the current image was pushed to the repository.
    member image_pushed_at : ::Time, "imagePushedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current state of the scan.
    member image_scan_status : AWS::ECR::ImageScanStatus, "imageScanStatus"

    # A summary of the last completed image scan.
    member image_scan_findings_summary : AWS::ECR::ImageScanFindingsSummary, "imageScanFindingsSummary"

    # The media type of the image manifest.
    member image_manifest_media_type : ::String, "imageManifestMediaType"

    # The artifact media type of the image.
    member artifact_media_type : ::String, "artifactMediaType"

    # The date and time, expressed in standard JavaScript date format, when
    # Amazon ECR recorded the last image pull.
    #
    # **Note:**
    #
    # Amazon ECR refreshes the last image pull timestamp at least once every
    # 24 hours. For example, if you pull an image once a day then the
    # `lastRecordedPullTime` timestamp will indicate the exact time that the
    # image was last pulled. However, if you pull an image once an hour,
    # because Amazon ECR refreshes the `lastRecordedPullTime` timestamp at
    # least once every 24 hours, the result may not be the exact time that
    # the image was last pulled.
    member last_recorded_pull_time : ::Time, "lastRecordedPullTime", converter: AWS::JSON::EpochSecondsConverter

    # The digest of the subject manifest for images that are referrers.
    member subject_manifest_digest : ::String, "subjectManifestDigest"

    # The current status of the image.
    member image_status : (AWS::ECR::ImageStatus | ::String), "imageStatus", converter: AWS::ECR::Converters::ImageStatus

    # The date and time, expressed in standard JavaScript date format, when
    # the image was last transitioned to Amazon ECR archive.
    member last_archived_at : ::Time, "lastArchivedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time, expressed in standard JavaScript date format, when
    # the image was last restored from Amazon ECR archive to Amazon ECR
    # standard.
    member last_activated_at : ::Time, "lastActivatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ImageDigestDoesNotMatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified image digest does not match the digest that Amazon ECR
  # calculated for the image.
  class ImageDigestDoesNotMatchException < ServiceError
    json_error ImageDigestDoesNotMatchExceptionPayload, message: message, message_key: "message"
  end

  # An object representing an Amazon ECR image failure.
  class ImageFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The image ID associated with the failure.
    member image_id : AWS::ECR::ImageIdentifier, "imageId"

    # The code associated with the failure.
    member failure_code : (AWS::ECR::ImageFailureCode | ::String), "failureCode", converter: AWS::ECR::Converters::ImageFailureCode

    # The reason for the failure.
    member failure_reason : ::String, "failureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::ImageFailureCode, ImageFailureCode,
    {InvalidImageDigest, "InvalidImageDigest", ""},
    {InvalidImageTag, "InvalidImageTag", ""},
    {ImageTagDoesNotMatchDigest, "ImageTagDoesNotMatchDigest", ""},
    {ImageNotFound, "ImageNotFound", ""},
    {MissingDigestAndTag, "MissingDigestAndTag", ""},
    {ImageReferencedByManifestList, "ImageReferencedByManifestList", ""},
    {KmsError, "KmsError", ""},
    {UpstreamAccessDenied, "UpstreamAccessDenied", ""},
    {UpstreamTooManyRequests, "UpstreamTooManyRequests", ""},
    {UpstreamUnavailable, "UpstreamUnavailable", ""},
    {ImageInaccessible, "ImageInaccessible", ""},
  )

  # An object with identifying information for an image in an Amazon ECR
  # repository.
  class ImageIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `sha256` digest of the image manifest.
    member image_digest : ::String, "imageDigest"

    # The tag used for the image.
    member image_tag : ::String, "imageTag"

    define_shape_methods
  end

  struct ImageNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The image requested does not exist in the specified repository.
  class ImageNotFoundException < ServiceError
    json_error ImageNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An object representing an artifact associated with a subject image.
  class ImageReferrer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The digest of the artifact manifest.
    member digest : ::String, "digest", required: true

    # **Required.**
    # The media type of the artifact manifest.
    member media_type : ::String, "mediaType", required: true

    # **Required.**
    # The size, in bytes, of the artifact.
    member size : ::Int64, "size", required: true

    # A string identifying the type of artifact.
    member artifact_type : ::String, "artifactType"

    # A map of annotations associated with the artifact.
    member annotations : ::Hash(::String, ::String), "annotations"

    # The status of the artifact. Valid values are `ACTIVE`, `ARCHIVED`, or
    # `ACTIVATING`.
    member artifact_status : (AWS::ECR::ArtifactStatus | ::String), "artifactStatus", converter: AWS::ECR::Converters::ArtifactStatus

    define_shape_methods
  end

  # The status of the replication process for an image.
  class ImageReplicationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The destination Region for the image replication.
    member region : ::String, "region"

    # The Amazon Web Services account ID associated with the registry to
    # which the image belongs.
    member registry_id : ::String, "registryId"

    # The image replication status.
    member status : (AWS::ECR::ReplicationStatus | ::String), "status", converter: AWS::ECR::Converters::ReplicationStatus

    # The failure code for a replication that has failed.
    member failure_code : ::String, "failureCode"

    define_shape_methods
  end

  # Contains information about an image scan finding.
  class ImageScanFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name associated with the finding, usually a CVE number.
    member name : ::String, "name"

    # The description of the finding.
    member description : ::String, "description"

    # A link containing additional details about the security vulnerability.
    member uri : ::String, "uri"

    # The finding severity.
    member severity : (AWS::ECR::FindingSeverity | ::String), "severity", converter: AWS::ECR::Converters::FindingSeverity

    # A collection of attributes of the host from which the finding is
    # generated.
    member attributes : ::Array(AWS::ECR::Attribute), "attributes"

    define_shape_methods
  end

  # The details of an image scan.
  class ImageScanFindings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time of the last completed image scan.
    member image_scan_completed_at : ::Time, "imageScanCompletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the vulnerability data was last scanned.
    member vulnerability_source_updated_at : ::Time, "vulnerabilitySourceUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The image vulnerability counts, sorted by severity.
    member finding_severity_counts : ::Hash((AWS::ECR::FindingSeverity | ::String), ::Int32), "findingSeverityCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ECR::FindingSeverity, AWS::JSON::IdentityConverter(::Int32))

    # The findings from the image scan.
    member findings : ::Array(AWS::ECR::ImageScanFinding), "findings"

    # Details about the enhanced scan findings from Amazon Inspector.
    member enhanced_findings : ::Array(AWS::ECR::EnhancedImageScanFinding), "enhancedFindings"

    define_shape_methods
  end

  # A summary of the last completed image scan.
  class ImageScanFindingsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time of the last completed image scan.
    member image_scan_completed_at : ::Time, "imageScanCompletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the vulnerability data was last scanned.
    member vulnerability_source_updated_at : ::Time, "vulnerabilitySourceUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The image vulnerability counts, sorted by severity.
    member finding_severity_counts : ::Hash((AWS::ECR::FindingSeverity | ::String), ::Int32), "findingSeverityCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ECR::FindingSeverity, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  # The current status of an image scan.
  class ImageScanStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of an image scan.
    member status : (AWS::ECR::ScanStatus | ::String), "status", converter: AWS::ECR::Converters::ScanStatus

    # The description of the image scan status.
    member description : ::String, "description"

    define_shape_methods
  end

  # The image scanning configuration for a repository.
  class ImageScanningConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The setting that determines whether images are scanned after being
    # pushed to a repository. If set to `true`, images will be scanned after
    # being pushed. If this parameter is not specified, it will default to
    # `false` and images will not be scanned unless a scan is manually
    # started with the
    # [API_StartImageScan](https://docs.aws.amazon.com/AmazonECR/latest/APIReference/API_StartImageScan.html)
    # API.
    member scan_on_push : ::Bool, "scanOnPush", default: false

    define_shape_methods
  end

  # The signing status for an image. Each status corresponds to a signing
  # profile.
  class ImageSigningStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Amazon Web Services Signer signing profile used to sign
    # the image.
    member signing_profile_arn : ::String, "signingProfileArn"

    # The failure code, which is only present if `status` is `FAILED`.
    member failure_code : ::String, "failureCode"

    # A description of why signing the image failed. This field is only
    # present if `status` is `FAILED`.
    member failure_reason : ::String, "failureReason"

    # The image's signing status. Possible values are:
    #
    # - `IN_PROGRESS` - Signing is currently in progress.
    # - `COMPLETE` - The signature was successfully generated.
    # - `FAILED` - Signing failed. See `failureCode` and `failureReason` for
    #   details.
    member status : (AWS::ECR::SigningStatus | ::String), "status", converter: AWS::ECR::Converters::SigningStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::ImageStatus, ImageStatus,
    {Active, "ACTIVE", ""},
    {Archived, "ARCHIVED", ""},
    {Activating, "ACTIVATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECR::ImageStatusFilter, ImageStatusFilter,
    {Active, "ACTIVE", ""},
    {Archived, "ARCHIVED", ""},
    {Activating, "ACTIVATING", ""},
    {Any, "ANY", ""},
  )

  struct ImageStorageClassUpdateNotSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested image storage class update is not supported.
  class ImageStorageClassUpdateNotSupportedException < ServiceError
    json_error ImageStorageClassUpdateNotSupportedExceptionPayload, message: message, message_key: "message"
  end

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

  ::AWS::Core.define_aws_enum(::AWS::ECR::ImageTagMutability, ImageTagMutability,
    {Mutable, "MUTABLE", ""},
    {Immutable, "IMMUTABLE", ""},
    {ImmutableWithExclusion, "IMMUTABLE_WITH_EXCLUSION", ""},
    {MutableWithExclusion, "MUTABLE_WITH_EXCLUSION", ""},
  )

  # A filter that specifies which image tags should be excluded from the
  # repository's image tag mutability setting.
  class ImageTagMutabilityExclusionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of filter to apply for excluding image tags from mutability
    # settings.
    member filter_type : (AWS::ECR::ImageTagMutabilityExclusionFilterType | ::String), "filterType", converter: AWS::ECR::Converters::ImageTagMutabilityExclusionFilterType, required: true

    # **Required.**
    # The filter value used to match image tags for exclusion from
    # mutability settings.
    member filter : ::String, "filter", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::ImageTagMutabilityExclusionFilterType, ImageTagMutabilityExclusionFilterType,
    {Wildcard, "WILDCARD", ""},
  )

  class InitiateLayerUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry to
    # which you intend to upload layers. If you do not specify a registry,
    # the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to which you intend to upload layers.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class InitiateLayerUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The upload ID for the layer upload. This parameter is passed to
    # further UploadLayerPart and CompleteLayerUpload operations.
    member upload_id : ::String, "uploadId"

    # The size, in bytes, that Amazon ECR expects future layer part uploads
    # to be.
    member part_size : ::Int64, "partSize"

    define_shape_methods
  end

  struct InvalidLayerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The layer digest calculation performed by Amazon ECR upon receipt of the
  # image layer does not match the digest specified.
  class InvalidLayerException < ServiceError
    json_error InvalidLayerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidLayerPartExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the exception.
    member registry_id : ::String, "registryId"

    # The repository name associated with the exception.
    member repository_name : ::String, "repositoryName"

    # The upload ID associated with the exception.
    member upload_id : ::String, "uploadId"

    # The last valid byte received from the layer part upload that is
    # associated with the exception.
    member last_valid_byte_received : ::Int64, "lastValidByteReceived"

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The layer part size is not valid, or the first byte specified is not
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

    member message : ::String, "message"

    define_shape_methods
  end

  # An invalid parameter has been specified. Tag keys can have a maximum
  # character length of 128 characters, and tag values can have a maximum
  # length of 256 characters.
  class InvalidTagParameterException < ServiceError
    json_error InvalidTagParameterExceptionPayload, message: message, message_key: "message"
  end

  struct KmsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The error code returned by KMS.
    member kms_error : ::String, "kmsError"

    define_shape_methods
  end

  # The operation failed due to a KMS exception.
  class KmsException < ServiceError
    json_error KmsExceptionPayload, message: message, message_key: "message"
  end

  # An object representing an Amazon ECR image layer.
  class Layer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `sha256` digest of the image layer.
    member layer_digest : ::String, "layerDigest"

    # The availability status of the image layer.
    member layer_availability : (AWS::ECR::LayerAvailability | ::String), "layerAvailability", converter: AWS::ECR::Converters::LayerAvailability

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

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The image layer already exists in the associated repository.
  class LayerAlreadyExistsException < ServiceError
    json_error LayerAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::LayerAvailability, LayerAvailability,
    {Available, "AVAILABLE", ""},
    {Unavailable, "UNAVAILABLE", ""},
    {Archived, "ARCHIVED", ""},
  )

  # An object representing an Amazon ECR image layer failure.
  class LayerFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The layer digest associated with the failure.
    member layer_digest : ::String, "layerDigest"

    # The failure code associated with the failure.
    member failure_code : (AWS::ECR::LayerFailureCode | ::String), "failureCode", converter: AWS::ECR::Converters::LayerFailureCode

    # The reason for the failure.
    member failure_reason : ::String, "failureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::LayerFailureCode, LayerFailureCode,
    {InvalidLayerDigest, "InvalidLayerDigest", ""},
    {MissingLayerDigest, "MissingLayerDigest", ""},
  )

  struct LayerInaccessibleExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified layer is not available because it is not associated with
  # an image. Unassociated image layers may be cleaned up at any time.
  class LayerInaccessibleException < ServiceError
    json_error LayerInaccessibleExceptionPayload, message: message, message_key: "message"
  end

  struct LayerPartTooSmallExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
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

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified layers could not be found, or the specified layer is not
  # valid for this repository.
  class LayersNotFoundException < ServiceError
    json_error LayersNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct LifecyclePolicyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The lifecycle policy could not be found, and no policy is set to the
  # repository.
  class LifecyclePolicyNotFoundException < ServiceError
    json_error LifecyclePolicyNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The filter for the lifecycle policy preview.
  class LifecyclePolicyPreviewFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag status of the image.
    member tag_status : (AWS::ECR::TagStatus | ::String), "tagStatus", converter: AWS::ECR::Converters::TagStatus

    define_shape_methods
  end

  struct LifecyclePolicyPreviewInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The previous lifecycle policy preview request has not completed. Wait
  # and try again.
  class LifecyclePolicyPreviewInProgressException < ServiceError
    json_error LifecyclePolicyPreviewInProgressExceptionPayload, message: message, message_key: "message"
  end

  struct LifecyclePolicyPreviewNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There is no dry run for this repository.
  class LifecyclePolicyPreviewNotFoundException < ServiceError
    json_error LifecyclePolicyPreviewNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The result of the lifecycle policy preview.
  class LifecyclePolicyPreviewResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags associated with this image.
    member image_tags : ::Array(::String), "imageTags"

    # The `sha256` digest of the image manifest.
    member image_digest : ::String, "imageDigest"

    # The date and time, expressed in standard JavaScript date format, at
    # which the current image was pushed to the repository.
    member image_pushed_at : ::Time, "imagePushedAt", converter: AWS::JSON::EpochSecondsConverter

    # The type of action to be taken.
    member action : AWS::ECR::LifecyclePolicyRuleAction, "action"

    # The priority of the applied rule.
    member applied_rule_priority : ::Int32, "appliedRulePriority"

    # The storage class of the image.
    member storage_class : (AWS::ECR::LifecyclePolicyStorageClass | ::String), "storageClass", converter: AWS::ECR::Converters::LifecyclePolicyStorageClass

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::LifecyclePolicyPreviewStatus, LifecyclePolicyPreviewStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Expired, "EXPIRED", ""},
    {Failed, "FAILED", ""},
  )

  # The summary of the lifecycle policy preview request.
  class LifecyclePolicyPreviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of expiring images.
    member expiring_image_total_count : ::Int32, "expiringImageTotalCount"

    # The total count of images that will be transitioned to each storage
    # class. This field is only present if at least one image will be
    # transitoned in the summary.
    member transitioning_image_total_counts : ::Array(AWS::ECR::TransitioningImageTotalCount), "transitioningImageTotalCounts"

    define_shape_methods
  end

  # The type of action to be taken.
  class LifecyclePolicyRuleAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of action to be taken.
    member type_ : (AWS::ECR::ImageActionType | ::String), "type", converter: AWS::ECR::Converters::ImageActionType

    # The target storage class for the action. This is only present when the
    # `type` is `TRANSITION.`
    member target_storage_class : (AWS::ECR::LifecyclePolicyTargetStorageClass | ::String), "targetStorageClass", converter: AWS::ECR::Converters::LifecyclePolicyTargetStorageClass

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::LifecyclePolicyStorageClass, LifecyclePolicyStorageClass,
    {Archive, "ARCHIVE", ""},
    {Standard, "STANDARD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECR::LifecyclePolicyTargetStorageClass, LifecyclePolicyTargetStorageClass,
    {Archive, "ARCHIVE", ""},
  )

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation did not succeed because it would have exceeded a service
  # limit for your account. For more information, see [Amazon ECR service
  # quotas](https://docs.aws.amazon.com/AmazonECR/latest/userguide/service-quotas.html)
  # in the Amazon Elastic Container Registry User Guide.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # An object representing a filter on a ListImageReferrers operation.
  class ListImageReferrersFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The artifact types with which to filter your ListImageReferrers
    # results.
    member artifact_types : ::Array(::String), "artifactTypes"

    # The artifact status with which to filter your ListImageReferrers
    # results. Valid values are `ACTIVE`, `ARCHIVED`, `ACTIVATING`, or
    # `ANY`. If not specified, only artifacts with `ACTIVE` status are
    # returned.
    member artifact_status : (AWS::ECR::ArtifactStatusFilter | ::String), "artifactStatus", converter: AWS::ECR::Converters::ArtifactStatusFilter

    define_shape_methods
  end

  class ListImageReferrersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository in which to list image referrers. If you do
    # not specify a registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that contains the subject image.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # An object containing the image digest of the subject image for which
    # to retrieve associated artifacts.
    member subject_id : AWS::ECR::SubjectIdentifier, "subjectId", required: true

    # The filter key and value with which to filter your
    # `ListImageReferrers` results. If no filter is specified, only
    # artifacts with `ACTIVE` status are returned.
    member filter : AWS::ECR::ListImageReferrersFilter, "filter"

    # The `nextToken` value returned from a previous paginated
    # `ListImageReferrers` request where `maxResults` was used and the
    # results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. This value is `null` when there are no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of image referrer results returned by
    # `ListImageReferrers` in paginated output. When this parameter is used,
    # `ListImageReferrers` only returns `maxResults` results in a single
    # page along with a `nextToken` response element. The remaining results
    # of the initial request can be seen by sending another
    # `ListImageReferrers` request with the returned `nextToken` value. This
    # value can be between 1 and 50. If this parameter is not used, then
    # `ListImageReferrers` returns up to 20 results and a `nextToken` value,
    # if applicable.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListImageReferrersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of artifacts associated with the subject image.
    member referrers : ::Array(AWS::ECR::ImageReferrer), "referrers"

    # The `nextToken` value to include in a future `ListImageReferrers`
    # request. When the results of a `ListImageReferrers` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. This value is `null` when there are no more results to
    # return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # An object representing a filter on a ListImages operation.
  class ListImagesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag status with which to filter your ListImages results.
    member tag_status : (AWS::ECR::TagStatus | ::String), "tagStatus", converter: AWS::ECR::Converters::TagStatus

    # The image status with which to filter your ListImages results. Valid
    # values are `ACTIVE`, `ARCHIVED`, and `ACTIVATING`. If not specified,
    # only images with `ACTIVE` status are returned.
    member image_status : (AWS::ECR::ImageStatusFilter | ::String), "imageStatus", converter: AWS::ECR::Converters::ImageStatusFilter

    define_shape_methods
  end

  class ListImagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository in which to list images. If you do not specify
    # a registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The repository with image IDs to be listed.
    member repository_name : ::String, "repositoryName", required: true

    # The `nextToken` value returned from a previous paginated `ListImages`
    # request where `maxResults` was used and the results exceeded the value
    # of that parameter. Pagination continues from the end of the previous
    # results that returned the `nextToken` value. This value is `null` when
    # there are no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    # The maximum number of image results returned by `ListImages` in
    # paginated output. When this parameter is used, `ListImages` only
    # returns `maxResults` results in a single page along with a `nextToken`
    # response element. The remaining results of the initial request can be
    # seen by sending another `ListImages` request with the returned
    # `nextToken` value. This value can be between 1 and 1000. If this
    # parameter is not used, then `ListImages` returns up to 100 results and
    # a `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    # The filter key and value with which to filter your `ListImages`
    # results.
    member filter : AWS::ECR::ListImagesFilter, "filter"

    define_shape_methods
  end

  class ListImagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of image IDs for the requested repository.
    member image_ids : ::Array(AWS::ECR::ImageIdentifier), "imageIds"

    # The `nextToken` value to include in a future `ListImages` request.
    # When the results of a `ListImages` request exceed `maxResults`, this
    # value can be used to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPullTimeUpdateExclusionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of pull time update exclusion results returned by
    # `ListPullTimeUpdateExclusions` in paginated output. When this
    # parameter is used, `ListPullTimeUpdateExclusions` only returns
    # `maxResults` results in a single page along with a `nextToken`
    # response element. The remaining results of the initial request can be
    # seen by sending another `ListPullTimeUpdateExclusions` request with
    # the returned `nextToken` value. This value can be between 1 and 1000.
    # If this parameter is not used, then `ListPullTimeUpdateExclusions`
    # returns up to 100 results and a `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a previous paginated
    # `ListPullTimeUpdateExclusions` request where `maxResults` was used and
    # the results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. This value is `null` when there are no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPullTimeUpdateExclusionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of IAM principal ARNs that are excluded from having their
    # image pull times recorded.
    member pull_time_update_exclusions : ::Array(::String), "pullTimeUpdateExclusions"

    # The `nextToken` value to include in a future
    # `ListPullTimeUpdateExclusions` request. When the results of a
    # `ListPullTimeUpdateExclusions` request exceed `maxResults`, this value
    # can be used to retrieve the next page of results. This value is `null`
    # when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReplicationBackfillsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry for
    # which to list replication backfills. If you do not specify a registry,
    # the default registry is assumed.
    member registry_id : ::String, "registryId"

    # The maximum number of replication backfill results returned by
    # `ListReplicationBackfills` in paginated output. When this parameter is
    # used, `ListReplicationBackfills` only returns `maxResults` results in
    # a single page along with a `nextToken` response element. The remaining
    # results of the initial request can be seen by sending another
    # `ListReplicationBackfills` request with the returned `nextToken`
    # value. This value can be between 1 and 50. If this parameter is not
    # used, then `ListReplicationBackfills` returns up to 25 results and a
    # `nextToken` value, if applicable.
    member max_results : ::Int32, "maxResults"

    # The `nextToken` value returned from a previous paginated
    # `ListReplicationBackfills` request where `maxResults` was used and the
    # results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value. This value is `null` when there are no more results to return.
    #
    # **Note:**
    #
    # This token should be treated as an opaque identifier that is only used
    # to retrieve the next items in a list and not for other programmatic
    # purposes.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReplicationBackfillsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # A list of the replication backfills for the registry.
    member backfills : ::Array(AWS::ECR::ReplicationBackfillSummary), "backfills"

    # The `nextToken` value to include in a future
    # `ListReplicationBackfills` request. When the results of a
    # `ListReplicationBackfills` request exceed `maxResults`, this value can
    # be used to retrieve the next page of results. This value is `null`
    # when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource for which
    # to list the tags. Currently, the only supported resource is an Amazon
    # ECR repository.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Array(AWS::ECR::Tag), "tags"

    define_shape_methods
  end

  # Information about a package vulnerability finding.
  class PackageVulnerabilityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the CVSS score of a finding.
    member cvss : ::Array(AWS::ECR::CvssScore), "cvss"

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
    member vulnerable_packages : ::Array(AWS::ECR::VulnerablePackage), "vulnerablePackages"

    define_shape_methods
  end

  # The details of a pull through cache rule.
  class PullThroughCacheRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon ECR repository prefix associated with the pull through
    # cache rule.
    member ecr_repository_prefix : ::String, "ecrRepositoryPrefix"

    # The upstream registry URL associated with the pull through cache rule.
    member upstream_registry_url : ::String, "upstreamRegistryUrl"

    # The date and time the pull through cache was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services account ID associated with the registry the
    # pull through cache rule is associated with.
    member registry_id : ::String, "registryId"

    # The ARN of the Secrets Manager secret associated with the pull through
    # cache rule.
    member credential_arn : ::String, "credentialArn"

    # The ARN of the IAM role associated with the pull through cache rule.
    member custom_role_arn : ::String, "customRoleArn"

    # The ARN of the IAM role that Amazon ECR assumes to authenticate to the
    # Amazon ECR Public Premium upstream registry.
    member upstream_role_arn : ::String, "upstreamRoleArn"

    # The upstream repository prefix associated with the pull through cache
    # rule.
    member upstream_repository_prefix : ::String, "upstreamRepositoryPrefix"

    # The name of the upstream source registry associated with the pull
    # through cache rule.
    member upstream_registry : (AWS::ECR::UpstreamRegistry | ::String), "upstreamRegistry", converter: AWS::ECR::Converters::UpstreamRegistry

    # The date and time, in JavaScript date format, when the pull through
    # cache rule was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct PullThroughCacheRuleAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A pull through cache rule with these settings already exists for the
  # private registry.
  class PullThroughCacheRuleAlreadyExistsException < ServiceError
    json_error PullThroughCacheRuleAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct PullThroughCacheRuleNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The pull through cache rule was not found. Specify a valid pull through
  # cache rule and try again.
  class PullThroughCacheRuleNotFoundException < ServiceError
    json_error PullThroughCacheRuleNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class PutAccountSettingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the account setting, such as `BASIC_SCAN_TYPE_VERSION`,
    # `REGISTRY_POLICY_SCOPE`, or `BLOB_MOUNTING`.
    member name : ::String, "name", required: true

    # **Required.**
    # Setting value that is specified. Valid value for basic scan type:
    # `AWS_NATIVE`. Valid values for registry policy scope: `V2`. Valid
    # values for blob mounting: `ENABLED` or `DISABLED`.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class PutAccountSettingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieves the name of the account setting.
    member name : ::String, "name"

    # Retrieves the value of the specified account setting.
    member value : ::String, "value"

    define_shape_methods
  end

  class PutImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository in which to put the image. If you do not
    # specify a registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository in which to put the image.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The image manifest corresponding to the image to be uploaded.
    member image_manifest : ::String, "imageManifest", required: true

    # The media type of the image manifest. If you push an image manifest
    # that does not contain the `mediaType` field, you must specify the
    # `imageManifestMediaType` in the request.
    member image_manifest_media_type : ::String, "imageManifestMediaType"

    # The tag to associate with the image. This parameter is optional.
    member image_tag : ::String, "imageTag"

    # The image digest of the image manifest corresponding to the image.
    member image_digest : ::String, "imageDigest"

    define_shape_methods
  end

  class PutImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the image uploaded.
    member image : AWS::ECR::Image, "image"

    define_shape_methods
  end

  class PutImageScanningConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository in which to update the image scanning
    # configuration setting. If you do not specify a registry, the default
    # registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository in which to update the image scanning
    # configuration setting.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The image scanning configuration for the repository. This setting
    # determines whether images are scanned for known vulnerabilities after
    # being pushed to the repository.
    member image_scanning_configuration : AWS::ECR::ImageScanningConfiguration, "imageScanningConfiguration", required: true

    define_shape_methods
  end

  class PutImageScanningConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The image scanning configuration setting for the repository.
    member image_scanning_configuration : AWS::ECR::ImageScanningConfiguration, "imageScanningConfiguration"

    define_shape_methods
  end

  class PutImageTagMutabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository in which to update the image tag mutability
    # settings. If you do not specify a registry, the default registry is
    # assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository in which to update the image tag mutability
    # settings.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The tag mutability setting for the repository. If `MUTABLE` is
    # specified, image tags can be overwritten. If `IMMUTABLE` is specified,
    # all image tags within the repository will be immutable which will
    # prevent them from being overwritten.
    member image_tag_mutability : (AWS::ECR::ImageTagMutability | ::String), "imageTagMutability", converter: AWS::ECR::Converters::ImageTagMutability, required: true

    # A list of filters that specify which image tags should be excluded
    # from the image tag mutability setting being applied.
    member image_tag_mutability_exclusion_filters : ::Array(AWS::ECR::ImageTagMutabilityExclusionFilter), "imageTagMutabilityExclusionFilters"

    define_shape_methods
  end

  class PutImageTagMutabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The image tag mutability setting for the repository.
    member image_tag_mutability : (AWS::ECR::ImageTagMutability | ::String), "imageTagMutability", converter: AWS::ECR::Converters::ImageTagMutability

    # The list of filters that specify which image tags are excluded from
    # the repository's image tag mutability setting.
    member image_tag_mutability_exclusion_filters : ::Array(AWS::ECR::ImageTagMutabilityExclusionFilter), "imageTagMutabilityExclusionFilters"

    define_shape_methods
  end

  class PutLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository. If you do  not specify a registry, the
    # default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to receive the policy.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The JSON repository policy text to apply to the repository.
    member lifecycle_policy_text : ::String, "lifecyclePolicyText", required: true

    define_shape_methods
  end

  class PutLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON repository policy text.
    member lifecycle_policy_text : ::String, "lifecyclePolicyText"

    define_shape_methods
  end

  class PutRegistryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON policy text to apply to your registry. The policy text
    # follows the same format as IAM policy text. For more information, see
    # [Registry
    # permissions](https://docs.aws.amazon.com/AmazonECR/latest/userguide/registry-permissions.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    member policy_text : ::String, "policyText", required: true

    define_shape_methods
  end

  class PutRegistryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The JSON policy text for your registry.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  class PutRegistryScanningConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scanning type to set for the registry.
    #
    # When a registry scanning configuration is not defined, by default the
    # `BASIC` scan type is used. When basic scanning is used, you may
    # specify filters to determine which individual repositories, or all
    # repositories, are scanned when new images are pushed to those
    # repositories. Alternatively, you can do manual scans of images with
    # basic scanning.
    #
    # When the `ENHANCED` scan type is set, Amazon Inspector provides
    # automated vulnerability scanning. You may choose between continuous
    # scanning or scan on push and you may specify filters to determine
    # which individual repositories, or all repositories, are scanned.
    member scan_type : (AWS::ECR::ScanType | ::String), "scanType", converter: AWS::ECR::Converters::ScanType

    # The scanning rules to use for the registry. A scanning rule is used to
    # determine which repository filters are used and at what frequency
    # scanning will occur.
    member rules : ::Array(AWS::ECR::RegistryScanningRule), "rules"

    define_shape_methods
  end

  class PutRegistryScanningConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scanning configuration for your registry.
    member registry_scanning_configuration : AWS::ECR::RegistryScanningConfiguration, "registryScanningConfiguration"

    define_shape_methods
  end

  class PutReplicationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object representing the replication configuration for a registry.
    member replication_configuration : AWS::ECR::ReplicationConfiguration, "replicationConfiguration", required: true

    define_shape_methods
  end

  class PutReplicationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The contents of the replication configuration for the registry.
    member replication_configuration : AWS::ECR::ReplicationConfiguration, "replicationConfiguration"

    define_shape_methods
  end

  class PutSigningConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The signing configuration to assign to the registry.
    member signing_configuration : AWS::ECR::SigningConfiguration, "signingConfiguration", required: true

    define_shape_methods
  end

  class PutSigningConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry's updated signing configuration.
    member signing_configuration : AWS::ECR::SigningConfiguration, "signingConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::RCTAppliedFor, RCTAppliedFor,
    {Replication, "REPLICATION", ""},
    {PullThroughCache, "PULL_THROUGH_CACHE", ""},
    {CreateOnPush, "CREATE_ON_PUSH", ""},
  )

  # Details about the recommended course of action to remediate the finding.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL address to the CVE remediation recommendations.
    member url : ::String, "url"

    # The recommended course of action to remediate the finding.
    member text : ::String, "text"

    define_shape_methods
  end

  struct ReferencedImagesNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The manifest list is referencing an image that does not exist.
  class ReferencedImagesNotFoundException < ServiceError
    json_error ReferencedImagesNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class RegisterPullTimeUpdateExclusionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM principal to exclude from having image pull times
    # recorded.
    member principal_arn : ::String, "principalArn", required: true

    define_shape_methods
  end

  class RegisterPullTimeUpdateExclusionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the IAM principal that was added to the pull time update
    # exclusion list.
    member principal_arn : ::String, "principalArn"

    # The date and time, expressed in standard JavaScript date format, when
    # the exclusion was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct RegistryPolicyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The registry doesn't have an associated registry policy.
  class RegistryPolicyNotFoundException < ServiceError
    json_error RegistryPolicyNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The scanning configuration for a private registry.
  class RegistryScanningConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of scanning configured for the registry.
    member scan_type : (AWS::ECR::ScanType | ::String), "scanType", converter: AWS::ECR::Converters::ScanType

    # The scanning rules associated with the registry.
    member rules : ::Array(AWS::ECR::RegistryScanningRule), "rules"

    define_shape_methods
  end

  # The details of a scanning rule for a private registry.
  class RegistryScanningRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The frequency that scans are performed at for a private registry. When
    # the `ENHANCED` scan type is specified, the supported scan frequencies
    # are `CONTINUOUS_SCAN` and `SCAN_ON_PUSH`. When the `BASIC` scan type
    # is specified, the `SCAN_ON_PUSH` scan frequency is supported. If scan
    # on push is not specified, then the `MANUAL` scan frequency is set by
    # default.
    member scan_frequency : (AWS::ECR::ScanFrequency | ::String), "scanFrequency", converter: AWS::ECR::Converters::ScanFrequency, required: true

    # **Required.**
    # The repository filters associated with the scanning configuration for
    # a private registry.
    member repository_filters : ::Array(AWS::ECR::ScanningRepositoryFilter), "repositoryFilters", required: true

    define_shape_methods
  end

  # Information on how to remediate a finding.
  class Remediation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about the recommended course of
    # action to remediate the finding.
    member recommendation : AWS::ECR::Recommendation, "recommendation"

    define_shape_methods
  end

  struct ReplicationBackfillInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A replication backfill is already in progress for the specified
  # destination Region. This occurs because only one replication backfill
  # can be in progress for a given destination Region at a time. Wait for
  # the in progress backfill to reach a terminal status, or stop it with the
  # StopReplicationBackfill operation, before starting another one.
  class ReplicationBackfillInProgressException < ServiceError
    json_error ReplicationBackfillInProgressExceptionPayload, message: message, message_key: "message"
  end

  struct ReplicationBackfillInvalidStatusExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation can't be performed on the replication backfill
  # because it is not in a valid status for that operation. For example, you
  # can't stop a replication backfill that has already reached a terminal
  # status. Use the DescribeReplicationBackfillResults operation to check
  # the current status before retrying.
  class ReplicationBackfillInvalidStatusException < ServiceError
    json_error ReplicationBackfillInvalidStatusExceptionPayload, message: message, message_key: "message"
  end

  struct ReplicationBackfillNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified replication backfill could not be found. Check the
  # specified replication backfill ID and ensure that you are operating on
  # the correct registry.
  class ReplicationBackfillNotFoundException < ServiceError
    json_error ReplicationBackfillNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An object representing the progress of a replication backfill, including
  # the total, completed, and failed replication counts.
  class ReplicationBackfillProgress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of replications that the backfill will perform. Each
    # image and tag combination is counted as a single replication.
    member total_replication_count : ::Int32, "totalReplicationCount", required: true

    # **Required.**
    # The number of replications that have completed successfully.
    member completed_replication_count : ::Int32, "completedReplicationCount", required: true

    # **Required.**
    # The number of replications that have failed.
    member failed_replication_count : ::Int32, "failedReplicationCount", required: true

    # **Required.**
    # The distinct failure codes for the replications that have failed. Each
    # failure code appears at most once, regardless of how many replications
    # failed with that code.
    member failure_codes : ::Array(::String), "failureCodes", required: true

    define_shape_methods
  end

  # An object representing the result of a single replication during a
  # replication backfill. Each image and tag combination is replicated as a
  # single replication.
  class ReplicationBackfillResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the image.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # An object with identifying information for the image.
    member image_id : AWS::ECR::ImageIdentifier, "imageId", required: true

    # **Required.**
    # The replication status of the image.
    member status : (AWS::ECR::ReplicationBackfillResultStatus | ::String), "status", converter: AWS::ECR::Converters::ReplicationBackfillResultStatus, required: true

    # The failure code for a replication that has failed.
    member failure_code : ::String, "failureCode"

    # The distinct failure codes for the images referenced by a manifest
    # list that failed to replicate. Each failure code appears at most once,
    # regardless of how many referenced images failed with that code. This
    # field is present only when the image is a manifest list.
    member sub_image_failure_codes : ::Array(::String), "subImageFailureCodes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::ReplicationBackfillResultStatus, ReplicationBackfillResultStatus,
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECR::ReplicationBackfillStatus, ReplicationBackfillStatus,
    {Preparing, "PREPARING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  # An object representing a summary of a replication backfill, including
  # its status, destination, progress, and start and end times.
  class ReplicationBackfillSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the replication backfill.
    member replication_backfill_id : ::String, "replicationBackfillId", required: true

    # **Required.**
    # The destination Region and registry to which the images are
    # replicated.
    member destination : AWS::ECR::ReplicationDestination, "destination", required: true

    # **Required.**
    # The current status of the replication backfill.
    member status : (AWS::ECR::ReplicationBackfillStatus | ::String), "status", converter: AWS::ECR::Converters::ReplicationBackfillStatus, required: true

    # **Required.**
    # The date and time, in JavaScript date format, when the replication
    # backfill was started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The failure code for a replication backfill that has failed.
    member failure_code : ::String, "failureCode"

    # The progress of the replication backfill, including the total,
    # completed, and failed replication counts. This value is `null` until
    # the replication backfill finishes preparing the set of images to
    # replicate. It is therefore `null` while the replication backfill is
    # `PREPARING`, and remains `null` if the replication backfill is stopped
    # before preparation completes.
    member progress : AWS::ECR::ReplicationBackfillProgress, "progress"

    # The date and time, in JavaScript date format, when the replication
    # backfill ended. This value is `null` while the replication backfill is
    # still in progress.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The replication configuration for a registry.
  class ReplicationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects representing the replication destinations and
    # repository filters for a replication configuration.
    member rules : ::Array(AWS::ECR::ReplicationRule), "rules", required: true

    define_shape_methods
  end

  # An array of objects representing the destination for a replication rule.
  class ReplicationDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Region to replicate to.
    member region : ::String, "region", required: true

    # **Required.**
    # The Amazon Web Services account ID of the Amazon ECR private registry
    # to replicate to. When configuring cross-Region replication within your
    # own registry, specify your own account ID.
    member registry_id : ::String, "registryId", required: true

    define_shape_methods
  end

  # An array of objects representing the replication destinations and
  # repository filters for a replication configuration.
  class ReplicationRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects representing the destination for a replication
    # rule.
    member destinations : ::Array(AWS::ECR::ReplicationDestination), "destinations", required: true

    # An array of objects representing the filters for a replication rule.
    # Specifying a repository filter for a replication rule provides a
    # method for controlling which repositories in a private registry are
    # replicated.
    member repository_filters : ::Array(AWS::ECR::RepositoryFilter), "repositoryFilters"

    # The delete replication settings for the replication rule. When delete
    # replication is enabled, the service replicates image deletions and
    # image tag removals from the source registry to the replication
    # destinations. If you do not specify this parameter, the service does
    # not replicate image deletions or image tag removals for the
    # replication rule.
    member delete_replication : AWS::ECR::DeleteReplication, "deleteReplication"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::ReplicationStatus, ReplicationStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
  )

  # An object representing a repository.
  class Repository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that identifies the repository. The ARN
    # contains the `arn:aws:ecr` namespace, followed by the region of the
    # repository, Amazon Web Services account ID of the repository owner,
    # and repository name. For example,
    # `arn:aws:ecr:region:012345678910:repository/repository-name`.
    member repository_arn : ::String, "repositoryArn"

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository.
    member registry_id : ::String, "registryId"

    # The name of the repository.
    member repository_name : ::String, "repositoryName"

    # The URI for the repository. You can use this URI for container image
    # `push` and `pull` operations.
    member repository_uri : ::String, "repositoryUri"

    # The date and time, in JavaScript date format, when the repository was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The tag mutability setting for the repository.
    member image_tag_mutability : (AWS::ECR::ImageTagMutability | ::String), "imageTagMutability", converter: AWS::ECR::Converters::ImageTagMutability

    # A list of filters that specify which image tags are excluded from the
    # repository's image tag mutability setting.
    member image_tag_mutability_exclusion_filters : ::Array(AWS::ECR::ImageTagMutabilityExclusionFilter), "imageTagMutabilityExclusionFilters"

    member image_scanning_configuration : AWS::ECR::ImageScanningConfiguration, "imageScanningConfiguration"

    # The encryption configuration for the repository. This determines how
    # the contents of your repository are encrypted at rest.
    member encryption_configuration : AWS::ECR::EncryptionConfiguration, "encryptionConfiguration"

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
  class RepositoryAlreadyExistsException < ServiceError
    json_error RepositoryAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  # The details of the repository creation template associated with the
  # request.
  class RepositoryCreationTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository namespace prefix associated with the repository
    # creation template.
    member prefix : ::String, "prefix"

    # The description associated with the repository creation template.
    member description : ::String, "description"

    # The encryption configuration associated with the repository creation
    # template.
    member encryption_configuration : AWS::ECR::EncryptionConfigurationForRepositoryCreationTemplate, "encryptionConfiguration"

    # The metadata to apply to the repository to help you categorize and
    # organize. Each tag consists of a key and an optional value, both of
    # which you define. Tag keys can have a maximum character length of 128
    # characters, and tag values can have a maximum length of 256
    # characters.
    member resource_tags : ::Array(AWS::ECR::Tag), "resourceTags"

    # The tag mutability setting for the repository. If this parameter is
    # omitted, the default setting of `MUTABLE` will be used which will
    # allow image tags to be overwritten. If `IMMUTABLE` is specified, all
    # image tags within the repository will be immutable which will prevent
    # them from being overwritten.
    member image_tag_mutability : (AWS::ECR::ImageTagMutability | ::String), "imageTagMutability", converter: AWS::ECR::Converters::ImageTagMutability

    # A list of filters that specify which image tags are excluded from the
    # repository creation template's image tag mutability setting.
    member image_tag_mutability_exclusion_filters : ::Array(AWS::ECR::ImageTagMutabilityExclusionFilter), "imageTagMutabilityExclusionFilters"

    # The repository policy to apply to repositories created using the
    # template. A repository policy is a permissions policy associated with
    # a repository to control access permissions.
    member repository_policy : ::String, "repositoryPolicy"

    # The lifecycle policy to use for repositories created using the
    # template.
    member lifecycle_policy : ::String, "lifecyclePolicy"

    # A list of enumerable Strings representing the repository creation
    # scenarios that this template will apply towards. The supported
    # scenarios are PULL_THROUGH_CACHE, REPLICATION, and CREATE_ON_PUSH
    member applied_for : ::Array((AWS::ECR::RCTAppliedFor | ::String)), "appliedFor", converter: ::JSON::ArrayConverter(AWS::ECR::Converters::RCTAppliedFor)

    # The ARN of the role to be assumed by Amazon ECR. Amazon ECR will
    # assume your supplied role when the customRoleArn is specified. When
    # this field isn't specified, Amazon ECR will use the service-linked
    # role for the repository creation template.
    member custom_role_arn : ::String, "customRoleArn"

    # The date and time, in JavaScript date format, when the repository
    # creation template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time, in JavaScript date format, when the repository
    # creation template was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The filter settings used with image replication. Specifying a repository
  # filter to a replication rule provides a method for controlling which
  # repositories in a private registry are replicated. If no filters are
  # added, the contents of all repositories are replicated.
  class RepositoryFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository filter details. When the `PREFIX_MATCH` filter type is
    # specified, this value is required and should be the repository name
    # prefix to configure replication for.
    member filter : ::String, "filter", required: true

    # **Required.**
    # The repository filter type. The only supported value is
    # `PREFIX_MATCH`, which is a repository name prefix specified with the
    # `filter` parameter.
    member filter_type : (AWS::ECR::RepositoryFilterType | ::String), "filterType", converter: AWS::ECR::Converters::RepositoryFilterType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::RepositoryFilterType, RepositoryFilterType,
    {PrefixMatch, "PREFIX_MATCH", ""},
  )

  struct RepositoryNotEmptyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified repository contains images. To delete a repository that
  # contains images, you must force the deletion with the `force` parameter.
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

  # The specified repository could not be found. Check the spelling of the
  # specified repository and ensure that you are performing operations on
  # the correct registry.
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

  # The specified repository and registry combination does not have an
  # associated repository policy.
  class RepositoryPolicyNotFoundException < ServiceError
    json_error RepositoryPolicyNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The details of the scanning configuration for a repository.
  class RepositoryScanningConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the repository.
    member repository_arn : ::String, "repositoryArn"

    # The name of the repository.
    member repository_name : ::String, "repositoryName"

    # Whether or not scan on push is configured for the repository.
    member scan_on_push : ::Bool, "scanOnPush", default: false

    # The scan frequency for the repository.
    member scan_frequency : (AWS::ECR::ScanFrequency | ::String), "scanFrequency", converter: AWS::ECR::Converters::ScanFrequency

    # The scan filters applied to the repository.
    member applied_scan_filters : ::Array(AWS::ECR::ScanningRepositoryFilter), "appliedScanFilters"

    define_shape_methods
  end

  # The details about any failures associated with the scanning
  # configuration of a repository.
  class RepositoryScanningConfigurationFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository.
    member repository_name : ::String, "repositoryName"

    # The failure code.
    member failure_code : (AWS::ECR::ScanningConfigurationFailureCode | ::String), "failureCode", converter: AWS::ECR::Converters::ScanningConfigurationFailureCode

    # The reason for the failure.
    member failure_reason : ::String, "failureReason"

    define_shape_methods
  end

  # Details about the resource involved in a finding.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the resource involved in a
    # finding.
    member details : AWS::ECR::ResourceDetails, "details"

    # The ID of the resource.
    member id : ::String, "id"

    # The tags attached to the resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The type of resource.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # Contains details about the resource involved in the finding.
  class ResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the Amazon ECR container image
    # involved in the finding.
    member aws_ecr_container_image : AWS::ECR::AwsEcrContainerImageDetails, "awsEcrContainerImage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::ScanFrequency, ScanFrequency,
    {ScanOnPush, "SCAN_ON_PUSH", ""},
    {ContinuousScan, "CONTINUOUS_SCAN", ""},
    {Manual, "MANUAL", ""},
  )

  struct ScanNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified image scan could not be found. Ensure that image scanning
  # is enabled on the repository and try again.
  class ScanNotFoundException < ServiceError
    json_error ScanNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::ScanStatus, ScanStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {UnsupportedImage, "UNSUPPORTED_IMAGE", ""},
    {Active, "ACTIVE", ""},
    {Pending, "PENDING", ""},
    {ScanEligibilityExpired, "SCAN_ELIGIBILITY_EXPIRED", ""},
    {FindingsUnavailable, "FINDINGS_UNAVAILABLE", ""},
    {LimitExceeded, "LIMIT_EXCEEDED", ""},
    {ImageArchived, "IMAGE_ARCHIVED", ""},
    {ImageSizeExceeded, "IMAGE_SIZE_EXCEEDED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECR::ScanType, ScanType,
    {Basic, "BASIC", ""},
    {Enhanced, "ENHANCED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECR::ScanningConfigurationFailureCode, ScanningConfigurationFailureCode,
    {RepositoryNotFound, "REPOSITORY_NOT_FOUND", ""},
  )

  # The details of a scanning repository filter. For more information on how
  # to use filters, see [Using
  # filters](https://docs.aws.amazon.com/AmazonECR/latest/userguide/image-scanning.html#image-scanning-filters)
  # in the *Amazon Elastic Container Registry User Guide*.
  class ScanningRepositoryFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filter to use when scanning.
    member filter : ::String, "filter", required: true

    # **Required.**
    # The type associated with the filter.
    member filter_type : (AWS::ECR::ScanningRepositoryFilterType | ::String), "filterType", converter: AWS::ECR::Converters::ScanningRepositoryFilterType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::ScanningRepositoryFilterType, ScanningRepositoryFilterType,
    {Wildcard, "WILDCARD", ""},
  )

  # Information about the Amazon Inspector score given to a finding.
  class ScoreDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the CVSS score given to a
    # finding.
    member cvss : AWS::ECR::CvssScoreDetails, "cvss"

    define_shape_methods
  end

  struct SecretNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The ARN of the secret specified in the pull through cache rule was not
  # found. Update the pull through cache rule with a valid secret ARN and
  # try again.
  class SecretNotFoundException < ServiceError
    json_error SecretNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # These errors are usually caused by a server-side issue.
  class ServerException < ServiceError
    json_error ServerExceptionPayload, message: message, message_key: "message"
  end

  class SetRepositoryPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository. If you do not specify a registry, the default
    # registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to receive the policy.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The JSON repository policy text to apply to the repository. For more
    # information, see [Amazon ECR repository
    # policies](https://docs.aws.amazon.com/AmazonECR/latest/userguide/repository-policy-examples.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    member policy_text : ::String, "policyText", required: true

    # If the policy you are attempting to set on a repository policy would
    # prevent you from setting another policy in the future, you must force
    # the SetRepositoryPolicy operation. This is intended to prevent
    # accidental repository lock outs.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class SetRepositoryPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON repository policy text applied to the repository.
    member policy_text : ::String, "policyText"

    define_shape_methods
  end

  # The signing configuration for a registry, which specifies rules for
  # automatically signing images when pushed.
  class SigningConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of signing rules. Each rule defines a signing profile and
    # optional repository filters that determine which images are
    # automatically signed. Maximum of 10 rules.
    member rules : ::Array(AWS::ECR::SigningRule), "rules", required: true

    define_shape_methods
  end

  struct SigningConfigurationNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified signing configuration was not found. This occurs when
  # attempting to retrieve or delete a signing configuration that does not
  # exist.
  class SigningConfigurationNotFoundException < ServiceError
    json_error SigningConfigurationNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A repository filter used to determine which repositories have their
  # images automatically signed on push. Each filter consists of a filter
  # type and filter value.
  class SigningRepositoryFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filter value used to match repository names. When using
    # `WILDCARD_MATCH`, the `*` character matches any sequence of
    # characters.
    #
    # Examples:
    #
    # - `myapp/*` - Matches all repositories starting with `myapp/`
    # - `*/production` - Matches all repositories ending with `/production`
    # - `*prod*` - Matches all repositories containing `prod`
    member filter : ::String, "filter", required: true

    # **Required.**
    # The type of filter to apply. Currently, only `WILDCARD_MATCH` is
    # supported, which uses wildcard patterns to match repository names.
    member filter_type : (AWS::ECR::SigningRepositoryFilterType | ::String), "filterType", converter: AWS::ECR::Converters::SigningRepositoryFilterType, required: true

    define_shape_methods
  end

  # The type of filter to use when determining which repositories should
  # have their images automatically signed.
  ::AWS::Core.define_aws_enum(::AWS::ECR::SigningRepositoryFilterType, SigningRepositoryFilterType,
    {WildcardMatch, "WILDCARD_MATCH", ""},
  )

  # A signing rule that specifies a signing profile and optional repository
  # filters. When an image is pushed to a matching repository, a signing job
  # is created using the specified profile.
  class SigningRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon Web Services Signer signing profile to use for
    # signing images that match this rule. For more information about
    # signing profiles, see [Signing
    # profiles](https://docs.aws.amazon.com/signer/latest/developerguide/signing-profiles.html)
    # in the *Amazon Web Services Signer Developer Guide*.
    member signing_profile_arn : ::String, "signingProfileArn", required: true

    # A list of repository filters that determine which repositories have
    # their images signed on push. If no filters are specified, all images
    # pushed to the registry are signed using the rule's signing profile.
    # Maximum of 100 filters per rule.
    member repository_filters : ::Array(AWS::ECR::SigningRepositoryFilter), "repositoryFilters"

    define_shape_methods
  end

  # The image signing status. Possible values include `IN_PROGRESS`,
  # `COMPLETE`, and `FAILED`.
  ::AWS::Core.define_aws_enum(::AWS::ECR::SigningStatus, SigningStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
  )

  class StartImageScanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository in which to start an image scan request. If
    # you do not specify a registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that contains the images to scan.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    member image_id : AWS::ECR::ImageIdentifier, "imageId", required: true

    define_shape_methods
  end

  class StartImageScanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    member image_id : AWS::ECR::ImageIdentifier, "imageId"

    # The current state of the scan.
    member image_scan_status : AWS::ECR::ImageScanStatus, "imageScanStatus"

    define_shape_methods
  end

  class StartLifecyclePolicyPreviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the repository. If you do not specify a registry, the default
    # registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to be evaluated.
    member repository_name : ::String, "repositoryName", required: true

    # The policy to be evaluated against. If you do not specify a policy,
    # the current policy for the repository is used.
    member lifecycle_policy_text : ::String, "lifecyclePolicyText"

    define_shape_methods
  end

  class StartLifecyclePolicyPreviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The JSON repository policy text.
    member lifecycle_policy_text : ::String, "lifecyclePolicyText"

    # The status of the lifecycle policy preview request.
    member status : (AWS::ECR::LifecyclePolicyPreviewStatus | ::String), "status", converter: AWS::ECR::Converters::LifecyclePolicyPreviewStatus

    define_shape_methods
  end

  class StartReplicationBackfillRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry from
    # which to start the replication backfill. If you do not specify a
    # registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The destination Region and registry to which the images are
    # replicated.
    member destination : AWS::ECR::ReplicationDestination, "destination", required: true

    define_shape_methods
  end

  class StartReplicationBackfillResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the replication backfill that was started. Use this value to
    # describe or stop the backfill.
    member replication_backfill_id : ::String, "replicationBackfillId"

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The destination Region and registry to which the images are
    # replicated.
    member destination : AWS::ECR::ReplicationDestination, "destination"

    # The current status of the replication backfill. A newly started
    # replication backfill is returned with a status of `PREPARING`.
    member status : (AWS::ECR::ReplicationBackfillStatus | ::String), "status", converter: AWS::ECR::Converters::ReplicationBackfillStatus

    # The date and time, in JavaScript date format, when the replication
    # backfill was started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StopReplicationBackfillRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the replication backfill to stop. If you do not specify a
    # registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The ID of the replication backfill to stop.
    member replication_backfill_id : ::String, "replicationBackfillId", required: true

    define_shape_methods
  end

  class StopReplicationBackfillResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The ID of the replication backfill.
    member replication_backfill_id : ::String, "replicationBackfillId"

    # The destination Region and registry to which the images are
    # replicated.
    member destination : AWS::ECR::ReplicationDestination, "destination"

    # The current status of the replication backfill. When you stop a
    # replication backfill, its status is `STOPPED` if the backfill is
    # stopped immediately, or `STOPPING` if there are replications still in
    # progress that must complete before the backfill stops.
    member status : (AWS::ECR::ReplicationBackfillStatus | ::String), "status", converter: AWS::ECR::Converters::ReplicationBackfillStatus

    # The date and time, in JavaScript date format, when the replication
    # backfill was started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An object that identifies an image subject.
  class SubjectIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The digest of the image.
    member image_digest : ::String, "imageDigest", required: true

    define_shape_methods
  end

  # The metadata to apply to a resource to help you categorize and organize
  # them. Each tag consists of a key and a value, both of which you define.
  # Tag keys can have a maximum character length of 128 characters, and tag
  # values can have a maximum length of 256 characters.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One part of a key-value pair that make up a tag. A `key` is a general
    # label that acts like a category for more specific tag values.
    member key : ::String, "Key", required: true

    # **Required.**
    # A `value` acts as a descriptor within a tag category (key).
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the the resource to which to add
    # tags. Currently, the only supported resource is an Amazon ECR
    # repository.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to add to the resource. A tag is an array of key-value pairs.
    # Tag keys can have a maximum character length of 128 characters, and
    # tag values can have a maximum length of 256 characters.
    member tags : ::Array(AWS::ECR::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::TagStatus, TagStatus,
    {Tagged, "TAGGED", ""},
    {Untagged, "UNTAGGED", ""},
    {Any, "ANY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ECR::TargetStorageClass, TargetStorageClass,
    {Standard, "STANDARD", ""},
    {Archive, "ARCHIVE", ""},
  )

  struct TemplateAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The repository creation template already exists. Specify a unique prefix
  # and try again.
  class TemplateAlreadyExistsException < ServiceError
    json_error TemplateAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct TemplateNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified repository creation template can't be found. Verify the
  # registry ID and prefix and try again.
  class TemplateNotFoundException < ServiceError
    json_error TemplateNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The list of tags on the repository is over the limit. The maximum number
  # of tags that can be applied to a repository is 50.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  # The total count of images transitioning to a storage class.
  class TransitioningImageTotalCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The target storage class.
    member target_storage_class : (AWS::ECR::LifecyclePolicyTargetStorageClass | ::String), "targetStorageClass", converter: AWS::ECR::Converters::LifecyclePolicyTargetStorageClass

    # The total number of images transitioning to the storage class.
    member image_total_count : ::Int32, "imageTotalCount"

    define_shape_methods
  end

  struct UnableToAccessSecretExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The secret is unable to be accessed. Verify the resource permissions for
  # the secret and try again.
  class UnableToAccessSecretException < ServiceError
    json_error UnableToAccessSecretExceptionPayload, message: message, message_key: "message"
  end

  struct UnableToDecryptSecretValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The secret is accessible but is unable to be decrypted. Verify the
  # resource permisisons and try again.
  class UnableToDecryptSecretValueException < ServiceError
    json_error UnableToDecryptSecretValueExceptionPayload, message: message, message_key: "message"
  end

  struct UnableToGetUpstreamImageExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The image or images were unable to be pulled using the pull through
  # cache rule. This is usually caused because of an issue with the Secrets
  # Manager secret containing the credentials for the upstream registry.
  class UnableToGetUpstreamImageException < ServiceError
    json_error UnableToGetUpstreamImageExceptionPayload, message: message, message_key: "message"
  end

  struct UnableToGetUpstreamLayerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was an issue getting the upstream layer matching the pull through
  # cache rule.
  class UnableToGetUpstreamLayerException < ServiceError
    json_error UnableToGetUpstreamLayerExceptionPayload, message: message, message_key: "message"
  end

  struct UnableToListUpstreamImageReferrersExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The referrer or referrers were unable to be listed using the pull
  # through cache rule. This is usually caused because of an issue with the
  # Secrets Manager secret containing the credentials for the upstream
  # registry.
  class UnableToListUpstreamImageReferrersException < ServiceError
    json_error UnableToListUpstreamImageReferrersExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedImageTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The image is of a type that cannot be scanned.
  class UnsupportedImageTypeException < ServiceError
    json_error UnsupportedImageTypeExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedUpstreamRegistryExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified upstream registry isn't supported.
  class UnsupportedUpstreamRegistryException < ServiceError
    json_error UnsupportedUpstreamRegistryExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource from which to remove
    # tags. Currently, the only supported resource is an Amazon ECR
    # repository.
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

  class UpdateImageStorageClassRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry that
    # contains the image to transition. If you do not specify a registry,
    # the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository that contains the image to transition.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    member image_id : AWS::ECR::ImageIdentifier, "imageId", required: true

    # **Required.**
    # The target storage class for the image.
    member target_storage_class : (AWS::ECR::TargetStorageClass | ::String), "targetStorageClass", converter: AWS::ECR::Converters::TargetStorageClass, required: true

    define_shape_methods
  end

  class UpdateImageStorageClassResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    member image_id : AWS::ECR::ImageIdentifier, "imageId"

    # The current status of the image after the call to
    # UpdateImageStorageClass is complete. Valid values are `ACTIVE`,
    # `ARCHIVED`, and `ACTIVATING`.
    member image_status : (AWS::ECR::ImageStatus | ::String), "imageStatus", converter: AWS::ECR::Converters::ImageStatus

    define_shape_methods
  end

  class UpdatePullThroughCacheRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry
    # associated with the pull through cache rule. If you do not specify a
    # registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The repository name prefix to use when caching images from the source
    # registry.
    member ecr_repository_prefix : ::String, "ecrRepositoryPrefix", required: true

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret that identifies the credentials to authenticate to the
    # upstream registry. You can't use this parameter with the Amazon ECR
    # Public Premium upstream registry.
    member credential_arn : ::String, "credentialArn"

    # The Amazon Resource Name (ARN) of the IAM role that Amazon ECR assumes
    # to authenticate to the upstream registry. This role must be in the
    # same account as the registry that you are configuring.
    #
    # For an Amazon ECR Public Premium upstream registry, specify this role
    # together with `upstreamRoleArn`. If you specify neither role, Amazon
    # ECR uses its service-linked role.
    member custom_role_arn : ::String, "customRoleArn"

    # The Amazon Resource Name (ARN) of the IAM role in the `aws` partition
    # that Amazon ECR assumes through `customRoleArn` to authenticate to the
    # Amazon ECR Public Premium upstream registry. You can use this
    # parameter only for the Amazon ECR Public Premium upstream registry,
    # and it requires `customRoleArn`. If you omit both `customRoleArn` and
    # `upstreamRoleArn`, Amazon ECR uses its service-linked role.
    member upstream_role_arn : ::String, "upstreamRoleArn"

    define_shape_methods
  end

  class UpdatePullThroughCacheRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon ECR repository prefix associated with the pull through
    # cache rule.
    member ecr_repository_prefix : ::String, "ecrRepositoryPrefix"

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The date and time, in JavaScript date format, when the pull through
    # cache rule was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret associated with the pull through cache rule.
    member credential_arn : ::String, "credentialArn"

    # The ARN of the IAM role associated with the pull through cache rule.
    member custom_role_arn : ::String, "customRoleArn"

    # The ARN of the IAM role that Amazon ECR assumes to authenticate to the
    # Amazon ECR Public Premium upstream registry.
    member upstream_role_arn : ::String, "upstreamRoleArn"

    # The upstream repository prefix associated with the pull through cache
    # rule.
    member upstream_repository_prefix : ::String, "upstreamRepositoryPrefix"

    define_shape_methods
  end

  class UpdateRepositoryCreationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository namespace prefix that matches an existing repository
    # creation template in the registry. All repositories created using this
    # namespace prefix will have the settings defined in this template
    # applied. For example, a prefix of `prod` would apply to all
    # repositories beginning with `prod/`. This includes a repository named
    # `prod/team1` as well as a repository named `prod/repository1`.
    #
    # To apply a template to all repositories in your registry that don't
    # have an associated creation template, you can use `ROOT` as the
    # prefix.
    member prefix : ::String, "prefix", required: true

    # A description for the repository creation template.
    member description : ::String, "description"

    member encryption_configuration : AWS::ECR::EncryptionConfigurationForRepositoryCreationTemplate, "encryptionConfiguration"

    # The metadata to apply to the repository to help you categorize and
    # organize. Each tag consists of a key and an optional value, both of
    # which you define. Tag keys can have a maximum character length of 128
    # characters, and tag values can have a maximum length of 256
    # characters.
    member resource_tags : ::Array(AWS::ECR::Tag), "resourceTags"

    # Updates the tag mutability setting for the repository. If this
    # parameter is omitted, the default setting of `MUTABLE` will be used
    # which will allow image tags to be overwritten. If `IMMUTABLE` is
    # specified, all image tags within the repository will be immutable
    # which will prevent them from being overwritten.
    member image_tag_mutability : (AWS::ECR::ImageTagMutability | ::String), "imageTagMutability", converter: AWS::ECR::Converters::ImageTagMutability

    # A list of filters that specify which image tags should be excluded
    # from the repository creation template's image tag mutability setting.
    member image_tag_mutability_exclusion_filters : ::Array(AWS::ECR::ImageTagMutabilityExclusionFilter), "imageTagMutabilityExclusionFilters"

    # Updates the repository policy created using the template. A repository
    # policy is a permissions policy associated with a repository to control
    # access permissions.
    member repository_policy : ::String, "repositoryPolicy"

    # Updates the lifecycle policy associated with the specified repository
    # creation template.
    member lifecycle_policy : ::String, "lifecyclePolicy"

    # Updates the list of enumerable strings representing the Amazon ECR
    # repository creation scenarios that this template will apply towards.
    # The supported scenarios are `PULL_THROUGH_CACHE`, `REPLICATION`, and
    # `CREATE_ON_PUSH`
    member applied_for : ::Array((AWS::ECR::RCTAppliedFor | ::String)), "appliedFor", converter: ::JSON::ArrayConverter(AWS::ECR::Converters::RCTAppliedFor)

    # The ARN of the role to be assumed by Amazon ECR. This role must be in
    # the same account as the registry that you are configuring. Amazon ECR
    # will assume your supplied role when the customRoleArn is specified.
    # When this field isn't specified, Amazon ECR will use the
    # service-linked role for the repository creation template.
    member custom_role_arn : ::String, "customRoleArn"

    define_shape_methods
  end

  class UpdateRepositoryCreationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The details of the repository creation template associated with the
    # request.
    member repository_creation_template : AWS::ECR::RepositoryCreationTemplate, "repositoryCreationTemplate"

    define_shape_methods
  end

  class UploadLayerPartRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID associated with the registry to
    # which you are uploading layer parts. If you do not specify a registry,
    # the default registry is assumed.
    member registry_id : ::String, "registryId"

    # **Required.**
    # The name of the repository to which you are uploading layer parts.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The upload ID from a previous InitiateLayerUpload operation to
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

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The repository name associated with the request.
    member repository_name : ::String, "repositoryName"

    # The upload ID associated with the request.
    member upload_id : ::String, "uploadId"

    # The integer value of the last byte received in the request.
    member last_byte_received : ::Int64, "lastByteReceived"

    define_shape_methods
  end

  struct UploadNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The upload could not be found, or the specified upload ID is not valid
  # for this repository.
  class UploadNotFoundException < ServiceError
    json_error UploadNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ECR::UpstreamRegistry, UpstreamRegistry,
    {Ecr, "ecr", ""},
    {EcrPublic, "ecr-public", ""},
    {EcrPublicPremium, "ecr-public-premium", ""},
    {Quay, "quay", ""},
    {K8s, "k8s", ""},
    {DockerHub, "docker-hub", ""},
    {GitHubContainerRegistry, "github-container-registry", ""},
    {AzureContainerRegistry, "azure-container-registry", ""},
    {GitLabContainerRegistry, "gitlab-container-registry", ""},
    {Chainguard, "chainguard", ""},
  )

  class ValidatePullThroughCacheRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository name prefix associated with the pull through cache
    # rule.
    member ecr_repository_prefix : ::String, "ecrRepositoryPrefix", required: true

    # The registry ID associated with the pull through cache rule. If you do
    # not specify a registry, the default registry is assumed.
    member registry_id : ::String, "registryId"

    define_shape_methods
  end

  class ValidatePullThroughCacheRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon ECR repository prefix associated with the pull through
    # cache rule.
    member ecr_repository_prefix : ::String, "ecrRepositoryPrefix"

    # The registry ID associated with the request.
    member registry_id : ::String, "registryId"

    # The upstream registry URL associated with the pull through cache rule.
    member upstream_registry_url : ::String, "upstreamRegistryUrl"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret associated with the pull through cache rule.
    member credential_arn : ::String, "credentialArn"

    # The ARN of the IAM role associated with the pull through cache rule.
    member custom_role_arn : ::String, "customRoleArn"

    # The ARN of the IAM role that Amazon ECR assumes to authenticate to the
    # Amazon ECR Public Premium upstream registry.
    member upstream_role_arn : ::String, "upstreamRoleArn"

    # The upstream repository prefix associated with the pull through cache
    # rule.
    member upstream_repository_prefix : ::String, "upstreamRepositoryPrefix"

    # Whether or not the pull through cache rule was validated. If `true`,
    # Amazon ECR was able to reach the upstream registry and authentication
    # was successful. If `false`, there was an issue and validation failed.
    # The `failure` reason indicates the cause.
    member is_valid : ::Bool, "isValid", default: false

    # The reason the validation failed. For more details about possible
    # causes and how to address them, see [Using pull through cache
    # rules](https://docs.aws.amazon.com/AmazonECR/latest/userguide/pull-through-cache.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    member failure : ::String, "failure"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was an exception validating this request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Information on the vulnerable package identified by a finding.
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
