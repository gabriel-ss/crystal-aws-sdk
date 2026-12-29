require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SageMaker
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("SageMaker", "api.sagemaker", "1.1", config, signing_name: "sagemaker", sdk_id: "SageMaker")
    end

    # Creates an *association* between the source and the destination. A
    # source can be associated with multiple destinations, and a destination
    # can be associated with multiple sources. An association is a lineage
    # tracking entity. For more information, see [Amazon SageMaker ML
    # Lineage
    # Tracking](https://docs.aws.amazon.com/sagemaker/latest/dg/lineage-tracking.html).
    json_operation add_association, "AddAssociation", ::AWS::SageMaker::AddAssociationRequest, ::AWS::SageMaker::AddAssociationResponse,
      errors: [ResourceLimitExceeded, ResourceNotFound]

    # Adds a candidate and its evaluation metrics to a leaderboard, or adds
    # evaluation metrics to an existing candidate.
    #
    # The candidate configuration (`CandidateConfig`) identifies the
    # candidate. SageMaker derives the `CandidateId` from the configuration,
    # so the same configuration always produces the same `CandidateId` on a
    # leaderboard. The display name and labels aren't part of the identity.
    #
    # If a candidate with the same configuration already exists on the
    # leaderboard, `AddCandidate` updates it as follows:
    #
    # - Adds the evaluation metrics in the request to the candidate's
    #   existing metrics.
    # - Replaces the candidate's labels if you specify `Labels`. If you
    #   don't specify `Labels`, the existing labels are kept.
    # - Keeps the existing display name. `DisplayName` takes effect only
    #   when the candidate is created.
    json_operation add_candidate, "AddCandidate", ::AWS::SageMaker::AddCandidateRequest, ::AWS::SageMaker::AddCandidateResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound],
      idempotency_token: true

    # Adds an in-cluster inference gateway to a global inference gateway.
    # This operation is asynchronous: the in-cluster inference gateway
    # starts in the `ADDING` status. To check its status, call
    # `ListInferenceGateways`. If the in-cluster inference gateway is
    # already in the global inference gateway, the operation succeeds and
    # returns its current status.
    #
    # An in-cluster inference gateway can belong to only one global
    # inference gateway. If it already belongs to another global inference
    # gateway, the operation fails with `ResourceInUse`. The operation fails
    # with `ConflictException` while another operation is in progress on the
    # global inference gateway, or if the global inference gateway failed to
    # create.
    json_operation add_inference_gateway, "AddInferenceGateway", ::AWS::SageMaker::AddInferenceGatewayRequest, ::AWS::SageMaker::AddInferenceGatewayResponse,
      errors: [ConflictException, ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Adds or overwrites one or more tags for the specified SageMaker
    # resource. You can add tags to notebook instances, training jobs,
    # hyperparameter tuning jobs, batch transform jobs, models, labeling
    # jobs, work teams, endpoint configurations, and endpoints.
    #
    # Each tag consists of a key and an optional value. Tag keys must be
    # unique per resource. For more information about tags, see For more
    # information, see [Amazon Web Services Tagging
    # Strategies](https://aws.amazon.com/answers/account-management/aws-tagging-strategies/).
    #
    # **Note:**
    #
    # Tags that you add to a hyperparameter tuning job by calling this API
    # are also added to any training jobs that the hyperparameter tuning job
    # launches after you call this API, but not to training jobs that the
    # hyperparameter tuning job launched before you called this API. To make
    # sure that the tags associated with a hyperparameter tuning job are
    # also added to all training jobs that the hyperparameter tuning job
    # launches, add the tags when you first create the tuning job by
    # specifying them in the `Tags` parameter of
    # [CreateHyperParameterTuningJob](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateHyperParameterTuningJob.html)
    #
    # **Note:**
    #
    # Tags that you add to a SageMaker Domain or User Profile by calling
    # this API are also added to any Apps that the Domain or User Profile
    # launches after you call this API, but not to Apps that the Domain or
    # User Profile launched before you called this API. To make sure that
    # the tags associated with a Domain or User Profile are also added to
    # all Apps that the Domain or User Profile launches, add the tags when
    # you first create the Domain or User Profile by specifying them in the
    # `Tags` parameter of
    # [CreateDomain](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateDomain.html)
    # or
    # [CreateUserProfile](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateUserProfile.html).
    json_operation add_tags, "AddTags", ::AWS::SageMaker::AddTagsRequest, ::AWS::SageMaker::AddTagsResponse

    # Associates a trial component with a trial. A trial component can be
    # associated with multiple trials. To disassociate a trial component
    # from a trial, call the
    # [DisassociateTrialComponent](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DisassociateTrialComponent.html)
    # API.
    json_operation associate_trial_component, "AssociateTrialComponent", ::AWS::SageMaker::AssociateTrialComponentRequest, ::AWS::SageMaker::AssociateTrialComponentResponse,
      errors: [ResourceLimitExceeded, ResourceNotFound]

    # Attaches an elastic network interface (ENI) to a node in a HyperPod
    # cluster.
    #
    # To use this operation, you must have the
    # `sagemaker:AttachClusterNodeNetworkInterface` permission.
    json_operation attach_cluster_node_network_interface, "AttachClusterNodeNetworkInterface", ::AWS::SageMaker::AttachClusterNodeNetworkInterfaceRequest, ::AWS::SageMaker::AttachClusterNodeNetworkInterfaceResponse,
      errors: [ResourceLimitExceeded, ResourceNotFound]

    # Attaches your Amazon Elastic Block Store (Amazon EBS) volume to a node
    # in your EKS orchestrated HyperPod cluster.
    #
    # This API works with the Amazon Elastic Block Store (Amazon EBS)
    # Container Storage Interface (CSI) driver to manage the lifecycle of
    # persistent storage in your HyperPod EKS clusters.
    json_operation attach_cluster_node_volume, "AttachClusterNodeVolume", ::AWS::SageMaker::AttachClusterNodeVolumeRequest, ::AWS::SageMaker::AttachClusterNodeVolumeResponse,
      errors: [ResourceNotFound]

    # Adds nodes to a HyperPod cluster by incrementing the target count for
    # one or more instance groups. This operation returns a unique
    # `NodeLogicalId` for each node being added, which can be used to track
    # the provisioning status of the node. This API provides a safer
    # alternative to `UpdateCluster` for scaling operations by avoiding
    # unintended configuration changes.
    #
    # **Note:**
    #
    # This API is only supported for clusters using `Continuous` as the
    # `NodeProvisioningMode`.
    json_operation batch_add_cluster_nodes, "BatchAddClusterNodes", ::AWS::SageMaker::BatchAddClusterNodesRequest, ::AWS::SageMaker::BatchAddClusterNodesResponse,
      errors: [ResourceLimitExceeded, ResourceNotFound],
      idempotency_token: true

    # Deletes specific nodes within a SageMaker HyperPod cluster.
    # `BatchDeleteClusterNodes` accepts a cluster name and a list of node
    # IDs.
    #
    # **Important:**
    #
    # - To safeguard your work, back up your data to Amazon S3 or an FSx for
    #   Lustre file system before invoking the API on a worker node group.
    #   This will help prevent any potential data loss from the instance
    #   root volume. For more information about backup, see [Use the backup
    #   script provided by SageMaker
    #   HyperPod](https://docs.aws.amazon.com/sagemaker/latest/dg/sagemaker-hyperpod-operate-cli-command.html#sagemaker-hyperpod-operate-cli-command-update-cluster-software-backup).
    # - If you want to invoke this API on an existing cluster, you'll first
    #   need to patch the cluster by running the [UpdateClusterSoftware
    #   API](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_UpdateClusterSoftware.html).
    #   For more information about patching a cluster, see [Update the
    #   SageMaker HyperPod platform software of a
    #   cluster](https://docs.aws.amazon.com/sagemaker/latest/dg/sagemaker-hyperpod-operate-cli-command.html#sagemaker-hyperpod-operate-cli-command-update-cluster-software).
    json_operation batch_delete_cluster_nodes, "BatchDeleteClusterNodes", ::AWS::SageMaker::BatchDeleteClusterNodesRequest, ::AWS::SageMaker::BatchDeleteClusterNodesResponse,
      errors: [ResourceNotFound]

    # This action batch describes a list of versioned model packages
    json_operation batch_describe_model_package, "BatchDescribeModelPackage", ::AWS::SageMaker::BatchDescribeModelPackageRequest, ::AWS::SageMaker::BatchDescribeModelPackageResponse

    # Reboots specific nodes within a SageMaker HyperPod cluster using a
    # soft recovery mechanism. `BatchRebootClusterNodes` performs a graceful
    # reboot of the specified nodes by calling the Amazon Elastic Compute
    # Cloud `RebootInstances` API, which attempts to cleanly shut down the
    # operating system before restarting the instance.
    #
    # This operation is useful for recovering from transient issues or
    # applying certain configuration changes that require a restart.
    #
    # **Note:**
    #
    # - Rebooting a node may cause temporary service interruption for
    #   workloads running on that node. Ensure your workloads can handle
    #   node restarts or use appropriate scheduling to minimize impact.
    # - You can reboot up to 25 nodes in a single request.
    # - For SageMaker HyperPod clusters using the Slurm workload manager,
    #   ensure rebooting nodes will not disrupt critical cluster operations.
    json_operation batch_reboot_cluster_nodes, "BatchRebootClusterNodes", ::AWS::SageMaker::BatchRebootClusterNodesRequest, ::AWS::SageMaker::BatchRebootClusterNodesResponse,
      errors: [ResourceNotFound]

    # Replaces specific nodes within a SageMaker HyperPod cluster with new
    # hardware. `BatchReplaceClusterNodes` terminates the specified
    # instances and provisions new replacement instances with the same
    # configuration but fresh hardware. The Amazon Machine Image (AMI) and
    # instance configuration remain the same.
    #
    # This operation is useful for recovering from hardware failures or
    # persistent issues that cannot be resolved through a reboot.
    #
    # **Important:**
    #
    # - **Data Loss Warning:** Replacing nodes destroys all instance
    #   volumes, including both root and secondary volumes. All data stored
    #   on these volumes will be permanently lost and cannot be recovered.
    # - To safeguard your work, back up your data to Amazon S3 or an FSx for
    #   Lustre file system before invoking the API on a worker node group.
    #   This will help prevent any potential data loss from the instance
    #   root volume. For more information about backup, see [Use the backup
    #   script provided by SageMaker
    #   HyperPod](https://docs.aws.amazon.com/sagemaker/latest/dg/sagemaker-hyperpod-operate-cli-command.html#sagemaker-hyperpod-operate-cli-command-update-cluster-software-backup).
    # - If you want to invoke this API on an existing cluster, you'll first
    #   need to patch the cluster by running the [UpdateClusterSoftware
    #   API](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_UpdateClusterSoftware.html).
    #   For more information about patching a cluster, see [Update the
    #   SageMaker HyperPod platform software of a
    #   cluster](https://docs.aws.amazon.com/sagemaker/latest/dg/sagemaker-hyperpod-operate-cli-command.html#sagemaker-hyperpod-operate-cli-command-update-cluster-software).
    # - You can replace up to 25 nodes in a single request.
    json_operation batch_replace_cluster_nodes, "BatchReplaceClusterNodes", ::AWS::SageMaker::BatchReplaceClusterNodesRequest, ::AWS::SageMaker::BatchReplaceClusterNodesResponse,
      errors: [ResourceNotFound]

    # Creates an *action*. An action is a lineage tracking entity that
    # represents an action or activity. For example, a model deployment or
    # an HPO job. Generally, an action involves at least one input or output
    # artifact. For more information, see [Amazon SageMaker ML Lineage
    # Tracking](https://docs.aws.amazon.com/sagemaker/latest/dg/lineage-tracking.html).
    json_operation create_action, "CreateAction", ::AWS::SageMaker::CreateActionRequest, ::AWS::SageMaker::CreateActionResponse,
      errors: [ResourceLimitExceeded]

    # Creates a benchmark job that runs performance benchmarks against
    # inference infrastructure using a predefined AI workload configuration.
    # The benchmark job measures metrics such as latency, throughput, and
    # cost for your generative AI inference endpoints.
    json_operation create_ai_benchmark_job, "CreateAIBenchmarkJob", ::AWS::SageMaker::CreateAIBenchmarkJobRequest, ::AWS::SageMaker::CreateAIBenchmarkJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Creates a recommendation job that generates intelligent optimization
    # recommendations for generative AI inference deployments. The job
    # analyzes your model, workload configuration, and performance targets
    # to recommend optimal instance types, model optimization techniques
    # (such as quantization and speculative decoding), and deployment
    # configurations.
    json_operation create_ai_recommendation_job, "CreateAIRecommendationJob", ::AWS::SageMaker::CreateAIRecommendationJobRequest, ::AWS::SageMaker::CreateAIRecommendationJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Creates a reusable AI workload configuration that defines datasets,
    # data sources, and benchmark tool settings for consistent performance
    # testing of generative AI inference deployments on Amazon SageMaker AI.
    json_operation create_ai_workload_config, "CreateAIWorkloadConfig", ::AWS::SageMaker::CreateAIWorkloadConfigRequest, ::AWS::SageMaker::CreateAIWorkloadConfigResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Create a machine learning algorithm that you can use in SageMaker and
    # list in the Amazon Web Services Marketplace.
    json_operation create_algorithm, "CreateAlgorithm", ::AWS::SageMaker::CreateAlgorithmRequest, ::AWS::SageMaker::CreateAlgorithmResponse

    # Creates a running app for the specified UserProfile. This operation is
    # automatically invoked by Amazon SageMaker AI upon access to the
    # associated Domain, and when new kernel configurations are selected by
    # the user. A user may have multiple Apps active simultaneously.
    json_operation create_app, "CreateApp", ::AWS::SageMaker::CreateAppRequest, ::AWS::SageMaker::CreateAppResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates a configuration for running a SageMaker AI image as a
    # KernelGateway app. The configuration specifies the Amazon Elastic File
    # System storage volume on the image, and a list of the kernels in the
    # image.
    json_operation create_app_image_config, "CreateAppImageConfig", ::AWS::SageMaker::CreateAppImageConfigRequest, ::AWS::SageMaker::CreateAppImageConfigResponse,
      errors: [ResourceInUse]

    # Creates an *artifact*. An artifact is a lineage tracking entity that
    # represents a URI addressable object or data. Some examples are the S3
    # URI of a dataset and the ECR registry path of an image. For more
    # information, see [Amazon SageMaker ML Lineage
    # Tracking](https://docs.aws.amazon.com/sagemaker/latest/dg/lineage-tracking.html).
    json_operation create_artifact, "CreateArtifact", ::AWS::SageMaker::CreateArtifactRequest, ::AWS::SageMaker::CreateArtifactResponse,
      errors: [ResourceLimitExceeded]

    # Creates an Autopilot job also referred to as Autopilot experiment or
    # AutoML job.
    #
    # An AutoML job in SageMaker AI is a fully automated process that allows
    # you to build machine learning models with minimal effort and machine
    # learning expertise. When initiating an AutoML job, you provide your
    # data and optionally specify parameters tailored to your use case.
    # SageMaker AI then automates the entire model development lifecycle,
    # including data preprocessing, model training, tuning, and evaluation.
    # AutoML jobs are designed to simplify and accelerate the model building
    # process by automating various tasks and exploring different
    # combinations of machine learning algorithms, data preprocessing
    # techniques, and hyperparameter values. The output of an AutoML job
    # comprises one or more trained models ready for deployment and
    # inference. Additionally, SageMaker AI AutoML jobs generate a candidate
    # model leaderboard, allowing you to select the best-performing model
    # for deployment.
    #
    # For more information about AutoML jobs, see
    # [https://docs.aws.amazon.com/sagemaker/latest/dg/autopilot-automate-model-development.html](https://docs.aws.amazon.com/sagemaker/latest/dg/autopilot-automate-model-development.html)
    # in the SageMaker AI developer guide.
    #
    # **Note:**
    #
    # We recommend using the new versions
    # [CreateAutoMLJobV2](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateAutoMLJobV2.html)
    # and
    # [DescribeAutoMLJobV2](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeAutoMLJobV2.html),
    # which offer backward compatibility.
    #
    # `CreateAutoMLJobV2` can manage tabular problem types identical to
    # those of its previous version `CreateAutoMLJob`, as well as
    # time-series forecasting, non-tabular problem types such as image or
    # text classification, and text generation (LLMs fine-tuning).
    #
    # Find guidelines about how to migrate a `CreateAutoMLJob` to
    # `CreateAutoMLJobV2` in [Migrate a CreateAutoMLJob to
    # CreateAutoMLJobV2](https://docs.aws.amazon.com/sagemaker/latest/dg/autopilot-automate-model-development-create-experiment.html#autopilot-create-experiment-api-migrate-v1-v2).
    #
    # You can find the best-performing model after you run an AutoML job by
    # calling
    # [DescribeAutoMLJobV2](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeAutoMLJobV2.html)
    # (recommended) or
    # [DescribeAutoMLJob](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeAutoMLJob.html).
    json_operation create_auto_ml_job, "CreateAutoMLJob", ::AWS::SageMaker::CreateAutoMLJobRequest, ::AWS::SageMaker::CreateAutoMLJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates an Autopilot job also referred to as Autopilot experiment or
    # AutoML job V2.
    #
    # An AutoML job in SageMaker AI is a fully automated process that allows
    # you to build machine learning models with minimal effort and machine
    # learning expertise. When initiating an AutoML job, you provide your
    # data and optionally specify parameters tailored to your use case.
    # SageMaker AI then automates the entire model development lifecycle,
    # including data preprocessing, model training, tuning, and evaluation.
    # AutoML jobs are designed to simplify and accelerate the model building
    # process by automating various tasks and exploring different
    # combinations of machine learning algorithms, data preprocessing
    # techniques, and hyperparameter values. The output of an AutoML job
    # comprises one or more trained models ready for deployment and
    # inference. Additionally, SageMaker AI AutoML jobs generate a candidate
    # model leaderboard, allowing you to select the best-performing model
    # for deployment.
    #
    # For more information about AutoML jobs, see
    # [https://docs.aws.amazon.com/sagemaker/latest/dg/autopilot-automate-model-development.html](https://docs.aws.amazon.com/sagemaker/latest/dg/autopilot-automate-model-development.html)
    # in the SageMaker AI developer guide.
    #
    # AutoML jobs V2 support various problem types such as regression,
    # binary, and multiclass classification with tabular data, text and
    # image classification, time-series forecasting, and fine-tuning of
    # large language models (LLMs) for text generation.
    #
    # **Note:**
    #
    # [CreateAutoMLJobV2](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateAutoMLJobV2.html)
    # and
    # [DescribeAutoMLJobV2](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeAutoMLJobV2.html)
    # are new versions of
    # [CreateAutoMLJob](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateAutoMLJob.html)
    # and
    # [DescribeAutoMLJob](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeAutoMLJob.html)
    # which offer backward compatibility.
    #
    # `CreateAutoMLJobV2` can manage tabular problem types identical to
    # those of its previous version `CreateAutoMLJob`, as well as
    # time-series forecasting, non-tabular problem types such as image or
    # text classification, and text generation (LLMs fine-tuning).
    #
    # Find guidelines about how to migrate a `CreateAutoMLJob` to
    # `CreateAutoMLJobV2` in [Migrate a CreateAutoMLJob to
    # CreateAutoMLJobV2](https://docs.aws.amazon.com/sagemaker/latest/dg/autopilot-automate-model-development-create-experiment.html#autopilot-create-experiment-api-migrate-v1-v2).
    #
    # For the list of available problem types supported by
    # `CreateAutoMLJobV2`, see
    # [AutoMLProblemTypeConfig](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_AutoMLProblemTypeConfig.html).
    #
    # You can find the best-performing model after you run an AutoML job V2
    # by calling
    # [DescribeAutoMLJobV2](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeAutoMLJobV2.html).
    json_operation create_auto_ml_job_v2, "CreateAutoMLJobV2", ::AWS::SageMaker::CreateAutoMLJobV2Request, ::AWS::SageMaker::CreateAutoMLJobV2Response,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates an Amazon SageMaker HyperPod cluster. SageMaker HyperPod is a
    # capability of SageMaker for creating and managing persistent clusters
    # for developing large machine learning models, such as large language
    # models (LLMs) and diffusion models. To learn more, see [Amazon
    # SageMaker
    # HyperPod](https://docs.aws.amazon.com/sagemaker/latest/dg/sagemaker-hyperpod.html)
    # in the *Amazon SageMaker Developer Guide*.
    json_operation create_cluster, "CreateCluster", ::AWS::SageMaker::CreateClusterRequest, ::AWS::SageMaker::CreateClusterResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Installs an extension, such as `sagemaker-observability`, on a
    # SageMaker HyperPod cluster orchestrated by Slurm. The cluster must
    # have `NodeProvisioningMode` set to `Continuous` and can have only one
    # extension with a given name. To track the installation, call
    # `DescribeClusterExtension`.
    json_operation create_cluster_extension, "CreateClusterExtension", ::AWS::SageMaker::CreateClusterExtensionRequest, ::AWS::SageMaker::CreateClusterExtensionResponse,
      errors: [ConflictException, ResourceInUse, ResourceNotFound],
      idempotency_token: true

    # Create cluster policy configuration. This policy is used for task
    # prioritization and fair-share allocation of idle compute. This helps
    # prioritize critical workloads and distributes idle compute across
    # entities.
    json_operation create_cluster_scheduler_config, "CreateClusterSchedulerConfig", ::AWS::SageMaker::CreateClusterSchedulerConfigRequest, ::AWS::SageMaker::CreateClusterSchedulerConfigResponse,
      errors: [ConflictException, ResourceLimitExceeded]

    # Creates a Git repository as a resource in your SageMaker AI account.
    # You can associate the repository with notebook instances so that you
    # can use Git source control for the notebooks you create. The Git
    # repository is a resource in your SageMaker AI account, so it can be
    # associated with more than one notebook instance, and it persists
    # independently from the lifecycle of any notebook instances it is
    # associated with.
    #
    # The repository can be hosted either in [Amazon Web Services
    # CodeCommit](https://docs.aws.amazon.com/codecommit/latest/userguide/welcome.html)
    # or in any other Git repository.
    json_operation create_code_repository, "CreateCodeRepository", ::AWS::SageMaker::CreateCodeRepositoryRequest, ::AWS::SageMaker::CreateCodeRepositoryResponse

    # Starts a model compilation job. After the model has been compiled,
    # Amazon SageMaker AI saves the resulting model artifacts to an Amazon
    # Simple Storage Service (Amazon S3) bucket that you specify.
    #
    # If you choose to host your model using Amazon SageMaker AI hosting
    # services, you can use the resulting model artifacts as part of the
    # model. You can also use the artifacts with Amazon Web Services IoT
    # Greengrass. In that case, deploy them as an ML resource.
    #
    # In the request body, you provide the following:
    #
    # - A name for the compilation job
    # - Information about the input model artifacts
    # - The output location for the compiled model and the device (target)
    #   that the model runs on
    # - The Amazon Resource Name (ARN) of the IAM role that Amazon SageMaker
    #   AI assumes to perform the model compilation job.
    #
    # You can also provide a `Tag` to track the model compilation job's
    # resource use and costs. The response body contains the
    # `CompilationJobArn` for the compiled job.
    #
    # To stop a model compilation job, use
    # [StopCompilationJob](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_StopCompilationJob.html).
    # To get information about a particular model compilation job, use
    # [DescribeCompilationJob](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeCompilationJob.html).
    # To get information about multiple model compilation jobs, use
    # [ListCompilationJobs](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_ListCompilationJobs.html).
    json_operation create_compilation_job, "CreateCompilationJob", ::AWS::SageMaker::CreateCompilationJobRequest, ::AWS::SageMaker::CreateCompilationJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Create compute allocation definition. This defines how compute is
    # allocated, shared, and borrowed for specified entities. Specifically,
    # how to lend and borrow idle compute and assign a fair-share weight to
    # the specified entities.
    json_operation create_compute_quota, "CreateComputeQuota", ::AWS::SageMaker::CreateComputeQuotaRequest, ::AWS::SageMaker::CreateComputeQuotaResponse,
      errors: [ConflictException, ResourceLimitExceeded]

    # Creates a *context*. A context is a lineage tracking entity that
    # represents a logical grouping of other tracking or experiment
    # entities. Some examples are an endpoint and a model package. For more
    # information, see [Amazon SageMaker ML Lineage
    # Tracking](https://docs.aws.amazon.com/sagemaker/latest/dg/lineage-tracking.html).
    json_operation create_context, "CreateContext", ::AWS::SageMaker::CreateContextRequest, ::AWS::SageMaker::CreateContextResponse,
      errors: [ResourceLimitExceeded]

    # Creates a definition for a job that monitors data quality and drift.
    # For information about model monitor, see [Amazon SageMaker AI Model
    # Monitor](https://docs.aws.amazon.com/sagemaker/latest/dg/model-monitor.html).
    json_operation create_data_quality_job_definition, "CreateDataQualityJobDefinition", ::AWS::SageMaker::CreateDataQualityJobDefinitionRequest, ::AWS::SageMaker::CreateDataQualityJobDefinitionResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates a device fleet.
    json_operation create_device_fleet, "CreateDeviceFleet", ::AWS::SageMaker::CreateDeviceFleetRequest, nil, return_type: Nil,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates a `Domain`. A domain consists of an associated Amazon Elastic
    # File System volume, a list of authorized users, and a variety of
    # security, application, policy, and Amazon Virtual Private Cloud (VPC)
    # configurations. Users within a domain can share notebook files and
    # other artifacts with each other.
    #
    # **EFS storage**
    #
    # When a domain is created, an EFS volume is created for use by all of
    # the users within the domain. Each user receives a private home
    # directory within the EFS volume for notebooks, Git repositories, and
    # data files.
    #
    # SageMaker AI uses the Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) to encrypt the EFS volume attached to the
    # domain with an Amazon Web Services managed key by default. For more
    # control, you can specify a customer managed key. For more information,
    # see [Protect Data at Rest Using
    # Encryption](https://docs.aws.amazon.com/sagemaker/latest/dg/encryption-at-rest.html).
    #
    # **VPC configuration**
    #
    # All traffic between the domain and the Amazon EFS volume is through
    # the specified VPC and subnets. For other traffic, you can specify the
    # `AppNetworkAccessType` parameter. `AppNetworkAccessType` corresponds
    # to the network access type that you choose when you onboard to the
    # domain. The following options are available:
    #
    # - `PublicInternetOnly` - Non-EFS traffic goes through a VPC managed by
    #   Amazon SageMaker AI, which allows internet access. This is the
    #   default value.
    # - `VpcOnly` - All traffic is through the specified VPC and subnets.
    #   Internet access is disabled by default. To allow internet access,
    #   you must specify a NAT gateway. When internet access is disabled,
    #   you won't be able to run a Amazon SageMaker AI Studio notebook or to
    #   train or host models unless your VPC has an interface endpoint to
    #   the SageMaker AI API and runtime or a NAT gateway and your security
    #   groups allow outbound connections.
    #
    # **Important:**
    #
    # NFS traffic over TCP on port 2049 needs to be allowed in both inbound
    # and outbound rules in order to launch a Amazon SageMaker AI Studio app
    # successfully.
    #
    # For more information, see [Connect Amazon SageMaker AI Studio
    # Notebooks to Resources in a
    # VPC](https://docs.aws.amazon.com/sagemaker/latest/dg/studio-notebooks-and-internet-access.html).
    json_operation create_domain, "CreateDomain", ::AWS::SageMaker::CreateDomainRequest, ::AWS::SageMaker::CreateDomainResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates an edge deployment plan, consisting of multiple stages. Each
    # stage may have a different deployment configuration and devices.
    json_operation create_edge_deployment_plan, "CreateEdgeDeploymentPlan", ::AWS::SageMaker::CreateEdgeDeploymentPlanRequest, ::AWS::SageMaker::CreateEdgeDeploymentPlanResponse,
      errors: [ResourceLimitExceeded]

    # Creates a new stage in an existing edge deployment plan.
    json_operation create_edge_deployment_stage, "CreateEdgeDeploymentStage", ::AWS::SageMaker::CreateEdgeDeploymentStageRequest, nil, return_type: Nil,
      errors: [ResourceLimitExceeded]

    # Starts a SageMaker Edge Manager model packaging job. Edge Manager will
    # use the model artifacts from the Amazon Simple Storage Service bucket
    # that you specify. After the model has been packaged, Amazon SageMaker
    # saves the resulting artifacts to an S3 bucket that you specify.
    json_operation create_edge_packaging_job, "CreateEdgePackagingJob", ::AWS::SageMaker::CreateEdgePackagingJobRequest, nil, return_type: Nil,
      errors: [ResourceLimitExceeded]

    # Creates an endpoint using the endpoint configuration specified in the
    # request. SageMaker uses the endpoint to provision resources and deploy
    # models. You create the endpoint configuration with the
    # [CreateEndpointConfig](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateEndpointConfig.html)
    # API.
    #
    # Use this API to deploy models using SageMaker hosting services.
    #
    # **Note:**
    #
    # You must not delete an `EndpointConfig` that is in use by an endpoint
    # that is live or while the `UpdateEndpoint` or `CreateEndpoint`
    # operations are being performed on the endpoint. To update an endpoint,
    # you must create a new `EndpointConfig`.
    #
    # The endpoint name must be unique within an Amazon Web Services Region
    # in your Amazon Web Services account.
    #
    # When it receives the request, SageMaker creates the endpoint, launches
    # the resources (ML compute instances), and deploys the model(s) on
    # them.
    #
    # **Note:**
    #
    # When you call
    # [CreateEndpoint](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateEndpoint.html),
    # a load call is made to DynamoDB to verify that your endpoint
    # configuration exists. When you read data from a DynamoDB table
    # supporting [`Eventually Consistent
    # Reads`](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/HowItWorks.ReadConsistency.html),
    # the response might not reflect the results of a recently completed
    # write operation. The response might include some stale data. If the
    # dependent entities are not yet in DynamoDB, this causes a validation
    # error. If you repeat your read request after a short time, the
    # response should return the latest data. So retry logic is recommended
    # to handle these possible issues. We also recommend that customers call
    # [DescribeEndpointConfig](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeEndpointConfig.html)
    # before calling
    # [CreateEndpoint](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateEndpoint.html)
    # to minimize the potential impact of a DynamoDB eventually consistent
    # read.
    #
    # When SageMaker receives the request, it sets the endpoint status to
    # `Creating`. After it creates the endpoint, it sets the status to
    # `InService`. SageMaker can then process incoming requests for
    # inferences. To check the status of an endpoint, use the
    # [DescribeEndpoint](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeEndpoint.html)
    # API.
    #
    # If any of the models hosted at this endpoint get model data from an
    # Amazon S3 location, SageMaker uses Amazon Web Services Security Token
    # Service to download model artifacts from the S3 path you provided.
    # Amazon Web Services STS is activated in your Amazon Web Services
    # account by default. If you previously deactivated Amazon Web Services
    # STS for a region, you need to reactivate Amazon Web Services STS for
    # that region. For more information, see [Activating and Deactivating
    # Amazon Web Services STS in an Amazon Web Services
    # Region](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_enable-regions.html)
    # in the *Amazon Web Services Identity and Access Management User
    # Guide*.
    #
    # **Note:**
    #
    # To add the IAM role policies for using this API operation, go to the
    # [IAM console](https://console.aws.amazon.com/iam/), and choose Roles
    # in the left navigation pane. Search the IAM role that you want to
    # grant access to use the
    # [CreateEndpoint](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateEndpoint.html)
    # and
    # [CreateEndpointConfig](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateEndpointConfig.html)
    # API operations, add the following policies to the role.
    #
    # - Option 1: For a full SageMaker access, search and attach the
    #   `AmazonSageMakerFullAccess` policy.
    # - Option 2: For granting a limited access to an IAM role, paste the
    #   following Action elements manually into the JSON file of the IAM
    #   role: `"Action": ["sagemaker:CreateEndpoint",
    #   "sagemaker:CreateEndpointConfig"]` `"Resource": [`
    #   `"arn:aws:sagemaker:region:account-id:endpoint/endpointName"`
    #   `"arn:aws:sagemaker:region:account-id:endpoint-config/endpointConfigName"`
    #   `]` For more information, see [SageMaker API Permissions: Actions,
    #   Permissions, and Resources
    #   Reference](https://docs.aws.amazon.com/sagemaker/latest/dg/api-permissions-reference.html).
    json_operation create_endpoint, "CreateEndpoint", ::AWS::SageMaker::CreateEndpointRequest, ::AWS::SageMaker::CreateEndpointResponse,
      errors: [ResourceLimitExceeded]

    # Creates an endpoint configuration that SageMaker hosting services uses
    # to deploy models. In the configuration, you identify one or more
    # models, created using the `CreateModel` API, to deploy and the
    # resources that you want SageMaker to provision. Then you call the
    # [CreateEndpoint](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateEndpoint.html)
    # API.
    #
    # **Note:**
    #
    # Use this API if you want to use SageMaker hosting services to deploy
    # models into production.
    #
    # In the request, you define a `ProductionVariant`, for each model that
    # you want to deploy. Each `ProductionVariant` parameter also describes
    # the resources that you want SageMaker to provision. This includes the
    # number and type of ML compute instances to deploy.
    #
    # If you are hosting multiple models, you also assign a `VariantWeight`
    # to specify how much traffic you want to allocate to each model. For
    # example, suppose that you want to host two models, A and B, and you
    # assign traffic weight 2 for model A and 1 for model B. SageMaker
    # distributes two-thirds of the traffic to Model A, and one-third to
    # model B.
    #
    # **Note:**
    #
    # When you call
    # [CreateEndpoint](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateEndpoint.html),
    # a load call is made to DynamoDB to verify that your endpoint
    # configuration exists. When you read data from a DynamoDB table
    # supporting [`Eventually Consistent
    # Reads`](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/HowItWorks.ReadConsistency.html),
    # the response might not reflect the results of a recently completed
    # write operation. The response might include some stale data. If the
    # dependent entities are not yet in DynamoDB, this causes a validation
    # error. If you repeat your read request after a short time, the
    # response should return the latest data. So retry logic is recommended
    # to handle these possible issues. We also recommend that customers call
    # [DescribeEndpointConfig](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeEndpointConfig.html)
    # before calling
    # [CreateEndpoint](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateEndpoint.html)
    # to minimize the potential impact of a DynamoDB eventually consistent
    # read.
    json_operation create_endpoint_config, "CreateEndpointConfig", ::AWS::SageMaker::CreateEndpointConfigRequest, ::AWS::SageMaker::CreateEndpointConfigResponse,
      errors: [ResourceLimitExceeded]

    # Creates a SageMaker *experiment*. An experiment is a collection of
    # *trials* that are observed, compared and evaluated as a group. A trial
    # is a set of steps, called *trial components*, that produce a machine
    # learning model.
    #
    # **Note:**
    #
    # In the Studio UI, trials are referred to as *run groups* and trial
    # components are referred to as *runs*.
    #
    # The goal of an experiment is to determine the components that produce
    # the best model. Multiple trials are performed, each one isolating and
    # measuring the impact of a change to one or more inputs, while keeping
    # the remaining inputs constant.
    #
    # When you use SageMaker Studio or the SageMaker Python SDK, all
    # experiments, trials, and trial components are automatically tracked,
    # logged, and indexed. When you use the Amazon Web Services SDK for
    # Python (Boto), you must use the logging APIs provided by the SDK.
    #
    # You can add tags to experiments, trials, trial components and then use
    # the
    # [Search](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_Search.html)
    # API to search for the tags.
    #
    # To add a description to an experiment, specify the optional
    # `Description` parameter. To add a description later, or to change the
    # description, call the
    # [UpdateExperiment](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_UpdateExperiment.html)
    # API.
    #
    # To get a list of all your experiments, call the
    # [ListExperiments](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_ListExperiments.html)
    # API. To view an experiment's properties, call the
    # [DescribeExperiment](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeExperiment.html)
    # API. To get a list of all the trials associated with an experiment,
    # call the
    # [ListTrials](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_ListTrials.html)
    # API. To create a trial call the
    # [CreateTrial](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateTrial.html)
    # API.
    json_operation create_experiment, "CreateExperiment", ::AWS::SageMaker::CreateExperimentRequest, ::AWS::SageMaker::CreateExperimentResponse,
      errors: [ResourceLimitExceeded]

    # Create a new `FeatureGroup`. A `FeatureGroup` is a group of `Features`
    # defined in the `FeatureStore` to describe a `Record`.
    #
    # The `FeatureGroup` defines the schema and features contained in the
    # `FeatureGroup`. A `FeatureGroup` definition is composed of a list of
    # `Features`, a `RecordIdentifierFeatureName`, an `EventTimeFeatureName`
    # and configurations for its `OnlineStore` and `OfflineStore`. Check
    # [Amazon Web Services service
    # quotas](https://docs.aws.amazon.com/general/latest/gr/aws_service_limits.html)
    # to see the `FeatureGroup`s quota for your Amazon Web Services account.
    #
    # Note that it can take approximately 10-15 minutes to provision an
    # `OnlineStore` `FeatureGroup` with the `InMemory` `StorageType`.
    #
    # **Important:**
    #
    # You must include at least one of `OnlineStoreConfig` and
    # `OfflineStoreConfig` to create a `FeatureGroup`.
    json_operation create_feature_group, "CreateFeatureGroup", ::AWS::SageMaker::CreateFeatureGroupRequest, ::AWS::SageMaker::CreateFeatureGroupResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates a flow definition.
    json_operation create_flow_definition, "CreateFlowDefinition", ::AWS::SageMaker::CreateFlowDefinitionRequest, ::AWS::SageMaker::CreateFlowDefinitionResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates a global inference gateway. This operation is asynchronous:
    # the global inference gateway starts in the `CREATING` status. To check
    # its status, call `DescribeGlobalInferenceGateway` until the status is
    # `ACTIVE` or `FAILED`. The operation fails with `ResourceInUse` if the
    # name is already in use, or if one of the in-cluster inference gateways
    # in `Gateways` already belongs to another global inference gateway.
    json_operation create_global_inference_gateway, "CreateGlobalInferenceGateway", ::AWS::SageMaker::CreateGlobalInferenceGatewayRequest, ::AWS::SageMaker::CreateGlobalInferenceGatewayResponse,
      errors: [ResourceInUse, ResourceLimitExceeded],
      idempotency_token: true

    # Create a hub.
    json_operation create_hub, "CreateHub", ::AWS::SageMaker::CreateHubRequest, ::AWS::SageMaker::CreateHubResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates presigned URLs for accessing hub content artifacts. This
    # operation generates time-limited, secure URLs that allow direct
    # download of model artifacts and associated files from Amazon SageMaker
    # hub content, including gated models that require end-user license
    # agreement acceptance.
    json_operation create_hub_content_presigned_urls, "CreateHubContentPresignedUrls", ::AWS::SageMaker::CreateHubContentPresignedUrlsRequest, ::AWS::SageMaker::CreateHubContentPresignedUrlsResponse

    # Create a hub content reference in order to add a model in the
    # JumpStart public hub to a private hub.
    json_operation create_hub_content_reference, "CreateHubContentReference", ::AWS::SageMaker::CreateHubContentReferenceRequest, ::AWS::SageMaker::CreateHubContentReferenceResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Defines the settings you will use for the human review workflow user
    # interface. Reviewers will see a three-panel interface with an
    # instruction area, the item to review, and an input area.
    json_operation create_human_task_ui, "CreateHumanTaskUi", ::AWS::SageMaker::CreateHumanTaskUiRequest, ::AWS::SageMaker::CreateHumanTaskUiResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Starts a hyperparameter tuning job. A hyperparameter tuning job finds
    # the best version of a model by running many training jobs on your
    # dataset using the algorithm you choose and values for hyperparameters
    # within ranges that you specify. It then chooses the hyperparameter
    # values that result in a model that performs the best, as measured by
    # an objective metric that you choose.
    #
    # A hyperparameter tuning job automatically creates Amazon SageMaker
    # experiments, trials, and trial components for each training job that
    # it runs. You can view these entities in Amazon SageMaker Studio. For
    # more information, see [View Experiments, Trials, and Trial
    # Components](https://docs.aws.amazon.com/sagemaker/latest/dg/experiments-view-compare.html#experiments-view).
    #
    # **Important:**
    #
    # Do not include any security-sensitive information including account
    # access IDs, secrets, or tokens in any hyperparameter fields. As part
    # of the shared responsibility model, you are responsible for any
    # potential exposure, unauthorized access, or compromise of your
    # sensitive data if caused by any security-sensitive information
    # included in the request hyperparameter variable or plain text fields..
    json_operation create_hyper_parameter_tuning_job, "CreateHyperParameterTuningJob", ::AWS::SageMaker::CreateHyperParameterTuningJobRequest, ::AWS::SageMaker::CreateHyperParameterTuningJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates a custom SageMaker AI image. A SageMaker AI image is a set of
    # image versions. Each image version represents a container image stored
    # in Amazon ECR. For more information, see [Bring your own SageMaker AI
    # image](https://docs.aws.amazon.com/sagemaker/latest/dg/studio-byoi.html).
    json_operation create_image, "CreateImage", ::AWS::SageMaker::CreateImageRequest, ::AWS::SageMaker::CreateImageResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates a version of the SageMaker AI image specified by `ImageName`.
    # The version represents the Amazon ECR container image specified by
    # `BaseImage`.
    json_operation create_image_version, "CreateImageVersion", ::AWS::SageMaker::CreateImageVersionRequest, ::AWS::SageMaker::CreateImageVersionResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound],
      idempotency_token: true

    # Creates an inference component, which is a SageMaker AI hosting object
    # that you can use to deploy a model to an endpoint. In the inference
    # component settings, you specify the model, the endpoint, and how the
    # model utilizes the resources that the endpoint hosts. You can optimize
    # resource utilization by tailoring how the required CPU cores,
    # accelerators, and memory are allocated. You can deploy multiple
    # inference components to an endpoint, where each inference component
    # contains one model and the resource utilization needs for that
    # individual model. After you deploy an inference component, you can
    # directly invoke the associated model when you use the InvokeEndpoint
    # API action.
    json_operation create_inference_component, "CreateInferenceComponent", ::AWS::SageMaker::CreateInferenceComponentRequest, ::AWS::SageMaker::CreateInferenceComponentResponse,
      errors: [ResourceLimitExceeded]

    # Creates an inference experiment using the configurations specified in
    # the request.
    #
    # Use this API to setup and schedule an experiment to compare model
    # variants on a Amazon SageMaker inference endpoint. For more
    # information about inference experiments, see [Shadow
    # tests](https://docs.aws.amazon.com/sagemaker/latest/dg/shadow-tests.html).
    #
    # Amazon SageMaker begins your experiment at the scheduled time and
    # routes traffic to your endpoint's model variants based on your
    # specified configuration.
    #
    # While the experiment is in progress or after it has concluded, you can
    # view metrics that compare your model variants. For more information,
    # see [View, monitor, and edit shadow
    # tests](https://docs.aws.amazon.com/sagemaker/latest/dg/shadow-tests-view-monitor-edit.html).
    json_operation create_inference_experiment, "CreateInferenceExperiment", ::AWS::SageMaker::CreateInferenceExperimentRequest, ::AWS::SageMaker::CreateInferenceExperimentResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Starts a recommendation job. You can create either an instance
    # recommendation or load test job.
    json_operation create_inference_recommendations_job, "CreateInferenceRecommendationsJob", ::AWS::SageMaker::CreateInferenceRecommendationsJobRequest, ::AWS::SageMaker::CreateInferenceRecommendationsJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates an inference router. An inference router is a Regional
    # SageMaker AI resource that sends each inference request to one of the
    # endpoints or inference components that you list for a routing target.
    # These destinations can be in any Amazon Web Services account, and in
    # any Amazon Web Services Region in the same partition as the router.
    #
    # The router's status is `Creating` until it's ready to use. SageMaker
    # AI checks that each endpoint is a real-time or asynchronous endpoint,
    # as the routing target requires, and rejects one of the wrong type. It
    # checks endpoints in other accounts with your credentials, so the
    # endpoint policy must allow `sagemaker:DescribeEndpoint`. SageMaker AI
    # accepts an endpoint that it can't check, for example one that doesn't
    # exist. Requests to it fail if it's the wrong type or doesn't exist. To
    # see the status of each destination, call
    # [DescribeInferenceRouter](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeInferenceRouter.html)
    # and see the `RoutingStatus` of each destination.
    #
    # To invoke the router, use `InvokeInferenceRouter` or
    # `InvokeInferenceRouterAsync`. For information about inference routers,
    # see [Route requests across Regions with inference
    # routers](https://docs.aws.amazon.com/sagemaker/latest/dg/inference-router.html).
    json_operation create_inference_router, "CreateInferenceRouter", ::AWS::SageMaker::CreateInferenceRouterRequest, ::AWS::SageMaker::CreateInferenceRouterResponse,
      errors: [ConflictException, ResourceAlreadyExists, ResourceLimitExceeded],
      idempotency_token: true

    # Creates a model customization job in Amazon SageMaker. A job runs a
    # workload based on the job category and configuration you provide. You
    # specify the job category, a schema-versioned configuration document,
    # and an IAM role that grants Amazon SageMaker permission to access
    # resources on your behalf.
    #
    # Specify one of the following job categories, which determines the type
    # of workload that the job runs:
    #
    # AgentRFT
    #
    # Fine-tune a model using multi-turn reinforcement learning with reward
    # signals.
    #
    # AgentRFTEvaluation
    #
    # Evaluate a fine-tuned or base model by running multi-turn rollouts
    # against a held-out prompt dataset. This category computes metrics such
    # as pass@k and mean reward.
    #
    # DataQualityEvaluation
    #
    # Evaluate the quality of a generated or bring-your-own dataset using
    # quality metrics or your own specification.
    #
    # DataTransformation
    #
    # Transform datasets into the format you need, for example for model
    # customization.
    #
    # GapAnalysis
    #
    # Run a gap analysis job. Analyze completed model evaluation results
    # against your evaluation criteria to find the records that fail and
    # categorize the failures behind model underperformance in your domain.
    #
    # GenAIEvaluation
    #
    # Evaluate models against evaluation criteria, such as large language
    # model (LLM)-as-a-judge evaluators, or score your own pre-generated
    # responses. Use this category to check response quality before you
    # deploy.
    #
    # SyntheticDataGeneration
    #
    # Generate synthetic training and testing datasets from your context
    # data and specifications.
    #
    # Before creating a job, call `ListJobSchemaVersions` and
    # `DescribeJobSchemaVersion` to retrieve the configuration schema for
    # your job category. The `JobConfigDocument` must conform to the schema
    # specified by `JobConfigSchemaVersion`.
    #
    # The following operations are related to `CreateJob`:
    #
    # - `DescribeJob`
    # - `ListJobs`
    # - `StopJob`
    # - `DeleteJob`
    # - `ListJobSchemaVersions`
    # - `DescribeJobSchemaVersion`
    json_operation create_job, "CreateJob", ::AWS::SageMaker::CreateJobRequest, ::AWS::SageMaker::CreateJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Creates a job that uses workers to label the data objects in your
    # input dataset. You can use the labeled data to train machine learning
    # models.
    #
    # You can select your workforce from one of three providers:
    #
    # - A private workforce that you create. It can include employees,
    #   contractors, and outside experts. Use a private workforce when want
    #   the data to stay within your organization or when a specific set of
    #   skills is required.
    # - One or more vendors that you select from the Amazon Web Services
    #   Marketplace. Vendors provide expertise in specific areas.
    # - The Amazon Mechanical Turk workforce. This is the largest workforce,
    #   but it should only be used for public data or data that has been
    #   stripped of any personally identifiable information.
    #
    # You can also use *automated data labeling* to reduce the number of
    # data objects that need to be labeled by a human. Automated data
    # labeling uses *active learning* to determine if a data object can be
    # labeled by machine or if it needs to be sent to a human worker. For
    # more information, see [Using Automated Data
    # Labeling](https://docs.aws.amazon.com/sagemaker/latest/dg/sms-automated-labeling.html).
    #
    # The data objects to be labeled are contained in an Amazon S3 bucket.
    # You create a *manifest file* that describes the location of each
    # object. For more information, see [Using Input and Output
    # Data](https://docs.aws.amazon.com/sagemaker/latest/dg/sms-data.html).
    #
    # The output can be used as the manifest file for another labeling job
    # or as training data for your machine learning models.
    #
    # You can use this operation to create a static labeling job or a
    # streaming labeling job. A static labeling job stops if all data
    # objects in the input manifest file identified in `ManifestS3Uri` have
    # been labeled. A streaming labeling job runs perpetually until it is
    # manually stopped, or remains idle for 10 days. You can send new data
    # objects to an active (`InProgress`) streaming labeling job in real
    # time. To learn how to create a static labeling job, see [Create a
    # Labeling Job
    # (API)](https://docs.aws.amazon.com/sagemaker/latest/dg/sms-create-labeling-job-api.html)
    # in the Amazon SageMaker Developer Guide. To learn how to create a
    # streaming labeling job, see [Create a Streaming Labeling
    # Job](https://docs.aws.amazon.com/sagemaker/latest/dg/sms-streaming-create-job.html).
    json_operation create_labeling_job, "CreateLabelingJob", ::AWS::SageMaker::CreateLabelingJobRequest, ::AWS::SageMaker::CreateLabelingJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates a leaderboard. A leaderboard ranks candidates, such as your
    # models, by the evaluation metrics that you add to it with
    # `AddCandidate`.
    #
    # The leaderboard name must be unique in your account in the current
    # Region. If a leaderboard with the same name already exists,
    # `CreateLeaderboard` returns a `ResourceAlreadyExists` error.
    json_operation create_leaderboard, "CreateLeaderboard", ::AWS::SageMaker::CreateLeaderboardRequest, ::AWS::SageMaker::CreateLeaderboardResponse,
      errors: [ConflictException, ResourceAlreadyExists, ResourceLimitExceeded],
      idempotency_token: true

    # Creates an MLflow Tracking Server using a general purpose Amazon S3
    # bucket as the artifact store.
    json_operation create_mlflow_app, "CreateMlflowApp", ::AWS::SageMaker::CreateMlflowAppRequest, ::AWS::SageMaker::CreateMlflowAppResponse,
      errors: [ResourceLimitExceeded]

    # Creates an MLflow Tracking Server using a general purpose Amazon S3
    # bucket as the artifact store. For more information, see [Create an
    # MLflow Tracking
    # Server](https://docs.aws.amazon.com/sagemaker/latest/dg/mlflow-create-tracking-server.html).
    json_operation create_mlflow_tracking_server, "CreateMlflowTrackingServer", ::AWS::SageMaker::CreateMlflowTrackingServerRequest, ::AWS::SageMaker::CreateMlflowTrackingServerResponse,
      errors: [ResourceLimitExceeded]

    # Creates a model in SageMaker. In the request, you name the model and
    # describe a primary container. For the primary container, you specify
    # the Docker image that contains inference code, artifacts (from prior
    # training), and a custom environment map that the inference code uses
    # when you deploy the model for predictions.
    #
    # Use this API to create a model if you want to use SageMaker hosting
    # services or run a batch transform job.
    #
    # To host your model, you create an endpoint configuration with the
    # `CreateEndpointConfig` API, and then create an endpoint with the
    # `CreateEndpoint` API. SageMaker then deploys all of the containers
    # that you defined for the model in the hosting environment.
    #
    # To run a batch transform using your model, you start a job with the
    # `CreateTransformJob` API. SageMaker uses your model and your dataset
    # to get inferences which are then saved to a specified S3 location.
    #
    # In the request, you also provide an IAM role that SageMaker can assume
    # to access model artifacts and docker image for deployment on ML
    # compute hosting instances or for batch transform jobs. In addition,
    # you also use the IAM role to manage permissions the inference code
    # needs. For example, if the inference code access any other Amazon Web
    # Services resources, you grant necessary permissions via this role.
    json_operation create_model, "CreateModel", ::AWS::SageMaker::CreateModelRequest, ::AWS::SageMaker::CreateModelResponse,
      errors: [ResourceLimitExceeded]

    # Creates the definition for a model bias job.
    json_operation create_model_bias_job_definition, "CreateModelBiasJobDefinition", ::AWS::SageMaker::CreateModelBiasJobDefinitionRequest, ::AWS::SageMaker::CreateModelBiasJobDefinitionResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates an Amazon SageMaker Model Card.
    #
    # For information about how to use model cards, see [Amazon SageMaker
    # Model
    # Card](https://docs.aws.amazon.com/sagemaker/latest/dg/model-cards.html).
    json_operation create_model_card, "CreateModelCard", ::AWS::SageMaker::CreateModelCardRequest, ::AWS::SageMaker::CreateModelCardResponse,
      errors: [ConflictException, ResourceLimitExceeded]

    # Creates an Amazon SageMaker Model Card export job.
    json_operation create_model_card_export_job, "CreateModelCardExportJob", ::AWS::SageMaker::CreateModelCardExportJobRequest, ::AWS::SageMaker::CreateModelCardExportJobResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound]

    # Creates the definition for a model explainability job.
    json_operation create_model_explainability_job_definition, "CreateModelExplainabilityJobDefinition", ::AWS::SageMaker::CreateModelExplainabilityJobDefinitionRequest, ::AWS::SageMaker::CreateModelExplainabilityJobDefinitionResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates a model monitor configuration.
    #
    # The operation runs synchronously and is idempotent. If you retry the
    # request with the same `ClientToken`, you get the result of the
    # original request.
    json_operation create_model_monitor_config, "CreateModelMonitorConfig", ::AWS::SageMaker::CreateModelMonitorConfigRequest, ::AWS::SageMaker::CreateModelMonitorConfigResponse,
      errors: [ConflictException, ResourceInUse, ResourceLimitExceeded, ResourceNotFound],
      idempotency_token: true

    # Creates a model package that you can use to create SageMaker models or
    # list on Amazon Web Services Marketplace, or a versioned model that is
    # part of a model group. Buyers can subscribe to model packages listed
    # on Amazon Web Services Marketplace to create models in SageMaker.
    #
    # To create a model package by specifying a Docker container that
    # contains your inference code and the Amazon S3 location of your model
    # artifacts, provide values for `InferenceSpecification`. To create a
    # model from an algorithm resource that you created or subscribed to in
    # Amazon Web Services Marketplace, provide a value for
    # `SourceAlgorithmSpecification`.
    #
    # **Note:**
    #
    # There are two types of model packages:
    #
    # - Versioned - a model that is part of a model group in the model
    #   registry.
    # - Unversioned - a model package that is not part of a model group.
    json_operation create_model_package, "CreateModelPackage", ::AWS::SageMaker::CreateModelPackageRequest, ::AWS::SageMaker::CreateModelPackageResponse,
      errors: [ConflictException, ResourceLimitExceeded],
      idempotency_token: true

    # Creates a model group. A model group contains a group of model
    # versions.
    json_operation create_model_package_group, "CreateModelPackageGroup", ::AWS::SageMaker::CreateModelPackageGroupRequest, ::AWS::SageMaker::CreateModelPackageGroupResponse,
      errors: [ResourceLimitExceeded]

    # Creates a definition for a job that monitors model quality and drift.
    # For information about model monitor, see [Amazon SageMaker AI Model
    # Monitor](https://docs.aws.amazon.com/sagemaker/latest/dg/model-monitor.html).
    json_operation create_model_quality_job_definition, "CreateModelQualityJobDefinition", ::AWS::SageMaker::CreateModelQualityJobDefinitionRequest, ::AWS::SageMaker::CreateModelQualityJobDefinitionResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates a schedule that regularly starts Amazon SageMaker AI
    # Processing Jobs to monitor the data captured for an Amazon SageMaker
    # AI Endpoint.
    json_operation create_monitoring_schedule, "CreateMonitoringSchedule", ::AWS::SageMaker::CreateMonitoringScheduleRequest, ::AWS::SageMaker::CreateMonitoringScheduleResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates an SageMaker AI notebook instance. A notebook instance is a
    # machine learning (ML) compute instance running on a Jupyter notebook.
    #
    # In a `CreateNotebookInstance` request, specify the type of ML compute
    # instance that you want to run. SageMaker AI launches the instance,
    # installs common libraries that you can use to explore datasets for
    # model training, and attaches an ML storage volume to the notebook
    # instance.
    #
    # SageMaker AI also provides a set of example notebooks. Each notebook
    # demonstrates how to use SageMaker AI with a specific algorithm or with
    # a machine learning framework.
    #
    # After receiving the request, SageMaker AI does the following:
    #
    # - Creates a network interface in the SageMaker AI VPC.
    # - (Option) If you specified `SubnetId`, SageMaker AI creates a network
    #   interface in your own VPC, which is inferred from the subnet ID that
    #   you provide in the input. When creating this network interface,
    #   SageMaker AI attaches the security group that you specified in the
    #   request to the network interface that it creates in your VPC.
    # - Launches an EC2 instance of the type specified in the request in the
    #   SageMaker AI VPC. If you specified `SubnetId` of your VPC, SageMaker
    #   AI specifies both network interfaces when launching this instance.
    #   This enables inbound traffic from your own VPC to the notebook
    #   instance, assuming that the security groups allow it.
    #
    # After creating the notebook instance, SageMaker AI returns its Amazon
    # Resource Name (ARN). You can't change the name of a notebook instance
    # after you create it.
    #
    # After SageMaker AI creates the notebook instance, you can connect to
    # the Jupyter server and work in Jupyter notebooks. For example, you can
    # write code to explore a dataset that you can use for model training,
    # train a model, host models by creating SageMaker AI endpoints, and
    # validate hosted models.
    #
    # For more information, see [How It
    # Works](https://docs.aws.amazon.com/sagemaker/latest/dg/how-it-works.html).
    json_operation create_notebook_instance, "CreateNotebookInstance", ::AWS::SageMaker::CreateNotebookInstanceRequest, ::AWS::SageMaker::CreateNotebookInstanceResponse,
      errors: [ResourceLimitExceeded]

    # Creates a lifecycle configuration that you can associate with a
    # notebook instance. A *lifecycle configuration* is a collection of
    # shell scripts that run when you create or start a notebook instance.
    #
    # Each lifecycle configuration script has a limit of 16384 characters.
    #
    # The value of the `$PATH` environment variable that is available to
    # both scripts is `/sbin:bin:/usr/sbin:/usr/bin`.
    #
    # View Amazon CloudWatch Logs for notebook instance lifecycle
    # configurations in log group `/aws/sagemaker/NotebookInstances` in log
    # stream `[notebook-instance-name]/[LifecycleConfigHook]`.
    #
    # Lifecycle configuration scripts cannot run for longer than 5 minutes.
    # If a script runs for longer than 5 minutes, it fails and the notebook
    # instance is not created or started.
    #
    # For information about notebook instance lifestyle configurations, see
    # [Step 2.1: (Optional) Customize a Notebook
    # Instance](https://docs.aws.amazon.com/sagemaker/latest/dg/notebook-lifecycle-config.html).
    #
    # **Note:**
    #
    # Lifecycle configuration scripts execute with root access and the
    # notebook instance's IAM execution role privileges. Grant this
    # permission only to trusted principals. See [Customize a Notebook
    # Instance Using a Lifecycle Configuration
    # Script](https://docs.aws.amazon.com/sagemaker/latest/dg/notebook-lifecycle-config.html)
    # for security best practices.
    json_operation create_notebook_instance_lifecycle_config, "CreateNotebookInstanceLifecycleConfig", ::AWS::SageMaker::CreateNotebookInstanceLifecycleConfigRequest, ::AWS::SageMaker::CreateNotebookInstanceLifecycleConfigResponse,
      errors: [ResourceLimitExceeded]

    # Creates a job that optimizes a model for inference performance. To
    # create the job, you provide the location of a source model, and you
    # provide the settings for the optimization techniques that you want the
    # job to apply. When the job completes successfully, SageMaker uploads
    # the new optimized model to the output destination that you specify.
    #
    # For more information about how to use this action, and about the
    # supported optimization techniques, see [Optimize model inference with
    # Amazon
    # SageMaker](https://docs.aws.amazon.com/sagemaker/latest/dg/model-optimize.html).
    json_operation create_optimization_job, "CreateOptimizationJob", ::AWS::SageMaker::CreateOptimizationJobRequest, ::AWS::SageMaker::CreateOptimizationJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates an Amazon SageMaker Partner AI App.
    json_operation create_partner_app, "CreatePartnerApp", ::AWS::SageMaker::CreatePartnerAppRequest, ::AWS::SageMaker::CreatePartnerAppResponse,
      errors: [ConflictException, ResourceLimitExceeded],
      idempotency_token: true

    # Creates a presigned URL to access an Amazon SageMaker Partner AI App.
    json_operation create_partner_app_presigned_url, "CreatePartnerAppPresignedUrl", ::AWS::SageMaker::CreatePartnerAppPresignedUrlRequest, ::AWS::SageMaker::CreatePartnerAppPresignedUrlResponse,
      errors: [ResourceNotFound]

    # Creates a pipeline using a JSON pipeline definition.
    json_operation create_pipeline, "CreatePipeline", ::AWS::SageMaker::CreatePipelineRequest, ::AWS::SageMaker::CreatePipelineResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound],
      idempotency_token: true

    # Creates a URL for a specified UserProfile in a Domain. When accessed
    # in a web browser, the user will be automatically signed in to the
    # domain, and granted access to all of the Apps and files associated
    # with the Domain's Amazon Elastic File System volume. This operation
    # can only be called when the authentication mode equals IAM.
    #
    # The IAM role or user passed to this API defines the permissions to
    # access the app. Once the presigned URL is created, no additional
    # permission is required to access this URL. IAM authorization policies
    # for this API are also enforced for every HTTP request and WebSocket
    # frame that attempts to connect to the app.
    #
    # You can restrict access to this API and to the URL that it returns to
    # a list of IP addresses, Amazon VPCs or Amazon VPC Endpoints that you
    # specify. For more information, see [Connect to Amazon SageMaker AI
    # Studio Through an Interface VPC
    # Endpoint](https://docs.aws.amazon.com/sagemaker/latest/dg/studio-interface-endpoint.html)
    # .
    #
    # **Note:**
    #
    # - The URL that you get from a call to `CreatePresignedDomainUrl` has a
    #   default timeout of 5 minutes. You can configure this value using
    #   `ExpiresInSeconds`. If you try to use the URL after the timeout
    #   limit expires, you are directed to the Amazon Web Services console
    #   sign-in page.
    # - The JupyterLab session default expiration time is 12 hours. You can
    #   configure this value using SessionExpirationDurationInSeconds.
    json_operation create_presigned_domain_url, "CreatePresignedDomainUrl", ::AWS::SageMaker::CreatePresignedDomainUrlRequest, ::AWS::SageMaker::CreatePresignedDomainUrlResponse,
      errors: [ResourceNotFound]

    # Returns a presigned URL that you can use to connect to the MLflow UI
    # attached to your MLflow App. For more information, see [Launch the
    # MLflow UI using a presigned
    # URL](https://docs.aws.amazon.com/sagemaker/latest/dg/mlflow-launch-ui.html).
    json_operation create_presigned_mlflow_app_url, "CreatePresignedMlflowAppUrl", ::AWS::SageMaker::CreatePresignedMlflowAppUrlRequest, ::AWS::SageMaker::CreatePresignedMlflowAppUrlResponse,
      errors: [ResourceNotFound]

    # Returns a presigned URL that you can use to connect to the MLflow UI
    # attached to your tracking server. For more information, see [Launch
    # the MLflow UI using a presigned
    # URL](https://docs.aws.amazon.com/sagemaker/latest/dg/mlflow-launch-ui.html).
    json_operation create_presigned_mlflow_tracking_server_url, "CreatePresignedMlflowTrackingServerUrl", ::AWS::SageMaker::CreatePresignedMlflowTrackingServerUrlRequest, ::AWS::SageMaker::CreatePresignedMlflowTrackingServerUrlResponse,
      errors: [ResourceNotFound]

    # Returns a URL that you can use to connect to the Jupyter server from a
    # notebook instance. In the SageMaker AI console, when you choose `Open`
    # next to a notebook instance, SageMaker AI opens a new tab showing the
    # Jupyter server home page from the notebook instance. The console uses
    # this API to get the URL and show the page.
    #
    # The IAM role or user used to call this API defines the permissions to
    # access the notebook instance. Once the presigned URL is created, no
    # additional permission is required to access this URL. IAM
    # authorization policies for this API are also enforced for every HTTP
    # request and WebSocket frame that attempts to connect to the notebook
    # instance.
    #
    # You can restrict access to this API and to the URL that it returns to
    # a list of IP addresses that you specify. Use the `NotIpAddress`
    # condition operator and the `aws:SourceIP` condition context key to
    # specify the list of IP addresses that you want to have access to the
    # notebook instance. For more information, see [Limit Access to a
    # Notebook Instance by IP
    # Address](https://docs.aws.amazon.com/sagemaker/latest/dg/security_iam_id-based-policy-examples.html#nbi-ip-filter).
    #
    # **Note:**
    #
    # The URL that you get from a call to
    # [CreatePresignedNotebookInstanceUrl](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreatePresignedNotebookInstanceUrl.html)
    # is valid only for 5 minutes. If you try to use the URL after the
    # 5-minute limit expires, you are directed to the Amazon Web Services
    # console sign-in page.
    json_operation create_presigned_notebook_instance_url, "CreatePresignedNotebookInstanceUrl", ::AWS::SageMaker::CreatePresignedNotebookInstanceUrlRequest, ::AWS::SageMaker::CreatePresignedNotebookInstanceUrlResponse

    # Creates a processing job.
    json_operation create_processing_job, "CreateProcessingJob", ::AWS::SageMaker::CreateProcessingJobRequest, ::AWS::SageMaker::CreateProcessingJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Creates a machine learning (ML) project. You can create the following
    # types of projects:
    #
    # - `CLASSIC` - A project that contains one or more templates that set
    #   up an ML pipeline from training to deploying an approved model. To
    #   create a `CLASSIC` project, specify
    #   `ServiceCatalogProvisioningDetails` or `TemplateProviders`.
    # - `STANDARD` - A project that SageMaker sets up with an Amazon Web
    #   Services CodeCommit repository and a leaderboard. To create a
    #   `STANDARD` project, specify `ProjectConfig`.
    #
    # `STANDARD` projects are available only in the US East (N. Virginia)
    # and US West (Oregon) Regions.
    json_operation create_project, "CreateProject", ::AWS::SageMaker::CreateProjectRequest, ::AWS::SageMaker::CreateProjectResponse,
      errors: [ResourceLimitExceeded]

    # Creates a private space or a space used for real time collaboration in
    # a domain.
    json_operation create_space, "CreateSpace", ::AWS::SageMaker::CreateSpaceRequest, ::AWS::SageMaker::CreateSpaceResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Creates a new Amazon SageMaker AI Studio Lifecycle Configuration.
    json_operation create_studio_lifecycle_config, "CreateStudioLifecycleConfig", ::AWS::SageMaker::CreateStudioLifecycleConfigRequest, ::AWS::SageMaker::CreateStudioLifecycleConfigResponse,
      errors: [ResourceInUse]

    # Starts a model training job. After training completes, SageMaker saves
    # the resulting model artifacts to an Amazon S3 location that you
    # specify.
    #
    # If you choose to host your model using SageMaker hosting services, you
    # can use the resulting model artifacts as part of the model. You can
    # also use the artifacts in a machine learning service other than
    # SageMaker, provided that you know how to use them for inference.
    #
    # In the request body, you provide the following:
    #
    # - `AlgorithmSpecification` - Identifies the training algorithm to use.
    # - `HyperParameters` - Specify these algorithm-specific parameters to
    #   enable the estimation of model parameters during training.
    #   Hyperparameters can be tuned to optimize this learning process. For
    #   a list of hyperparameters for each training algorithm provided by
    #   SageMaker, see
    #   [Algorithms](https://docs.aws.amazon.com/sagemaker/latest/dg/algos.html).
    #   Do not include any security-sensitive information including account
    #   access IDs, secrets, or tokens in any hyperparameter fields. As part
    #   of the shared responsibility model, you are responsible for any
    #   potential exposure, unauthorized access, or compromise of your
    #   sensitive data if caused by security-sensitive information included
    #   in the request hyperparameter variable or plain text fields.
    # - `InputDataConfig` - Describes the input required by the training job
    #   and the Amazon S3, EFS, or FSx location where it is stored.
    # - `OutputDataConfig` - Identifies the Amazon S3 bucket where you want
    #   SageMaker to save the results of model training.
    # - `ResourceConfig` - Identifies the resources, ML compute instances,
    #   and ML storage volumes to deploy for model training. In distributed
    #   training, you specify more than one instance.
    # - `EnableManagedSpotTraining` - Optimize the cost of training machine
    #   learning models by up to 80% by using Amazon EC2 Spot instances. For
    #   more information, see [Managed Spot
    #   Training](https://docs.aws.amazon.com/sagemaker/latest/dg/model-managed-spot-training.html).
    # - `RoleArn` - The Amazon Resource Name (ARN) that SageMaker assumes to
    #   perform tasks on your behalf during model training. You must grant
    #   this role the necessary permissions so that SageMaker can
    #   successfully complete model training.
    # - `StoppingCondition` - To help cap training costs, use
    #   `MaxRuntimeInSeconds` to set a time limit for training. Use
    #   `MaxWaitTimeInSeconds` to specify how long a managed spot training
    #   job has to complete.
    # - `Environment` - The environment variables to set in the Docker
    #   container. Do not include any security-sensitive information
    #   including account access IDs, secrets, or tokens in any environment
    #   fields. As part of the shared responsibility model, you are
    #   responsible for any potential exposure, unauthorized access, or
    #   compromise of your sensitive data if caused by security-sensitive
    #   information included in the request environment variable or plain
    #   text fields.
    # - `RetryStrategy` - The number of times to retry the job when the job
    #   fails due to an `InternalServerError`.
    #
    # For more information about SageMaker, see [How It
    # Works](https://docs.aws.amazon.com/sagemaker/latest/dg/how-it-works.html).
    json_operation create_training_job, "CreateTrainingJob", ::AWS::SageMaker::CreateTrainingJobRequest, ::AWS::SageMaker::CreateTrainingJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Creates a new training plan in SageMaker to reserve compute capacity.
    #
    # Amazon SageMaker Training Plan is a capability within SageMaker that
    # allows customers to reserve and manage GPU capacity for large-scale AI
    # model training. It provides a way to secure predictable access to
    # computational resources within specific timelines and budgets, without
    # the need to manage underlying infrastructure.
    #
    # **How it works**
    #
    # Plans can be created for specific resources such as SageMaker Training
    # Jobs or SageMaker HyperPod clusters, automatically provisioning
    # resources, setting up infrastructure, executing workloads, and
    # handling infrastructure failures.
    #
    # After you create a plan, you can associate it with more target
    # resources by using
    # [UpdateTrainingPlan](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_UpdateTrainingPlan.html),
    # so that several types of workloads can use one plan's capacity.
    #
    # **Plan creation workflow**
    #
    # - Users search for available plan offerings based on their
    #   requirements (e.g., instance type, count, start time, duration)
    #   using the `SearchTrainingPlanOfferings` API operation.
    # - They create a plan that best matches their needs using the ID of the
    #   plan offering they want to use.
    # - After successful upfront payment, the plan's status becomes
    #   `Scheduled`.
    # - The plan can be used to: Queue training jobs.
    # - Allocate to an instance group of a SageMaker HyperPod cluster.
    #
    # When the plan start date arrives, it becomes `Active`. Based on
    # available reserved capacity:
    #
    # - Training jobs are launched.
    # - Instance groups are provisioned.
    #
    # **Plan composition**
    #
    # A plan can consist of one or more Reserved Capacities, each defined by
    # a specific instance type, quantity, Availability Zone, duration, and
    # start and end times. For more information about Reserved Capacity, see
    # `ReservedCapacitySummary`.
    json_operation create_training_plan, "CreateTrainingPlan", ::AWS::SageMaker::CreateTrainingPlanRequest, ::AWS::SageMaker::CreateTrainingPlanResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Creates a training session in Amazon SageMaker. A training session
    # provisions compute resources for fine-tuning a foundation model using
    # Low-Rank Adaptation (LoRA). After the session is created, you can
    # submit training operations and sample inference requests through the
    # Amazon SageMaker Training Session Runtime API.
    #
    # The following operations are related to `CreateTrainingSession`:
    #
    # - `DescribeTrainingSession`
    # - `ListTrainingSessions`
    # - `StopTrainingSession`
    # - `DeleteTrainingSession`
    json_operation create_training_session, "CreateTrainingSession", ::AWS::SageMaker::CreateTrainingSessionRequest, ::AWS::SageMaker::CreateTrainingSessionResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Starts a transform job. A transform job uses a trained model to get
    # inferences on a dataset and saves these results to an Amazon S3
    # location that you specify.
    #
    # To perform batch transformations, you create a transform job and use
    # the data that you have readily available.
    #
    # In the request body, you provide the following:
    #
    # - `TransformJobName` - Identifies the transform job. The name must be
    #   unique within an Amazon Web Services Region in an Amazon Web
    #   Services account.
    # - `ModelName` - Identifies the model to use. `ModelName` must be the
    #   name of an existing Amazon SageMaker model in the same Amazon Web
    #   Services Region and Amazon Web Services account. For information on
    #   creating a model, see
    #   [CreateModel](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateModel.html).
    # - `TransformInput` - Describes the dataset to be transformed and the
    #   Amazon S3 location where it is stored.
    # - `TransformOutput` - Identifies the Amazon S3 location where you want
    #   Amazon SageMaker to save the results from the transform job.
    # - `TransformResources` - Identifies the ML compute instances and AMI
    #   image versions for the transform job.
    #
    # For more information about how batch transformation works, see [Batch
    # Transform](https://docs.aws.amazon.com/sagemaker/latest/dg/batch-transform.html).
    json_operation create_transform_job, "CreateTransformJob", ::AWS::SageMaker::CreateTransformJobRequest, ::AWS::SageMaker::CreateTransformJobResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Creates an SageMaker *trial*. A trial is a set of steps called *trial
    # components* that produce a machine learning model. A trial is part of
    # a single SageMaker *experiment*.
    #
    # When you use SageMaker Studio or the SageMaker Python SDK, all
    # experiments, trials, and trial components are automatically tracked,
    # logged, and indexed. When you use the Amazon Web Services SDK for
    # Python (Boto), you must use the logging APIs provided by the SDK.
    #
    # You can add tags to a trial and then use the
    # [Search](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_Search.html)
    # API to search for the tags.
    #
    # To get a list of all your trials, call the
    # [ListTrials](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_ListTrials.html)
    # API. To view a trial's properties, call the
    # [DescribeTrial](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeTrial.html)
    # API. To create a trial component, call the
    # [CreateTrialComponent](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateTrialComponent.html)
    # API.
    json_operation create_trial, "CreateTrial", ::AWS::SageMaker::CreateTrialRequest, ::AWS::SageMaker::CreateTrialResponse,
      errors: [ResourceLimitExceeded, ResourceNotFound]

    # Creates a *trial component*, which is a stage of a machine learning
    # *trial*. A trial is composed of one or more trial components. A trial
    # component can be used in multiple trials.
    #
    # Trial components include pre-processing jobs, training jobs, and batch
    # transform jobs.
    #
    # When you use SageMaker Studio or the SageMaker Python SDK, all
    # experiments, trials, and trial components are automatically tracked,
    # logged, and indexed. When you use the Amazon Web Services SDK for
    # Python (Boto), you must use the logging APIs provided by the SDK.
    #
    # You can add tags to a trial component and then use the
    # [Search](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_Search.html)
    # API to search for the tags.
    json_operation create_trial_component, "CreateTrialComponent", ::AWS::SageMaker::CreateTrialComponentRequest, ::AWS::SageMaker::CreateTrialComponentResponse,
      errors: [ResourceLimitExceeded]

    # Creates a user profile. A user profile represents a single user within
    # a domain, and is the main way to reference a "person" for the purposes
    # of sharing, reporting, and other user-oriented features. This entity
    # is created when a user onboards to a domain. If an administrator
    # invites a person by email or imports them from IAM Identity Center, a
    # user profile is automatically created. A user profile is the primary
    # holder of settings for an individual user and has a reference to the
    # user's private Amazon Elastic File System home directory.
    json_operation create_user_profile, "CreateUserProfile", ::AWS::SageMaker::CreateUserProfileRequest, ::AWS::SageMaker::CreateUserProfileResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Use this operation to create a workforce. This operation will return
    # an error if a workforce already exists in the Amazon Web Services
    # Region that you specify. You can only create one workforce in each
    # Amazon Web Services Region per Amazon Web Services account.
    #
    # If you want to create a new workforce in an Amazon Web Services Region
    # where a workforce already exists, use the
    # [DeleteWorkforce](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DeleteWorkforce.html)
    # API operation to delete the existing workforce and then use
    # `CreateWorkforce` to create a new workforce.
    #
    # To create a private workforce using Amazon Cognito, you must specify a
    # Cognito user pool in `CognitoConfig`. You can also create an Amazon
    # Cognito workforce using the Amazon SageMaker console. For more
    # information, see [Create a Private Workforce (Amazon
    # Cognito)](https://docs.aws.amazon.com/sagemaker/latest/dg/sms-workforce-create-private.html).
    #
    # To create a private workforce using your own OIDC Identity Provider
    # (IdP), specify your IdP configuration in `OidcConfig`. Your OIDC IdP
    # must support *groups* because groups are used by Ground Truth and
    # Amazon A2I to create work teams. For more information, see [Create a
    # Private Workforce (OIDC
    # IdP)](https://docs.aws.amazon.com/sagemaker/latest/dg/sms-workforce-create-private-oidc.html).
    json_operation create_workforce, "CreateWorkforce", ::AWS::SageMaker::CreateWorkforceRequest, ::AWS::SageMaker::CreateWorkforceResponse

    # Creates a new work team for labeling your data. A work team is defined
    # by one or more Amazon Cognito user pools. You must first create the
    # user pools before you can create a work team.
    #
    # You cannot create more than 25 work teams in an account and region.
    json_operation create_workteam, "CreateWorkteam", ::AWS::SageMaker::CreateWorkteamRequest, ::AWS::SageMaker::CreateWorkteamResponse,
      errors: [ResourceInUse, ResourceLimitExceeded]

    # Deletes an action.
    json_operation delete_action, "DeleteAction", ::AWS::SageMaker::DeleteActionRequest, ::AWS::SageMaker::DeleteActionResponse,
      errors: [ResourceNotFound]

    # Deletes the specified AI benchmark job.
    json_operation delete_ai_benchmark_job, "DeleteAIBenchmarkJob", ::AWS::SageMaker::DeleteAIBenchmarkJobRequest, ::AWS::SageMaker::DeleteAIBenchmarkJobResponse,
      errors: [ResourceNotFound]

    # Deletes the specified AI recommendation job.
    json_operation delete_ai_recommendation_job, "DeleteAIRecommendationJob", ::AWS::SageMaker::DeleteAIRecommendationJobRequest, ::AWS::SageMaker::DeleteAIRecommendationJobResponse,
      errors: [ResourceNotFound]

    # Deletes the specified AI workload configuration. You cannot delete a
    # configuration that is referenced by an active benchmark job.
    json_operation delete_ai_workload_config, "DeleteAIWorkloadConfig", ::AWS::SageMaker::DeleteAIWorkloadConfigRequest, ::AWS::SageMaker::DeleteAIWorkloadConfigResponse,
      errors: [ResourceInUse, ResourceNotFound]

    # Removes the specified algorithm from your account.
    json_operation delete_algorithm, "DeleteAlgorithm", ::AWS::SageMaker::DeleteAlgorithmRequest, nil, return_type: Nil,
      errors: [ConflictException]

    # Used to stop and delete an app.
    json_operation delete_app, "DeleteApp", ::AWS::SageMaker::DeleteAppRequest, nil, return_type: Nil,
      errors: [ResourceInUse, ResourceNotFound]

    # Deletes an AppImageConfig.
    json_operation delete_app_image_config, "DeleteAppImageConfig", ::AWS::SageMaker::DeleteAppImageConfigRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Deletes an artifact. Either `ArtifactArn` or `Source` must be
    # specified.
    json_operation delete_artifact, "DeleteArtifact", ::AWS::SageMaker::DeleteArtifactRequest, ::AWS::SageMaker::DeleteArtifactResponse,
      errors: [ResourceNotFound]

    # Deletes an association.
    json_operation delete_association, "DeleteAssociation", ::AWS::SageMaker::DeleteAssociationRequest, ::AWS::SageMaker::DeleteAssociationResponse,
      errors: [ResourceNotFound]

    # Deletes a candidate and all of its evaluation metrics from a
    # leaderboard.
    json_operation delete_candidate, "DeleteCandidate", ::AWS::SageMaker::DeleteCandidateRequest, ::AWS::SageMaker::DeleteCandidateResponse,
      errors: [ResourceNotFound]

    # Delete a SageMaker HyperPod cluster.
    json_operation delete_cluster, "DeleteCluster", ::AWS::SageMaker::DeleteClusterRequest, ::AWS::SageMaker::DeleteClusterResponse,
      errors: [ConflictException, ResourceNotFound]

    # Deletes an extension from a SageMaker HyperPod cluster. SageMaker
    # HyperPod removes the extension's software from every node in the
    # cluster. While SageMaker HyperPod removes the extension, its status is
    # `Deleting`. After SageMaker HyperPod removes the extension from all
    # nodes, it no longer appears in `ListClusterExtensions`, and
    # `DescribeClusterExtension` returns a `ResourceNotFound` error.
    #
    # Deleting an extension doesn't delete data that the extension sent to
    # other Amazon Web Services services, such as metrics in Amazon
    # CloudWatch or Amazon Managed Service for Prometheus.
    json_operation delete_cluster_extension, "DeleteClusterExtension", ::AWS::SageMaker::DeleteClusterExtensionRequest, ::AWS::SageMaker::DeleteClusterExtensionResponse,
      errors: [ConflictException, ResourceInUse, ResourceNotFound]

    # Deletes the cluster policy of the cluster.
    json_operation delete_cluster_scheduler_config, "DeleteClusterSchedulerConfig", ::AWS::SageMaker::DeleteClusterSchedulerConfigRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Deletes the specified Git repository from your account.
    json_operation delete_code_repository, "DeleteCodeRepository", ::AWS::SageMaker::DeleteCodeRepositoryRequest, nil, return_type: Nil

    # Deletes the specified compilation job. This action deletes only the
    # compilation job resource in Amazon SageMaker AI. It doesn't delete
    # other resources that are related to that job, such as the model
    # artifacts that the job creates, the compilation logs in CloudWatch,
    # the compiled model, or the IAM role.
    #
    # You can delete a compilation job only if its current status is
    # `COMPLETED`, `FAILED`, or `STOPPED`. If the job status is `STARTING`
    # or `INPROGRESS`, stop the job, and then delete it after its status
    # becomes `STOPPED`.
    json_operation delete_compilation_job, "DeleteCompilationJob", ::AWS::SageMaker::DeleteCompilationJobRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Deletes the compute allocation from the cluster.
    json_operation delete_compute_quota, "DeleteComputeQuota", ::AWS::SageMaker::DeleteComputeQuotaRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Deletes an context.
    json_operation delete_context, "DeleteContext", ::AWS::SageMaker::DeleteContextRequest, ::AWS::SageMaker::DeleteContextResponse,
      errors: [ResourceNotFound]

    # Deletes a data quality monitoring job definition.
    json_operation delete_data_quality_job_definition, "DeleteDataQualityJobDefinition", ::AWS::SageMaker::DeleteDataQualityJobDefinitionRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Deletes a fleet.
    json_operation delete_device_fleet, "DeleteDeviceFleet", ::AWS::SageMaker::DeleteDeviceFleetRequest, nil, return_type: Nil,
      errors: [ResourceInUse]

    # Used to delete a domain. If you onboarded with IAM mode, you will need
    # to delete your domain to onboard again using IAM Identity Center. Use
    # with caution. All of the members of the domain will lose access to
    # their EFS volume, including data, notebooks, and other artifacts.
    json_operation delete_domain, "DeleteDomain", ::AWS::SageMaker::DeleteDomainRequest, nil, return_type: Nil,
      errors: [ResourceInUse, ResourceNotFound]

    # Deletes an edge deployment plan if (and only if) all the stages in the
    # plan are inactive or there are no stages in the plan.
    json_operation delete_edge_deployment_plan, "DeleteEdgeDeploymentPlan", ::AWS::SageMaker::DeleteEdgeDeploymentPlanRequest, nil, return_type: Nil,
      errors: [ResourceInUse]

    # Delete a stage in an edge deployment plan if (and only if) the stage
    # is inactive.
    json_operation delete_edge_deployment_stage, "DeleteEdgeDeploymentStage", ::AWS::SageMaker::DeleteEdgeDeploymentStageRequest, nil, return_type: Nil,
      errors: [ResourceInUse]

    # Deletes an endpoint. SageMaker frees up all of the resources that were
    # deployed when the endpoint was created.
    #
    # SageMaker retires any custom KMS key grants associated with the
    # endpoint, meaning you don't need to use the
    # [RevokeGrant](http://docs.aws.amazon.com/kms/latest/APIReference/API_RevokeGrant.html)
    # API call.
    #
    # When you delete your endpoint, SageMaker asynchronously deletes
    # associated endpoint resources such as KMS key grants. You might still
    # see these resources in your account for a few minutes after deleting
    # your endpoint. Do not delete or revoke the permissions for your
    # `ExecutionRoleArn`, otherwise SageMaker cannot delete these resources.
    json_operation delete_endpoint, "DeleteEndpoint", ::AWS::SageMaker::DeleteEndpointRequest, nil, return_type: Nil

    # Deletes an endpoint configuration. The `DeleteEndpointConfig` API
    # deletes only the specified configuration. It does not delete endpoints
    # created using the configuration.
    #
    # You must not delete an `EndpointConfig` in use by an endpoint that is
    # live or while the `UpdateEndpoint` or `CreateEndpoint` operations are
    # being performed on the endpoint. If you delete the `EndpointConfig` of
    # an endpoint that is active or being created or updated you may lose
    # visibility into the instance type the endpoint is using. The endpoint
    # must be deleted in order to stop incurring charges.
    json_operation delete_endpoint_config, "DeleteEndpointConfig", ::AWS::SageMaker::DeleteEndpointConfigRequest, nil, return_type: Nil

    # Deletes the resource-based policy that is attached to an endpoint.
    # After you delete the policy, other accounts can no longer send
    # requests to the endpoint through an inference router. The endpoint
    # continues to serve requests from your account. If the endpoint doesn't
    # have a policy, the operation succeeds.
    #
    # The change typically takes effect within 30 seconds, and can take up
    # to 5 minutes. To revoke access for one account only, use
    # [PutEndpointPolicy](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_PutEndpointPolicy.html)
    # to replace the policy with one that doesn't include that account.
    json_operation delete_endpoint_policy, "DeleteEndpointPolicy", ::AWS::SageMaker::DeleteEndpointPolicyRequest, ::AWS::SageMaker::DeleteEndpointPolicyResponse,
      errors: [ResourceNotFound]

    # Deletes an SageMaker experiment. All trials associated with the
    # experiment must be deleted first. Use the
    # [ListTrials](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_ListTrials.html)
    # API to get a list of the trials associated with the experiment.
    json_operation delete_experiment, "DeleteExperiment", ::AWS::SageMaker::DeleteExperimentRequest, ::AWS::SageMaker::DeleteExperimentResponse,
      errors: [ResourceNotFound]

    # Delete the `FeatureGroup` and any data that was written to the
    # `OnlineStore` of the `FeatureGroup`. Data cannot be accessed from the
    # `OnlineStore` immediately after `DeleteFeatureGroup` is called.
    #
    # Data written into the `OfflineStore` will not be deleted. The Amazon
    # Web Services Glue database and tables that are automatically created
    # for your `OfflineStore` are not deleted.
    #
    # Note that it can take approximately 10-15 minutes to delete an
    # `OnlineStore` `FeatureGroup` with the `InMemory` `StorageType`.
    json_operation delete_feature_group, "DeleteFeatureGroup", ::AWS::SageMaker::DeleteFeatureGroupRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Deletes the specified flow definition.
    json_operation delete_flow_definition, "DeleteFlowDefinition", ::AWS::SageMaker::DeleteFlowDefinitionRequest, ::AWS::SageMaker::DeleteFlowDefinitionResponse,
      errors: [ResourceInUse, ResourceNotFound]

    # Delete a global inference gateway and its member inference gateways,
    # which are then free to join another global inference gateway.
    # Asynchronous: the global inference gateway is DELETING while its
    # managed endpoint resources are torn down; poll
    # DescribeGlobalInferenceGateway until it returns ResourceNotFound. Does
    # not touch the customer's clusters. Idempotent: a Delete whose
    # Identifier matches no global inference gateway succeeds and echoes
    # what the Identifier says (Arn and Id for an ARN or Id, Name for a
    # name).
    json_operation delete_global_inference_gateway, "DeleteGlobalInferenceGateway", ::AWS::SageMaker::DeleteGlobalInferenceGatewayRequest, ::AWS::SageMaker::DeleteGlobalInferenceGatewayResponse,
      errors: [ConflictException]

    # Delete a hub.
    json_operation delete_hub, "DeleteHub", ::AWS::SageMaker::DeleteHubRequest, nil, return_type: Nil,
      errors: [ResourceInUse, ResourceNotFound]

    # Delete the contents of a hub.
    json_operation delete_hub_content, "DeleteHubContent", ::AWS::SageMaker::DeleteHubContentRequest, nil, return_type: Nil,
      errors: [ResourceInUse, ResourceNotFound]

    # Delete a hub content reference in order to remove a model from a
    # private hub.
    json_operation delete_hub_content_reference, "DeleteHubContentReference", ::AWS::SageMaker::DeleteHubContentReferenceRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Use this operation to delete a human task user interface (worker task
    # template).
    #
    # To see a list of human task user interfaces (work task templates) in
    # your account, use
    # [ListHumanTaskUis](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_ListHumanTaskUis.html).
    # When you delete a worker task template, it no longer appears when you
    # call `ListHumanTaskUis`.
    json_operation delete_human_task_ui, "DeleteHumanTaskUi", ::AWS::SageMaker::DeleteHumanTaskUiRequest, ::AWS::SageMaker::DeleteHumanTaskUiResponse,
      errors: [ResourceNotFound]

    # Deletes a hyperparameter tuning job. The
    # `DeleteHyperParameterTuningJob` API deletes only the tuning job entry
    # that was created in SageMaker when you called the
    # `CreateHyperParameterTuningJob` API. It does not delete training jobs,
    # artifacts, or the IAM role that you specified when creating the model.
    json_operation delete_hyper_parameter_tuning_job, "DeleteHyperParameterTuningJob", ::AWS::SageMaker::DeleteHyperParameterTuningJobRequest, nil, return_type: Nil

    # Deletes a SageMaker AI image and all versions of the image. The
    # container images aren't deleted.
    json_operation delete_image, "DeleteImage", ::AWS::SageMaker::DeleteImageRequest, ::AWS::SageMaker::DeleteImageResponse,
      errors: [ResourceInUse, ResourceNotFound]

    # Deletes a version of a SageMaker AI image. The container image the
    # version represents isn't deleted.
    json_operation delete_image_version, "DeleteImageVersion", ::AWS::SageMaker::DeleteImageVersionRequest, ::AWS::SageMaker::DeleteImageVersionResponse,
      errors: [ResourceInUse, ResourceNotFound]

    # Deletes an inference component.
    json_operation delete_inference_component, "DeleteInferenceComponent", ::AWS::SageMaker::DeleteInferenceComponentRequest, nil, return_type: Nil

    # Deletes an inference experiment.
    #
    # **Note:**
    #
    # This operation does not delete your endpoint, variants, or any
    # underlying resources. This operation only deletes the metadata of your
    # experiment.
    json_operation delete_inference_experiment, "DeleteInferenceExperiment", ::AWS::SageMaker::DeleteInferenceExperimentRequest, ::AWS::SageMaker::DeleteInferenceExperimentResponse,
      errors: [ConflictException, ResourceNotFound]

    # Deletes an inference router. The endpoints and inference components
    # that the router sends requests to aren't deleted.
    #
    # If the router is being created, updated, or deleted, you get a
    # `ConflictException`.
    json_operation delete_inference_router, "DeleteInferenceRouter", ::AWS::SageMaker::DeleteInferenceRouterRequest, nil, return_type: Nil,
      errors: [ConflictException, ResourceNotFound]

    # Deletes a job. This operation is idempotent. If the job is currently
    # running, you must stop it before deleting it by calling `StopJob`.
    #
    # The following operations are related to `DeleteJob`:
    #
    # - `CreateJob`
    # - `StopJob`
    # - `DescribeJob`
    json_operation delete_job, "DeleteJob", ::AWS::SageMaker::DeleteJobRequest, ::AWS::SageMaker::DeleteJobResponse,
      errors: [ResourceInUse, ResourceNotFound]

    # Deletes a leaderboard and its tags.
    #
    # You can't delete a leaderboard that has candidates. Delete its
    # candidates first with `DeleteCandidate`. If the leaderboard still has
    # candidates, `DeleteLeaderboard` returns a `ConflictException` error.
    json_operation delete_leaderboard, "DeleteLeaderboard", ::AWS::SageMaker::DeleteLeaderboardRequest, ::AWS::SageMaker::DeleteLeaderboardResponse,
      errors: [ConflictException, ResourceNotFound]

    # Deletes an MLflow App.
    json_operation delete_mlflow_app, "DeleteMlflowApp", ::AWS::SageMaker::DeleteMlflowAppRequest, ::AWS::SageMaker::DeleteMlflowAppResponse,
      errors: [ResourceNotFound]

    # Deletes an MLflow Tracking Server. For more information, see [Clean up
    # MLflow
    # resources](https://docs.aws.amazon.com/sagemaker/latest/dg/mlflow-cleanup.html.html).
    json_operation delete_mlflow_tracking_server, "DeleteMlflowTrackingServer", ::AWS::SageMaker::DeleteMlflowTrackingServerRequest, ::AWS::SageMaker::DeleteMlflowTrackingServerResponse,
      errors: [ResourceNotFound]

    # Deletes a model. The `DeleteModel` API deletes only the model entry
    # that was created in SageMaker when you called the `CreateModel` API.
    # It does not delete model artifacts, inference code, or the IAM role
    # that you specified when creating the model.
    json_operation delete_model, "DeleteModel", ::AWS::SageMaker::DeleteModelRequest, nil, return_type: Nil

    # Deletes an Amazon SageMaker AI model bias job definition.
    json_operation delete_model_bias_job_definition, "DeleteModelBiasJobDefinition", ::AWS::SageMaker::DeleteModelBiasJobDefinitionRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Deletes an Amazon SageMaker Model Card.
    json_operation delete_model_card, "DeleteModelCard", ::AWS::SageMaker::DeleteModelCardRequest, nil, return_type: Nil,
      errors: [ConflictException, ResourceNotFound]

    # Deletes an Amazon SageMaker AI model explainability job definition.
    json_operation delete_model_explainability_job_definition, "DeleteModelExplainabilityJobDefinition", ::AWS::SageMaker::DeleteModelExplainabilityJobDefinitionRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Deletes a model monitor configuration. You identify the configuration
    # by its name or Amazon Resource Name (ARN). Deletion is asynchronous:
    # the status of the configuration changes to `Deleting`, and SageMaker
    # AI removes the configuration when deletion completes. The response is
    # empty.
    json_operation delete_model_monitor_config, "DeleteModelMonitorConfig", ::AWS::SageMaker::DeleteModelMonitorConfigRequest, ::AWS::SageMaker::DeleteModelMonitorConfigResponse,
      errors: [ConflictException, ResourceNotFound]

    # Deletes a model package.
    #
    # A model package is used to create SageMaker models or list on Amazon
    # Web Services Marketplace. Buyers can subscribe to model packages
    # listed on Amazon Web Services Marketplace to create models in
    # SageMaker.
    json_operation delete_model_package, "DeleteModelPackage", ::AWS::SageMaker::DeleteModelPackageRequest, nil, return_type: Nil,
      errors: [ConflictException]

    # Deletes the specified model group.
    json_operation delete_model_package_group, "DeleteModelPackageGroup", ::AWS::SageMaker::DeleteModelPackageGroupRequest, nil, return_type: Nil,
      errors: [ConflictException]

    # Deletes a model group resource policy.
    json_operation delete_model_package_group_policy, "DeleteModelPackageGroupPolicy", ::AWS::SageMaker::DeleteModelPackageGroupPolicyRequest, nil, return_type: Nil

    # Deletes the secified model quality monitoring job definition.
    json_operation delete_model_quality_job_definition, "DeleteModelQualityJobDefinition", ::AWS::SageMaker::DeleteModelQualityJobDefinitionRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Deletes a monitoring schedule. Also stops the schedule had not already
    # been stopped. This does not delete the job execution history of the
    # monitoring schedule.
    json_operation delete_monitoring_schedule, "DeleteMonitoringSchedule", ::AWS::SageMaker::DeleteMonitoringScheduleRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Deletes an SageMaker AI notebook instance. Before you can delete a
    # notebook instance, you must call the `StopNotebookInstance` API.
    #
    # **Important:**
    #
    # When you delete a notebook instance, you lose all of your data.
    # SageMaker AI removes the ML compute instance, and deletes the ML
    # storage volume and the network interface associated with the notebook
    # instance.
    json_operation delete_notebook_instance, "DeleteNotebookInstance", ::AWS::SageMaker::DeleteNotebookInstanceRequest, nil, return_type: Nil

    # Deletes a notebook instance lifecycle configuration.
    json_operation delete_notebook_instance_lifecycle_config, "DeleteNotebookInstanceLifecycleConfig", ::AWS::SageMaker::DeleteNotebookInstanceLifecycleConfigRequest, nil, return_type: Nil

    # Deletes an optimization job.
    json_operation delete_optimization_job, "DeleteOptimizationJob", ::AWS::SageMaker::DeleteOptimizationJobRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Deletes a SageMaker Partner AI App.
    json_operation delete_partner_app, "DeletePartnerApp", ::AWS::SageMaker::DeletePartnerAppRequest, ::AWS::SageMaker::DeletePartnerAppResponse,
      errors: [ConflictException, ResourceNotFound],
      idempotency_token: true

    # Deletes a pipeline if there are no running instances of the pipeline.
    # To delete a pipeline, you must stop all running instances of the
    # pipeline using the `StopPipelineExecution` API. When you delete a
    # pipeline, all instances of the pipeline are deleted.
    json_operation delete_pipeline, "DeletePipeline", ::AWS::SageMaker::DeletePipelineRequest, ::AWS::SageMaker::DeletePipelineResponse,
      errors: [ConflictException, ResourceNotFound],
      idempotency_token: true

    # Deletes a processing job. After Amazon SageMaker deletes a processing
    # job, all of the metadata for the processing job is lost. You can
    # delete only processing jobs that are in a terminal state (`Stopped`,
    # `Failed`, or `Completed`). You cannot delete a job that is in the
    # `InProgress` or `Stopping` state. After deleting the job, you can
    # reuse its name to create another processing job.
    json_operation delete_processing_job, "DeleteProcessingJob", ::AWS::SageMaker::DeleteProcessingJobRequest, nil, return_type: Nil,
      errors: [ResourceInUse, ResourceNotFound]

    # Delete the specified project.
    json_operation delete_project, "DeleteProject", ::AWS::SageMaker::DeleteProjectRequest, nil, return_type: Nil,
      errors: [ConflictException]

    # Used to delete a space.
    json_operation delete_space, "DeleteSpace", ::AWS::SageMaker::DeleteSpaceRequest, nil, return_type: Nil,
      errors: [ResourceInUse, ResourceNotFound]

    # Deletes the Amazon SageMaker AI Studio Lifecycle Configuration. In
    # order to delete the Lifecycle Configuration, there must be no running
    # apps using the Lifecycle Configuration. You must also remove the
    # Lifecycle Configuration from UserSettings in all Domains and
    # UserProfiles.
    json_operation delete_studio_lifecycle_config, "DeleteStudioLifecycleConfig", ::AWS::SageMaker::DeleteStudioLifecycleConfigRequest, nil, return_type: Nil,
      errors: [ResourceInUse, ResourceNotFound]

    # Deletes the specified tags from an SageMaker resource.
    #
    # To list a resource's tags, use the `ListTags` API.
    #
    # **Note:**
    #
    # When you call this API to delete tags from a hyperparameter tuning
    # job, the deleted tags are not removed from training jobs that the
    # hyperparameter tuning job launched before you called this API.
    #
    # **Note:**
    #
    # When you call this API to delete tags from a SageMaker Domain or User
    # Profile, the deleted tags are not removed from Apps that the SageMaker
    # Domain or User Profile launched before you called this API.
    json_operation delete_tags, "DeleteTags", ::AWS::SageMaker::DeleteTagsRequest, ::AWS::SageMaker::DeleteTagsResponse

    # Deletes a training job. After SageMaker deletes a training job, all of
    # the metadata for the training job is lost. You can delete only
    # training jobs that are in a terminal state (`Stopped`, `Failed`, or
    # `Completed`) and don't retain an `Available` [managed warm
    # pool](https://docs.aws.amazon.com/sagemaker/latest/dg/train-warm-pools.html).
    # You cannot delete a job that is in the `InProgress` or `Stopping`
    # state. After deleting the job, you can reuse its name to create
    # another training job.
    json_operation delete_training_job, "DeleteTrainingJob", ::AWS::SageMaker::DeleteTrainingJobRequest, nil, return_type: Nil,
      errors: [ResourceInUse, ResourceNotFound]

    # Deletes a training session. You must stop a running session before
    # deleting it. Use the `StopTrainingSession` operation to stop the
    # session first.
    #
    # The following operations are related to `DeleteTrainingSession`:
    #
    # - `CreateTrainingSession`
    # - `DescribeTrainingSession`
    # - `StopTrainingSession`
    json_operation delete_training_session, "DeleteTrainingSession", ::AWS::SageMaker::DeleteTrainingSessionRequest, ::AWS::SageMaker::DeleteTrainingSessionResponse,
      errors: [ResourceNotFound]

    # Deletes the specified trial. All trial components that make up the
    # trial must be deleted first. Use the
    # [DescribeTrialComponent](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeTrialComponent.html)
    # API to get the list of trial components.
    json_operation delete_trial, "DeleteTrial", ::AWS::SageMaker::DeleteTrialRequest, ::AWS::SageMaker::DeleteTrialResponse,
      errors: [ResourceNotFound]

    # Deletes the specified trial component. A trial component must be
    # disassociated from all trials before the trial component can be
    # deleted. To disassociate a trial component from a trial, call the
    # [DisassociateTrialComponent](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DisassociateTrialComponent.html)
    # API.
    json_operation delete_trial_component, "DeleteTrialComponent", ::AWS::SageMaker::DeleteTrialComponentRequest, ::AWS::SageMaker::DeleteTrialComponentResponse,
      errors: [ResourceNotFound]

    # Deletes a user profile. When a user profile is deleted, the user loses
    # access to their EFS volume, including data, notebooks, and other
    # artifacts.
    json_operation delete_user_profile, "DeleteUserProfile", ::AWS::SageMaker::DeleteUserProfileRequest, nil, return_type: Nil,
      errors: [ResourceInUse, ResourceNotFound]

    # Use this operation to delete a workforce.
    #
    # If you want to create a new workforce in an Amazon Web Services Region
    # where a workforce already exists, use this operation to delete the
    # existing workforce and then use
    # [CreateWorkforce](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateWorkforce.html)
    # to create a new workforce.
    #
    # **Important:**
    #
    # If a private workforce contains one or more work teams, you must use
    # the
    # [DeleteWorkteam](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DeleteWorkteam.html)
    # operation to delete all work teams before you delete the workforce. If
    # you try to delete a workforce that contains one or more work teams,
    # you will receive a `ResourceInUse` error.
    json_operation delete_workforce, "DeleteWorkforce", ::AWS::SageMaker::DeleteWorkforceRequest, ::AWS::SageMaker::DeleteWorkforceResponse

    # Deletes an existing work team. This operation can't be undone.
    json_operation delete_workteam, "DeleteWorkteam", ::AWS::SageMaker::DeleteWorkteamRequest, ::AWS::SageMaker::DeleteWorkteamResponse,
      errors: [ResourceLimitExceeded]

    # Deregisters the specified devices. After you deregister a device, you
    # will need to re-register the devices.
    json_operation deregister_devices, "DeregisterDevices", ::AWS::SageMaker::DeregisterDevicesRequest, nil, return_type: Nil

    # Describes an action.
    json_operation describe_action, "DescribeAction", ::AWS::SageMaker::DescribeActionRequest, ::AWS::SageMaker::DescribeActionResponse,
      errors: [ResourceNotFound]

    # Returns details of an AI benchmark job, including its status,
    # configuration, target endpoint, and timing information.
    json_operation describe_ai_benchmark_job, "DescribeAIBenchmarkJob", ::AWS::SageMaker::DescribeAIBenchmarkJobRequest, ::AWS::SageMaker::DescribeAIBenchmarkJobResponse,
      errors: [ResourceNotFound]

    # Returns details of an AI recommendation job, including its status,
    # model source, performance targets, optimization recommendations, and
    # deployment configurations.
    json_operation describe_ai_recommendation_job, "DescribeAIRecommendationJob", ::AWS::SageMaker::DescribeAIRecommendationJobRequest, ::AWS::SageMaker::DescribeAIRecommendationJobResponse,
      errors: [ResourceNotFound]

    # Returns details of an AI workload configuration, including the dataset
    # configuration, benchmark tool settings, tags, and creation time.
    json_operation describe_ai_workload_config, "DescribeAIWorkloadConfig", ::AWS::SageMaker::DescribeAIWorkloadConfigRequest, ::AWS::SageMaker::DescribeAIWorkloadConfigResponse,
      errors: [ResourceNotFound]

    # Returns a description of the specified algorithm that is in your
    # account.
    json_operation describe_algorithm, "DescribeAlgorithm", ::AWS::SageMaker::DescribeAlgorithmRequest, ::AWS::SageMaker::DescribeAlgorithmResponse

    # Describes the app.
    json_operation describe_app, "DescribeApp", ::AWS::SageMaker::DescribeAppRequest, ::AWS::SageMaker::DescribeAppResponse,
      errors: [ResourceNotFound]

    # Describes an AppImageConfig.
    json_operation describe_app_image_config, "DescribeAppImageConfig", ::AWS::SageMaker::DescribeAppImageConfigRequest, ::AWS::SageMaker::DescribeAppImageConfigResponse,
      errors: [ResourceNotFound]

    # Describes an artifact.
    json_operation describe_artifact, "DescribeArtifact", ::AWS::SageMaker::DescribeArtifactRequest, ::AWS::SageMaker::DescribeArtifactResponse,
      errors: [ResourceNotFound]

    # Returns information about an AutoML job created by calling
    # [CreateAutoMLJob](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateAutoMLJob.html).
    #
    # **Note:**
    #
    # AutoML jobs created by calling
    # [CreateAutoMLJobV2](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateAutoMLJobV2.html)
    # cannot be described by `DescribeAutoMLJob`.
    json_operation describe_auto_ml_job, "DescribeAutoMLJob", ::AWS::SageMaker::DescribeAutoMLJobRequest, ::AWS::SageMaker::DescribeAutoMLJobResponse,
      errors: [ResourceNotFound]

    # Returns information about an AutoML job created by calling
    # [CreateAutoMLJobV2](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateAutoMLJobV2.html)
    # or
    # [CreateAutoMLJob](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateAutoMLJob.html).
    json_operation describe_auto_ml_job_v2, "DescribeAutoMLJobV2", ::AWS::SageMaker::DescribeAutoMLJobV2Request, ::AWS::SageMaker::DescribeAutoMLJobV2Response,
      errors: [ResourceNotFound]

    # Returns details about a SageMaker Capacity Reservation, such as its
    # instance type, instance count, Availability Zone, and start and end
    # times.
    json_operation describe_capacity_reservation, "DescribeCapacityReservation", ::AWS::SageMaker::DescribeCapacityReservationRequest, ::AWS::SageMaker::DescribeCapacityReservationResponse,
      errors: [ResourceNotFound]

    # Retrieves information of a SageMaker HyperPod cluster.
    json_operation describe_cluster, "DescribeCluster", ::AWS::SageMaker::DescribeClusterRequest, ::AWS::SageMaker::DescribeClusterResponse,
      errors: [ResourceNotFound]

    # Retrieves detailed information about a specific event for a given
    # HyperPod cluster. This functionality is only supported when the
    # `NodeProvisioningMode` is set to `Continuous`.
    json_operation describe_cluster_event, "DescribeClusterEvent", ::AWS::SageMaker::DescribeClusterEventRequest, ::AWS::SageMaker::DescribeClusterEventResponse,
      errors: [ResourceNotFound]

    # Retrieves information about an extension installed on a SageMaker
    # HyperPod cluster. The information includes the extension's version,
    # configuration, and status, and a summary of how many cluster nodes are
    # running the current version and configuration of the extension. If the
    # extension has problems on some nodes, the response also lists the
    # problems and how many nodes each one affects.
    json_operation describe_cluster_extension, "DescribeClusterExtension", ::AWS::SageMaker::DescribeClusterExtensionRequest, ::AWS::SageMaker::DescribeClusterExtensionResponse,
      errors: [ResourceNotFound]

    # Retrieves information of a node (also called a *instance*
    # interchangeably) of a SageMaker HyperPod cluster.
    json_operation describe_cluster_node, "DescribeClusterNode", ::AWS::SageMaker::DescribeClusterNodeRequest, ::AWS::SageMaker::DescribeClusterNodeResponse,
      errors: [ResourceNotFound]

    # Retrieves detailed information about a specific operation for a given
    # HyperPod cluster, such as a scaling operation or a deep health check.
    # Use the `OperationId` returned by the `ListClusterOperations`
    # operation to identify the operation to describe.
    json_operation describe_cluster_operation, "DescribeClusterOperation", ::AWS::SageMaker::DescribeClusterOperationRequest, ::AWS::SageMaker::DescribeClusterOperationResponse,
      errors: [ResourceNotFound]

    # Description of the cluster policy. This policy is used for task
    # prioritization and fair-share allocation. This helps prioritize
    # critical workloads and distributes idle compute across entities.
    json_operation describe_cluster_scheduler_config, "DescribeClusterSchedulerConfig", ::AWS::SageMaker::DescribeClusterSchedulerConfigRequest, ::AWS::SageMaker::DescribeClusterSchedulerConfigResponse,
      errors: [ResourceNotFound]

    # Gets details about the specified Git repository.
    json_operation describe_code_repository, "DescribeCodeRepository", ::AWS::SageMaker::DescribeCodeRepositoryRequest, ::AWS::SageMaker::DescribeCodeRepositoryResponse

    # Returns information about a model compilation job.
    #
    # To create a model compilation job, use
    # [CreateCompilationJob](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateCompilationJob.html).
    # To get information about multiple model compilation jobs, use
    # [ListCompilationJobs](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_ListCompilationJobs.html).
    json_operation describe_compilation_job, "DescribeCompilationJob", ::AWS::SageMaker::DescribeCompilationJobRequest, ::AWS::SageMaker::DescribeCompilationJobResponse,
      errors: [ResourceNotFound]

    # Description of the compute allocation definition.
    json_operation describe_compute_quota, "DescribeComputeQuota", ::AWS::SageMaker::DescribeComputeQuotaRequest, ::AWS::SageMaker::DescribeComputeQuotaResponse,
      errors: [ResourceNotFound]

    # Describes a context.
    json_operation describe_context, "DescribeContext", ::AWS::SageMaker::DescribeContextRequest, ::AWS::SageMaker::DescribeContextResponse,
      errors: [ResourceNotFound]

    # Gets the details of a data quality monitoring job definition.
    json_operation describe_data_quality_job_definition, "DescribeDataQualityJobDefinition", ::AWS::SageMaker::DescribeDataQualityJobDefinitionRequest, ::AWS::SageMaker::DescribeDataQualityJobDefinitionResponse,
      errors: [ResourceNotFound]

    # Describes the device.
    json_operation describe_device, "DescribeDevice", ::AWS::SageMaker::DescribeDeviceRequest, ::AWS::SageMaker::DescribeDeviceResponse,
      errors: [ResourceNotFound]

    # A description of the fleet the device belongs to.
    json_operation describe_device_fleet, "DescribeDeviceFleet", ::AWS::SageMaker::DescribeDeviceFleetRequest, ::AWS::SageMaker::DescribeDeviceFleetResponse,
      errors: [ResourceNotFound]

    # The description of the domain.
    json_operation describe_domain, "DescribeDomain", ::AWS::SageMaker::DescribeDomainRequest, ::AWS::SageMaker::DescribeDomainResponse,
      errors: [ResourceNotFound]

    # Describes an edge deployment plan with deployment status per stage.
    json_operation describe_edge_deployment_plan, "DescribeEdgeDeploymentPlan", ::AWS::SageMaker::DescribeEdgeDeploymentPlanRequest, ::AWS::SageMaker::DescribeEdgeDeploymentPlanResponse,
      errors: [ResourceNotFound]

    # A description of edge packaging jobs.
    json_operation describe_edge_packaging_job, "DescribeEdgePackagingJob", ::AWS::SageMaker::DescribeEdgePackagingJobRequest, ::AWS::SageMaker::DescribeEdgePackagingJobResponse,
      errors: [ResourceNotFound]

    # Returns the description of an endpoint.
    json_operation describe_endpoint, "DescribeEndpoint", ::AWS::SageMaker::DescribeEndpointRequest, ::AWS::SageMaker::DescribeEndpointResponse

    # Returns the description of an endpoint configuration created using the
    # `CreateEndpointConfig` API.
    json_operation describe_endpoint_config, "DescribeEndpointConfig", ::AWS::SageMaker::DescribeEndpointConfigRequest, ::AWS::SageMaker::DescribeEndpointConfigResponse

    # Provides a list of an experiment's properties.
    json_operation describe_experiment, "DescribeExperiment", ::AWS::SageMaker::DescribeExperimentRequest, ::AWS::SageMaker::DescribeExperimentResponse,
      errors: [ResourceNotFound]

    # Use this operation to describe a `FeatureGroup`. The response includes
    # information on the creation time, `FeatureGroup` name, the unique
    # identifier for each `FeatureGroup`, and more.
    json_operation describe_feature_group, "DescribeFeatureGroup", ::AWS::SageMaker::DescribeFeatureGroupRequest, ::AWS::SageMaker::DescribeFeatureGroupResponse,
      errors: [ResourceNotFound]

    # Shows the metadata for a feature within a feature group.
    json_operation describe_feature_metadata, "DescribeFeatureMetadata", ::AWS::SageMaker::DescribeFeatureMetadataRequest, ::AWS::SageMaker::DescribeFeatureMetadataResponse,
      errors: [ResourceNotFound]

    # Returns information about the specified flow definition.
    json_operation describe_flow_definition, "DescribeFlowDefinition", ::AWS::SageMaker::DescribeFlowDefinitionRequest, ::AWS::SageMaker::DescribeFlowDefinitionResponse,
      errors: [ResourceNotFound]

    # Retrieves information about a global inference gateway, including its
    # status, endpoints, and routing configuration. To list the in-cluster
    # inference gateways of the global inference gateway, use
    # `ListInferenceGateways`. To read the tags of the global inference
    # gateway, use `ListTags`.
    json_operation describe_global_inference_gateway, "DescribeGlobalInferenceGateway", ::AWS::SageMaker::DescribeGlobalInferenceGatewayRequest, ::AWS::SageMaker::DescribeGlobalInferenceGatewayResponse,
      errors: [ResourceNotFound]

    # Describes a hub.
    json_operation describe_hub, "DescribeHub", ::AWS::SageMaker::DescribeHubRequest, ::AWS::SageMaker::DescribeHubResponse,
      errors: [ResourceNotFound]

    # Describe the content of a hub.
    json_operation describe_hub_content, "DescribeHubContent", ::AWS::SageMaker::DescribeHubContentRequest, ::AWS::SageMaker::DescribeHubContentResponse,
      errors: [ResourceNotFound]

    # Returns information about the requested human task user interface
    # (worker task template).
    json_operation describe_human_task_ui, "DescribeHumanTaskUi", ::AWS::SageMaker::DescribeHumanTaskUiRequest, ::AWS::SageMaker::DescribeHumanTaskUiResponse,
      errors: [ResourceNotFound]

    # Returns a description of a hyperparameter tuning job, depending on the
    # fields selected. These fields can include the name, Amazon Resource
    # Name (ARN), job status of your tuning job and more.
    json_operation describe_hyper_parameter_tuning_job, "DescribeHyperParameterTuningJob", ::AWS::SageMaker::DescribeHyperParameterTuningJobRequest, ::AWS::SageMaker::DescribeHyperParameterTuningJobResponse,
      errors: [ResourceNotFound]

    # Describes a SageMaker AI image.
    json_operation describe_image, "DescribeImage", ::AWS::SageMaker::DescribeImageRequest, ::AWS::SageMaker::DescribeImageResponse,
      errors: [ResourceNotFound]

    # Describes a version of a SageMaker AI image.
    json_operation describe_image_version, "DescribeImageVersion", ::AWS::SageMaker::DescribeImageVersionRequest, ::AWS::SageMaker::DescribeImageVersionResponse,
      errors: [ResourceNotFound]

    # Returns information about an inference component.
    json_operation describe_inference_component, "DescribeInferenceComponent", ::AWS::SageMaker::DescribeInferenceComponentRequest, ::AWS::SageMaker::DescribeInferenceComponentResponse

    # Returns details about an inference experiment.
    json_operation describe_inference_experiment, "DescribeInferenceExperiment", ::AWS::SageMaker::DescribeInferenceExperimentRequest, ::AWS::SageMaker::DescribeInferenceExperimentResponse,
      errors: [ResourceNotFound]

    # Provides the results of the Inference Recommender job. One or more
    # recommendation jobs are returned.
    json_operation describe_inference_recommendations_job, "DescribeInferenceRecommendationsJob", ::AWS::SageMaker::DescribeInferenceRecommendationsJobRequest, ::AWS::SageMaker::DescribeInferenceRecommendationsJobResponse,
      errors: [ResourceNotFound]

    # Returns information about an inference router, including the routing
    # status of each destination.
    #
    # SageMaker AI checks each destination with your permissions when you
    # call this operation, so callers with different permissions can see a
    # different `RoutingStatus`. To get the router's tags, use
    # [ListTags](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_ListTags.html).
    json_operation describe_inference_router, "DescribeInferenceRouter", ::AWS::SageMaker::DescribeInferenceRouterRequest, ::AWS::SageMaker::DescribeInferenceRouterResponse,
      errors: [ResourceNotFound]

    # Returns detailed information about a job, including its current
    # status, secondary status, configuration, and timestamps. Use
    # `SecondaryStatus` for granular progress tracking and
    # `SecondaryStatusTransitions` to see the full history of status changes
    # with timestamps.
    #
    # The following operations are related to `DescribeJob`:
    #
    # - `CreateJob`
    # - `ListJobs`
    # - `StopJob`
    # - `DeleteJob`
    json_operation describe_job, "DescribeJob", ::AWS::SageMaker::DescribeJobRequest, ::AWS::SageMaker::DescribeJobResponse,
      errors: [ResourceNotFound]

    # Returns the JSON schema for a specified job category and schema
    # version. Use this schema to validate your `JobConfigDocument` before
    # calling `CreateJob`. If you don't specify a schema version, the latest
    # version is returned. The schema defines required fields, allowed
    # values, and constraints for the job configuration.
    #
    # The following operations are related to `DescribeJobSchemaVersion`:
    #
    # - `ListJobSchemaVersions`
    # - `CreateJob`
    json_operation describe_job_schema_version, "DescribeJobSchemaVersion", ::AWS::SageMaker::DescribeJobSchemaVersionRequest, ::AWS::SageMaker::DescribeJobSchemaVersionResponse,
      errors: [ResourceNotFound]

    # Gets information about a labeling job.
    json_operation describe_labeling_job, "DescribeLabelingJob", ::AWS::SageMaker::DescribeLabelingJobRequest, ::AWS::SageMaker::DescribeLabelingJobResponse,
      errors: [ResourceNotFound]

    # Provides a list of properties for the requested lineage group. For
    # more information, see [Cross-Account Lineage
    # Tracking](https://docs.aws.amazon.com/sagemaker/latest/dg/xaccount-lineage-tracking.html)
    # in the *Amazon SageMaker Developer Guide*.
    json_operation describe_lineage_group, "DescribeLineageGroup", ::AWS::SageMaker::DescribeLineageGroupRequest, ::AWS::SageMaker::DescribeLineageGroupResponse,
      errors: [ResourceNotFound]

    # Returns information about an MLflow App.
    json_operation describe_mlflow_app, "DescribeMlflowApp", ::AWS::SageMaker::DescribeMlflowAppRequest, ::AWS::SageMaker::DescribeMlflowAppResponse,
      errors: [ResourceNotFound]

    # Returns information about an MLflow Tracking Server.
    json_operation describe_mlflow_tracking_server, "DescribeMlflowTrackingServer", ::AWS::SageMaker::DescribeMlflowTrackingServerRequest, ::AWS::SageMaker::DescribeMlflowTrackingServerResponse,
      errors: [ResourceNotFound]

    # Describes a model that you created using the `CreateModel` API.
    json_operation describe_model, "DescribeModel", ::AWS::SageMaker::DescribeModelRequest, ::AWS::SageMaker::DescribeModelResponse

    # Returns a description of a model bias job definition.
    json_operation describe_model_bias_job_definition, "DescribeModelBiasJobDefinition", ::AWS::SageMaker::DescribeModelBiasJobDefinitionRequest, ::AWS::SageMaker::DescribeModelBiasJobDefinitionResponse,
      errors: [ResourceNotFound]

    # Describes the content, creation time, and security configuration of an
    # Amazon SageMaker Model Card.
    #
    # **Important:**
    #
    # To retrieve only metadata about a model card without requiring
    # `kms:Decrypt` permission on the associated customer-managed Amazon Web
    # Services KMS key, set `IncludedData` to `MetadataOnly`. The default is
    # `AllData`, which returns the full model card `Content` and requires
    # `kms:Decrypt` permission when a customer-managed key is configured.
    json_operation describe_model_card, "DescribeModelCard", ::AWS::SageMaker::DescribeModelCardRequest, ::AWS::SageMaker::DescribeModelCardResponse,
      errors: [ResourceNotFound],
      traits: {response_contains_sensitive: true}

    # Describes an Amazon SageMaker Model Card export job.
    json_operation describe_model_card_export_job, "DescribeModelCardExportJob", ::AWS::SageMaker::DescribeModelCardExportJobRequest, ::AWS::SageMaker::DescribeModelCardExportJobResponse,
      errors: [ResourceNotFound]

    # Returns a description of a model explainability job definition.
    json_operation describe_model_explainability_job_definition, "DescribeModelExplainabilityJobDefinition", ::AWS::SageMaker::DescribeModelExplainabilityJobDefinitionRequest, ::AWS::SageMaker::DescribeModelExplainabilityJobDefinitionResponse,
      errors: [ResourceNotFound]

    # Returns a description of the specified model package, which is used to
    # create SageMaker models or list them on Amazon Web Services
    # Marketplace.
    #
    # **Important:**
    #
    # If you provided a KMS Key ID when you created your model package, you
    # will see the [KMS
    # Decrypt](https://docs.aws.amazon.com/kms/latest/APIReference/API_Decrypt.html)
    # API call in your CloudTrail logs when you use this API. To call this
    # operation without requiring `kms:Decrypt` permission on the
    # customer-managed key, set `IncludedData` to `MetadataOnly`; the
    # response is returned with the embedded `ModelCard.ModelCardContent`
    # field sanitized.
    #
    # To create models in SageMaker, buyers can subscribe to model packages
    # listed on Amazon Web Services Marketplace.
    json_operation describe_model_package, "DescribeModelPackage", ::AWS::SageMaker::DescribeModelPackageRequest, ::AWS::SageMaker::DescribeModelPackageResponse,
      traits: {response_contains_sensitive: true}

    # Gets a description for the specified model group.
    json_operation describe_model_package_group, "DescribeModelPackageGroup", ::AWS::SageMaker::DescribeModelPackageGroupRequest, ::AWS::SageMaker::DescribeModelPackageGroupResponse

    # Returns a description of a model quality job definition.
    json_operation describe_model_quality_job_definition, "DescribeModelQualityJobDefinition", ::AWS::SageMaker::DescribeModelQualityJobDefinitionRequest, ::AWS::SageMaker::DescribeModelQualityJobDefinitionResponse,
      errors: [ResourceNotFound]

    # Describes the schedule for a monitoring job.
    json_operation describe_monitoring_schedule, "DescribeMonitoringSchedule", ::AWS::SageMaker::DescribeMonitoringScheduleRequest, ::AWS::SageMaker::DescribeMonitoringScheduleResponse,
      errors: [ResourceNotFound]

    # Returns information about a notebook instance.
    json_operation describe_notebook_instance, "DescribeNotebookInstance", ::AWS::SageMaker::DescribeNotebookInstanceRequest, ::AWS::SageMaker::DescribeNotebookInstanceResponse

    # Returns a description of a notebook instance lifecycle configuration.
    #
    # For information about notebook instance lifestyle configurations, see
    # [Step 2.1: (Optional) Customize a Notebook
    # Instance](https://docs.aws.amazon.com/sagemaker/latest/dg/notebook-lifecycle-config.html).
    json_operation describe_notebook_instance_lifecycle_config, "DescribeNotebookInstanceLifecycleConfig", ::AWS::SageMaker::DescribeNotebookInstanceLifecycleConfigRequest, ::AWS::SageMaker::DescribeNotebookInstanceLifecycleConfigResponse

    # Provides the properties of the specified optimization job.
    json_operation describe_optimization_job, "DescribeOptimizationJob", ::AWS::SageMaker::DescribeOptimizationJobRequest, ::AWS::SageMaker::DescribeOptimizationJobResponse,
      errors: [ResourceNotFound]

    # Gets information about a SageMaker Partner AI App.
    json_operation describe_partner_app, "DescribePartnerApp", ::AWS::SageMaker::DescribePartnerAppRequest, ::AWS::SageMaker::DescribePartnerAppResponse,
      errors: [ResourceNotFound]

    # Describes the details of a pipeline.
    json_operation describe_pipeline, "DescribePipeline", ::AWS::SageMaker::DescribePipelineRequest, ::AWS::SageMaker::DescribePipelineResponse,
      errors: [ResourceNotFound]

    # Describes the details of an execution's pipeline definition.
    json_operation describe_pipeline_definition_for_execution, "DescribePipelineDefinitionForExecution", ::AWS::SageMaker::DescribePipelineDefinitionForExecutionRequest, ::AWS::SageMaker::DescribePipelineDefinitionForExecutionResponse,
      errors: [ResourceNotFound]

    # Describes the details of a pipeline execution.
    json_operation describe_pipeline_execution, "DescribePipelineExecution", ::AWS::SageMaker::DescribePipelineExecutionRequest, ::AWS::SageMaker::DescribePipelineExecutionResponse,
      errors: [ResourceNotFound]

    # Returns a description of a processing job.
    json_operation describe_processing_job, "DescribeProcessingJob", ::AWS::SageMaker::DescribeProcessingJobRequest, ::AWS::SageMaker::DescribeProcessingJobResponse,
      errors: [ResourceNotFound]

    # Describes the details of a project.
    json_operation describe_project, "DescribeProject", ::AWS::SageMaker::DescribeProjectRequest, ::AWS::SageMaker::DescribeProjectResponse

    # Retrieves details about a reserved capacity.
    json_operation describe_reserved_capacity, "DescribeReservedCapacity", ::AWS::SageMaker::DescribeReservedCapacityRequest, ::AWS::SageMaker::DescribeReservedCapacityResponse,
      errors: [ResourceNotFound]

    # Returns the resources in your account that are associated with a
    # SageMaker Capacity Reservation and the status of each association.
    # Resources include SageMaker AI HyperPod clusters and SageMaker AI
    # endpoints.
    json_operation describe_resource_associations, "DescribeResourceAssociations", ::AWS::SageMaker::DescribeResourceAssociationsRequest, ::AWS::SageMaker::DescribeResourceAssociationsResponse,
      errors: [ResourceNotFound]

    # Describes the space.
    json_operation describe_space, "DescribeSpace", ::AWS::SageMaker::DescribeSpaceRequest, ::AWS::SageMaker::DescribeSpaceResponse,
      errors: [ResourceNotFound]

    # Describes the Amazon SageMaker AI Studio Lifecycle Configuration.
    json_operation describe_studio_lifecycle_config, "DescribeStudioLifecycleConfig", ::AWS::SageMaker::DescribeStudioLifecycleConfigRequest, ::AWS::SageMaker::DescribeStudioLifecycleConfigResponse,
      errors: [ResourceNotFound]

    # Gets information about a work team provided by a vendor. It returns
    # details about the subscription with a vendor in the Amazon Web
    # Services Marketplace.
    json_operation describe_subscribed_workteam, "DescribeSubscribedWorkteam", ::AWS::SageMaker::DescribeSubscribedWorkteamRequest, ::AWS::SageMaker::DescribeSubscribedWorkteamResponse

    # Returns information about a training job.
    #
    # Some of the attributes below only appear if the training job
    # successfully starts. If the training job fails, `TrainingJobStatus` is
    # `Failed` and, depending on the `FailureReason`, attributes like
    # `TrainingStartTime`, `TrainingTimeInSeconds`, `TrainingEndTime`, and
    # `BillableTimeInSeconds` may not be present in the response.
    json_operation describe_training_job, "DescribeTrainingJob", ::AWS::SageMaker::DescribeTrainingJobRequest, ::AWS::SageMaker::DescribeTrainingJobResponse,
      errors: [ResourceNotFound]

    # Retrieves detailed information about a specific training plan.
    json_operation describe_training_plan, "DescribeTrainingPlan", ::AWS::SageMaker::DescribeTrainingPlanRequest, ::AWS::SageMaker::DescribeTrainingPlanResponse,
      errors: [ResourceNotFound]

    # Retrieves the extension history for a specified training plan. The
    # response includes details about each extension, such as the offering
    # ID, start and end dates, status, payment status, and cost information.
    json_operation describe_training_plan_extension_history, "DescribeTrainingPlanExtensionHistory", ::AWS::SageMaker::DescribeTrainingPlanExtensionHistoryRequest, ::AWS::SageMaker::DescribeTrainingPlanExtensionHistoryResponse,
      errors: [ResourceNotFound]

    # Retrieves detailed information about a training session, including its
    # current status, model configuration, Low-Rank Adaptation (LoRA)
    # parameters, and timestamps.
    #
    # The following operations are related to `DescribeTrainingSession`:
    #
    # - `CreateTrainingSession`
    # - `ListTrainingSessions`
    # - `StopTrainingSession`
    # - `DeleteTrainingSession`
    json_operation describe_training_session, "DescribeTrainingSession", ::AWS::SageMaker::DescribeTrainingSessionRequest, ::AWS::SageMaker::DescribeTrainingSessionResponse,
      errors: [ResourceNotFound]

    # Returns information about a transform job.
    json_operation describe_transform_job, "DescribeTransformJob", ::AWS::SageMaker::DescribeTransformJobRequest, ::AWS::SageMaker::DescribeTransformJobResponse,
      errors: [ResourceNotFound]

    # Provides a list of a trial's properties.
    json_operation describe_trial, "DescribeTrial", ::AWS::SageMaker::DescribeTrialRequest, ::AWS::SageMaker::DescribeTrialResponse,
      errors: [ResourceNotFound]

    # Provides a list of a trials component's properties.
    json_operation describe_trial_component, "DescribeTrialComponent", ::AWS::SageMaker::DescribeTrialComponentRequest, ::AWS::SageMaker::DescribeTrialComponentResponse,
      errors: [ResourceNotFound]

    # Describes a user profile. For more information, see
    # `CreateUserProfile`.
    json_operation describe_user_profile, "DescribeUserProfile", ::AWS::SageMaker::DescribeUserProfileRequest, ::AWS::SageMaker::DescribeUserProfileResponse,
      errors: [ResourceLimitExceeded, ResourceNotFound]

    # Lists private workforce information, including workforce name, Amazon
    # Resource Name (ARN), and, if applicable, allowed IP address ranges
    # ([CIDRs](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Subnets.html)).
    # Allowable IP address ranges are the IP addresses that workers can use
    # to access tasks.
    #
    # **Important:**
    #
    # This operation applies only to private workforces.
    json_operation describe_workforce, "DescribeWorkforce", ::AWS::SageMaker::DescribeWorkforceRequest, ::AWS::SageMaker::DescribeWorkforceResponse

    # Gets information about a specific work team. You can see information
    # such as the creation date, the last updated date, membership
    # information, and the work team's Amazon Resource Name (ARN).
    json_operation describe_workteam, "DescribeWorkteam", ::AWS::SageMaker::DescribeWorkteamRequest, ::AWS::SageMaker::DescribeWorkteamResponse

    # Detaches your Amazon Elastic Block Store (Amazon EBS) volume from a
    # node in your EKS orchestrated SageMaker HyperPod cluster.
    #
    # This API works with the Amazon Elastic Block Store (Amazon EBS)
    # Container Storage Interface (CSI) driver to manage the lifecycle of
    # persistent storage in your HyperPod EKS clusters.
    json_operation detach_cluster_node_volume, "DetachClusterNodeVolume", ::AWS::SageMaker::DetachClusterNodeVolumeRequest, ::AWS::SageMaker::DetachClusterNodeVolumeResponse,
      errors: [ResourceNotFound]

    # Disables using Service Catalog in SageMaker. Service Catalog is used
    # to create SageMaker projects.
    json_operation disable_sagemaker_servicecatalog_portfolio, "DisableSagemakerServicecatalogPortfolio", ::AWS::SageMaker::DisableSagemakerServicecatalogPortfolioRequest, ::AWS::SageMaker::DisableSagemakerServicecatalogPortfolioResponse

    # Disassociates a trial component from a trial. This doesn't effect
    # other trials the component is associated with. Before you can delete a
    # component, you must disassociate the component from all trials it is
    # associated with. To associate a trial component with a trial, call the
    # [AssociateTrialComponent](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_AssociateTrialComponent.html)
    # API.
    #
    # To get a list of the trials a component is associated with, use the
    # [Search](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_Search.html)
    # API. Specify `ExperimentTrialComponent` for the `Resource` parameter.
    # The list appears in the response under
    # `Results.TrialComponent.Parents`.
    json_operation disassociate_trial_component, "DisassociateTrialComponent", ::AWS::SageMaker::DisassociateTrialComponentRequest, ::AWS::SageMaker::DisassociateTrialComponentResponse,
      errors: [ResourceNotFound]

    # Enables using Service Catalog in SageMaker. Service Catalog is used to
    # create SageMaker projects.
    json_operation enable_sagemaker_servicecatalog_portfolio, "EnableSagemakerServicecatalogPortfolio", ::AWS::SageMaker::EnableSagemakerServicecatalogPortfolioRequest, ::AWS::SageMaker::EnableSagemakerServicecatalogPortfolioResponse

    # Extends an existing training plan by purchasing an extension offering.
    # This allows you to add additional compute capacity time to your
    # training plan without creating a new plan or reconfiguring your
    # workloads.
    #
    # To find available extension offerings, use the
    # `SearchTrainingPlanOfferings` API with the `TrainingPlanArn`
    # parameter.
    #
    # To view the history of extensions for a training plan, use the
    # `DescribeTrainingPlanExtensionHistory` API.
    json_operation extend_training_plan, "ExtendTrainingPlan", ::AWS::SageMaker::ExtendTrainingPlanRequest, ::AWS::SageMaker::ExtendTrainingPlanResponse,
      errors: [ResourceNotFound]

    # Returns information about a candidate on a leaderboard, including all
    # of its evaluation metrics.
    json_operation get_candidate, "GetCandidate", ::AWS::SageMaker::GetCandidateRequest, ::AWS::SageMaker::GetCandidateResponse,
      errors: [ResourceNotFound]

    # Returns the number of instances in use from a SageMaker Capacity
    # Reservation, for each account that uses them.
    #
    # SageMaker AI refreshes the usage counts periodically. The
    # `LastRefreshTime` value shows when the counts were last refreshed.
    json_operation get_capacity_reservation_usage, "GetCapacityReservationUsage", ::AWS::SageMaker::GetCapacityReservationUsageRequest, ::AWS::SageMaker::GetCapacityReservationUsageResponse,
      errors: [ResourceNotFound]

    # Describes a fleet.
    json_operation get_device_fleet_report, "GetDeviceFleetReport", ::AWS::SageMaker::GetDeviceFleetReportRequest, ::AWS::SageMaker::GetDeviceFleetReportResponse

    # Returns the resource-based policy that is attached to an endpoint. If
    # the endpoint doesn't have a policy, you get a `ValidationException`.
    json_operation get_endpoint_policy, "GetEndpointPolicy", ::AWS::SageMaker::GetEndpointPolicyRequest, ::AWS::SageMaker::GetEndpointPolicyResponse,
      errors: [ResourceNotFound]

    # Returns information about a leaderboard.
    json_operation get_leaderboard, "GetLeaderboard", ::AWS::SageMaker::GetLeaderboardRequest, ::AWS::SageMaker::GetLeaderboardResponse,
      errors: [ResourceNotFound]

    # The resource policy for the lineage group.
    json_operation get_lineage_group_policy, "GetLineageGroupPolicy", ::AWS::SageMaker::GetLineageGroupPolicyRequest, ::AWS::SageMaker::GetLineageGroupPolicyResponse,
      errors: [ResourceNotFound]

    # Returns information about a model monitor configuration. You identify
    # the configuration by its name or Amazon Resource Name (ARN).
    json_operation get_model_monitor_config, "GetModelMonitorConfig", ::AWS::SageMaker::GetModelMonitorConfigRequest, ::AWS::SageMaker::GetModelMonitorConfigResponse,
      errors: [ResourceNotFound]

    # Returns information about one execution of a model monitor
    # configuration. You identify the execution by the name or Amazon
    # Resource Name (ARN) of the configuration and the time that the
    # execution was scheduled to run.
    json_operation get_model_monitor_execution, "GetModelMonitorExecution", ::AWS::SageMaker::GetModelMonitorExecutionRequest, ::AWS::SageMaker::GetModelMonitorExecutionResponse,
      errors: [ResourceNotFound]

    # Gets a resource policy that manages access for a model group. For
    # information about resource policies, see [Identity-based policies and
    # resource-based
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_identity-vs-resource.html)
    # in the *Amazon Web Services Identity and Access Management User
    # Guide.*.
    json_operation get_model_package_group_policy, "GetModelPackageGroupPolicy", ::AWS::SageMaker::GetModelPackageGroupPolicyRequest, ::AWS::SageMaker::GetModelPackageGroupPolicyResponse

    # Gets the status of Service Catalog in SageMaker. Service Catalog is
    # used to create SageMaker projects.
    json_operation get_sagemaker_servicecatalog_portfolio_status, "GetSagemakerServicecatalogPortfolioStatus", ::AWS::SageMaker::GetSagemakerServicecatalogPortfolioStatusRequest, ::AWS::SageMaker::GetSagemakerServicecatalogPortfolioStatusResponse

    # Starts an Amazon SageMaker Inference Recommender autoscaling
    # recommendation job. Returns recommendations for autoscaling policies
    # that you can apply to your SageMaker endpoint.
    json_operation get_scaling_configuration_recommendation, "GetScalingConfigurationRecommendation", ::AWS::SageMaker::GetScalingConfigurationRecommendationRequest, ::AWS::SageMaker::GetScalingConfigurationRecommendationResponse,
      errors: [ResourceNotFound]

    # An auto-complete API for the search functionality in the SageMaker
    # console. It returns suggestions of possible matches for the property
    # name to use in `Search` queries. Provides suggestions for
    # `HyperParameters`, `Tags`, and `Metrics`.
    json_operation get_search_suggestions, "GetSearchSuggestions", ::AWS::SageMaker::GetSearchSuggestionsRequest, ::AWS::SageMaker::GetSearchSuggestionsResponse

    # Import hub content.
    json_operation import_hub_content, "ImportHubContent", ::AWS::SageMaker::ImportHubContentRequest, ::AWS::SageMaker::ImportHubContentResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Lists the actions in your account and their properties.
    json_operation list_actions, "ListActions", ::AWS::SageMaker::ListActionsRequest, ::AWS::SageMaker::ListActionsResponse,
      errors: [ResourceNotFound]

    # Returns a list of AI benchmark jobs in your account. You can filter
    # the results by name, status, and creation time, and sort the results.
    # The response is paginated.
    json_operation list_ai_benchmark_jobs, "ListAIBenchmarkJobs", ::AWS::SageMaker::ListAIBenchmarkJobsRequest, ::AWS::SageMaker::ListAIBenchmarkJobsResponse

    # Returns a list of AI recommendation jobs in your account. You can
    # filter the results by name, status, and creation time, and sort the
    # results. The response is paginated.
    json_operation list_ai_recommendation_jobs, "ListAIRecommendationJobs", ::AWS::SageMaker::ListAIRecommendationJobsRequest, ::AWS::SageMaker::ListAIRecommendationJobsResponse

    # Returns a list of AI workload configurations in your account. You can
    # filter the results by name and creation time, and sort the results.
    # The response is paginated.
    json_operation list_ai_workload_configs, "ListAIWorkloadConfigs", ::AWS::SageMaker::ListAIWorkloadConfigsRequest, ::AWS::SageMaker::ListAIWorkloadConfigsResponse

    # Lists the machine learning algorithms that have been created.
    json_operation list_algorithms, "ListAlgorithms", ::AWS::SageMaker::ListAlgorithmsRequest, ::AWS::SageMaker::ListAlgorithmsResponse

    # Lists the aliases of a specified image or image version.
    json_operation list_aliases, "ListAliases", ::AWS::SageMaker::ListAliasesRequest, ::AWS::SageMaker::ListAliasesResponse,
      errors: [ResourceNotFound]

    # Lists the AppImageConfigs in your account and their properties. The
    # list can be filtered by creation time or modified time, and whether
    # the AppImageConfig name contains a specified string.
    json_operation list_app_image_configs, "ListAppImageConfigs", ::AWS::SageMaker::ListAppImageConfigsRequest, ::AWS::SageMaker::ListAppImageConfigsResponse

    # Lists apps.
    json_operation list_apps, "ListApps", ::AWS::SageMaker::ListAppsRequest, ::AWS::SageMaker::ListAppsResponse

    # Lists the artifacts in your account and their properties.
    json_operation list_artifacts, "ListArtifacts", ::AWS::SageMaker::ListArtifactsRequest, ::AWS::SageMaker::ListArtifactsResponse,
      errors: [ResourceNotFound]

    # Lists the associations in your account and their properties.
    json_operation list_associations, "ListAssociations", ::AWS::SageMaker::ListAssociationsRequest, ::AWS::SageMaker::ListAssociationsResponse,
      errors: [ResourceNotFound]

    # Request a list of jobs.
    json_operation list_auto_ml_jobs, "ListAutoMLJobs", ::AWS::SageMaker::ListAutoMLJobsRequest, ::AWS::SageMaker::ListAutoMLJobsResponse

    # Lists the candidates on a leaderboard. You can filter the candidates
    # by dataset or by evaluation criteria, and sort them by creation time
    # or by a metric.
    #
    # For each evaluation criterion, `ListCandidates` returns the metrics
    # from the candidate's most recent evaluation run. To get all of a
    # candidate's evaluation metrics, use `GetCandidate`.
    #
    # Changes that you make with `AddCandidate` or `DeleteCandidate` can
    # take a short time to appear in `ListCandidates` results.
    json_operation list_candidates, "ListCandidates", ::AWS::SageMaker::ListCandidatesRequest, ::AWS::SageMaker::ListCandidatesResponse,
      errors: [ResourceNotFound]

    # List the candidates created for the job.
    json_operation list_candidates_for_auto_ml_job, "ListCandidatesForAutoMLJob", ::AWS::SageMaker::ListCandidatesForAutoMLJobRequest, ::AWS::SageMaker::ListCandidatesForAutoMLJobResponse,
      errors: [ResourceNotFound]

    # Lists the SageMaker Capacity Reservations in your account.
    #
    # An empty list is a valid response.
    json_operation list_capacity_reservations, "ListCapacityReservations", ::AWS::SageMaker::ListCapacityReservationsRequest, ::AWS::SageMaker::ListCapacityReservationsResponse

    # Retrieves a list of event summaries for a specified HyperPod cluster.
    # The operation supports filtering, sorting, and pagination of results.
    # This functionality is only supported when the `NodeProvisioningMode`
    # is set to `Continuous`.
    json_operation list_cluster_events, "ListClusterEvents", ::AWS::SageMaker::ListClusterEventsRequest, ::AWS::SageMaker::ListClusterEventsResponse,
      errors: [ResourceNotFound]

    # Lists the extensions installed on a SageMaker HyperPod cluster.
    json_operation list_cluster_extensions, "ListClusterExtensions", ::AWS::SageMaker::ListClusterExtensionsRequest, ::AWS::SageMaker::ListClusterExtensionsResponse,
      errors: [ResourceNotFound]

    # Lists the versions of an extension that you can install on a SageMaker
    # HyperPod cluster, from the highest version to the lowest. Use a
    # version from this list as the `ExtensionVersion` in
    # `CreateClusterExtension` or `UpdateClusterExtension`.
    #
    # The list contains only versions that you can install. Versions that
    # SageMaker HyperPod no longer offers for new installations don't
    # appear. If SageMaker HyperPod doesn't offer an extension with the name
    # that you specify, the response contains an empty list.
    json_operation list_cluster_extension_versions, "ListClusterExtensionVersions", ::AWS::SageMaker::ListClusterExtensionVersionsRequest, ::AWS::SageMaker::ListClusterExtensionVersionsResponse

    # Retrieves the list of instances (also called *nodes* interchangeably)
    # in a SageMaker HyperPod cluster.
    json_operation list_cluster_nodes, "ListClusterNodes", ::AWS::SageMaker::ListClusterNodesRequest, ::AWS::SageMaker::ListClusterNodesResponse,
      errors: [ResourceNotFound]

    # Retrieves a list of operation summaries for a specified HyperPod
    # cluster, such as scaling operations and deep health checks. The
    # operation supports filtering, sorting, and pagination of results.
    json_operation list_cluster_operations, "ListClusterOperations", ::AWS::SageMaker::ListClusterOperationsRequest, ::AWS::SageMaker::ListClusterOperationsResponse,
      errors: [ResourceNotFound]

    # Retrieves the list of SageMaker HyperPod clusters.
    json_operation list_clusters, "ListClusters", ::AWS::SageMaker::ListClustersRequest, ::AWS::SageMaker::ListClustersResponse

    # List the cluster policy configurations.
    json_operation list_cluster_scheduler_configs, "ListClusterSchedulerConfigs", ::AWS::SageMaker::ListClusterSchedulerConfigsRequest, ::AWS::SageMaker::ListClusterSchedulerConfigsResponse

    # Gets a list of the Git repositories in your account.
    json_operation list_code_repositories, "ListCodeRepositories", ::AWS::SageMaker::ListCodeRepositoriesRequest, ::AWS::SageMaker::ListCodeRepositoriesResponse

    # Lists model compilation jobs that satisfy various filters.
    #
    # To create a model compilation job, use
    # [CreateCompilationJob](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateCompilationJob.html).
    # To get information about a particular model compilation job you have
    # created, use
    # [DescribeCompilationJob](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeCompilationJob.html).
    json_operation list_compilation_jobs, "ListCompilationJobs", ::AWS::SageMaker::ListCompilationJobsRequest, ::AWS::SageMaker::ListCompilationJobsResponse

    # List the resource allocation definitions.
    json_operation list_compute_quotas, "ListComputeQuotas", ::AWS::SageMaker::ListComputeQuotasRequest, ::AWS::SageMaker::ListComputeQuotasResponse

    # Lists the contexts in your account and their properties.
    json_operation list_contexts, "ListContexts", ::AWS::SageMaker::ListContextsRequest, ::AWS::SageMaker::ListContextsResponse,
      errors: [ResourceNotFound]

    # Lists the data quality job definitions in your account.
    json_operation list_data_quality_job_definitions, "ListDataQualityJobDefinitions", ::AWS::SageMaker::ListDataQualityJobDefinitionsRequest, ::AWS::SageMaker::ListDataQualityJobDefinitionsResponse

    # Returns a list of devices in the fleet.
    json_operation list_device_fleets, "ListDeviceFleets", ::AWS::SageMaker::ListDeviceFleetsRequest, ::AWS::SageMaker::ListDeviceFleetsResponse

    # A list of devices.
    json_operation list_devices, "ListDevices", ::AWS::SageMaker::ListDevicesRequest, ::AWS::SageMaker::ListDevicesResponse

    # Lists the domains.
    json_operation list_domains, "ListDomains", ::AWS::SageMaker::ListDomainsRequest, ::AWS::SageMaker::ListDomainsResponse

    # Lists all edge deployment plans.
    json_operation list_edge_deployment_plans, "ListEdgeDeploymentPlans", ::AWS::SageMaker::ListEdgeDeploymentPlansRequest, ::AWS::SageMaker::ListEdgeDeploymentPlansResponse

    # Returns a list of edge packaging jobs.
    json_operation list_edge_packaging_jobs, "ListEdgePackagingJobs", ::AWS::SageMaker::ListEdgePackagingJobsRequest, ::AWS::SageMaker::ListEdgePackagingJobsResponse

    # Lists endpoint configurations.
    json_operation list_endpoint_configs, "ListEndpointConfigs", ::AWS::SageMaker::ListEndpointConfigsRequest, ::AWS::SageMaker::ListEndpointConfigsResponse

    # Lists endpoints.
    json_operation list_endpoints, "ListEndpoints", ::AWS::SageMaker::ListEndpointsRequest, ::AWS::SageMaker::ListEndpointsResponse

    # Lists all the experiments in your account. The list can be filtered to
    # show only experiments that were created in a specific time range. The
    # list can be sorted by experiment name or creation time.
    json_operation list_experiments, "ListExperiments", ::AWS::SageMaker::ListExperimentsRequest, ::AWS::SageMaker::ListExperimentsResponse

    # List `FeatureGroup`s based on given filter and order.
    json_operation list_feature_groups, "ListFeatureGroups", ::AWS::SageMaker::ListFeatureGroupsRequest, ::AWS::SageMaker::ListFeatureGroupsResponse

    # Returns information about the flow definitions in your account.
    json_operation list_flow_definitions, "ListFlowDefinitions", ::AWS::SageMaker::ListFlowDefinitionsRequest, ::AWS::SageMaker::ListFlowDefinitionsResponse

    # Lists summaries of the global inference gateways in your account. You
    # can filter the results by status.
    json_operation list_global_inference_gateways, "ListGlobalInferenceGateways", ::AWS::SageMaker::ListGlobalInferenceGatewaysRequest, ::AWS::SageMaker::ListGlobalInferenceGatewaysResponse

    # List the contents of a hub.
    json_operation list_hub_contents, "ListHubContents", ::AWS::SageMaker::ListHubContentsRequest, ::AWS::SageMaker::ListHubContentsResponse,
      errors: [ResourceNotFound]

    # List hub content versions.
    json_operation list_hub_content_versions, "ListHubContentVersions", ::AWS::SageMaker::ListHubContentVersionsRequest, ::AWS::SageMaker::ListHubContentVersionsResponse,
      errors: [ResourceNotFound]

    # List all existing hubs.
    json_operation list_hubs, "ListHubs", ::AWS::SageMaker::ListHubsRequest, ::AWS::SageMaker::ListHubsResponse

    # Returns information about the human task user interfaces in your
    # account.
    json_operation list_human_task_uis, "ListHumanTaskUis", ::AWS::SageMaker::ListHumanTaskUisRequest, ::AWS::SageMaker::ListHumanTaskUisResponse

    # Gets a list of
    # [HyperParameterTuningJobSummary](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_HyperParameterTuningJobSummary.html)
    # objects that describe the hyperparameter tuning jobs launched in your
    # account.
    json_operation list_hyper_parameter_tuning_jobs, "ListHyperParameterTuningJobs", ::AWS::SageMaker::ListHyperParameterTuningJobsRequest, ::AWS::SageMaker::ListHyperParameterTuningJobsResponse

    # Lists the images in your account and their properties. The list can be
    # filtered by creation time or modified time, and whether the image name
    # contains a specified string.
    json_operation list_images, "ListImages", ::AWS::SageMaker::ListImagesRequest, ::AWS::SageMaker::ListImagesResponse

    # Lists the versions of a specified image and their properties. The list
    # can be filtered by creation time or modified time.
    json_operation list_image_versions, "ListImageVersions", ::AWS::SageMaker::ListImageVersionsRequest, ::AWS::SageMaker::ListImageVersionsResponse,
      errors: [ResourceNotFound]

    # Lists the inference components in your account and their properties.
    json_operation list_inference_components, "ListInferenceComponents", ::AWS::SageMaker::ListInferenceComponentsRequest, ::AWS::SageMaker::ListInferenceComponentsResponse

    # Returns the list of all inference experiments.
    json_operation list_inference_experiments, "ListInferenceExperiments", ::AWS::SageMaker::ListInferenceExperimentsRequest, ::AWS::SageMaker::ListInferenceExperimentsResponse

    # Lists the in-cluster inference gateways in a global inference gateway,
    # in the order that they were added. Each summary includes the status of
    # the in-cluster inference gateway and, if the status is `FAILED`, the
    # reason for the failure. `DescribeGlobalInferenceGateway` doesn't
    # return the in-cluster inference gateways; use this operation to list
    # them.
    json_operation list_inference_gateways, "ListInferenceGateways", ::AWS::SageMaker::ListInferenceGatewaysRequest, ::AWS::SageMaker::ListInferenceGatewaysResponse,
      errors: [ResourceNotFound]

    # Lists recommendation jobs that satisfy various filters.
    json_operation list_inference_recommendations_jobs, "ListInferenceRecommendationsJobs", ::AWS::SageMaker::ListInferenceRecommendationsJobsRequest, ::AWS::SageMaker::ListInferenceRecommendationsJobsResponse

    # Returns a list of the subtasks for an Inference Recommender job.
    #
    # The supported subtasks are benchmarks, which evaluate the performance
    # of your model on different instance types.
    json_operation list_inference_recommendations_job_steps, "ListInferenceRecommendationsJobSteps", ::AWS::SageMaker::ListInferenceRecommendationsJobStepsRequest, ::AWS::SageMaker::ListInferenceRecommendationsJobStepsResponse,
      errors: [ResourceNotFound]

    # Lists the inference routers in your account in the current Amazon Web
    # Services Region. A router that you just created might not appear in
    # the list right away.
    json_operation list_inference_routers, "ListInferenceRouters", ::AWS::SageMaker::ListInferenceRoutersRequest, ::AWS::SageMaker::ListInferenceRoutersResponse

    # Lists jobs in a specified category. You can filter results by creation
    # time, last modified time, name, and status. Results are sorted by the
    # field you specify in `SortBy`. Use pagination to retrieve large result
    # sets efficiently.
    #
    # The following operations are related to `ListJobs`:
    #
    # - `CreateJob`
    # - `DescribeJob`
    json_operation list_jobs, "ListJobs", ::AWS::SageMaker::ListJobsRequest, ::AWS::SageMaker::ListJobsResponse

    # Lists available configuration schema versions for a specified job
    # category. Use the schema versions with `DescribeJobSchemaVersion` to
    # retrieve the full schema document.
    #
    # The following operations are related to `ListJobSchemaVersions`:
    #
    # - `DescribeJobSchemaVersion`
    # - `CreateJob`
    json_operation list_job_schema_versions, "ListJobSchemaVersions", ::AWS::SageMaker::ListJobSchemaVersionsRequest, ::AWS::SageMaker::ListJobSchemaVersionsResponse,
      errors: [ResourceNotFound]

    # Gets a list of labeling jobs.
    json_operation list_labeling_jobs, "ListLabelingJobs", ::AWS::SageMaker::ListLabelingJobsRequest, ::AWS::SageMaker::ListLabelingJobsResponse

    # Gets a list of labeling jobs assigned to a specified work team.
    json_operation list_labeling_jobs_for_workteam, "ListLabelingJobsForWorkteam", ::AWS::SageMaker::ListLabelingJobsForWorkteamRequest, ::AWS::SageMaker::ListLabelingJobsForWorkteamResponse,
      errors: [ResourceNotFound]

    # Lists the leaderboards in your account in the current Region.
    json_operation list_leaderboards, "ListLeaderboards", ::AWS::SageMaker::ListLeaderboardsRequest, ::AWS::SageMaker::ListLeaderboardsResponse

    # A list of lineage groups shared with your Amazon Web Services account.
    # For more information, see [Cross-Account Lineage
    # Tracking](https://docs.aws.amazon.com/sagemaker/latest/dg/xaccount-lineage-tracking.html)
    # in the *Amazon SageMaker Developer Guide*.
    json_operation list_lineage_groups, "ListLineageGroups", ::AWS::SageMaker::ListLineageGroupsRequest, ::AWS::SageMaker::ListLineageGroupsResponse

    # Lists all MLflow Apps
    json_operation list_mlflow_apps, "ListMlflowApps", ::AWS::SageMaker::ListMlflowAppsRequest, ::AWS::SageMaker::ListMlflowAppsResponse

    # Lists all MLflow Tracking Servers.
    json_operation list_mlflow_tracking_servers, "ListMlflowTrackingServers", ::AWS::SageMaker::ListMlflowTrackingServersRequest, ::AWS::SageMaker::ListMlflowTrackingServersResponse

    # Lists model bias jobs definitions that satisfy various filters.
    json_operation list_model_bias_job_definitions, "ListModelBiasJobDefinitions", ::AWS::SageMaker::ListModelBiasJobDefinitionsRequest, ::AWS::SageMaker::ListModelBiasJobDefinitionsResponse

    # List the export jobs for the Amazon SageMaker Model Card.
    json_operation list_model_card_export_jobs, "ListModelCardExportJobs", ::AWS::SageMaker::ListModelCardExportJobsRequest, ::AWS::SageMaker::ListModelCardExportJobsResponse

    # List existing model cards.
    json_operation list_model_cards, "ListModelCards", ::AWS::SageMaker::ListModelCardsRequest, ::AWS::SageMaker::ListModelCardsResponse

    # List existing versions of an Amazon SageMaker Model Card.
    json_operation list_model_card_versions, "ListModelCardVersions", ::AWS::SageMaker::ListModelCardVersionsRequest, ::AWS::SageMaker::ListModelCardVersionsResponse,
      errors: [ResourceNotFound]

    # Lists model explainability job definitions that satisfy various
    # filters.
    json_operation list_model_explainability_job_definitions, "ListModelExplainabilityJobDefinitions", ::AWS::SageMaker::ListModelExplainabilityJobDefinitionsRequest, ::AWS::SageMaker::ListModelExplainabilityJobDefinitionsResponse

    # Lists the domain, framework, task, and model name of standard machine
    # learning models found in common model zoos.
    json_operation list_model_metadata, "ListModelMetadata", ::AWS::SageMaker::ListModelMetadataRequest, ::AWS::SageMaker::ListModelMetadataResponse

    # Lists the model monitor configurations that are attached to a single
    # target, a SageMaker AI endpoint or an Amazon Bedrock model, in your
    # account. SageMaker AI lists the configurations newest first. Results
    # are paginated. To get the next page, use `NextToken`. A target can
    # have more than one configuration, so the response includes every
    # configuration that is attached to the target that you specify.
    json_operation list_model_monitor_configs, "ListModelMonitorConfigs", ::AWS::SageMaker::ListModelMonitorConfigsRequest, ::AWS::SageMaker::ListModelMonitorConfigsResponse

    # Lists the executions of a model monitor configuration, newest first.
    # Results are paginated. To get the next page, use `NextToken`.
    json_operation list_model_monitor_executions, "ListModelMonitorExecutions", ::AWS::SageMaker::ListModelMonitorExecutionsRequest, ::AWS::SageMaker::ListModelMonitorExecutionsResponse

    # Gets a list of the model groups in your Amazon Web Services account.
    json_operation list_model_package_groups, "ListModelPackageGroups", ::AWS::SageMaker::ListModelPackageGroupsRequest, ::AWS::SageMaker::ListModelPackageGroupsResponse

    # Lists the model packages that have been created.
    json_operation list_model_packages, "ListModelPackages", ::AWS::SageMaker::ListModelPackagesRequest, ::AWS::SageMaker::ListModelPackagesResponse

    # Gets a list of model quality monitoring job definitions in your
    # account.
    json_operation list_model_quality_job_definitions, "ListModelQualityJobDefinitions", ::AWS::SageMaker::ListModelQualityJobDefinitionsRequest, ::AWS::SageMaker::ListModelQualityJobDefinitionsResponse

    # Lists models created with the `CreateModel` API.
    json_operation list_models, "ListModels", ::AWS::SageMaker::ListModelsRequest, ::AWS::SageMaker::ListModelsResponse

    # Gets a list of past alerts in a model monitoring schedule.
    json_operation list_monitoring_alert_history, "ListMonitoringAlertHistory", ::AWS::SageMaker::ListMonitoringAlertHistoryRequest, ::AWS::SageMaker::ListMonitoringAlertHistoryResponse,
      errors: [ResourceNotFound]

    # Gets the alerts for a single monitoring schedule.
    json_operation list_monitoring_alerts, "ListMonitoringAlerts", ::AWS::SageMaker::ListMonitoringAlertsRequest, ::AWS::SageMaker::ListMonitoringAlertsResponse,
      errors: [ResourceNotFound]

    # Returns list of all monitoring job executions.
    json_operation list_monitoring_executions, "ListMonitoringExecutions", ::AWS::SageMaker::ListMonitoringExecutionsRequest, ::AWS::SageMaker::ListMonitoringExecutionsResponse

    # Returns list of all monitoring schedules.
    json_operation list_monitoring_schedules, "ListMonitoringSchedules", ::AWS::SageMaker::ListMonitoringSchedulesRequest, ::AWS::SageMaker::ListMonitoringSchedulesResponse

    # Lists notebook instance lifestyle configurations created with the
    # [CreateNotebookInstanceLifecycleConfig](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateNotebookInstanceLifecycleConfig.html)
    # API.
    json_operation list_notebook_instance_lifecycle_configs, "ListNotebookInstanceLifecycleConfigs", ::AWS::SageMaker::ListNotebookInstanceLifecycleConfigsRequest, ::AWS::SageMaker::ListNotebookInstanceLifecycleConfigsResponse

    # Returns a list of the SageMaker AI notebook instances in the
    # requester's account in an Amazon Web Services Region.
    json_operation list_notebook_instances, "ListNotebookInstances", ::AWS::SageMaker::ListNotebookInstancesRequest, ::AWS::SageMaker::ListNotebookInstancesResponse

    # Lists the optimization jobs in your account and their properties.
    json_operation list_optimization_jobs, "ListOptimizationJobs", ::AWS::SageMaker::ListOptimizationJobsRequest, ::AWS::SageMaker::ListOptimizationJobsResponse

    # Lists all of the SageMaker Partner AI Apps in an account.
    json_operation list_partner_apps, "ListPartnerApps", ::AWS::SageMaker::ListPartnerAppsRequest, ::AWS::SageMaker::ListPartnerAppsResponse

    # Gets a list of the pipeline executions.
    json_operation list_pipeline_executions, "ListPipelineExecutions", ::AWS::SageMaker::ListPipelineExecutionsRequest, ::AWS::SageMaker::ListPipelineExecutionsResponse,
      errors: [ResourceNotFound]

    # Gets a list of `PipeLineExecutionStep` objects.
    json_operation list_pipeline_execution_steps, "ListPipelineExecutionSteps", ::AWS::SageMaker::ListPipelineExecutionStepsRequest, ::AWS::SageMaker::ListPipelineExecutionStepsResponse,
      errors: [ResourceNotFound]

    # Gets a list of parameters for a pipeline execution.
    json_operation list_pipeline_parameters_for_execution, "ListPipelineParametersForExecution", ::AWS::SageMaker::ListPipelineParametersForExecutionRequest, ::AWS::SageMaker::ListPipelineParametersForExecutionResponse,
      errors: [ResourceNotFound]

    # Gets a list of pipelines.
    json_operation list_pipelines, "ListPipelines", ::AWS::SageMaker::ListPipelinesRequest, ::AWS::SageMaker::ListPipelinesResponse

    # Gets a list of all versions of the pipeline.
    json_operation list_pipeline_versions, "ListPipelineVersions", ::AWS::SageMaker::ListPipelineVersionsRequest, ::AWS::SageMaker::ListPipelineVersionsResponse,
      errors: [ResourceNotFound]

    # Lists processing jobs that satisfy various filters.
    json_operation list_processing_jobs, "ListProcessingJobs", ::AWS::SageMaker::ListProcessingJobsRequest, ::AWS::SageMaker::ListProcessingJobsResponse

    # Gets a list of the projects in an Amazon Web Services account.
    json_operation list_projects, "ListProjects", ::AWS::SageMaker::ListProjectsRequest, ::AWS::SageMaker::ListProjectsResponse

    # Lists Amazon SageMaker Catalogs based on given filters and orders. The
    # maximum number of `ResourceCatalog`s viewable is 1000.
    json_operation list_resource_catalogs, "ListResourceCatalogs", ::AWS::SageMaker::ListResourceCatalogsRequest, ::AWS::SageMaker::ListResourceCatalogsResponse

    # Lists spaces.
    json_operation list_spaces, "ListSpaces", ::AWS::SageMaker::ListSpacesRequest, ::AWS::SageMaker::ListSpacesResponse

    # Lists devices allocated to the stage, containing detailed device
    # information and deployment status.
    json_operation list_stage_devices, "ListStageDevices", ::AWS::SageMaker::ListStageDevicesRequest, ::AWS::SageMaker::ListStageDevicesResponse

    # Lists the Amazon SageMaker AI Studio Lifecycle Configurations in your
    # Amazon Web Services Account.
    json_operation list_studio_lifecycle_configs, "ListStudioLifecycleConfigs", ::AWS::SageMaker::ListStudioLifecycleConfigsRequest, ::AWS::SageMaker::ListStudioLifecycleConfigsResponse,
      errors: [ResourceInUse]

    # Gets a list of the work teams that you are subscribed to in the Amazon
    # Web Services Marketplace. The list may be empty if no work team
    # satisfies the filter specified in the `NameContains` parameter.
    json_operation list_subscribed_workteams, "ListSubscribedWorkteams", ::AWS::SageMaker::ListSubscribedWorkteamsRequest, ::AWS::SageMaker::ListSubscribedWorkteamsResponse

    # Returns the tags for the specified SageMaker resource.
    json_operation list_tags, "ListTags", ::AWS::SageMaker::ListTagsRequest, ::AWS::SageMaker::ListTagsResponse

    # Lists training jobs.
    #
    # **Note:**
    #
    # When `StatusEquals` and `MaxResults` are set at the same time, the
    # `MaxResults` number of training jobs are first retrieved ignoring the
    # `StatusEquals` parameter and then they are filtered by the
    # `StatusEquals` parameter, which is returned as a response.
    #
    # For example, if `ListTrainingJobs` is invoked with the following
    # parameters:
    #
    # `{ ... MaxResults: 100, StatusEquals: InProgress ... }`
    #
    # First, 100 trainings jobs with any status, including those other than
    # `InProgress`, are selected (sorted according to the creation time,
    # from the most current to the oldest). Next, those with a status of
    # `InProgress` are returned.
    #
    # You can quickly test the API using the following Amazon Web Services
    # CLI code.
    #
    # `aws sagemaker list-training-jobs --max-results 100 --status-equals
    # InProgress`
    json_operation list_training_jobs, "ListTrainingJobs", ::AWS::SageMaker::ListTrainingJobsRequest, ::AWS::SageMaker::ListTrainingJobsResponse

    # Gets a list of
    # [TrainingJobSummary](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_TrainingJobSummary.html)
    # objects that describe the training jobs that a hyperparameter tuning
    # job launched.
    json_operation list_training_jobs_for_hyper_parameter_tuning_job, "ListTrainingJobsForHyperParameterTuningJob", ::AWS::SageMaker::ListTrainingJobsForHyperParameterTuningJobRequest, ::AWS::SageMaker::ListTrainingJobsForHyperParameterTuningJobResponse,
      errors: [ResourceNotFound]

    # Retrieves a list of training plans for the current account.
    json_operation list_training_plans, "ListTrainingPlans", ::AWS::SageMaker::ListTrainingPlansRequest, ::AWS::SageMaker::ListTrainingPlansResponse

    # Lists training sessions in your account. You can filter results by
    # creation time, name, and status. The operation paginates results. To
    # retrieve additional results, use the `NextToken` parameter.
    #
    # The following operations are related to `ListTrainingSessions`:
    #
    # - `CreateTrainingSession`
    # - `DescribeTrainingSession`
    json_operation list_training_sessions, "ListTrainingSessions", ::AWS::SageMaker::ListTrainingSessionsRequest, ::AWS::SageMaker::ListTrainingSessionsResponse

    # Lists transform jobs.
    json_operation list_transform_jobs, "ListTransformJobs", ::AWS::SageMaker::ListTransformJobsRequest, ::AWS::SageMaker::ListTransformJobsResponse

    # Lists the trial components in your account. You can sort the list by
    # trial component name or creation time. You can filter the list to show
    # only components that were created in a specific time range. You can
    # also filter on one of the following:
    #
    # - `ExperimentName`
    # - `SourceArn`
    # - `TrialName`
    json_operation list_trial_components, "ListTrialComponents", ::AWS::SageMaker::ListTrialComponentsRequest, ::AWS::SageMaker::ListTrialComponentsResponse,
      errors: [ResourceNotFound]

    # Lists the trials in your account. Specify an experiment name to limit
    # the list to the trials that are part of that experiment. Specify a
    # trial component name to limit the list to the trials that associated
    # with that trial component. The list can be filtered to show only
    # trials that were created in a specific time range. The list can be
    # sorted by trial name or creation time.
    json_operation list_trials, "ListTrials", ::AWS::SageMaker::ListTrialsRequest, ::AWS::SageMaker::ListTrialsResponse,
      errors: [ResourceNotFound]

    # Lists all UltraServers that are part of a specified reserved capacity.
    json_operation list_ultra_servers_by_reserved_capacity, "ListUltraServersByReservedCapacity", ::AWS::SageMaker::ListUltraServersByReservedCapacityRequest, ::AWS::SageMaker::ListUltraServersByReservedCapacityResponse,
      errors: [ResourceNotFound]

    # Lists user profiles.
    json_operation list_user_profiles, "ListUserProfiles", ::AWS::SageMaker::ListUserProfilesRequest, ::AWS::SageMaker::ListUserProfilesResponse

    # Use this operation to list all private and vendor workforces in an
    # Amazon Web Services Region. Note that you can only have one private
    # workforce per Amazon Web Services Region.
    json_operation list_workforces, "ListWorkforces", ::AWS::SageMaker::ListWorkforcesRequest, ::AWS::SageMaker::ListWorkforcesResponse

    # Gets a list of private work teams that you have defined in a region.
    # The list may be empty if no work team satisfies the filter specified
    # in the `NameContains` parameter.
    json_operation list_workteams, "ListWorkteams", ::AWS::SageMaker::ListWorkteamsRequest, ::AWS::SageMaker::ListWorkteamsResponse

    # Moves running nodes from one instance group to another instance group.
    # The target instance group can be in the same HyperPod cluster or in a
    # different HyperPod cluster in the same account and Region. The
    # underlying instances aren't terminated.
    #
    # Each node keeps its instance ID, its `NodeLogicalId`, its network
    # interfaces and IP addresses, and its capacity. The node then joins the
    # target instance group with the target's configuration and lifecycle
    # scripts.
    #
    # **Important:**
    #
    # The move replaces the node's root Amazon Elastic Block Store (Amazon
    # EBS) volume and secondary EBS volume, which deletes any data stored on
    # them. Back up any data that you need before you move the node.
    #
    # Specify the nodes to move with exactly one of `NodeIds`,
    # `NodeLogicalIds`, or `InstanceCount`. The operation is asynchronous
    # and returns after it accepts the nodes for the move. While a node
    # moves, its status is `DetachInProgress` and then `AttachInProgress`.
    # The node appears in the source cluster while it detaches. After
    # HyperPod hands the node off to the target instance group, the node
    # appears in the target cluster. To track the node, call
    # `DescribeClusterNode` or `ListClusterNodes` on the source or target
    # cluster.
    #
    # **Note:**
    #
    # Both clusters must be `InService`, use Amazon EKS orchestration, and
    # use `Continuous` as the `NodeProvisioningMode`.
    #
    # The source and target instance groups must also use compatible
    # configurations.
    json_operation move_cluster_nodes, "MoveClusterNodes", ::AWS::SageMaker::MoveClusterNodesRequest, ::AWS::SageMaker::MoveClusterNodesResponse,
      errors: [ResourceNotFound],
      idempotency_token: true

    # Attaches a resource-based policy to an endpoint. With an endpoint
    # policy, you can allow other Amazon Web Services accounts to send
    # requests to your endpoint, or to inference components on it, through
    # an inference router. The policy that you specify replaces the
    # endpoint's existing policy, if it has one.
    #
    # You can't attach a policy to an endpoint whose status is `Deleting` or
    # `Failed`. SageMaker AI rejects a policy that doesn't follow the
    # endpoint policy rules. For information about the policy rules, see
    # [Use destinations in other
    # accounts](https://docs.aws.amazon.com/sagemaker/latest/dg/inference-router-cross-account.html).
    #
    # Policy changes typically take effect within 30 seconds, and can take
    # up to 5 minutes. If you delete the endpoint, its policy is also
    # deleted, and a new endpoint with the same name has no policy.
    json_operation put_endpoint_policy, "PutEndpointPolicy", ::AWS::SageMaker::PutEndpointPolicyRequest, ::AWS::SageMaker::PutEndpointPolicyResponse,
      errors: [ResourceNotFound]

    # Adds a resouce policy to control access to a model group. For
    # information about resoure policies, see [Identity-based policies and
    # resource-based
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_identity-vs-resource.html)
    # in the *Amazon Web Services Identity and Access Management User
    # Guide.*.
    json_operation put_model_package_group_policy, "PutModelPackageGroupPolicy", ::AWS::SageMaker::PutModelPackageGroupPolicyRequest, ::AWS::SageMaker::PutModelPackageGroupPolicyResponse,
      errors: [ConflictException]

    # Use this action to inspect your lineage and discover relationships
    # between entities. For more information, see [Querying Lineage
    # Entities](https://docs.aws.amazon.com/sagemaker/latest/dg/querying-lineage-entities.html)
    # in the *Amazon SageMaker Developer Guide*.
    json_operation query_lineage, "QueryLineage", ::AWS::SageMaker::QueryLineageRequest, ::AWS::SageMaker::QueryLineageResponse,
      errors: [ResourceNotFound]

    # Register devices.
    json_operation register_devices, "RegisterDevices", ::AWS::SageMaker::RegisterDevicesRequest, nil, return_type: Nil,
      errors: [ResourceLimitExceeded]

    # Removes an in-cluster inference gateway from a global inference
    # gateway. This operation is asynchronous: the in-cluster inference
    # gateway moves to the `REMOVING` status, and then no longer appears in
    # `ListInferenceGateways`. If the in-cluster inference gateway isn't in
    # the global inference gateway, the operation succeeds and returns no
    # status. The operation returns `ResourceNotFound` only if the global
    # inference gateway doesn't exist.
    #
    # The operation fails with `ConflictException` while another operation
    # is in progress on the global inference gateway. It fails with
    # `ValidationException` if the in-cluster inference gateway is the last
    # one, because a global inference gateway must have at least one.
    json_operation remove_inference_gateway, "RemoveInferenceGateway", ::AWS::SageMaker::RemoveInferenceGatewayRequest, ::AWS::SageMaker::RemoveInferenceGatewayResponse,
      errors: [ConflictException, ResourceNotFound]

    # Renders the UI template so that you can preview the worker's
    # experience.
    json_operation render_ui_template, "RenderUiTemplate", ::AWS::SageMaker::RenderUiTemplateRequest, ::AWS::SageMaker::RenderUiTemplateResponse,
      errors: [ResourceNotFound]

    # Retry the execution of the pipeline.
    json_operation retry_pipeline_execution, "RetryPipelineExecution", ::AWS::SageMaker::RetryPipelineExecutionRequest, ::AWS::SageMaker::RetryPipelineExecutionResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound],
      idempotency_token: true

    # Finds SageMaker resources that match a search query. Matching
    # resources are returned as a list of `SearchRecord` objects in the
    # response. You can sort the search results by any resource property in
    # a ascending or descending order.
    #
    # You can query against the following value types: numeric, text,
    # Boolean, and timestamp.
    #
    # **Note:**
    #
    # The Search API may provide access to otherwise restricted data. See
    # [Amazon SageMaker API Permissions: Actions, Permissions, and Resources
    # Reference](https://docs.aws.amazon.com/sagemaker/latest/dg/api-permissions-reference.html)
    # for more information.
    json_operation search, "Search", ::AWS::SageMaker::SearchRequest, ::AWS::SageMaker::SearchResponse,
      traits: {response_contains_sensitive: true}

    # Searches for available training plan offerings based on specified
    # criteria.
    #
    # - Users search for available plan offerings based on their
    #   requirements (e.g., instance type, count, start time, duration).
    # - And then, they create a plan that best matches their needs using the
    #   ID of the plan offering they want to use.
    #
    # For more information about how to reserve GPU capacity for your
    # SageMaker training jobs or SageMaker HyperPod clusters using Amazon
    # SageMaker Training Plan , see `CreateTrainingPlan`.
    json_operation search_training_plan_offerings, "SearchTrainingPlanOfferings", ::AWS::SageMaker::SearchTrainingPlanOfferingsRequest, ::AWS::SageMaker::SearchTrainingPlanOfferingsResponse,
      errors: [ResourceLimitExceeded]

    # Notifies the pipeline that the execution of a callback step failed,
    # along with a message describing why. When a callback step is run, the
    # pipeline generates a callback token and includes the token in a
    # message sent to Amazon Simple Queue Service (Amazon SQS).
    json_operation send_pipeline_execution_step_failure, "SendPipelineExecutionStepFailure", ::AWS::SageMaker::SendPipelineExecutionStepFailureRequest, ::AWS::SageMaker::SendPipelineExecutionStepFailureResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound],
      idempotency_token: true

    # Notifies the pipeline that the execution of a callback step succeeded
    # and provides a list of the step's output parameters. When a callback
    # step is run, the pipeline generates a callback token and includes the
    # token in a message sent to Amazon Simple Queue Service (Amazon SQS).
    json_operation send_pipeline_execution_step_success, "SendPipelineExecutionStepSuccess", ::AWS::SageMaker::SendPipelineExecutionStepSuccessRequest, ::AWS::SageMaker::SendPipelineExecutionStepSuccessResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound],
      idempotency_token: true

    # Start deep health checks for a SageMaker HyperPod cluster. You can use
    # [DescribeClusterNode](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeClusterNode.html)
    # API to track progress of the deep health checks. The unhealthy nodes
    # will be automatically rebooted or replaced. Please see
    # [Resilience-related Kubernetes labels by SageMaker
    # HyperPod](https://docs.aws.amazon.com/sagemaker/latest/dg/sagemaker-hyperpod-eks-resiliency-node-labels.html)
    # for details.
    json_operation start_cluster_health_check, "StartClusterHealthCheck", ::AWS::SageMaker::StartClusterHealthCheckRequest, ::AWS::SageMaker::StartClusterHealthCheckResponse,
      errors: [ResourceNotFound]

    # Starts a stage in an edge deployment plan.
    json_operation start_edge_deployment_stage, "StartEdgeDeploymentStage", ::AWS::SageMaker::StartEdgeDeploymentStageRequest, nil, return_type: Nil

    # Starts an inference experiment.
    json_operation start_inference_experiment, "StartInferenceExperiment", ::AWS::SageMaker::StartInferenceExperimentRequest, ::AWS::SageMaker::StartInferenceExperimentResponse,
      errors: [ConflictException, ResourceNotFound]

    # Programmatically start an MLflow Tracking Server.
    json_operation start_mlflow_tracking_server, "StartMlflowTrackingServer", ::AWS::SageMaker::StartMlflowTrackingServerRequest, ::AWS::SageMaker::StartMlflowTrackingServerResponse,
      errors: [ConflictException, ResourceNotFound]

    # Starts a previously stopped monitoring schedule.
    #
    # **Note:**
    #
    # By default, when you successfully create a new schedule, the status of
    # a monitoring schedule is `scheduled`.
    json_operation start_monitoring_schedule, "StartMonitoringSchedule", ::AWS::SageMaker::StartMonitoringScheduleRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Launches an ML compute instance with the latest version of the
    # libraries and attaches your ML storage volume. After configuring the
    # notebook instance, SageMaker AI sets the notebook instance status to
    # `InService`. A notebook instance's status must be `InService` before
    # you can connect to your Jupyter notebook.
    json_operation start_notebook_instance, "StartNotebookInstance", ::AWS::SageMaker::StartNotebookInstanceRequest, nil, return_type: Nil,
      errors: [ResourceLimitExceeded]

    # Starts a pipeline execution.
    json_operation start_pipeline_execution, "StartPipelineExecution", ::AWS::SageMaker::StartPipelineExecutionRequest, ::AWS::SageMaker::StartPipelineExecutionResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound],
      idempotency_token: true

    # Initiates a remote connection session between a local integrated
    # development environments (IDEs) and a remote SageMaker space.
    json_operation start_session, "StartSession", ::AWS::SageMaker::StartSessionRequest, ::AWS::SageMaker::StartSessionResponse,
      errors: [ResourceLimitExceeded, ResourceNotFound]

    # Stops a running AI benchmark job.
    json_operation stop_ai_benchmark_job, "StopAIBenchmarkJob", ::AWS::SageMaker::StopAIBenchmarkJobRequest, ::AWS::SageMaker::StopAIBenchmarkJobResponse,
      errors: [ResourceNotFound]

    # Stops a running AI recommendation job.
    json_operation stop_ai_recommendation_job, "StopAIRecommendationJob", ::AWS::SageMaker::StopAIRecommendationJobRequest, ::AWS::SageMaker::StopAIRecommendationJobResponse,
      errors: [ResourceNotFound]

    # A method for forcing a running job to shut down.
    json_operation stop_auto_ml_job, "StopAutoMLJob", ::AWS::SageMaker::StopAutoMLJobRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Stops a model compilation job.
    #
    # To stop a job, Amazon SageMaker AI sends the algorithm the SIGTERM
    # signal. This gracefully shuts the job down. If the job hasn't stopped,
    # it sends the SIGKILL signal.
    #
    # When it receives a `StopCompilationJob` request, Amazon SageMaker AI
    # changes the `CompilationJobStatus` of the job to `Stopping`. After
    # Amazon SageMaker stops the job, it sets the `CompilationJobStatus` to
    # `Stopped`.
    json_operation stop_compilation_job, "StopCompilationJob", ::AWS::SageMaker::StopCompilationJobRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Stops a stage in an edge deployment plan.
    json_operation stop_edge_deployment_stage, "StopEdgeDeploymentStage", ::AWS::SageMaker::StopEdgeDeploymentStageRequest, nil, return_type: Nil

    # Request to stop an edge packaging job.
    json_operation stop_edge_packaging_job, "StopEdgePackagingJob", ::AWS::SageMaker::StopEdgePackagingJobRequest, nil, return_type: Nil

    # Stops a running hyperparameter tuning job and all running training
    # jobs that the tuning job launched.
    #
    # All model artifacts output from the training jobs are stored in Amazon
    # Simple Storage Service (Amazon S3). All data that the training jobs
    # write to Amazon CloudWatch Logs are still available in CloudWatch.
    # After the tuning job moves to the `Stopped` state, it releases all
    # reserved resources for the tuning job.
    json_operation stop_hyper_parameter_tuning_job, "StopHyperParameterTuningJob", ::AWS::SageMaker::StopHyperParameterTuningJobRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Stops an inference experiment.
    json_operation stop_inference_experiment, "StopInferenceExperiment", ::AWS::SageMaker::StopInferenceExperimentRequest, ::AWS::SageMaker::StopInferenceExperimentResponse,
      errors: [ConflictException, ResourceNotFound]

    # Stops an Inference Recommender job.
    json_operation stop_inference_recommendations_job, "StopInferenceRecommendationsJob", ::AWS::SageMaker::StopInferenceRecommendationsJobRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Stops a running job. When you call `StopJob`, Amazon SageMaker sets
    # the job status to `Stopping`. After the job stops, the status changes
    # to `Stopped`. Partial results may be available in the output location
    # if the job was in progress. To delete a stopped job, call `DeleteJob`.
    #
    # The following operations are related to `StopJob`:
    #
    # - `CreateJob`
    # - `DescribeJob`
    # - `DeleteJob`
    json_operation stop_job, "StopJob", ::AWS::SageMaker::StopJobRequest, ::AWS::SageMaker::StopJobResponse,
      errors: [ResourceNotFound]

    # Stops a running labeling job. A job that is stopped cannot be
    # restarted. Any results obtained before the job is stopped are placed
    # in the Amazon S3 output bucket.
    json_operation stop_labeling_job, "StopLabelingJob", ::AWS::SageMaker::StopLabelingJobRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Programmatically stop an MLflow Tracking Server.
    json_operation stop_mlflow_tracking_server, "StopMlflowTrackingServer", ::AWS::SageMaker::StopMlflowTrackingServerRequest, ::AWS::SageMaker::StopMlflowTrackingServerResponse,
      errors: [ConflictException, ResourceNotFound]

    # Stops a previously started monitoring schedule.
    json_operation stop_monitoring_schedule, "StopMonitoringSchedule", ::AWS::SageMaker::StopMonitoringScheduleRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Terminates the ML compute instance. Before terminating the instance,
    # SageMaker AI disconnects the ML storage volume from it. SageMaker AI
    # preserves the ML storage volume. SageMaker AI stops charging you for
    # the ML compute instance when you call `StopNotebookInstance`.
    #
    # To access data on the ML storage volume for a notebook instance that
    # has been terminated, call the `StartNotebookInstance` API.
    # `StartNotebookInstance` launches another ML compute instance,
    # configures it, and attaches the preserved ML storage volume so you can
    # continue your work.
    json_operation stop_notebook_instance, "StopNotebookInstance", ::AWS::SageMaker::StopNotebookInstanceRequest, nil, return_type: Nil

    # Ends a running inference optimization job.
    json_operation stop_optimization_job, "StopOptimizationJob", ::AWS::SageMaker::StopOptimizationJobRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Stops a pipeline execution.
    #
    # **Callback Step**
    #
    # A pipeline execution won't stop while a callback step is running. When
    # you call `StopPipelineExecution` on a pipeline execution with a
    # running callback step, SageMaker Pipelines sends an additional Amazon
    # SQS message to the specified SQS queue. The body of the SQS message
    # contains a "Status" field which is set to "Stopping".
    #
    # You should add logic to your Amazon SQS message consumer to take any
    # needed action (for example, resource cleanup) upon receipt of the
    # message followed by a call to `SendPipelineExecutionStepSuccess` or
    # `SendPipelineExecutionStepFailure`.
    #
    # Only when SageMaker Pipelines receives one of these calls will it stop
    # the pipeline execution.
    #
    # **Lambda Step**
    #
    # A pipeline execution can't be stopped while a lambda step is running
    # because the Lambda function invoked by the lambda step can't be
    # stopped. If you attempt to stop the execution while the Lambda
    # function is running, the pipeline waits for the Lambda function to
    # finish or until the timeout is hit, whichever occurs first, and then
    # stops. If the Lambda function finishes, the pipeline execution status
    # is `Stopped`. If the timeout is hit the pipeline execution status is
    # `Failed`.
    json_operation stop_pipeline_execution, "StopPipelineExecution", ::AWS::SageMaker::StopPipelineExecutionRequest, ::AWS::SageMaker::StopPipelineExecutionResponse,
      errors: [ConflictException, ResourceNotFound],
      idempotency_token: true

    # Stops a processing job.
    json_operation stop_processing_job, "StopProcessingJob", ::AWS::SageMaker::StopProcessingJobRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Stops a training job. To stop a job, SageMaker sends the algorithm the
    # `SIGTERM` signal, which delays job termination for 120 seconds.
    # Algorithms might use this 120-second window to save the model
    # artifacts, so the results of the training is not lost.
    #
    # When it receives a `StopTrainingJob` request, SageMaker changes the
    # status of the job to `Stopping`. After SageMaker stops the job, it
    # sets the status to `Stopped`.
    json_operation stop_training_job, "StopTrainingJob", ::AWS::SageMaker::StopTrainingJobRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Stops a running training session and sets the session status to
    # `Stopping`. After the session stops, the status changes to `Stopped`.
    # To delete a stopped session, use the `DeleteTrainingSession`
    # operation.
    #
    # The following operations are related to `StopTrainingSession`:
    #
    # - `CreateTrainingSession`
    # - `DescribeTrainingSession`
    # - `DeleteTrainingSession`
    json_operation stop_training_session, "StopTrainingSession", ::AWS::SageMaker::StopTrainingSessionRequest, ::AWS::SageMaker::StopTrainingSessionResponse,
      errors: [ResourceNotFound]

    # Stops a batch transform job.
    #
    # When Amazon SageMaker receives a `StopTransformJob` request, the
    # status of the job changes to `Stopping`. After Amazon SageMaker stops
    # the job, the status is set to `Stopped`. When you stop a batch
    # transform job before it is completed, Amazon SageMaker doesn't store
    # the job's output in Amazon S3.
    json_operation stop_transform_job, "StopTransformJob", ::AWS::SageMaker::StopTransformJobRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Updates an action.
    json_operation update_action, "UpdateAction", ::AWS::SageMaker::UpdateActionRequest, ::AWS::SageMaker::UpdateActionResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates the properties of an AppImageConfig.
    json_operation update_app_image_config, "UpdateAppImageConfig", ::AWS::SageMaker::UpdateAppImageConfigRequest, ::AWS::SageMaker::UpdateAppImageConfigResponse,
      errors: [ResourceNotFound]

    # Updates an artifact.
    json_operation update_artifact, "UpdateArtifact", ::AWS::SageMaker::UpdateArtifactRequest, ::AWS::SageMaker::UpdateArtifactResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates a SageMaker HyperPod cluster.
    json_operation update_cluster, "UpdateCluster", ::AWS::SageMaker::UpdateClusterRequest, ::AWS::SageMaker::UpdateClusterResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound]

    # Updates the configuration or the version of an extension installed on
    # a SageMaker HyperPod cluster. SageMaker HyperPod applies the change to
    # every node in the cluster. You can change the configuration, the
    # version, or both in one request.
    #
    # - **Configuration:** You can change settings by sending
    #   `ConfigurationValues`. Settings that you include are changed.
    #   Settings that you omit keep their current values. A setting with the
    #   value `null` is removed and returns to its default value.
    # - **Version:** You can update to a later version. You can't update to
    #   an earlier version. To use an earlier version, delete the extension
    #   and create it again with that version.
    #
    # To retry the operation on nodes where it failed, fix the cause that
    # `DescribeClusterExtension` reports in `Health`, and then send an
    # `UpdateClusterExtension` request that doesn't change the version or
    # the configuration.
    #
    # You can't update an extension while it is being deleted.
    json_operation update_cluster_extension, "UpdateClusterExtension", ::AWS::SageMaker::UpdateClusterExtensionRequest, ::AWS::SageMaker::UpdateClusterExtensionResponse,
      errors: [ConflictException, ResourceNotFound],
      idempotency_token: true

    # Update the cluster policy configuration.
    json_operation update_cluster_scheduler_config, "UpdateClusterSchedulerConfig", ::AWS::SageMaker::UpdateClusterSchedulerConfigRequest, ::AWS::SageMaker::UpdateClusterSchedulerConfigResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound]

    # Updates the platform software of a SageMaker HyperPod cluster for
    # security patching. To learn how to use this API, see [Update the
    # SageMaker HyperPod platform software of a
    # cluster](https://docs.aws.amazon.com/sagemaker/latest/dg/sagemaker-hyperpod-operate.html#sagemaker-hyperpod-operate-cli-command-update-cluster-software).
    #
    # **Important:**
    #
    # The `UpgradeClusterSoftware` API call may impact your SageMaker
    # HyperPod cluster uptime and availability. Plan accordingly to mitigate
    # potential disruptions to your workloads.
    json_operation update_cluster_software, "UpdateClusterSoftware", ::AWS::SageMaker::UpdateClusterSoftwareRequest, ::AWS::SageMaker::UpdateClusterSoftwareResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates the specified Git repository with the specified values.
    json_operation update_code_repository, "UpdateCodeRepository", ::AWS::SageMaker::UpdateCodeRepositoryRequest, ::AWS::SageMaker::UpdateCodeRepositoryResponse,
      errors: [ConflictException]

    # Update the compute allocation definition.
    json_operation update_compute_quota, "UpdateComputeQuota", ::AWS::SageMaker::UpdateComputeQuotaRequest, ::AWS::SageMaker::UpdateComputeQuotaResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound]

    # Updates a context.
    json_operation update_context, "UpdateContext", ::AWS::SageMaker::UpdateContextRequest, ::AWS::SageMaker::UpdateContextResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates a fleet of devices.
    json_operation update_device_fleet, "UpdateDeviceFleet", ::AWS::SageMaker::UpdateDeviceFleetRequest, nil, return_type: Nil,
      errors: [ResourceInUse]

    # Updates one or more devices in a fleet.
    json_operation update_devices, "UpdateDevices", ::AWS::SageMaker::UpdateDevicesRequest, nil, return_type: Nil

    # Updates the default settings for new user profiles in the domain.
    json_operation update_domain, "UpdateDomain", ::AWS::SageMaker::UpdateDomainRequest, ::AWS::SageMaker::UpdateDomainResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Deploys the `EndpointConfig` specified in the request to a new fleet
    # of instances. SageMaker shifts endpoint traffic to the new instances
    # with the updated endpoint configuration and then deletes the old
    # instances using the previous `EndpointConfig` (there is no
    # availability loss). For more information about how to control the
    # update and traffic shifting process, see [Update models in
    # production](https://docs.aws.amazon.com/sagemaker/latest/dg/deployment-guardrails.html).
    #
    # When SageMaker receives the request, it sets the endpoint status to
    # `Updating`. After updating the endpoint, it sets the status to
    # `InService`. To check the status of an endpoint, use the
    # [DescribeEndpoint](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeEndpoint.html)
    # API.
    #
    # **Note:**
    #
    # You must not delete an `EndpointConfig` in use by an endpoint that is
    # live or while the `UpdateEndpoint` or `CreateEndpoint` operations are
    # being performed on the endpoint. To update an endpoint, you must
    # create a new `EndpointConfig`.
    #
    # If you delete the `EndpointConfig` of an endpoint that is active or
    # being created or updated you may lose visibility into the instance
    # type the endpoint is using. The endpoint must be deleted in order to
    # stop incurring charges.
    json_operation update_endpoint, "UpdateEndpoint", ::AWS::SageMaker::UpdateEndpointRequest, ::AWS::SageMaker::UpdateEndpointResponse,
      errors: [ResourceLimitExceeded]

    # Updates variant weight of one or more variants associated with an
    # existing endpoint, or capacity of one variant associated with an
    # existing endpoint. When it receives the request, SageMaker sets the
    # endpoint status to `Updating`. After updating the endpoint, it sets
    # the status to `InService`. To check the status of an endpoint, use the
    # [DescribeEndpoint](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeEndpoint.html)
    # API.
    json_operation update_endpoint_weights_and_capacities, "UpdateEndpointWeightsAndCapacities", ::AWS::SageMaker::UpdateEndpointWeightsAndCapacitiesRequest, ::AWS::SageMaker::UpdateEndpointWeightsAndCapacitiesResponse,
      errors: [ResourceLimitExceeded]

    # Adds, updates, or removes the description of an experiment. Updates
    # the display name of an experiment.
    json_operation update_experiment, "UpdateExperiment", ::AWS::SageMaker::UpdateExperimentRequest, ::AWS::SageMaker::UpdateExperimentResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates the feature group by either adding features or updating the
    # online store configuration. Use one of the following request
    # parameters at a time while using the `UpdateFeatureGroup` API.
    #
    # You can add features for your feature group using the
    # `FeatureAdditions` request parameter. Features cannot be removed from
    # a feature group.
    #
    # You can update the online store configuration by using the
    # `OnlineStoreConfig` request parameter. If a `TtlDuration` is
    # specified, the default `TtlDuration` applies for all records added to
    # the feature group *after the feature group is updated*. If a record
    # level `TtlDuration` exists from using the `PutRecord` API, the record
    # level `TtlDuration` applies to that record instead of the default
    # `TtlDuration`. To remove the default `TtlDuration` from an existing
    # feature group, use the `UpdateFeatureGroup` API and set the
    # `TtlDuration` `Unit` and `Value` to `null`.
    json_operation update_feature_group, "UpdateFeatureGroup", ::AWS::SageMaker::UpdateFeatureGroupRequest, ::AWS::SageMaker::UpdateFeatureGroupResponse,
      errors: [ResourceLimitExceeded, ResourceNotFound]

    # Updates the description and parameters of the feature group.
    json_operation update_feature_metadata, "UpdateFeatureMetadata", ::AWS::SageMaker::UpdateFeatureMetadataRequest, nil, return_type: Nil,
      errors: [ResourceNotFound]

    # Updates the routing configuration of a global inference gateway. To
    # add or remove in-cluster inference gateways, use `AddInferenceGateway`
    # and `RemoveInferenceGateway`. This operation is asynchronous: the
    # global inference gateway moves to the `UPDATING` status. The operation
    # fails with `ConflictException` while another operation is in progress
    # on the global inference gateway.
    json_operation update_global_inference_gateway, "UpdateGlobalInferenceGateway", ::AWS::SageMaker::UpdateGlobalInferenceGatewayRequest, ::AWS::SageMaker::UpdateGlobalInferenceGatewayResponse,
      errors: [ConflictException, ResourceNotFound]

    # Update a hub.
    json_operation update_hub, "UpdateHub", ::AWS::SageMaker::UpdateHubRequest, ::AWS::SageMaker::UpdateHubResponse,
      errors: [ResourceNotFound]

    # Updates SageMaker hub content (either a `Model` or `Notebook`
    # resource).
    #
    # You can update the metadata that describes the resource. In addition
    # to the required request fields, specify at least one of the following
    # fields to update:
    #
    # - `HubContentDescription`
    # - `HubContentDisplayName`
    # - `HubContentMarkdown`
    # - `HubContentSearchKeywords`
    # - `SupportStatus`
    #
    # For more information about hubs, see [Private curated hubs for
    # foundation model access control in
    # JumpStart](https://docs.aws.amazon.com/sagemaker/latest/dg/jumpstart-curated-hubs.html).
    #
    # **Note:**
    #
    # If you want to update a `ModelReference` resource in your hub, use the
    # `UpdateHubContentResource` API instead.
    json_operation update_hub_content, "UpdateHubContent", ::AWS::SageMaker::UpdateHubContentRequest, ::AWS::SageMaker::UpdateHubContentResponse,
      errors: [ResourceInUse, ResourceNotFound]

    # Updates the contents of a SageMaker hub for a `ModelReference`
    # resource. A `ModelReference` allows you to access public SageMaker
    # JumpStart models from within your private hub.
    #
    # When using this API, you can update the `MinVersion` field for
    # additional flexibility in the model version. You shouldn't update any
    # additional fields when using this API, because the metadata in your
    # private hub should match the public JumpStart model's metadata.
    #
    # **Note:**
    #
    # If you want to update a `Model` or `Notebook` resource in your hub,
    # use the `UpdateHubContent` API instead.
    #
    # For more information about adding model references to your hub, see
    # [Add models to a private
    # hub](https://docs.aws.amazon.com/sagemaker/latest/dg/jumpstart-curated-hubs-admin-guide-add-models.html).
    json_operation update_hub_content_reference, "UpdateHubContentReference", ::AWS::SageMaker::UpdateHubContentReferenceRequest, ::AWS::SageMaker::UpdateHubContentReferenceResponse,
      errors: [ResourceInUse, ResourceNotFound]

    # Updates the properties of a SageMaker AI image. To change the image's
    # tags, use the
    # [AddTags](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_AddTags.html)
    # and
    # [DeleteTags](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DeleteTags.html)
    # APIs.
    json_operation update_image, "UpdateImage", ::AWS::SageMaker::UpdateImageRequest, ::AWS::SageMaker::UpdateImageResponse,
      errors: [ResourceInUse, ResourceNotFound]

    # Updates the properties of a SageMaker AI image version.
    json_operation update_image_version, "UpdateImageVersion", ::AWS::SageMaker::UpdateImageVersionRequest, ::AWS::SageMaker::UpdateImageVersionResponse,
      errors: [ResourceInUse, ResourceNotFound]

    # Updates an inference component.
    json_operation update_inference_component, "UpdateInferenceComponent", ::AWS::SageMaker::UpdateInferenceComponentRequest, ::AWS::SageMaker::UpdateInferenceComponentResponse,
      errors: [ResourceLimitExceeded]

    # Runtime settings for a model that is deployed with an inference
    # component.
    json_operation update_inference_component_runtime_config, "UpdateInferenceComponentRuntimeConfig", ::AWS::SageMaker::UpdateInferenceComponentRuntimeConfigRequest, ::AWS::SageMaker::UpdateInferenceComponentRuntimeConfigResponse,
      errors: [ResourceLimitExceeded]

    # Updates an inference experiment that you created. The status of the
    # inference experiment has to be either `Created`, `Running`. For more
    # information on the status of an inference experiment, see
    # [DescribeInferenceExperiment](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeInferenceExperiment.html).
    json_operation update_inference_experiment, "UpdateInferenceExperiment", ::AWS::SageMaker::UpdateInferenceExperimentRequest, ::AWS::SageMaker::UpdateInferenceExperimentResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates the routing targets of an inference router. The routing
    # targets that you specify replace all of the router's existing routing
    # targets. To change one routing target, call
    # [DescribeInferenceRouter](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeInferenceRouter.html),
    # edit the routing targets, and send all of them.
    #
    # The update is applied in full or not at all, and each request uses
    # either the previous configuration or the new one. Updates typically
    # take effect within about 2 minutes.
    #
    # If the router is being created, updated, or deleted, or another
    # request changes it at the same time, you get a `ConflictException`.
    # Describe the router, and then send your update again.
    json_operation update_inference_router, "UpdateInferenceRouter", ::AWS::SageMaker::UpdateInferenceRouterRequest, ::AWS::SageMaker::UpdateInferenceRouterResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound]

    # Updates an MLflow App.
    json_operation update_mlflow_app, "UpdateMlflowApp", ::AWS::SageMaker::UpdateMlflowAppRequest, ::AWS::SageMaker::UpdateMlflowAppResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates properties of an existing MLflow Tracking Server.
    json_operation update_mlflow_tracking_server, "UpdateMlflowTrackingServer", ::AWS::SageMaker::UpdateMlflowTrackingServerRequest, ::AWS::SageMaker::UpdateMlflowTrackingServerResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound]

    # Update an Amazon SageMaker Model Card.
    #
    # **Important:**
    #
    # You cannot update both model card content and model card status in a
    # single call.
    json_operation update_model_card, "UpdateModelCard", ::AWS::SageMaker::UpdateModelCardRequest, ::AWS::SageMaker::UpdateModelCardResponse,
      errors: [ConflictException, ResourceLimitExceeded, ResourceNotFound]

    # Updates a model monitor configuration. Parameters that you don't
    # specify keep their current values. If another request modifies the
    # configuration at the same time, you get a `ConflictException`.
    #
    # The operation runs synchronously and is idempotent. If you retry the
    # request with the same `ClientToken`, you get the result of the
    # original request.
    json_operation update_model_monitor_config, "UpdateModelMonitorConfig", ::AWS::SageMaker::UpdateModelMonitorConfigRequest, ::AWS::SageMaker::UpdateModelMonitorConfigResponse,
      errors: [ConflictException, ResourceNotFound],
      idempotency_token: true

    # Updates a versioned model.
    json_operation update_model_package, "UpdateModelPackage", ::AWS::SageMaker::UpdateModelPackageRequest, ::AWS::SageMaker::UpdateModelPackageResponse,
      errors: [ConflictException]

    # Update the parameters of a model monitor alert.
    json_operation update_monitoring_alert, "UpdateMonitoringAlert", ::AWS::SageMaker::UpdateMonitoringAlertRequest, ::AWS::SageMaker::UpdateMonitoringAlertResponse,
      errors: [ResourceLimitExceeded, ResourceNotFound]

    # Updates a previously created schedule.
    json_operation update_monitoring_schedule, "UpdateMonitoringSchedule", ::AWS::SageMaker::UpdateMonitoringScheduleRequest, ::AWS::SageMaker::UpdateMonitoringScheduleResponse,
      errors: [ResourceLimitExceeded, ResourceNotFound]

    # Updates a notebook instance. NotebookInstance updates include
    # upgrading or downgrading the ML compute instance used for your
    # notebook instance to accommodate changes in your workload
    # requirements.
    #
    # **Note:**
    #
    # This API can attach lifecycle configurations to notebook instances.
    # Lifecycle configuration scripts execute with root access and the
    # notebook instance's IAM execution role privileges. Principals with
    # this permission and access to lifecycle configurations can execute
    # code with the execution role's credentials. See [Customize a Notebook
    # Instance Using a Lifecycle Configuration
    # Script](https://docs.aws.amazon.com/sagemaker/latest/dg/notebook-lifecycle-config.html)
    # for security best practices.
    json_operation update_notebook_instance, "UpdateNotebookInstance", ::AWS::SageMaker::UpdateNotebookInstanceRequest, ::AWS::SageMaker::UpdateNotebookInstanceResponse,
      errors: [ResourceLimitExceeded]

    # Updates a notebook instance lifecycle configuration created with the
    # [CreateNotebookInstanceLifecycleConfig](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_CreateNotebookInstanceLifecycleConfig.html)
    # API.
    #
    # **Note:**
    #
    # Updates to lifecycle configurations affect all notebook instances
    # using that configuration upon their next start. Lifecycle
    # configuration scripts execute with root access and the notebook
    # instance's IAM execution role privileges. Grant this permission only
    # to trusted principals. See [Customize a Notebook Instance Using a
    # Lifecycle Configuration
    # Script](https://docs.aws.amazon.com/sagemaker/latest/dg/notebook-lifecycle-config.html)
    # for security best practices.
    json_operation update_notebook_instance_lifecycle_config, "UpdateNotebookInstanceLifecycleConfig", ::AWS::SageMaker::UpdateNotebookInstanceLifecycleConfigRequest, ::AWS::SageMaker::UpdateNotebookInstanceLifecycleConfigResponse,
      errors: [ResourceLimitExceeded]

    # Updates all of the SageMaker Partner AI Apps in an account.
    json_operation update_partner_app, "UpdatePartnerApp", ::AWS::SageMaker::UpdatePartnerAppRequest, ::AWS::SageMaker::UpdatePartnerAppResponse,
      errors: [ConflictException, ResourceNotFound],
      idempotency_token: true

    # Updates a pipeline.
    json_operation update_pipeline, "UpdatePipeline", ::AWS::SageMaker::UpdatePipelineRequest, ::AWS::SageMaker::UpdatePipelineResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates a pipeline execution.
    json_operation update_pipeline_execution, "UpdatePipelineExecution", ::AWS::SageMaker::UpdatePipelineExecutionRequest, ::AWS::SageMaker::UpdatePipelineExecutionResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates a pipeline version.
    json_operation update_pipeline_version, "UpdatePipelineVersion", ::AWS::SageMaker::UpdatePipelineVersionRequest, ::AWS::SageMaker::UpdatePipelineVersionResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates a machine learning (ML) project that is created from a
    # template that sets up an ML pipeline from training to deploying an
    # approved model.
    #
    # **Note:**
    #
    # You must not update a project that is in use. If you update the
    # `ServiceCatalogProvisioningUpdateDetails` of a project that is active
    # or being created, or updated, you may lose resources already created
    # by the project.
    json_operation update_project, "UpdateProject", ::AWS::SageMaker::UpdateProjectRequest, ::AWS::SageMaker::UpdateProjectResponse,
      errors: [ConflictException]

    # Updates the settings of a space.
    #
    # **Note:**
    #
    # You can't edit the app type of a space in the `SpaceSettings`.
    json_operation update_space, "UpdateSpace", ::AWS::SageMaker::UpdateSpaceRequest, ::AWS::SageMaker::UpdateSpaceResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Update a model training job to request a new Debugger profiling
    # configuration or to change warm pool retention length.
    json_operation update_training_job, "UpdateTrainingJob", ::AWS::SageMaker::UpdateTrainingJobRequest, ::AWS::SageMaker::UpdateTrainingJobResponse,
      errors: [ResourceLimitExceeded, ResourceNotFound]

    # Use this operation to update a training plan. You can update the
    # target resources that the plan is associated with: add a target
    # resource so that more than one type of workload can use the plan's
    # capacity, or remove one. Specify the complete list of target resources
    # that you want the plan to have. Your list must differ from the plan's
    # current list by exactly one target resource.
    #
    # When you add a target resource, the status of its association is
    # `Pending` until the target resource can use the plan's capacity, and
    # then `Active`. If the association fails, its status is `Failed`. To
    # try again, call UpdateTrainingPlan with the same list. To check the
    # status, call
    # [DescribeTrainingPlan](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeTrainingPlan.html)
    # and look at `ResourceAssociations`. To find which target resources a
    # training plan offering supports, see `EligibleResources` in the
    # response of
    # [SearchTrainingPlanOfferings](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_SearchTrainingPlanOfferings.html).
    #
    # The following rules apply:
    #
    # - Only the account that owns the training plan can update it.
    # - The plan's status must be `Scheduled` (bought, and waiting for its
    #   start time) or `Active` (its capacity is available now).
    # - You can't remove the target resource that the plan was bought for.
    # - You can't change the target resources of an UltraServer plan.
    json_operation update_training_plan, "UpdateTrainingPlan", ::AWS::SageMaker::UpdateTrainingPlanRequest, ::AWS::SageMaker::UpdateTrainingPlanResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates the display name of a trial.
    json_operation update_trial, "UpdateTrial", ::AWS::SageMaker::UpdateTrialRequest, ::AWS::SageMaker::UpdateTrialResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates one or more properties of a trial component.
    json_operation update_trial_component, "UpdateTrialComponent", ::AWS::SageMaker::UpdateTrialComponentRequest, ::AWS::SageMaker::UpdateTrialComponentResponse,
      errors: [ConflictException, ResourceNotFound]

    # Updates a user profile.
    json_operation update_user_profile, "UpdateUserProfile", ::AWS::SageMaker::UpdateUserProfileRequest, ::AWS::SageMaker::UpdateUserProfileResponse,
      errors: [ResourceInUse, ResourceLimitExceeded, ResourceNotFound]

    # Use this operation to update your workforce. You can use this
    # operation to require that workers use specific IP addresses to work on
    # tasks and to update your OpenID Connect (OIDC) Identity Provider (IdP)
    # workforce configuration.
    #
    # The worker portal is now supported in VPC and public internet.
    #
    # Use `SourceIpConfig` to restrict worker access to tasks to a specific
    # range of IP addresses. You specify allowed IP addresses by creating a
    # list of up to ten
    # [CIDRs](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Subnets.html).
    # By default, a workforce isn't restricted to specific IP addresses. If
    # you specify a range of IP addresses, workers who attempt to access
    # tasks using any IP address outside the specified range are denied and
    # get a `Not Found` error message on the worker portal.
    #
    # To restrict public internet access for all workers, configure the
    # `SourceIpConfig` CIDR value. For example, when using `SourceIpConfig`
    # with an `IpAddressType` of `IPv4`, you can restrict access to the IPv4
    # CIDR block "10.0.0.0/16". When using an `IpAddressType` of
    # `dualstack`, you can specify both the IPv4 and IPv6 CIDR blocks, such
    # as "10.0.0.0/16" for IPv4 only, "2001:db8:1234:1a00::/56" for IPv6
    # only, or "10.0.0.0/16" and "2001:db8:1234:1a00::/56" for dual stack.
    #
    # **Important:**
    #
    # Amazon SageMaker does not support Source Ip restriction for worker
    # portals in VPC.
    #
    # Use `OidcConfig` to update the configuration of a workforce created
    # using your own OIDC IdP.
    #
    # **Important:**
    #
    # You can only update your OIDC IdP configuration when there are no work
    # teams associated with your workforce. You can delete work teams using
    # the
    # [DeleteWorkteam](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DeleteWorkteam.html)
    # operation.
    #
    # After restricting access to a range of IP addresses or updating your
    # OIDC IdP configuration with this operation, you can view details about
    # your update workforce using the
    # [DescribeWorkforce](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_DescribeWorkforce.html)
    # operation.
    #
    # **Important:**
    #
    # This operation only applies to private workforces.
    json_operation update_workforce, "UpdateWorkforce", ::AWS::SageMaker::UpdateWorkforceRequest, ::AWS::SageMaker::UpdateWorkforceResponse,
      errors: [ConflictException]

    # Updates an existing work team with new member definitions or
    # description.
    json_operation update_workteam, "UpdateWorkteam", ::AWS::SageMaker::UpdateWorkteamRequest, ::AWS::SageMaker::UpdateWorkteamResponse,
      errors: [ResourceLimitExceeded]

    def create_hub_content_presigned_urls_pages(input : CreateHubContentPresignedUrlsRequest) : ::Iterator(CreateHubContentPresignedUrlsResponse)
      Paginators::CreateHubContentPresignedUrls.new(self, input)
    end

    define_kwargs_overload(:create_hub_content_presigned_urls_pages, CreateHubContentPresignedUrlsRequest, ::Iterator(CreateHubContentPresignedUrlsResponse))

    def create_hub_content_presigned_urls_each_item(input : CreateHubContentPresignedUrlsRequest) : ::Iterator(AuthorizedUrl)
      create_hub_content_presigned_urls_pages(input).flat_map do |page|
        page.authorized_url_configs || ::Array(AuthorizedUrl?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:create_hub_content_presigned_urls_each_item, CreateHubContentPresignedUrlsRequest, ::Iterator(AuthorizedUrl))

    def describe_resource_associations_pages(input : DescribeResourceAssociationsRequest) : ::Iterator(DescribeResourceAssociationsResponse)
      Paginators::DescribeResourceAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_resource_associations_pages, DescribeResourceAssociationsRequest, ::Iterator(DescribeResourceAssociationsResponse))

    def describe_resource_associations_each_item(input : DescribeResourceAssociationsRequest) : ::Iterator(CapacityReservationResourceAssociation::Type)
      describe_resource_associations_pages(input).flat_map do |page|
        page.resource_associations || ::Array(CapacityReservationResourceAssociation::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_resource_associations_each_item, DescribeResourceAssociationsRequest, ::Iterator(CapacityReservationResourceAssociation::Type))

    def describe_training_plan_extension_history_pages(input : DescribeTrainingPlanExtensionHistoryRequest) : ::Iterator(DescribeTrainingPlanExtensionHistoryResponse)
      Paginators::DescribeTrainingPlanExtensionHistory.new(self, input)
    end

    define_kwargs_overload(:describe_training_plan_extension_history_pages, DescribeTrainingPlanExtensionHistoryRequest, ::Iterator(DescribeTrainingPlanExtensionHistoryResponse))

    def describe_training_plan_extension_history_each_item(input : DescribeTrainingPlanExtensionHistoryRequest) : ::Iterator(TrainingPlanExtension)
      describe_training_plan_extension_history_pages(input).flat_map do |page|
        page.training_plan_extensions || ::Array(TrainingPlanExtension?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_training_plan_extension_history_each_item, DescribeTrainingPlanExtensionHistoryRequest, ::Iterator(TrainingPlanExtension))

    def get_capacity_reservation_usage_pages(input : GetCapacityReservationUsageRequest) : ::Iterator(GetCapacityReservationUsageResponse)
      Paginators::GetCapacityReservationUsage.new(self, input)
    end

    define_kwargs_overload(:get_capacity_reservation_usage_pages, GetCapacityReservationUsageRequest, ::Iterator(GetCapacityReservationUsageResponse))

    def get_capacity_reservation_usage_each_item(input : GetCapacityReservationUsageRequest) : ::Iterator(CapacityReservationInstanceUsage)
      get_capacity_reservation_usage_pages(input).flat_map do |page|
        page.instance_usage_set || ::Array(CapacityReservationInstanceUsage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_capacity_reservation_usage_each_item, GetCapacityReservationUsageRequest, ::Iterator(CapacityReservationInstanceUsage))

    def list_actions_pages(input : ListActionsRequest) : ::Iterator(ListActionsResponse)
      Paginators::ListActions.new(self, input)
    end

    define_kwargs_overload(:list_actions_pages, ListActionsRequest, ::Iterator(ListActionsResponse))

    def list_actions_each_item(input : ListActionsRequest) : ::Iterator(ActionSummary)
      list_actions_pages(input).flat_map do |page|
        page.action_summaries || ::Array(ActionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_actions_each_item, ListActionsRequest, ::Iterator(ActionSummary))

    def list_ai_benchmark_jobs_pages(input : ListAIBenchmarkJobsRequest) : ::Iterator(ListAIBenchmarkJobsResponse)
      Paginators::ListAIBenchmarkJobs.new(self, input)
    end

    define_kwargs_overload(:list_ai_benchmark_jobs_pages, ListAIBenchmarkJobsRequest, ::Iterator(ListAIBenchmarkJobsResponse))

    def list_ai_benchmark_jobs_each_item(input : ListAIBenchmarkJobsRequest) : ::Iterator(AIBenchmarkJobSummary)
      list_ai_benchmark_jobs_pages(input).flat_map do |page|
        page.ai_benchmark_jobs || ::Array(AIBenchmarkJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ai_benchmark_jobs_each_item, ListAIBenchmarkJobsRequest, ::Iterator(AIBenchmarkJobSummary))

    def list_ai_recommendation_jobs_pages(input : ListAIRecommendationJobsRequest) : ::Iterator(ListAIRecommendationJobsResponse)
      Paginators::ListAIRecommendationJobs.new(self, input)
    end

    define_kwargs_overload(:list_ai_recommendation_jobs_pages, ListAIRecommendationJobsRequest, ::Iterator(ListAIRecommendationJobsResponse))

    def list_ai_recommendation_jobs_each_item(input : ListAIRecommendationJobsRequest) : ::Iterator(AIRecommendationJobSummary)
      list_ai_recommendation_jobs_pages(input).flat_map do |page|
        page.ai_recommendation_jobs || ::Array(AIRecommendationJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ai_recommendation_jobs_each_item, ListAIRecommendationJobsRequest, ::Iterator(AIRecommendationJobSummary))

    def list_ai_workload_configs_pages(input : ListAIWorkloadConfigsRequest) : ::Iterator(ListAIWorkloadConfigsResponse)
      Paginators::ListAIWorkloadConfigs.new(self, input)
    end

    define_kwargs_overload(:list_ai_workload_configs_pages, ListAIWorkloadConfigsRequest, ::Iterator(ListAIWorkloadConfigsResponse))

    def list_ai_workload_configs_each_item(input : ListAIWorkloadConfigsRequest) : ::Iterator(AIWorkloadConfigSummary)
      list_ai_workload_configs_pages(input).flat_map do |page|
        page.ai_workload_configs || ::Array(AIWorkloadConfigSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ai_workload_configs_each_item, ListAIWorkloadConfigsRequest, ::Iterator(AIWorkloadConfigSummary))

    def list_algorithms_pages(input : ListAlgorithmsRequest) : ::Iterator(ListAlgorithmsResponse)
      Paginators::ListAlgorithms.new(self, input)
    end

    define_kwargs_overload(:list_algorithms_pages, ListAlgorithmsRequest, ::Iterator(ListAlgorithmsResponse))

    def list_algorithms_each_item(input : ListAlgorithmsRequest) : ::Iterator(AlgorithmSummary)
      list_algorithms_pages(input).flat_map do |page|
        page.algorithm_summary_list || ::Array(AlgorithmSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_algorithms_each_item, ListAlgorithmsRequest, ::Iterator(AlgorithmSummary))

    def list_aliases_pages(input : ListAliasesRequest) : ::Iterator(ListAliasesResponse)
      Paginators::ListAliases.new(self, input)
    end

    define_kwargs_overload(:list_aliases_pages, ListAliasesRequest, ::Iterator(ListAliasesResponse))

    def list_aliases_each_item(input : ListAliasesRequest) : ::Iterator(::String)
      list_aliases_pages(input).flat_map do |page|
        page.sage_maker_image_version_aliases || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_aliases_each_item, ListAliasesRequest, ::Iterator(::String))

    def list_app_image_configs_pages(input : ListAppImageConfigsRequest) : ::Iterator(ListAppImageConfigsResponse)
      Paginators::ListAppImageConfigs.new(self, input)
    end

    define_kwargs_overload(:list_app_image_configs_pages, ListAppImageConfigsRequest, ::Iterator(ListAppImageConfigsResponse))

    def list_app_image_configs_each_item(input : ListAppImageConfigsRequest) : ::Iterator(AppImageConfigDetails)
      list_app_image_configs_pages(input).flat_map do |page|
        page.app_image_configs || ::Array(AppImageConfigDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_image_configs_each_item, ListAppImageConfigsRequest, ::Iterator(AppImageConfigDetails))

    def list_apps_pages(input : ListAppsRequest) : ::Iterator(ListAppsResponse)
      Paginators::ListApps.new(self, input)
    end

    define_kwargs_overload(:list_apps_pages, ListAppsRequest, ::Iterator(ListAppsResponse))

    def list_apps_each_item(input : ListAppsRequest) : ::Iterator(AppDetails)
      list_apps_pages(input).flat_map do |page|
        page.apps || ::Array(AppDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_apps_each_item, ListAppsRequest, ::Iterator(AppDetails))

    def list_artifacts_pages(input : ListArtifactsRequest) : ::Iterator(ListArtifactsResponse)
      Paginators::ListArtifacts.new(self, input)
    end

    define_kwargs_overload(:list_artifacts_pages, ListArtifactsRequest, ::Iterator(ListArtifactsResponse))

    def list_artifacts_each_item(input : ListArtifactsRequest) : ::Iterator(ArtifactSummary)
      list_artifacts_pages(input).flat_map do |page|
        page.artifact_summaries || ::Array(ArtifactSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_artifacts_each_item, ListArtifactsRequest, ::Iterator(ArtifactSummary))

    def list_associations_pages(input : ListAssociationsRequest) : ::Iterator(ListAssociationsResponse)
      Paginators::ListAssociations.new(self, input)
    end

    define_kwargs_overload(:list_associations_pages, ListAssociationsRequest, ::Iterator(ListAssociationsResponse))

    def list_associations_each_item(input : ListAssociationsRequest) : ::Iterator(AssociationSummary)
      list_associations_pages(input).flat_map do |page|
        page.association_summaries || ::Array(AssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associations_each_item, ListAssociationsRequest, ::Iterator(AssociationSummary))

    def list_auto_ml_jobs_pages(input : ListAutoMLJobsRequest) : ::Iterator(ListAutoMLJobsResponse)
      Paginators::ListAutoMLJobs.new(self, input)
    end

    define_kwargs_overload(:list_auto_ml_jobs_pages, ListAutoMLJobsRequest, ::Iterator(ListAutoMLJobsResponse))

    def list_auto_ml_jobs_each_item(input : ListAutoMLJobsRequest) : ::Iterator(AutoMLJobSummary)
      list_auto_ml_jobs_pages(input).flat_map do |page|
        page.auto_ml_job_summaries || ::Array(AutoMLJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_auto_ml_jobs_each_item, ListAutoMLJobsRequest, ::Iterator(AutoMLJobSummary))

    def list_candidates_pages(input : ListCandidatesRequest) : ::Iterator(ListCandidatesResponse)
      Paginators::ListCandidates.new(self, input)
    end

    define_kwargs_overload(:list_candidates_pages, ListCandidatesRequest, ::Iterator(ListCandidatesResponse))

    def list_candidates_each_item(input : ListCandidatesRequest) : ::Iterator(LeaderboardCandidateSummary)
      list_candidates_pages(input).flat_map do |page|
        page.items || ::Array(LeaderboardCandidateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_candidates_each_item, ListCandidatesRequest, ::Iterator(LeaderboardCandidateSummary))

    def list_candidates_for_auto_ml_job_pages(input : ListCandidatesForAutoMLJobRequest) : ::Iterator(ListCandidatesForAutoMLJobResponse)
      Paginators::ListCandidatesForAutoMLJob.new(self, input)
    end

    define_kwargs_overload(:list_candidates_for_auto_ml_job_pages, ListCandidatesForAutoMLJobRequest, ::Iterator(ListCandidatesForAutoMLJobResponse))

    def list_candidates_for_auto_ml_job_each_item(input : ListCandidatesForAutoMLJobRequest) : ::Iterator(AutoMLCandidate)
      list_candidates_for_auto_ml_job_pages(input).flat_map do |page|
        page.candidates || ::Array(AutoMLCandidate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_candidates_for_auto_ml_job_each_item, ListCandidatesForAutoMLJobRequest, ::Iterator(AutoMLCandidate))

    def list_capacity_reservations_pages(input : ListCapacityReservationsRequest) : ::Iterator(ListCapacityReservationsResponse)
      Paginators::ListCapacityReservations.new(self, input)
    end

    define_kwargs_overload(:list_capacity_reservations_pages, ListCapacityReservationsRequest, ::Iterator(ListCapacityReservationsResponse))

    def list_capacity_reservations_each_item(input : ListCapacityReservationsRequest) : ::Iterator(CapacityReservationSummary)
      list_capacity_reservations_pages(input).flat_map do |page|
        page.capacity_reservation_summaries || ::Array(CapacityReservationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_capacity_reservations_each_item, ListCapacityReservationsRequest, ::Iterator(CapacityReservationSummary))

    def list_cluster_events_pages(input : ListClusterEventsRequest) : ::Iterator(ListClusterEventsResponse)
      Paginators::ListClusterEvents.new(self, input)
    end

    define_kwargs_overload(:list_cluster_events_pages, ListClusterEventsRequest, ::Iterator(ListClusterEventsResponse))

    def list_cluster_events_each_item(input : ListClusterEventsRequest) : ::Iterator(ClusterEventSummary)
      list_cluster_events_pages(input).flat_map do |page|
        page.events || ::Array(ClusterEventSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cluster_events_each_item, ListClusterEventsRequest, ::Iterator(ClusterEventSummary))

    def list_cluster_extensions_pages(input : ListClusterExtensionsRequest) : ::Iterator(ListClusterExtensionsResponse)
      Paginators::ListClusterExtensions.new(self, input)
    end

    define_kwargs_overload(:list_cluster_extensions_pages, ListClusterExtensionsRequest, ::Iterator(ListClusterExtensionsResponse))

    def list_cluster_extensions_each_item(input : ListClusterExtensionsRequest) : ::Iterator(ExtensionSummary)
      list_cluster_extensions_pages(input).flat_map do |page|
        page.extensions || ::Array(ExtensionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cluster_extensions_each_item, ListClusterExtensionsRequest, ::Iterator(ExtensionSummary))

    def list_cluster_extension_versions_pages(input : ListClusterExtensionVersionsRequest) : ::Iterator(ListClusterExtensionVersionsResponse)
      Paginators::ListClusterExtensionVersions.new(self, input)
    end

    define_kwargs_overload(:list_cluster_extension_versions_pages, ListClusterExtensionVersionsRequest, ::Iterator(ListClusterExtensionVersionsResponse))

    def list_cluster_extension_versions_each_item(input : ListClusterExtensionVersionsRequest) : ::Iterator(ExtensionVersionSummary)
      list_cluster_extension_versions_pages(input).flat_map do |page|
        page.extension_versions || ::Array(ExtensionVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cluster_extension_versions_each_item, ListClusterExtensionVersionsRequest, ::Iterator(ExtensionVersionSummary))

    def list_cluster_nodes_pages(input : ListClusterNodesRequest) : ::Iterator(ListClusterNodesResponse)
      Paginators::ListClusterNodes.new(self, input)
    end

    define_kwargs_overload(:list_cluster_nodes_pages, ListClusterNodesRequest, ::Iterator(ListClusterNodesResponse))

    def list_cluster_nodes_each_item(input : ListClusterNodesRequest) : ::Iterator(ClusterNodeSummary)
      list_cluster_nodes_pages(input).flat_map do |page|
        page.cluster_node_summaries || ::Array(ClusterNodeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cluster_nodes_each_item, ListClusterNodesRequest, ::Iterator(ClusterNodeSummary))

    def list_cluster_operations_pages(input : ListClusterOperationsRequest) : ::Iterator(ListClusterOperationsResponse)
      Paginators::ListClusterOperations.new(self, input)
    end

    define_kwargs_overload(:list_cluster_operations_pages, ListClusterOperationsRequest, ::Iterator(ListClusterOperationsResponse))

    def list_cluster_operations_each_item(input : ListClusterOperationsRequest) : ::Iterator(ClusterOperationSummary)
      list_cluster_operations_pages(input).flat_map do |page|
        page.cluster_operation_summaries || ::Array(ClusterOperationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cluster_operations_each_item, ListClusterOperationsRequest, ::Iterator(ClusterOperationSummary))

    def list_clusters_pages(input : ListClustersRequest) : ::Iterator(ListClustersResponse)
      Paginators::ListClusters.new(self, input)
    end

    define_kwargs_overload(:list_clusters_pages, ListClustersRequest, ::Iterator(ListClustersResponse))

    def list_clusters_each_item(input : ListClustersRequest) : ::Iterator(ClusterSummary)
      list_clusters_pages(input).flat_map do |page|
        page.cluster_summaries || ::Array(ClusterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_clusters_each_item, ListClustersRequest, ::Iterator(ClusterSummary))

    def list_cluster_scheduler_configs_pages(input : ListClusterSchedulerConfigsRequest) : ::Iterator(ListClusterSchedulerConfigsResponse)
      Paginators::ListClusterSchedulerConfigs.new(self, input)
    end

    define_kwargs_overload(:list_cluster_scheduler_configs_pages, ListClusterSchedulerConfigsRequest, ::Iterator(ListClusterSchedulerConfigsResponse))

    def list_cluster_scheduler_configs_each_item(input : ListClusterSchedulerConfigsRequest) : ::Iterator(ClusterSchedulerConfigSummary)
      list_cluster_scheduler_configs_pages(input).flat_map do |page|
        page.cluster_scheduler_config_summaries || ::Array(ClusterSchedulerConfigSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cluster_scheduler_configs_each_item, ListClusterSchedulerConfigsRequest, ::Iterator(ClusterSchedulerConfigSummary))

    def list_code_repositories_pages(input : ListCodeRepositoriesRequest) : ::Iterator(ListCodeRepositoriesResponse)
      Paginators::ListCodeRepositories.new(self, input)
    end

    define_kwargs_overload(:list_code_repositories_pages, ListCodeRepositoriesRequest, ::Iterator(ListCodeRepositoriesResponse))

    def list_code_repositories_each_item(input : ListCodeRepositoriesRequest) : ::Iterator(CodeRepositorySummary)
      list_code_repositories_pages(input).flat_map do |page|
        page.code_repository_summary_list || ::Array(CodeRepositorySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_code_repositories_each_item, ListCodeRepositoriesRequest, ::Iterator(CodeRepositorySummary))

    def list_compilation_jobs_pages(input : ListCompilationJobsRequest) : ::Iterator(ListCompilationJobsResponse)
      Paginators::ListCompilationJobs.new(self, input)
    end

    define_kwargs_overload(:list_compilation_jobs_pages, ListCompilationJobsRequest, ::Iterator(ListCompilationJobsResponse))

    def list_compilation_jobs_each_item(input : ListCompilationJobsRequest) : ::Iterator(CompilationJobSummary)
      list_compilation_jobs_pages(input).flat_map do |page|
        page.compilation_job_summaries || ::Array(CompilationJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_compilation_jobs_each_item, ListCompilationJobsRequest, ::Iterator(CompilationJobSummary))

    def list_compute_quotas_pages(input : ListComputeQuotasRequest) : ::Iterator(ListComputeQuotasResponse)
      Paginators::ListComputeQuotas.new(self, input)
    end

    define_kwargs_overload(:list_compute_quotas_pages, ListComputeQuotasRequest, ::Iterator(ListComputeQuotasResponse))

    def list_compute_quotas_each_item(input : ListComputeQuotasRequest) : ::Iterator(ComputeQuotaSummary)
      list_compute_quotas_pages(input).flat_map do |page|
        page.compute_quota_summaries || ::Array(ComputeQuotaSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_compute_quotas_each_item, ListComputeQuotasRequest, ::Iterator(ComputeQuotaSummary))

    def list_contexts_pages(input : ListContextsRequest) : ::Iterator(ListContextsResponse)
      Paginators::ListContexts.new(self, input)
    end

    define_kwargs_overload(:list_contexts_pages, ListContextsRequest, ::Iterator(ListContextsResponse))

    def list_contexts_each_item(input : ListContextsRequest) : ::Iterator(ContextSummary)
      list_contexts_pages(input).flat_map do |page|
        page.context_summaries || ::Array(ContextSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contexts_each_item, ListContextsRequest, ::Iterator(ContextSummary))

    def list_data_quality_job_definitions_pages(input : ListDataQualityJobDefinitionsRequest) : ::Iterator(ListDataQualityJobDefinitionsResponse)
      Paginators::ListDataQualityJobDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_data_quality_job_definitions_pages, ListDataQualityJobDefinitionsRequest, ::Iterator(ListDataQualityJobDefinitionsResponse))

    def list_data_quality_job_definitions_each_item(input : ListDataQualityJobDefinitionsRequest) : ::Iterator(MonitoringJobDefinitionSummary)
      list_data_quality_job_definitions_pages(input).flat_map do |page|
        page.job_definition_summaries || ::Array(MonitoringJobDefinitionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_quality_job_definitions_each_item, ListDataQualityJobDefinitionsRequest, ::Iterator(MonitoringJobDefinitionSummary))

    def list_device_fleets_pages(input : ListDeviceFleetsRequest) : ::Iterator(ListDeviceFleetsResponse)
      Paginators::ListDeviceFleets.new(self, input)
    end

    define_kwargs_overload(:list_device_fleets_pages, ListDeviceFleetsRequest, ::Iterator(ListDeviceFleetsResponse))

    def list_device_fleets_each_item(input : ListDeviceFleetsRequest) : ::Iterator(DeviceFleetSummary)
      list_device_fleets_pages(input).flat_map do |page|
        page.device_fleet_summaries || ::Array(DeviceFleetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_device_fleets_each_item, ListDeviceFleetsRequest, ::Iterator(DeviceFleetSummary))

    def list_devices_pages(input : ListDevicesRequest) : ::Iterator(ListDevicesResponse)
      Paginators::ListDevices.new(self, input)
    end

    define_kwargs_overload(:list_devices_pages, ListDevicesRequest, ::Iterator(ListDevicesResponse))

    def list_devices_each_item(input : ListDevicesRequest) : ::Iterator(DeviceSummary)
      list_devices_pages(input).flat_map do |page|
        page.device_summaries || ::Array(DeviceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_devices_each_item, ListDevicesRequest, ::Iterator(DeviceSummary))

    def list_domains_pages(input : ListDomainsRequest) : ::Iterator(ListDomainsResponse)
      Paginators::ListDomains.new(self, input)
    end

    define_kwargs_overload(:list_domains_pages, ListDomainsRequest, ::Iterator(ListDomainsResponse))

    def list_domains_each_item(input : ListDomainsRequest) : ::Iterator(DomainDetails)
      list_domains_pages(input).flat_map do |page|
        page.domains || ::Array(DomainDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domains_each_item, ListDomainsRequest, ::Iterator(DomainDetails))

    def list_edge_deployment_plans_pages(input : ListEdgeDeploymentPlansRequest) : ::Iterator(ListEdgeDeploymentPlansResponse)
      Paginators::ListEdgeDeploymentPlans.new(self, input)
    end

    define_kwargs_overload(:list_edge_deployment_plans_pages, ListEdgeDeploymentPlansRequest, ::Iterator(ListEdgeDeploymentPlansResponse))

    def list_edge_deployment_plans_each_item(input : ListEdgeDeploymentPlansRequest) : ::Iterator(EdgeDeploymentPlanSummary)
      list_edge_deployment_plans_pages(input).flat_map do |page|
        page.edge_deployment_plan_summaries || ::Array(EdgeDeploymentPlanSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_edge_deployment_plans_each_item, ListEdgeDeploymentPlansRequest, ::Iterator(EdgeDeploymentPlanSummary))

    def list_edge_packaging_jobs_pages(input : ListEdgePackagingJobsRequest) : ::Iterator(ListEdgePackagingJobsResponse)
      Paginators::ListEdgePackagingJobs.new(self, input)
    end

    define_kwargs_overload(:list_edge_packaging_jobs_pages, ListEdgePackagingJobsRequest, ::Iterator(ListEdgePackagingJobsResponse))

    def list_edge_packaging_jobs_each_item(input : ListEdgePackagingJobsRequest) : ::Iterator(EdgePackagingJobSummary)
      list_edge_packaging_jobs_pages(input).flat_map do |page|
        page.edge_packaging_job_summaries || ::Array(EdgePackagingJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_edge_packaging_jobs_each_item, ListEdgePackagingJobsRequest, ::Iterator(EdgePackagingJobSummary))

    def list_endpoint_configs_pages(input : ListEndpointConfigsRequest) : ::Iterator(ListEndpointConfigsResponse)
      Paginators::ListEndpointConfigs.new(self, input)
    end

    define_kwargs_overload(:list_endpoint_configs_pages, ListEndpointConfigsRequest, ::Iterator(ListEndpointConfigsResponse))

    def list_endpoint_configs_each_item(input : ListEndpointConfigsRequest) : ::Iterator(EndpointConfigSummary)
      list_endpoint_configs_pages(input).flat_map do |page|
        page.endpoint_configs || ::Array(EndpointConfigSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_endpoint_configs_each_item, ListEndpointConfigsRequest, ::Iterator(EndpointConfigSummary))

    def list_endpoints_pages(input : ListEndpointsRequest) : ::Iterator(ListEndpointsResponse)
      Paginators::ListEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_endpoints_pages, ListEndpointsRequest, ::Iterator(ListEndpointsResponse))

    def list_endpoints_each_item(input : ListEndpointsRequest) : ::Iterator(EndpointSummary)
      list_endpoints_pages(input).flat_map do |page|
        page.endpoints || ::Array(EndpointSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_endpoints_each_item, ListEndpointsRequest, ::Iterator(EndpointSummary))

    def list_experiments_pages(input : ListExperimentsRequest) : ::Iterator(ListExperimentsResponse)
      Paginators::ListExperiments.new(self, input)
    end

    define_kwargs_overload(:list_experiments_pages, ListExperimentsRequest, ::Iterator(ListExperimentsResponse))

    def list_experiments_each_item(input : ListExperimentsRequest) : ::Iterator(ExperimentSummary)
      list_experiments_pages(input).flat_map do |page|
        page.experiment_summaries || ::Array(ExperimentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_experiments_each_item, ListExperimentsRequest, ::Iterator(ExperimentSummary))

    def list_feature_groups_pages(input : ListFeatureGroupsRequest) : ::Iterator(ListFeatureGroupsResponse)
      Paginators::ListFeatureGroups.new(self, input)
    end

    define_kwargs_overload(:list_feature_groups_pages, ListFeatureGroupsRequest, ::Iterator(ListFeatureGroupsResponse))

    def list_feature_groups_each_item(input : ListFeatureGroupsRequest) : ::Iterator(FeatureGroupSummary)
      list_feature_groups_pages(input).flat_map do |page|
        page.feature_group_summaries || ::Array(FeatureGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_feature_groups_each_item, ListFeatureGroupsRequest, ::Iterator(FeatureGroupSummary))

    def list_flow_definitions_pages(input : ListFlowDefinitionsRequest) : ::Iterator(ListFlowDefinitionsResponse)
      Paginators::ListFlowDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_flow_definitions_pages, ListFlowDefinitionsRequest, ::Iterator(ListFlowDefinitionsResponse))

    def list_flow_definitions_each_item(input : ListFlowDefinitionsRequest) : ::Iterator(FlowDefinitionSummary)
      list_flow_definitions_pages(input).flat_map do |page|
        page.flow_definition_summaries || ::Array(FlowDefinitionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flow_definitions_each_item, ListFlowDefinitionsRequest, ::Iterator(FlowDefinitionSummary))

    def list_global_inference_gateways_pages(input : ListGlobalInferenceGatewaysRequest) : ::Iterator(ListGlobalInferenceGatewaysResponse)
      Paginators::ListGlobalInferenceGateways.new(self, input)
    end

    define_kwargs_overload(:list_global_inference_gateways_pages, ListGlobalInferenceGatewaysRequest, ::Iterator(ListGlobalInferenceGatewaysResponse))

    def list_global_inference_gateways_each_item(input : ListGlobalInferenceGatewaysRequest) : ::Iterator(GlobalInferenceGatewaySummary)
      list_global_inference_gateways_pages(input).flat_map do |page|
        page.global_inference_gateway_summaries || ::Array(GlobalInferenceGatewaySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_global_inference_gateways_each_item, ListGlobalInferenceGatewaysRequest, ::Iterator(GlobalInferenceGatewaySummary))

    def list_human_task_uis_pages(input : ListHumanTaskUisRequest) : ::Iterator(ListHumanTaskUisResponse)
      Paginators::ListHumanTaskUis.new(self, input)
    end

    define_kwargs_overload(:list_human_task_uis_pages, ListHumanTaskUisRequest, ::Iterator(ListHumanTaskUisResponse))

    def list_human_task_uis_each_item(input : ListHumanTaskUisRequest) : ::Iterator(HumanTaskUiSummary)
      list_human_task_uis_pages(input).flat_map do |page|
        page.human_task_ui_summaries || ::Array(HumanTaskUiSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_human_task_uis_each_item, ListHumanTaskUisRequest, ::Iterator(HumanTaskUiSummary))

    def list_hyper_parameter_tuning_jobs_pages(input : ListHyperParameterTuningJobsRequest) : ::Iterator(ListHyperParameterTuningJobsResponse)
      Paginators::ListHyperParameterTuningJobs.new(self, input)
    end

    define_kwargs_overload(:list_hyper_parameter_tuning_jobs_pages, ListHyperParameterTuningJobsRequest, ::Iterator(ListHyperParameterTuningJobsResponse))

    def list_hyper_parameter_tuning_jobs_each_item(input : ListHyperParameterTuningJobsRequest) : ::Iterator(HyperParameterTuningJobSummary)
      list_hyper_parameter_tuning_jobs_pages(input).flat_map do |page|
        page.hyper_parameter_tuning_job_summaries || ::Array(HyperParameterTuningJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hyper_parameter_tuning_jobs_each_item, ListHyperParameterTuningJobsRequest, ::Iterator(HyperParameterTuningJobSummary))

    def list_images_pages(input : ListImagesRequest) : ::Iterator(ListImagesResponse)
      Paginators::ListImages.new(self, input)
    end

    define_kwargs_overload(:list_images_pages, ListImagesRequest, ::Iterator(ListImagesResponse))

    def list_images_each_item(input : ListImagesRequest) : ::Iterator(Image)
      list_images_pages(input).flat_map do |page|
        page.images || ::Array(Image?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_images_each_item, ListImagesRequest, ::Iterator(Image))

    def list_image_versions_pages(input : ListImageVersionsRequest) : ::Iterator(ListImageVersionsResponse)
      Paginators::ListImageVersions.new(self, input)
    end

    define_kwargs_overload(:list_image_versions_pages, ListImageVersionsRequest, ::Iterator(ListImageVersionsResponse))

    def list_image_versions_each_item(input : ListImageVersionsRequest) : ::Iterator(ImageVersion)
      list_image_versions_pages(input).flat_map do |page|
        page.image_versions || ::Array(ImageVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_image_versions_each_item, ListImageVersionsRequest, ::Iterator(ImageVersion))

    def list_inference_components_pages(input : ListInferenceComponentsRequest) : ::Iterator(ListInferenceComponentsResponse)
      Paginators::ListInferenceComponents.new(self, input)
    end

    define_kwargs_overload(:list_inference_components_pages, ListInferenceComponentsRequest, ::Iterator(ListInferenceComponentsResponse))

    def list_inference_components_each_item(input : ListInferenceComponentsRequest) : ::Iterator(InferenceComponentSummary)
      list_inference_components_pages(input).flat_map do |page|
        page.inference_components || ::Array(InferenceComponentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inference_components_each_item, ListInferenceComponentsRequest, ::Iterator(InferenceComponentSummary))

    def list_inference_experiments_pages(input : ListInferenceExperimentsRequest) : ::Iterator(ListInferenceExperimentsResponse)
      Paginators::ListInferenceExperiments.new(self, input)
    end

    define_kwargs_overload(:list_inference_experiments_pages, ListInferenceExperimentsRequest, ::Iterator(ListInferenceExperimentsResponse))

    def list_inference_experiments_each_item(input : ListInferenceExperimentsRequest) : ::Iterator(InferenceExperimentSummary)
      list_inference_experiments_pages(input).flat_map do |page|
        page.inference_experiments || ::Array(InferenceExperimentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inference_experiments_each_item, ListInferenceExperimentsRequest, ::Iterator(InferenceExperimentSummary))

    def list_inference_gateways_pages(input : ListInferenceGatewaysRequest) : ::Iterator(ListInferenceGatewaysResponse)
      Paginators::ListInferenceGateways.new(self, input)
    end

    define_kwargs_overload(:list_inference_gateways_pages, ListInferenceGatewaysRequest, ::Iterator(ListInferenceGatewaysResponse))

    def list_inference_gateways_each_item(input : ListInferenceGatewaysRequest) : ::Iterator(GlobalInferenceGatewayMemberSummary)
      list_inference_gateways_pages(input).flat_map do |page|
        page.inference_gateway_summaries || ::Array(GlobalInferenceGatewayMemberSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inference_gateways_each_item, ListInferenceGatewaysRequest, ::Iterator(GlobalInferenceGatewayMemberSummary))

    def list_inference_recommendations_jobs_pages(input : ListInferenceRecommendationsJobsRequest) : ::Iterator(ListInferenceRecommendationsJobsResponse)
      Paginators::ListInferenceRecommendationsJobs.new(self, input)
    end

    define_kwargs_overload(:list_inference_recommendations_jobs_pages, ListInferenceRecommendationsJobsRequest, ::Iterator(ListInferenceRecommendationsJobsResponse))

    def list_inference_recommendations_jobs_each_item(input : ListInferenceRecommendationsJobsRequest) : ::Iterator(InferenceRecommendationsJob)
      list_inference_recommendations_jobs_pages(input).flat_map do |page|
        page.inference_recommendations_jobs || ::Array(InferenceRecommendationsJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inference_recommendations_jobs_each_item, ListInferenceRecommendationsJobsRequest, ::Iterator(InferenceRecommendationsJob))

    def list_inference_recommendations_job_steps_pages(input : ListInferenceRecommendationsJobStepsRequest) : ::Iterator(ListInferenceRecommendationsJobStepsResponse)
      Paginators::ListInferenceRecommendationsJobSteps.new(self, input)
    end

    define_kwargs_overload(:list_inference_recommendations_job_steps_pages, ListInferenceRecommendationsJobStepsRequest, ::Iterator(ListInferenceRecommendationsJobStepsResponse))

    def list_inference_recommendations_job_steps_each_item(input : ListInferenceRecommendationsJobStepsRequest) : ::Iterator(InferenceRecommendationsJobStep)
      list_inference_recommendations_job_steps_pages(input).flat_map do |page|
        page.steps || ::Array(InferenceRecommendationsJobStep?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inference_recommendations_job_steps_each_item, ListInferenceRecommendationsJobStepsRequest, ::Iterator(InferenceRecommendationsJobStep))

    def list_inference_routers_pages(input : ListInferenceRoutersRequest) : ::Iterator(ListInferenceRoutersResponse)
      Paginators::ListInferenceRouters.new(self, input)
    end

    define_kwargs_overload(:list_inference_routers_pages, ListInferenceRoutersRequest, ::Iterator(ListInferenceRoutersResponse))

    def list_inference_routers_each_item(input : ListInferenceRoutersRequest) : ::Iterator(InferenceRouterSummary)
      list_inference_routers_pages(input).flat_map do |page|
        page.inference_routers || ::Array(InferenceRouterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inference_routers_each_item, ListInferenceRoutersRequest, ::Iterator(InferenceRouterSummary))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(JobSummary)
      list_jobs_pages(input).flat_map do |page|
        page.job_summaries || ::Array(JobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(JobSummary))

    def list_job_schema_versions_pages(input : ListJobSchemaVersionsRequest) : ::Iterator(ListJobSchemaVersionsResponse)
      Paginators::ListJobSchemaVersions.new(self, input)
    end

    define_kwargs_overload(:list_job_schema_versions_pages, ListJobSchemaVersionsRequest, ::Iterator(ListJobSchemaVersionsResponse))

    def list_job_schema_versions_each_item(input : ListJobSchemaVersionsRequest) : ::Iterator(JobConfigSchemaVersionSummary)
      list_job_schema_versions_pages(input).flat_map do |page|
        page.job_config_schemas || ::Array(JobConfigSchemaVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_schema_versions_each_item, ListJobSchemaVersionsRequest, ::Iterator(JobConfigSchemaVersionSummary))

    def list_labeling_jobs_pages(input : ListLabelingJobsRequest) : ::Iterator(ListLabelingJobsResponse)
      Paginators::ListLabelingJobs.new(self, input)
    end

    define_kwargs_overload(:list_labeling_jobs_pages, ListLabelingJobsRequest, ::Iterator(ListLabelingJobsResponse))

    def list_labeling_jobs_each_item(input : ListLabelingJobsRequest) : ::Iterator(LabelingJobSummary)
      list_labeling_jobs_pages(input).flat_map do |page|
        page.labeling_job_summary_list || ::Array(LabelingJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_labeling_jobs_each_item, ListLabelingJobsRequest, ::Iterator(LabelingJobSummary))

    def list_labeling_jobs_for_workteam_pages(input : ListLabelingJobsForWorkteamRequest) : ::Iterator(ListLabelingJobsForWorkteamResponse)
      Paginators::ListLabelingJobsForWorkteam.new(self, input)
    end

    define_kwargs_overload(:list_labeling_jobs_for_workteam_pages, ListLabelingJobsForWorkteamRequest, ::Iterator(ListLabelingJobsForWorkteamResponse))

    def list_labeling_jobs_for_workteam_each_item(input : ListLabelingJobsForWorkteamRequest) : ::Iterator(LabelingJobForWorkteamSummary)
      list_labeling_jobs_for_workteam_pages(input).flat_map do |page|
        page.labeling_job_summary_list || ::Array(LabelingJobForWorkteamSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_labeling_jobs_for_workteam_each_item, ListLabelingJobsForWorkteamRequest, ::Iterator(LabelingJobForWorkteamSummary))

    def list_leaderboards_pages(input : ListLeaderboardsRequest) : ::Iterator(ListLeaderboardsResponse)
      Paginators::ListLeaderboards.new(self, input)
    end

    define_kwargs_overload(:list_leaderboards_pages, ListLeaderboardsRequest, ::Iterator(ListLeaderboardsResponse))

    def list_leaderboards_each_item(input : ListLeaderboardsRequest) : ::Iterator(LeaderboardSummary)
      list_leaderboards_pages(input).flat_map do |page|
        page.items || ::Array(LeaderboardSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_leaderboards_each_item, ListLeaderboardsRequest, ::Iterator(LeaderboardSummary))

    def list_lineage_groups_pages(input : ListLineageGroupsRequest) : ::Iterator(ListLineageGroupsResponse)
      Paginators::ListLineageGroups.new(self, input)
    end

    define_kwargs_overload(:list_lineage_groups_pages, ListLineageGroupsRequest, ::Iterator(ListLineageGroupsResponse))

    def list_lineage_groups_each_item(input : ListLineageGroupsRequest) : ::Iterator(LineageGroupSummary)
      list_lineage_groups_pages(input).flat_map do |page|
        page.lineage_group_summaries || ::Array(LineageGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lineage_groups_each_item, ListLineageGroupsRequest, ::Iterator(LineageGroupSummary))

    def list_mlflow_apps_pages(input : ListMlflowAppsRequest) : ::Iterator(ListMlflowAppsResponse)
      Paginators::ListMlflowApps.new(self, input)
    end

    define_kwargs_overload(:list_mlflow_apps_pages, ListMlflowAppsRequest, ::Iterator(ListMlflowAppsResponse))

    def list_mlflow_apps_each_item(input : ListMlflowAppsRequest) : ::Iterator(MlflowAppSummary)
      list_mlflow_apps_pages(input).flat_map do |page|
        page.summaries || ::Array(MlflowAppSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_mlflow_apps_each_item, ListMlflowAppsRequest, ::Iterator(MlflowAppSummary))

    def list_mlflow_tracking_servers_pages(input : ListMlflowTrackingServersRequest) : ::Iterator(ListMlflowTrackingServersResponse)
      Paginators::ListMlflowTrackingServers.new(self, input)
    end

    define_kwargs_overload(:list_mlflow_tracking_servers_pages, ListMlflowTrackingServersRequest, ::Iterator(ListMlflowTrackingServersResponse))

    def list_mlflow_tracking_servers_each_item(input : ListMlflowTrackingServersRequest) : ::Iterator(TrackingServerSummary)
      list_mlflow_tracking_servers_pages(input).flat_map do |page|
        page.tracking_server_summaries || ::Array(TrackingServerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_mlflow_tracking_servers_each_item, ListMlflowTrackingServersRequest, ::Iterator(TrackingServerSummary))

    def list_model_bias_job_definitions_pages(input : ListModelBiasJobDefinitionsRequest) : ::Iterator(ListModelBiasJobDefinitionsResponse)
      Paginators::ListModelBiasJobDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_model_bias_job_definitions_pages, ListModelBiasJobDefinitionsRequest, ::Iterator(ListModelBiasJobDefinitionsResponse))

    def list_model_bias_job_definitions_each_item(input : ListModelBiasJobDefinitionsRequest) : ::Iterator(MonitoringJobDefinitionSummary)
      list_model_bias_job_definitions_pages(input).flat_map do |page|
        page.job_definition_summaries || ::Array(MonitoringJobDefinitionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_bias_job_definitions_each_item, ListModelBiasJobDefinitionsRequest, ::Iterator(MonitoringJobDefinitionSummary))

    def list_model_card_export_jobs_pages(input : ListModelCardExportJobsRequest) : ::Iterator(ListModelCardExportJobsResponse)
      Paginators::ListModelCardExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_model_card_export_jobs_pages, ListModelCardExportJobsRequest, ::Iterator(ListModelCardExportJobsResponse))

    def list_model_card_export_jobs_each_item(input : ListModelCardExportJobsRequest) : ::Iterator(ModelCardExportJobSummary)
      list_model_card_export_jobs_pages(input).flat_map do |page|
        page.model_card_export_job_summaries || ::Array(ModelCardExportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_card_export_jobs_each_item, ListModelCardExportJobsRequest, ::Iterator(ModelCardExportJobSummary))

    def list_model_cards_pages(input : ListModelCardsRequest) : ::Iterator(ListModelCardsResponse)
      Paginators::ListModelCards.new(self, input)
    end

    define_kwargs_overload(:list_model_cards_pages, ListModelCardsRequest, ::Iterator(ListModelCardsResponse))

    def list_model_cards_each_item(input : ListModelCardsRequest) : ::Iterator(ModelCardSummary)
      list_model_cards_pages(input).flat_map do |page|
        page.model_card_summaries || ::Array(ModelCardSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_cards_each_item, ListModelCardsRequest, ::Iterator(ModelCardSummary))

    def list_model_card_versions_pages(input : ListModelCardVersionsRequest) : ::Iterator(ListModelCardVersionsResponse)
      Paginators::ListModelCardVersions.new(self, input)
    end

    define_kwargs_overload(:list_model_card_versions_pages, ListModelCardVersionsRequest, ::Iterator(ListModelCardVersionsResponse))

    def list_model_card_versions_each_item(input : ListModelCardVersionsRequest) : ::Iterator(ModelCardVersionSummary)
      list_model_card_versions_pages(input).flat_map do |page|
        page.model_card_version_summary_list || ::Array(ModelCardVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_card_versions_each_item, ListModelCardVersionsRequest, ::Iterator(ModelCardVersionSummary))

    def list_model_explainability_job_definitions_pages(input : ListModelExplainabilityJobDefinitionsRequest) : ::Iterator(ListModelExplainabilityJobDefinitionsResponse)
      Paginators::ListModelExplainabilityJobDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_model_explainability_job_definitions_pages, ListModelExplainabilityJobDefinitionsRequest, ::Iterator(ListModelExplainabilityJobDefinitionsResponse))

    def list_model_explainability_job_definitions_each_item(input : ListModelExplainabilityJobDefinitionsRequest) : ::Iterator(MonitoringJobDefinitionSummary)
      list_model_explainability_job_definitions_pages(input).flat_map do |page|
        page.job_definition_summaries || ::Array(MonitoringJobDefinitionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_explainability_job_definitions_each_item, ListModelExplainabilityJobDefinitionsRequest, ::Iterator(MonitoringJobDefinitionSummary))

    def list_model_metadata_pages(input : ListModelMetadataRequest) : ::Iterator(ListModelMetadataResponse)
      Paginators::ListModelMetadata.new(self, input)
    end

    define_kwargs_overload(:list_model_metadata_pages, ListModelMetadataRequest, ::Iterator(ListModelMetadataResponse))

    def list_model_metadata_each_item(input : ListModelMetadataRequest) : ::Iterator(ModelMetadataSummary)
      list_model_metadata_pages(input).flat_map do |page|
        page.model_metadata_summaries || ::Array(ModelMetadataSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_metadata_each_item, ListModelMetadataRequest, ::Iterator(ModelMetadataSummary))

    def list_model_monitor_configs_pages(input : ListModelMonitorConfigsRequest) : ::Iterator(ListModelMonitorConfigsResponse)
      Paginators::ListModelMonitorConfigs.new(self, input)
    end

    define_kwargs_overload(:list_model_monitor_configs_pages, ListModelMonitorConfigsRequest, ::Iterator(ListModelMonitorConfigsResponse))

    def list_model_monitor_configs_each_item(input : ListModelMonitorConfigsRequest) : ::Iterator(ModelMonitorConfigSummary)
      list_model_monitor_configs_pages(input).flat_map do |page|
        page.model_monitor_config_summaries || ::Array(ModelMonitorConfigSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_monitor_configs_each_item, ListModelMonitorConfigsRequest, ::Iterator(ModelMonitorConfigSummary))

    def list_model_monitor_executions_pages(input : ListModelMonitorExecutionsRequest) : ::Iterator(ListModelMonitorExecutionsResponse)
      Paginators::ListModelMonitorExecutions.new(self, input)
    end

    define_kwargs_overload(:list_model_monitor_executions_pages, ListModelMonitorExecutionsRequest, ::Iterator(ListModelMonitorExecutionsResponse))

    def list_model_monitor_executions_each_item(input : ListModelMonitorExecutionsRequest) : ::Iterator(ModelMonitorExecutionSummary)
      list_model_monitor_executions_pages(input).flat_map do |page|
        page.model_monitor_execution_summaries || ::Array(ModelMonitorExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_monitor_executions_each_item, ListModelMonitorExecutionsRequest, ::Iterator(ModelMonitorExecutionSummary))

    def list_model_package_groups_pages(input : ListModelPackageGroupsRequest) : ::Iterator(ListModelPackageGroupsResponse)
      Paginators::ListModelPackageGroups.new(self, input)
    end

    define_kwargs_overload(:list_model_package_groups_pages, ListModelPackageGroupsRequest, ::Iterator(ListModelPackageGroupsResponse))

    def list_model_package_groups_each_item(input : ListModelPackageGroupsRequest) : ::Iterator(ModelPackageGroupSummary)
      list_model_package_groups_pages(input).flat_map do |page|
        page.model_package_group_summary_list || ::Array(ModelPackageGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_package_groups_each_item, ListModelPackageGroupsRequest, ::Iterator(ModelPackageGroupSummary))

    def list_model_packages_pages(input : ListModelPackagesRequest) : ::Iterator(ListModelPackagesResponse)
      Paginators::ListModelPackages.new(self, input)
    end

    define_kwargs_overload(:list_model_packages_pages, ListModelPackagesRequest, ::Iterator(ListModelPackagesResponse))

    def list_model_packages_each_item(input : ListModelPackagesRequest) : ::Iterator(ModelPackageSummary)
      list_model_packages_pages(input).flat_map do |page|
        page.model_package_summary_list || ::Array(ModelPackageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_packages_each_item, ListModelPackagesRequest, ::Iterator(ModelPackageSummary))

    def list_model_quality_job_definitions_pages(input : ListModelQualityJobDefinitionsRequest) : ::Iterator(ListModelQualityJobDefinitionsResponse)
      Paginators::ListModelQualityJobDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_model_quality_job_definitions_pages, ListModelQualityJobDefinitionsRequest, ::Iterator(ListModelQualityJobDefinitionsResponse))

    def list_model_quality_job_definitions_each_item(input : ListModelQualityJobDefinitionsRequest) : ::Iterator(MonitoringJobDefinitionSummary)
      list_model_quality_job_definitions_pages(input).flat_map do |page|
        page.job_definition_summaries || ::Array(MonitoringJobDefinitionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_quality_job_definitions_each_item, ListModelQualityJobDefinitionsRequest, ::Iterator(MonitoringJobDefinitionSummary))

    def list_models_pages(input : ListModelsRequest) : ::Iterator(ListModelsResponse)
      Paginators::ListModels.new(self, input)
    end

    define_kwargs_overload(:list_models_pages, ListModelsRequest, ::Iterator(ListModelsResponse))

    def list_models_each_item(input : ListModelsRequest) : ::Iterator(ModelSummary)
      list_models_pages(input).flat_map do |page|
        page.models || ::Array(ModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_models_each_item, ListModelsRequest, ::Iterator(ModelSummary))

    def list_monitoring_alert_history_pages(input : ListMonitoringAlertHistoryRequest) : ::Iterator(ListMonitoringAlertHistoryResponse)
      Paginators::ListMonitoringAlertHistory.new(self, input)
    end

    define_kwargs_overload(:list_monitoring_alert_history_pages, ListMonitoringAlertHistoryRequest, ::Iterator(ListMonitoringAlertHistoryResponse))

    def list_monitoring_alert_history_each_item(input : ListMonitoringAlertHistoryRequest) : ::Iterator(MonitoringAlertHistorySummary)
      list_monitoring_alert_history_pages(input).flat_map do |page|
        page.monitoring_alert_history || ::Array(MonitoringAlertHistorySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_monitoring_alert_history_each_item, ListMonitoringAlertHistoryRequest, ::Iterator(MonitoringAlertHistorySummary))

    def list_monitoring_alerts_pages(input : ListMonitoringAlertsRequest) : ::Iterator(ListMonitoringAlertsResponse)
      Paginators::ListMonitoringAlerts.new(self, input)
    end

    define_kwargs_overload(:list_monitoring_alerts_pages, ListMonitoringAlertsRequest, ::Iterator(ListMonitoringAlertsResponse))

    def list_monitoring_alerts_each_item(input : ListMonitoringAlertsRequest) : ::Iterator(MonitoringAlertSummary)
      list_monitoring_alerts_pages(input).flat_map do |page|
        page.monitoring_alert_summaries || ::Array(MonitoringAlertSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_monitoring_alerts_each_item, ListMonitoringAlertsRequest, ::Iterator(MonitoringAlertSummary))

    def list_monitoring_executions_pages(input : ListMonitoringExecutionsRequest) : ::Iterator(ListMonitoringExecutionsResponse)
      Paginators::ListMonitoringExecutions.new(self, input)
    end

    define_kwargs_overload(:list_monitoring_executions_pages, ListMonitoringExecutionsRequest, ::Iterator(ListMonitoringExecutionsResponse))

    def list_monitoring_executions_each_item(input : ListMonitoringExecutionsRequest) : ::Iterator(MonitoringExecutionSummary)
      list_monitoring_executions_pages(input).flat_map do |page|
        page.monitoring_execution_summaries || ::Array(MonitoringExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_monitoring_executions_each_item, ListMonitoringExecutionsRequest, ::Iterator(MonitoringExecutionSummary))

    def list_monitoring_schedules_pages(input : ListMonitoringSchedulesRequest) : ::Iterator(ListMonitoringSchedulesResponse)
      Paginators::ListMonitoringSchedules.new(self, input)
    end

    define_kwargs_overload(:list_monitoring_schedules_pages, ListMonitoringSchedulesRequest, ::Iterator(ListMonitoringSchedulesResponse))

    def list_monitoring_schedules_each_item(input : ListMonitoringSchedulesRequest) : ::Iterator(MonitoringScheduleSummary)
      list_monitoring_schedules_pages(input).flat_map do |page|
        page.monitoring_schedule_summaries || ::Array(MonitoringScheduleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_monitoring_schedules_each_item, ListMonitoringSchedulesRequest, ::Iterator(MonitoringScheduleSummary))

    def list_notebook_instance_lifecycle_configs_pages(input : ListNotebookInstanceLifecycleConfigsRequest) : ::Iterator(ListNotebookInstanceLifecycleConfigsResponse)
      Paginators::ListNotebookInstanceLifecycleConfigs.new(self, input)
    end

    define_kwargs_overload(:list_notebook_instance_lifecycle_configs_pages, ListNotebookInstanceLifecycleConfigsRequest, ::Iterator(ListNotebookInstanceLifecycleConfigsResponse))

    def list_notebook_instance_lifecycle_configs_each_item(input : ListNotebookInstanceLifecycleConfigsRequest) : ::Iterator(NotebookInstanceLifecycleConfigSummary)
      list_notebook_instance_lifecycle_configs_pages(input).flat_map do |page|
        page.notebook_instance_lifecycle_configs || ::Array(NotebookInstanceLifecycleConfigSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notebook_instance_lifecycle_configs_each_item, ListNotebookInstanceLifecycleConfigsRequest, ::Iterator(NotebookInstanceLifecycleConfigSummary))

    def list_notebook_instances_pages(input : ListNotebookInstancesRequest) : ::Iterator(ListNotebookInstancesResponse)
      Paginators::ListNotebookInstances.new(self, input)
    end

    define_kwargs_overload(:list_notebook_instances_pages, ListNotebookInstancesRequest, ::Iterator(ListNotebookInstancesResponse))

    def list_notebook_instances_each_item(input : ListNotebookInstancesRequest) : ::Iterator(NotebookInstanceSummary)
      list_notebook_instances_pages(input).flat_map do |page|
        page.notebook_instances || ::Array(NotebookInstanceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notebook_instances_each_item, ListNotebookInstancesRequest, ::Iterator(NotebookInstanceSummary))

    def list_optimization_jobs_pages(input : ListOptimizationJobsRequest) : ::Iterator(ListOptimizationJobsResponse)
      Paginators::ListOptimizationJobs.new(self, input)
    end

    define_kwargs_overload(:list_optimization_jobs_pages, ListOptimizationJobsRequest, ::Iterator(ListOptimizationJobsResponse))

    def list_optimization_jobs_each_item(input : ListOptimizationJobsRequest) : ::Iterator(OptimizationJobSummary)
      list_optimization_jobs_pages(input).flat_map do |page|
        page.optimization_job_summaries || ::Array(OptimizationJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_optimization_jobs_each_item, ListOptimizationJobsRequest, ::Iterator(OptimizationJobSummary))

    def list_partner_apps_pages(input : ListPartnerAppsRequest) : ::Iterator(ListPartnerAppsResponse)
      Paginators::ListPartnerApps.new(self, input)
    end

    define_kwargs_overload(:list_partner_apps_pages, ListPartnerAppsRequest, ::Iterator(ListPartnerAppsResponse))

    def list_partner_apps_each_item(input : ListPartnerAppsRequest) : ::Iterator(PartnerAppSummary)
      list_partner_apps_pages(input).flat_map do |page|
        page.summaries || ::Array(PartnerAppSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_partner_apps_each_item, ListPartnerAppsRequest, ::Iterator(PartnerAppSummary))

    def list_pipeline_executions_pages(input : ListPipelineExecutionsRequest) : ::Iterator(ListPipelineExecutionsResponse)
      Paginators::ListPipelineExecutions.new(self, input)
    end

    define_kwargs_overload(:list_pipeline_executions_pages, ListPipelineExecutionsRequest, ::Iterator(ListPipelineExecutionsResponse))

    def list_pipeline_executions_each_item(input : ListPipelineExecutionsRequest) : ::Iterator(PipelineExecutionSummary)
      list_pipeline_executions_pages(input).flat_map do |page|
        page.pipeline_execution_summaries || ::Array(PipelineExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipeline_executions_each_item, ListPipelineExecutionsRequest, ::Iterator(PipelineExecutionSummary))

    def list_pipeline_execution_steps_pages(input : ListPipelineExecutionStepsRequest) : ::Iterator(ListPipelineExecutionStepsResponse)
      Paginators::ListPipelineExecutionSteps.new(self, input)
    end

    define_kwargs_overload(:list_pipeline_execution_steps_pages, ListPipelineExecutionStepsRequest, ::Iterator(ListPipelineExecutionStepsResponse))

    def list_pipeline_execution_steps_each_item(input : ListPipelineExecutionStepsRequest) : ::Iterator(PipelineExecutionStep)
      list_pipeline_execution_steps_pages(input).flat_map do |page|
        page.pipeline_execution_steps || ::Array(PipelineExecutionStep?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipeline_execution_steps_each_item, ListPipelineExecutionStepsRequest, ::Iterator(PipelineExecutionStep))

    def list_pipeline_parameters_for_execution_pages(input : ListPipelineParametersForExecutionRequest) : ::Iterator(ListPipelineParametersForExecutionResponse)
      Paginators::ListPipelineParametersForExecution.new(self, input)
    end

    define_kwargs_overload(:list_pipeline_parameters_for_execution_pages, ListPipelineParametersForExecutionRequest, ::Iterator(ListPipelineParametersForExecutionResponse))

    def list_pipeline_parameters_for_execution_each_item(input : ListPipelineParametersForExecutionRequest) : ::Iterator(Parameter)
      list_pipeline_parameters_for_execution_pages(input).flat_map do |page|
        page.pipeline_parameters || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipeline_parameters_for_execution_each_item, ListPipelineParametersForExecutionRequest, ::Iterator(Parameter))

    def list_pipelines_pages(input : ListPipelinesRequest) : ::Iterator(ListPipelinesResponse)
      Paginators::ListPipelines.new(self, input)
    end

    define_kwargs_overload(:list_pipelines_pages, ListPipelinesRequest, ::Iterator(ListPipelinesResponse))

    def list_pipelines_each_item(input : ListPipelinesRequest) : ::Iterator(PipelineSummary)
      list_pipelines_pages(input).flat_map do |page|
        page.pipeline_summaries || ::Array(PipelineSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipelines_each_item, ListPipelinesRequest, ::Iterator(PipelineSummary))

    def list_pipeline_versions_pages(input : ListPipelineVersionsRequest) : ::Iterator(ListPipelineVersionsResponse)
      Paginators::ListPipelineVersions.new(self, input)
    end

    define_kwargs_overload(:list_pipeline_versions_pages, ListPipelineVersionsRequest, ::Iterator(ListPipelineVersionsResponse))

    def list_pipeline_versions_each_item(input : ListPipelineVersionsRequest) : ::Iterator(PipelineVersionSummary)
      list_pipeline_versions_pages(input).flat_map do |page|
        page.pipeline_version_summaries || ::Array(PipelineVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipeline_versions_each_item, ListPipelineVersionsRequest, ::Iterator(PipelineVersionSummary))

    def list_processing_jobs_pages(input : ListProcessingJobsRequest) : ::Iterator(ListProcessingJobsResponse)
      Paginators::ListProcessingJobs.new(self, input)
    end

    define_kwargs_overload(:list_processing_jobs_pages, ListProcessingJobsRequest, ::Iterator(ListProcessingJobsResponse))

    def list_processing_jobs_each_item(input : ListProcessingJobsRequest) : ::Iterator(ProcessingJobSummary)
      list_processing_jobs_pages(input).flat_map do |page|
        page.processing_job_summaries || ::Array(ProcessingJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_processing_jobs_each_item, ListProcessingJobsRequest, ::Iterator(ProcessingJobSummary))

    def list_projects_pages(input : ListProjectsRequest) : ::Iterator(ListProjectsResponse)
      Paginators::ListProjects.new(self, input)
    end

    define_kwargs_overload(:list_projects_pages, ListProjectsRequest, ::Iterator(ListProjectsResponse))

    def list_projects_each_item(input : ListProjectsRequest) : ::Iterator(ProjectSummary)
      list_projects_pages(input).flat_map do |page|
        page.project_summary_list || ::Array(ProjectSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_projects_each_item, ListProjectsRequest, ::Iterator(ProjectSummary))

    def list_resource_catalogs_pages(input : ListResourceCatalogsRequest) : ::Iterator(ListResourceCatalogsResponse)
      Paginators::ListResourceCatalogs.new(self, input)
    end

    define_kwargs_overload(:list_resource_catalogs_pages, ListResourceCatalogsRequest, ::Iterator(ListResourceCatalogsResponse))

    def list_resource_catalogs_each_item(input : ListResourceCatalogsRequest) : ::Iterator(ResourceCatalog)
      list_resource_catalogs_pages(input).flat_map do |page|
        page.resource_catalogs || ::Array(ResourceCatalog?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_catalogs_each_item, ListResourceCatalogsRequest, ::Iterator(ResourceCatalog))

    def list_spaces_pages(input : ListSpacesRequest) : ::Iterator(ListSpacesResponse)
      Paginators::ListSpaces.new(self, input)
    end

    define_kwargs_overload(:list_spaces_pages, ListSpacesRequest, ::Iterator(ListSpacesResponse))

    def list_spaces_each_item(input : ListSpacesRequest) : ::Iterator(SpaceDetails)
      list_spaces_pages(input).flat_map do |page|
        page.spaces || ::Array(SpaceDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_spaces_each_item, ListSpacesRequest, ::Iterator(SpaceDetails))

    def list_stage_devices_pages(input : ListStageDevicesRequest) : ::Iterator(ListStageDevicesResponse)
      Paginators::ListStageDevices.new(self, input)
    end

    define_kwargs_overload(:list_stage_devices_pages, ListStageDevicesRequest, ::Iterator(ListStageDevicesResponse))

    def list_stage_devices_each_item(input : ListStageDevicesRequest) : ::Iterator(DeviceDeploymentSummary)
      list_stage_devices_pages(input).flat_map do |page|
        page.device_deployment_summaries || ::Array(DeviceDeploymentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stage_devices_each_item, ListStageDevicesRequest, ::Iterator(DeviceDeploymentSummary))

    def list_studio_lifecycle_configs_pages(input : ListStudioLifecycleConfigsRequest) : ::Iterator(ListStudioLifecycleConfigsResponse)
      Paginators::ListStudioLifecycleConfigs.new(self, input)
    end

    define_kwargs_overload(:list_studio_lifecycle_configs_pages, ListStudioLifecycleConfigsRequest, ::Iterator(ListStudioLifecycleConfigsResponse))

    def list_studio_lifecycle_configs_each_item(input : ListStudioLifecycleConfigsRequest) : ::Iterator(StudioLifecycleConfigDetails)
      list_studio_lifecycle_configs_pages(input).flat_map do |page|
        page.studio_lifecycle_configs || ::Array(StudioLifecycleConfigDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_studio_lifecycle_configs_each_item, ListStudioLifecycleConfigsRequest, ::Iterator(StudioLifecycleConfigDetails))

    def list_subscribed_workteams_pages(input : ListSubscribedWorkteamsRequest) : ::Iterator(ListSubscribedWorkteamsResponse)
      Paginators::ListSubscribedWorkteams.new(self, input)
    end

    define_kwargs_overload(:list_subscribed_workteams_pages, ListSubscribedWorkteamsRequest, ::Iterator(ListSubscribedWorkteamsResponse))

    def list_subscribed_workteams_each_item(input : ListSubscribedWorkteamsRequest) : ::Iterator(SubscribedWorkteam)
      list_subscribed_workteams_pages(input).flat_map do |page|
        page.subscribed_workteams || ::Array(SubscribedWorkteam?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscribed_workteams_each_item, ListSubscribedWorkteamsRequest, ::Iterator(SubscribedWorkteam))

    def list_tags_pages(input : ListTagsRequest) : ::Iterator(ListTagsResponse)
      Paginators::ListTags.new(self, input)
    end

    define_kwargs_overload(:list_tags_pages, ListTagsRequest, ::Iterator(ListTagsResponse))

    def list_tags_each_item(input : ListTagsRequest) : ::Iterator(Tag)
      list_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_each_item, ListTagsRequest, ::Iterator(Tag))

    def list_training_jobs_pages(input : ListTrainingJobsRequest) : ::Iterator(ListTrainingJobsResponse)
      Paginators::ListTrainingJobs.new(self, input)
    end

    define_kwargs_overload(:list_training_jobs_pages, ListTrainingJobsRequest, ::Iterator(ListTrainingJobsResponse))

    def list_training_jobs_each_item(input : ListTrainingJobsRequest) : ::Iterator(TrainingJobSummary)
      list_training_jobs_pages(input).flat_map do |page|
        page.training_job_summaries || ::Array(TrainingJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_training_jobs_each_item, ListTrainingJobsRequest, ::Iterator(TrainingJobSummary))

    def list_training_jobs_for_hyper_parameter_tuning_job_pages(input : ListTrainingJobsForHyperParameterTuningJobRequest) : ::Iterator(ListTrainingJobsForHyperParameterTuningJobResponse)
      Paginators::ListTrainingJobsForHyperParameterTuningJob.new(self, input)
    end

    define_kwargs_overload(:list_training_jobs_for_hyper_parameter_tuning_job_pages, ListTrainingJobsForHyperParameterTuningJobRequest, ::Iterator(ListTrainingJobsForHyperParameterTuningJobResponse))

    def list_training_jobs_for_hyper_parameter_tuning_job_each_item(input : ListTrainingJobsForHyperParameterTuningJobRequest) : ::Iterator(HyperParameterTrainingJobSummary)
      list_training_jobs_for_hyper_parameter_tuning_job_pages(input).flat_map do |page|
        page.training_job_summaries || ::Array(HyperParameterTrainingJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_training_jobs_for_hyper_parameter_tuning_job_each_item, ListTrainingJobsForHyperParameterTuningJobRequest, ::Iterator(HyperParameterTrainingJobSummary))

    def list_training_plans_pages(input : ListTrainingPlansRequest) : ::Iterator(ListTrainingPlansResponse)
      Paginators::ListTrainingPlans.new(self, input)
    end

    define_kwargs_overload(:list_training_plans_pages, ListTrainingPlansRequest, ::Iterator(ListTrainingPlansResponse))

    def list_training_plans_each_item(input : ListTrainingPlansRequest) : ::Iterator(TrainingPlanSummary)
      list_training_plans_pages(input).flat_map do |page|
        page.training_plan_summaries || ::Array(TrainingPlanSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_training_plans_each_item, ListTrainingPlansRequest, ::Iterator(TrainingPlanSummary))

    def list_training_sessions_pages(input : ListTrainingSessionsRequest) : ::Iterator(ListTrainingSessionsResponse)
      Paginators::ListTrainingSessions.new(self, input)
    end

    define_kwargs_overload(:list_training_sessions_pages, ListTrainingSessionsRequest, ::Iterator(ListTrainingSessionsResponse))

    def list_training_sessions_each_item(input : ListTrainingSessionsRequest) : ::Iterator(TrainingSessionSummary)
      list_training_sessions_pages(input).flat_map do |page|
        page.training_session_summaries || ::Array(TrainingSessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_training_sessions_each_item, ListTrainingSessionsRequest, ::Iterator(TrainingSessionSummary))

    def list_transform_jobs_pages(input : ListTransformJobsRequest) : ::Iterator(ListTransformJobsResponse)
      Paginators::ListTransformJobs.new(self, input)
    end

    define_kwargs_overload(:list_transform_jobs_pages, ListTransformJobsRequest, ::Iterator(ListTransformJobsResponse))

    def list_transform_jobs_each_item(input : ListTransformJobsRequest) : ::Iterator(TransformJobSummary)
      list_transform_jobs_pages(input).flat_map do |page|
        page.transform_job_summaries || ::Array(TransformJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_transform_jobs_each_item, ListTransformJobsRequest, ::Iterator(TransformJobSummary))

    def list_trial_components_pages(input : ListTrialComponentsRequest) : ::Iterator(ListTrialComponentsResponse)
      Paginators::ListTrialComponents.new(self, input)
    end

    define_kwargs_overload(:list_trial_components_pages, ListTrialComponentsRequest, ::Iterator(ListTrialComponentsResponse))

    def list_trial_components_each_item(input : ListTrialComponentsRequest) : ::Iterator(TrialComponentSummary)
      list_trial_components_pages(input).flat_map do |page|
        page.trial_component_summaries || ::Array(TrialComponentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trial_components_each_item, ListTrialComponentsRequest, ::Iterator(TrialComponentSummary))

    def list_trials_pages(input : ListTrialsRequest) : ::Iterator(ListTrialsResponse)
      Paginators::ListTrials.new(self, input)
    end

    define_kwargs_overload(:list_trials_pages, ListTrialsRequest, ::Iterator(ListTrialsResponse))

    def list_trials_each_item(input : ListTrialsRequest) : ::Iterator(TrialSummary)
      list_trials_pages(input).flat_map do |page|
        page.trial_summaries || ::Array(TrialSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trials_each_item, ListTrialsRequest, ::Iterator(TrialSummary))

    def list_ultra_servers_by_reserved_capacity_pages(input : ListUltraServersByReservedCapacityRequest) : ::Iterator(ListUltraServersByReservedCapacityResponse)
      Paginators::ListUltraServersByReservedCapacity.new(self, input)
    end

    define_kwargs_overload(:list_ultra_servers_by_reserved_capacity_pages, ListUltraServersByReservedCapacityRequest, ::Iterator(ListUltraServersByReservedCapacityResponse))

    def list_ultra_servers_by_reserved_capacity_each_item(input : ListUltraServersByReservedCapacityRequest) : ::Iterator(UltraServer)
      list_ultra_servers_by_reserved_capacity_pages(input).flat_map do |page|
        page.ultra_servers || ::Array(UltraServer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ultra_servers_by_reserved_capacity_each_item, ListUltraServersByReservedCapacityRequest, ::Iterator(UltraServer))

    def list_user_profiles_pages(input : ListUserProfilesRequest) : ::Iterator(ListUserProfilesResponse)
      Paginators::ListUserProfiles.new(self, input)
    end

    define_kwargs_overload(:list_user_profiles_pages, ListUserProfilesRequest, ::Iterator(ListUserProfilesResponse))

    def list_user_profiles_each_item(input : ListUserProfilesRequest) : ::Iterator(UserProfileDetails)
      list_user_profiles_pages(input).flat_map do |page|
        page.user_profiles || ::Array(UserProfileDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_profiles_each_item, ListUserProfilesRequest, ::Iterator(UserProfileDetails))

    def list_workforces_pages(input : ListWorkforcesRequest) : ::Iterator(ListWorkforcesResponse)
      Paginators::ListWorkforces.new(self, input)
    end

    define_kwargs_overload(:list_workforces_pages, ListWorkforcesRequest, ::Iterator(ListWorkforcesResponse))

    def list_workforces_each_item(input : ListWorkforcesRequest) : ::Iterator(Workforce)
      list_workforces_pages(input).flat_map do |page|
        page.workforces || ::Array(Workforce?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workforces_each_item, ListWorkforcesRequest, ::Iterator(Workforce))

    def list_workteams_pages(input : ListWorkteamsRequest) : ::Iterator(ListWorkteamsResponse)
      Paginators::ListWorkteams.new(self, input)
    end

    define_kwargs_overload(:list_workteams_pages, ListWorkteamsRequest, ::Iterator(ListWorkteamsResponse))

    def list_workteams_each_item(input : ListWorkteamsRequest) : ::Iterator(Workteam)
      list_workteams_pages(input).flat_map do |page|
        page.workteams || ::Array(Workteam?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workteams_each_item, ListWorkteamsRequest, ::Iterator(Workteam))

    def query_lineage_pages(input : QueryLineageRequest) : ::Iterator(QueryLineageResponse)
      Paginators::QueryLineage.new(self, input)
    end

    define_kwargs_overload(:query_lineage_pages, QueryLineageRequest, ::Iterator(QueryLineageResponse))

    def search_pages(input : SearchRequest) : ::Iterator(SearchResponse)
      Paginators::Search.new(self, input)
    end

    define_kwargs_overload(:search_pages, SearchRequest, ::Iterator(SearchResponse))

    def search_each_item(input : SearchRequest) : ::Iterator(SearchRecord)
      search_pages(input).flat_map do |page|
        page.results || ::Array(SearchRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_each_item, SearchRequest, ::Iterator(SearchRecord))

    def wait_until_endpoint_deleted(input : DescribeEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "EndpointDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DescribeEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.endpoint_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_endpoint_deleted, DescribeEndpointRequest, ::Nil)

    def wait_until_endpoint_in_service(input : DescribeEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "EndpointInService",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : DescribeEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.endpoint_status).try { |__v| __v.to_s == "InService" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.endpoint_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationException"))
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
      end.as(DescribeEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_endpoint_in_service, DescribeEndpointRequest, DescribeEndpointResponse)

    def wait_until_image_created(input : DescribeImageRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeImageResponse
      AWS::Waiters.poll(
        waiter_name: "ImageCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : DescribeImageResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_image(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_status).try { |__v| __v.to_s == "CREATED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationException"))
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
      end.as(DescribeImageResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_image_created, DescribeImageRequest, DescribeImageResponse)

    def wait_until_image_deleted(input : DescribeImageRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ImageDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : DescribeImageResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_image(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFound"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationException"))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_image_deleted, DescribeImageRequest, ::Nil)

    def wait_until_image_updated(input : DescribeImageRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeImageResponse
      AWS::Waiters.poll(
        waiter_name: "ImageUpdated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : DescribeImageResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_image(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_status).try { |__v| __v.to_s == "CREATED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_status).try { |__v| __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationException"))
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
      end.as(DescribeImageResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_image_updated, DescribeImageRequest, DescribeImageResponse)

    def wait_until_image_version_created(input : DescribeImageVersionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeImageVersionResponse
      AWS::Waiters.poll(
        waiter_name: "ImageVersionCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : DescribeImageVersionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_image_version(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_version_status).try { |__v| __v.to_s == "CREATED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_version_status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationException"))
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
      end.as(DescribeImageVersionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_image_version_created, DescribeImageVersionRequest, DescribeImageVersionResponse)

    def wait_until_image_version_deleted(input : DescribeImageVersionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ImageVersionDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : DescribeImageVersionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_image_version(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFound"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.image_version_status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationException"))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_image_version_deleted, DescribeImageVersionRequest, ::Nil)

    def wait_until_notebook_instance_deleted(input : DescribeNotebookInstanceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "NotebookInstanceDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DescribeNotebookInstanceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_notebook_instance(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.notebook_instance_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_notebook_instance_deleted, DescribeNotebookInstanceRequest, ::Nil)

    def wait_until_notebook_instance_in_service(input : DescribeNotebookInstanceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeNotebookInstanceResponse
      AWS::Waiters.poll(
        waiter_name: "NotebookInstanceInService",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DescribeNotebookInstanceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_notebook_instance(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.notebook_instance_status).try { |__v| __v.to_s == "InService" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.notebook_instance_status).try { |__v| __v.to_s == "Failed" }))))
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
      end.as(DescribeNotebookInstanceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_notebook_instance_in_service, DescribeNotebookInstanceRequest, DescribeNotebookInstanceResponse)

    def wait_until_notebook_instance_stopped(input : DescribeNotebookInstanceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeNotebookInstanceResponse
      AWS::Waiters.poll(
        waiter_name: "NotebookInstanceStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DescribeNotebookInstanceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_notebook_instance(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.notebook_instance_status).try { |__v| __v.to_s == "Stopped" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.notebook_instance_status).try { |__v| __v.to_s == "Failed" }))))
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
      end.as(DescribeNotebookInstanceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_notebook_instance_stopped, DescribeNotebookInstanceRequest, DescribeNotebookInstanceResponse)

    def wait_until_processing_job_completed_or_stopped(input : DescribeProcessingJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeProcessingJobResponse
      AWS::Waiters.poll(
        waiter_name: "ProcessingJobCompletedOrStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : DescribeProcessingJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_processing_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.processing_job_status).try { |__v| __v.to_s == "Completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.processing_job_status).try { |__v| __v.to_s == "Stopped" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.processing_job_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationException"))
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
      end.as(DescribeProcessingJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_processing_job_completed_or_stopped, DescribeProcessingJobRequest, DescribeProcessingJobResponse)

    def wait_until_training_job_completed_or_stopped(input : DescribeTrainingJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeTrainingJobResponse
      AWS::Waiters.poll(
        waiter_name: "TrainingJobCompletedOrStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 120.seconds,
        max_delay: 21600.seconds,
      ) do
        __output : DescribeTrainingJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_training_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.training_job_status).try { |__v| __v.to_s == "Completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.training_job_status).try { |__v| __v.to_s == "Stopped" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.training_job_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationException"))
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
      end.as(DescribeTrainingJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_training_job_completed_or_stopped, DescribeTrainingJobRequest, DescribeTrainingJobResponse)

    def wait_until_transform_job_completed_or_stopped(input : DescribeTransformJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeTransformJobResponse
      AWS::Waiters.poll(
        waiter_name: "TransformJobCompletedOrStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : DescribeTransformJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_transform_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.transform_job_status).try { |__v| __v.to_s == "Completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.transform_job_status).try { |__v| __v.to_s == "Stopped" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.transform_job_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationException"))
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
      end.as(DescribeTransformJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_transform_job_completed_or_stopped, DescribeTransformJobRequest, DescribeTransformJobResponse)
    OPERATIONS = {
      {name: :add_association, input: AddAssociationRequest, output: AddAssociationResponse, kind: :request},
      {name: :add_candidate, input: AddCandidateRequest, output: AddCandidateResponse, kind: :request},
      {name: :add_inference_gateway, input: AddInferenceGatewayRequest, output: AddInferenceGatewayResponse, kind: :request},
      {name: :add_tags, input: AddTagsRequest, output: AddTagsResponse, kind: :request},
      {name: :associate_trial_component, input: AssociateTrialComponentRequest, output: AssociateTrialComponentResponse, kind: :request},
      {name: :attach_cluster_node_network_interface, input: AttachClusterNodeNetworkInterfaceRequest, output: AttachClusterNodeNetworkInterfaceResponse, kind: :request},
      {name: :attach_cluster_node_volume, input: AttachClusterNodeVolumeRequest, output: AttachClusterNodeVolumeResponse, kind: :request},
      {name: :batch_add_cluster_nodes, input: BatchAddClusterNodesRequest, output: BatchAddClusterNodesResponse, kind: :request},
      {name: :batch_delete_cluster_nodes, input: BatchDeleteClusterNodesRequest, output: BatchDeleteClusterNodesResponse, kind: :request},
      {name: :batch_describe_model_package, input: BatchDescribeModelPackageRequest, output: BatchDescribeModelPackageResponse, kind: :request},
      {name: :batch_reboot_cluster_nodes, input: BatchRebootClusterNodesRequest, output: BatchRebootClusterNodesResponse, kind: :request},
      {name: :batch_replace_cluster_nodes, input: BatchReplaceClusterNodesRequest, output: BatchReplaceClusterNodesResponse, kind: :request},
      {name: :create_action, input: CreateActionRequest, output: CreateActionResponse, kind: :request},
      {name: :create_ai_benchmark_job, input: CreateAIBenchmarkJobRequest, output: CreateAIBenchmarkJobResponse, kind: :request},
      {name: :create_ai_recommendation_job, input: CreateAIRecommendationJobRequest, output: CreateAIRecommendationJobResponse, kind: :request},
      {name: :create_ai_workload_config, input: CreateAIWorkloadConfigRequest, output: CreateAIWorkloadConfigResponse, kind: :request},
      {name: :create_algorithm, input: CreateAlgorithmRequest, output: CreateAlgorithmResponse, kind: :request},
      {name: :create_app, input: CreateAppRequest, output: CreateAppResponse, kind: :request},
      {name: :create_app_image_config, input: CreateAppImageConfigRequest, output: CreateAppImageConfigResponse, kind: :request},
      {name: :create_artifact, input: CreateArtifactRequest, output: CreateArtifactResponse, kind: :request},
      {name: :create_auto_ml_job, input: CreateAutoMLJobRequest, output: CreateAutoMLJobResponse, kind: :request},
      {name: :create_auto_ml_job_v2, input: CreateAutoMLJobV2Request, output: CreateAutoMLJobV2Response, kind: :request},
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :create_cluster_extension, input: CreateClusterExtensionRequest, output: CreateClusterExtensionResponse, kind: :request},
      {name: :create_cluster_scheduler_config, input: CreateClusterSchedulerConfigRequest, output: CreateClusterSchedulerConfigResponse, kind: :request},
      {name: :create_code_repository, input: CreateCodeRepositoryRequest, output: CreateCodeRepositoryResponse, kind: :request},
      {name: :create_compilation_job, input: CreateCompilationJobRequest, output: CreateCompilationJobResponse, kind: :request},
      {name: :create_compute_quota, input: CreateComputeQuotaRequest, output: CreateComputeQuotaResponse, kind: :request},
      {name: :create_context, input: CreateContextRequest, output: CreateContextResponse, kind: :request},
      {name: :create_data_quality_job_definition, input: CreateDataQualityJobDefinitionRequest, output: CreateDataQualityJobDefinitionResponse, kind: :request},
      {name: :create_device_fleet, input: CreateDeviceFleetRequest, output: Nil, kind: :request},
      {name: :create_domain, input: CreateDomainRequest, output: CreateDomainResponse, kind: :request},
      {name: :create_edge_deployment_plan, input: CreateEdgeDeploymentPlanRequest, output: CreateEdgeDeploymentPlanResponse, kind: :request},
      {name: :create_edge_deployment_stage, input: CreateEdgeDeploymentStageRequest, output: Nil, kind: :request},
      {name: :create_edge_packaging_job, input: CreateEdgePackagingJobRequest, output: Nil, kind: :request},
      {name: :create_endpoint, input: CreateEndpointRequest, output: CreateEndpointResponse, kind: :request},
      {name: :create_endpoint_config, input: CreateEndpointConfigRequest, output: CreateEndpointConfigResponse, kind: :request},
      {name: :create_experiment, input: CreateExperimentRequest, output: CreateExperimentResponse, kind: :request},
      {name: :create_feature_group, input: CreateFeatureGroupRequest, output: CreateFeatureGroupResponse, kind: :request},
      {name: :create_flow_definition, input: CreateFlowDefinitionRequest, output: CreateFlowDefinitionResponse, kind: :request},
      {name: :create_global_inference_gateway, input: CreateGlobalInferenceGatewayRequest, output: CreateGlobalInferenceGatewayResponse, kind: :request},
      {name: :create_hub, input: CreateHubRequest, output: CreateHubResponse, kind: :request},
      {name: :create_hub_content_presigned_urls, input: CreateHubContentPresignedUrlsRequest, output: CreateHubContentPresignedUrlsResponse, kind: :request},
      {name: :create_hub_content_reference, input: CreateHubContentReferenceRequest, output: CreateHubContentReferenceResponse, kind: :request},
      {name: :create_human_task_ui, input: CreateHumanTaskUiRequest, output: CreateHumanTaskUiResponse, kind: :request},
      {name: :create_hyper_parameter_tuning_job, input: CreateHyperParameterTuningJobRequest, output: CreateHyperParameterTuningJobResponse, kind: :request},
      {name: :create_image, input: CreateImageRequest, output: CreateImageResponse, kind: :request},
      {name: :create_image_version, input: CreateImageVersionRequest, output: CreateImageVersionResponse, kind: :request},
      {name: :create_inference_component, input: CreateInferenceComponentRequest, output: CreateInferenceComponentResponse, kind: :request},
      {name: :create_inference_experiment, input: CreateInferenceExperimentRequest, output: CreateInferenceExperimentResponse, kind: :request},
      {name: :create_inference_recommendations_job, input: CreateInferenceRecommendationsJobRequest, output: CreateInferenceRecommendationsJobResponse, kind: :request},
      {name: :create_inference_router, input: CreateInferenceRouterRequest, output: CreateInferenceRouterResponse, kind: :request},
      {name: :create_job, input: CreateJobRequest, output: CreateJobResponse, kind: :request},
      {name: :create_labeling_job, input: CreateLabelingJobRequest, output: CreateLabelingJobResponse, kind: :request},
      {name: :create_leaderboard, input: CreateLeaderboardRequest, output: CreateLeaderboardResponse, kind: :request},
      {name: :create_mlflow_app, input: CreateMlflowAppRequest, output: CreateMlflowAppResponse, kind: :request},
      {name: :create_mlflow_tracking_server, input: CreateMlflowTrackingServerRequest, output: CreateMlflowTrackingServerResponse, kind: :request},
      {name: :create_model, input: CreateModelRequest, output: CreateModelResponse, kind: :request},
      {name: :create_model_bias_job_definition, input: CreateModelBiasJobDefinitionRequest, output: CreateModelBiasJobDefinitionResponse, kind: :request},
      {name: :create_model_card, input: CreateModelCardRequest, output: CreateModelCardResponse, kind: :request},
      {name: :create_model_card_export_job, input: CreateModelCardExportJobRequest, output: CreateModelCardExportJobResponse, kind: :request},
      {name: :create_model_explainability_job_definition, input: CreateModelExplainabilityJobDefinitionRequest, output: CreateModelExplainabilityJobDefinitionResponse, kind: :request},
      {name: :create_model_monitor_config, input: CreateModelMonitorConfigRequest, output: CreateModelMonitorConfigResponse, kind: :request},
      {name: :create_model_package, input: CreateModelPackageRequest, output: CreateModelPackageResponse, kind: :request},
      {name: :create_model_package_group, input: CreateModelPackageGroupRequest, output: CreateModelPackageGroupResponse, kind: :request},
      {name: :create_model_quality_job_definition, input: CreateModelQualityJobDefinitionRequest, output: CreateModelQualityJobDefinitionResponse, kind: :request},
      {name: :create_monitoring_schedule, input: CreateMonitoringScheduleRequest, output: CreateMonitoringScheduleResponse, kind: :request},
      {name: :create_notebook_instance, input: CreateNotebookInstanceRequest, output: CreateNotebookInstanceResponse, kind: :request},
      {name: :create_notebook_instance_lifecycle_config, input: CreateNotebookInstanceLifecycleConfigRequest, output: CreateNotebookInstanceLifecycleConfigResponse, kind: :request},
      {name: :create_optimization_job, input: CreateOptimizationJobRequest, output: CreateOptimizationJobResponse, kind: :request},
      {name: :create_partner_app, input: CreatePartnerAppRequest, output: CreatePartnerAppResponse, kind: :request},
      {name: :create_partner_app_presigned_url, input: CreatePartnerAppPresignedUrlRequest, output: CreatePartnerAppPresignedUrlResponse, kind: :request},
      {name: :create_pipeline, input: CreatePipelineRequest, output: CreatePipelineResponse, kind: :request},
      {name: :create_presigned_domain_url, input: CreatePresignedDomainUrlRequest, output: CreatePresignedDomainUrlResponse, kind: :request},
      {name: :create_presigned_mlflow_app_url, input: CreatePresignedMlflowAppUrlRequest, output: CreatePresignedMlflowAppUrlResponse, kind: :request},
      {name: :create_presigned_mlflow_tracking_server_url, input: CreatePresignedMlflowTrackingServerUrlRequest, output: CreatePresignedMlflowTrackingServerUrlResponse, kind: :request},
      {name: :create_presigned_notebook_instance_url, input: CreatePresignedNotebookInstanceUrlRequest, output: CreatePresignedNotebookInstanceUrlResponse, kind: :request},
      {name: :create_processing_job, input: CreateProcessingJobRequest, output: CreateProcessingJobResponse, kind: :request},
      {name: :create_project, input: CreateProjectRequest, output: CreateProjectResponse, kind: :request},
      {name: :create_space, input: CreateSpaceRequest, output: CreateSpaceResponse, kind: :request},
      {name: :create_studio_lifecycle_config, input: CreateStudioLifecycleConfigRequest, output: CreateStudioLifecycleConfigResponse, kind: :request},
      {name: :create_training_job, input: CreateTrainingJobRequest, output: CreateTrainingJobResponse, kind: :request},
      {name: :create_training_plan, input: CreateTrainingPlanRequest, output: CreateTrainingPlanResponse, kind: :request},
      {name: :create_training_session, input: CreateTrainingSessionRequest, output: CreateTrainingSessionResponse, kind: :request},
      {name: :create_transform_job, input: CreateTransformJobRequest, output: CreateTransformJobResponse, kind: :request},
      {name: :create_trial, input: CreateTrialRequest, output: CreateTrialResponse, kind: :request},
      {name: :create_trial_component, input: CreateTrialComponentRequest, output: CreateTrialComponentResponse, kind: :request},
      {name: :create_user_profile, input: CreateUserProfileRequest, output: CreateUserProfileResponse, kind: :request},
      {name: :create_workforce, input: CreateWorkforceRequest, output: CreateWorkforceResponse, kind: :request},
      {name: :create_workteam, input: CreateWorkteamRequest, output: CreateWorkteamResponse, kind: :request},
      {name: :delete_action, input: DeleteActionRequest, output: DeleteActionResponse, kind: :request},
      {name: :delete_ai_benchmark_job, input: DeleteAIBenchmarkJobRequest, output: DeleteAIBenchmarkJobResponse, kind: :request},
      {name: :delete_ai_recommendation_job, input: DeleteAIRecommendationJobRequest, output: DeleteAIRecommendationJobResponse, kind: :request},
      {name: :delete_ai_workload_config, input: DeleteAIWorkloadConfigRequest, output: DeleteAIWorkloadConfigResponse, kind: :request},
      {name: :delete_algorithm, input: DeleteAlgorithmRequest, output: Nil, kind: :request},
      {name: :delete_app, input: DeleteAppRequest, output: Nil, kind: :request},
      {name: :delete_app_image_config, input: DeleteAppImageConfigRequest, output: Nil, kind: :request},
      {name: :delete_artifact, input: DeleteArtifactRequest, output: DeleteArtifactResponse, kind: :request},
      {name: :delete_association, input: DeleteAssociationRequest, output: DeleteAssociationResponse, kind: :request},
      {name: :delete_candidate, input: DeleteCandidateRequest, output: DeleteCandidateResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :delete_cluster_extension, input: DeleteClusterExtensionRequest, output: DeleteClusterExtensionResponse, kind: :request},
      {name: :delete_cluster_scheduler_config, input: DeleteClusterSchedulerConfigRequest, output: Nil, kind: :request},
      {name: :delete_code_repository, input: DeleteCodeRepositoryRequest, output: Nil, kind: :request},
      {name: :delete_compilation_job, input: DeleteCompilationJobRequest, output: Nil, kind: :request},
      {name: :delete_compute_quota, input: DeleteComputeQuotaRequest, output: Nil, kind: :request},
      {name: :delete_context, input: DeleteContextRequest, output: DeleteContextResponse, kind: :request},
      {name: :delete_data_quality_job_definition, input: DeleteDataQualityJobDefinitionRequest, output: Nil, kind: :request},
      {name: :delete_device_fleet, input: DeleteDeviceFleetRequest, output: Nil, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: Nil, kind: :request},
      {name: :delete_edge_deployment_plan, input: DeleteEdgeDeploymentPlanRequest, output: Nil, kind: :request},
      {name: :delete_edge_deployment_stage, input: DeleteEdgeDeploymentStageRequest, output: Nil, kind: :request},
      {name: :delete_endpoint, input: DeleteEndpointRequest, output: Nil, kind: :request},
      {name: :delete_endpoint_config, input: DeleteEndpointConfigRequest, output: Nil, kind: :request},
      {name: :delete_endpoint_policy, input: DeleteEndpointPolicyRequest, output: DeleteEndpointPolicyResponse, kind: :request},
      {name: :delete_experiment, input: DeleteExperimentRequest, output: DeleteExperimentResponse, kind: :request},
      {name: :delete_feature_group, input: DeleteFeatureGroupRequest, output: Nil, kind: :request},
      {name: :delete_flow_definition, input: DeleteFlowDefinitionRequest, output: DeleteFlowDefinitionResponse, kind: :request},
      {name: :delete_global_inference_gateway, input: DeleteGlobalInferenceGatewayRequest, output: DeleteGlobalInferenceGatewayResponse, kind: :request},
      {name: :delete_hub, input: DeleteHubRequest, output: Nil, kind: :request},
      {name: :delete_hub_content, input: DeleteHubContentRequest, output: Nil, kind: :request},
      {name: :delete_hub_content_reference, input: DeleteHubContentReferenceRequest, output: Nil, kind: :request},
      {name: :delete_human_task_ui, input: DeleteHumanTaskUiRequest, output: DeleteHumanTaskUiResponse, kind: :request},
      {name: :delete_hyper_parameter_tuning_job, input: DeleteHyperParameterTuningJobRequest, output: Nil, kind: :request},
      {name: :delete_image, input: DeleteImageRequest, output: DeleteImageResponse, kind: :request},
      {name: :delete_image_version, input: DeleteImageVersionRequest, output: DeleteImageVersionResponse, kind: :request},
      {name: :delete_inference_component, input: DeleteInferenceComponentRequest, output: Nil, kind: :request},
      {name: :delete_inference_experiment, input: DeleteInferenceExperimentRequest, output: DeleteInferenceExperimentResponse, kind: :request},
      {name: :delete_inference_router, input: DeleteInferenceRouterRequest, output: Nil, kind: :request},
      {name: :delete_job, input: DeleteJobRequest, output: DeleteJobResponse, kind: :request},
      {name: :delete_leaderboard, input: DeleteLeaderboardRequest, output: DeleteLeaderboardResponse, kind: :request},
      {name: :delete_mlflow_app, input: DeleteMlflowAppRequest, output: DeleteMlflowAppResponse, kind: :request},
      {name: :delete_mlflow_tracking_server, input: DeleteMlflowTrackingServerRequest, output: DeleteMlflowTrackingServerResponse, kind: :request},
      {name: :delete_model, input: DeleteModelRequest, output: Nil, kind: :request},
      {name: :delete_model_bias_job_definition, input: DeleteModelBiasJobDefinitionRequest, output: Nil, kind: :request},
      {name: :delete_model_card, input: DeleteModelCardRequest, output: Nil, kind: :request},
      {name: :delete_model_explainability_job_definition, input: DeleteModelExplainabilityJobDefinitionRequest, output: Nil, kind: :request},
      {name: :delete_model_monitor_config, input: DeleteModelMonitorConfigRequest, output: DeleteModelMonitorConfigResponse, kind: :request},
      {name: :delete_model_package, input: DeleteModelPackageRequest, output: Nil, kind: :request},
      {name: :delete_model_package_group, input: DeleteModelPackageGroupRequest, output: Nil, kind: :request},
      {name: :delete_model_package_group_policy, input: DeleteModelPackageGroupPolicyRequest, output: Nil, kind: :request},
      {name: :delete_model_quality_job_definition, input: DeleteModelQualityJobDefinitionRequest, output: Nil, kind: :request},
      {name: :delete_monitoring_schedule, input: DeleteMonitoringScheduleRequest, output: Nil, kind: :request},
      {name: :delete_notebook_instance, input: DeleteNotebookInstanceRequest, output: Nil, kind: :request},
      {name: :delete_notebook_instance_lifecycle_config, input: DeleteNotebookInstanceLifecycleConfigRequest, output: Nil, kind: :request},
      {name: :delete_optimization_job, input: DeleteOptimizationJobRequest, output: Nil, kind: :request},
      {name: :delete_partner_app, input: DeletePartnerAppRequest, output: DeletePartnerAppResponse, kind: :request},
      {name: :delete_pipeline, input: DeletePipelineRequest, output: DeletePipelineResponse, kind: :request},
      {name: :delete_processing_job, input: DeleteProcessingJobRequest, output: Nil, kind: :request},
      {name: :delete_project, input: DeleteProjectRequest, output: Nil, kind: :request},
      {name: :delete_space, input: DeleteSpaceRequest, output: Nil, kind: :request},
      {name: :delete_studio_lifecycle_config, input: DeleteStudioLifecycleConfigRequest, output: Nil, kind: :request},
      {name: :delete_tags, input: DeleteTagsRequest, output: DeleteTagsResponse, kind: :request},
      {name: :delete_training_job, input: DeleteTrainingJobRequest, output: Nil, kind: :request},
      {name: :delete_training_session, input: DeleteTrainingSessionRequest, output: DeleteTrainingSessionResponse, kind: :request},
      {name: :delete_trial, input: DeleteTrialRequest, output: DeleteTrialResponse, kind: :request},
      {name: :delete_trial_component, input: DeleteTrialComponentRequest, output: DeleteTrialComponentResponse, kind: :request},
      {name: :delete_user_profile, input: DeleteUserProfileRequest, output: Nil, kind: :request},
      {name: :delete_workforce, input: DeleteWorkforceRequest, output: DeleteWorkforceResponse, kind: :request},
      {name: :delete_workteam, input: DeleteWorkteamRequest, output: DeleteWorkteamResponse, kind: :request},
      {name: :deregister_devices, input: DeregisterDevicesRequest, output: Nil, kind: :request},
      {name: :describe_action, input: DescribeActionRequest, output: DescribeActionResponse, kind: :request},
      {name: :describe_ai_benchmark_job, input: DescribeAIBenchmarkJobRequest, output: DescribeAIBenchmarkJobResponse, kind: :request},
      {name: :describe_ai_recommendation_job, input: DescribeAIRecommendationJobRequest, output: DescribeAIRecommendationJobResponse, kind: :request},
      {name: :describe_ai_workload_config, input: DescribeAIWorkloadConfigRequest, output: DescribeAIWorkloadConfigResponse, kind: :request},
      {name: :describe_algorithm, input: DescribeAlgorithmRequest, output: DescribeAlgorithmResponse, kind: :request},
      {name: :describe_app, input: DescribeAppRequest, output: DescribeAppResponse, kind: :request},
      {name: :describe_app_image_config, input: DescribeAppImageConfigRequest, output: DescribeAppImageConfigResponse, kind: :request},
      {name: :describe_artifact, input: DescribeArtifactRequest, output: DescribeArtifactResponse, kind: :request},
      {name: :describe_auto_ml_job, input: DescribeAutoMLJobRequest, output: DescribeAutoMLJobResponse, kind: :request},
      {name: :describe_auto_ml_job_v2, input: DescribeAutoMLJobV2Request, output: DescribeAutoMLJobV2Response, kind: :request},
      {name: :describe_capacity_reservation, input: DescribeCapacityReservationRequest, output: DescribeCapacityReservationResponse, kind: :request},
      {name: :describe_cluster, input: DescribeClusterRequest, output: DescribeClusterResponse, kind: :request},
      {name: :describe_cluster_event, input: DescribeClusterEventRequest, output: DescribeClusterEventResponse, kind: :request},
      {name: :describe_cluster_extension, input: DescribeClusterExtensionRequest, output: DescribeClusterExtensionResponse, kind: :request},
      {name: :describe_cluster_node, input: DescribeClusterNodeRequest, output: DescribeClusterNodeResponse, kind: :request},
      {name: :describe_cluster_operation, input: DescribeClusterOperationRequest, output: DescribeClusterOperationResponse, kind: :request},
      {name: :describe_cluster_scheduler_config, input: DescribeClusterSchedulerConfigRequest, output: DescribeClusterSchedulerConfigResponse, kind: :request},
      {name: :describe_code_repository, input: DescribeCodeRepositoryRequest, output: DescribeCodeRepositoryResponse, kind: :request},
      {name: :describe_compilation_job, input: DescribeCompilationJobRequest, output: DescribeCompilationJobResponse, kind: :request},
      {name: :describe_compute_quota, input: DescribeComputeQuotaRequest, output: DescribeComputeQuotaResponse, kind: :request},
      {name: :describe_context, input: DescribeContextRequest, output: DescribeContextResponse, kind: :request},
      {name: :describe_data_quality_job_definition, input: DescribeDataQualityJobDefinitionRequest, output: DescribeDataQualityJobDefinitionResponse, kind: :request},
      {name: :describe_device, input: DescribeDeviceRequest, output: DescribeDeviceResponse, kind: :request},
      {name: :describe_device_fleet, input: DescribeDeviceFleetRequest, output: DescribeDeviceFleetResponse, kind: :request},
      {name: :describe_domain, input: DescribeDomainRequest, output: DescribeDomainResponse, kind: :request},
      {name: :describe_edge_deployment_plan, input: DescribeEdgeDeploymentPlanRequest, output: DescribeEdgeDeploymentPlanResponse, kind: :request},
      {name: :describe_edge_packaging_job, input: DescribeEdgePackagingJobRequest, output: DescribeEdgePackagingJobResponse, kind: :request},
      {name: :describe_endpoint, input: DescribeEndpointRequest, output: DescribeEndpointResponse, kind: :request},
      {name: :describe_endpoint_config, input: DescribeEndpointConfigRequest, output: DescribeEndpointConfigResponse, kind: :request},
      {name: :describe_experiment, input: DescribeExperimentRequest, output: DescribeExperimentResponse, kind: :request},
      {name: :describe_feature_group, input: DescribeFeatureGroupRequest, output: DescribeFeatureGroupResponse, kind: :request},
      {name: :describe_feature_metadata, input: DescribeFeatureMetadataRequest, output: DescribeFeatureMetadataResponse, kind: :request},
      {name: :describe_flow_definition, input: DescribeFlowDefinitionRequest, output: DescribeFlowDefinitionResponse, kind: :request},
      {name: :describe_global_inference_gateway, input: DescribeGlobalInferenceGatewayRequest, output: DescribeGlobalInferenceGatewayResponse, kind: :request},
      {name: :describe_hub, input: DescribeHubRequest, output: DescribeHubResponse, kind: :request},
      {name: :describe_hub_content, input: DescribeHubContentRequest, output: DescribeHubContentResponse, kind: :request},
      {name: :describe_human_task_ui, input: DescribeHumanTaskUiRequest, output: DescribeHumanTaskUiResponse, kind: :request},
      {name: :describe_hyper_parameter_tuning_job, input: DescribeHyperParameterTuningJobRequest, output: DescribeHyperParameterTuningJobResponse, kind: :request},
      {name: :describe_image, input: DescribeImageRequest, output: DescribeImageResponse, kind: :request},
      {name: :describe_image_version, input: DescribeImageVersionRequest, output: DescribeImageVersionResponse, kind: :request},
      {name: :describe_inference_component, input: DescribeInferenceComponentRequest, output: DescribeInferenceComponentResponse, kind: :request},
      {name: :describe_inference_experiment, input: DescribeInferenceExperimentRequest, output: DescribeInferenceExperimentResponse, kind: :request},
      {name: :describe_inference_recommendations_job, input: DescribeInferenceRecommendationsJobRequest, output: DescribeInferenceRecommendationsJobResponse, kind: :request},
      {name: :describe_inference_router, input: DescribeInferenceRouterRequest, output: DescribeInferenceRouterResponse, kind: :request},
      {name: :describe_job, input: DescribeJobRequest, output: DescribeJobResponse, kind: :request},
      {name: :describe_job_schema_version, input: DescribeJobSchemaVersionRequest, output: DescribeJobSchemaVersionResponse, kind: :request},
      {name: :describe_labeling_job, input: DescribeLabelingJobRequest, output: DescribeLabelingJobResponse, kind: :request},
      {name: :describe_lineage_group, input: DescribeLineageGroupRequest, output: DescribeLineageGroupResponse, kind: :request},
      {name: :describe_mlflow_app, input: DescribeMlflowAppRequest, output: DescribeMlflowAppResponse, kind: :request},
      {name: :describe_mlflow_tracking_server, input: DescribeMlflowTrackingServerRequest, output: DescribeMlflowTrackingServerResponse, kind: :request},
      {name: :describe_model, input: DescribeModelRequest, output: DescribeModelResponse, kind: :request},
      {name: :describe_model_bias_job_definition, input: DescribeModelBiasJobDefinitionRequest, output: DescribeModelBiasJobDefinitionResponse, kind: :request},
      {name: :describe_model_card, input: DescribeModelCardRequest, output: DescribeModelCardResponse, kind: :request},
      {name: :describe_model_card_export_job, input: DescribeModelCardExportJobRequest, output: DescribeModelCardExportJobResponse, kind: :request},
      {name: :describe_model_explainability_job_definition, input: DescribeModelExplainabilityJobDefinitionRequest, output: DescribeModelExplainabilityJobDefinitionResponse, kind: :request},
      {name: :describe_model_package, input: DescribeModelPackageRequest, output: DescribeModelPackageResponse, kind: :request},
      {name: :describe_model_package_group, input: DescribeModelPackageGroupRequest, output: DescribeModelPackageGroupResponse, kind: :request},
      {name: :describe_model_quality_job_definition, input: DescribeModelQualityJobDefinitionRequest, output: DescribeModelQualityJobDefinitionResponse, kind: :request},
      {name: :describe_monitoring_schedule, input: DescribeMonitoringScheduleRequest, output: DescribeMonitoringScheduleResponse, kind: :request},
      {name: :describe_notebook_instance, input: DescribeNotebookInstanceRequest, output: DescribeNotebookInstanceResponse, kind: :request},
      {name: :describe_notebook_instance_lifecycle_config, input: DescribeNotebookInstanceLifecycleConfigRequest, output: DescribeNotebookInstanceLifecycleConfigResponse, kind: :request},
      {name: :describe_optimization_job, input: DescribeOptimizationJobRequest, output: DescribeOptimizationJobResponse, kind: :request},
      {name: :describe_partner_app, input: DescribePartnerAppRequest, output: DescribePartnerAppResponse, kind: :request},
      {name: :describe_pipeline, input: DescribePipelineRequest, output: DescribePipelineResponse, kind: :request},
      {name: :describe_pipeline_definition_for_execution, input: DescribePipelineDefinitionForExecutionRequest, output: DescribePipelineDefinitionForExecutionResponse, kind: :request},
      {name: :describe_pipeline_execution, input: DescribePipelineExecutionRequest, output: DescribePipelineExecutionResponse, kind: :request},
      {name: :describe_processing_job, input: DescribeProcessingJobRequest, output: DescribeProcessingJobResponse, kind: :request},
      {name: :describe_project, input: DescribeProjectRequest, output: DescribeProjectResponse, kind: :request},
      {name: :describe_reserved_capacity, input: DescribeReservedCapacityRequest, output: DescribeReservedCapacityResponse, kind: :request},
      {name: :describe_resource_associations, input: DescribeResourceAssociationsRequest, output: DescribeResourceAssociationsResponse, kind: :request},
      {name: :describe_space, input: DescribeSpaceRequest, output: DescribeSpaceResponse, kind: :request},
      {name: :describe_studio_lifecycle_config, input: DescribeStudioLifecycleConfigRequest, output: DescribeStudioLifecycleConfigResponse, kind: :request},
      {name: :describe_subscribed_workteam, input: DescribeSubscribedWorkteamRequest, output: DescribeSubscribedWorkteamResponse, kind: :request},
      {name: :describe_training_job, input: DescribeTrainingJobRequest, output: DescribeTrainingJobResponse, kind: :request},
      {name: :describe_training_plan, input: DescribeTrainingPlanRequest, output: DescribeTrainingPlanResponse, kind: :request},
      {name: :describe_training_plan_extension_history, input: DescribeTrainingPlanExtensionHistoryRequest, output: DescribeTrainingPlanExtensionHistoryResponse, kind: :request},
      {name: :describe_training_session, input: DescribeTrainingSessionRequest, output: DescribeTrainingSessionResponse, kind: :request},
      {name: :describe_transform_job, input: DescribeTransformJobRequest, output: DescribeTransformJobResponse, kind: :request},
      {name: :describe_trial, input: DescribeTrialRequest, output: DescribeTrialResponse, kind: :request},
      {name: :describe_trial_component, input: DescribeTrialComponentRequest, output: DescribeTrialComponentResponse, kind: :request},
      {name: :describe_user_profile, input: DescribeUserProfileRequest, output: DescribeUserProfileResponse, kind: :request},
      {name: :describe_workforce, input: DescribeWorkforceRequest, output: DescribeWorkforceResponse, kind: :request},
      {name: :describe_workteam, input: DescribeWorkteamRequest, output: DescribeWorkteamResponse, kind: :request},
      {name: :detach_cluster_node_volume, input: DetachClusterNodeVolumeRequest, output: DetachClusterNodeVolumeResponse, kind: :request},
      {name: :disable_sagemaker_servicecatalog_portfolio, input: DisableSagemakerServicecatalogPortfolioRequest, output: DisableSagemakerServicecatalogPortfolioResponse, kind: :request},
      {name: :disassociate_trial_component, input: DisassociateTrialComponentRequest, output: DisassociateTrialComponentResponse, kind: :request},
      {name: :enable_sagemaker_servicecatalog_portfolio, input: EnableSagemakerServicecatalogPortfolioRequest, output: EnableSagemakerServicecatalogPortfolioResponse, kind: :request},
      {name: :extend_training_plan, input: ExtendTrainingPlanRequest, output: ExtendTrainingPlanResponse, kind: :request},
      {name: :get_candidate, input: GetCandidateRequest, output: GetCandidateResponse, kind: :request},
      {name: :get_capacity_reservation_usage, input: GetCapacityReservationUsageRequest, output: GetCapacityReservationUsageResponse, kind: :request},
      {name: :get_device_fleet_report, input: GetDeviceFleetReportRequest, output: GetDeviceFleetReportResponse, kind: :request},
      {name: :get_endpoint_policy, input: GetEndpointPolicyRequest, output: GetEndpointPolicyResponse, kind: :request},
      {name: :get_leaderboard, input: GetLeaderboardRequest, output: GetLeaderboardResponse, kind: :request},
      {name: :get_lineage_group_policy, input: GetLineageGroupPolicyRequest, output: GetLineageGroupPolicyResponse, kind: :request},
      {name: :get_model_monitor_config, input: GetModelMonitorConfigRequest, output: GetModelMonitorConfigResponse, kind: :request},
      {name: :get_model_monitor_execution, input: GetModelMonitorExecutionRequest, output: GetModelMonitorExecutionResponse, kind: :request},
      {name: :get_model_package_group_policy, input: GetModelPackageGroupPolicyRequest, output: GetModelPackageGroupPolicyResponse, kind: :request},
      {name: :get_sagemaker_servicecatalog_portfolio_status, input: GetSagemakerServicecatalogPortfolioStatusRequest, output: GetSagemakerServicecatalogPortfolioStatusResponse, kind: :request},
      {name: :get_scaling_configuration_recommendation, input: GetScalingConfigurationRecommendationRequest, output: GetScalingConfigurationRecommendationResponse, kind: :request},
      {name: :get_search_suggestions, input: GetSearchSuggestionsRequest, output: GetSearchSuggestionsResponse, kind: :request},
      {name: :import_hub_content, input: ImportHubContentRequest, output: ImportHubContentResponse, kind: :request},
      {name: :list_actions, input: ListActionsRequest, output: ListActionsResponse, kind: :request},
      {name: :list_ai_benchmark_jobs, input: ListAIBenchmarkJobsRequest, output: ListAIBenchmarkJobsResponse, kind: :request},
      {name: :list_ai_recommendation_jobs, input: ListAIRecommendationJobsRequest, output: ListAIRecommendationJobsResponse, kind: :request},
      {name: :list_ai_workload_configs, input: ListAIWorkloadConfigsRequest, output: ListAIWorkloadConfigsResponse, kind: :request},
      {name: :list_algorithms, input: ListAlgorithmsRequest, output: ListAlgorithmsResponse, kind: :request},
      {name: :list_aliases, input: ListAliasesRequest, output: ListAliasesResponse, kind: :request},
      {name: :list_app_image_configs, input: ListAppImageConfigsRequest, output: ListAppImageConfigsResponse, kind: :request},
      {name: :list_apps, input: ListAppsRequest, output: ListAppsResponse, kind: :request},
      {name: :list_artifacts, input: ListArtifactsRequest, output: ListArtifactsResponse, kind: :request},
      {name: :list_associations, input: ListAssociationsRequest, output: ListAssociationsResponse, kind: :request},
      {name: :list_auto_ml_jobs, input: ListAutoMLJobsRequest, output: ListAutoMLJobsResponse, kind: :request},
      {name: :list_candidates, input: ListCandidatesRequest, output: ListCandidatesResponse, kind: :request},
      {name: :list_candidates_for_auto_ml_job, input: ListCandidatesForAutoMLJobRequest, output: ListCandidatesForAutoMLJobResponse, kind: :request},
      {name: :list_capacity_reservations, input: ListCapacityReservationsRequest, output: ListCapacityReservationsResponse, kind: :request},
      {name: :list_cluster_events, input: ListClusterEventsRequest, output: ListClusterEventsResponse, kind: :request},
      {name: :list_cluster_extensions, input: ListClusterExtensionsRequest, output: ListClusterExtensionsResponse, kind: :request},
      {name: :list_cluster_extension_versions, input: ListClusterExtensionVersionsRequest, output: ListClusterExtensionVersionsResponse, kind: :request},
      {name: :list_cluster_nodes, input: ListClusterNodesRequest, output: ListClusterNodesResponse, kind: :request},
      {name: :list_cluster_operations, input: ListClusterOperationsRequest, output: ListClusterOperationsResponse, kind: :request},
      {name: :list_clusters, input: ListClustersRequest, output: ListClustersResponse, kind: :request},
      {name: :list_cluster_scheduler_configs, input: ListClusterSchedulerConfigsRequest, output: ListClusterSchedulerConfigsResponse, kind: :request},
      {name: :list_code_repositories, input: ListCodeRepositoriesRequest, output: ListCodeRepositoriesResponse, kind: :request},
      {name: :list_compilation_jobs, input: ListCompilationJobsRequest, output: ListCompilationJobsResponse, kind: :request},
      {name: :list_compute_quotas, input: ListComputeQuotasRequest, output: ListComputeQuotasResponse, kind: :request},
      {name: :list_contexts, input: ListContextsRequest, output: ListContextsResponse, kind: :request},
      {name: :list_data_quality_job_definitions, input: ListDataQualityJobDefinitionsRequest, output: ListDataQualityJobDefinitionsResponse, kind: :request},
      {name: :list_device_fleets, input: ListDeviceFleetsRequest, output: ListDeviceFleetsResponse, kind: :request},
      {name: :list_devices, input: ListDevicesRequest, output: ListDevicesResponse, kind: :request},
      {name: :list_domains, input: ListDomainsRequest, output: ListDomainsResponse, kind: :request},
      {name: :list_edge_deployment_plans, input: ListEdgeDeploymentPlansRequest, output: ListEdgeDeploymentPlansResponse, kind: :request},
      {name: :list_edge_packaging_jobs, input: ListEdgePackagingJobsRequest, output: ListEdgePackagingJobsResponse, kind: :request},
      {name: :list_endpoint_configs, input: ListEndpointConfigsRequest, output: ListEndpointConfigsResponse, kind: :request},
      {name: :list_endpoints, input: ListEndpointsRequest, output: ListEndpointsResponse, kind: :request},
      {name: :list_experiments, input: ListExperimentsRequest, output: ListExperimentsResponse, kind: :request},
      {name: :list_feature_groups, input: ListFeatureGroupsRequest, output: ListFeatureGroupsResponse, kind: :request},
      {name: :list_flow_definitions, input: ListFlowDefinitionsRequest, output: ListFlowDefinitionsResponse, kind: :request},
      {name: :list_global_inference_gateways, input: ListGlobalInferenceGatewaysRequest, output: ListGlobalInferenceGatewaysResponse, kind: :request},
      {name: :list_hub_contents, input: ListHubContentsRequest, output: ListHubContentsResponse, kind: :request},
      {name: :list_hub_content_versions, input: ListHubContentVersionsRequest, output: ListHubContentVersionsResponse, kind: :request},
      {name: :list_hubs, input: ListHubsRequest, output: ListHubsResponse, kind: :request},
      {name: :list_human_task_uis, input: ListHumanTaskUisRequest, output: ListHumanTaskUisResponse, kind: :request},
      {name: :list_hyper_parameter_tuning_jobs, input: ListHyperParameterTuningJobsRequest, output: ListHyperParameterTuningJobsResponse, kind: :request},
      {name: :list_images, input: ListImagesRequest, output: ListImagesResponse, kind: :request},
      {name: :list_image_versions, input: ListImageVersionsRequest, output: ListImageVersionsResponse, kind: :request},
      {name: :list_inference_components, input: ListInferenceComponentsRequest, output: ListInferenceComponentsResponse, kind: :request},
      {name: :list_inference_experiments, input: ListInferenceExperimentsRequest, output: ListInferenceExperimentsResponse, kind: :request},
      {name: :list_inference_gateways, input: ListInferenceGatewaysRequest, output: ListInferenceGatewaysResponse, kind: :request},
      {name: :list_inference_recommendations_jobs, input: ListInferenceRecommendationsJobsRequest, output: ListInferenceRecommendationsJobsResponse, kind: :request},
      {name: :list_inference_recommendations_job_steps, input: ListInferenceRecommendationsJobStepsRequest, output: ListInferenceRecommendationsJobStepsResponse, kind: :request},
      {name: :list_inference_routers, input: ListInferenceRoutersRequest, output: ListInferenceRoutersResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_job_schema_versions, input: ListJobSchemaVersionsRequest, output: ListJobSchemaVersionsResponse, kind: :request},
      {name: :list_labeling_jobs, input: ListLabelingJobsRequest, output: ListLabelingJobsResponse, kind: :request},
      {name: :list_labeling_jobs_for_workteam, input: ListLabelingJobsForWorkteamRequest, output: ListLabelingJobsForWorkteamResponse, kind: :request},
      {name: :list_leaderboards, input: ListLeaderboardsRequest, output: ListLeaderboardsResponse, kind: :request},
      {name: :list_lineage_groups, input: ListLineageGroupsRequest, output: ListLineageGroupsResponse, kind: :request},
      {name: :list_mlflow_apps, input: ListMlflowAppsRequest, output: ListMlflowAppsResponse, kind: :request},
      {name: :list_mlflow_tracking_servers, input: ListMlflowTrackingServersRequest, output: ListMlflowTrackingServersResponse, kind: :request},
      {name: :list_model_bias_job_definitions, input: ListModelBiasJobDefinitionsRequest, output: ListModelBiasJobDefinitionsResponse, kind: :request},
      {name: :list_model_card_export_jobs, input: ListModelCardExportJobsRequest, output: ListModelCardExportJobsResponse, kind: :request},
      {name: :list_model_cards, input: ListModelCardsRequest, output: ListModelCardsResponse, kind: :request},
      {name: :list_model_card_versions, input: ListModelCardVersionsRequest, output: ListModelCardVersionsResponse, kind: :request},
      {name: :list_model_explainability_job_definitions, input: ListModelExplainabilityJobDefinitionsRequest, output: ListModelExplainabilityJobDefinitionsResponse, kind: :request},
      {name: :list_model_metadata, input: ListModelMetadataRequest, output: ListModelMetadataResponse, kind: :request},
      {name: :list_model_monitor_configs, input: ListModelMonitorConfigsRequest, output: ListModelMonitorConfigsResponse, kind: :request},
      {name: :list_model_monitor_executions, input: ListModelMonitorExecutionsRequest, output: ListModelMonitorExecutionsResponse, kind: :request},
      {name: :list_model_package_groups, input: ListModelPackageGroupsRequest, output: ListModelPackageGroupsResponse, kind: :request},
      {name: :list_model_packages, input: ListModelPackagesRequest, output: ListModelPackagesResponse, kind: :request},
      {name: :list_model_quality_job_definitions, input: ListModelQualityJobDefinitionsRequest, output: ListModelQualityJobDefinitionsResponse, kind: :request},
      {name: :list_models, input: ListModelsRequest, output: ListModelsResponse, kind: :request},
      {name: :list_monitoring_alert_history, input: ListMonitoringAlertHistoryRequest, output: ListMonitoringAlertHistoryResponse, kind: :request},
      {name: :list_monitoring_alerts, input: ListMonitoringAlertsRequest, output: ListMonitoringAlertsResponse, kind: :request},
      {name: :list_monitoring_executions, input: ListMonitoringExecutionsRequest, output: ListMonitoringExecutionsResponse, kind: :request},
      {name: :list_monitoring_schedules, input: ListMonitoringSchedulesRequest, output: ListMonitoringSchedulesResponse, kind: :request},
      {name: :list_notebook_instance_lifecycle_configs, input: ListNotebookInstanceLifecycleConfigsRequest, output: ListNotebookInstanceLifecycleConfigsResponse, kind: :request},
      {name: :list_notebook_instances, input: ListNotebookInstancesRequest, output: ListNotebookInstancesResponse, kind: :request},
      {name: :list_optimization_jobs, input: ListOptimizationJobsRequest, output: ListOptimizationJobsResponse, kind: :request},
      {name: :list_partner_apps, input: ListPartnerAppsRequest, output: ListPartnerAppsResponse, kind: :request},
      {name: :list_pipeline_executions, input: ListPipelineExecutionsRequest, output: ListPipelineExecutionsResponse, kind: :request},
      {name: :list_pipeline_execution_steps, input: ListPipelineExecutionStepsRequest, output: ListPipelineExecutionStepsResponse, kind: :request},
      {name: :list_pipeline_parameters_for_execution, input: ListPipelineParametersForExecutionRequest, output: ListPipelineParametersForExecutionResponse, kind: :request},
      {name: :list_pipelines, input: ListPipelinesRequest, output: ListPipelinesResponse, kind: :request},
      {name: :list_pipeline_versions, input: ListPipelineVersionsRequest, output: ListPipelineVersionsResponse, kind: :request},
      {name: :list_processing_jobs, input: ListProcessingJobsRequest, output: ListProcessingJobsResponse, kind: :request},
      {name: :list_projects, input: ListProjectsRequest, output: ListProjectsResponse, kind: :request},
      {name: :list_resource_catalogs, input: ListResourceCatalogsRequest, output: ListResourceCatalogsResponse, kind: :request},
      {name: :list_spaces, input: ListSpacesRequest, output: ListSpacesResponse, kind: :request},
      {name: :list_stage_devices, input: ListStageDevicesRequest, output: ListStageDevicesResponse, kind: :request},
      {name: :list_studio_lifecycle_configs, input: ListStudioLifecycleConfigsRequest, output: ListStudioLifecycleConfigsResponse, kind: :request},
      {name: :list_subscribed_workteams, input: ListSubscribedWorkteamsRequest, output: ListSubscribedWorkteamsResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :list_training_jobs, input: ListTrainingJobsRequest, output: ListTrainingJobsResponse, kind: :request},
      {name: :list_training_jobs_for_hyper_parameter_tuning_job, input: ListTrainingJobsForHyperParameterTuningJobRequest, output: ListTrainingJobsForHyperParameterTuningJobResponse, kind: :request},
      {name: :list_training_plans, input: ListTrainingPlansRequest, output: ListTrainingPlansResponse, kind: :request},
      {name: :list_training_sessions, input: ListTrainingSessionsRequest, output: ListTrainingSessionsResponse, kind: :request},
      {name: :list_transform_jobs, input: ListTransformJobsRequest, output: ListTransformJobsResponse, kind: :request},
      {name: :list_trial_components, input: ListTrialComponentsRequest, output: ListTrialComponentsResponse, kind: :request},
      {name: :list_trials, input: ListTrialsRequest, output: ListTrialsResponse, kind: :request},
      {name: :list_ultra_servers_by_reserved_capacity, input: ListUltraServersByReservedCapacityRequest, output: ListUltraServersByReservedCapacityResponse, kind: :request},
      {name: :list_user_profiles, input: ListUserProfilesRequest, output: ListUserProfilesResponse, kind: :request},
      {name: :list_workforces, input: ListWorkforcesRequest, output: ListWorkforcesResponse, kind: :request},
      {name: :list_workteams, input: ListWorkteamsRequest, output: ListWorkteamsResponse, kind: :request},
      {name: :move_cluster_nodes, input: MoveClusterNodesRequest, output: MoveClusterNodesResponse, kind: :request},
      {name: :put_endpoint_policy, input: PutEndpointPolicyRequest, output: PutEndpointPolicyResponse, kind: :request},
      {name: :put_model_package_group_policy, input: PutModelPackageGroupPolicyRequest, output: PutModelPackageGroupPolicyResponse, kind: :request},
      {name: :query_lineage, input: QueryLineageRequest, output: QueryLineageResponse, kind: :request},
      {name: :register_devices, input: RegisterDevicesRequest, output: Nil, kind: :request},
      {name: :remove_inference_gateway, input: RemoveInferenceGatewayRequest, output: RemoveInferenceGatewayResponse, kind: :request},
      {name: :render_ui_template, input: RenderUiTemplateRequest, output: RenderUiTemplateResponse, kind: :request},
      {name: :retry_pipeline_execution, input: RetryPipelineExecutionRequest, output: RetryPipelineExecutionResponse, kind: :request},
      {name: :search, input: SearchRequest, output: SearchResponse, kind: :request},
      {name: :search_training_plan_offerings, input: SearchTrainingPlanOfferingsRequest, output: SearchTrainingPlanOfferingsResponse, kind: :request},
      {name: :send_pipeline_execution_step_failure, input: SendPipelineExecutionStepFailureRequest, output: SendPipelineExecutionStepFailureResponse, kind: :request},
      {name: :send_pipeline_execution_step_success, input: SendPipelineExecutionStepSuccessRequest, output: SendPipelineExecutionStepSuccessResponse, kind: :request},
      {name: :start_cluster_health_check, input: StartClusterHealthCheckRequest, output: StartClusterHealthCheckResponse, kind: :request},
      {name: :start_edge_deployment_stage, input: StartEdgeDeploymentStageRequest, output: Nil, kind: :request},
      {name: :start_inference_experiment, input: StartInferenceExperimentRequest, output: StartInferenceExperimentResponse, kind: :request},
      {name: :start_mlflow_tracking_server, input: StartMlflowTrackingServerRequest, output: StartMlflowTrackingServerResponse, kind: :request},
      {name: :start_monitoring_schedule, input: StartMonitoringScheduleRequest, output: Nil, kind: :request},
      {name: :start_notebook_instance, input: StartNotebookInstanceRequest, output: Nil, kind: :request},
      {name: :start_pipeline_execution, input: StartPipelineExecutionRequest, output: StartPipelineExecutionResponse, kind: :request},
      {name: :start_session, input: StartSessionRequest, output: StartSessionResponse, kind: :request},
      {name: :stop_ai_benchmark_job, input: StopAIBenchmarkJobRequest, output: StopAIBenchmarkJobResponse, kind: :request},
      {name: :stop_ai_recommendation_job, input: StopAIRecommendationJobRequest, output: StopAIRecommendationJobResponse, kind: :request},
      {name: :stop_auto_ml_job, input: StopAutoMLJobRequest, output: Nil, kind: :request},
      {name: :stop_compilation_job, input: StopCompilationJobRequest, output: Nil, kind: :request},
      {name: :stop_edge_deployment_stage, input: StopEdgeDeploymentStageRequest, output: Nil, kind: :request},
      {name: :stop_edge_packaging_job, input: StopEdgePackagingJobRequest, output: Nil, kind: :request},
      {name: :stop_hyper_parameter_tuning_job, input: StopHyperParameterTuningJobRequest, output: Nil, kind: :request},
      {name: :stop_inference_experiment, input: StopInferenceExperimentRequest, output: StopInferenceExperimentResponse, kind: :request},
      {name: :stop_inference_recommendations_job, input: StopInferenceRecommendationsJobRequest, output: Nil, kind: :request},
      {name: :stop_job, input: StopJobRequest, output: StopJobResponse, kind: :request},
      {name: :stop_labeling_job, input: StopLabelingJobRequest, output: Nil, kind: :request},
      {name: :stop_mlflow_tracking_server, input: StopMlflowTrackingServerRequest, output: StopMlflowTrackingServerResponse, kind: :request},
      {name: :stop_monitoring_schedule, input: StopMonitoringScheduleRequest, output: Nil, kind: :request},
      {name: :stop_notebook_instance, input: StopNotebookInstanceRequest, output: Nil, kind: :request},
      {name: :stop_optimization_job, input: StopOptimizationJobRequest, output: Nil, kind: :request},
      {name: :stop_pipeline_execution, input: StopPipelineExecutionRequest, output: StopPipelineExecutionResponse, kind: :request},
      {name: :stop_processing_job, input: StopProcessingJobRequest, output: Nil, kind: :request},
      {name: :stop_training_job, input: StopTrainingJobRequest, output: Nil, kind: :request},
      {name: :stop_training_session, input: StopTrainingSessionRequest, output: StopTrainingSessionResponse, kind: :request},
      {name: :stop_transform_job, input: StopTransformJobRequest, output: Nil, kind: :request},
      {name: :update_action, input: UpdateActionRequest, output: UpdateActionResponse, kind: :request},
      {name: :update_app_image_config, input: UpdateAppImageConfigRequest, output: UpdateAppImageConfigResponse, kind: :request},
      {name: :update_artifact, input: UpdateArtifactRequest, output: UpdateArtifactResponse, kind: :request},
      {name: :update_cluster, input: UpdateClusterRequest, output: UpdateClusterResponse, kind: :request},
      {name: :update_cluster_extension, input: UpdateClusterExtensionRequest, output: UpdateClusterExtensionResponse, kind: :request},
      {name: :update_cluster_scheduler_config, input: UpdateClusterSchedulerConfigRequest, output: UpdateClusterSchedulerConfigResponse, kind: :request},
      {name: :update_cluster_software, input: UpdateClusterSoftwareRequest, output: UpdateClusterSoftwareResponse, kind: :request},
      {name: :update_code_repository, input: UpdateCodeRepositoryRequest, output: UpdateCodeRepositoryResponse, kind: :request},
      {name: :update_compute_quota, input: UpdateComputeQuotaRequest, output: UpdateComputeQuotaResponse, kind: :request},
      {name: :update_context, input: UpdateContextRequest, output: UpdateContextResponse, kind: :request},
      {name: :update_device_fleet, input: UpdateDeviceFleetRequest, output: Nil, kind: :request},
      {name: :update_devices, input: UpdateDevicesRequest, output: Nil, kind: :request},
      {name: :update_domain, input: UpdateDomainRequest, output: UpdateDomainResponse, kind: :request},
      {name: :update_endpoint, input: UpdateEndpointRequest, output: UpdateEndpointResponse, kind: :request},
      {name: :update_endpoint_weights_and_capacities, input: UpdateEndpointWeightsAndCapacitiesRequest, output: UpdateEndpointWeightsAndCapacitiesResponse, kind: :request},
      {name: :update_experiment, input: UpdateExperimentRequest, output: UpdateExperimentResponse, kind: :request},
      {name: :update_feature_group, input: UpdateFeatureGroupRequest, output: UpdateFeatureGroupResponse, kind: :request},
      {name: :update_feature_metadata, input: UpdateFeatureMetadataRequest, output: Nil, kind: :request},
      {name: :update_global_inference_gateway, input: UpdateGlobalInferenceGatewayRequest, output: UpdateGlobalInferenceGatewayResponse, kind: :request},
      {name: :update_hub, input: UpdateHubRequest, output: UpdateHubResponse, kind: :request},
      {name: :update_hub_content, input: UpdateHubContentRequest, output: UpdateHubContentResponse, kind: :request},
      {name: :update_hub_content_reference, input: UpdateHubContentReferenceRequest, output: UpdateHubContentReferenceResponse, kind: :request},
      {name: :update_image, input: UpdateImageRequest, output: UpdateImageResponse, kind: :request},
      {name: :update_image_version, input: UpdateImageVersionRequest, output: UpdateImageVersionResponse, kind: :request},
      {name: :update_inference_component, input: UpdateInferenceComponentRequest, output: UpdateInferenceComponentResponse, kind: :request},
      {name: :update_inference_component_runtime_config, input: UpdateInferenceComponentRuntimeConfigRequest, output: UpdateInferenceComponentRuntimeConfigResponse, kind: :request},
      {name: :update_inference_experiment, input: UpdateInferenceExperimentRequest, output: UpdateInferenceExperimentResponse, kind: :request},
      {name: :update_inference_router, input: UpdateInferenceRouterRequest, output: UpdateInferenceRouterResponse, kind: :request},
      {name: :update_mlflow_app, input: UpdateMlflowAppRequest, output: UpdateMlflowAppResponse, kind: :request},
      {name: :update_mlflow_tracking_server, input: UpdateMlflowTrackingServerRequest, output: UpdateMlflowTrackingServerResponse, kind: :request},
      {name: :update_model_card, input: UpdateModelCardRequest, output: UpdateModelCardResponse, kind: :request},
      {name: :update_model_monitor_config, input: UpdateModelMonitorConfigRequest, output: UpdateModelMonitorConfigResponse, kind: :request},
      {name: :update_model_package, input: UpdateModelPackageRequest, output: UpdateModelPackageResponse, kind: :request},
      {name: :update_monitoring_alert, input: UpdateMonitoringAlertRequest, output: UpdateMonitoringAlertResponse, kind: :request},
      {name: :update_monitoring_schedule, input: UpdateMonitoringScheduleRequest, output: UpdateMonitoringScheduleResponse, kind: :request},
      {name: :update_notebook_instance, input: UpdateNotebookInstanceRequest, output: UpdateNotebookInstanceResponse, kind: :request},
      {name: :update_notebook_instance_lifecycle_config, input: UpdateNotebookInstanceLifecycleConfigRequest, output: UpdateNotebookInstanceLifecycleConfigResponse, kind: :request},
      {name: :update_partner_app, input: UpdatePartnerAppRequest, output: UpdatePartnerAppResponse, kind: :request},
      {name: :update_pipeline, input: UpdatePipelineRequest, output: UpdatePipelineResponse, kind: :request},
      {name: :update_pipeline_execution, input: UpdatePipelineExecutionRequest, output: UpdatePipelineExecutionResponse, kind: :request},
      {name: :update_pipeline_version, input: UpdatePipelineVersionRequest, output: UpdatePipelineVersionResponse, kind: :request},
      {name: :update_project, input: UpdateProjectRequest, output: UpdateProjectResponse, kind: :request},
      {name: :update_space, input: UpdateSpaceRequest, output: UpdateSpaceResponse, kind: :request},
      {name: :update_training_job, input: UpdateTrainingJobRequest, output: UpdateTrainingJobResponse, kind: :request},
      {name: :update_training_plan, input: UpdateTrainingPlanRequest, output: UpdateTrainingPlanResponse, kind: :request},
      {name: :update_trial, input: UpdateTrialRequest, output: UpdateTrialResponse, kind: :request},
      {name: :update_trial_component, input: UpdateTrialComponentRequest, output: UpdateTrialComponentResponse, kind: :request},
      {name: :update_user_profile, input: UpdateUserProfileRequest, output: UpdateUserProfileResponse, kind: :request},
      {name: :update_workforce, input: UpdateWorkforceRequest, output: UpdateWorkforceResponse, kind: :request},
      {name: :update_workteam, input: UpdateWorkteamRequest, output: UpdateWorkteamResponse, kind: :request},
    }
  end
end
