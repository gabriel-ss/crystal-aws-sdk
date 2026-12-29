require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ECR
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonEC2ContainerRegistry_V20150921", "api.ecr", "1.1", config, signing_name: "ecr", sdk_id: "ECR")
    end

    # Checks the availability of one or more image layers in a repository.
    #
    # When an image is pushed to a repository, each image layer is checked
    # to verify if it has been uploaded before. If it has been uploaded,
    # then the image layer is skipped.
    #
    # **Note:**
    #
    # This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    json_operation batch_check_layer_availability, "BatchCheckLayerAvailability", ::AWS::ECR::BatchCheckLayerAvailabilityRequest, ::AWS::ECR::BatchCheckLayerAvailabilityResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException]

    # Deletes a list of specified images within a repository. Images are
    # specified with either an `imageTag` or `imageDigest`.
    #
    # You can remove a tag from an image by specifying the image's tag in
    # your request. When you remove the last tag from an image, the image is
    # deleted from your repository.
    #
    # You can completely delete an image (and all of its tags) by specifying
    # the image's digest in your request.
    json_operation batch_delete_image, "BatchDeleteImage", ::AWS::ECR::BatchDeleteImageRequest, ::AWS::ECR::BatchDeleteImageResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException]

    # Gets detailed information for an image. Images are specified with
    # either an `imageTag` or `imageDigest`.
    #
    # When an image is pulled, the BatchGetImage API is called once to
    # retrieve the image manifest.
    json_operation batch_get_image, "BatchGetImage", ::AWS::ECR::BatchGetImageRequest, ::AWS::ECR::BatchGetImageResponse,
      errors: [InvalidParameterException, LimitExceededException, RepositoryNotFoundException, ServerException, UnableToGetUpstreamImageException]

    # Gets the scanning configuration for one or more repositories.
    json_operation batch_get_repository_scanning_configuration, "BatchGetRepositoryScanningConfiguration", ::AWS::ECR::BatchGetRepositoryScanningConfigurationRequest, ::AWS::ECR::BatchGetRepositoryScanningConfigurationResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException, ValidationException]

    # Informs Amazon ECR that the image layer upload has completed for a
    # specified registry, repository name, and upload ID. You can optionally
    # provide a `sha256` digest of the image layer for data validation
    # purposes.
    #
    # When an image is pushed, the CompleteLayerUpload API is called once
    # per each new image layer to verify that the upload has completed.
    #
    # **Note:**
    #
    # This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    json_operation complete_layer_upload, "CompleteLayerUpload", ::AWS::ECR::CompleteLayerUploadRequest, ::AWS::ECR::CompleteLayerUploadResponse,
      errors: [EmptyUploadException, InvalidLayerException, InvalidParameterException, KmsException, LayerAlreadyExistsException, LayerPartTooSmallException, RepositoryNotFoundException, ServerException, UploadNotFoundException]

    # Creates a pull through cache rule. A pull through cache rule provides
    # a way to cache images from an upstream registry source in your Amazon
    # ECR private registry. For more information, see [Using pull through
    # cache
    # rules](https://docs.aws.amazon.com/AmazonECR/latest/userguide/pull-through-cache.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    json_operation create_pull_through_cache_rule, "CreatePullThroughCacheRule", ::AWS::ECR::CreatePullThroughCacheRuleRequest, ::AWS::ECR::CreatePullThroughCacheRuleResponse,
      errors: [InvalidParameterException, LimitExceededException, PullThroughCacheRuleAlreadyExistsException, SecretNotFoundException, ServerException, UnableToAccessSecretException, UnableToDecryptSecretValueException, UnsupportedUpstreamRegistryException, ValidationException]

    # Creates a repository. For more information, see [Amazon ECR
    # repositories](https://docs.aws.amazon.com/AmazonECR/latest/userguide/Repositories.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    json_operation create_repository, "CreateRepository", ::AWS::ECR::CreateRepositoryRequest, ::AWS::ECR::CreateRepositoryResponse,
      errors: [InvalidParameterException, InvalidTagParameterException, KmsException, LimitExceededException, RepositoryAlreadyExistsException, ServerException, TooManyTagsException]

    # Creates a repository creation template. This template is used to
    # define the settings for repositories created by Amazon ECR on your
    # behalf. For example, repositories created through pull through cache
    # actions. For more information, see [Private repository creation
    # templates](https://docs.aws.amazon.com/AmazonECR/latest/userguide/repository-creation-templates.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    json_operation create_repository_creation_template, "CreateRepositoryCreationTemplate", ::AWS::ECR::CreateRepositoryCreationTemplateRequest, ::AWS::ECR::CreateRepositoryCreationTemplateResponse,
      errors: [InvalidParameterException, LimitExceededException, ServerException, TemplateAlreadyExistsException, ValidationException]

    # Deletes the lifecycle policy associated with the specified repository.
    json_operation delete_lifecycle_policy, "DeleteLifecyclePolicy", ::AWS::ECR::DeleteLifecyclePolicyRequest, ::AWS::ECR::DeleteLifecyclePolicyResponse,
      errors: [InvalidParameterException, LifecyclePolicyNotFoundException, RepositoryNotFoundException, ServerException, ValidationException]

    # Deletes a pull through cache rule.
    json_operation delete_pull_through_cache_rule, "DeletePullThroughCacheRule", ::AWS::ECR::DeletePullThroughCacheRuleRequest, ::AWS::ECR::DeletePullThroughCacheRuleResponse,
      errors: [InvalidParameterException, PullThroughCacheRuleNotFoundException, ServerException, ValidationException]

    # Deletes the registry permissions policy.
    json_operation delete_registry_policy, "DeleteRegistryPolicy", ::AWS::ECR::DeleteRegistryPolicyRequest, ::AWS::ECR::DeleteRegistryPolicyResponse,
      errors: [InvalidParameterException, RegistryPolicyNotFoundException, ServerException, ValidationException]

    # Deletes a repository. If the repository isn't empty, you must either
    # delete the contents of the repository or use the `force` option to
    # delete the repository and have Amazon ECR delete all of its contents
    # on your behalf.
    json_operation delete_repository, "DeleteRepository", ::AWS::ECR::DeleteRepositoryRequest, ::AWS::ECR::DeleteRepositoryResponse,
      errors: [InvalidParameterException, KmsException, RepositoryNotEmptyException, RepositoryNotFoundException, ServerException]

    # Deletes a repository creation template.
    json_operation delete_repository_creation_template, "DeleteRepositoryCreationTemplate", ::AWS::ECR::DeleteRepositoryCreationTemplateRequest, ::AWS::ECR::DeleteRepositoryCreationTemplateResponse,
      errors: [InvalidParameterException, ServerException, TemplateNotFoundException, ValidationException]

    # Deletes the repository policy associated with the specified
    # repository.
    json_operation delete_repository_policy, "DeleteRepositoryPolicy", ::AWS::ECR::DeleteRepositoryPolicyRequest, ::AWS::ECR::DeleteRepositoryPolicyResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, RepositoryPolicyNotFoundException, ServerException]

    # Deletes the registry's signing configuration. Images pushed after
    # deletion of the signing configuration will no longer be automatically
    # signed.
    #
    # For more information, see [Managed
    # signing](https://docs.aws.amazon.com/AmazonECR/latest/userguide/managed-signing.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    #
    # **Note:**
    #
    # Deleting the signing configuration does not affect existing image
    # signatures.
    json_operation delete_signing_configuration, "DeleteSigningConfiguration", ::AWS::ECR::DeleteSigningConfigurationRequest, ::AWS::ECR::DeleteSigningConfigurationResponse,
      errors: [ServerException, SigningConfigurationNotFoundException, ValidationException]

    # Removes a principal from the pull time update exclusion list for a
    # registry. Once removed, Amazon ECR will resume updating the pull time
    # if the specified principal pulls an image.
    json_operation deregister_pull_time_update_exclusion, "DeregisterPullTimeUpdateExclusion", ::AWS::ECR::DeregisterPullTimeUpdateExclusionRequest, ::AWS::ECR::DeregisterPullTimeUpdateExclusionResponse,
      errors: [ExclusionNotFoundException, InvalidParameterException, LimitExceededException, ServerException, ValidationException]

    # Returns the replication status for a specified image.
    json_operation describe_image_replication_status, "DescribeImageReplicationStatus", ::AWS::ECR::DescribeImageReplicationStatusRequest, ::AWS::ECR::DescribeImageReplicationStatusResponse,
      errors: [ImageNotFoundException, InvalidParameterException, RepositoryNotFoundException, ServerException, ValidationException]

    # Returns metadata about the images in a repository.
    #
    # **Note:**
    #
    # Starting with Docker version 1.9, the Docker client compresses image
    # layers before pushing them to a V2 Docker registry. The output of the
    # `docker images` command shows the uncompressed image size. Therefore,
    # Docker might return a larger image than the image shown in the Amazon
    # Web Services Management Console.
    #
    # **Important:**
    #
    # The new version of Amazon ECR *Basic Scanning* doesn't use the
    # ImageDetail$imageScanFindingsSummary and ImageDetail$imageScanStatus
    # attributes from the API response to return scan results. Use the
    # DescribeImageScanFindings API instead. For more information about
    # Amazon Web Services native basic scanning, see [Scan images for
    # software vulnerabilities in Amazon
    # ECR](https://docs.aws.amazon.com/AmazonECR/latest/userguide/image-scanning.html).
    json_operation describe_images, "DescribeImages", ::AWS::ECR::DescribeImagesRequest, ::AWS::ECR::DescribeImagesResponse,
      errors: [ImageNotFoundException, InvalidParameterException, RepositoryNotFoundException, ServerException]

    # Returns the scan findings for the specified image.
    json_operation describe_image_scan_findings, "DescribeImageScanFindings", ::AWS::ECR::DescribeImageScanFindingsRequest, ::AWS::ECR::DescribeImageScanFindingsResponse,
      errors: [ImageNotFoundException, InvalidParameterException, RepositoryNotFoundException, ScanNotFoundException, ServerException, ValidationException]

    # Returns the signing status for a specified image. If the image matched
    # signing rules that reference different signing profiles, a status is
    # returned for each profile.
    #
    # For more information, see [Managed
    # signing](https://docs.aws.amazon.com/AmazonECR/latest/userguide/managed-signing.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    json_operation describe_image_signing_status, "DescribeImageSigningStatus", ::AWS::ECR::DescribeImageSigningStatusRequest, ::AWS::ECR::DescribeImageSigningStatusResponse,
      errors: [ImageNotFoundException, InvalidParameterException, RepositoryNotFoundException, ServerException, ValidationException]

    # Returns the pull through cache rules for a registry.
    json_operation describe_pull_through_cache_rules, "DescribePullThroughCacheRules", ::AWS::ECR::DescribePullThroughCacheRulesRequest, ::AWS::ECR::DescribePullThroughCacheRulesResponse,
      errors: [InvalidParameterException, PullThroughCacheRuleNotFoundException, ServerException, ValidationException]

    # Describes the settings for a registry. The replication configuration
    # for a repository can be created or updated with the
    # PutReplicationConfiguration API action.
    json_operation describe_registry, "DescribeRegistry", ::AWS::ECR::DescribeRegistryRequest, ::AWS::ECR::DescribeRegistryResponse,
      errors: [InvalidParameterException, ServerException, ValidationException]

    # Returns the status, progress, and per-image results for a replication
    # backfill. The backfill to describe is identified by the
    # `replicationBackfillId` returned by the StartReplicationBackfill
    # operation.
    #
    # **Note:**
    #
    # The per-image results are available only after the replication
    # backfill reaches a terminal status.
    json_operation describe_replication_backfill_results, "DescribeReplicationBackfillResults", ::AWS::ECR::DescribeReplicationBackfillResultsRequest, ::AWS::ECR::DescribeReplicationBackfillResultsResponse,
      errors: [InvalidParameterException, ReplicationBackfillNotFoundException, ServerException, ValidationException]

    # Describes image repositories in a registry.
    json_operation describe_repositories, "DescribeRepositories", ::AWS::ECR::DescribeRepositoriesRequest, ::AWS::ECR::DescribeRepositoriesResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException]

    # Returns details about the repository creation templates in a registry.
    # The `prefixes` request parameter can be used to return the details for
    # a specific repository creation template.
    json_operation describe_repository_creation_templates, "DescribeRepositoryCreationTemplates", ::AWS::ECR::DescribeRepositoryCreationTemplatesRequest, ::AWS::ECR::DescribeRepositoryCreationTemplatesResponse,
      errors: [InvalidParameterException, ServerException, ValidationException]

    # Retrieves the account setting value for the specified setting name.
    json_operation get_account_setting, "GetAccountSetting", ::AWS::ECR::GetAccountSettingRequest, ::AWS::ECR::GetAccountSettingResponse,
      errors: [InvalidParameterException, ServerException, ValidationException]

    # Retrieves an authorization token. An authorization token represents
    # your IAM authentication credentials and can be used to access any
    # Amazon ECR registry that your IAM principal has access to. The
    # authorization token is valid for 12 hours.
    #
    # The `authorizationToken` returned is a base64 encoded string that can
    # be decoded and used in a `docker login` command to authenticate to a
    # registry. The CLI offers an `get-login-password` command that
    # simplifies the login process. For more information, see [Registry
    # authentication](https://docs.aws.amazon.com/AmazonECR/latest/userguide/Registries.html#registry_auth)
    # in the *Amazon Elastic Container Registry User Guide*.
    json_operation get_authorization_token, "GetAuthorizationToken", ::AWS::ECR::GetAuthorizationTokenRequest, ::AWS::ECR::GetAuthorizationTokenResponse,
      errors: [InvalidParameterException, ServerException]

    # Retrieves the pre-signed Amazon S3 download URL corresponding to an
    # image layer. You can only get URLs for image layers that are
    # referenced in an image.
    #
    # When an image is pulled, the GetDownloadUrlForLayer API is called once
    # per image layer that is not already cached.
    #
    # **Note:**
    #
    # This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    json_operation get_download_url_for_layer, "GetDownloadUrlForLayer", ::AWS::ECR::GetDownloadUrlForLayerRequest, ::AWS::ECR::GetDownloadUrlForLayerResponse,
      errors: [InvalidParameterException, LayerInaccessibleException, LayersNotFoundException, RepositoryNotFoundException, ServerException, UnableToGetUpstreamLayerException]

    # Retrieves the lifecycle policy for the specified repository.
    json_operation get_lifecycle_policy, "GetLifecyclePolicy", ::AWS::ECR::GetLifecyclePolicyRequest, ::AWS::ECR::GetLifecyclePolicyResponse,
      errors: [InvalidParameterException, LifecyclePolicyNotFoundException, RepositoryNotFoundException, ServerException, ValidationException]

    # Retrieves the results of the lifecycle policy preview request for the
    # specified repository.
    json_operation get_lifecycle_policy_preview, "GetLifecyclePolicyPreview", ::AWS::ECR::GetLifecyclePolicyPreviewRequest, ::AWS::ECR::GetLifecyclePolicyPreviewResponse,
      errors: [InvalidParameterException, LifecyclePolicyPreviewNotFoundException, RepositoryNotFoundException, ServerException, ValidationException]

    # Retrieves the permissions policy for a registry.
    json_operation get_registry_policy, "GetRegistryPolicy", ::AWS::ECR::GetRegistryPolicyRequest, ::AWS::ECR::GetRegistryPolicyResponse,
      errors: [InvalidParameterException, RegistryPolicyNotFoundException, ServerException, ValidationException]

    # Retrieves the scanning configuration for a registry.
    json_operation get_registry_scanning_configuration, "GetRegistryScanningConfiguration", ::AWS::ECR::GetRegistryScanningConfigurationRequest, ::AWS::ECR::GetRegistryScanningConfigurationResponse,
      errors: [InvalidParameterException, ServerException, ValidationException]

    # Retrieves the repository policy for the specified repository.
    json_operation get_repository_policy, "GetRepositoryPolicy", ::AWS::ECR::GetRepositoryPolicyRequest, ::AWS::ECR::GetRepositoryPolicyResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, RepositoryPolicyNotFoundException, ServerException]

    # Retrieves the registry's signing configuration, which defines rules
    # for automatically signing images using Amazon Web Services Signer.
    #
    # For more information, see [Managed
    # signing](https://docs.aws.amazon.com/AmazonECR/latest/userguide/managed-signing.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    json_operation get_signing_configuration, "GetSigningConfiguration", ::AWS::ECR::GetSigningConfigurationRequest, ::AWS::ECR::GetSigningConfigurationResponse,
      errors: [InvalidParameterException, ServerException, SigningConfigurationNotFoundException, ValidationException]

    # Notifies Amazon ECR that you intend to upload an image layer.
    #
    # When an image is pushed, the InitiateLayerUpload API is called once
    # per image layer that has not already been uploaded. Whether or not an
    # image layer has been uploaded is determined by the
    # BatchCheckLayerAvailability API action.
    #
    # **Note:**
    #
    # This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    json_operation initiate_layer_upload, "InitiateLayerUpload", ::AWS::ECR::InitiateLayerUploadRequest, ::AWS::ECR::InitiateLayerUploadResponse,
      errors: [InvalidParameterException, KmsException, RepositoryNotFoundException, ServerException]

    # Lists the artifacts associated with a specified subject image.
    #
    # **Note:**
    #
    # The IAM principal invoking this operation must have the
    # `ecr:BatchGetImage` permission.
    json_operation list_image_referrers, "ListImageReferrers", ::AWS::ECR::ListImageReferrersRequest, ::AWS::ECR::ListImageReferrersResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException, UnableToListUpstreamImageReferrersException, ValidationException]

    # Lists all the image IDs for the specified repository.
    #
    # You can filter images based on whether or not they are tagged by using
    # the `tagStatus` filter and specifying either `TAGGED`, `UNTAGGED` or
    # `ANY`. For example, you can filter your results to return only
    # `UNTAGGED` images and then pipe that result to a BatchDeleteImage
    # operation to delete them. Or, you can filter your results to return
    # only `TAGGED` images to list all of the tags in your repository.
    json_operation list_images, "ListImages", ::AWS::ECR::ListImagesRequest, ::AWS::ECR::ListImagesResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException]

    # Lists the IAM principals that are excluded from having their image
    # pull times recorded.
    json_operation list_pull_time_update_exclusions, "ListPullTimeUpdateExclusions", ::AWS::ECR::ListPullTimeUpdateExclusionsRequest, ::AWS::ECR::ListPullTimeUpdateExclusionsResponse,
      errors: [InvalidParameterException, LimitExceededException, ServerException, ValidationException]

    # Lists the replication backfills for a registry, including their status
    # and progress.
    #
    # **Note:**
    #
    # Replication backfills that have reached a terminal status are retained
    # for 90 days after they end, after which they are no longer returned.
    json_operation list_replication_backfills, "ListReplicationBackfills", ::AWS::ECR::ListReplicationBackfillsRequest, ::AWS::ECR::ListReplicationBackfillsResponse,
      errors: [InvalidParameterException, ServerException, ValidationException]

    # List the tags for an Amazon ECR resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ECR::ListTagsForResourceRequest, ::AWS::ECR::ListTagsForResourceResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException]

    # Allows you to change the basic scan type version or registry policy
    # scope.
    json_operation put_account_setting, "PutAccountSetting", ::AWS::ECR::PutAccountSettingRequest, ::AWS::ECR::PutAccountSettingResponse,
      errors: [InvalidParameterException, LimitExceededException, ServerException, ValidationException]

    # Creates or updates the image manifest and tags associated with an
    # image.
    #
    # When an image is pushed and all new image layers have been uploaded,
    # the PutImage API is called once to create or update the image manifest
    # and the tags associated with the image.
    #
    # **Note:**
    #
    # This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    json_operation put_image, "PutImage", ::AWS::ECR::PutImageRequest, ::AWS::ECR::PutImageResponse,
      errors: [ImageAlreadyExistsException, ImageDigestDoesNotMatchException, ImageTagAlreadyExistsException, InvalidParameterException, KmsException, LayersNotFoundException, LimitExceededException, ReferencedImagesNotFoundException, RepositoryNotFoundException, ServerException]

    # **Important:**
    #
    # The `PutImageScanningConfiguration` API is being deprecated, in favor
    # of specifying the image scanning configuration at the registry level.
    # For more information, see PutRegistryScanningConfiguration.
    #
    # Updates the image scanning configuration for the specified repository.
    json_operation put_image_scanning_configuration, "PutImageScanningConfiguration", ::AWS::ECR::PutImageScanningConfigurationRequest, ::AWS::ECR::PutImageScanningConfigurationResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException, ValidationException]

    # Updates the image tag mutability settings for the specified
    # repository. For more information, see [Image tag
    # mutability](https://docs.aws.amazon.com/AmazonECR/latest/userguide/image-tag-mutability.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    json_operation put_image_tag_mutability, "PutImageTagMutability", ::AWS::ECR::PutImageTagMutabilityRequest, ::AWS::ECR::PutImageTagMutabilityResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException]

    # Creates or updates the lifecycle policy for the specified repository.
    # For more information, see [Lifecycle policy
    # template](https://docs.aws.amazon.com/AmazonECR/latest/userguide/LifecyclePolicies.html).
    json_operation put_lifecycle_policy, "PutLifecyclePolicy", ::AWS::ECR::PutLifecyclePolicyRequest, ::AWS::ECR::PutLifecyclePolicyResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException, ValidationException]

    # Creates or updates the permissions policy for your registry.
    #
    # A registry policy is used to specify permissions for another Amazon
    # Web Services account and is used when configuring cross-account
    # replication. For more information, see [Registry
    # permissions](https://docs.aws.amazon.com/AmazonECR/latest/userguide/registry-permissions.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    json_operation put_registry_policy, "PutRegistryPolicy", ::AWS::ECR::PutRegistryPolicyRequest, ::AWS::ECR::PutRegistryPolicyResponse,
      errors: [InvalidParameterException, ServerException, ValidationException]

    # Creates or updates the scanning configuration for your private
    # registry.
    json_operation put_registry_scanning_configuration, "PutRegistryScanningConfiguration", ::AWS::ECR::PutRegistryScanningConfigurationRequest, ::AWS::ECR::PutRegistryScanningConfigurationResponse,
      errors: [BlockedByOrganizationPolicyException, InvalidParameterException, ServerException, ValidationException]

    # Creates or updates the replication configuration for a registry. The
    # existing replication configuration for a repository can be retrieved
    # with the DescribeRegistry API action. The first time the
    # PutReplicationConfiguration API is called, a service-linked IAM role
    # is created in your account for the replication process. For more
    # information, see [Using service-linked roles for Amazon
    # ECR](https://docs.aws.amazon.com/AmazonECR/latest/userguide/using-service-linked-roles.html)
    # in the *Amazon Elastic Container Registry User Guide*. For more
    # information on the custom role for replication, see [Creating an IAM
    # role for
    # replication](https://docs.aws.amazon.com/AmazonECR/latest/userguide/replication-creation-templates.html#roles-creatingrole-user-console).
    #
    # **Note:**
    #
    # When configuring cross-account replication, the destination account
    # must grant the source account permission to replicate. This permission
    # is controlled using a registry permissions policy. For more
    # information, see PutRegistryPolicy.
    json_operation put_replication_configuration, "PutReplicationConfiguration", ::AWS::ECR::PutReplicationConfigurationRequest, ::AWS::ECR::PutReplicationConfigurationResponse,
      errors: [InvalidParameterException, ServerException, ValidationException]

    # Creates or updates the registry's signing configuration, which defines
    # rules for automatically signing images with Amazon Web Services
    # Signer.
    #
    # For more information, see [Managed
    # signing](https://docs.aws.amazon.com/AmazonECR/latest/userguide/managed-signing.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    #
    # **Note:**
    #
    # To successfully generate a signature, the IAM principal pushing images
    # must have permission to sign payloads with the Amazon Web Services
    # Signer signing profile referenced in the signing configuration.
    json_operation put_signing_configuration, "PutSigningConfiguration", ::AWS::ECR::PutSigningConfigurationRequest, ::AWS::ECR::PutSigningConfigurationResponse,
      errors: [InvalidParameterException, ServerException, ValidationException]

    # Adds an IAM principal to the pull time update exclusion list for a
    # registry. Amazon ECR will not record the pull time if an excluded
    # principal pulls an image.
    json_operation register_pull_time_update_exclusion, "RegisterPullTimeUpdateExclusion", ::AWS::ECR::RegisterPullTimeUpdateExclusionRequest, ::AWS::ECR::RegisterPullTimeUpdateExclusionResponse,
      errors: [ExclusionAlreadyExistsException, InvalidParameterException, LimitExceededException, ServerException, ValidationException]

    # Applies a repository policy to the specified repository to control
    # access permissions. For more information, see [Amazon ECR Repository
    # policies](https://docs.aws.amazon.com/AmazonECR/latest/userguide/repository-policies.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    json_operation set_repository_policy, "SetRepositoryPolicy", ::AWS::ECR::SetRepositoryPolicyRequest, ::AWS::ECR::SetRepositoryPolicyResponse,
      errors: [InvalidParameterException, RepositoryNotFoundException, ServerException]

    # Starts a basic image vulnerability scan.
    #
    # A basic image scan can only be started once per 24 hours on an
    # individual image. This limit includes if an image was scanned on
    # initial push. You can start up to 100,000 basic scans per 24 hours.
    # This limit includes both scans on initial push and scans initiated by
    # the StartImageScan API. For more information, see [Basic
    # scanning](https://docs.aws.amazon.com/AmazonECR/latest/userguide/image-scanning-basic.html)
    # in the *Amazon Elastic Container Registry User Guide*.
    json_operation start_image_scan, "StartImageScan", ::AWS::ECR::StartImageScanRequest, ::AWS::ECR::StartImageScanResponse,
      errors: [ImageArchivedException, ImageNotFoundException, InvalidParameterException, LimitExceededException, RepositoryNotFoundException, ServerException, UnsupportedImageTypeException, ValidationException]

    # Starts a preview of a lifecycle policy for the specified repository.
    # This allows you to see the results before associating the lifecycle
    # policy with the repository.
    json_operation start_lifecycle_policy_preview, "StartLifecyclePolicyPreview", ::AWS::ECR::StartLifecyclePolicyPreviewRequest, ::AWS::ECR::StartLifecyclePolicyPreviewResponse,
      errors: [InvalidParameterException, LifecyclePolicyNotFoundException, LifecyclePolicyPreviewInProgressException, RepositoryNotFoundException, ServerException, ValidationException]

    # Starts a replication backfill for a registry. A replication backfill
    # replicates a registry's existing images that match its replication
    # configuration to the specified destination. Use the
    # DescribeReplicationBackfillResults operation to monitor the progress
    # of a replication backfill, and to retrieve its per-image results after
    # it reaches a terminal status.
    #
    # **Note:**
    #
    # The destination must already be configured in the registry's
    # replication configuration.
    #
    # **Note:**
    #
    # Only one replication backfill can be in progress for a given
    # destination Region at a time. Starting a replication backfill for a
    # destination Region that already has one in progress fails with a
    # `ReplicationBackfillInProgressException`. In addition, a registry can
    # have at most 10 replication backfills in progress at once. Starting a
    # replication backfill that would exceed this limit fails with a
    # `LimitExceededException`.
    json_operation start_replication_backfill, "StartReplicationBackfill", ::AWS::ECR::StartReplicationBackfillRequest, ::AWS::ECR::StartReplicationBackfillResponse,
      errors: [InvalidParameterException, LimitExceededException, ReplicationBackfillInProgressException, ServerException, ValidationException]

    # Stops an in progress replication backfill for a registry. The backfill
    # to stop is identified by the `replicationBackfillId` returned by the
    # StartReplicationBackfill operation.
    #
    # **Note:**
    #
    # Images that have already been replicated are not affected, and
    # replications that are already in progress continue to completion.
    json_operation stop_replication_backfill, "StopReplicationBackfill", ::AWS::ECR::StopReplicationBackfillRequest, ::AWS::ECR::StopReplicationBackfillResponse,
      errors: [InvalidParameterException, ReplicationBackfillInvalidStatusException, ReplicationBackfillNotFoundException, ServerException, ValidationException]

    # Adds specified tags to a resource with the specified ARN. Existing
    # tags on a resource are not changed if they are not specified in the
    # request parameters.
    json_operation tag_resource, "TagResource", ::AWS::ECR::TagResourceRequest, ::AWS::ECR::TagResourceResponse,
      errors: [InvalidParameterException, InvalidTagParameterException, RepositoryNotFoundException, ServerException, TooManyTagsException]

    # Deletes specified tags from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::ECR::UntagResourceRequest, ::AWS::ECR::UntagResourceResponse,
      errors: [InvalidParameterException, InvalidTagParameterException, RepositoryNotFoundException, ServerException, TooManyTagsException]

    # Transitions an image between storage classes. You can transition
    # images from Amazon ECR standard storage class to Amazon ECR archival
    # storage class for long-term storage, or restore archived images back
    # to Amazon ECR standard.
    json_operation update_image_storage_class, "UpdateImageStorageClass", ::AWS::ECR::UpdateImageStorageClassRequest, ::AWS::ECR::UpdateImageStorageClassResponse,
      errors: [ImageNotFoundException, ImageStorageClassUpdateNotSupportedException, InvalidParameterException, RepositoryNotFoundException, ServerException, ValidationException]

    # Updates an existing pull through cache rule.
    json_operation update_pull_through_cache_rule, "UpdatePullThroughCacheRule", ::AWS::ECR::UpdatePullThroughCacheRuleRequest, ::AWS::ECR::UpdatePullThroughCacheRuleResponse,
      errors: [InvalidParameterException, PullThroughCacheRuleNotFoundException, SecretNotFoundException, ServerException, UnableToAccessSecretException, UnableToDecryptSecretValueException, ValidationException]

    # Updates an existing repository creation template.
    json_operation update_repository_creation_template, "UpdateRepositoryCreationTemplate", ::AWS::ECR::UpdateRepositoryCreationTemplateRequest, ::AWS::ECR::UpdateRepositoryCreationTemplateResponse,
      errors: [InvalidParameterException, ServerException, TemplateNotFoundException, ValidationException]

    # Uploads an image layer part to Amazon ECR.
    #
    # When an image is pushed, each new image layer is uploaded in parts.
    # The maximum size of each image layer part can be 20971520 bytes (or
    # about 20MB). The UploadLayerPart API is called once per each new image
    # layer part.
    #
    # **Note:**
    #
    # This operation is used by the Amazon ECR proxy and is not generally
    # used by customers for pulling and pushing images. In most cases, you
    # should use the `docker` CLI to pull, tag, and push images.
    json_operation upload_layer_part, "UploadLayerPart", ::AWS::ECR::UploadLayerPartRequest, ::AWS::ECR::UploadLayerPartResponse,
      errors: [InvalidLayerPartException, InvalidParameterException, KmsException, LimitExceededException, RepositoryNotFoundException, ServerException, UploadNotFoundException]

    # Validates an existing pull through cache rule for an upstream registry
    # that requires authentication. This will retrieve the contents of the
    # Amazon Web Services Secrets Manager secret, verify the syntax, and
    # then validate that authentication to the upstream registry is
    # successful.
    json_operation validate_pull_through_cache_rule, "ValidatePullThroughCacheRule", ::AWS::ECR::ValidatePullThroughCacheRuleRequest, ::AWS::ECR::ValidatePullThroughCacheRuleResponse,
      errors: [InvalidParameterException, PullThroughCacheRuleNotFoundException, ServerException, ValidationException]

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

    def describe_pull_through_cache_rules_pages(input : DescribePullThroughCacheRulesRequest) : ::Iterator(DescribePullThroughCacheRulesResponse)
      Paginators::DescribePullThroughCacheRules.new(self, input)
    end

    define_kwargs_overload(:describe_pull_through_cache_rules_pages, DescribePullThroughCacheRulesRequest, ::Iterator(DescribePullThroughCacheRulesResponse))

    def describe_pull_through_cache_rules_each_item(input : DescribePullThroughCacheRulesRequest) : ::Iterator(PullThroughCacheRule)
      describe_pull_through_cache_rules_pages(input).flat_map do |page|
        page.pull_through_cache_rules || ::Array(PullThroughCacheRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_pull_through_cache_rules_each_item, DescribePullThroughCacheRulesRequest, ::Iterator(PullThroughCacheRule))

    def describe_replication_backfill_results_pages(input : DescribeReplicationBackfillResultsRequest) : ::Iterator(DescribeReplicationBackfillResultsResponse)
      Paginators::DescribeReplicationBackfillResults.new(self, input)
    end

    define_kwargs_overload(:describe_replication_backfill_results_pages, DescribeReplicationBackfillResultsRequest, ::Iterator(DescribeReplicationBackfillResultsResponse))

    def describe_replication_backfill_results_each_item(input : DescribeReplicationBackfillResultsRequest) : ::Iterator(ReplicationBackfillResult)
      describe_replication_backfill_results_pages(input).flat_map do |page|
        page.results || ::Array(ReplicationBackfillResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_backfill_results_each_item, DescribeReplicationBackfillResultsRequest, ::Iterator(ReplicationBackfillResult))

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

    def describe_repository_creation_templates_pages(input : DescribeRepositoryCreationTemplatesRequest) : ::Iterator(DescribeRepositoryCreationTemplatesResponse)
      Paginators::DescribeRepositoryCreationTemplates.new(self, input)
    end

    define_kwargs_overload(:describe_repository_creation_templates_pages, DescribeRepositoryCreationTemplatesRequest, ::Iterator(DescribeRepositoryCreationTemplatesResponse))

    def describe_repository_creation_templates_each_item(input : DescribeRepositoryCreationTemplatesRequest) : ::Iterator(RepositoryCreationTemplate)
      describe_repository_creation_templates_pages(input).flat_map do |page|
        page.repository_creation_templates || ::Array(RepositoryCreationTemplate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_repository_creation_templates_each_item, DescribeRepositoryCreationTemplatesRequest, ::Iterator(RepositoryCreationTemplate))

    def get_lifecycle_policy_preview_pages(input : GetLifecyclePolicyPreviewRequest) : ::Iterator(GetLifecyclePolicyPreviewResponse)
      Paginators::GetLifecyclePolicyPreview.new(self, input)
    end

    define_kwargs_overload(:get_lifecycle_policy_preview_pages, GetLifecyclePolicyPreviewRequest, ::Iterator(GetLifecyclePolicyPreviewResponse))

    def get_lifecycle_policy_preview_each_item(input : GetLifecyclePolicyPreviewRequest) : ::Iterator(LifecyclePolicyPreviewResult)
      get_lifecycle_policy_preview_pages(input).flat_map do |page|
        page.preview_results || ::Array(LifecyclePolicyPreviewResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_lifecycle_policy_preview_each_item, GetLifecyclePolicyPreviewRequest, ::Iterator(LifecyclePolicyPreviewResult))

    def list_images_pages(input : ListImagesRequest) : ::Iterator(ListImagesResponse)
      Paginators::ListImages.new(self, input)
    end

    define_kwargs_overload(:list_images_pages, ListImagesRequest, ::Iterator(ListImagesResponse))

    def list_images_each_item(input : ListImagesRequest) : ::Iterator(ImageIdentifier)
      list_images_pages(input).flat_map do |page|
        page.image_ids || ::Array(ImageIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_images_each_item, ListImagesRequest, ::Iterator(ImageIdentifier))

    def list_replication_backfills_pages(input : ListReplicationBackfillsRequest) : ::Iterator(ListReplicationBackfillsResponse)
      Paginators::ListReplicationBackfills.new(self, input)
    end

    define_kwargs_overload(:list_replication_backfills_pages, ListReplicationBackfillsRequest, ::Iterator(ListReplicationBackfillsResponse))

    def list_replication_backfills_each_item(input : ListReplicationBackfillsRequest) : ::Iterator(ReplicationBackfillSummary)
      list_replication_backfills_pages(input).flat_map do |page|
        page.backfills || ::Array(ReplicationBackfillSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_replication_backfills_each_item, ListReplicationBackfillsRequest, ::Iterator(ReplicationBackfillSummary))

    # Wait until an image scan is complete and findings can be accessed
    def wait_until_image_scan_complete(input : DescribeImageScanFindingsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeImageScanFindingsResponse
      AWS::Waiters.poll(
        waiter_name: "ImageScanComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_scan_status).try(&.status).try { |__v| __v.to_s == "FAILED" }))))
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

    # Wait until a lifecycle policy preview request is complete and results
    # can be accessed
    def wait_until_lifecycle_policy_preview_complete(input : GetLifecyclePolicyPreviewRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetLifecyclePolicyPreviewResponse
      AWS::Waiters.poll(
        waiter_name: "LifecyclePolicyPreviewComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetLifecyclePolicyPreviewResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_lifecycle_policy_preview(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetLifecyclePolicyPreviewResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_lifecycle_policy_preview_complete, GetLifecyclePolicyPreviewRequest, GetLifecyclePolicyPreviewResponse)
    OPERATIONS = {
      {name: :batch_check_layer_availability, input: BatchCheckLayerAvailabilityRequest, output: BatchCheckLayerAvailabilityResponse, kind: :request},
      {name: :batch_delete_image, input: BatchDeleteImageRequest, output: BatchDeleteImageResponse, kind: :request},
      {name: :batch_get_image, input: BatchGetImageRequest, output: BatchGetImageResponse, kind: :request},
      {name: :batch_get_repository_scanning_configuration, input: BatchGetRepositoryScanningConfigurationRequest, output: BatchGetRepositoryScanningConfigurationResponse, kind: :request},
      {name: :complete_layer_upload, input: CompleteLayerUploadRequest, output: CompleteLayerUploadResponse, kind: :request},
      {name: :create_pull_through_cache_rule, input: CreatePullThroughCacheRuleRequest, output: CreatePullThroughCacheRuleResponse, kind: :request},
      {name: :create_repository, input: CreateRepositoryRequest, output: CreateRepositoryResponse, kind: :request},
      {name: :create_repository_creation_template, input: CreateRepositoryCreationTemplateRequest, output: CreateRepositoryCreationTemplateResponse, kind: :request},
      {name: :delete_lifecycle_policy, input: DeleteLifecyclePolicyRequest, output: DeleteLifecyclePolicyResponse, kind: :request},
      {name: :delete_pull_through_cache_rule, input: DeletePullThroughCacheRuleRequest, output: DeletePullThroughCacheRuleResponse, kind: :request},
      {name: :delete_registry_policy, input: DeleteRegistryPolicyRequest, output: DeleteRegistryPolicyResponse, kind: :request},
      {name: :delete_repository, input: DeleteRepositoryRequest, output: DeleteRepositoryResponse, kind: :request},
      {name: :delete_repository_creation_template, input: DeleteRepositoryCreationTemplateRequest, output: DeleteRepositoryCreationTemplateResponse, kind: :request},
      {name: :delete_repository_policy, input: DeleteRepositoryPolicyRequest, output: DeleteRepositoryPolicyResponse, kind: :request},
      {name: :delete_signing_configuration, input: DeleteSigningConfigurationRequest, output: DeleteSigningConfigurationResponse, kind: :request},
      {name: :deregister_pull_time_update_exclusion, input: DeregisterPullTimeUpdateExclusionRequest, output: DeregisterPullTimeUpdateExclusionResponse, kind: :request},
      {name: :describe_image_replication_status, input: DescribeImageReplicationStatusRequest, output: DescribeImageReplicationStatusResponse, kind: :request},
      {name: :describe_images, input: DescribeImagesRequest, output: DescribeImagesResponse, kind: :request},
      {name: :describe_image_scan_findings, input: DescribeImageScanFindingsRequest, output: DescribeImageScanFindingsResponse, kind: :request},
      {name: :describe_image_signing_status, input: DescribeImageSigningStatusRequest, output: DescribeImageSigningStatusResponse, kind: :request},
      {name: :describe_pull_through_cache_rules, input: DescribePullThroughCacheRulesRequest, output: DescribePullThroughCacheRulesResponse, kind: :request},
      {name: :describe_registry, input: DescribeRegistryRequest, output: DescribeRegistryResponse, kind: :request},
      {name: :describe_replication_backfill_results, input: DescribeReplicationBackfillResultsRequest, output: DescribeReplicationBackfillResultsResponse, kind: :request},
      {name: :describe_repositories, input: DescribeRepositoriesRequest, output: DescribeRepositoriesResponse, kind: :request},
      {name: :describe_repository_creation_templates, input: DescribeRepositoryCreationTemplatesRequest, output: DescribeRepositoryCreationTemplatesResponse, kind: :request},
      {name: :get_account_setting, input: GetAccountSettingRequest, output: GetAccountSettingResponse, kind: :request},
      {name: :get_authorization_token, input: GetAuthorizationTokenRequest, output: GetAuthorizationTokenResponse, kind: :request},
      {name: :get_download_url_for_layer, input: GetDownloadUrlForLayerRequest, output: GetDownloadUrlForLayerResponse, kind: :request},
      {name: :get_lifecycle_policy, input: GetLifecyclePolicyRequest, output: GetLifecyclePolicyResponse, kind: :request},
      {name: :get_lifecycle_policy_preview, input: GetLifecyclePolicyPreviewRequest, output: GetLifecyclePolicyPreviewResponse, kind: :request},
      {name: :get_registry_policy, input: GetRegistryPolicyRequest, output: GetRegistryPolicyResponse, kind: :request},
      {name: :get_registry_scanning_configuration, input: GetRegistryScanningConfigurationRequest, output: GetRegistryScanningConfigurationResponse, kind: :request},
      {name: :get_repository_policy, input: GetRepositoryPolicyRequest, output: GetRepositoryPolicyResponse, kind: :request},
      {name: :get_signing_configuration, input: GetSigningConfigurationRequest, output: GetSigningConfigurationResponse, kind: :request},
      {name: :initiate_layer_upload, input: InitiateLayerUploadRequest, output: InitiateLayerUploadResponse, kind: :request},
      {name: :list_image_referrers, input: ListImageReferrersRequest, output: ListImageReferrersResponse, kind: :request},
      {name: :list_images, input: ListImagesRequest, output: ListImagesResponse, kind: :request},
      {name: :list_pull_time_update_exclusions, input: ListPullTimeUpdateExclusionsRequest, output: ListPullTimeUpdateExclusionsResponse, kind: :request},
      {name: :list_replication_backfills, input: ListReplicationBackfillsRequest, output: ListReplicationBackfillsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_account_setting, input: PutAccountSettingRequest, output: PutAccountSettingResponse, kind: :request},
      {name: :put_image, input: PutImageRequest, output: PutImageResponse, kind: :request},
      {name: :put_image_scanning_configuration, input: PutImageScanningConfigurationRequest, output: PutImageScanningConfigurationResponse, kind: :request},
      {name: :put_image_tag_mutability, input: PutImageTagMutabilityRequest, output: PutImageTagMutabilityResponse, kind: :request},
      {name: :put_lifecycle_policy, input: PutLifecyclePolicyRequest, output: PutLifecyclePolicyResponse, kind: :request},
      {name: :put_registry_policy, input: PutRegistryPolicyRequest, output: PutRegistryPolicyResponse, kind: :request},
      {name: :put_registry_scanning_configuration, input: PutRegistryScanningConfigurationRequest, output: PutRegistryScanningConfigurationResponse, kind: :request},
      {name: :put_replication_configuration, input: PutReplicationConfigurationRequest, output: PutReplicationConfigurationResponse, kind: :request},
      {name: :put_signing_configuration, input: PutSigningConfigurationRequest, output: PutSigningConfigurationResponse, kind: :request},
      {name: :register_pull_time_update_exclusion, input: RegisterPullTimeUpdateExclusionRequest, output: RegisterPullTimeUpdateExclusionResponse, kind: :request},
      {name: :set_repository_policy, input: SetRepositoryPolicyRequest, output: SetRepositoryPolicyResponse, kind: :request},
      {name: :start_image_scan, input: StartImageScanRequest, output: StartImageScanResponse, kind: :request},
      {name: :start_lifecycle_policy_preview, input: StartLifecyclePolicyPreviewRequest, output: StartLifecyclePolicyPreviewResponse, kind: :request},
      {name: :start_replication_backfill, input: StartReplicationBackfillRequest, output: StartReplicationBackfillResponse, kind: :request},
      {name: :stop_replication_backfill, input: StopReplicationBackfillRequest, output: StopReplicationBackfillResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_image_storage_class, input: UpdateImageStorageClassRequest, output: UpdateImageStorageClassResponse, kind: :request},
      {name: :update_pull_through_cache_rule, input: UpdatePullThroughCacheRuleRequest, output: UpdatePullThroughCacheRuleResponse, kind: :request},
      {name: :update_repository_creation_template, input: UpdateRepositoryCreationTemplateRequest, output: UpdateRepositoryCreationTemplateResponse, kind: :request},
      {name: :upload_layer_part, input: UploadLayerPartRequest, output: UploadLayerPartResponse, kind: :request},
      {name: :validate_pull_through_cache_rule, input: ValidatePullThroughCacheRuleRequest, output: ValidatePullThroughCacheRuleResponse, kind: :request},
    }
  end
end
