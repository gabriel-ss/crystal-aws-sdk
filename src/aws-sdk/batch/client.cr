require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Batch
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("batch", config, sdk_id: "Batch")
    end

    # Cancels a job in an Batch job queue. Jobs that are in a `SUBMITTED`,
    # `PENDING`, or `RUNNABLE` state are cancelled and the job status is
    # updated to `FAILED`.
    #
    # **Note:**
    #
    # A `PENDING` job is cancelled after all dependency jobs are completed.
    # Therefore, it might take longer than expected to cancel a job in
    # `PENDING` status.
    #
    # When you try to cancel an array parent job in `PENDING`, Batch
    # attempts to cancel all child jobs. The array parent job is cancelled
    # when all child jobs are completed.
    #
    # Jobs that progressed to the `STARTING` or `RUNNING` state aren't
    # cancelled. However, the API operation still succeeds, even if no job
    # is cancelled. These jobs must be terminated with the TerminateJob or
    # TerminateJobs operation.
    rest_operation cancel_job, "CancelJob", ::AWS::Batch::CancelJobRequest, ::AWS::Batch::CancelJobResponse, "POST", "/v1/canceljob",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Cancels up to 50 jobs in an Batch job queue. This is a bulk version of
    # CancelJob. Jobs that are in a `SUBMITTED`, `PENDING`, or `RUNNABLE`
    # state are cancelled and the job status is updated to `FAILED`.
    #
    # **Note:**
    #
    # A `PENDING` job is cancelled after all dependency jobs are completed.
    # Therefore, it might take longer than expected to cancel a job in
    # `PENDING` status.
    #
    # When you try to cancel an array parent job in `PENDING`, Batch
    # attempts to cancel all child jobs. The array parent job is cancelled
    # when all child jobs are completed.
    #
    # Jobs that progressed to the `STARTING` or `RUNNING` state aren't
    # cancelled. These jobs must be terminated with the TerminateJob or
    # TerminateJobs operation.
    #
    # Batch reports the result for each job individually in the response.
    # Jobs that were processed successfully are reported in the `successful`
    # list. Jobs that encountered errors are reported in the `errors` list.
    # The response returns an HTTP status code of `200` even when some jobs
    # encountered errors, so check the `errors` list. Jobs that can't be
    # found are treated as successfully processed.
    #
    # **Important:**
    #
    # This operation requires `batch:CancelJob` permission for each job in
    # the request. There is no separate `batch:CancelJobs` IAM action. If a
    # caller's IAM policy grants `batch:CancelJob`, they can use both the
    # singular CancelJob and bulk `CancelJobs` operations.
    rest_operation cancel_jobs, "CancelJobs", ::AWS::Batch::CancelJobsRequest, ::AWS::Batch::CancelJobsResponse, "POST", "/v1/canceljobs",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Creates an Batch compute environment. You can create `MANAGED` or
    # `UNMANAGED` compute environments. `MANAGED` compute environments can
    # use Amazon EC2 or Fargate resources. `UNMANAGED` compute environments
    # can only use EC2 resources.
    #
    # In a managed compute environment, Batch manages the capacity and
    # instance types of the compute resources within the environment. This
    # is based on the compute resource specification that you define or the
    # [launch
    # template](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-launch-templates.html)
    # that you specify when you create the compute environment. Either, you
    # can choose to use EC2 On-Demand Instances and EC2 Spot Instances. Or,
    # you can use Fargate and Fargate Spot capacity in your managed compute
    # environment. You can optionally set a maximum price so that Spot
    # Instances only launch when the Spot Instance price is less than a
    # specified percentage of the On-Demand price.
    #
    # In an unmanaged compute environment, you can manage your own EC2
    # compute resources and have flexibility with how you configure your
    # compute resources. For example, you can use custom AMIs. However, you
    # must verify that each of your AMIs meet the Amazon ECS container
    # instance AMI specification. For more information, see [container
    # instance
    # AMIs](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/container_instance_AMIs.html)
    # in the *Amazon Elastic Container Service Developer Guide*. After you
    # created your unmanaged compute environment, you can use the
    # DescribeComputeEnvironments operation to find the Amazon ECS cluster
    # that's associated with it. Then, launch your container instances into
    # that Amazon ECS cluster. For more information, see [Launching an
    # Amazon ECS container
    # instance](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/launch_container_instance.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # **Note:**
    #
    # Batch doesn't automatically upgrade the AMIs in a compute environment
    # after it's created. For more information on how to update a compute
    # environment's AMI, see [Updating compute
    # environments](https://docs.aws.amazon.com/batch/latest/userguide/updating-compute-environments.html)
    # in the *Batch User Guide*.
    rest_operation create_compute_environment, "CreateComputeEnvironment", ::AWS::Batch::CreateComputeEnvironmentRequest, ::AWS::Batch::CreateComputeEnvironmentResponse, "POST", "/v1/createcomputeenvironment",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Creates an Batch consumable resource.
    rest_operation create_consumable_resource, "CreateConsumableResource", ::AWS::Batch::CreateConsumableResourceRequest, ::AWS::Batch::CreateConsumableResourceResponse, "POST", "/v1/createconsumableresource",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Creates an Batch job queue. When you create a job queue, you associate
    # one or more compute environments to the queue and assign an order of
    # preference for the compute environments.
    #
    # You also set a priority to the job queue that determines the order
    # that the Batch scheduler places jobs onto its associated compute
    # environments. For example, if a compute environment is associated with
    # more than one job queue, the job queue with a higher priority is given
    # preference for scheduling jobs to that compute environment.
    rest_operation create_job_queue, "CreateJobQueue", ::AWS::Batch::CreateJobQueueRequest, ::AWS::Batch::CreateJobQueueResponse, "POST", "/v1/createjobqueue",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Creates an Batch quota share. Each quota share operates as a virtual
    # queue with a configured compute capacity, resource sharing strategy,
    # and borrow limits.
    rest_operation create_quota_share, "CreateQuotaShare", ::AWS::Batch::CreateQuotaShareRequest, ::AWS::Batch::CreateQuotaShareResponse, "POST", "/v1/createquotashare",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Creates an Batch scheduling policy.
    rest_operation create_scheduling_policy, "CreateSchedulingPolicy", ::AWS::Batch::CreateSchedulingPolicyRequest, ::AWS::Batch::CreateSchedulingPolicyResponse, "POST", "/v1/createschedulingpolicy",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Creates a service environment for running service jobs. Service
    # environments define capacity limits for specific service types such as
    # SageMaker Training jobs.
    rest_operation create_service_environment, "CreateServiceEnvironment", ::AWS::Batch::CreateServiceEnvironmentRequest, ::AWS::Batch::CreateServiceEnvironmentResponse, "POST", "/v1/createserviceenvironment",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Deletes an Batch compute environment.
    #
    # Before you can delete a compute environment, you must set its state to
    # `DISABLED` with the UpdateComputeEnvironment API operation and
    # disassociate it from any job queues with the UpdateJobQueue API
    # operation. Compute environments that use Fargate resources must
    # terminate all active jobs on that compute environment before deleting
    # the compute environment. If this isn't done, the compute environment
    # enters an invalid state.
    rest_operation delete_compute_environment, "DeleteComputeEnvironment", ::AWS::Batch::DeleteComputeEnvironmentRequest, ::AWS::Batch::DeleteComputeEnvironmentResponse, "POST", "/v1/deletecomputeenvironment",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Deletes the specified consumable resource.
    rest_operation delete_consumable_resource, "DeleteConsumableResource", ::AWS::Batch::DeleteConsumableResourceRequest, ::AWS::Batch::DeleteConsumableResourceResponse, "POST", "/v1/deleteconsumableresource",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Deletes the specified job queue. You must first disable submissions
    # for a queue with the UpdateJobQueue operation. All jobs in the queue
    # are eventually terminated when you delete a job queue.
    #
    # It's not necessary to disassociate compute environments from a queue
    # before submitting a `DeleteJobQueue` request.
    rest_operation delete_job_queue, "DeleteJobQueue", ::AWS::Batch::DeleteJobQueueRequest, ::AWS::Batch::DeleteJobQueueResponse, "POST", "/v1/deletejobqueue",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Deletes the specified quota share. You must first disable submissions
    # for the share by updating the state to `DISABLED` using the
    # UpdateQuotaShare operation. All jobs in the share are eventually
    # terminated when you delete a quota share.
    rest_operation delete_quota_share, "DeleteQuotaShare", ::AWS::Batch::DeleteQuotaShareRequest, ::AWS::Batch::DeleteQuotaShareResponse, "POST", "/v1/deletequotashare",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Deletes the specified scheduling policy.
    #
    # You can't delete a scheduling policy that's used in any job queues.
    rest_operation delete_scheduling_policy, "DeleteSchedulingPolicy", ::AWS::Batch::DeleteSchedulingPolicyRequest, ::AWS::Batch::DeleteSchedulingPolicyResponse, "POST", "/v1/deleteschedulingpolicy",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Deletes a Service environment. Before you can delete a service
    # environment, you must first set its state to `DISABLED` with the
    # `UpdateServiceEnvironment` API operation and disassociate it from any
    # job queues with the `UpdateJobQueue` API operation.
    rest_operation delete_service_environment, "DeleteServiceEnvironment", ::AWS::Batch::DeleteServiceEnvironmentRequest, ::AWS::Batch::DeleteServiceEnvironmentResponse, "POST", "/v1/deleteserviceenvironment",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Deregisters an Batch job definition. Job definitions are permanently
    # deleted after 180 days.
    rest_operation deregister_job_definition, "DeregisterJobDefinition", ::AWS::Batch::DeregisterJobDefinitionRequest, ::AWS::Batch::DeregisterJobDefinitionResponse, "POST", "/v1/deregisterjobdefinition",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Describes one or more of your compute environments.
    #
    # If you're using an unmanaged compute environment, you can use the
    # `DescribeComputeEnvironment` operation to determine the
    # `ecsClusterArn` that you launch your Amazon ECS container instances
    # into.
    rest_operation describe_compute_environments, "DescribeComputeEnvironments", ::AWS::Batch::DescribeComputeEnvironmentsRequest, ::AWS::Batch::DescribeComputeEnvironmentsResponse, "POST", "/v1/describecomputeenvironments",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Returns a description of the specified consumable resource.
    rest_operation describe_consumable_resource, "DescribeConsumableResource", ::AWS::Batch::DescribeConsumableResourceRequest, ::AWS::Batch::DescribeConsumableResourceResponse, "POST", "/v1/describeconsumableresource",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Describes a list of job definitions. You can specify a `status` (such
    # as `ACTIVE`) to only return job definitions that match that status.
    rest_operation describe_job_definitions, "DescribeJobDefinitions", ::AWS::Batch::DescribeJobDefinitionsRequest, ::AWS::Batch::DescribeJobDefinitionsResponse, "POST", "/v1/describejobdefinitions",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Describes one or more of your job queues.
    rest_operation describe_job_queues, "DescribeJobQueues", ::AWS::Batch::DescribeJobQueuesRequest, ::AWS::Batch::DescribeJobQueuesResponse, "POST", "/v1/describejobqueues",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Describes a list of Batch jobs.
    rest_operation describe_jobs, "DescribeJobs", ::AWS::Batch::DescribeJobsRequest, ::AWS::Batch::DescribeJobsResponse, "POST", "/v1/describejobs",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Returns a description of the specified quota share.
    rest_operation describe_quota_share, "DescribeQuotaShare", ::AWS::Batch::DescribeQuotaShareRequest, ::AWS::Batch::DescribeQuotaShareResponse, "POST", "/v1/describequotashare",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Describes one or more of your scheduling policies.
    rest_operation describe_scheduling_policies, "DescribeSchedulingPolicies", ::AWS::Batch::DescribeSchedulingPoliciesRequest, ::AWS::Batch::DescribeSchedulingPoliciesResponse, "POST", "/v1/describeschedulingpolicies",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Describes one or more of your service environments.
    rest_operation describe_service_environments, "DescribeServiceEnvironments", ::AWS::Batch::DescribeServiceEnvironmentsRequest, ::AWS::Batch::DescribeServiceEnvironmentsResponse, "POST", "/v1/describeserviceenvironments",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # The details of a service job.
    rest_operation describe_service_job, "DescribeServiceJob", ::AWS::Batch::DescribeServiceJobRequest, ::AWS::Batch::DescribeServiceJobResponse, "POST", "/v1/describeservicejob",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Provides a snapshot of job queue state, including ordering of
    # `RUNNABLE` jobs, as well as capacity utilization for already
    # dispatched jobs. The first 100 `RUNNABLE` jobs in the job queue are
    # listed in order of dispatch. For job queues with an attached
    # quota-share policy, the first `RUNNABLE` job in each quota share is
    # also listed. Capacity utilization for the job queue is provided, as
    # well as break downs by share for job queues with attached fair-share
    # or quota-share scheduling policies.
    rest_operation get_job_queue_snapshot, "GetJobQueueSnapshot", ::AWS::Batch::GetJobQueueSnapshotRequest, ::AWS::Batch::GetJobQueueSnapshotResponse, "POST", "/v1/getjobqueuesnapshot",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Returns a list of Batch consumable resources.
    rest_operation list_consumable_resources, "ListConsumableResources", ::AWS::Batch::ListConsumableResourcesRequest, ::AWS::Batch::ListConsumableResourcesResponse, "POST", "/v1/listconsumableresources",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Returns a list of Batch jobs.
    #
    # You must specify only one of the following items:
    #
    # - A job queue ID to return a list of jobs in that job queue
    # - A multi-node parallel job ID to return a list of nodes for that job
    # - An array job ID to return a list of the children for that job
    rest_operation list_jobs, "ListJobs", ::AWS::Batch::ListJobsRequest, ::AWS::Batch::ListJobsResponse, "POST", "/v1/listjobs",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Returns a list of Batch jobs that require a specific consumable
    # resource.
    rest_operation list_jobs_by_consumable_resource, "ListJobsByConsumableResource", ::AWS::Batch::ListJobsByConsumableResourceRequest, ::AWS::Batch::ListJobsByConsumableResourceResponse, "POST", "/v1/listjobsbyconsumableresource",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Returns a list of Batch quota shares associated with a job queue.
    rest_operation list_quota_shares, "ListQuotaShares", ::AWS::Batch::ListQuotaSharesRequest, ::AWS::Batch::ListQuotaSharesResponse, "POST", "/v1/listquotashares",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Returns a list of Batch scheduling policies.
    rest_operation list_scheduling_policies, "ListSchedulingPolicies", ::AWS::Batch::ListSchedulingPoliciesRequest, ::AWS::Batch::ListSchedulingPoliciesResponse, "POST", "/v1/listschedulingpolicies",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Returns a list of service jobs for a specified job queue.
    rest_operation list_service_jobs, "ListServiceJobs", ::AWS::Batch::ListServiceJobsRequest, ::AWS::Batch::ListServiceJobsResponse, "POST", "/v1/listservicejobs",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Lists the tags for an Batch resource. Batch resources that support
    # tags are compute environments, jobs, job definitions, job queues, and
    # scheduling policies. ARNs for child jobs of array and multi-node
    # parallel (MNP) jobs aren't supported.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Batch::ListTagsForResourceRequest, ::AWS::Batch::ListTagsForResourceResponse, "GET", "/v1/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [ClientException, ServerException]

    # Registers an Batch job definition.
    rest_operation register_job_definition, "RegisterJobDefinition", ::AWS::Batch::RegisterJobDefinitionRequest, ::AWS::Batch::RegisterJobDefinitionResponse, "POST", "/v1/registerjobdefinition",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Submits an Batch job from a job definition. Parameters that are
    # specified during SubmitJob override parameters defined in the job
    # definition. vCPU and memory requirements that are specified in the
    # `resourceRequirements` objects in the job definition are the
    # exception. They can't be overridden this way using the `memory` and
    # `vcpus` parameters. Rather, you must specify updates to job definition
    # parameters in a `resourceRequirements` object that's included in the
    # `containerOverrides` parameter.
    #
    # **Note:**
    #
    # Job queues with a scheduling policy are limited to 500 active share
    # identifiers at a time.
    #
    # **Important:**
    #
    # Jobs that run on Fargate resources can't be guaranteed to run for more
    # than 14 days. This is because, after 14 days, Fargate resources might
    # become unavailable and job might be terminated.
    rest_operation submit_job, "SubmitJob", ::AWS::Batch::SubmitJobRequest, ::AWS::Batch::SubmitJobResponse, "POST", "/v1/submitjob",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Submits a service job to a specified job queue to run on SageMaker AI.
    # A service job is a unit of work that you submit to Batch for execution
    # on SageMaker AI.
    rest_operation submit_service_job, "SubmitServiceJob", ::AWS::Batch::SubmitServiceJobRequest, ::AWS::Batch::SubmitServiceJobResponse, "POST", "/v1/submitservicejob",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException],
      idempotency_token: true

    # Associates the specified tags to a resource with the specified
    # `resourceArn`. If existing tags on a resource aren't specified in the
    # request parameters, they aren't changed. When a resource is deleted,
    # the tags that are associated with that resource are deleted as well.
    # Batch resources that support tags are compute environments, jobs, job
    # definitions, job queues, and scheduling policies. ARNs for child jobs
    # of array and multi-node parallel (MNP) jobs aren't supported.
    rest_operation tag_resource, "TagResource", ::AWS::Batch::TagResourceRequest, ::AWS::Batch::TagResourceResponse, "POST", "/v1/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Terminates a job in a job queue. Jobs that are in the `STARTING` or
    # `RUNNING` state are terminated, which causes them to transition to
    # `FAILED`. Jobs that have not progressed to the `STARTING` state are
    # cancelled.
    rest_operation terminate_job, "TerminateJob", ::AWS::Batch::TerminateJobRequest, ::AWS::Batch::TerminateJobResponse, "POST", "/v1/terminatejob",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Terminates up to 50 jobs in a job queue. This is a bulk version of
    # TerminateJob. Jobs that are in the `STARTING` or `RUNNING` state are
    # terminated, which causes them to transition to `FAILED`. Jobs that
    # have not progressed to the `STARTING` state are cancelled.
    #
    # Batch reports the result for each job individually in the response.
    # Jobs that were processed successfully are reported in the `successful`
    # list. Jobs that encountered errors are reported in the `errors` list.
    # The response returns an HTTP status code of `200` even when some jobs
    # encountered errors, so check the `errors` list. Jobs that can't be
    # found are treated as successfully processed.
    #
    # **Important:**
    #
    # This operation requires `batch:TerminateJob` permission for each job
    # in the request. There is no separate `batch:TerminateJobs` IAM action.
    # If a caller's IAM policy grants `batch:TerminateJob`, they can use
    # both the singular TerminateJob and bulk `TerminateJobs` operations.
    rest_operation terminate_jobs, "TerminateJobs", ::AWS::Batch::TerminateJobsRequest, ::AWS::Batch::TerminateJobsResponse, "POST", "/v1/terminatejobs",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Terminates a service job in a job queue.
    rest_operation terminate_service_job, "TerminateServiceJob", ::AWS::Batch::TerminateServiceJobRequest, ::AWS::Batch::TerminateServiceJobResponse, "POST", "/v1/terminateservicejob",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Terminates up to 50 service jobs in a job queue. This is a bulk
    # version of TerminateServiceJob.
    #
    # Batch reports the result for each service job individually in the
    # response. Service jobs that were processed successfully are reported
    # in the `successful` list. Service jobs that encountered errors are
    # reported in the `errors` list. The response returns an HTTP status
    # code of `200` even when some service jobs encountered errors, so check
    # the `errors` list. Service jobs that can't be found are treated as
    # successfully processed.
    #
    # **Important:**
    #
    # This operation requires `batch:TerminateServiceJob` permission for
    # each service job in the request. There is no separate
    # `batch:TerminateServiceJobs` IAM action. If a caller's IAM policy
    # grants `batch:TerminateServiceJob`, they can use both the singular
    # `TerminateServiceJob` and bulk `TerminateServiceJobs` operations.
    rest_operation terminate_service_jobs, "TerminateServiceJobs", ::AWS::Batch::TerminateServiceJobsRequest, ::AWS::Batch::TerminateServiceJobsResponse, "POST", "/v1/terminateservicejobs",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Deletes specified tags from an Batch resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Batch::UntagResourceRequest, ::AWS::Batch::UntagResourceResponse, "DELETE", "/v1/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [ClientException, ServerException]

    # Updates an Batch compute environment.
    rest_operation update_compute_environment, "UpdateComputeEnvironment", ::AWS::Batch::UpdateComputeEnvironmentRequest, ::AWS::Batch::UpdateComputeEnvironmentResponse, "POST", "/v1/updatecomputeenvironment",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Updates a consumable resource.
    rest_operation update_consumable_resource, "UpdateConsumableResource", ::AWS::Batch::UpdateConsumableResourceRequest, ::AWS::Batch::UpdateConsumableResourceResponse, "POST", "/v1/updateconsumableresource",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException],
      idempotency_token: true

    # Updates a job queue.
    rest_operation update_job_queue, "UpdateJobQueue", ::AWS::Batch::UpdateJobQueueRequest, ::AWS::Batch::UpdateJobQueueResponse, "POST", "/v1/updatejobqueue",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Updates a quota share.
    rest_operation update_quota_share, "UpdateQuotaShare", ::AWS::Batch::UpdateQuotaShareRequest, ::AWS::Batch::UpdateQuotaShareResponse, "POST", "/v1/updatequotashare",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Updates a scheduling policy.
    rest_operation update_scheduling_policy, "UpdateSchedulingPolicy", ::AWS::Batch::UpdateSchedulingPolicyRequest, ::AWS::Batch::UpdateSchedulingPolicyResponse, "POST", "/v1/updateschedulingpolicy",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Updates a service environment. You can update the state of a service
    # environment from `ENABLED` to `DISABLED` to prevent new service jobs
    # from being placed in the service environment.
    rest_operation update_service_environment, "UpdateServiceEnvironment", ::AWS::Batch::UpdateServiceEnvironmentRequest, ::AWS::Batch::UpdateServiceEnvironmentResponse, "POST", "/v1/updateserviceenvironment",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    # Updates the priority of a specified service job in an Batch job queue.
    rest_operation update_service_job, "UpdateServiceJob", ::AWS::Batch::UpdateServiceJobRequest, ::AWS::Batch::UpdateServiceJobResponse, "POST", "/v1/updateservicejob",
      body: input.to_json, content_type: "application/json",
      errors: [ClientException, ServerException]

    def describe_compute_environments_pages(input : DescribeComputeEnvironmentsRequest) : ::Iterator(DescribeComputeEnvironmentsResponse)
      Paginators::DescribeComputeEnvironments.new(self, input)
    end

    define_kwargs_overload(:describe_compute_environments_pages, DescribeComputeEnvironmentsRequest, ::Iterator(DescribeComputeEnvironmentsResponse))

    def describe_compute_environments_each_item(input : DescribeComputeEnvironmentsRequest) : ::Iterator(ComputeEnvironmentDetail)
      describe_compute_environments_pages(input).flat_map do |page|
        page.compute_environments || ::Array(ComputeEnvironmentDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_compute_environments_each_item, DescribeComputeEnvironmentsRequest, ::Iterator(ComputeEnvironmentDetail))

    def describe_job_definitions_pages(input : DescribeJobDefinitionsRequest) : ::Iterator(DescribeJobDefinitionsResponse)
      Paginators::DescribeJobDefinitions.new(self, input)
    end

    define_kwargs_overload(:describe_job_definitions_pages, DescribeJobDefinitionsRequest, ::Iterator(DescribeJobDefinitionsResponse))

    def describe_job_definitions_each_item(input : DescribeJobDefinitionsRequest) : ::Iterator(JobDefinition)
      describe_job_definitions_pages(input).flat_map do |page|
        page.job_definitions || ::Array(JobDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_job_definitions_each_item, DescribeJobDefinitionsRequest, ::Iterator(JobDefinition))

    def describe_job_queues_pages(input : DescribeJobQueuesRequest) : ::Iterator(DescribeJobQueuesResponse)
      Paginators::DescribeJobQueues.new(self, input)
    end

    define_kwargs_overload(:describe_job_queues_pages, DescribeJobQueuesRequest, ::Iterator(DescribeJobQueuesResponse))

    def describe_job_queues_each_item(input : DescribeJobQueuesRequest) : ::Iterator(JobQueueDetail)
      describe_job_queues_pages(input).flat_map do |page|
        page.job_queues || ::Array(JobQueueDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_job_queues_each_item, DescribeJobQueuesRequest, ::Iterator(JobQueueDetail))

    def describe_service_environments_pages(input : DescribeServiceEnvironmentsRequest) : ::Iterator(DescribeServiceEnvironmentsResponse)
      Paginators::DescribeServiceEnvironments.new(self, input)
    end

    define_kwargs_overload(:describe_service_environments_pages, DescribeServiceEnvironmentsRequest, ::Iterator(DescribeServiceEnvironmentsResponse))

    def describe_service_environments_each_item(input : DescribeServiceEnvironmentsRequest) : ::Iterator(ServiceEnvironmentDetail)
      describe_service_environments_pages(input).flat_map do |page|
        page.service_environments || ::Array(ServiceEnvironmentDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_service_environments_each_item, DescribeServiceEnvironmentsRequest, ::Iterator(ServiceEnvironmentDetail))

    def list_consumable_resources_pages(input : ListConsumableResourcesRequest) : ::Iterator(ListConsumableResourcesResponse)
      Paginators::ListConsumableResources.new(self, input)
    end

    define_kwargs_overload(:list_consumable_resources_pages, ListConsumableResourcesRequest, ::Iterator(ListConsumableResourcesResponse))

    def list_consumable_resources_each_item(input : ListConsumableResourcesRequest) : ::Iterator(ConsumableResourceSummary)
      list_consumable_resources_pages(input).flat_map do |page|
        page.consumable_resources || ::Array(ConsumableResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_consumable_resources_each_item, ListConsumableResourcesRequest, ::Iterator(ConsumableResourceSummary))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(JobSummary)
      list_jobs_pages(input).flat_map do |page|
        page.job_summary_list || ::Array(JobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(JobSummary))

    def list_jobs_by_consumable_resource_pages(input : ListJobsByConsumableResourceRequest) : ::Iterator(ListJobsByConsumableResourceResponse)
      Paginators::ListJobsByConsumableResource.new(self, input)
    end

    define_kwargs_overload(:list_jobs_by_consumable_resource_pages, ListJobsByConsumableResourceRequest, ::Iterator(ListJobsByConsumableResourceResponse))

    def list_jobs_by_consumable_resource_each_item(input : ListJobsByConsumableResourceRequest) : ::Iterator(ListJobsByConsumableResourceSummary)
      list_jobs_by_consumable_resource_pages(input).flat_map do |page|
        page.jobs || ::Array(ListJobsByConsumableResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_by_consumable_resource_each_item, ListJobsByConsumableResourceRequest, ::Iterator(ListJobsByConsumableResourceSummary))

    def list_quota_shares_pages(input : ListQuotaSharesRequest) : ::Iterator(ListQuotaSharesResponse)
      Paginators::ListQuotaShares.new(self, input)
    end

    define_kwargs_overload(:list_quota_shares_pages, ListQuotaSharesRequest, ::Iterator(ListQuotaSharesResponse))

    def list_quota_shares_each_item(input : ListQuotaSharesRequest) : ::Iterator(QuotaShareDetail)
      list_quota_shares_pages(input).flat_map do |page|
        page.quota_shares || ::Array(QuotaShareDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_quota_shares_each_item, ListQuotaSharesRequest, ::Iterator(QuotaShareDetail))

    def list_scheduling_policies_pages(input : ListSchedulingPoliciesRequest) : ::Iterator(ListSchedulingPoliciesResponse)
      Paginators::ListSchedulingPolicies.new(self, input)
    end

    define_kwargs_overload(:list_scheduling_policies_pages, ListSchedulingPoliciesRequest, ::Iterator(ListSchedulingPoliciesResponse))

    def list_scheduling_policies_each_item(input : ListSchedulingPoliciesRequest) : ::Iterator(SchedulingPolicyListingDetail)
      list_scheduling_policies_pages(input).flat_map do |page|
        page.scheduling_policies || ::Array(SchedulingPolicyListingDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scheduling_policies_each_item, ListSchedulingPoliciesRequest, ::Iterator(SchedulingPolicyListingDetail))

    def list_service_jobs_pages(input : ListServiceJobsRequest) : ::Iterator(ListServiceJobsResponse)
      Paginators::ListServiceJobs.new(self, input)
    end

    define_kwargs_overload(:list_service_jobs_pages, ListServiceJobsRequest, ::Iterator(ListServiceJobsResponse))

    def list_service_jobs_each_item(input : ListServiceJobsRequest) : ::Iterator(ServiceJobSummary)
      list_service_jobs_pages(input).flat_map do |page|
        page.job_summary_list || ::Array(ServiceJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_jobs_each_item, ListServiceJobsRequest, ::Iterator(ServiceJobSummary))
    OPERATIONS = {
      {name: :cancel_job, input: CancelJobRequest, output: CancelJobResponse, kind: :request},
      {name: :cancel_jobs, input: CancelJobsRequest, output: CancelJobsResponse, kind: :request},
      {name: :create_compute_environment, input: CreateComputeEnvironmentRequest, output: CreateComputeEnvironmentResponse, kind: :request},
      {name: :create_consumable_resource, input: CreateConsumableResourceRequest, output: CreateConsumableResourceResponse, kind: :request},
      {name: :create_job_queue, input: CreateJobQueueRequest, output: CreateJobQueueResponse, kind: :request},
      {name: :create_quota_share, input: CreateQuotaShareRequest, output: CreateQuotaShareResponse, kind: :request},
      {name: :create_scheduling_policy, input: CreateSchedulingPolicyRequest, output: CreateSchedulingPolicyResponse, kind: :request},
      {name: :create_service_environment, input: CreateServiceEnvironmentRequest, output: CreateServiceEnvironmentResponse, kind: :request},
      {name: :delete_compute_environment, input: DeleteComputeEnvironmentRequest, output: DeleteComputeEnvironmentResponse, kind: :request},
      {name: :delete_consumable_resource, input: DeleteConsumableResourceRequest, output: DeleteConsumableResourceResponse, kind: :request},
      {name: :delete_job_queue, input: DeleteJobQueueRequest, output: DeleteJobQueueResponse, kind: :request},
      {name: :delete_quota_share, input: DeleteQuotaShareRequest, output: DeleteQuotaShareResponse, kind: :request},
      {name: :delete_scheduling_policy, input: DeleteSchedulingPolicyRequest, output: DeleteSchedulingPolicyResponse, kind: :request},
      {name: :delete_service_environment, input: DeleteServiceEnvironmentRequest, output: DeleteServiceEnvironmentResponse, kind: :request},
      {name: :deregister_job_definition, input: DeregisterJobDefinitionRequest, output: DeregisterJobDefinitionResponse, kind: :request},
      {name: :describe_compute_environments, input: DescribeComputeEnvironmentsRequest, output: DescribeComputeEnvironmentsResponse, kind: :request},
      {name: :describe_consumable_resource, input: DescribeConsumableResourceRequest, output: DescribeConsumableResourceResponse, kind: :request},
      {name: :describe_job_definitions, input: DescribeJobDefinitionsRequest, output: DescribeJobDefinitionsResponse, kind: :request},
      {name: :describe_job_queues, input: DescribeJobQueuesRequest, output: DescribeJobQueuesResponse, kind: :request},
      {name: :describe_jobs, input: DescribeJobsRequest, output: DescribeJobsResponse, kind: :request},
      {name: :describe_quota_share, input: DescribeQuotaShareRequest, output: DescribeQuotaShareResponse, kind: :request},
      {name: :describe_scheduling_policies, input: DescribeSchedulingPoliciesRequest, output: DescribeSchedulingPoliciesResponse, kind: :request},
      {name: :describe_service_environments, input: DescribeServiceEnvironmentsRequest, output: DescribeServiceEnvironmentsResponse, kind: :request},
      {name: :describe_service_job, input: DescribeServiceJobRequest, output: DescribeServiceJobResponse, kind: :request},
      {name: :get_job_queue_snapshot, input: GetJobQueueSnapshotRequest, output: GetJobQueueSnapshotResponse, kind: :request},
      {name: :list_consumable_resources, input: ListConsumableResourcesRequest, output: ListConsumableResourcesResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_jobs_by_consumable_resource, input: ListJobsByConsumableResourceRequest, output: ListJobsByConsumableResourceResponse, kind: :request},
      {name: :list_quota_shares, input: ListQuotaSharesRequest, output: ListQuotaSharesResponse, kind: :request},
      {name: :list_scheduling_policies, input: ListSchedulingPoliciesRequest, output: ListSchedulingPoliciesResponse, kind: :request},
      {name: :list_service_jobs, input: ListServiceJobsRequest, output: ListServiceJobsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :register_job_definition, input: RegisterJobDefinitionRequest, output: RegisterJobDefinitionResponse, kind: :request},
      {name: :submit_job, input: SubmitJobRequest, output: SubmitJobResponse, kind: :request},
      {name: :submit_service_job, input: SubmitServiceJobRequest, output: SubmitServiceJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :terminate_job, input: TerminateJobRequest, output: TerminateJobResponse, kind: :request},
      {name: :terminate_jobs, input: TerminateJobsRequest, output: TerminateJobsResponse, kind: :request},
      {name: :terminate_service_job, input: TerminateServiceJobRequest, output: TerminateServiceJobResponse, kind: :request},
      {name: :terminate_service_jobs, input: TerminateServiceJobsRequest, output: TerminateServiceJobsResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_compute_environment, input: UpdateComputeEnvironmentRequest, output: UpdateComputeEnvironmentResponse, kind: :request},
      {name: :update_consumable_resource, input: UpdateConsumableResourceRequest, output: UpdateConsumableResourceResponse, kind: :request},
      {name: :update_job_queue, input: UpdateJobQueueRequest, output: UpdateJobQueueResponse, kind: :request},
      {name: :update_quota_share, input: UpdateQuotaShareRequest, output: UpdateQuotaShareResponse, kind: :request},
      {name: :update_scheduling_policy, input: UpdateSchedulingPolicyRequest, output: UpdateSchedulingPolicyResponse, kind: :request},
      {name: :update_service_environment, input: UpdateServiceEnvironmentRequest, output: UpdateServiceEnvironmentResponse, kind: :request},
      {name: :update_service_job, input: UpdateServiceJobRequest, output: UpdateServiceJobResponse, kind: :request},
    }
  end
end
