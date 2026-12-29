require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Drs
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "drs", sdk_id: "drs")
    end

    # Cancels an in-progress Recovery Plan execution. Remaining steps are
    # skipped.
    rest_operation cancel_recovery_plan_execution, "CancelRecoveryPlanExecution", ::AWS::Drs::CancelRecoveryPlanExecutionRequest, ::AWS::Drs::CancelRecoveryPlanExecutionResponse, "POST", "/CancelRecoveryPlanExecution",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Create an extended source server in the target Account based on the
    # source server in staging account.
    rest_operation create_extended_source_server, "CreateExtendedSourceServer", ::AWS::Drs::CreateExtendedSourceServerRequest, ::AWS::Drs::CreateExtendedSourceServerResponse, "POST", "/CreateExtendedSourceServer",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a step in a Recovery Plan. A step is either `SERVER` type
    # (servers to recover in parallel) or `WAIT` type (timed pause between
    # steps).
    rest_operation create_recovery_plan_step, "CreateRecoveryPlanStep", ::AWS::Drs::CreateRecoveryPlanStepRequest, ::AWS::Drs::CreateRecoveryPlanStepResponse, "POST", "/CreateRecoveryPlanStep",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException, ValidationException],
      idempotency_token: true

    # Deletes a resource launch action.
    rest_operation delete_launch_action, "DeleteLaunchAction", ::AWS::Drs::DeleteLaunchActionRequest, ::AWS::Drs::DeleteLaunchActionResponse, "POST", "/DeleteLaunchAction",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Deletes a Recovery Plan. Cannot delete a plan that has an execution in
    # a non-terminal status (`CREATED`, `IN_PROGRESS`).
    rest_operation delete_recovery_plan, "DeleteRecoveryPlan", ::AWS::Drs::DeleteRecoveryPlanRequest, ::AWS::Drs::DeleteRecoveryPlanResponse, "POST", "/DeleteRecoveryPlan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Deletes a Recovery Plan execution record. Must be in a terminal
    # status.
    rest_operation delete_recovery_plan_execution, "DeleteRecoveryPlanExecution", ::AWS::Drs::DeleteRecoveryPlanExecutionRequest, ::AWS::Drs::DeleteRecoveryPlanExecutionResponse, "POST", "/DeleteRecoveryPlanExecution",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Deletes a step from a Recovery Plan.
    rest_operation delete_recovery_plan_step, "DeleteRecoveryPlanStep", ::AWS::Drs::DeleteRecoveryPlanStepRequest, ::AWS::Drs::DeleteRecoveryPlanStepResponse, "POST", "/DeleteRecoveryPlanStep",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Gets a Recovery Plan by ARN.
    rest_operation get_recovery_plan, "GetRecoveryPlan", ::AWS::Drs::GetRecoveryPlanRequest, ::AWS::Drs::GetRecoveryPlanResponse, "POST", "/GetRecoveryPlan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets the details of a Recovery Plan execution.
    rest_operation get_recovery_plan_execution, "GetRecoveryPlanExecution", ::AWS::Drs::GetRecoveryPlanExecutionRequest, ::AWS::Drs::GetRecoveryPlanExecutionResponse, "POST", "/GetRecoveryPlanExecution",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets the details of a step within a Recovery Plan execution.
    rest_operation get_recovery_plan_execution_step, "GetRecoveryPlanExecutionStep", ::AWS::Drs::GetRecoveryPlanExecutionStepRequest, ::AWS::Drs::GetRecoveryPlanExecutionStepResponse, "POST", "/GetRecoveryPlanExecutionStep",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Gets a Recovery Plan step by ARN.
    rest_operation get_recovery_plan_step, "GetRecoveryPlanStep", ::AWS::Drs::GetRecoveryPlanStepRequest, ::AWS::Drs::GetRecoveryPlanStepResponse, "POST", "/GetRecoveryPlanStep",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Initialize Elastic Disaster Recovery.
    rest_operation initialize_service, "InitializeService", ::AWS::Drs::InitializeServiceRequest, ::AWS::Drs::InitializeServiceResponse, "POST", "/InitializeService",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of source servers on a staging account that are
    # extensible, which means that: a. The source server is not already
    # extended into this Account. b. The source server on the Account
    # we’re reading from is not an extension of another source server.
    rest_operation list_extensible_source_servers, "ListExtensibleSourceServers", ::AWS::Drs::ListExtensibleSourceServersRequest, ::AWS::Drs::ListExtensibleSourceServersResponse, "POST", "/ListExtensibleSourceServers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists resource launch actions.
    rest_operation list_launch_actions, "ListLaunchActions", ::AWS::Drs::ListLaunchActionsRequest, ::AWS::Drs::ListLaunchActionsResponse, "POST", "/ListLaunchActions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException]

    # Lists executions of Recovery Plans, optionally filtered by plan or
    # status.
    rest_operation list_recovery_plan_executions, "ListRecoveryPlanExecutions", ::AWS::Drs::ListRecoveryPlanExecutionsRequest, ::AWS::Drs::ListRecoveryPlanExecutionsResponse, "POST", "/ListRecoveryPlanExecutions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Lists all steps within a Recovery Plan execution.
    rest_operation list_recovery_plan_execution_steps, "ListRecoveryPlanExecutionSteps", ::AWS::Drs::ListRecoveryPlanExecutionStepsRequest, ::AWS::Drs::ListRecoveryPlanExecutionStepsResponse, "POST", "/ListRecoveryPlanExecutionSteps",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Lists all Recovery Plans in the account.
    rest_operation list_recovery_plans, "ListRecoveryPlans", ::AWS::Drs::ListRecoveryPlansRequest, ::AWS::Drs::ListRecoveryPlansResponse, "POST", "/ListRecoveryPlans",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Lists all steps in a Recovery Plan.
    rest_operation list_recovery_plan_steps, "ListRecoveryPlanSteps", ::AWS::Drs::ListRecoveryPlanStepsRequest, ::AWS::Drs::ListRecoveryPlanStepsResponse, "POST", "/ListRecoveryPlanSteps",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Returns an array of staging accounts for existing extended source
    # servers.
    rest_operation list_staging_accounts, "ListStagingAccounts", ::AWS::Drs::ListStagingAccountsRequest, ::AWS::Drs::ListStagingAccountsResponse, "GET", "/ListStagingAccounts",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UninitializedAccountException, ValidationException]

    # List all tags for your Elastic Disaster Recovery resources.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Drs::ListTagsForResourceRequest, ::AWS::Drs::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Puts a resource launch action.
    rest_operation put_launch_action, "PutLaunchAction", ::AWS::Drs::PutLaunchActionRequest, ::AWS::Drs::PutLaunchActionResponse, "POST", "/PutLaunchAction",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Reorders steps in a Recovery Plan. Accepts a complete ordered list of
    # step ARNs.
    rest_operation reorder_recovery_plan_steps, "ReorderRecoveryPlanSteps", ::AWS::Drs::ReorderRecoveryPlanStepsRequest, ::AWS::Drs::ReorderRecoveryPlanStepsResponse, "POST", "/ReorderRecoveryPlanSteps",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Retries a failed `SERVER` type execution step.
    rest_operation retry_recovery_plan_execution_step, "RetryRecoveryPlanExecutionStep", ::AWS::Drs::RetryRecoveryPlanExecutionStepRequest, ::AWS::Drs::RetryRecoveryPlanExecutionStepResponse, "POST", "/RetryRecoveryPlanExecutionStep",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Adds or overwrites only the specified tags for the specified Elastic
    # Disaster Recovery resource or resources. When you specify an existing
    # tag key, the value is overwritten with the new value. Each resource
    # can have a maximum of 50 tags. Each tag consists of a key and optional
    # value.
    rest_operation tag_resource, "TagResource", ::AWS::Drs::TagResourceRequest, nil, "POST", "/tags/{resourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified set of tags from the specified set of Elastic
    # Disaster Recovery resources.
    rest_operation untag_resource, "UntagResource", ::AWS::Drs::UntagResourceRequest, nil, "DELETE", "/tags/{resourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a Recovery Plan's name or description.
    rest_operation update_recovery_plan, "UpdateRecoveryPlan", ::AWS::Drs::UpdateRecoveryPlanRequest, ::AWS::Drs::UpdateRecoveryPlanResponse, "POST", "/UpdateRecoveryPlan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an execution step. Supports two actions: (1) skip a step that
    # is in `NOT_STARTED` or `FAILED` status; (2) update the wait duration
    # of a `WAIT` type step that is in `NOT_STARTED` status.
    rest_operation update_recovery_plan_execution_step, "UpdateRecoveryPlanExecutionStep", ::AWS::Drs::UpdateRecoveryPlanExecutionStepRequest, ::AWS::Drs::UpdateRecoveryPlanExecutionStepResponse, "POST", "/UpdateRecoveryPlanExecutionStep",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Updates a Recovery Plan step's name or configuration. Step type is
    # immutable.
    rest_operation update_recovery_plan_step, "UpdateRecoveryPlanStep", ::AWS::Drs::UpdateRecoveryPlanStepRequest, ::AWS::Drs::UpdateRecoveryPlanStepResponse, "POST", "/UpdateRecoveryPlanStep",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Deletes a single Job by ID.
    rest_operation delete_job, "DeleteJob", ::AWS::Drs::DeleteJobRequest, ::AWS::Drs::DeleteJobResponse, "POST", "/DeleteJob",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException]

    # Returns a list of Jobs. Use the JobsID and fromDate and toDate filters
    # to limit which jobs are returned. The response is sorted by
    # creationDataTime - latest date first. Jobs are created by the
    # StartRecovery, TerminateRecoveryInstances and StartFailbackLaunch
    # APIs. Jobs are also created by DiagnosticLaunch and
    # TerminateDiagnosticInstances, which are APIs available only to
    # *Support* and only used in response to relevant support tickets.
    rest_operation describe_jobs, "DescribeJobs", ::AWS::Drs::DescribeJobsRequest, ::AWS::Drs::DescribeJobsResponse, "POST", "/DescribeJobs",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a detailed Job log with pagination.
    rest_operation describe_job_log_items, "DescribeJobLogItems", ::AWS::Drs::DescribeJobLogItemsRequest, ::AWS::Drs::DescribeJobLogItemsResponse, "POST", "/DescribeJobLogItems",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Creates a new Launch Configuration Template.
    rest_operation create_launch_configuration_template, "CreateLaunchConfigurationTemplate", ::AWS::Drs::CreateLaunchConfigurationTemplateRequest, ::AWS::Drs::CreateLaunchConfigurationTemplateResponse, "POST", "/CreateLaunchConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing Launch Configuration Template by ID.
    rest_operation update_launch_configuration_template, "UpdateLaunchConfigurationTemplate", ::AWS::Drs::UpdateLaunchConfigurationTemplateRequest, ::AWS::Drs::UpdateLaunchConfigurationTemplateResponse, "POST", "/UpdateLaunchConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a single Launch Configuration Template by ID.
    rest_operation delete_launch_configuration_template, "DeleteLaunchConfigurationTemplate", ::AWS::Drs::DeleteLaunchConfigurationTemplateRequest, ::AWS::Drs::DeleteLaunchConfigurationTemplateResponse, "POST", "/DeleteLaunchConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException]

    # Lists all Launch Configuration Templates, filtered by Launch
    # Configuration Template IDs
    rest_operation describe_launch_configuration_templates, "DescribeLaunchConfigurationTemplates", ::AWS::Drs::DescribeLaunchConfigurationTemplatesRequest, ::AWS::Drs::DescribeLaunchConfigurationTemplatesResponse, "POST", "/DescribeLaunchConfigurationTemplates",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all Recovery Instances or multiple Recovery Instances by ID.
    rest_operation describe_recovery_instances, "DescribeRecoveryInstances", ::AWS::Drs::DescribeRecoveryInstancesRequest, ::AWS::Drs::DescribeRecoveryInstancesResponse, "POST", "/DescribeRecoveryInstances",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Deletes a single Recovery Instance by ID. This deletes the Recovery
    # Instance resource from Elastic Disaster Recovery. The Recovery
    # Instance must be disconnected first in order to delete it.
    rest_operation delete_recovery_instance, "DeleteRecoveryInstance", ::AWS::Drs::DeleteRecoveryInstanceRequest, nil, "POST", "/DeleteRecoveryInstance", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, UninitializedAccountException]

    # Disconnect a Recovery Instance from Elastic Disaster Recovery. Data
    # replication is stopped immediately. All AWS resources created by
    # Elastic Disaster Recovery for enabling the replication of the Recovery
    # Instance will be terminated / deleted within 90 minutes. If the agent
    # on the Recovery Instance has not been prevented from communicating
    # with the Elastic Disaster Recovery service, then it will receive a
    # command to uninstall itself (within approximately 10 minutes). The
    # following properties of the Recovery Instance will be changed
    # immediately: dataReplicationInfo.dataReplicationState will be set to
    # DISCONNECTED; The totalStorageBytes property for each of
    # dataReplicationInfo.replicatedDisks will be set to zero;
    # dataReplicationInfo.lagDuration and dataReplicationInfo.lagDuration
    # will be nullified.
    rest_operation disconnect_recovery_instance, "DisconnectRecoveryInstance", ::AWS::Drs::DisconnectRecoveryInstanceRequest, nil, "POST", "/DisconnectRecoveryInstance", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException]

    # Lists all Failback ReplicationConfigurations, filtered by Recovery
    # Instance ID.
    rest_operation get_failback_replication_configuration, "GetFailbackReplicationConfiguration", ::AWS::Drs::GetFailbackReplicationConfigurationRequest, ::AWS::Drs::GetFailbackReplicationConfigurationResponse, "POST", "/GetFailbackReplicationConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException]

    # Start replication to origin / target region - applies only to
    # protected instances that originated in EC2. For recovery instances on
    # target region - starts replication back to origin region. For failback
    # instances on origin region - starts replication to target region to
    # re-protect them.
    rest_operation reverse_replication, "ReverseReplication", ::AWS::Drs::ReverseReplicationRequest, ::AWS::Drs::ReverseReplicationResponse, "POST", "/ReverseReplication",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Stops the failback process for a specified Recovery Instance. This
    # changes the Failback State of the Recovery Instance back to
    # FAILBACK_NOT_STARTED.
    rest_operation stop_failback, "StopFailback", ::AWS::Drs::StopFailbackRequest, nil, "POST", "/StopFailback", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException]

    # Allows you to update the failback replication configuration of a
    # Recovery Instance by ID.
    rest_operation update_failback_replication_configuration, "UpdateFailbackReplicationConfiguration", ::AWS::Drs::UpdateFailbackReplicationConfigurationRequest, nil, "POST", "/UpdateFailbackReplicationConfiguration", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException]

    # Initiates a Job for launching the machine that is being failed back to
    # from the specified Recovery Instance. This will run conversion on the
    # failback client and will reboot your machine, thus completing the
    # failback process.
    rest_operation start_failback_launch, "StartFailbackLaunch", ::AWS::Drs::StartFailbackLaunchRequest, ::AWS::Drs::StartFailbackLaunchResponse, "POST", "/StartFailbackLaunch",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Initiates a Job for terminating the EC2 resources associated with the
    # specified Recovery Instances, and then will delete the Recovery
    # Instances from the Elastic Disaster Recovery service.
    rest_operation terminate_recovery_instances, "TerminateRecoveryInstances", ::AWS::Drs::TerminateRecoveryInstancesRequest, ::AWS::Drs::TerminateRecoveryInstancesResponse, "POST", "/TerminateRecoveryInstances",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Creates a Recovery Plan to orchestrate multi-server disaster recovery.
    rest_operation create_recovery_plan, "CreateRecoveryPlan", ::AWS::Drs::CreateRecoveryPlanRequest, ::AWS::Drs::CreateRecoveryPlanResponse, "POST", "/CreateRecoveryPlan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Starts executing a Recovery Plan in `DRILL` or `RECOVERY` mode. A plan
    # cannot have more than one execution in a non-terminal status at a
    # time.
    rest_operation start_recovery_plan_execution, "StartRecoveryPlanExecution", ::AWS::Drs::StartRecoveryPlanExecutionRequest, ::AWS::Drs::StartRecoveryPlanExecutionResponse, "POST", "/StartRecoveryPlanExecution",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a new ReplicationConfigurationTemplate.
    rest_operation create_replication_configuration_template, "CreateReplicationConfigurationTemplate", ::AWS::Drs::CreateReplicationConfigurationTemplateRequest, ::AWS::Drs::ReplicationConfigurationTemplate, "POST", "/CreateReplicationConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a ReplicationConfigurationTemplate by ID.
    rest_operation update_replication_configuration_template, "UpdateReplicationConfigurationTemplate", ::AWS::Drs::UpdateReplicationConfigurationTemplateRequest, ::AWS::Drs::ReplicationConfigurationTemplate, "POST", "/UpdateReplicationConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a single Replication Configuration Template by ID
    rest_operation delete_replication_configuration_template, "DeleteReplicationConfigurationTemplate", ::AWS::Drs::DeleteReplicationConfigurationTemplateRequest, ::AWS::Drs::DeleteReplicationConfigurationTemplateResponse, "POST", "/DeleteReplicationConfigurationTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException]

    # Lists all ReplicationConfigurationTemplates, filtered by Source Server
    # IDs.
    rest_operation describe_replication_configuration_templates, "DescribeReplicationConfigurationTemplates", ::AWS::Drs::DescribeReplicationConfigurationTemplatesRequest, ::AWS::Drs::DescribeReplicationConfigurationTemplatesResponse, "POST", "/DescribeReplicationConfigurationTemplates",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Create a new Source Network resource for a provided VPC ID.
    rest_operation create_source_network, "CreateSourceNetwork", ::AWS::Drs::CreateSourceNetworkRequest, ::AWS::Drs::CreateSourceNetworkResponse, "POST", "/CreateSourceNetwork",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Delete Source Network resource.
    rest_operation delete_source_network, "DeleteSourceNetwork", ::AWS::Drs::DeleteSourceNetworkRequest, ::AWS::Drs::DeleteSourceNetworkResponse, "POST", "/DeleteSourceNetwork",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException]

    # Lists all Source Networks or multiple Source Networks filtered by ID.
    rest_operation describe_source_networks, "DescribeSourceNetworks", ::AWS::Drs::DescribeSourceNetworksRequest, ::AWS::Drs::DescribeSourceNetworksResponse, "POST", "/DescribeSourceNetworks",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Associate a Source Network to an existing CloudFormation Stack and
    # modify launch templates to use this network. Can be used for reverting
    # to previously deployed CloudFormation stacks.
    rest_operation associate_source_network_stack, "AssociateSourceNetworkStack", ::AWS::Drs::AssociateSourceNetworkStackRequest, ::AWS::Drs::AssociateSourceNetworkStackResponse, "POST", "/AssociateSourceNetworkStack",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Export the Source Network CloudFormation template to an S3 bucket.
    rest_operation export_source_network_cfn_template, "ExportSourceNetworkCfnTemplate", ::AWS::Drs::ExportSourceNetworkCfnTemplateRequest, ::AWS::Drs::ExportSourceNetworkCfnTemplateResponse, "POST", "/ExportSourceNetworkCfnTemplate",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Starts replication for a Source Network. This action would make the
    # Source Network protected.
    rest_operation start_source_network_replication, "StartSourceNetworkReplication", ::AWS::Drs::StartSourceNetworkReplicationRequest, ::AWS::Drs::StartSourceNetworkReplicationResponse, "POST", "/StartSourceNetworkReplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Stops replication for a Source Network. This action would make the
    # Source Network unprotected.
    rest_operation stop_source_network_replication, "StopSourceNetworkReplication", ::AWS::Drs::StopSourceNetworkReplicationRequest, ::AWS::Drs::StopSourceNetworkReplicationResponse, "POST", "/StopSourceNetworkReplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deploy VPC for the specified Source Network and modify launch
    # templates to use this network. The VPC will be deployed using a
    # dedicated CloudFormation stack.
    rest_operation start_source_network_recovery, "StartSourceNetworkRecovery", ::AWS::Drs::StartSourceNetworkRecoveryRequest, ::AWS::Drs::StartSourceNetworkRecoveryResponse, "POST", "/StartSourceNetworkRecovery",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a single Source Server by ID. The Source Server must be
    # disconnected first.
    rest_operation delete_source_server, "DeleteSourceServer", ::AWS::Drs::DeleteSourceServerRequest, ::AWS::Drs::DeleteSourceServerResponse, "POST", "/DeleteSourceServer",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException]

    # Lists all Source Servers or multiple Source Servers filtered by ID.
    rest_operation describe_source_servers, "DescribeSourceServers", ::AWS::Drs::DescribeSourceServersRequest, ::AWS::Drs::DescribeSourceServersResponse, "POST", "/DescribeSourceServers",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all Recovery Snapshots for a single Source Server.
    rest_operation describe_recovery_snapshots, "DescribeRecoverySnapshots", ::AWS::Drs::DescribeRecoverySnapshotsRequest, ::AWS::Drs::DescribeRecoverySnapshotsResponse, "POST", "/DescribeRecoverySnapshots",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Disconnects a specific Source Server from Elastic Disaster Recovery.
    # Data replication is stopped immediately. All AWS resources created by
    # Elastic Disaster Recovery for enabling the replication of the Source
    # Server will be terminated / deleted within 90 minutes. You cannot
    # disconnect a Source Server if it has a Recovery Instance. If the agent
    # on the Source Server has not been prevented from communicating with
    # the Elastic Disaster Recovery service, then it will receive a command
    # to uninstall itself (within approximately 10 minutes). The following
    # properties of the SourceServer will be changed immediately:
    # dataReplicationInfo.dataReplicationState will be set to DISCONNECTED;
    # The totalStorageBytes property for each of
    # dataReplicationInfo.replicatedDisks will be set to zero;
    # dataReplicationInfo.lagDuration and dataReplicationInfo.lagDuration
    # will be nullified.
    rest_operation disconnect_source_server, "DisconnectSourceServer", ::AWS::Drs::DisconnectSourceServerRequest, ::AWS::Drs::SourceServer, "POST", "/DisconnectSourceServer",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Gets a LaunchConfiguration, filtered by Source Server IDs.
    rest_operation get_launch_configuration, "GetLaunchConfiguration", ::AWS::Drs::GetLaunchConfigurationRequest, ::AWS::Drs::LaunchConfiguration, "POST", "/GetLaunchConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException]

    # Gets a ReplicationConfiguration, filtered by Source Server ID.
    rest_operation get_replication_configuration, "GetReplicationConfiguration", ::AWS::Drs::GetReplicationConfigurationRequest, ::AWS::Drs::ReplicationConfiguration, "POST", "/GetReplicationConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # **Deprecated.** WARNING: RetryDataReplication is deprecated
    #
    # WARNING: RetryDataReplication is deprecated. Causes the data
    # replication initiation sequence to begin immediately upon next
    # Handshake for the specified Source Server ID, regardless of when the
    # previous initiation started. This command will work only if the Source
    # Server is stalled or is in a DISCONNECTED or STOPPED state.
    @[Deprecated("WARNING: RetryDataReplication is deprecated")]
    rest_operation retry_data_replication, "RetryDataReplication", ::AWS::Drs::RetryDataReplicationRequest, ::AWS::Drs::SourceServer, "POST", "/RetryDataReplication",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Starts replication for a stopped Source Server. This action would make
    # the Source Server protected again and restart billing for it.
    rest_operation start_replication, "StartReplication", ::AWS::Drs::StartReplicationRequest, ::AWS::Drs::StartReplicationResponse, "POST", "/StartReplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Stops replication for a Source Server. This action would make the
    # Source Server unprotected, delete its existing snapshots and stop
    # billing for it.
    rest_operation stop_replication, "StopReplication", ::AWS::Drs::StopReplicationRequest, ::AWS::Drs::StopReplicationResponse, "POST", "/StopReplication",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    # Updates a LaunchConfiguration by Source Server ID.
    rest_operation update_launch_configuration, "UpdateLaunchConfiguration", ::AWS::Drs::UpdateLaunchConfigurationRequest, ::AWS::Drs::LaunchConfiguration, "POST", "/UpdateLaunchConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException]

    # Allows you to update a ReplicationConfiguration by Source Server ID.
    rest_operation update_replication_configuration, "UpdateReplicationConfiguration", ::AWS::Drs::UpdateReplicationConfigurationRequest, ::AWS::Drs::ReplicationConfiguration, "POST", "/UpdateReplicationConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UninitializedAccountException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Launches Recovery Instances for the specified Source Servers. For each
    # Source Server you may choose a point in time snapshot to launch from,
    # or use an on demand snapshot.
    rest_operation start_recovery, "StartRecovery", ::AWS::Drs::StartRecoveryRequest, ::AWS::Drs::StartRecoveryResponse, "POST", "/StartRecovery",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UninitializedAccountException],
      traits: {response_contains_sensitive: true}

    def list_extensible_source_servers_pages(input : ListExtensibleSourceServersRequest) : ::Iterator(ListExtensibleSourceServersResponse)
      Paginators::ListExtensibleSourceServers.new(self, input)
    end

    define_kwargs_overload(:list_extensible_source_servers_pages, ListExtensibleSourceServersRequest, ::Iterator(ListExtensibleSourceServersResponse))

    def list_extensible_source_servers_each_item(input : ListExtensibleSourceServersRequest) : ::Iterator(StagingSourceServer)
      list_extensible_source_servers_pages(input).flat_map do |page|
        page.items || ::Array(StagingSourceServer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_extensible_source_servers_each_item, ListExtensibleSourceServersRequest, ::Iterator(StagingSourceServer))

    def list_launch_actions_pages(input : ListLaunchActionsRequest) : ::Iterator(ListLaunchActionsResponse)
      Paginators::ListLaunchActions.new(self, input)
    end

    define_kwargs_overload(:list_launch_actions_pages, ListLaunchActionsRequest, ::Iterator(ListLaunchActionsResponse))

    def list_launch_actions_each_item(input : ListLaunchActionsRequest) : ::Iterator(LaunchAction)
      list_launch_actions_pages(input).flat_map do |page|
        page.items || ::Array(LaunchAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_launch_actions_each_item, ListLaunchActionsRequest, ::Iterator(LaunchAction))

    def list_recovery_plan_executions_pages(input : ListRecoveryPlanExecutionsRequest) : ::Iterator(ListRecoveryPlanExecutionsResponse)
      Paginators::ListRecoveryPlanExecutions.new(self, input)
    end

    define_kwargs_overload(:list_recovery_plan_executions_pages, ListRecoveryPlanExecutionsRequest, ::Iterator(ListRecoveryPlanExecutionsResponse))

    def list_recovery_plan_executions_each_item(input : ListRecoveryPlanExecutionsRequest) : ::Iterator(RecoveryPlanExecutionSummary)
      list_recovery_plan_executions_pages(input).flat_map do |page|
        page.recovery_plan_executions || ::Array(RecoveryPlanExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recovery_plan_executions_each_item, ListRecoveryPlanExecutionsRequest, ::Iterator(RecoveryPlanExecutionSummary))

    def list_recovery_plan_execution_steps_pages(input : ListRecoveryPlanExecutionStepsRequest) : ::Iterator(ListRecoveryPlanExecutionStepsResponse)
      Paginators::ListRecoveryPlanExecutionSteps.new(self, input)
    end

    define_kwargs_overload(:list_recovery_plan_execution_steps_pages, ListRecoveryPlanExecutionStepsRequest, ::Iterator(ListRecoveryPlanExecutionStepsResponse))

    def list_recovery_plan_execution_steps_each_item(input : ListRecoveryPlanExecutionStepsRequest) : ::Iterator(RecoveryPlanExecutionStepSummary)
      list_recovery_plan_execution_steps_pages(input).flat_map do |page|
        page.recovery_plan_execution_steps || ::Array(RecoveryPlanExecutionStepSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recovery_plan_execution_steps_each_item, ListRecoveryPlanExecutionStepsRequest, ::Iterator(RecoveryPlanExecutionStepSummary))

    def list_recovery_plans_pages(input : ListRecoveryPlansRequest) : ::Iterator(ListRecoveryPlansResponse)
      Paginators::ListRecoveryPlans.new(self, input)
    end

    define_kwargs_overload(:list_recovery_plans_pages, ListRecoveryPlansRequest, ::Iterator(ListRecoveryPlansResponse))

    def list_recovery_plans_each_item(input : ListRecoveryPlansRequest) : ::Iterator(RecoveryPlanSummary)
      list_recovery_plans_pages(input).flat_map do |page|
        page.recovery_plans || ::Array(RecoveryPlanSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recovery_plans_each_item, ListRecoveryPlansRequest, ::Iterator(RecoveryPlanSummary))

    def list_recovery_plan_steps_pages(input : ListRecoveryPlanStepsRequest) : ::Iterator(ListRecoveryPlanStepsResponse)
      Paginators::ListRecoveryPlanSteps.new(self, input)
    end

    define_kwargs_overload(:list_recovery_plan_steps_pages, ListRecoveryPlanStepsRequest, ::Iterator(ListRecoveryPlanStepsResponse))

    def list_recovery_plan_steps_each_item(input : ListRecoveryPlanStepsRequest) : ::Iterator(RecoveryPlanStep)
      list_recovery_plan_steps_pages(input).flat_map do |page|
        page.recovery_plan_steps || ::Array(RecoveryPlanStep?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recovery_plan_steps_each_item, ListRecoveryPlanStepsRequest, ::Iterator(RecoveryPlanStep))

    def list_staging_accounts_pages(input : ListStagingAccountsRequest) : ::Iterator(ListStagingAccountsResponse)
      Paginators::ListStagingAccounts.new(self, input)
    end

    define_kwargs_overload(:list_staging_accounts_pages, ListStagingAccountsRequest, ::Iterator(ListStagingAccountsResponse))

    def list_staging_accounts_each_item(input : ListStagingAccountsRequest) : ::Iterator(Account)
      list_staging_accounts_pages(input).flat_map do |page|
        page.accounts || ::Array(Account?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_staging_accounts_each_item, ListStagingAccountsRequest, ::Iterator(Account))

    def describe_jobs_pages(input : DescribeJobsRequest) : ::Iterator(DescribeJobsResponse)
      Paginators::DescribeJobs.new(self, input)
    end

    define_kwargs_overload(:describe_jobs_pages, DescribeJobsRequest, ::Iterator(DescribeJobsResponse))

    def describe_jobs_each_item(input : DescribeJobsRequest) : ::Iterator(Job)
      describe_jobs_pages(input).flat_map do |page|
        page.items || ::Array(Job?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_jobs_each_item, DescribeJobsRequest, ::Iterator(Job))

    def describe_job_log_items_pages(input : DescribeJobLogItemsRequest) : ::Iterator(DescribeJobLogItemsResponse)
      Paginators::DescribeJobLogItems.new(self, input)
    end

    define_kwargs_overload(:describe_job_log_items_pages, DescribeJobLogItemsRequest, ::Iterator(DescribeJobLogItemsResponse))

    def describe_job_log_items_each_item(input : DescribeJobLogItemsRequest) : ::Iterator(JobLog)
      describe_job_log_items_pages(input).flat_map do |page|
        page.items || ::Array(JobLog?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_job_log_items_each_item, DescribeJobLogItemsRequest, ::Iterator(JobLog))

    def describe_launch_configuration_templates_pages(input : DescribeLaunchConfigurationTemplatesRequest) : ::Iterator(DescribeLaunchConfigurationTemplatesResponse)
      Paginators::DescribeLaunchConfigurationTemplates.new(self, input)
    end

    define_kwargs_overload(:describe_launch_configuration_templates_pages, DescribeLaunchConfigurationTemplatesRequest, ::Iterator(DescribeLaunchConfigurationTemplatesResponse))

    def describe_launch_configuration_templates_each_item(input : DescribeLaunchConfigurationTemplatesRequest) : ::Iterator(LaunchConfigurationTemplate)
      describe_launch_configuration_templates_pages(input).flat_map do |page|
        page.items || ::Array(LaunchConfigurationTemplate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_launch_configuration_templates_each_item, DescribeLaunchConfigurationTemplatesRequest, ::Iterator(LaunchConfigurationTemplate))

    def describe_recovery_instances_pages(input : DescribeRecoveryInstancesRequest) : ::Iterator(DescribeRecoveryInstancesResponse)
      Paginators::DescribeRecoveryInstances.new(self, input)
    end

    define_kwargs_overload(:describe_recovery_instances_pages, DescribeRecoveryInstancesRequest, ::Iterator(DescribeRecoveryInstancesResponse))

    def describe_recovery_instances_each_item(input : DescribeRecoveryInstancesRequest) : ::Iterator(RecoveryInstance)
      describe_recovery_instances_pages(input).flat_map do |page|
        page.items || ::Array(RecoveryInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_recovery_instances_each_item, DescribeRecoveryInstancesRequest, ::Iterator(RecoveryInstance))

    def describe_replication_configuration_templates_pages(input : DescribeReplicationConfigurationTemplatesRequest) : ::Iterator(DescribeReplicationConfigurationTemplatesResponse)
      Paginators::DescribeReplicationConfigurationTemplates.new(self, input)
    end

    define_kwargs_overload(:describe_replication_configuration_templates_pages, DescribeReplicationConfigurationTemplatesRequest, ::Iterator(DescribeReplicationConfigurationTemplatesResponse))

    def describe_replication_configuration_templates_each_item(input : DescribeReplicationConfigurationTemplatesRequest) : ::Iterator(ReplicationConfigurationTemplate)
      describe_replication_configuration_templates_pages(input).flat_map do |page|
        page.items || ::Array(ReplicationConfigurationTemplate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_configuration_templates_each_item, DescribeReplicationConfigurationTemplatesRequest, ::Iterator(ReplicationConfigurationTemplate))

    def describe_source_networks_pages(input : DescribeSourceNetworksRequest) : ::Iterator(DescribeSourceNetworksResponse)
      Paginators::DescribeSourceNetworks.new(self, input)
    end

    define_kwargs_overload(:describe_source_networks_pages, DescribeSourceNetworksRequest, ::Iterator(DescribeSourceNetworksResponse))

    def describe_source_networks_each_item(input : DescribeSourceNetworksRequest) : ::Iterator(SourceNetwork)
      describe_source_networks_pages(input).flat_map do |page|
        page.items || ::Array(SourceNetwork?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_source_networks_each_item, DescribeSourceNetworksRequest, ::Iterator(SourceNetwork))

    def describe_source_servers_pages(input : DescribeSourceServersRequest) : ::Iterator(DescribeSourceServersResponse)
      Paginators::DescribeSourceServers.new(self, input)
    end

    define_kwargs_overload(:describe_source_servers_pages, DescribeSourceServersRequest, ::Iterator(DescribeSourceServersResponse))

    def describe_source_servers_each_item(input : DescribeSourceServersRequest) : ::Iterator(SourceServer)
      describe_source_servers_pages(input).flat_map do |page|
        page.items || ::Array(SourceServer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_source_servers_each_item, DescribeSourceServersRequest, ::Iterator(SourceServer))

    def describe_recovery_snapshots_pages(input : DescribeRecoverySnapshotsRequest) : ::Iterator(DescribeRecoverySnapshotsResponse)
      Paginators::DescribeRecoverySnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_recovery_snapshots_pages, DescribeRecoverySnapshotsRequest, ::Iterator(DescribeRecoverySnapshotsResponse))

    def describe_recovery_snapshots_each_item(input : DescribeRecoverySnapshotsRequest) : ::Iterator(RecoverySnapshot)
      describe_recovery_snapshots_pages(input).flat_map do |page|
        page.items || ::Array(RecoverySnapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_recovery_snapshots_each_item, DescribeRecoverySnapshotsRequest, ::Iterator(RecoverySnapshot))
    OPERATIONS = {
      {name: :cancel_recovery_plan_execution, input: CancelRecoveryPlanExecutionRequest, output: CancelRecoveryPlanExecutionResponse, kind: :request},
      {name: :create_extended_source_server, input: CreateExtendedSourceServerRequest, output: CreateExtendedSourceServerResponse, kind: :request},
      {name: :create_recovery_plan_step, input: CreateRecoveryPlanStepRequest, output: CreateRecoveryPlanStepResponse, kind: :request},
      {name: :delete_launch_action, input: DeleteLaunchActionRequest, output: DeleteLaunchActionResponse, kind: :request},
      {name: :delete_recovery_plan, input: DeleteRecoveryPlanRequest, output: DeleteRecoveryPlanResponse, kind: :request},
      {name: :delete_recovery_plan_execution, input: DeleteRecoveryPlanExecutionRequest, output: DeleteRecoveryPlanExecutionResponse, kind: :request},
      {name: :delete_recovery_plan_step, input: DeleteRecoveryPlanStepRequest, output: DeleteRecoveryPlanStepResponse, kind: :request},
      {name: :get_recovery_plan, input: GetRecoveryPlanRequest, output: GetRecoveryPlanResponse, kind: :request},
      {name: :get_recovery_plan_execution, input: GetRecoveryPlanExecutionRequest, output: GetRecoveryPlanExecutionResponse, kind: :request},
      {name: :get_recovery_plan_execution_step, input: GetRecoveryPlanExecutionStepRequest, output: GetRecoveryPlanExecutionStepResponse, kind: :request},
      {name: :get_recovery_plan_step, input: GetRecoveryPlanStepRequest, output: GetRecoveryPlanStepResponse, kind: :request},
      {name: :initialize_service, input: InitializeServiceRequest, output: InitializeServiceResponse, kind: :request},
      {name: :list_extensible_source_servers, input: ListExtensibleSourceServersRequest, output: ListExtensibleSourceServersResponse, kind: :request},
      {name: :list_launch_actions, input: ListLaunchActionsRequest, output: ListLaunchActionsResponse, kind: :request},
      {name: :list_recovery_plan_executions, input: ListRecoveryPlanExecutionsRequest, output: ListRecoveryPlanExecutionsResponse, kind: :request},
      {name: :list_recovery_plan_execution_steps, input: ListRecoveryPlanExecutionStepsRequest, output: ListRecoveryPlanExecutionStepsResponse, kind: :request},
      {name: :list_recovery_plans, input: ListRecoveryPlansRequest, output: ListRecoveryPlansResponse, kind: :request},
      {name: :list_recovery_plan_steps, input: ListRecoveryPlanStepsRequest, output: ListRecoveryPlanStepsResponse, kind: :request},
      {name: :list_staging_accounts, input: ListStagingAccountsRequest, output: ListStagingAccountsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_launch_action, input: PutLaunchActionRequest, output: PutLaunchActionResponse, kind: :request},
      {name: :reorder_recovery_plan_steps, input: ReorderRecoveryPlanStepsRequest, output: ReorderRecoveryPlanStepsResponse, kind: :request},
      {name: :retry_recovery_plan_execution_step, input: RetryRecoveryPlanExecutionStepRequest, output: RetryRecoveryPlanExecutionStepResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_recovery_plan, input: UpdateRecoveryPlanRequest, output: UpdateRecoveryPlanResponse, kind: :request},
      {name: :update_recovery_plan_execution_step, input: UpdateRecoveryPlanExecutionStepRequest, output: UpdateRecoveryPlanExecutionStepResponse, kind: :request},
      {name: :update_recovery_plan_step, input: UpdateRecoveryPlanStepRequest, output: UpdateRecoveryPlanStepResponse, kind: :request},
      {name: :delete_job, input: DeleteJobRequest, output: DeleteJobResponse, kind: :request},
      {name: :describe_jobs, input: DescribeJobsRequest, output: DescribeJobsResponse, kind: :request},
      {name: :describe_job_log_items, input: DescribeJobLogItemsRequest, output: DescribeJobLogItemsResponse, kind: :request},
      {name: :create_launch_configuration_template, input: CreateLaunchConfigurationTemplateRequest, output: CreateLaunchConfigurationTemplateResponse, kind: :request},
      {name: :update_launch_configuration_template, input: UpdateLaunchConfigurationTemplateRequest, output: UpdateLaunchConfigurationTemplateResponse, kind: :request},
      {name: :delete_launch_configuration_template, input: DeleteLaunchConfigurationTemplateRequest, output: DeleteLaunchConfigurationTemplateResponse, kind: :request},
      {name: :describe_launch_configuration_templates, input: DescribeLaunchConfigurationTemplatesRequest, output: DescribeLaunchConfigurationTemplatesResponse, kind: :request},
      {name: :describe_recovery_instances, input: DescribeRecoveryInstancesRequest, output: DescribeRecoveryInstancesResponse, kind: :request},
      {name: :delete_recovery_instance, input: DeleteRecoveryInstanceRequest, output: Nil, kind: :request},
      {name: :disconnect_recovery_instance, input: DisconnectRecoveryInstanceRequest, output: Nil, kind: :request},
      {name: :get_failback_replication_configuration, input: GetFailbackReplicationConfigurationRequest, output: GetFailbackReplicationConfigurationResponse, kind: :request},
      {name: :reverse_replication, input: ReverseReplicationRequest, output: ReverseReplicationResponse, kind: :request},
      {name: :stop_failback, input: StopFailbackRequest, output: Nil, kind: :request},
      {name: :update_failback_replication_configuration, input: UpdateFailbackReplicationConfigurationRequest, output: Nil, kind: :request},
      {name: :start_failback_launch, input: StartFailbackLaunchRequest, output: StartFailbackLaunchResponse, kind: :request},
      {name: :terminate_recovery_instances, input: TerminateRecoveryInstancesRequest, output: TerminateRecoveryInstancesResponse, kind: :request},
      {name: :create_recovery_plan, input: CreateRecoveryPlanRequest, output: CreateRecoveryPlanResponse, kind: :request},
      {name: :start_recovery_plan_execution, input: StartRecoveryPlanExecutionRequest, output: StartRecoveryPlanExecutionResponse, kind: :request},
      {name: :create_replication_configuration_template, input: CreateReplicationConfigurationTemplateRequest, output: ReplicationConfigurationTemplate, kind: :request},
      {name: :update_replication_configuration_template, input: UpdateReplicationConfigurationTemplateRequest, output: ReplicationConfigurationTemplate, kind: :request},
      {name: :delete_replication_configuration_template, input: DeleteReplicationConfigurationTemplateRequest, output: DeleteReplicationConfigurationTemplateResponse, kind: :request},
      {name: :describe_replication_configuration_templates, input: DescribeReplicationConfigurationTemplatesRequest, output: DescribeReplicationConfigurationTemplatesResponse, kind: :request},
      {name: :create_source_network, input: CreateSourceNetworkRequest, output: CreateSourceNetworkResponse, kind: :request},
      {name: :delete_source_network, input: DeleteSourceNetworkRequest, output: DeleteSourceNetworkResponse, kind: :request},
      {name: :describe_source_networks, input: DescribeSourceNetworksRequest, output: DescribeSourceNetworksResponse, kind: :request},
      {name: :associate_source_network_stack, input: AssociateSourceNetworkStackRequest, output: AssociateSourceNetworkStackResponse, kind: :request},
      {name: :export_source_network_cfn_template, input: ExportSourceNetworkCfnTemplateRequest, output: ExportSourceNetworkCfnTemplateResponse, kind: :request},
      {name: :start_source_network_replication, input: StartSourceNetworkReplicationRequest, output: StartSourceNetworkReplicationResponse, kind: :request},
      {name: :stop_source_network_replication, input: StopSourceNetworkReplicationRequest, output: StopSourceNetworkReplicationResponse, kind: :request},
      {name: :start_source_network_recovery, input: StartSourceNetworkRecoveryRequest, output: StartSourceNetworkRecoveryResponse, kind: :request},
      {name: :delete_source_server, input: DeleteSourceServerRequest, output: DeleteSourceServerResponse, kind: :request},
      {name: :describe_source_servers, input: DescribeSourceServersRequest, output: DescribeSourceServersResponse, kind: :request},
      {name: :describe_recovery_snapshots, input: DescribeRecoverySnapshotsRequest, output: DescribeRecoverySnapshotsResponse, kind: :request},
      {name: :disconnect_source_server, input: DisconnectSourceServerRequest, output: SourceServer, kind: :request},
      {name: :get_launch_configuration, input: GetLaunchConfigurationRequest, output: LaunchConfiguration, kind: :request},
      {name: :get_replication_configuration, input: GetReplicationConfigurationRequest, output: ReplicationConfiguration, kind: :request},
      {name: :retry_data_replication, input: RetryDataReplicationRequest, output: SourceServer, kind: :request},
      {name: :start_replication, input: StartReplicationRequest, output: StartReplicationResponse, kind: :request},
      {name: :stop_replication, input: StopReplicationRequest, output: StopReplicationResponse, kind: :request},
      {name: :update_launch_configuration, input: UpdateLaunchConfigurationRequest, output: LaunchConfiguration, kind: :request},
      {name: :update_replication_configuration, input: UpdateReplicationConfigurationRequest, output: ReplicationConfiguration, kind: :request},
      {name: :start_recovery, input: StartRecoveryRequest, output: StartRecoveryResponse, kind: :request},
    }
  end
end
