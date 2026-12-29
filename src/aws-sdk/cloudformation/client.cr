require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::CloudFormation
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("cloudformation", "2010-05-15", config, sdk_id: "CloudFormation")
    end

    # Activate trusted access with Organizations. With trusted access
    # between StackSets and Organizations activated, the management account
    # has permissions to create and manage StackSets for your organization.
    query_operation activate_organizations_access, "ActivateOrganizationsAccess", ::AWS::CloudFormation::ActivateOrganizationsAccessRequest, ::AWS::CloudFormation::ActivateOrganizationsAccessResponse,
      errors: [InvalidOperationException, OperationNotFoundException]

    # Activates a public third-party extension, such as a resource or
    # module, to make it available for use in stack templates in your
    # current account and Region. It can also create CloudFormation Hooks,
    # which allow you to evaluate resource configurations before
    # CloudFormation provisions them. Hooks integrate with both
    # CloudFormation and Cloud Control API operations.
    #
    # After you activate an extension, you can use
    # [SetTypeConfiguration](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_SetTypeConfiguration.html)
    # to set specific properties for the extension.
    #
    # To see which extensions have been activated, use
    # [ListTypes](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ListTypes.html).
    # To see configuration details for an extension, use
    # [DescribeType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DescribeType.html).
    #
    # For more information, see [Activate a third-party public extension in
    # your
    # account](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public-activate-extension.html)
    # in the *CloudFormation User Guide*. For information about creating
    # Hooks, see the [CloudFormation Hooks User
    # Guide](https://docs.aws.amazon.com/cloudformation-cli/latest/hooks-userguide/what-is-cloudformation-hooks.html).
    query_operation activate_type, "ActivateType", ::AWS::CloudFormation::ActivateTypeRequest, ::AWS::CloudFormation::ActivateTypeResponse,
      errors: [CFNRegistryException, TypeNotFoundException]

    # Returns configuration data for the specified CloudFormation
    # extensions, from the CloudFormation registry in your current account
    # and Region.
    #
    # For more information, see [Edit configuration data for extensions in
    # your
    # account](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-set-configuration.html)
    # in the *CloudFormation User Guide*.
    query_operation batch_describe_type_configurations, "BatchDescribeTypeConfigurations", ::AWS::CloudFormation::BatchDescribeTypeConfigurationsRequest, ::AWS::CloudFormation::BatchDescribeTypeConfigurationsResponse,
      errors: [CFNRegistryException, TypeConfigurationNotFoundException]

    # Cancels an update on the specified stack. If the call completes
    # successfully, the stack rolls back the update and reverts to the
    # previous stack configuration.
    #
    # **Note:**
    #
    # You can cancel only stacks that are in the `UPDATE_IN_PROGRESS` state.
    query_operation cancel_update_stack, "CancelUpdateStack", ::AWS::CloudFormation::CancelUpdateStackRequest, nil, return_type: Nil,
      errors: [TokenAlreadyExistsException]

    # Continues rolling back a stack from `UPDATE_ROLLBACK_FAILED` to
    # `UPDATE_ROLLBACK_COMPLETE` state. Depending on the cause of the
    # failure, you can manually fix the error and continue the rollback. By
    # continuing the rollback, you can return your stack to a working state
    # (the `UPDATE_ROLLBACK_COMPLETE` state) and then try to update the
    # stack again.
    #
    # A stack enters the `UPDATE_ROLLBACK_FAILED` state when CloudFormation
    # can't roll back all changes after a failed stack update. For example,
    # this might occur when a stack attempts to roll back to an old database
    # that was deleted outside of CloudFormation. Because CloudFormation
    # doesn't know the instance was deleted, it assumes the instance still
    # exists and attempts to roll back to it, causing the update rollback to
    # fail.
    #
    # For more information, see [Continue rolling back an
    # update](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-continueupdaterollback.html)
    # in the *CloudFormation User Guide*. For information for
    # troubleshooting a failed update rollback, see [Update rollback
    # failed](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/troubleshooting.html#troubleshooting-errors-update-rollback-failed).
    #
    # `ForceRollback` and `ResourcesToSkip` are mutually exclusive. For
    # details, see the `ForceRollback` parameter.
    query_operation continue_update_rollback, "ContinueUpdateRollback", ::AWS::CloudFormation::ContinueUpdateRollbackRequest, ::AWS::CloudFormation::ContinueUpdateRollbackResponse,
      errors: [TokenAlreadyExistsException]

    # Creates a list of changes that will be applied to a stack so that you
    # can review the changes before executing them. You can create a change
    # set for a stack that doesn't exist or an existing stack. If you create
    # a change set for a stack that doesn't exist, the change set shows all
    # of the resources that CloudFormation will create. If you create a
    # change set for an existing stack, CloudFormation compares the stack's
    # information with the information that you submit in the change set and
    # lists the differences. Use change sets to understand which resources
    # CloudFormation will create or change, and how it will change resources
    # in an existing stack, before you create or update a stack.
    #
    # To create a change set for a stack that doesn't exist, for the
    # `ChangeSetType` parameter, specify `CREATE`. To create a change set
    # for an existing stack, specify `UPDATE` for the `ChangeSetType`
    # parameter. To create a change set for an import operation, specify
    # `IMPORT` for the `ChangeSetType` parameter. After the
    # `CreateChangeSet` call successfully completes, CloudFormation starts
    # creating the change set. To check the status of the change set or to
    # review it, use the DescribeChangeSet action.
    #
    # When you are satisfied with the changes the change set will make,
    # execute the change set by using the ExecuteChangeSet action.
    # CloudFormation doesn't make changes until you execute the change set.
    #
    # To create a change set for the entire stack hierarchy, set
    # `IncludeNestedStacks` to `True`.
    query_operation create_change_set, "CreateChangeSet", ::AWS::CloudFormation::CreateChangeSetRequest, ::AWS::CloudFormation::CreateChangeSetResponse,
      errors: [AlreadyExistsException, InsufficientCapabilitiesException, LimitExceededException]

    # Creates a template from existing resources that are not already
    # managed with CloudFormation. You can check the status of the template
    # generation using the `DescribeGeneratedTemplate` API action.
    query_operation create_generated_template, "CreateGeneratedTemplate", ::AWS::CloudFormation::CreateGeneratedTemplateRequest, ::AWS::CloudFormation::CreateGeneratedTemplateResponse,
      errors: [AlreadyExistsException, {ConcurrentResourcesLimitExceededException, "ConcurrentResourcesLimitExceeded", "ConcurrentResourcesLimitExceededException"}, LimitExceededException]

    # Creates a stack as specified in the template. After the call completes
    # successfully, the stack creation starts. You can check the status of
    # the stack through the DescribeStacks operation.
    #
    # For more information about creating a stack and monitoring stack
    # progress, see [Managing Amazon Web Services resources as a single unit
    # with CloudFormation
    # stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html)
    # in the *CloudFormation User Guide*.
    query_operation create_stack, "CreateStack", ::AWS::CloudFormation::CreateStackRequest, ::AWS::CloudFormation::CreateStackResponse,
      errors: [AlreadyExistsException, InsufficientCapabilitiesException, LimitExceededException, TokenAlreadyExistsException]

    # Creates stack instances for the specified accounts, within the
    # specified Amazon Web Services Regions. A stack instance refers to a
    # stack in a specific account and Region. You must specify at least one
    # value for either `Accounts` or `DeploymentTargets`, and you must
    # specify at least one value for `Regions`.
    #
    # **Note:**
    #
    # The maximum number of organizational unit (OUs) supported by a
    # `CreateStackInstances` operation is 50.
    #
    # If you need more than 50, consider the following options:
    #
    # - *Batch processing:* If you don't want to expose your OU hierarchy,
    #   split up the operations into multiple calls with less than 50 OUs
    #   each.
    # - *Parent OU strategy:* If you don't mind exposing the OU hierarchy,
    #   target a parent OU that contains all desired child OUs.
    query_operation create_stack_instances, "CreateStackInstances", ::AWS::CloudFormation::CreateStackInstancesRequest, ::AWS::CloudFormation::CreateStackInstancesResponse,
      errors: [InvalidOperationException, LimitExceededException, OperationIdAlreadyExistsException, OperationInProgressException, StackSetNotFoundException, StaleRequestException],
      idempotency_token: true

    # Creates a refactor across multiple stacks, with the list of stacks and
    # resources that are affected.
    query_operation create_stack_refactor, "CreateStackRefactor", ::AWS::CloudFormation::CreateStackRefactorRequest, ::AWS::CloudFormation::CreateStackRefactorResponse

    # Creates a StackSet.
    query_operation create_stack_set, "CreateStackSet", ::AWS::CloudFormation::CreateStackSetRequest, ::AWS::CloudFormation::CreateStackSetResponse,
      errors: [CreatedButModifiedException, LimitExceededException, NameAlreadyExistsException],
      idempotency_token: true

    # Deactivates trusted access with Organizations. If trusted access is
    # deactivated, the management account does not have permissions to
    # create and manage service-managed StackSets for your organization.
    query_operation deactivate_organizations_access, "DeactivateOrganizationsAccess", ::AWS::CloudFormation::DeactivateOrganizationsAccessRequest, ::AWS::CloudFormation::DeactivateOrganizationsAccessResponse,
      errors: [InvalidOperationException, OperationNotFoundException]

    # Deactivates a public third-party extension, such as a resource or
    # module, or a CloudFormation Hook when you no longer use it.
    #
    # Deactivating an extension deletes the configuration details that are
    # associated with it. To temporarily disable a CloudFormation Hook
    # instead, you can use
    # [SetTypeConfiguration](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_SetTypeConfiguration.html).
    #
    # Once deactivated, an extension can't be used in any CloudFormation
    # operation. This includes stack update operations where the stack
    # template includes the extension, even if no updates are being made to
    # the extension. In addition, deactivated extensions aren't
    # automatically updated if a new version of the extension is released.
    #
    # To see which extensions are currently activated, use
    # [ListTypes](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ListTypes.html).
    query_operation deactivate_type, "DeactivateType", ::AWS::CloudFormation::DeactivateTypeRequest, ::AWS::CloudFormation::DeactivateTypeResponse,
      errors: [CFNRegistryException, TypeNotFoundException]

    # Deletes the specified change set. Deleting change sets ensures that no
    # one executes the wrong change set.
    #
    # If the call successfully completes, CloudFormation successfully
    # deleted the change set.
    #
    # If `IncludeNestedStacks` specifies `True` during the creation of the
    # nested change set, then `DeleteChangeSet` will delete all change sets
    # that belong to the stacks hierarchy and will also delete all change
    # sets for nested stacks with the status of `REVIEW_IN_PROGRESS`.
    query_operation delete_change_set, "DeleteChangeSet", ::AWS::CloudFormation::DeleteChangeSetRequest, ::AWS::CloudFormation::DeleteChangeSetResponse,
      errors: [{InvalidChangeSetStatusException, "InvalidChangeSetStatus", "InvalidChangeSetStatusException"}]

    # Deleted a generated template.
    query_operation delete_generated_template, "DeleteGeneratedTemplate", ::AWS::CloudFormation::DeleteGeneratedTemplateRequest, nil, return_type: Nil,
      errors: [{ConcurrentResourcesLimitExceededException, "ConcurrentResourcesLimitExceeded", "ConcurrentResourcesLimitExceededException"}, {GeneratedTemplateNotFoundException, "GeneratedTemplateNotFound", "GeneratedTemplateNotFoundException"}]

    # Deletes a specified stack. Once the call completes successfully, stack
    # deletion starts. Deleted stacks don't show up in the DescribeStacks
    # operation if the deletion has been completed successfully.
    #
    # For more information about deleting a stack, see [Delete a stack from
    # the CloudFormation
    # console](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/cfn-console-delete-stack.html)
    # in the *CloudFormation User Guide*.
    query_operation delete_stack, "DeleteStack", ::AWS::CloudFormation::DeleteStackRequest, nil, return_type: Nil,
      errors: [TokenAlreadyExistsException]

    # Deletes stack instances for the specified accounts, in the specified
    # Amazon Web Services Regions.
    #
    # **Note:**
    #
    # The maximum number of organizational unit (OUs) supported by a
    # `DeleteStackInstances` operation is 50.
    #
    # If you need more than 50, consider the following options:
    #
    # - *Batch processing:* If you don't want to expose your OU hierarchy,
    #   split up the operations into multiple calls with less than 50 OUs
    #   each.
    # - *Parent OU strategy:* If you don't mind exposing the OU hierarchy,
    #   target a parent OU that contains all desired child OUs.
    query_operation delete_stack_instances, "DeleteStackInstances", ::AWS::CloudFormation::DeleteStackInstancesRequest, ::AWS::CloudFormation::DeleteStackInstancesResponse,
      errors: [InvalidOperationException, OperationIdAlreadyExistsException, OperationInProgressException, StackSetNotFoundException, StaleRequestException],
      idempotency_token: true

    # Deletes a StackSet. Before you can delete a StackSet, all its member
    # stack instances must be deleted. For more information about how to
    # complete this, see DeleteStackInstances.
    query_operation delete_stack_set, "DeleteStackSet", ::AWS::CloudFormation::DeleteStackSetRequest, ::AWS::CloudFormation::DeleteStackSetResponse,
      errors: [OperationInProgressException, StackSetNotEmptyException]

    # Deletes the type policy for a private resource type. The type must be
    # in your current account and Region. After you delete the policy, other
    # accounts can't use the type. Only the management account can call this
    # action. The account must belong to an organization in Organizations.
    #
    # Deleting a type policy doesn't deregister or change the type. The type
    # stays registered in your account. The type might have no type policy.
    # In that case, the call still succeeds and changes nothing.
    #
    # Before you delete a type policy, check your member accounts. They
    # might have stacks that use this type. After you delete the policy,
    # those accounts can't use the type. Stack operations that rely on it
    # might fail.
    #
    # CloudFormation records `DeleteTypePolicy` calls as events in
    # CloudTrail. These events appear in the management account. We
    # recommend that you watch them.
    #
    # For more about sharing resource types, see PutTypePolicy.
    query_operation delete_type_policy, "DeleteTypePolicy", ::AWS::CloudFormation::DeleteTypePolicyRequest, ::AWS::CloudFormation::DeleteTypePolicyResponse,
      errors: [CFNRegistryException, TypeNotFoundException]

    # Marks an extension or extension version as `DEPRECATED` in the
    # CloudFormation registry, removing it from active use. Deprecated
    # extensions or extension versions cannot be used in CloudFormation
    # operations.
    #
    # To deregister an entire extension, you must individually deregister
    # all active versions of that extension. If an extension has only a
    # single active version, deregistering that version results in the
    # extension itself being deregistered and marked as deprecated in the
    # registry.
    #
    # You can't deregister the default version of an extension if there are
    # other active version of that extension. If you do deregister the
    # default version of an extension, the extension type itself is
    # deregistered as well and marked as deprecated.
    #
    # To view the deprecation status of an extension or extension version,
    # use
    # [DescribeType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DescribeType.html).
    #
    # For more information, see [Remove third-party private extensions from
    # your
    # account](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-private-deregister-extension.html)
    # in the *CloudFormation User Guide*.
    query_operation deregister_type, "DeregisterType", ::AWS::CloudFormation::DeregisterTypeRequest, ::AWS::CloudFormation::DeregisterTypeResponse,
      errors: [CFNRegistryException, TypeNotFoundException]

    # Retrieves your account's CloudFormation limits, such as the maximum
    # number of stacks that you can create in your account. For more
    # information about account limits, see [Understand CloudFormation
    # quotas](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/cloudformation-limits.html)
    # in the *CloudFormation User Guide*.
    query_operation describe_account_limits, "DescribeAccountLimits", ::AWS::CloudFormation::DescribeAccountLimitsRequest, ::AWS::CloudFormation::DescribeAccountLimitsResponse

    # Returns the inputs for the change set and a list of changes that
    # CloudFormation will make if you execute the change set. For more
    # information, see [Update CloudFormation stacks using change
    # sets](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-changesets.html)
    # in the *CloudFormation User Guide*.
    query_operation describe_change_set, "DescribeChangeSet", ::AWS::CloudFormation::DescribeChangeSetRequest, ::AWS::CloudFormation::DescribeChangeSetResponse,
      errors: [{ChangeSetNotFoundException, "ChangeSetNotFound", "ChangeSetNotFoundException"}]

    # Returns Hook-related information for the change set and a list of
    # changes that CloudFormation makes when you run the change set.
    query_operation describe_change_set_hooks, "DescribeChangeSetHooks", ::AWS::CloudFormation::DescribeChangeSetHooksRequest, ::AWS::CloudFormation::DescribeChangeSetHooksResponse,
      errors: [{ChangeSetNotFoundException, "ChangeSetNotFound", "ChangeSetNotFoundException"}]

    # Returns CloudFormation events based on flexible query criteria. Groups
    # events by operation ID, enabling you to focus on individual stack
    # operations during deployment.
    #
    # An operation is any action performed on a stack, including stack
    # lifecycle actions (Create, Update, Delete, Rollback), change set
    # creation, nested stack creation, and automatic rollbacks triggered by
    # failures. Each operation has a unique identifier (Operation ID) and
    # represents a discrete change attempt on the stack.
    #
    # Returns different types of events including:
    #
    # - **Progress events** - Status updates during stack operation
    #   execution.
    # - **Validation errors** - Failures from CloudFormation Early
    #   Validations.
    # - **Provisioning errors** - Resource creation and update failures.
    # - **Hook invocation errors** - Failures from CloudFormation Hook
    #   during stack operations.
    #
    # **Note:**
    #
    # One of `ChangeSetName`, `OperationId` or `StackName` must be specified
    # as input.
    query_operation describe_events, "DescribeEvents", ::AWS::CloudFormation::DescribeEventsRequest, ::AWS::CloudFormation::DescribeEventsResponse

    # Describes a generated template. The output includes details about the
    # progress of the creation of a generated template started by a
    # `CreateGeneratedTemplate` API action or the update of a generated
    # template started with an `UpdateGeneratedTemplate` API action.
    query_operation describe_generated_template, "DescribeGeneratedTemplate", ::AWS::CloudFormation::DescribeGeneratedTemplateRequest, ::AWS::CloudFormation::DescribeGeneratedTemplateResponse,
      errors: [{GeneratedTemplateNotFoundException, "GeneratedTemplateNotFound", "GeneratedTemplateNotFoundException"}]

    # Retrieves information about the account's `OrganizationAccess` status.
    # This API can be called either by the management account or the
    # delegated administrator by using the `CallAs` parameter. This API can
    # also be called without the `CallAs` parameter by the management
    # account.
    query_operation describe_organizations_access, "DescribeOrganizationsAccess", ::AWS::CloudFormation::DescribeOrganizationsAccessRequest, ::AWS::CloudFormation::DescribeOrganizationsAccessResponse,
      errors: [InvalidOperationException, OperationNotFoundException]

    # Returns information about a CloudFormation extension publisher.
    #
    # If you don't supply a `PublisherId`, and you have registered as an
    # extension publisher, `DescribePublisher` returns information about
    # your own publisher account.
    #
    # For more information about registering as a publisher, see:
    #
    # - [RegisterPublisher](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterPublisher.html)
    # - [Publishing extensions to make them available for public
    #   use](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html)
    #   in the *CloudFormation Command Line Interface (CLI) User Guide*
    query_operation describe_publisher, "DescribePublisher", ::AWS::CloudFormation::DescribePublisherRequest, ::AWS::CloudFormation::DescribePublisherResponse,
      errors: [CFNRegistryException]

    # Describes details of a resource scan.
    query_operation describe_resource_scan, "DescribeResourceScan", ::AWS::CloudFormation::DescribeResourceScanRequest, ::AWS::CloudFormation::DescribeResourceScanResponse,
      errors: [{ResourceScanNotFoundException, "ResourceScanNotFound", "ResourceScanNotFoundException"}]

    # Returns information about a stack drift detection operation. A stack
    # drift detection operation detects whether a stack's actual
    # configuration differs, or has *drifted*, from its expected
    # configuration, as defined in the stack template and any values
    # specified as template parameters. A stack is considered to have
    # drifted if one or more of its resources have drifted. For more
    # information about stack and resource drift, see [Detect unmanaged
    # configuration changes to stacks and resources with drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html).
    #
    # Use DetectStackDrift to initiate a stack drift detection operation.
    # `DetectStackDrift` returns a `StackDriftDetectionId` you can use to
    # monitor the progress of the operation using
    # `DescribeStackDriftDetectionStatus`. Once the drift detection
    # operation has completed, use DescribeStackResourceDrifts to return
    # drift information about the stack and its resources.
    query_operation describe_stack_drift_detection_status, "DescribeStackDriftDetectionStatus", ::AWS::CloudFormation::DescribeStackDriftDetectionStatusRequest, ::AWS::CloudFormation::DescribeStackDriftDetectionStatusResponse

    # Returns all stack related events for a specified stack in reverse
    # chronological order. For more information about a stack's event
    # history, see [Understand CloudFormation stack creation
    # events](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stack-resource-configuration-complete.html)
    # in the *CloudFormation User Guide*.
    #
    # **Note:**
    #
    # You can list events for stacks that have failed to create or have been
    # deleted by specifying the unique stack identifier (stack ID).
    query_operation describe_stack_events, "DescribeStackEvents", ::AWS::CloudFormation::DescribeStackEventsRequest, ::AWS::CloudFormation::DescribeStackEventsResponse

    # Returns the stack instance that's associated with the specified
    # StackSet, Amazon Web Services account, and Amazon Web Services Region.
    #
    # For a list of stack instances that are associated with a specific
    # StackSet, use ListStackInstances.
    query_operation describe_stack_instance, "DescribeStackInstance", ::AWS::CloudFormation::DescribeStackInstanceRequest, ::AWS::CloudFormation::DescribeStackInstanceResponse,
      errors: [StackInstanceNotFoundException, StackSetNotFoundException]

    # Describes the stack refactor status.
    query_operation describe_stack_refactor, "DescribeStackRefactor", ::AWS::CloudFormation::DescribeStackRefactorRequest, ::AWS::CloudFormation::DescribeStackRefactorResponse,
      errors: [StackRefactorNotFoundException]

    # Returns a description of the specified resource in the specified
    # stack.
    #
    # For deleted stacks, DescribeStackResource returns resource information
    # for up to 90 days after the stack has been deleted.
    query_operation describe_stack_resource, "DescribeStackResource", ::AWS::CloudFormation::DescribeStackResourceRequest, ::AWS::CloudFormation::DescribeStackResourceResponse

    # Returns drift information for the resources that have been checked for
    # drift in the specified stack. This includes actual and expected
    # configuration values for resources where CloudFormation detects
    # configuration drift.
    #
    # For a given stack, there will be one `StackResourceDrift` for each
    # stack resource that has been checked for drift. Resources that haven't
    # yet been checked for drift aren't included. Resources that don't
    # currently support drift detection aren't checked, and so not included.
    # For a list of resources that support drift detection, see [Resource
    # type support for imports and drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html).
    #
    # Use DetectStackResourceDrift to detect drift on individual resources,
    # or DetectStackDrift to detect drift on all supported resources for a
    # given stack.
    query_operation describe_stack_resource_drifts, "DescribeStackResourceDrifts", ::AWS::CloudFormation::DescribeStackResourceDriftsRequest, ::AWS::CloudFormation::DescribeStackResourceDriftsResponse

    # Returns Amazon Web Services resource descriptions for running and
    # deleted stacks. If `StackName` is specified, all the associated
    # resources that are part of the stack are returned. If
    # `PhysicalResourceId` is specified, the associated resources of the
    # stack that the resource belongs to are returned.
    #
    # **Note:**
    #
    # Only the first 100 resources will be returned. If your stack has more
    # resources than this, you should use `ListStackResources` instead.
    #
    # For deleted stacks, `DescribeStackResources` returns resource
    # information for up to 90 days after the stack has been deleted.
    #
    # You must specify either `StackName` or `PhysicalResourceId`, but not
    # both. In addition, you can specify `LogicalResourceId` to filter the
    # returned result. For more information about resources, the
    # `LogicalResourceId` and `PhysicalResourceId`, see the [CloudFormation
    # User
    # Guide](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/).
    #
    # **Note:**
    #
    # A `ValidationError` is returned if you specify both `StackName` and
    # `PhysicalResourceId` in the same request.
    query_operation describe_stack_resources, "DescribeStackResources", ::AWS::CloudFormation::DescribeStackResourcesRequest, ::AWS::CloudFormation::DescribeStackResourcesResponse

    # Returns the description for the specified stack; if no stack name was
    # specified, then it returns the description for all the stacks created.
    # For more information about a stack's event history, see [Understand
    # CloudFormation stack creation
    # events](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stack-resource-configuration-complete.html)
    # in the *CloudFormation User Guide*.
    #
    # **Note:**
    #
    # If the stack doesn't exist, a `ValidationError` is returned.
    query_operation describe_stacks, "DescribeStacks", ::AWS::CloudFormation::DescribeStacksRequest, ::AWS::CloudFormation::DescribeStacksResponse

    # Returns the description of the specified StackSet.
    #
    # **Note:**
    #
    # This API provides *strongly consistent* reads meaning it will always
    # return the most up-to-date data.
    query_operation describe_stack_set, "DescribeStackSet", ::AWS::CloudFormation::DescribeStackSetRequest, ::AWS::CloudFormation::DescribeStackSetResponse,
      errors: [StackSetNotFoundException]

    # Returns the description of the specified StackSet operation.
    #
    # Reports role provisioning and stack instances deployment progress in
    # `StatusDetails.Stages`. A breakdown for each Amazon Web Services
    # Region is available in `RegionalStatusDetails`.
    #
    # **Note:**
    #
    # This API provides *strongly consistent* reads meaning it will always
    # return the most up-to-date data.
    query_operation describe_stack_set_operation, "DescribeStackSetOperation", ::AWS::CloudFormation::DescribeStackSetOperationRequest, ::AWS::CloudFormation::DescribeStackSetOperationResponse,
      errors: [OperationNotFoundException, StackSetNotFoundException]

    # Returns detailed information about an extension from the
    # CloudFormation registry in your current account and Region.
    #
    # If you specify a `VersionId`, `DescribeType` returns information about
    # that specific extension version. Otherwise, it returns information
    # about the default extension version.
    #
    # For more information, see [Edit configuration data for extensions in
    # your
    # account](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-set-configuration.html)
    # in the *CloudFormation User Guide*.
    query_operation describe_type, "DescribeType", ::AWS::CloudFormation::DescribeTypeRequest, ::AWS::CloudFormation::DescribeTypeResponse,
      errors: [CFNRegistryException, TypeNotFoundException]

    # Returns information about an extension's registration, including its
    # current status and type and version identifiers.
    #
    # When you initiate a registration request using RegisterType, you can
    # then use DescribeTypeRegistration to monitor the progress of that
    # registration request.
    #
    # Once the registration request has completed, use DescribeType to
    # return detailed information about an extension.
    query_operation describe_type_registration, "DescribeTypeRegistration", ::AWS::CloudFormation::DescribeTypeRegistrationRequest, ::AWS::CloudFormation::DescribeTypeRegistrationResponse,
      errors: [CFNRegistryException]

    # Detects whether a stack's actual configuration differs, or has
    # *drifted*, from its expected configuration, as defined in the stack
    # template and any values specified as template parameters. For each
    # resource in the stack that supports drift detection, CloudFormation
    # compares the actual configuration of the resource with its expected
    # template configuration. Only resource properties explicitly defined in
    # the stack template are checked for drift. A stack is considered to
    # have drifted if one or more of its resources differ from their
    # expected template configurations. For more information, see [Detect
    # unmanaged configuration changes to stacks and resources with drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html).
    #
    # Use `DetectStackDrift` to detect drift on all supported resources for
    # a given stack, or DetectStackResourceDrift to detect drift on
    # individual resources.
    #
    # For a list of stack resources that currently support drift detection,
    # see [Resource type support for imports and drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html).
    #
    # `DetectStackDrift` can take up to several minutes, depending on the
    # number of resources contained within the stack. Use
    # DescribeStackDriftDetectionStatus to monitor the progress of a detect
    # stack drift operation. Once the drift detection operation has
    # completed, use DescribeStackResourceDrifts to return drift information
    # about the stack and its resources.
    #
    # When detecting drift on a stack, CloudFormation doesn't detect drift
    # on any nested stacks belonging to that stack. Perform
    # `DetectStackDrift` directly on the nested stack itself.
    query_operation detect_stack_drift, "DetectStackDrift", ::AWS::CloudFormation::DetectStackDriftRequest, ::AWS::CloudFormation::DetectStackDriftResponse

    # Returns information about whether a resource's actual configuration
    # differs, or has *drifted*, from its expected configuration, as defined
    # in the stack template and any values specified as template parameters.
    # This information includes actual and expected property values for
    # resources in which CloudFormation detects drift. Only resource
    # properties explicitly defined in the stack template are checked for
    # drift. For more information about stack and resource drift, see
    # [Detect unmanaged configuration changes to stacks and resources with
    # drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html).
    #
    # Use `DetectStackResourceDrift` to detect drift on individual
    # resources, or DetectStackDrift to detect drift on all resources in a
    # given stack that support drift detection.
    #
    # Resources that don't currently support drift detection can't be
    # checked. For a list of resources that support drift detection, see
    # [Resource type support for imports and drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html).
    query_operation detect_stack_resource_drift, "DetectStackResourceDrift", ::AWS::CloudFormation::DetectStackResourceDriftRequest, ::AWS::CloudFormation::DetectStackResourceDriftResponse

    # Detect drift on a StackSet. When CloudFormation performs drift
    # detection on a StackSet, it performs drift detection on the stack
    # associated with each stack instance in the StackSet. For more
    # information, see [Performing drift detection on CloudFormation
    # StackSets](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-drift.html).
    #
    # `DetectStackSetDrift` returns the `OperationId` of the StackSet drift
    # detection operation. Use this operation id with
    # DescribeStackSetOperation to monitor the progress of the drift
    # detection operation. The drift detection operation may take some time,
    # depending on the number of stack instances included in the StackSet,
    # in addition to the number of resources included in each stack.
    #
    # Once the operation has completed, use the following actions to return
    # drift information:
    #
    # - Use DescribeStackSet to return detailed information about the stack
    #   set, including detailed information about the last *completed* drift
    #   operation performed on the StackSet. (Information about drift
    #   operations that are in progress isn't included.)
    # - Use ListStackInstances to return a list of stack instances belonging
    #   to the StackSet, including the drift status and last drift time
    #   checked of each instance.
    # - Use DescribeStackInstance to return detailed information about a
    #   specific stack instance, including its drift status and last drift
    #   time checked.
    #
    # You can only run a single drift detection operation on a given
    # StackSet at one time.
    #
    # To stop a drift detection StackSet operation, use
    # StopStackSetOperation.
    query_operation detect_stack_set_drift, "DetectStackSetDrift", ::AWS::CloudFormation::DetectStackSetDriftRequest, ::AWS::CloudFormation::DetectStackSetDriftResponse,
      errors: [InvalidOperationException, OperationInProgressException, StackSetNotFoundException],
      idempotency_token: true

    # Returns the estimated monthly cost of a template. The return value is
    # an Amazon Web Services Simple Monthly Calculator URL with a query
    # string that describes the resources required to run the template.
    query_operation estimate_template_cost, "EstimateTemplateCost", ::AWS::CloudFormation::EstimateTemplateCostRequest, ::AWS::CloudFormation::EstimateTemplateCostResponse

    # Updates a stack using the input information that was provided when the
    # specified change set was created. After the call successfully
    # completes, CloudFormation starts updating the stack. Use the
    # DescribeStacks action to view the status of the update.
    #
    # When you execute a change set, CloudFormation deletes all other change
    # sets associated with the stack because they aren't valid for the
    # updated stack.
    #
    # If a stack policy is associated with the stack, CloudFormation
    # enforces the policy during the update. You can't specify a temporary
    # stack policy that overrides the current policy.
    #
    # To create a change set for the entire stack hierarchy,
    # `IncludeNestedStacks` must have been set to `True`.
    query_operation execute_change_set, "ExecuteChangeSet", ::AWS::CloudFormation::ExecuteChangeSetRequest, ::AWS::CloudFormation::ExecuteChangeSetResponse,
      errors: [{ChangeSetNotFoundException, "ChangeSetNotFound", "ChangeSetNotFoundException"}, InsufficientCapabilitiesException, {InvalidChangeSetStatusException, "InvalidChangeSetStatus", "InvalidChangeSetStatusException"}, TokenAlreadyExistsException]

    # Executes the stack refactor operation.
    query_operation execute_stack_refactor, "ExecuteStackRefactor", ::AWS::CloudFormation::ExecuteStackRefactorRequest, nil, return_type: Nil

    # Retrieves a generated template. If the template is in an `InProgress`
    # or `Pending` status then the template returned will be the template
    # when the template was last in a `Complete` status. If the template has
    # not yet been in a `Complete` status then an empty template will be
    # returned.
    query_operation get_generated_template, "GetGeneratedTemplate", ::AWS::CloudFormation::GetGeneratedTemplateRequest, ::AWS::CloudFormation::GetGeneratedTemplateResponse,
      errors: [{GeneratedTemplateNotFoundException, "GeneratedTemplateNotFound", "GeneratedTemplateNotFoundException"}]

    # Retrieves detailed information and remediation guidance for a Hook
    # invocation result.
    #
    # If the Hook uses a KMS key to encrypt annotations, callers of the
    # `GetHookResult` operation must have `kms:Decrypt` permissions. For
    # more information, see [KMS key policy and permissions for encrypting
    # CloudFormation Hooks results at
    # rest](https://docs.aws.amazon.com/cloudformation-cli/latest/hooks-userguide/hooks-kms-key-policy.html)
    # in the *CloudFormation Hooks User Guide*.
    query_operation get_hook_result, "GetHookResult", ::AWS::CloudFormation::GetHookResultRequest, ::AWS::CloudFormation::GetHookResultResponse,
      errors: [{HookResultNotFoundException, "HookResultNotFound", "HookResultNotFoundException"}]

    # Returns the stack policy for a specified stack. If a stack doesn't
    # have a policy, a null value is returned.
    query_operation get_stack_policy, "GetStackPolicy", ::AWS::CloudFormation::GetStackPolicyRequest, ::AWS::CloudFormation::GetStackPolicyResponse

    # Returns the template body for a specified stack. You can get the
    # template for running or deleted stacks.
    #
    # For deleted stacks, `GetTemplate` returns the template for up to 90
    # days after the stack has been deleted.
    #
    # **Note:**
    #
    # If the template doesn't exist, a `ValidationError` is returned.
    query_operation get_template, "GetTemplate", ::AWS::CloudFormation::GetTemplateRequest, ::AWS::CloudFormation::GetTemplateResponse,
      errors: [{ChangeSetNotFoundException, "ChangeSetNotFound", "ChangeSetNotFoundException"}]

    # Returns information about a new or existing template. The
    # `GetTemplateSummary` action is useful for viewing parameter
    # information, such as default parameter values and parameter types,
    # before you create or update a stack or StackSet.
    #
    # You can use the `GetTemplateSummary` action when you submit a
    # template, or you can get template information for a StackSet, or a
    # running or deleted stack.
    #
    # For deleted stacks, `GetTemplateSummary` returns the template
    # information for up to 90 days after the stack has been deleted. If the
    # template doesn't exist, a `ValidationError` is returned.
    query_operation get_template_summary, "GetTemplateSummary", ::AWS::CloudFormation::GetTemplateSummaryRequest, ::AWS::CloudFormation::GetTemplateSummaryResponse,
      errors: [StackSetNotFoundException]

    # Returns the type policy for a private resource type. The type must be
    # in your current account and Region. A type policy says which accounts
    # can use the type. Those accounts are in your organization. Only the
    # management account can call this action. The account must belong to an
    # organization in Organizations.
    #
    # The type might have no type policy yet. In that case, this action
    # returns a `TypePolicyNotFoundException` error.
    #
    # For more about sharing resource types, see PutTypePolicy.
    query_operation get_type_policy, "GetTypePolicy", ::AWS::CloudFormation::GetTypePolicyRequest, ::AWS::CloudFormation::GetTypePolicyResponse,
      errors: [CFNRegistryException, TypeNotFoundException, TypePolicyNotFoundException]

    # Import existing stacks into a new StackSets. Use the stack import
    # operation to import up to 10 stacks into a new StackSet in the same
    # account as the source stack or in a different administrator account
    # and Region, by specifying the stack ID of the stack you intend to
    # import.
    query_operation import_stacks_to_stack_set, "ImportStacksToStackSet", ::AWS::CloudFormation::ImportStacksToStackSetRequest, ::AWS::CloudFormation::ImportStacksToStackSetResponse,
      errors: [InvalidOperationException, LimitExceededException, OperationIdAlreadyExistsException, OperationInProgressException, StackNotFoundException, StackSetNotFoundException, StaleRequestException],
      idempotency_token: true

    # Returns the ID and status of each active change set for a stack. For
    # example, CloudFormation lists change sets that are in the
    # `CREATE_IN_PROGRESS` or `CREATE_PENDING` state.
    query_operation list_change_sets, "ListChangeSets", ::AWS::CloudFormation::ListChangeSetsRequest, ::AWS::CloudFormation::ListChangeSetsResponse

    # Lists all exported output values in the account and Region in which
    # you call this action. Use this action to see the exported output
    # values that you can import into other stacks. To import values, use
    # the
    # [Fn::ImportValue](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/intrinsic-function-reference-importvalue.html)
    # function.
    #
    # For more information, see [Get exported outputs from a deployed
    # CloudFormation
    # stack](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-exports.html).
    query_operation list_exports, "ListExports", ::AWS::CloudFormation::ListExportsRequest, ::AWS::CloudFormation::ListExportsResponse

    # Lists your generated templates in this Region.
    query_operation list_generated_templates, "ListGeneratedTemplates", ::AWS::CloudFormation::ListGeneratedTemplatesRequest, ::AWS::CloudFormation::ListGeneratedTemplatesResponse

    # Returns summaries of invoked Hooks. For more information, see [View
    # invocation summaries for CloudFormation
    # Hooks](https://docs.aws.amazon.com/cloudformation-cli/latest/hooks-userguide/hooks-view-invocations.html)
    # in the *CloudFormation Hooks User Guide*.
    #
    # This operation supports the following parameter combinations:
    #
    # - No parameters: Returns all Hook invocation summaries.
    # - `TypeArn` only: Returns summaries for a specific Hook.
    # - `TypeArn` and `Status`: Returns summaries for a specific Hook
    #   filtered by status.
    # - `TargetId` and `TargetType`: Returns summaries for a specific Hook
    #   invocation target.
    # - `HookCategory` only: Returns summaries for the specified category.
    # - `HookCategory`, `TargetId`, and `TargetType` set to `CHANGE_SET`:
    #   Returns summaries for the specified category and change set.
    #
    # A response can contain no results and a `NextToken`. Continue calling
    # with `NextToken` until no token is returned.
    query_operation list_hook_results, "ListHookResults", ::AWS::CloudFormation::ListHookResultsRequest, ::AWS::CloudFormation::ListHookResultsResponse,
      errors: [{HookResultNotFoundException, "HookResultNotFound", "HookResultNotFoundException"}]

    # Lists all stacks that are importing an exported output value. To
    # modify or remove an exported output value, first use this action to
    # see which stacks are using it. To see the exported output values in
    # your account, see ListExports.
    #
    # For more information about importing an exported output value, see the
    # [Fn::ImportValue](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/intrinsic-function-reference-importvalue.html)
    # function.
    query_operation list_imports, "ListImports", ::AWS::CloudFormation::ListImportsRequest, ::AWS::CloudFormation::ListImportsResponse

    # Lists the related resources for a list of resources from a resource
    # scan. The response indicates whether each returned resource is already
    # managed by CloudFormation.
    query_operation list_resource_scan_related_resources, "ListResourceScanRelatedResources", ::AWS::CloudFormation::ListResourceScanRelatedResourcesRequest, ::AWS::CloudFormation::ListResourceScanRelatedResourcesResponse,
      errors: [{ResourceScanInProgressException, "ResourceScanInProgress", "ResourceScanInProgressException"}, {ResourceScanNotFoundException, "ResourceScanNotFound", "ResourceScanNotFoundException"}]

    # Lists the resources from a resource scan. The results can be filtered
    # by resource identifier, resource type prefix, tag key, and tag value.
    # Only resources that match all specified filters are returned. The
    # response indicates whether each returned resource is already managed
    # by CloudFormation.
    query_operation list_resource_scan_resources, "ListResourceScanResources", ::AWS::CloudFormation::ListResourceScanResourcesRequest, ::AWS::CloudFormation::ListResourceScanResourcesResponse,
      errors: [{ResourceScanInProgressException, "ResourceScanInProgress", "ResourceScanInProgressException"}, {ResourceScanNotFoundException, "ResourceScanNotFound", "ResourceScanNotFoundException"}]

    # List the resource scans from newest to oldest. By default it will
    # return up to 10 resource scans.
    query_operation list_resource_scans, "ListResourceScans", ::AWS::CloudFormation::ListResourceScansRequest, ::AWS::CloudFormation::ListResourceScansResponse

    # Returns drift information for resources in a stack instance.
    #
    # **Note:**
    #
    # `ListStackInstanceResourceDrifts` returns drift information for the
    # most recent drift detection operation. If an operation is in progress,
    # it may only return partial results.
    query_operation list_stack_instance_resource_drifts, "ListStackInstanceResourceDrifts", ::AWS::CloudFormation::ListStackInstanceResourceDriftsRequest, ::AWS::CloudFormation::ListStackInstanceResourceDriftsResponse,
      errors: [OperationNotFoundException, StackInstanceNotFoundException, StackSetNotFoundException]

    # Returns summary information about stack instances that are associated
    # with the specified StackSet. You can filter for stack instances that
    # are associated with a specific Amazon Web Services account name or
    # Region, or that have a specific status.
    query_operation list_stack_instances, "ListStackInstances", ::AWS::CloudFormation::ListStackInstancesRequest, ::AWS::CloudFormation::ListStackInstancesResponse,
      errors: [StackSetNotFoundException]

    # Lists the stack refactor actions that will be taken after calling the
    # ExecuteStackRefactor action.
    query_operation list_stack_refactor_actions, "ListStackRefactorActions", ::AWS::CloudFormation::ListStackRefactorActionsRequest, ::AWS::CloudFormation::ListStackRefactorActionsResponse

    # Lists all account stack refactor operations and their statuses.
    query_operation list_stack_refactors, "ListStackRefactors", ::AWS::CloudFormation::ListStackRefactorsRequest, ::AWS::CloudFormation::ListStackRefactorsResponse

    # Returns descriptions of all resources of the specified stack.
    #
    # For deleted stacks, ListStackResources returns resource information
    # for up to 90 days after the stack has been deleted.
    query_operation list_stack_resources, "ListStackResources", ::AWS::CloudFormation::ListStackResourcesRequest, ::AWS::CloudFormation::ListStackResourcesResponse

    # Returns the summary information for stacks whose status matches the
    # specified `StackStatusFilter`. Summary information for stacks that
    # have been deleted is kept for 90 days after the stack is deleted. If
    # no `StackStatusFilter` is specified, summary information for all
    # stacks is returned (including existing stacks and stacks that have
    # been deleted).
    query_operation list_stacks, "ListStacks", ::AWS::CloudFormation::ListStacksRequest, ::AWS::CloudFormation::ListStacksResponse

    # Returns summary information about deployment targets for a StackSet.
    query_operation list_stack_set_auto_deployment_targets, "ListStackSetAutoDeploymentTargets", ::AWS::CloudFormation::ListStackSetAutoDeploymentTargetsRequest, ::AWS::CloudFormation::ListStackSetAutoDeploymentTargetsResponse,
      errors: [StackSetNotFoundException]

    # Returns summary information about the results of a StackSet operation.
    #
    # **Note:**
    #
    # This API provides *eventually consistent* reads meaning it may take
    # some time but will eventually return the most up-to-date data.
    query_operation list_stack_set_operation_results, "ListStackSetOperationResults", ::AWS::CloudFormation::ListStackSetOperationResultsRequest, ::AWS::CloudFormation::ListStackSetOperationResultsResponse,
      errors: [OperationNotFoundException, StackSetNotFoundException]

    # Returns summary information about operations performed on a StackSet.
    #
    # Reports role provisioning and stack instances deployment progress in
    # `StatusDetails.Stages`. The breakdown for each Amazon Web Services
    # Region is available only from DescribeStackSetOperation.
    #
    # **Note:**
    #
    # This API provides *eventually consistent* reads meaning it may take
    # some time but will eventually return the most up-to-date data.
    query_operation list_stack_set_operations, "ListStackSetOperations", ::AWS::CloudFormation::ListStackSetOperationsRequest, ::AWS::CloudFormation::ListStackSetOperationsResponse,
      errors: [StackSetNotFoundException]

    # Returns summary information about StackSets that are associated with
    # the user.
    #
    # **Note:**
    #
    # This API provides *strongly consistent* reads meaning it will always
    # return the most up-to-date data.
    #
    # - [Self-managed permissions] If you set the `CallAs` parameter to
    #   `SELF` while signed in to your Amazon Web Services account,
    #   `ListStackSets` returns all self-managed StackSets in your Amazon
    #   Web Services account.
    # - [Service-managed permissions] If you set the `CallAs` parameter to
    #   `SELF` while signed in to the organization's management account,
    #   `ListStackSets` returns all StackSets in the management account.
    # - [Service-managed permissions] If you set the `CallAs` parameter to
    #   `DELEGATED_ADMIN` while signed in to your member account,
    #   `ListStackSets` returns all StackSets with service-managed
    #   permissions in the management account.
    query_operation list_stack_sets, "ListStackSets", ::AWS::CloudFormation::ListStackSetsRequest, ::AWS::CloudFormation::ListStackSetsResponse

    # Returns a list of registration tokens for the specified extension(s).
    query_operation list_type_registrations, "ListTypeRegistrations", ::AWS::CloudFormation::ListTypeRegistrationsRequest, ::AWS::CloudFormation::ListTypeRegistrationsResponse,
      errors: [CFNRegistryException]

    # Returns summary information about all extensions, including your
    # private resource types, modules, and Hooks as well as all public
    # extensions from Amazon Web Services and third-party publishers.
    query_operation list_types, "ListTypes", ::AWS::CloudFormation::ListTypesRequest, ::AWS::CloudFormation::ListTypesResponse,
      errors: [CFNRegistryException]

    # Returns summary information about the versions of an extension.
    query_operation list_type_versions, "ListTypeVersions", ::AWS::CloudFormation::ListTypeVersionsRequest, ::AWS::CloudFormation::ListTypeVersionsResponse,
      errors: [CFNRegistryException]

    # Publishes the specified extension to the CloudFormation registry as a
    # public extension in this Region. Public extensions are available for
    # use by all CloudFormation users. For more information about publishing
    # extensions, see [Publishing extensions to make them available for
    # public
    # use](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    #
    # To publish an extension, you must be registered as a publisher with
    # CloudFormation. For more information, see
    # [RegisterPublisher](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterPublisher.html).
    query_operation publish_type, "PublishType", ::AWS::CloudFormation::PublishTypeRequest, ::AWS::CloudFormation::PublishTypeResponse,
      errors: [CFNRegistryException, TypeNotFoundException]

    # Creates or replaces the type policy for a private resource type. The
    # type must be in your current account and Region. A type policy shares
    # the type with other accounts. Those accounts are in your organization
    # in Organizations. Allowed accounts can use the type in their
    # templates. They refer to it by its type name. They don't need to
    # register or activate it.
    #
    # You must call this action as the organization's management account.
    # That account must own the type. To register the type, use
    # RegisterType. You can share only private resource types (`RESOURCE`).
    # You can't share modules or Hooks. You can't share a type with accounts
    # outside the organization. A type policy works only in the Region where
    # you create it.
    #
    # Each type has no more than one type policy. If a policy already
    # exists, `PutTypePolicy` replaces it.
    #
    # A type policy uses the IAM JSON policy format. It can have 1 to 25
    # statements. The document can be up to 8,192 characters. A type policy
    # must meet the following requirements:
    #
    # - `Version` must be `2012-10-17`.
    # - `Effect` must be `Allow` or `Deny`. An explicit `Deny` beats any
    #   `Allow`.
    # - `Action` must be exactly `cloudformation:DescribeType`.
    # - `Resource` must be the unversioned ARN of the type. Use the ARN in
    #   the management account and current Region. For example:
    #   `arn:aws:cloudformation:us-east-1:123456789012:type/resource/MyOrg-Storage-Bucket`.
    #   Don't add a version ID. Don't add a trailing wildcard such as `/*`.
    # - `Principal` must be `"*"` or an `AWS` principal. An `AWS` principal
    #   lists 1 to 50 account IDs or account root ARNs. A `"*"` principal
    #   must also include a `Condition`. The condition must use
    #   `aws:PrincipalOrgID` or `aws:PrincipalOrgPaths`.
    # - `Condition` supports only a few operators and keys. Use
    #   `StringEquals` with `aws:PrincipalOrgID`. Or use
    #   `ForAnyValue:StringEquals` or `ForAnyValue:StringLike` with
    #   `aws:PrincipalOrgPaths`. Condition values must stay in your own
    #   organization. `ForAnyValue:StringEquals` matches an account's full
    #   path. To cover an organizational unit (OU), use
    #   `ForAnyValue:StringLike`. This also covers its child OUs. Use a path
    #   that ends in `/*`.
    # - `NotAction`, `NotResource`, and `NotPrincipal` aren't supported.
    #   `Sid` values must be alphanumeric.
    #
    # A shared type has these security notes:
    #
    # - **Credentials in member accounts** – The type's execution role
    #   isn't shared. The management account set that role. It did so when
    #   it registered the type. In a member account, the type's handlers
    #   need Amazon Web Services credentials. They get them from the stack
    #   operation's `RoleARN` parameter. The caller sets this service role.
    #   Without a `RoleARN`, the handlers get no credentials. CloudFormation
    #   doesn't pass the caller's credentials to them. The shared type might
    #   call Amazon Web Services services. Then the member account must set
    #   a `RoleARN`. That role must grant the permissions the type needs.
    # - **Handler logs** – The management account can set a logging
    #   configuration (`LoggingConfig`). It sets this when it registers the
    #   type. If it does, CloudFormation sends handler logs to the
    #   management account's log group. These logs come from stack
    #   operations in member accounts. They can include resource property
    #   values. They can also include error messages.
    # - **Name precedence** – Templates refer to types by name. A member
    #   account might have its own private type with the same name. A public
    #   or Amazon Web Services type might also share the name. In either
    #   case, CloudFormation uses that type instead of the shared type. To
    #   prevent this, deny `cloudformation:RegisterType` for those accounts.
    #   Use IAM policies or service control policies (SCPs).
    # - **Monitoring** – CloudFormation records `PutTypePolicy` and
    #   `DeleteTypePolicy` calls as events in CloudTrail. These events
    #   appear in the management account. Watch them. They track which
    #   accounts can use your types.
    #
    # To view a type policy, use GetTypePolicy. To stop sharing a type, use
    # DeleteTypePolicy.
    #
    # Type policies aren't supported in the Amazon Web Services GovCloud
    # (US) Regions or the Amazon Web Services China Regions.
    query_operation put_type_policy, "PutTypePolicy", ::AWS::CloudFormation::PutTypePolicyRequest, ::AWS::CloudFormation::PutTypePolicyResponse,
      errors: [CFNRegistryException, TypeNotFoundException, ValidationException]

    # Reports progress of a resource handler to CloudFormation.
    #
    # Reserved for use by the [CloudFormation
    # CLI](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html).
    # Don't use this API in your code.
    query_operation record_handler_progress, "RecordHandlerProgress", ::AWS::CloudFormation::RecordHandlerProgressRequest, ::AWS::CloudFormation::RecordHandlerProgressResponse,
      errors: [{InvalidStateTransitionException, "InvalidStateTransition", "InvalidStateTransitionException"}, {OperationStatusCheckFailedException, "ConditionalCheckFailed", "OperationStatusCheckFailedException"}]

    # Registers your account as a publisher of public extensions in the
    # CloudFormation registry. Public extensions are available for use by
    # all CloudFormation users. This publisher ID applies to your account in
    # all Amazon Web Services Regions.
    #
    # For information about requirements for registering as a public
    # extension publisher, see [Prerequisite: Registering your account to
    # publish CloudFormation
    # extensions](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html#publish-extension-prereqs)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    query_operation register_publisher, "RegisterPublisher", ::AWS::CloudFormation::RegisterPublisherRequest, ::AWS::CloudFormation::RegisterPublisherResponse,
      errors: [CFNRegistryException]

    # Registers an extension with the CloudFormation service. Registering an
    # extension makes it available for use in CloudFormation templates in
    # your Amazon Web Services account, and includes:
    #
    # - Validating the extension schema.
    # - Determining which handlers, if any, have been specified for the
    #   extension.
    # - Making the extension available for use in your account.
    #
    # For more information about how to develop extensions and ready them
    # for registration, see [Creating resource types using the
    # CloudFormation
    # CLI](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-types.html)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    #
    # You can have a maximum of 50 resource extension versions registered at
    # a time. This maximum is per account and per Region. Use
    # [DeregisterType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DeregisterType.html)
    # to deregister specific extension versions if necessary.
    #
    # Once you have initiated a registration request using RegisterType, you
    # can use DescribeTypeRegistration to monitor the progress of the
    # registration request.
    #
    # Once you have registered a private extension in your account and
    # Region, use
    # [SetTypeConfiguration](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_SetTypeConfiguration.html)
    # to specify configuration properties for the extension. For more
    # information, see [Edit configuration data for extensions in your
    # account](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-set-configuration.html)
    # in the *CloudFormation User Guide*.
    query_operation register_type, "RegisterType", ::AWS::CloudFormation::RegisterTypeRequest, ::AWS::CloudFormation::RegisterTypeResponse,
      errors: [CFNRegistryException]

    # Removes an alias from a stack. After the alias is removed
    # successfully, it can no longer be used to reference the stack in API
    # calls.
    query_operation remove_alias, "RemoveAlias", ::AWS::CloudFormation::RemoveAliasRequest, nil, return_type: Nil

    # When specifying `RollbackStack`, you preserve the state of previously
    # provisioned resources when an operation fails. You can check the
    # status of the stack through the DescribeStacks operation.
    #
    # Rolls back the specified stack to the last known stable state from
    # `CREATE_FAILED` or `UPDATE_FAILED` stack statuses.
    #
    # This operation will delete a stack if it doesn't contain a last known
    # stable state. A last known stable state includes any status in a
    # `*_COMPLETE`. This includes the following stack statuses.
    #
    # - `CREATE_COMPLETE`
    # - `UPDATE_COMPLETE`
    # - `UPDATE_ROLLBACK_COMPLETE`
    # - `IMPORT_COMPLETE`
    # - `IMPORT_ROLLBACK_COMPLETE`
    query_operation rollback_stack, "RollbackStack", ::AWS::CloudFormation::RollbackStackRequest, ::AWS::CloudFormation::RollbackStackResponse,
      errors: [TokenAlreadyExistsException]

    # Assigns an alias to an existing stack. An alias is an alternative name
    # for a stack that can be used in place of the stack name in any
    # CloudFormation API call that accepts the `StackName` parameter. This
    # enables you to effectively rename a stack without recreating it.
    #
    # After setting an alias, both the original stack name and the alias
    # resolve to the same stack. Setting an alias does not change the
    # stack's ARN, physical resource IDs, or any deployed resources.
    #
    # **Note:**
    #
    # Each stack can have at most one alias. To change a stack's alias,
    # first remove the existing alias using RemoveAlias, then set a new one.
    query_operation set_alias, "SetAlias", ::AWS::CloudFormation::SetAliasRequest, nil, return_type: Nil,
      errors: [AlreadyExistsException, LimitExceededException]

    # Sets a stack policy for a specified stack.
    query_operation set_stack_policy, "SetStackPolicy", ::AWS::CloudFormation::SetStackPolicyRequest, nil, return_type: Nil

    # Specifies the configuration data for a CloudFormation extension, such
    # as a resource or Hook, in the given account and Region.
    #
    # For more information, see [Edit configuration data for extensions in
    # your
    # account](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-set-configuration.html)
    # in the *CloudFormation User Guide*.
    #
    # To view the current configuration data for an extension, refer to the
    # `ConfigurationSchema` element of
    # [DescribeType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DescribeType.html).
    #
    # **Important:**
    #
    # It's strongly recommended that you use dynamic references to restrict
    # sensitive configuration definitions, such as third-party credentials.
    # For more information, see [Specify values stored in other services
    # using dynamic
    # references](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/dynamic-references.html)
    # in the *CloudFormation User Guide*.
    #
    # For more information about setting the configuration data for resource
    # types, see [Defining the account-level configuration of an
    # extension](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-model.html#resource-type-howto-configuration)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*. For
    # more information about setting the configuration data for Hooks, see
    # the [CloudFormation Hooks User
    # Guide](https://docs.aws.amazon.com/cloudformation-cli/latest/hooks-userguide/what-is-cloudformation-hooks.html).
    query_operation set_type_configuration, "SetTypeConfiguration", ::AWS::CloudFormation::SetTypeConfigurationRequest, ::AWS::CloudFormation::SetTypeConfigurationResponse,
      errors: [CFNRegistryException, TypeNotFoundException]

    # Specify the default version of an extension. The default version of an
    # extension will be used in CloudFormation operations.
    query_operation set_type_default_version, "SetTypeDefaultVersion", ::AWS::CloudFormation::SetTypeDefaultVersionRequest, ::AWS::CloudFormation::SetTypeDefaultVersionResponse,
      errors: [CFNRegistryException, TypeNotFoundException]

    # Sends a signal to the specified resource with a success or failure
    # status. You can use the `SignalResource` operation in conjunction with
    # a creation policy or update policy. CloudFormation doesn't proceed
    # with a stack creation or update until resources receive the required
    # number of signals or the timeout period is exceeded. The
    # `SignalResource` operation is useful in cases where you want to send
    # signals from anywhere other than an Amazon EC2 instance.
    query_operation signal_resource, "SignalResource", ::AWS::CloudFormation::SignalResourceRequest, nil, return_type: Nil

    # Starts a scan of the resources in this account in this Region. You can
    # the status of a scan using the `ListResourceScans` API action.
    query_operation start_resource_scan, "StartResourceScan", ::AWS::CloudFormation::StartResourceScanRequest, ::AWS::CloudFormation::StartResourceScanResponse,
      errors: [{ResourceScanInProgressException, "ResourceScanInProgress", "ResourceScanInProgressException"}, {ResourceScanLimitExceededException, "ResourceScanLimitExceeded", "ResourceScanLimitExceededException"}]

    # Stops an in-progress operation on a StackSet and its associated stack
    # instances. StackSets will cancel all the unstarted stack instance
    # deployments and wait for those are in-progress to complete.
    query_operation stop_stack_set_operation, "StopStackSetOperation", ::AWS::CloudFormation::StopStackSetOperationRequest, ::AWS::CloudFormation::StopStackSetOperationResponse,
      errors: [InvalidOperationException, OperationNotFoundException, StackSetNotFoundException]

    # Tests a registered extension to make sure it meets all necessary
    # requirements for being published in the CloudFormation registry.
    #
    # - For resource types, this includes passing all contracts tests
    #   defined for the type.
    # - For modules, this includes determining if the module's model meets
    #   all necessary requirements.
    #
    # For more information, see [Testing your public extension before
    # publishing](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html#publish-extension-testing)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    #
    # If you don't specify a version, CloudFormation uses the default
    # version of the extension in your account and Region for testing.
    #
    # To perform testing, CloudFormation assumes the execution role
    # specified when the type was registered. For more information, see
    # [RegisterType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html).
    #
    # Once you've initiated testing on an extension using `TestType`, you
    # can pass the returned `TypeVersionArn` into
    # [DescribeType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DescribeType.html)
    # to monitor the current test status and test status description for the
    # extension.
    #
    # An extension must have a test status of `PASSED` before it can be
    # published. For more information, see [Publishing extensions to make
    # them available for public
    # use](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-publish.html)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    query_operation test_type, "TestType", ::AWS::CloudFormation::TestTypeRequest, ::AWS::CloudFormation::TestTypeResponse,
      errors: [CFNRegistryException, TypeNotFoundException]

    # Updates a generated template. This can be used to change the name, add
    # and remove resources, refresh resources, and change the
    # `DeletionPolicy` and `UpdateReplacePolicy` settings. You can check the
    # status of the update to the generated template using the
    # `DescribeGeneratedTemplate` API action.
    query_operation update_generated_template, "UpdateGeneratedTemplate", ::AWS::CloudFormation::UpdateGeneratedTemplateRequest, ::AWS::CloudFormation::UpdateGeneratedTemplateResponse,
      errors: [AlreadyExistsException, {GeneratedTemplateNotFoundException, "GeneratedTemplateNotFound", "GeneratedTemplateNotFoundException"}, LimitExceededException]

    # Updates a stack as specified in the template. After the call completes
    # successfully, the stack update starts. You can check the status of the
    # stack through the DescribeStacks action.
    #
    # To get a copy of the template for an existing stack, you can use the
    # GetTemplate action.
    #
    # For more information about updating a stack and monitoring the
    # progress of the update, see [Managing Amazon Web Services resources as
    # a single unit with CloudFormation
    # stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html)
    # in the *CloudFormation User Guide*.
    query_operation update_stack, "UpdateStack", ::AWS::CloudFormation::UpdateStackRequest, ::AWS::CloudFormation::UpdateStackResponse,
      errors: [InsufficientCapabilitiesException, TokenAlreadyExistsException]

    # Updates the parameter values for stack instances for the specified
    # accounts, within the specified Amazon Web Services Regions. A stack
    # instance refers to a stack in a specific account and Region.
    #
    # You can only update stack instances in Amazon Web Services Regions and
    # accounts where they already exist; to create additional stack
    # instances, use
    # [CreateStackInstances](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_CreateStackInstances.html).
    #
    # During StackSet updates, any parameters overridden for a stack
    # instance aren't updated, but retain their overridden value.
    #
    # You can only update the parameter *values* that are specified in the
    # StackSet. To add or delete a parameter itself, use
    # [UpdateStackSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_UpdateStackSet.html)
    # to update the StackSet template. If you add a parameter to a template,
    # before you can override the parameter value specified in the StackSet
    # you must first use
    # [UpdateStackSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_UpdateStackSet.html)
    # to update all stack instances with the updated template and parameter
    # value specified in the StackSet. Once a stack instance has been
    # updated with the new parameter, you can then override the parameter
    # value using `UpdateStackInstances`.
    #
    # **Note:**
    #
    # The maximum number of organizational unit (OUs) supported by a
    # `UpdateStackInstances` operation is 50.
    #
    # If you need more than 50, consider the following options:
    #
    # - *Batch processing:* If you don't want to expose your OU hierarchy,
    #   split up the operations into multiple calls with less than 50 OUs
    #   each.
    # - *Parent OU strategy:* If you don't mind exposing the OU hierarchy,
    #   target a parent OU that contains all desired child OUs.
    query_operation update_stack_instances, "UpdateStackInstances", ::AWS::CloudFormation::UpdateStackInstancesRequest, ::AWS::CloudFormation::UpdateStackInstancesResponse,
      errors: [InvalidOperationException, OperationIdAlreadyExistsException, OperationInProgressException, StackInstanceNotFoundException, StackSetNotFoundException, StaleRequestException],
      idempotency_token: true

    # Updates the StackSet and associated stack instances in the specified
    # accounts and Amazon Web Services Regions.
    #
    # Even if the StackSet operation created by updating the StackSet fails
    # (completely or partially, below or above a specified failure
    # tolerance), the StackSet is updated with your changes. Subsequent
    # CreateStackInstances calls on the specified StackSet use the updated
    # StackSet.
    #
    # **Note:**
    #
    # The maximum number of organizational unit (OUs) supported by a
    # `UpdateStackSet` operation is 50.
    #
    # If you need more than 50, consider the following options:
    #
    # - *Batch processing:* If you don't want to expose your OU hierarchy,
    #   split up the operations into multiple calls with less than 50 OUs
    #   each.
    # - *Parent OU strategy:* If you don't mind exposing the OU hierarchy,
    #   target a parent OU that contains all desired child OUs.
    query_operation update_stack_set, "UpdateStackSet", ::AWS::CloudFormation::UpdateStackSetRequest, ::AWS::CloudFormation::UpdateStackSetResponse,
      errors: [InvalidOperationException, OperationIdAlreadyExistsException, OperationInProgressException, StackInstanceNotFoundException, StackSetNotFoundException, StaleRequestException],
      idempotency_token: true

    # Updates termination protection for the specified stack. If a user
    # attempts to delete a stack with termination protection enabled, the
    # operation fails and the stack remains unchanged. For more information,
    # see [Protect a CloudFormation stack from being
    # deleted](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-protect-stacks.html)
    # in the *CloudFormation User Guide*.
    #
    # For [nested
    # stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html),
    # termination protection is set on the root stack and can't be changed
    # directly on the nested stack.
    query_operation update_termination_protection, "UpdateTerminationProtection", ::AWS::CloudFormation::UpdateTerminationProtectionRequest, ::AWS::CloudFormation::UpdateTerminationProtectionResponse

    # Validates a specified template. CloudFormation first checks if the
    # template is valid JSON. If it isn't, CloudFormation checks if the
    # template is valid YAML. If both these checks fail, CloudFormation
    # returns a template validation error.
    query_operation validate_template, "ValidateTemplate", ::AWS::CloudFormation::ValidateTemplateRequest, ::AWS::CloudFormation::ValidateTemplateResponse

    def describe_account_limits_pages(input : DescribeAccountLimitsRequest) : ::Iterator(DescribeAccountLimitsResponse)
      Paginators::DescribeAccountLimits.new(self, input)
    end

    define_kwargs_overload(:describe_account_limits_pages, DescribeAccountLimitsRequest, ::Iterator(DescribeAccountLimitsResponse))

    def describe_account_limits_each_item(input : DescribeAccountLimitsRequest) : ::Iterator(AccountLimit)
      describe_account_limits_pages(input).flat_map do |page|
        page.account_limits || ::Array(AccountLimit?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_account_limits_each_item, DescribeAccountLimitsRequest, ::Iterator(AccountLimit))

    def describe_change_set_pages(input : DescribeChangeSetRequest) : ::Iterator(DescribeChangeSetResponse)
      Paginators::DescribeChangeSet.new(self, input)
    end

    define_kwargs_overload(:describe_change_set_pages, DescribeChangeSetRequest, ::Iterator(DescribeChangeSetResponse))

    def describe_change_set_each_item(input : DescribeChangeSetRequest) : ::Iterator(Change)
      describe_change_set_pages(input).flat_map do |page|
        page.changes || ::Array(Change?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_change_set_each_item, DescribeChangeSetRequest, ::Iterator(Change))

    def describe_events_pages(input : DescribeEventsRequest) : ::Iterator(DescribeEventsResponse)
      Paginators::DescribeEvents.new(self, input)
    end

    define_kwargs_overload(:describe_events_pages, DescribeEventsRequest, ::Iterator(DescribeEventsResponse))

    def describe_events_each_item(input : DescribeEventsRequest) : ::Iterator(OperationEvent)
      describe_events_pages(input).flat_map do |page|
        page.operation_events || ::Array(OperationEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_events_each_item, DescribeEventsRequest, ::Iterator(OperationEvent))

    def describe_stack_events_pages(input : DescribeStackEventsRequest) : ::Iterator(DescribeStackEventsResponse)
      Paginators::DescribeStackEvents.new(self, input)
    end

    define_kwargs_overload(:describe_stack_events_pages, DescribeStackEventsRequest, ::Iterator(DescribeStackEventsResponse))

    def describe_stack_events_each_item(input : DescribeStackEventsRequest) : ::Iterator(StackEvent)
      describe_stack_events_pages(input).flat_map do |page|
        page.stack_events || ::Array(StackEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_stack_events_each_item, DescribeStackEventsRequest, ::Iterator(StackEvent))

    def describe_stack_resource_drifts_pages(input : DescribeStackResourceDriftsRequest) : ::Iterator(DescribeStackResourceDriftsResponse)
      Paginators::DescribeStackResourceDrifts.new(self, input)
    end

    define_kwargs_overload(:describe_stack_resource_drifts_pages, DescribeStackResourceDriftsRequest, ::Iterator(DescribeStackResourceDriftsResponse))

    def describe_stack_resource_drifts_each_item(input : DescribeStackResourceDriftsRequest) : ::Iterator(StackResourceDrift)
      describe_stack_resource_drifts_pages(input).flat_map do |page|
        page.stack_resource_drifts || ::Array(StackResourceDrift?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_stack_resource_drifts_each_item, DescribeStackResourceDriftsRequest, ::Iterator(StackResourceDrift))

    def describe_stacks_pages(input : DescribeStacksRequest) : ::Iterator(DescribeStacksResponse)
      Paginators::DescribeStacks.new(self, input)
    end

    define_kwargs_overload(:describe_stacks_pages, DescribeStacksRequest, ::Iterator(DescribeStacksResponse))

    def describe_stacks_each_item(input : DescribeStacksRequest) : ::Iterator(Stack)
      describe_stacks_pages(input).flat_map do |page|
        page.stacks || ::Array(Stack?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_stacks_each_item, DescribeStacksRequest, ::Iterator(Stack))

    def list_change_sets_pages(input : ListChangeSetsRequest) : ::Iterator(ListChangeSetsResponse)
      Paginators::ListChangeSets.new(self, input)
    end

    define_kwargs_overload(:list_change_sets_pages, ListChangeSetsRequest, ::Iterator(ListChangeSetsResponse))

    def list_change_sets_each_item(input : ListChangeSetsRequest) : ::Iterator(ChangeSetSummary)
      list_change_sets_pages(input).flat_map do |page|
        page.summaries || ::Array(ChangeSetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_change_sets_each_item, ListChangeSetsRequest, ::Iterator(ChangeSetSummary))

    def list_exports_pages(input : ListExportsRequest) : ::Iterator(ListExportsResponse)
      Paginators::ListExports.new(self, input)
    end

    define_kwargs_overload(:list_exports_pages, ListExportsRequest, ::Iterator(ListExportsResponse))

    def list_exports_each_item(input : ListExportsRequest) : ::Iterator(Export)
      list_exports_pages(input).flat_map do |page|
        page.exports || ::Array(Export?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_exports_each_item, ListExportsRequest, ::Iterator(Export))

    def list_generated_templates_pages(input : ListGeneratedTemplatesRequest) : ::Iterator(ListGeneratedTemplatesResponse)
      Paginators::ListGeneratedTemplates.new(self, input)
    end

    define_kwargs_overload(:list_generated_templates_pages, ListGeneratedTemplatesRequest, ::Iterator(ListGeneratedTemplatesResponse))

    def list_generated_templates_each_item(input : ListGeneratedTemplatesRequest) : ::Iterator(TemplateSummary)
      list_generated_templates_pages(input).flat_map do |page|
        page.summaries || ::Array(TemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_generated_templates_each_item, ListGeneratedTemplatesRequest, ::Iterator(TemplateSummary))

    def list_imports_pages(input : ListImportsRequest) : ::Iterator(ListImportsResponse)
      Paginators::ListImports.new(self, input)
    end

    define_kwargs_overload(:list_imports_pages, ListImportsRequest, ::Iterator(ListImportsResponse))

    def list_imports_each_item(input : ListImportsRequest) : ::Iterator(::String)
      list_imports_pages(input).flat_map do |page|
        page.imports || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_imports_each_item, ListImportsRequest, ::Iterator(::String))

    def list_resource_scan_related_resources_pages(input : ListResourceScanRelatedResourcesRequest) : ::Iterator(ListResourceScanRelatedResourcesResponse)
      Paginators::ListResourceScanRelatedResources.new(self, input)
    end

    define_kwargs_overload(:list_resource_scan_related_resources_pages, ListResourceScanRelatedResourcesRequest, ::Iterator(ListResourceScanRelatedResourcesResponse))

    def list_resource_scan_related_resources_each_item(input : ListResourceScanRelatedResourcesRequest) : ::Iterator(ScannedResource)
      list_resource_scan_related_resources_pages(input).flat_map do |page|
        page.related_resources || ::Array(ScannedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_scan_related_resources_each_item, ListResourceScanRelatedResourcesRequest, ::Iterator(ScannedResource))

    def list_resource_scan_resources_pages(input : ListResourceScanResourcesRequest) : ::Iterator(ListResourceScanResourcesResponse)
      Paginators::ListResourceScanResources.new(self, input)
    end

    define_kwargs_overload(:list_resource_scan_resources_pages, ListResourceScanResourcesRequest, ::Iterator(ListResourceScanResourcesResponse))

    def list_resource_scan_resources_each_item(input : ListResourceScanResourcesRequest) : ::Iterator(ScannedResource)
      list_resource_scan_resources_pages(input).flat_map do |page|
        page.resources || ::Array(ScannedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_scan_resources_each_item, ListResourceScanResourcesRequest, ::Iterator(ScannedResource))

    def list_resource_scans_pages(input : ListResourceScansRequest) : ::Iterator(ListResourceScansResponse)
      Paginators::ListResourceScans.new(self, input)
    end

    define_kwargs_overload(:list_resource_scans_pages, ListResourceScansRequest, ::Iterator(ListResourceScansResponse))

    def list_resource_scans_each_item(input : ListResourceScansRequest) : ::Iterator(ResourceScanSummary)
      list_resource_scans_pages(input).flat_map do |page|
        page.resource_scan_summaries || ::Array(ResourceScanSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_scans_each_item, ListResourceScansRequest, ::Iterator(ResourceScanSummary))

    def list_stack_instances_pages(input : ListStackInstancesRequest) : ::Iterator(ListStackInstancesResponse)
      Paginators::ListStackInstances.new(self, input)
    end

    define_kwargs_overload(:list_stack_instances_pages, ListStackInstancesRequest, ::Iterator(ListStackInstancesResponse))

    def list_stack_instances_each_item(input : ListStackInstancesRequest) : ::Iterator(StackInstanceSummary)
      list_stack_instances_pages(input).flat_map do |page|
        page.summaries || ::Array(StackInstanceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stack_instances_each_item, ListStackInstancesRequest, ::Iterator(StackInstanceSummary))

    def list_stack_refactor_actions_pages(input : ListStackRefactorActionsRequest) : ::Iterator(ListStackRefactorActionsResponse)
      Paginators::ListStackRefactorActions.new(self, input)
    end

    define_kwargs_overload(:list_stack_refactor_actions_pages, ListStackRefactorActionsRequest, ::Iterator(ListStackRefactorActionsResponse))

    def list_stack_refactor_actions_each_item(input : ListStackRefactorActionsRequest) : ::Iterator(StackRefactorAction)
      list_stack_refactor_actions_pages(input).flat_map do |page|
        page.stack_refactor_actions || ::Array(StackRefactorAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stack_refactor_actions_each_item, ListStackRefactorActionsRequest, ::Iterator(StackRefactorAction))

    def list_stack_refactors_pages(input : ListStackRefactorsRequest) : ::Iterator(ListStackRefactorsResponse)
      Paginators::ListStackRefactors.new(self, input)
    end

    define_kwargs_overload(:list_stack_refactors_pages, ListStackRefactorsRequest, ::Iterator(ListStackRefactorsResponse))

    def list_stack_refactors_each_item(input : ListStackRefactorsRequest) : ::Iterator(StackRefactorSummary)
      list_stack_refactors_pages(input).flat_map do |page|
        page.stack_refactor_summaries || ::Array(StackRefactorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stack_refactors_each_item, ListStackRefactorsRequest, ::Iterator(StackRefactorSummary))

    def list_stack_resources_pages(input : ListStackResourcesRequest) : ::Iterator(ListStackResourcesResponse)
      Paginators::ListStackResources.new(self, input)
    end

    define_kwargs_overload(:list_stack_resources_pages, ListStackResourcesRequest, ::Iterator(ListStackResourcesResponse))

    def list_stack_resources_each_item(input : ListStackResourcesRequest) : ::Iterator(StackResourceSummary)
      list_stack_resources_pages(input).flat_map do |page|
        page.stack_resource_summaries || ::Array(StackResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stack_resources_each_item, ListStackResourcesRequest, ::Iterator(StackResourceSummary))

    def list_stacks_pages(input : ListStacksRequest) : ::Iterator(ListStacksResponse)
      Paginators::ListStacks.new(self, input)
    end

    define_kwargs_overload(:list_stacks_pages, ListStacksRequest, ::Iterator(ListStacksResponse))

    def list_stacks_each_item(input : ListStacksRequest) : ::Iterator(StackSummary)
      list_stacks_pages(input).flat_map do |page|
        page.stack_summaries || ::Array(StackSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stacks_each_item, ListStacksRequest, ::Iterator(StackSummary))

    def list_stack_set_operation_results_pages(input : ListStackSetOperationResultsRequest) : ::Iterator(ListStackSetOperationResultsResponse)
      Paginators::ListStackSetOperationResults.new(self, input)
    end

    define_kwargs_overload(:list_stack_set_operation_results_pages, ListStackSetOperationResultsRequest, ::Iterator(ListStackSetOperationResultsResponse))

    def list_stack_set_operation_results_each_item(input : ListStackSetOperationResultsRequest) : ::Iterator(StackSetOperationResultSummary)
      list_stack_set_operation_results_pages(input).flat_map do |page|
        page.summaries || ::Array(StackSetOperationResultSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stack_set_operation_results_each_item, ListStackSetOperationResultsRequest, ::Iterator(StackSetOperationResultSummary))

    def list_stack_set_operations_pages(input : ListStackSetOperationsRequest) : ::Iterator(ListStackSetOperationsResponse)
      Paginators::ListStackSetOperations.new(self, input)
    end

    define_kwargs_overload(:list_stack_set_operations_pages, ListStackSetOperationsRequest, ::Iterator(ListStackSetOperationsResponse))

    def list_stack_set_operations_each_item(input : ListStackSetOperationsRequest) : ::Iterator(StackSetOperationSummary)
      list_stack_set_operations_pages(input).flat_map do |page|
        page.summaries || ::Array(StackSetOperationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stack_set_operations_each_item, ListStackSetOperationsRequest, ::Iterator(StackSetOperationSummary))

    def list_stack_sets_pages(input : ListStackSetsRequest) : ::Iterator(ListStackSetsResponse)
      Paginators::ListStackSets.new(self, input)
    end

    define_kwargs_overload(:list_stack_sets_pages, ListStackSetsRequest, ::Iterator(ListStackSetsResponse))

    def list_stack_sets_each_item(input : ListStackSetsRequest) : ::Iterator(StackSetSummary)
      list_stack_sets_pages(input).flat_map do |page|
        page.summaries || ::Array(StackSetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stack_sets_each_item, ListStackSetsRequest, ::Iterator(StackSetSummary))

    def list_type_registrations_pages(input : ListTypeRegistrationsRequest) : ::Iterator(ListTypeRegistrationsResponse)
      Paginators::ListTypeRegistrations.new(self, input)
    end

    define_kwargs_overload(:list_type_registrations_pages, ListTypeRegistrationsRequest, ::Iterator(ListTypeRegistrationsResponse))

    def list_type_registrations_each_item(input : ListTypeRegistrationsRequest) : ::Iterator(::String)
      list_type_registrations_pages(input).flat_map do |page|
        page.registration_token_list || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_type_registrations_each_item, ListTypeRegistrationsRequest, ::Iterator(::String))

    def list_types_pages(input : ListTypesRequest) : ::Iterator(ListTypesResponse)
      Paginators::ListTypes.new(self, input)
    end

    define_kwargs_overload(:list_types_pages, ListTypesRequest, ::Iterator(ListTypesResponse))

    def list_types_each_item(input : ListTypesRequest) : ::Iterator(TypeSummary)
      list_types_pages(input).flat_map do |page|
        page.type_summaries || ::Array(TypeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_types_each_item, ListTypesRequest, ::Iterator(TypeSummary))

    def list_type_versions_pages(input : ListTypeVersionsRequest) : ::Iterator(ListTypeVersionsResponse)
      Paginators::ListTypeVersions.new(self, input)
    end

    define_kwargs_overload(:list_type_versions_pages, ListTypeVersionsRequest, ::Iterator(ListTypeVersionsResponse))

    def list_type_versions_each_item(input : ListTypeVersionsRequest) : ::Iterator(TypeVersionSummary)
      list_type_versions_pages(input).flat_map do |page|
        page.type_version_summaries || ::Array(TypeVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_type_versions_each_item, ListTypeVersionsRequest, ::Iterator(TypeVersionSummary))

    # Wait until change set status is CREATE_COMPLETE.
    def wait_until_change_set_create_complete(input : DescribeChangeSetRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeChangeSetResponse
      AWS::Waiters.poll(
        waiter_name: "ChangeSetCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeChangeSetResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_change_set(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationError"))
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
      end.as(DescribeChangeSetResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_change_set_create_complete, DescribeChangeSetRequest, DescribeChangeSetResponse)

    # Wait until the stack refactor status is CREATE_COMPLETE.
    def wait_until_stack_refactor_create_complete(input : DescribeStackRefactorRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeStackRefactorResponse
      AWS::Waiters.poll(
        waiter_name: "StackRefactorCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeStackRefactorResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_stack_refactor(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationError"))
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
      end.as(DescribeStackRefactorResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_stack_refactor_create_complete, DescribeStackRefactorRequest, DescribeStackRefactorResponse)

    # Wait until the stack refactor status is EXECUTE_COMPLETE.
    def wait_until_stack_refactor_execute_complete(input : DescribeStackRefactorRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeStackRefactorResponse
      AWS::Waiters.poll(
        waiter_name: "StackRefactorExecuteComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeStackRefactorResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_stack_refactor(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.execution_status).try { |__v| __v.to_s == "EXECUTE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.execution_status).try { |__v| __v.to_s == "EXECUTE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.execution_status).try { |__v| __v.to_s == "ROLLBACK_COMPLETE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationError"))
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
      end.as(DescribeStackRefactorResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_stack_refactor_execute_complete, DescribeStackRefactorRequest, DescribeStackRefactorResponse)

    # Wait until stack status is CREATE_COMPLETE.
    def wait_until_stack_create_complete(input : DescribeStacksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeStacksResponse
      AWS::Waiters.poll(
        waiter_name: "StackCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeStacksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_stacks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "CREATE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "UPDATE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "UPDATE_IN_PROGRESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "UPDATE_COMPLETE_CLEANUP_IN_PROGRESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "UPDATE_ROLLBACK_IN_PROGRESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "UPDATE_ROLLBACK_FAILED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "UPDATE_ROLLBACK_COMPLETE_CLEANUP_IN_PROGRESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "UPDATE_ROLLBACK_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "DELETE_COMPLETE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "ROLLBACK_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "ROLLBACK_COMPLETE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationError"))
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
      end.as(DescribeStacksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_stack_create_complete, DescribeStacksRequest, DescribeStacksResponse)

    # Wait until stack status is DELETE_COMPLETE.
    def wait_until_stack_delete_complete(input : DescribeStacksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeStacksResponse?
      AWS::Waiters.poll(
        waiter_name: "StackDeleteComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeStacksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_stacks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "DELETE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationError"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "ROLLBACK_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "UPDATE_ROLLBACK_IN_PROGRESS" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "UPDATE_ROLLBACK_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "UPDATE_ROLLBACK_COMPLETE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "UPDATE_COMPLETE" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeStacksResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_stack_delete_complete, DescribeStacksRequest, DescribeStacksResponse?)

    def wait_until_stack_exists(input : DescribeStacksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeStacksResponse
      AWS::Waiters.poll(
        waiter_name: "StackExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeStacksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_stacks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && (__succeeded)
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationError"))
          __matched_state = "retry"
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
      end.as(DescribeStacksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_stack_exists, DescribeStacksRequest, DescribeStacksResponse)

    # Wait until stack status is IMPORT_COMPLETE.
    def wait_until_stack_import_complete(input : DescribeStacksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeStacksResponse
      AWS::Waiters.poll(
        waiter_name: "StackImportComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeStacksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_stacks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "IMPORT_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "ROLLBACK_COMPLETE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "ROLLBACK_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "IMPORT_ROLLBACK_IN_PROGRESS" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "IMPORT_ROLLBACK_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "IMPORT_ROLLBACK_COMPLETE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationError"))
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
      end.as(DescribeStacksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_stack_import_complete, DescribeStacksRequest, DescribeStacksResponse)

    # Wait until stack status is UPDATE_ROLLBACK_COMPLETE.
    def wait_until_stack_rollback_complete(input : DescribeStacksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeStacksResponse
      AWS::Waiters.poll(
        waiter_name: "StackRollbackComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeStacksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_stacks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "UPDATE_ROLLBACK_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "UPDATE_ROLLBACK_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationError"))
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
      end.as(DescribeStacksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_stack_rollback_complete, DescribeStacksRequest, DescribeStacksResponse)

    # Wait until stack status is UPDATE_COMPLETE.
    def wait_until_stack_update_complete(input : DescribeStacksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeStacksResponse
      AWS::Waiters.poll(
        waiter_name: "StackUpdateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeStacksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_stacks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "UPDATE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "UPDATE_ROLLBACK_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.stacks).try(&.map { |__el| __el.try(&.stack_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "UPDATE_ROLLBACK_COMPLETE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ValidationError"))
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
      end.as(DescribeStacksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_stack_update_complete, DescribeStacksRequest, DescribeStacksResponse)

    # Wait until type registration is COMPLETE.
    def wait_until_type_registration_complete(input : DescribeTypeRegistrationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeTypeRegistrationResponse
      AWS::Waiters.poll(
        waiter_name: "TypeRegistrationComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeTypeRegistrationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_type_registration(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.progress_status).try { |__v| __v.to_s == "COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.progress_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(DescribeTypeRegistrationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_type_registration_complete, DescribeTypeRegistrationRequest, DescribeTypeRegistrationResponse)
    OPERATIONS = {
      {name: :activate_organizations_access, input: ActivateOrganizationsAccessRequest, output: ActivateOrganizationsAccessResponse, kind: :request},
      {name: :activate_type, input: ActivateTypeRequest, output: ActivateTypeResponse, kind: :request},
      {name: :batch_describe_type_configurations, input: BatchDescribeTypeConfigurationsRequest, output: BatchDescribeTypeConfigurationsResponse, kind: :request},
      {name: :cancel_update_stack, input: CancelUpdateStackRequest, output: Nil, kind: :request},
      {name: :continue_update_rollback, input: ContinueUpdateRollbackRequest, output: ContinueUpdateRollbackResponse, kind: :request},
      {name: :create_change_set, input: CreateChangeSetRequest, output: CreateChangeSetResponse, kind: :request},
      {name: :create_generated_template, input: CreateGeneratedTemplateRequest, output: CreateGeneratedTemplateResponse, kind: :request},
      {name: :create_stack, input: CreateStackRequest, output: CreateStackResponse, kind: :request},
      {name: :create_stack_instances, input: CreateStackInstancesRequest, output: CreateStackInstancesResponse, kind: :request},
      {name: :create_stack_refactor, input: CreateStackRefactorRequest, output: CreateStackRefactorResponse, kind: :request},
      {name: :create_stack_set, input: CreateStackSetRequest, output: CreateStackSetResponse, kind: :request},
      {name: :deactivate_organizations_access, input: DeactivateOrganizationsAccessRequest, output: DeactivateOrganizationsAccessResponse, kind: :request},
      {name: :deactivate_type, input: DeactivateTypeRequest, output: DeactivateTypeResponse, kind: :request},
      {name: :delete_change_set, input: DeleteChangeSetRequest, output: DeleteChangeSetResponse, kind: :request},
      {name: :delete_generated_template, input: DeleteGeneratedTemplateRequest, output: Nil, kind: :request},
      {name: :delete_stack, input: DeleteStackRequest, output: Nil, kind: :request},
      {name: :delete_stack_instances, input: DeleteStackInstancesRequest, output: DeleteStackInstancesResponse, kind: :request},
      {name: :delete_stack_set, input: DeleteStackSetRequest, output: DeleteStackSetResponse, kind: :request},
      {name: :delete_type_policy, input: DeleteTypePolicyRequest, output: DeleteTypePolicyResponse, kind: :request},
      {name: :deregister_type, input: DeregisterTypeRequest, output: DeregisterTypeResponse, kind: :request},
      {name: :describe_account_limits, input: DescribeAccountLimitsRequest, output: DescribeAccountLimitsResponse, kind: :request},
      {name: :describe_change_set, input: DescribeChangeSetRequest, output: DescribeChangeSetResponse, kind: :request},
      {name: :describe_change_set_hooks, input: DescribeChangeSetHooksRequest, output: DescribeChangeSetHooksResponse, kind: :request},
      {name: :describe_events, input: DescribeEventsRequest, output: DescribeEventsResponse, kind: :request},
      {name: :describe_generated_template, input: DescribeGeneratedTemplateRequest, output: DescribeGeneratedTemplateResponse, kind: :request},
      {name: :describe_organizations_access, input: DescribeOrganizationsAccessRequest, output: DescribeOrganizationsAccessResponse, kind: :request},
      {name: :describe_publisher, input: DescribePublisherRequest, output: DescribePublisherResponse, kind: :request},
      {name: :describe_resource_scan, input: DescribeResourceScanRequest, output: DescribeResourceScanResponse, kind: :request},
      {name: :describe_stack_drift_detection_status, input: DescribeStackDriftDetectionStatusRequest, output: DescribeStackDriftDetectionStatusResponse, kind: :request},
      {name: :describe_stack_events, input: DescribeStackEventsRequest, output: DescribeStackEventsResponse, kind: :request},
      {name: :describe_stack_instance, input: DescribeStackInstanceRequest, output: DescribeStackInstanceResponse, kind: :request},
      {name: :describe_stack_refactor, input: DescribeStackRefactorRequest, output: DescribeStackRefactorResponse, kind: :request},
      {name: :describe_stack_resource, input: DescribeStackResourceRequest, output: DescribeStackResourceResponse, kind: :request},
      {name: :describe_stack_resource_drifts, input: DescribeStackResourceDriftsRequest, output: DescribeStackResourceDriftsResponse, kind: :request},
      {name: :describe_stack_resources, input: DescribeStackResourcesRequest, output: DescribeStackResourcesResponse, kind: :request},
      {name: :describe_stacks, input: DescribeStacksRequest, output: DescribeStacksResponse, kind: :request},
      {name: :describe_stack_set, input: DescribeStackSetRequest, output: DescribeStackSetResponse, kind: :request},
      {name: :describe_stack_set_operation, input: DescribeStackSetOperationRequest, output: DescribeStackSetOperationResponse, kind: :request},
      {name: :describe_type, input: DescribeTypeRequest, output: DescribeTypeResponse, kind: :request},
      {name: :describe_type_registration, input: DescribeTypeRegistrationRequest, output: DescribeTypeRegistrationResponse, kind: :request},
      {name: :detect_stack_drift, input: DetectStackDriftRequest, output: DetectStackDriftResponse, kind: :request},
      {name: :detect_stack_resource_drift, input: DetectStackResourceDriftRequest, output: DetectStackResourceDriftResponse, kind: :request},
      {name: :detect_stack_set_drift, input: DetectStackSetDriftRequest, output: DetectStackSetDriftResponse, kind: :request},
      {name: :estimate_template_cost, input: EstimateTemplateCostRequest, output: EstimateTemplateCostResponse, kind: :request},
      {name: :execute_change_set, input: ExecuteChangeSetRequest, output: ExecuteChangeSetResponse, kind: :request},
      {name: :execute_stack_refactor, input: ExecuteStackRefactorRequest, output: Nil, kind: :request},
      {name: :get_generated_template, input: GetGeneratedTemplateRequest, output: GetGeneratedTemplateResponse, kind: :request},
      {name: :get_hook_result, input: GetHookResultRequest, output: GetHookResultResponse, kind: :request},
      {name: :get_stack_policy, input: GetStackPolicyRequest, output: GetStackPolicyResponse, kind: :request},
      {name: :get_template, input: GetTemplateRequest, output: GetTemplateResponse, kind: :request},
      {name: :get_template_summary, input: GetTemplateSummaryRequest, output: GetTemplateSummaryResponse, kind: :request},
      {name: :get_type_policy, input: GetTypePolicyRequest, output: GetTypePolicyResponse, kind: :request},
      {name: :import_stacks_to_stack_set, input: ImportStacksToStackSetRequest, output: ImportStacksToStackSetResponse, kind: :request},
      {name: :list_change_sets, input: ListChangeSetsRequest, output: ListChangeSetsResponse, kind: :request},
      {name: :list_exports, input: ListExportsRequest, output: ListExportsResponse, kind: :request},
      {name: :list_generated_templates, input: ListGeneratedTemplatesRequest, output: ListGeneratedTemplatesResponse, kind: :request},
      {name: :list_hook_results, input: ListHookResultsRequest, output: ListHookResultsResponse, kind: :request},
      {name: :list_imports, input: ListImportsRequest, output: ListImportsResponse, kind: :request},
      {name: :list_resource_scan_related_resources, input: ListResourceScanRelatedResourcesRequest, output: ListResourceScanRelatedResourcesResponse, kind: :request},
      {name: :list_resource_scan_resources, input: ListResourceScanResourcesRequest, output: ListResourceScanResourcesResponse, kind: :request},
      {name: :list_resource_scans, input: ListResourceScansRequest, output: ListResourceScansResponse, kind: :request},
      {name: :list_stack_instance_resource_drifts, input: ListStackInstanceResourceDriftsRequest, output: ListStackInstanceResourceDriftsResponse, kind: :request},
      {name: :list_stack_instances, input: ListStackInstancesRequest, output: ListStackInstancesResponse, kind: :request},
      {name: :list_stack_refactor_actions, input: ListStackRefactorActionsRequest, output: ListStackRefactorActionsResponse, kind: :request},
      {name: :list_stack_refactors, input: ListStackRefactorsRequest, output: ListStackRefactorsResponse, kind: :request},
      {name: :list_stack_resources, input: ListStackResourcesRequest, output: ListStackResourcesResponse, kind: :request},
      {name: :list_stacks, input: ListStacksRequest, output: ListStacksResponse, kind: :request},
      {name: :list_stack_set_auto_deployment_targets, input: ListStackSetAutoDeploymentTargetsRequest, output: ListStackSetAutoDeploymentTargetsResponse, kind: :request},
      {name: :list_stack_set_operation_results, input: ListStackSetOperationResultsRequest, output: ListStackSetOperationResultsResponse, kind: :request},
      {name: :list_stack_set_operations, input: ListStackSetOperationsRequest, output: ListStackSetOperationsResponse, kind: :request},
      {name: :list_stack_sets, input: ListStackSetsRequest, output: ListStackSetsResponse, kind: :request},
      {name: :list_type_registrations, input: ListTypeRegistrationsRequest, output: ListTypeRegistrationsResponse, kind: :request},
      {name: :list_types, input: ListTypesRequest, output: ListTypesResponse, kind: :request},
      {name: :list_type_versions, input: ListTypeVersionsRequest, output: ListTypeVersionsResponse, kind: :request},
      {name: :publish_type, input: PublishTypeRequest, output: PublishTypeResponse, kind: :request},
      {name: :put_type_policy, input: PutTypePolicyRequest, output: PutTypePolicyResponse, kind: :request},
      {name: :record_handler_progress, input: RecordHandlerProgressRequest, output: RecordHandlerProgressResponse, kind: :request},
      {name: :register_publisher, input: RegisterPublisherRequest, output: RegisterPublisherResponse, kind: :request},
      {name: :register_type, input: RegisterTypeRequest, output: RegisterTypeResponse, kind: :request},
      {name: :remove_alias, input: RemoveAliasRequest, output: Nil, kind: :request},
      {name: :rollback_stack, input: RollbackStackRequest, output: RollbackStackResponse, kind: :request},
      {name: :set_alias, input: SetAliasRequest, output: Nil, kind: :request},
      {name: :set_stack_policy, input: SetStackPolicyRequest, output: Nil, kind: :request},
      {name: :set_type_configuration, input: SetTypeConfigurationRequest, output: SetTypeConfigurationResponse, kind: :request},
      {name: :set_type_default_version, input: SetTypeDefaultVersionRequest, output: SetTypeDefaultVersionResponse, kind: :request},
      {name: :signal_resource, input: SignalResourceRequest, output: Nil, kind: :request},
      {name: :start_resource_scan, input: StartResourceScanRequest, output: StartResourceScanResponse, kind: :request},
      {name: :stop_stack_set_operation, input: StopStackSetOperationRequest, output: StopStackSetOperationResponse, kind: :request},
      {name: :test_type, input: TestTypeRequest, output: TestTypeResponse, kind: :request},
      {name: :update_generated_template, input: UpdateGeneratedTemplateRequest, output: UpdateGeneratedTemplateResponse, kind: :request},
      {name: :update_stack, input: UpdateStackRequest, output: UpdateStackResponse, kind: :request},
      {name: :update_stack_instances, input: UpdateStackInstancesRequest, output: UpdateStackInstancesResponse, kind: :request},
      {name: :update_stack_set, input: UpdateStackSetRequest, output: UpdateStackSetResponse, kind: :request},
      {name: :update_termination_protection, input: UpdateTerminationProtectionRequest, output: UpdateTerminationProtectionResponse, kind: :request},
      {name: :validate_template, input: ValidateTemplateRequest, output: ValidateTemplateResponse, kind: :request},
    }
  end
end
