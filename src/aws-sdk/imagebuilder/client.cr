require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Imagebuilder
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("imagebuilder", config, sdk_id: "imagebuilder")
    end

    # Cancels the creation of an image. This operation can only be used on
    # 			images in a non-terminal state. Cancellation is asynchronous: the
    # request 			returns immediately, then Image Builder stops the running
    # build and moves the image 			to the `CANCELLED` state. Output
    # resources that the build already 			created, such as AMIs and
    # snapshots, aren't removed.
    rest_operation cancel_image_creation, "CancelImageCreation", ::AWS::Imagebuilder::CancelImageCreationRequest, ::AWS::Imagebuilder::CancelImageCreationResponse, "PUT", "/CancelImageCreation",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceInUseException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    # Cancels a lifecycle execution – a single run of lifecycle actions
    # that a 			lifecycle policy or a StartResourceStateUpdate request
    # 			started. You can only cancel an execution that hasn't reached a
    # 			terminal state. Cancellation is asynchronous and doesn't undo
    # 			completed lifecycle actions.
    rest_operation cancel_lifecycle_execution, "CancelLifecycleExecution", ::AWS::Imagebuilder::CancelLifecycleExecutionRequest, ::AWS::Imagebuilder::CancelLifecycleExecutionResponse, "PUT", "/CancelLifecycleExecution",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceInUseException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a new component that can be used to build, validate, test, and
    # assess your 			image. The component is based on a YAML document that
    # you specify using exactly one of 			the following methods:
    #
    # - Inline, using the `data` property in the request body.
    # - A URL that points to a YAML document file stored in Amazon S3, using
    #   the `uri` property in the request body.
    #
    # Image Builder determines the component type from the document. If the
    # document 			contains a single phase named `test`, the component type
    # is 			`TEST`. Otherwise, the component type is `BUILD`.
    rest_operation create_component, "CreateComponent", ::AWS::Imagebuilder::CreateComponentRequest, ::AWS::Imagebuilder::CreateComponentResponse, "PUT", "/CreateComponent",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, DryRunOperationException, ForbiddenException, IdempotentParameterMismatchException, InvalidParameterCombinationException, InvalidRequestException, InvalidVersionNumberException, ResourceInUseException, ServiceException, ServiceQuotaExceededException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a new container recipe. Container recipes define how images
    # are configured, 			tested, and assessed.
    rest_operation create_container_recipe, "CreateContainerRecipe", ::AWS::Imagebuilder::CreateContainerRecipeRequest, ::AWS::Imagebuilder::CreateContainerRecipeResponse, "PUT", "/CreateContainerRecipe",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, DryRunOperationException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, InvalidVersionNumberException, ResourceAlreadyExistsException, ResourceInUseException, ServiceException, ServiceQuotaExceededException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a new distribution configuration. Distribution configurations
    # define 			and configure the outputs for your images, including the
    # target Regions, 			accounts, and settings for each Region.
    rest_operation create_distribution_configuration, "CreateDistributionConfiguration", ::AWS::Imagebuilder::CreateDistributionConfigurationRequest, ::AWS::Imagebuilder::CreateDistributionConfigurationResponse, "PUT", "/CreateDistributionConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, DryRunOperationException, ForbiddenException, IdempotentParameterMismatchException, InvalidParameterCombinationException, InvalidRequestException, ResourceAlreadyExistsException, ResourceInUseException, ServiceException, ServiceQuotaExceededException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a new image along with all configured output resources defined
    # in the 			distribution configuration. You must specify exactly one
    # recipe for your image, using 			either a `containerRecipeArn` or an
    # `imageRecipeArn`.
    #
    # The response returns as soon as Image Builder creates the new image
    # resource. 			The image build process runs asynchronously. To check its
    # progress, call
    # 			[GetImage](https://docs.aws.amazon.com/imagebuilder/latest/APIReference/API_GetImage.html)
    # and check the image status.
    rest_operation create_image, "CreateImage", ::AWS::Imagebuilder::CreateImageRequest, ::AWS::Imagebuilder::CreateImageResponse, "PUT", "/CreateImage",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceInUseException, ServiceException, ServiceQuotaExceededException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a new image pipeline. Use image pipelines to automate the
    # creation and 			distribution of images. You must specify exactly one
    # recipe for the pipeline, 			using either a `containerRecipeArn` or an
    # 			`imageRecipeArn`.
    rest_operation create_image_pipeline, "CreateImagePipeline", ::AWS::Imagebuilder::CreateImagePipelineRequest, ::AWS::Imagebuilder::CreateImagePipelineResponse, "PUT", "/CreateImagePipeline",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, DryRunOperationException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceAlreadyExistsException, ResourceInUseException, ServiceException, ServiceQuotaExceededException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a new image recipe. Image recipes define how images are
    # configured, tested, 			and assessed.
    rest_operation create_image_recipe, "CreateImageRecipe", ::AWS::Imagebuilder::CreateImageRecipeRequest, ::AWS::Imagebuilder::CreateImageRecipeResponse, "PUT", "/CreateImageRecipe",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, DryRunOperationException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, InvalidVersionNumberException, ResourceAlreadyExistsException, ResourceInUseException, ServiceException, ServiceQuotaExceededException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a new infrastructure configuration. An infrastructure
    # configuration defines 			the environment in which your image will be
    # built and tested.
    rest_operation create_infrastructure_configuration, "CreateInfrastructureConfiguration", ::AWS::Imagebuilder::CreateInfrastructureConfigurationRequest, ::AWS::Imagebuilder::CreateInfrastructureConfigurationResponse, "PUT", "/CreateInfrastructureConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, DryRunOperationException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceAlreadyExistsException, ResourceInUseException, ServiceException, ServiceQuotaExceededException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a lifecycle policy resource.
    rest_operation create_lifecycle_policy, "CreateLifecyclePolicy", ::AWS::Imagebuilder::CreateLifecyclePolicyRequest, ::AWS::Imagebuilder::CreateLifecyclePolicyResponse, "PUT", "/CreateLifecyclePolicy",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, DryRunOperationException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceAlreadyExistsException, ResourceInUseException, ServiceException, ServiceQuotaExceededException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a new workflow or a new version of an existing workflow. If a
    # workflow 			with the same name and semantic version already exists,
    # and your request changes 			its configuration, Image Builder creates a
    # new build version. 			If the configuration is identical to the latest
    # build version, the request 			fails because that workflow
    # configuration already exists.
    rest_operation create_workflow, "CreateWorkflow", ::AWS::Imagebuilder::CreateWorkflowRequest, ::AWS::Imagebuilder::CreateWorkflowResponse, "PUT", "/CreateWorkflow",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, DryRunOperationException, ForbiddenException, IdempotentParameterMismatchException, InvalidParameterCombinationException, InvalidRequestException, InvalidVersionNumberException, ResourceInUseException, ServiceException, ServiceQuotaExceededException, ServiceUnavailableException],
      idempotency_token: true

    # Deletes a component build version. The request fails with
    # 			`ResourceDependencyException` if an image recipe or container
    # 			recipe references this component version. It also fails if the
    # component 			build version is shared with other accounts.
    rest_operation delete_component, "DeleteComponent", ::AWS::Imagebuilder::DeleteComponentRequest, ::AWS::Imagebuilder::DeleteComponentResponse, "DELETE", "/DeleteComponent",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ResourceDependencyException, ServiceException, ServiceUnavailableException]

    # Deletes a container recipe. The request fails with
    # 			`ResourceDependencyException` if the recipe is shared with other
    # 			accounts, or if an image pipeline references it.
    rest_operation delete_container_recipe, "DeleteContainerRecipe", ::AWS::Imagebuilder::DeleteContainerRecipeRequest, ::AWS::Imagebuilder::DeleteContainerRecipeResponse, "DELETE", "/DeleteContainerRecipe",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ResourceDependencyException, ServiceException, ServiceUnavailableException]

    # Deletes a distribution configuration. You can't delete a configuration
    # 			that an image pipeline still references. The request fails with
    # 			`ResourceDependencyException`. Update or delete the referencing
    # 			pipelines first.
    rest_operation delete_distribution_configuration, "DeleteDistributionConfiguration", ::AWS::Imagebuilder::DeleteDistributionConfigurationRequest, ::AWS::Imagebuilder::DeleteDistributionConfigurationResponse, "DELETE", "/DeleteDistributionConfiguration",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ResourceDependencyException, ServiceException, ServiceUnavailableException]

    # Deletes an Image Builder image resource. This does not delete any EC2
    # AMIs or ECR container 			images that are created during the image
    # build process. You must clean those up 			separately, using the
    # appropriate Amazon EC2 or Amazon ECR console actions, or API or CLI
    # 			commands.
    #
    # The request fails with `ResourceDependencyException` if the image
    # 			is shared with other accounts, or if other resources depend on it.
    # It also 			fails while the image build is still running. Cancel an
    # in-progress build 			with CancelImageCreation before you delete the
    # image.
    #
    # - To deregister an EC2 Linux AMI, see [Deregister your Linux
    #   AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/deregister-ami.html)
    #   in the *Amazon EC2 User Guide* .
    # - To deregister an EC2 Windows AMI, see [Deregister your Windows
    #   AMI](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/deregister-ami.html)
    #   in the *Amazon EC2 Windows Guide* .
    # - To delete a container image from Amazon ECR, see [Deleting an
    #   image](https://docs.aws.amazon.com/AmazonECR/latest/userguide/delete_image.html)
    #   in the *Amazon ECR User Guide*.
    rest_operation delete_image, "DeleteImage", ::AWS::Imagebuilder::DeleteImageRequest, ::AWS::Imagebuilder::DeleteImageResponse, "DELETE", "/DeleteImage",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ResourceDependencyException, ServiceException, ServiceUnavailableException]

    # Deletes an image pipeline. Images that the pipeline created aren't
    # 			deleted - remove those separately with DeleteImage. You 			can
    # delete a pipeline while a build that it started is still running. The
    # 			build continues independently.
    rest_operation delete_image_pipeline, "DeleteImagePipeline", ::AWS::Imagebuilder::DeleteImagePipelineRequest, ::AWS::Imagebuilder::DeleteImagePipelineResponse, "DELETE", "/DeleteImagePipeline",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ResourceDependencyException, ServiceException, ServiceUnavailableException]

    # Deletes an image recipe.
    rest_operation delete_image_recipe, "DeleteImageRecipe", ::AWS::Imagebuilder::DeleteImageRecipeRequest, ::AWS::Imagebuilder::DeleteImageRecipeResponse, "DELETE", "/DeleteImageRecipe",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ResourceDependencyException, ServiceException, ServiceUnavailableException]

    # Deletes an infrastructure configuration. You can't delete a
    # configuration 			that an image pipeline still references. The request
    # fails with 			`ResourceDependencyException`. Update or delete the
    # referencing 			pipelines first.
    rest_operation delete_infrastructure_configuration, "DeleteInfrastructureConfiguration", ::AWS::Imagebuilder::DeleteInfrastructureConfigurationRequest, ::AWS::Imagebuilder::DeleteInfrastructureConfigurationResponse, "DELETE", "/DeleteInfrastructureConfiguration",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ResourceDependencyException, ServiceException, ServiceUnavailableException]

    # Deletes the specified lifecycle policy resource. Deleting the policy
    # removes 			its schedule, so no further lifecycle runs occur for that
    # policy. If a 			lifecycle execution is in progress for the policy,
    # Image Builder cancels it. Deletion 			doesn't revert actions that the
    # policy already applied to your 			resources.
    rest_operation delete_lifecycle_policy, "DeleteLifecyclePolicy", ::AWS::Imagebuilder::DeleteLifecyclePolicyRequest, ::AWS::Imagebuilder::DeleteLifecyclePolicyResponse, "DELETE", "/DeleteLifecyclePolicy",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ResourceDependencyException, ServiceException, ServiceUnavailableException]

    # Deletes a specific workflow resource. You can't delete a workflow
    # build 			version while an image pipeline references it. The request
    # fails with 			`ResourceDependencyException`.
    rest_operation delete_workflow, "DeleteWorkflow", ::AWS::Imagebuilder::DeleteWorkflowRequest, ::AWS::Imagebuilder::DeleteWorkflowResponse, "DELETE", "/DeleteWorkflow",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ResourceDependencyException, ServiceException, ServiceUnavailableException]

    # Distributes an existing AMI to target Regions and accounts without
    # running 			the full image build process. This operation only runs the
    # distribution 			phase on an image that has already been built.
    rest_operation distribute_image, "DistributeImage", ::AWS::Imagebuilder::DistributeImageRequest, ::AWS::Imagebuilder::DistributeImageResponse, "PUT", "/DistributeImage",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ServiceUnavailableException, TooManyRequestsException],
      idempotency_token: true

    # Retrieves a component object.
    rest_operation get_component, "GetComponent", ::AWS::Imagebuilder::GetComponentRequest, ::AWS::Imagebuilder::GetComponentResponse, "GET", "/GetComponent",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves a component policy.
    rest_operation get_component_policy, "GetComponentPolicy", ::AWS::Imagebuilder::GetComponentPolicyRequest, ::AWS::Imagebuilder::GetComponentPolicyResponse, "GET", "/GetComponentPolicy",
      errors: [CallRateLimitExceededException, ForbiddenException, InvalidRequestException, ResourceNotFoundException, ServiceException, ServiceUnavailableException]

    # Retrieves a container recipe.
    rest_operation get_container_recipe, "GetContainerRecipe", ::AWS::Imagebuilder::GetContainerRecipeRequest, ::AWS::Imagebuilder::GetContainerRecipeResponse, "GET", "/GetContainerRecipe",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves the policy for a container recipe.
    rest_operation get_container_recipe_policy, "GetContainerRecipePolicy", ::AWS::Imagebuilder::GetContainerRecipePolicyRequest, ::AWS::Imagebuilder::GetContainerRecipePolicyResponse, "GET", "/GetContainerRecipePolicy",
      errors: [CallRateLimitExceededException, ForbiddenException, InvalidRequestException, ResourceNotFoundException, ServiceException, ServiceUnavailableException]

    # Retrieves a distribution configuration.
    rest_operation get_distribution_configuration, "GetDistributionConfiguration", ::AWS::Imagebuilder::GetDistributionConfigurationRequest, ::AWS::Imagebuilder::GetDistributionConfigurationResponse, "GET", "/GetDistributionConfiguration",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves an image.
    rest_operation get_image, "GetImage", ::AWS::Imagebuilder::GetImageRequest, ::AWS::Imagebuilder::GetImageResponse, "GET", "/GetImage",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves an image pipeline.
    rest_operation get_image_pipeline, "GetImagePipeline", ::AWS::Imagebuilder::GetImagePipelineRequest, ::AWS::Imagebuilder::GetImagePipelineResponse, "GET", "/GetImagePipeline",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves an image policy.
    rest_operation get_image_policy, "GetImagePolicy", ::AWS::Imagebuilder::GetImagePolicyRequest, ::AWS::Imagebuilder::GetImagePolicyResponse, "GET", "/GetImagePolicy",
      errors: [CallRateLimitExceededException, ForbiddenException, InvalidRequestException, ResourceNotFoundException, ServiceException, ServiceUnavailableException]

    # Retrieves an image recipe.
    rest_operation get_image_recipe, "GetImageRecipe", ::AWS::Imagebuilder::GetImageRecipeRequest, ::AWS::Imagebuilder::GetImageRecipeResponse, "GET", "/GetImageRecipe",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves an image recipe policy.
    rest_operation get_image_recipe_policy, "GetImageRecipePolicy", ::AWS::Imagebuilder::GetImageRecipePolicyRequest, ::AWS::Imagebuilder::GetImageRecipePolicyResponse, "GET", "/GetImageRecipePolicy",
      errors: [CallRateLimitExceededException, ForbiddenException, InvalidRequestException, ResourceNotFoundException, ServiceException, ServiceUnavailableException]

    # Retrieves an infrastructure configuration.
    rest_operation get_infrastructure_configuration, "GetInfrastructureConfiguration", ::AWS::Imagebuilder::GetInfrastructureConfigurationRequest, ::AWS::Imagebuilder::GetInfrastructureConfigurationResponse, "GET", "/GetInfrastructureConfiguration",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves runtime information for a lifecycle execution – a single
    # run of 			lifecycle actions that a lifecycle policy or a
    # 			StartResourceStateUpdate request started.
    rest_operation get_lifecycle_execution, "GetLifecycleExecution", ::AWS::Imagebuilder::GetLifecycleExecutionRequest, ::AWS::Imagebuilder::GetLifecycleExecutionResponse, "GET", "/GetLifecycleExecution",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves details for the specified image lifecycle policy.
    rest_operation get_lifecycle_policy, "GetLifecyclePolicy", ::AWS::Imagebuilder::GetLifecyclePolicyRequest, ::AWS::Imagebuilder::GetLifecyclePolicyResponse, "GET", "/GetLifecyclePolicy",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Verifies the subscription and performs resource dependency checks on
    # the 			requested Amazon Web Services Marketplace resource. The caller
    # must be entitled to the resource. For 			Amazon Web Services
    # Marketplace components, the response contains fields to download the
    # components 			and their artifacts.
    rest_operation get_marketplace_resource, "GetMarketplaceResource", ::AWS::Imagebuilder::GetMarketplaceResourceRequest, ::AWS::Imagebuilder::GetMarketplaceResourceResponse, "POST", "/GetMarketplaceResource",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves a workflow resource object.
    rest_operation get_workflow, "GetWorkflow", ::AWS::Imagebuilder::GetWorkflowRequest, ::AWS::Imagebuilder::GetWorkflowResponse, "GET", "/GetWorkflow",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves runtime information for a specific runtime instance 			of
    # the workflow.
    rest_operation get_workflow_execution, "GetWorkflowExecution", ::AWS::Imagebuilder::GetWorkflowExecutionRequest, ::AWS::Imagebuilder::GetWorkflowExecutionResponse, "GET", "/GetWorkflowExecution",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves runtime information for a specific runtime instance of
    # 			the workflow step.
    rest_operation get_workflow_step_execution, "GetWorkflowStepExecution", ::AWS::Imagebuilder::GetWorkflowStepExecutionRequest, ::AWS::Imagebuilder::GetWorkflowStepExecutionResponse, "GET", "/GetWorkflowStepExecution",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Imports a component and transforms its data into a component document.
    # For 			the `SHELL` format, Image Builder wraps your script in a
    # component 			document with a single step that runs the script.
    rest_operation import_component, "ImportComponent", ::AWS::Imagebuilder::ImportComponentRequest, ::AWS::Imagebuilder::ImportComponentResponse, "PUT", "/ImportComponent",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidParameterCombinationException, InvalidRequestException, InvalidVersionNumberException, ResourceInUseException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    # Imports a Windows operating system image from a verified Microsoft ISO
    # disk 			file. The following disk images are supported:
    #
    # - Windows 11 Enterprise
    #
    # The response returns as soon as Image Builder creates the new image
    # resource in the 			`PENDING` state. The conversion from ISO file to
    # AMI then runs 			asynchronously on an EC2 instance that Image Builder
    # launches with the specified 			infrastructure configuration.
    rest_operation import_disk_image, "ImportDiskImage", ::AWS::Imagebuilder::ImportDiskImageRequest, ::AWS::Imagebuilder::ImportDiskImageResponse, "PUT", "/ImportDiskImage",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientException, ServiceException, ServiceUnavailableException, TooManyRequestsException],
      idempotency_token: true

    # Creates an Image Builder image resource from an Amazon EC2 VM import
    # task. The response 			returns as soon as Image Builder creates the
    # image resource in the 			`PENDING` state. Image Builder then monitors
    # the import task 			asynchronously. When the task completes, Image
    # Builder records the AMI that it 			produced as the new image's output
    # resource and marks the image 			`AVAILABLE`. You can then use the
    # imported image as the base 			image for your recipes.
    #
    # To create the VM import task, use the Amazon EC2 API
    # [ImportImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_ImportImage.html)
    # 			operation, or the
    # [import-image](https://docs.aws.amazon.com/cli/latest/reference/ec2/import-image.html)
    # 			CLI command.
    rest_operation import_vm_image, "ImportVmImage", ::AWS::Imagebuilder::ImportVmImageRequest, ::AWS::Imagebuilder::ImportVmImageResponse, "PUT", "/ImportVmImage",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    # Returns a list of component build versions for the specified component
    # 			version ARN. You can only list build versions for components that
    # your 			account owns. Deprecated build versions aren't included in the
    # 			results.
    rest_operation list_component_build_versions, "ListComponentBuildVersions", ::AWS::Imagebuilder::ListComponentBuildVersionsRequest, ::AWS::Imagebuilder::ListComponentBuildVersionsResponse, "POST", "/ListComponentBuildVersions",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns the list of components that you have access to. By default,
    # the 			response doesn't include components in the 			`DEPRECATED`
    # state. To list deprecated components, use the 			`status` filter with
    # the value `DEPRECATED`.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Filtering:** You can use wildcards (x) to specify the most recent
    # versions or nodes when 	selecting the base image or components for
    # your recipe. When you use a wildcard in any node, all nodes 	to the
    # right of the first wildcard must also be wildcards.
    rest_operation list_components, "ListComponents", ::AWS::Imagebuilder::ListComponentsRequest, ::AWS::Imagebuilder::ListComponentsResponse, "POST", "/ListComponents",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns a list of container recipes.
    rest_operation list_container_recipes, "ListContainerRecipes", ::AWS::Imagebuilder::ListContainerRecipesRequest, ::AWS::Imagebuilder::ListContainerRecipesResponse, "POST", "/ListContainerRecipes",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns a list of distribution configurations.
    rest_operation list_distribution_configurations, "ListDistributionConfigurations", ::AWS::Imagebuilder::ListDistributionConfigurationsRequest, ::AWS::Imagebuilder::ListDistributionConfigurationsResponse, "POST", "/ListDistributionConfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns a list of image build versions.
    rest_operation list_image_build_versions, "ListImageBuildVersions", ::AWS::Imagebuilder::ListImageBuildVersionsRequest, ::AWS::Imagebuilder::ListImageBuildVersionsResponse, "POST", "/ListImageBuildVersions",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Lists the packages that are associated with an image build version, as
    # determined by 			Amazon Web Services Systems Manager Inventory at
    # build time.
    rest_operation list_image_packages, "ListImagePackages", ::AWS::Imagebuilder::ListImagePackagesRequest, ::AWS::Imagebuilder::ListImagePackagesResponse, "POST", "/ListImagePackages",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ResourceNotFoundException, ServiceException, ServiceUnavailableException]

    # Returns a list of images created by the specified pipeline.
    rest_operation list_image_pipeline_images, "ListImagePipelineImages", ::AWS::Imagebuilder::ListImagePipelineImagesRequest, ::AWS::Imagebuilder::ListImagePipelineImagesResponse, "POST", "/ListImagePipelineImages",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ResourceNotFoundException, ServiceException, ServiceUnavailableException]

    # Returns a list of image pipelines.
    rest_operation list_image_pipelines, "ListImagePipelines", ::AWS::Imagebuilder::ListImagePipelinesRequest, ::AWS::Imagebuilder::ListImagePipelinesResponse, "POST", "/ListImagePipelines",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns a list of image recipes.
    rest_operation list_image_recipes, "ListImageRecipes", ::AWS::Imagebuilder::ListImageRecipesRequest, ::AWS::Imagebuilder::ListImageRecipesResponse, "POST", "/ListImageRecipes",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns the list of images that you have access to.
    rest_operation list_images, "ListImages", ::AWS::Imagebuilder::ListImagesRequest, ::AWS::Imagebuilder::ListImagesResponse, "POST", "/ListImages",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns a list of image scan aggregations for your account. You can
    # filter by the type 			of key that Image Builder uses to group results.
    # For example, if you want to get a list of 			findings by severity
    # level for one of your pipelines, you might specify your pipeline
    # 			with the `imagePipelineArn` filter. If you don't specify a filter,
    # Image Builder 			returns an aggregation for your account.
    #
    # To streamline results, you can use the following filters in your
    # request:
    #
    # - `imageBuildVersionArn`
    # - `imagePipelineArn`
    # - `vulnerabilityId`
    rest_operation list_image_scan_finding_aggregations, "ListImageScanFindingAggregations", ::AWS::Imagebuilder::ListImageScanFindingAggregationsRequest, ::AWS::Imagebuilder::ListImageScanFindingAggregationsResponse, "POST", "/ListImageScanFindingAggregations",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns a list of image scan findings for your account. Amazon
    # Inspector generates the 			findings when it scans images that have
    # scanning enabled.
    rest_operation list_image_scan_findings, "ListImageScanFindings", ::AWS::Imagebuilder::ListImageScanFindingsRequest, ::AWS::Imagebuilder::ListImageScanFindingsResponse, "POST", "/ListImageScanFindings",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns a list of infrastructure configurations.
    rest_operation list_infrastructure_configurations, "ListInfrastructureConfigurations", ::AWS::Imagebuilder::ListInfrastructureConfigurationsRequest, ::AWS::Imagebuilder::ListInfrastructureConfigurationsResponse, "POST", "/ListInfrastructureConfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Lists resources that the runtime instance of the image lifecycle
    # identified for lifecycle actions.
    rest_operation list_lifecycle_execution_resources, "ListLifecycleExecutionResources", ::AWS::Imagebuilder::ListLifecycleExecutionResourcesRequest, ::AWS::Imagebuilder::ListLifecycleExecutionResourcesResponse, "POST", "/ListLifecycleExecutionResources",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves the lifecycle runtime history for the specified resource.
    rest_operation list_lifecycle_executions, "ListLifecycleExecutions", ::AWS::Imagebuilder::ListLifecycleExecutionsRequest, ::AWS::Imagebuilder::ListLifecycleExecutionsResponse, "POST", "/ListLifecycleExecutions",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Retrieves a list of lifecycle policies in your Amazon Web Services
    # account.
    rest_operation list_lifecycle_policies, "ListLifecyclePolicies", ::AWS::Imagebuilder::ListLifecyclePoliciesRequest, ::AWS::Imagebuilder::ListLifecyclePoliciesResponse, "POST", "/ListLifecyclePolicies",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns the list of tags for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Imagebuilder::ListTagsForResourceRequest, ::AWS::Imagebuilder::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InvalidParameterException, ResourceNotFoundException, ServiceException]

    # Lists the workflow steps in your Amazon Web Services account that have
    # paused at a 			`WaitForAction` step, and are waiting for you to
    # respond. To send 			a response, call SendWorkflowStepAction.
    rest_operation list_waiting_workflow_steps, "ListWaitingWorkflowSteps", ::AWS::Imagebuilder::ListWaitingWorkflowStepsRequest, ::AWS::Imagebuilder::ListWaitingWorkflowStepsResponse, "POST", "/ListWaitingWorkflowSteps",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns a list of build versions for a specific workflow resource.
    rest_operation list_workflow_build_versions, "ListWorkflowBuildVersions", ::AWS::Imagebuilder::ListWorkflowBuildVersionsRequest, ::AWS::Imagebuilder::ListWorkflowBuildVersionsResponse, "POST", "/ListWorkflowBuildVersions",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns a list of workflow runtime instance metadata objects for a
    # specific image build 			version.
    rest_operation list_workflow_executions, "ListWorkflowExecutions", ::AWS::Imagebuilder::ListWorkflowExecutionsRequest, ::AWS::Imagebuilder::ListWorkflowExecutionsResponse, "POST", "/ListWorkflowExecutions",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Lists workflow versions based on filtering parameters. To list the
    # build 			versions of a specific workflow version, call
    # 			ListWorkflowBuildVersions.
    rest_operation list_workflows, "ListWorkflows", ::AWS::Imagebuilder::ListWorkflowsRequest, ::AWS::Imagebuilder::ListWorkflowsResponse, "POST", "/ListWorkflows",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Returns runtime data for each step in a runtime instance of the
    # workflow 			that you specify in the request.
    rest_operation list_workflow_step_executions, "ListWorkflowStepExecutions", ::AWS::Imagebuilder::ListWorkflowStepExecutionsRequest, ::AWS::Imagebuilder::ListWorkflowStepExecutionsResponse, "POST", "/ListWorkflowStepExecutions",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidPaginationTokenException, InvalidRequestException, ServiceException, ServiceUnavailableException]

    # Applies a policy to a component. The preferred way to share resources
    # is with 			the RAM API
    # [CreateResourceShare](https://docs.aws.amazon.com/ram/latest/APIReference/API_CreateResourceShare.html).
    # If you use the PutComponentPolicy operation instead, you 			must also
    # call the RAM API
    # [PromoteResourceShareCreatedFromPolicy](https://docs.aws.amazon.com/ram/latest/APIReference/API_PromoteResourceShareCreatedFromPolicy.html).
    # Otherwise, the resource 			isn't visible to the principals that it's
    # shared with.
    rest_operation put_component_policy, "PutComponentPolicy", ::AWS::Imagebuilder::PutComponentPolicyRequest, ::AWS::Imagebuilder::PutComponentPolicyResponse, "PUT", "/PutComponentPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidParameterValueException, InvalidRequestException, ResourceNotFoundException, ServiceException, ServiceUnavailableException]

    # Applies a policy to a container recipe. The preferred way to share
    # resources is with 			the RAM API
    # [CreateResourceShare](https://docs.aws.amazon.com/ram/latest/APIReference/API_CreateResourceShare.html).
    # If you use the PutContainerRecipePolicy operation instead, you 			must
    # also call the RAM API
    # [PromoteResourceShareCreatedFromPolicy](https://docs.aws.amazon.com/ram/latest/APIReference/API_PromoteResourceShareCreatedFromPolicy.html).
    # Otherwise, the resource 			isn't visible to the principals that it's
    # shared with.
    rest_operation put_container_recipe_policy, "PutContainerRecipePolicy", ::AWS::Imagebuilder::PutContainerRecipePolicyRequest, ::AWS::Imagebuilder::PutContainerRecipePolicyResponse, "PUT", "/PutContainerRecipePolicy",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidParameterValueException, InvalidRequestException, ResourceNotFoundException, ServiceException, ServiceUnavailableException]

    # Applies a policy to an image. The preferred way to share resources is
    # with 			the RAM API
    # [CreateResourceShare](https://docs.aws.amazon.com/ram/latest/APIReference/API_CreateResourceShare.html).
    # If you use the PutImagePolicy operation instead, you 			must also call
    # the RAM API
    # [PromoteResourceShareCreatedFromPolicy](https://docs.aws.amazon.com/ram/latest/APIReference/API_PromoteResourceShareCreatedFromPolicy.html).
    # Otherwise, the resource 			isn't visible to the principals that it's
    # shared with.
    rest_operation put_image_policy, "PutImagePolicy", ::AWS::Imagebuilder::PutImagePolicyRequest, ::AWS::Imagebuilder::PutImagePolicyResponse, "PUT", "/PutImagePolicy",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidParameterValueException, InvalidRequestException, ResourceNotFoundException, ServiceException, ServiceUnavailableException]

    # Applies a policy to an image recipe. The preferred way to share
    # resources is with 			the RAM API
    # [CreateResourceShare](https://docs.aws.amazon.com/ram/latest/APIReference/API_CreateResourceShare.html).
    # If you use the PutImageRecipePolicy operation instead, you 			must
    # also call the RAM API
    # [PromoteResourceShareCreatedFromPolicy](https://docs.aws.amazon.com/ram/latest/APIReference/API_PromoteResourceShareCreatedFromPolicy.html).
    # Otherwise, the resource 			isn't visible to the principals that it's
    # shared with.
    rest_operation put_image_recipe_policy, "PutImageRecipePolicy", ::AWS::Imagebuilder::PutImageRecipePolicyRequest, ::AWS::Imagebuilder::PutImageRecipePolicyResponse, "PUT", "/PutImageRecipePolicy",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, InvalidParameterValueException, InvalidRequestException, ResourceNotFoundException, ServiceException, ServiceUnavailableException]

    # Retries a failed or canceled image build without rebuilding the phases
    # 			that already completed. The image re-runs asynchronously in place:
    # the same 			build version returns to the test or distribution phase
    # where it failed and 			continues from there. No new image build
    # version is created. Retry is only 			supported for AMI-based images.
    rest_operation retry_image, "RetryImage", ::AWS::Imagebuilder::RetryImageRequest, ::AWS::Imagebuilder::RetryImageResponse, "PUT", "/RetryImage",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceInUseException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    # Sends an action to a workflow step that has paused at a
    # 			`WaitForAction` step, so that image creation can continue. 			To
    # find the steps that are waiting for an action, call
    # 			ListWaitingWorkflowSteps.
    rest_operation send_workflow_step_action, "SendWorkflowStepAction", ::AWS::Imagebuilder::SendWorkflowStepActionRequest, ::AWS::Imagebuilder::SendWorkflowStepActionResponse, "PUT", "/SendWorkflowStepAction",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidParameterValueException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    # Manually triggers a pipeline to create an image. You can start a build
    # 			this way whether the pipeline is enabled or disabled. The response
    # returns 			as soon as Image Builder creates the new image resource and
    # queues the build. Use 			the returned `imageBuildVersionArn` with
    # 			GetImage to track build progress.
    rest_operation start_image_pipeline_execution, "StartImagePipelineExecution", ::AWS::Imagebuilder::StartImagePipelineExecutionRequest, ::AWS::Imagebuilder::StartImagePipelineExecutionResponse, "PUT", "/StartImagePipelineExecution",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    # Begins an ad-hoc state change for the specified image build version.
    # 			This is a one-time operation - if you schedule the update, it runs
    # only 			once. If the 			request includes underlying resources, or
    # schedules the update far enough in 			the future, Image Builder runs
    # the update as an asynchronous lifecycle execution and 			returns its
    # identifier. Otherwise, for target states other than 			`DELETED`, the
    # state change applies immediately. If a request 			that starts a
    # lifecycle execution arrives while the image already has one in
    # 			progress, Image Builder rejects it.
    rest_operation start_resource_state_update, "StartResourceStateUpdate", ::AWS::Imagebuilder::StartResourceStateUpdateRequest, ::AWS::Imagebuilder::StartResourceStateUpdateResponse, "PUT", "/StartResourceStateUpdate",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    # Adds a tag to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::Imagebuilder::TagResourceRequest, ::AWS::Imagebuilder::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, ResourceNotFoundException, ServiceException]

    # Removes a tag from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Imagebuilder::UntagResourceRequest, ::AWS::Imagebuilder::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InvalidParameterException, ResourceNotFoundException, ServiceException]

    # Updates a distribution configuration. Distribution configurations
    # define and 			configure the outputs for your images, including the
    # target Regions, 			accounts, and settings for each Region.
    #
    # **Note:**
    #
    # This operation doesn't support selective updates. The request
    # 				replaces the entire distribution configuration, so include every
    # setting 				that you want to keep. Any optional property that you omit
    # is removed 				or reset to its default.
    rest_operation update_distribution_configuration, "UpdateDistributionConfiguration", ::AWS::Imagebuilder::UpdateDistributionConfigurationRequest, ::AWS::Imagebuilder::UpdateDistributionConfigurationResponse, "PUT", "/UpdateDistributionConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidParameterCombinationException, InvalidRequestException, ResourceInUseException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    # Updates an image pipeline. Use image pipelines to automate the
    # creation and 			distribution of images. You must specify exactly one
    # recipe for your image, using either 			a `containerRecipeArn` or an
    # `imageRecipeArn`. The 			recipe must be the same type, image or
    # container, as the pipeline's current 			recipe.
    #
    # **Note:**
    #
    # This operation doesn't support selective updates. The request
    # 				replaces the entire pipeline configuration, so include every
    # setting 				that you want to keep. Any optional property that you omit
    # is removed 				or reset to its default.
    rest_operation update_image_pipeline, "UpdateImagePipeline", ::AWS::Imagebuilder::UpdateImagePipelineRequest, ::AWS::Imagebuilder::UpdateImagePipelineResponse, "PUT", "/UpdateImagePipeline",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceInUseException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    # Updates an infrastructure configuration. An infrastructure
    # configuration defines 			the environment in which Image Builder builds
    # and tests your image.
    #
    # **Note:**
    #
    # This operation doesn't support selective updates. The request
    # 				replaces the entire infrastructure configuration, so include every
    # 				setting that you want to keep. Any optional property that you omit
    # is 				removed or reset to its default.
    rest_operation update_infrastructure_configuration, "UpdateInfrastructureConfiguration", ::AWS::Imagebuilder::UpdateInfrastructureConfigurationRequest, ::AWS::Imagebuilder::UpdateInfrastructureConfigurationResponse, "PUT", "/UpdateInfrastructureConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidRequestException, ResourceInUseException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    # Updates the specified lifecycle policy. The `resourceType` must
    # 			match the existing policy's value.
    #
    # **Note:**
    #
    # This operation doesn't support selective updates. The request
    # 				replaces the entire lifecycle policy configuration, so include
    # every 				setting that you want to keep. Any optional property that
    # you omit is 				removed or reset to its default.
    rest_operation update_lifecycle_policy, "UpdateLifecyclePolicy", ::AWS::Imagebuilder::UpdateLifecyclePolicyRequest, ::AWS::Imagebuilder::UpdateLifecyclePolicyResponse, "PUT", "/UpdateLifecyclePolicy",
      body: input.to_json, content_type: "application/json",
      errors: [CallRateLimitExceededException, ClientException, ForbiddenException, IdempotentParameterMismatchException, InvalidParameterCombinationException, InvalidRequestException, ResourceInUseException, ServiceException, ServiceUnavailableException],
      idempotency_token: true

    def list_component_build_versions_pages(input : ListComponentBuildVersionsRequest) : ::Iterator(ListComponentBuildVersionsResponse)
      Paginators::ListComponentBuildVersions.new(self, input)
    end

    define_kwargs_overload(:list_component_build_versions_pages, ListComponentBuildVersionsRequest, ::Iterator(ListComponentBuildVersionsResponse))

    def list_component_build_versions_each_item(input : ListComponentBuildVersionsRequest) : ::Iterator(ComponentSummary)
      list_component_build_versions_pages(input).flat_map do |page|
        page.component_summary_list || ::Array(ComponentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_component_build_versions_each_item, ListComponentBuildVersionsRequest, ::Iterator(ComponentSummary))

    def list_components_pages(input : ListComponentsRequest) : ::Iterator(ListComponentsResponse)
      Paginators::ListComponents.new(self, input)
    end

    define_kwargs_overload(:list_components_pages, ListComponentsRequest, ::Iterator(ListComponentsResponse))

    def list_components_each_item(input : ListComponentsRequest) : ::Iterator(ComponentVersion)
      list_components_pages(input).flat_map do |page|
        page.component_version_list || ::Array(ComponentVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_components_each_item, ListComponentsRequest, ::Iterator(ComponentVersion))

    def list_container_recipes_pages(input : ListContainerRecipesRequest) : ::Iterator(ListContainerRecipesResponse)
      Paginators::ListContainerRecipes.new(self, input)
    end

    define_kwargs_overload(:list_container_recipes_pages, ListContainerRecipesRequest, ::Iterator(ListContainerRecipesResponse))

    def list_container_recipes_each_item(input : ListContainerRecipesRequest) : ::Iterator(ContainerRecipeSummary)
      list_container_recipes_pages(input).flat_map do |page|
        page.container_recipe_summary_list || ::Array(ContainerRecipeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_container_recipes_each_item, ListContainerRecipesRequest, ::Iterator(ContainerRecipeSummary))

    def list_distribution_configurations_pages(input : ListDistributionConfigurationsRequest) : ::Iterator(ListDistributionConfigurationsResponse)
      Paginators::ListDistributionConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_distribution_configurations_pages, ListDistributionConfigurationsRequest, ::Iterator(ListDistributionConfigurationsResponse))

    def list_distribution_configurations_each_item(input : ListDistributionConfigurationsRequest) : ::Iterator(DistributionConfigurationSummary)
      list_distribution_configurations_pages(input).flat_map do |page|
        page.distribution_configuration_summary_list || ::Array(DistributionConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_distribution_configurations_each_item, ListDistributionConfigurationsRequest, ::Iterator(DistributionConfigurationSummary))

    def list_image_build_versions_pages(input : ListImageBuildVersionsRequest) : ::Iterator(ListImageBuildVersionsResponse)
      Paginators::ListImageBuildVersions.new(self, input)
    end

    define_kwargs_overload(:list_image_build_versions_pages, ListImageBuildVersionsRequest, ::Iterator(ListImageBuildVersionsResponse))

    def list_image_build_versions_each_item(input : ListImageBuildVersionsRequest) : ::Iterator(ImageSummary)
      list_image_build_versions_pages(input).flat_map do |page|
        page.image_summary_list || ::Array(ImageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_image_build_versions_each_item, ListImageBuildVersionsRequest, ::Iterator(ImageSummary))

    def list_image_packages_pages(input : ListImagePackagesRequest) : ::Iterator(ListImagePackagesResponse)
      Paginators::ListImagePackages.new(self, input)
    end

    define_kwargs_overload(:list_image_packages_pages, ListImagePackagesRequest, ::Iterator(ListImagePackagesResponse))

    def list_image_packages_each_item(input : ListImagePackagesRequest) : ::Iterator(ImagePackage)
      list_image_packages_pages(input).flat_map do |page|
        page.image_package_list || ::Array(ImagePackage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_image_packages_each_item, ListImagePackagesRequest, ::Iterator(ImagePackage))

    def list_image_pipeline_images_pages(input : ListImagePipelineImagesRequest) : ::Iterator(ListImagePipelineImagesResponse)
      Paginators::ListImagePipelineImages.new(self, input)
    end

    define_kwargs_overload(:list_image_pipeline_images_pages, ListImagePipelineImagesRequest, ::Iterator(ListImagePipelineImagesResponse))

    def list_image_pipeline_images_each_item(input : ListImagePipelineImagesRequest) : ::Iterator(ImageSummary)
      list_image_pipeline_images_pages(input).flat_map do |page|
        page.image_summary_list || ::Array(ImageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_image_pipeline_images_each_item, ListImagePipelineImagesRequest, ::Iterator(ImageSummary))

    def list_image_pipelines_pages(input : ListImagePipelinesRequest) : ::Iterator(ListImagePipelinesResponse)
      Paginators::ListImagePipelines.new(self, input)
    end

    define_kwargs_overload(:list_image_pipelines_pages, ListImagePipelinesRequest, ::Iterator(ListImagePipelinesResponse))

    def list_image_pipelines_each_item(input : ListImagePipelinesRequest) : ::Iterator(ImagePipeline)
      list_image_pipelines_pages(input).flat_map do |page|
        page.image_pipeline_list || ::Array(ImagePipeline?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_image_pipelines_each_item, ListImagePipelinesRequest, ::Iterator(ImagePipeline))

    def list_image_recipes_pages(input : ListImageRecipesRequest) : ::Iterator(ListImageRecipesResponse)
      Paginators::ListImageRecipes.new(self, input)
    end

    define_kwargs_overload(:list_image_recipes_pages, ListImageRecipesRequest, ::Iterator(ListImageRecipesResponse))

    def list_image_recipes_each_item(input : ListImageRecipesRequest) : ::Iterator(ImageRecipeSummary)
      list_image_recipes_pages(input).flat_map do |page|
        page.image_recipe_summary_list || ::Array(ImageRecipeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_image_recipes_each_item, ListImageRecipesRequest, ::Iterator(ImageRecipeSummary))

    def list_images_pages(input : ListImagesRequest) : ::Iterator(ListImagesResponse)
      Paginators::ListImages.new(self, input)
    end

    define_kwargs_overload(:list_images_pages, ListImagesRequest, ::Iterator(ListImagesResponse))

    def list_images_each_item(input : ListImagesRequest) : ::Iterator(ImageVersion)
      list_images_pages(input).flat_map do |page|
        page.image_version_list || ::Array(ImageVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_images_each_item, ListImagesRequest, ::Iterator(ImageVersion))

    def list_image_scan_finding_aggregations_pages(input : ListImageScanFindingAggregationsRequest) : ::Iterator(ListImageScanFindingAggregationsResponse)
      Paginators::ListImageScanFindingAggregations.new(self, input)
    end

    define_kwargs_overload(:list_image_scan_finding_aggregations_pages, ListImageScanFindingAggregationsRequest, ::Iterator(ListImageScanFindingAggregationsResponse))

    def list_image_scan_finding_aggregations_each_item(input : ListImageScanFindingAggregationsRequest) : ::Iterator(ImageScanFindingAggregation)
      list_image_scan_finding_aggregations_pages(input).flat_map do |page|
        page.responses || ::Array(ImageScanFindingAggregation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_image_scan_finding_aggregations_each_item, ListImageScanFindingAggregationsRequest, ::Iterator(ImageScanFindingAggregation))

    def list_image_scan_findings_pages(input : ListImageScanFindingsRequest) : ::Iterator(ListImageScanFindingsResponse)
      Paginators::ListImageScanFindings.new(self, input)
    end

    define_kwargs_overload(:list_image_scan_findings_pages, ListImageScanFindingsRequest, ::Iterator(ListImageScanFindingsResponse))

    def list_image_scan_findings_each_item(input : ListImageScanFindingsRequest) : ::Iterator(ImageScanFinding)
      list_image_scan_findings_pages(input).flat_map do |page|
        page.findings || ::Array(ImageScanFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_image_scan_findings_each_item, ListImageScanFindingsRequest, ::Iterator(ImageScanFinding))

    def list_infrastructure_configurations_pages(input : ListInfrastructureConfigurationsRequest) : ::Iterator(ListInfrastructureConfigurationsResponse)
      Paginators::ListInfrastructureConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_infrastructure_configurations_pages, ListInfrastructureConfigurationsRequest, ::Iterator(ListInfrastructureConfigurationsResponse))

    def list_infrastructure_configurations_each_item(input : ListInfrastructureConfigurationsRequest) : ::Iterator(InfrastructureConfigurationSummary)
      list_infrastructure_configurations_pages(input).flat_map do |page|
        page.infrastructure_configuration_summary_list || ::Array(InfrastructureConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_infrastructure_configurations_each_item, ListInfrastructureConfigurationsRequest, ::Iterator(InfrastructureConfigurationSummary))

    def list_lifecycle_execution_resources_pages(input : ListLifecycleExecutionResourcesRequest) : ::Iterator(ListLifecycleExecutionResourcesResponse)
      Paginators::ListLifecycleExecutionResources.new(self, input)
    end

    define_kwargs_overload(:list_lifecycle_execution_resources_pages, ListLifecycleExecutionResourcesRequest, ::Iterator(ListLifecycleExecutionResourcesResponse))

    def list_lifecycle_execution_resources_each_item(input : ListLifecycleExecutionResourcesRequest) : ::Iterator(LifecycleExecutionResource)
      list_lifecycle_execution_resources_pages(input).flat_map do |page|
        page.resources || ::Array(LifecycleExecutionResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lifecycle_execution_resources_each_item, ListLifecycleExecutionResourcesRequest, ::Iterator(LifecycleExecutionResource))

    def list_lifecycle_executions_pages(input : ListLifecycleExecutionsRequest) : ::Iterator(ListLifecycleExecutionsResponse)
      Paginators::ListLifecycleExecutions.new(self, input)
    end

    define_kwargs_overload(:list_lifecycle_executions_pages, ListLifecycleExecutionsRequest, ::Iterator(ListLifecycleExecutionsResponse))

    def list_lifecycle_executions_each_item(input : ListLifecycleExecutionsRequest) : ::Iterator(LifecycleExecution)
      list_lifecycle_executions_pages(input).flat_map do |page|
        page.lifecycle_executions || ::Array(LifecycleExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lifecycle_executions_each_item, ListLifecycleExecutionsRequest, ::Iterator(LifecycleExecution))

    def list_lifecycle_policies_pages(input : ListLifecyclePoliciesRequest) : ::Iterator(ListLifecyclePoliciesResponse)
      Paginators::ListLifecyclePolicies.new(self, input)
    end

    define_kwargs_overload(:list_lifecycle_policies_pages, ListLifecyclePoliciesRequest, ::Iterator(ListLifecyclePoliciesResponse))

    def list_lifecycle_policies_each_item(input : ListLifecyclePoliciesRequest) : ::Iterator(LifecyclePolicySummary)
      list_lifecycle_policies_pages(input).flat_map do |page|
        page.lifecycle_policy_summary_list || ::Array(LifecyclePolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lifecycle_policies_each_item, ListLifecyclePoliciesRequest, ::Iterator(LifecyclePolicySummary))

    def list_waiting_workflow_steps_pages(input : ListWaitingWorkflowStepsRequest) : ::Iterator(ListWaitingWorkflowStepsResponse)
      Paginators::ListWaitingWorkflowSteps.new(self, input)
    end

    define_kwargs_overload(:list_waiting_workflow_steps_pages, ListWaitingWorkflowStepsRequest, ::Iterator(ListWaitingWorkflowStepsResponse))

    def list_waiting_workflow_steps_each_item(input : ListWaitingWorkflowStepsRequest) : ::Iterator(WorkflowStepExecution)
      list_waiting_workflow_steps_pages(input).flat_map do |page|
        page.steps || ::Array(WorkflowStepExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_waiting_workflow_steps_each_item, ListWaitingWorkflowStepsRequest, ::Iterator(WorkflowStepExecution))

    def list_workflow_build_versions_pages(input : ListWorkflowBuildVersionsRequest) : ::Iterator(ListWorkflowBuildVersionsResponse)
      Paginators::ListWorkflowBuildVersions.new(self, input)
    end

    define_kwargs_overload(:list_workflow_build_versions_pages, ListWorkflowBuildVersionsRequest, ::Iterator(ListWorkflowBuildVersionsResponse))

    def list_workflow_build_versions_each_item(input : ListWorkflowBuildVersionsRequest) : ::Iterator(WorkflowSummary)
      list_workflow_build_versions_pages(input).flat_map do |page|
        page.workflow_summary_list || ::Array(WorkflowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_build_versions_each_item, ListWorkflowBuildVersionsRequest, ::Iterator(WorkflowSummary))

    def list_workflow_executions_pages(input : ListWorkflowExecutionsRequest) : ::Iterator(ListWorkflowExecutionsResponse)
      Paginators::ListWorkflowExecutions.new(self, input)
    end

    define_kwargs_overload(:list_workflow_executions_pages, ListWorkflowExecutionsRequest, ::Iterator(ListWorkflowExecutionsResponse))

    def list_workflow_executions_each_item(input : ListWorkflowExecutionsRequest) : ::Iterator(WorkflowExecutionMetadata)
      list_workflow_executions_pages(input).flat_map do |page|
        page.workflow_executions || ::Array(WorkflowExecutionMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_executions_each_item, ListWorkflowExecutionsRequest, ::Iterator(WorkflowExecutionMetadata))

    def list_workflows_pages(input : ListWorkflowsRequest) : ::Iterator(ListWorkflowsResponse)
      Paginators::ListWorkflows.new(self, input)
    end

    define_kwargs_overload(:list_workflows_pages, ListWorkflowsRequest, ::Iterator(ListWorkflowsResponse))

    def list_workflows_each_item(input : ListWorkflowsRequest) : ::Iterator(WorkflowVersion)
      list_workflows_pages(input).flat_map do |page|
        page.workflow_version_list || ::Array(WorkflowVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflows_each_item, ListWorkflowsRequest, ::Iterator(WorkflowVersion))

    def list_workflow_step_executions_pages(input : ListWorkflowStepExecutionsRequest) : ::Iterator(ListWorkflowStepExecutionsResponse)
      Paginators::ListWorkflowStepExecutions.new(self, input)
    end

    define_kwargs_overload(:list_workflow_step_executions_pages, ListWorkflowStepExecutionsRequest, ::Iterator(ListWorkflowStepExecutionsResponse))

    def list_workflow_step_executions_each_item(input : ListWorkflowStepExecutionsRequest) : ::Iterator(WorkflowStepMetadata)
      list_workflow_step_executions_pages(input).flat_map do |page|
        page.steps || ::Array(WorkflowStepMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_step_executions_each_item, ListWorkflowStepExecutionsRequest, ::Iterator(WorkflowStepMetadata))

    # Wait until an image build version reaches the AVAILABLE state, meaning
    # the build completed, including distribution and integration of output
    # resources. The waiter fails if the image reaches the FAILED or
    # CANCELLED state. Specify the full image build version ARN; wildcard
    # version ARNs only resolve to images that are already available.
    def wait_until_image_available(input : GetImageRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetImageResponse
      AWS::Waiters.poll(
        waiter_name: "ImageAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetImageResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_image(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image).try(&.state).try(&.status).try { |__v| __v.to_s == "AVAILABLE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image).try(&.state).try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image).try(&.state).try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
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
      end.as(GetImageResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_image_available, GetImageRequest, GetImageResponse)
    OPERATIONS = {
      {name: :cancel_image_creation, input: CancelImageCreationRequest, output: CancelImageCreationResponse, kind: :request},
      {name: :cancel_lifecycle_execution, input: CancelLifecycleExecutionRequest, output: CancelLifecycleExecutionResponse, kind: :request},
      {name: :create_component, input: CreateComponentRequest, output: CreateComponentResponse, kind: :request},
      {name: :create_container_recipe, input: CreateContainerRecipeRequest, output: CreateContainerRecipeResponse, kind: :request},
      {name: :create_distribution_configuration, input: CreateDistributionConfigurationRequest, output: CreateDistributionConfigurationResponse, kind: :request},
      {name: :create_image, input: CreateImageRequest, output: CreateImageResponse, kind: :request},
      {name: :create_image_pipeline, input: CreateImagePipelineRequest, output: CreateImagePipelineResponse, kind: :request},
      {name: :create_image_recipe, input: CreateImageRecipeRequest, output: CreateImageRecipeResponse, kind: :request},
      {name: :create_infrastructure_configuration, input: CreateInfrastructureConfigurationRequest, output: CreateInfrastructureConfigurationResponse, kind: :request},
      {name: :create_lifecycle_policy, input: CreateLifecyclePolicyRequest, output: CreateLifecyclePolicyResponse, kind: :request},
      {name: :create_workflow, input: CreateWorkflowRequest, output: CreateWorkflowResponse, kind: :request},
      {name: :delete_component, input: DeleteComponentRequest, output: DeleteComponentResponse, kind: :request},
      {name: :delete_container_recipe, input: DeleteContainerRecipeRequest, output: DeleteContainerRecipeResponse, kind: :request},
      {name: :delete_distribution_configuration, input: DeleteDistributionConfigurationRequest, output: DeleteDistributionConfigurationResponse, kind: :request},
      {name: :delete_image, input: DeleteImageRequest, output: DeleteImageResponse, kind: :request},
      {name: :delete_image_pipeline, input: DeleteImagePipelineRequest, output: DeleteImagePipelineResponse, kind: :request},
      {name: :delete_image_recipe, input: DeleteImageRecipeRequest, output: DeleteImageRecipeResponse, kind: :request},
      {name: :delete_infrastructure_configuration, input: DeleteInfrastructureConfigurationRequest, output: DeleteInfrastructureConfigurationResponse, kind: :request},
      {name: :delete_lifecycle_policy, input: DeleteLifecyclePolicyRequest, output: DeleteLifecyclePolicyResponse, kind: :request},
      {name: :delete_workflow, input: DeleteWorkflowRequest, output: DeleteWorkflowResponse, kind: :request},
      {name: :distribute_image, input: DistributeImageRequest, output: DistributeImageResponse, kind: :request},
      {name: :get_component, input: GetComponentRequest, output: GetComponentResponse, kind: :request},
      {name: :get_component_policy, input: GetComponentPolicyRequest, output: GetComponentPolicyResponse, kind: :request},
      {name: :get_container_recipe, input: GetContainerRecipeRequest, output: GetContainerRecipeResponse, kind: :request},
      {name: :get_container_recipe_policy, input: GetContainerRecipePolicyRequest, output: GetContainerRecipePolicyResponse, kind: :request},
      {name: :get_distribution_configuration, input: GetDistributionConfigurationRequest, output: GetDistributionConfigurationResponse, kind: :request},
      {name: :get_image, input: GetImageRequest, output: GetImageResponse, kind: :request},
      {name: :get_image_pipeline, input: GetImagePipelineRequest, output: GetImagePipelineResponse, kind: :request},
      {name: :get_image_policy, input: GetImagePolicyRequest, output: GetImagePolicyResponse, kind: :request},
      {name: :get_image_recipe, input: GetImageRecipeRequest, output: GetImageRecipeResponse, kind: :request},
      {name: :get_image_recipe_policy, input: GetImageRecipePolicyRequest, output: GetImageRecipePolicyResponse, kind: :request},
      {name: :get_infrastructure_configuration, input: GetInfrastructureConfigurationRequest, output: GetInfrastructureConfigurationResponse, kind: :request},
      {name: :get_lifecycle_execution, input: GetLifecycleExecutionRequest, output: GetLifecycleExecutionResponse, kind: :request},
      {name: :get_lifecycle_policy, input: GetLifecyclePolicyRequest, output: GetLifecyclePolicyResponse, kind: :request},
      {name: :get_marketplace_resource, input: GetMarketplaceResourceRequest, output: GetMarketplaceResourceResponse, kind: :request},
      {name: :get_workflow, input: GetWorkflowRequest, output: GetWorkflowResponse, kind: :request},
      {name: :get_workflow_execution, input: GetWorkflowExecutionRequest, output: GetWorkflowExecutionResponse, kind: :request},
      {name: :get_workflow_step_execution, input: GetWorkflowStepExecutionRequest, output: GetWorkflowStepExecutionResponse, kind: :request},
      {name: :import_component, input: ImportComponentRequest, output: ImportComponentResponse, kind: :request},
      {name: :import_disk_image, input: ImportDiskImageRequest, output: ImportDiskImageResponse, kind: :request},
      {name: :import_vm_image, input: ImportVmImageRequest, output: ImportVmImageResponse, kind: :request},
      {name: :list_component_build_versions, input: ListComponentBuildVersionsRequest, output: ListComponentBuildVersionsResponse, kind: :request},
      {name: :list_components, input: ListComponentsRequest, output: ListComponentsResponse, kind: :request},
      {name: :list_container_recipes, input: ListContainerRecipesRequest, output: ListContainerRecipesResponse, kind: :request},
      {name: :list_distribution_configurations, input: ListDistributionConfigurationsRequest, output: ListDistributionConfigurationsResponse, kind: :request},
      {name: :list_image_build_versions, input: ListImageBuildVersionsRequest, output: ListImageBuildVersionsResponse, kind: :request},
      {name: :list_image_packages, input: ListImagePackagesRequest, output: ListImagePackagesResponse, kind: :request},
      {name: :list_image_pipeline_images, input: ListImagePipelineImagesRequest, output: ListImagePipelineImagesResponse, kind: :request},
      {name: :list_image_pipelines, input: ListImagePipelinesRequest, output: ListImagePipelinesResponse, kind: :request},
      {name: :list_image_recipes, input: ListImageRecipesRequest, output: ListImageRecipesResponse, kind: :request},
      {name: :list_images, input: ListImagesRequest, output: ListImagesResponse, kind: :request},
      {name: :list_image_scan_finding_aggregations, input: ListImageScanFindingAggregationsRequest, output: ListImageScanFindingAggregationsResponse, kind: :request},
      {name: :list_image_scan_findings, input: ListImageScanFindingsRequest, output: ListImageScanFindingsResponse, kind: :request},
      {name: :list_infrastructure_configurations, input: ListInfrastructureConfigurationsRequest, output: ListInfrastructureConfigurationsResponse, kind: :request},
      {name: :list_lifecycle_execution_resources, input: ListLifecycleExecutionResourcesRequest, output: ListLifecycleExecutionResourcesResponse, kind: :request},
      {name: :list_lifecycle_executions, input: ListLifecycleExecutionsRequest, output: ListLifecycleExecutionsResponse, kind: :request},
      {name: :list_lifecycle_policies, input: ListLifecyclePoliciesRequest, output: ListLifecyclePoliciesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_waiting_workflow_steps, input: ListWaitingWorkflowStepsRequest, output: ListWaitingWorkflowStepsResponse, kind: :request},
      {name: :list_workflow_build_versions, input: ListWorkflowBuildVersionsRequest, output: ListWorkflowBuildVersionsResponse, kind: :request},
      {name: :list_workflow_executions, input: ListWorkflowExecutionsRequest, output: ListWorkflowExecutionsResponse, kind: :request},
      {name: :list_workflows, input: ListWorkflowsRequest, output: ListWorkflowsResponse, kind: :request},
      {name: :list_workflow_step_executions, input: ListWorkflowStepExecutionsRequest, output: ListWorkflowStepExecutionsResponse, kind: :request},
      {name: :put_component_policy, input: PutComponentPolicyRequest, output: PutComponentPolicyResponse, kind: :request},
      {name: :put_container_recipe_policy, input: PutContainerRecipePolicyRequest, output: PutContainerRecipePolicyResponse, kind: :request},
      {name: :put_image_policy, input: PutImagePolicyRequest, output: PutImagePolicyResponse, kind: :request},
      {name: :put_image_recipe_policy, input: PutImageRecipePolicyRequest, output: PutImageRecipePolicyResponse, kind: :request},
      {name: :retry_image, input: RetryImageRequest, output: RetryImageResponse, kind: :request},
      {name: :send_workflow_step_action, input: SendWorkflowStepActionRequest, output: SendWorkflowStepActionResponse, kind: :request},
      {name: :start_image_pipeline_execution, input: StartImagePipelineExecutionRequest, output: StartImagePipelineExecutionResponse, kind: :request},
      {name: :start_resource_state_update, input: StartResourceStateUpdateRequest, output: StartResourceStateUpdateResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_distribution_configuration, input: UpdateDistributionConfigurationRequest, output: UpdateDistributionConfigurationResponse, kind: :request},
      {name: :update_image_pipeline, input: UpdateImagePipelineRequest, output: UpdateImagePipelineResponse, kind: :request},
      {name: :update_infrastructure_configuration, input: UpdateInfrastructureConfigurationRequest, output: UpdateInfrastructureConfigurationResponse, kind: :request},
      {name: :update_lifecycle_policy, input: UpdateLifecyclePolicyRequest, output: UpdateLifecyclePolicyResponse, kind: :request},
    }
  end
end
