require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SSM
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonSSM", "ssm", "1.1", config, sdk_id: "SSM")
    end

    # Adds or overwrites one or more tags for the specified resource. *Tags*
    # are metadata that you can assign to your automations, documents,
    # managed nodes, maintenance windows, Parameter Store parameters, and
    # patch baselines. Tags enable you to categorize your resources in
    # different ways, for example, by purpose, owner, or environment. Each
    # tag consists of a key and an optional value, both of which you define.
    # For example, you could define a set of tags for your account's managed
    # nodes that helps you track each node's owner and stack level. For
    # example:
    #
    # - `Key=Owner,Value=DbAdmin`
    # - `Key=Owner,Value=SysAdmin`
    # - `Key=Owner,Value=Dev`
    # - `Key=Stack,Value=Production`
    # - `Key=Stack,Value=Pre-Production`
    # - `Key=Stack,Value=Test`
    #
    # Most resources can have a maximum of 50 tags. Automations can have a
    # maximum of 5 tags.
    #
    # We recommend that you devise a set of tag keys that meets your needs
    # for each resource type. Using a consistent set of tag keys makes it
    # easier for you to manage your resources. You can search and filter the
    # resources based on the tags you add. Tags don't have any semantic
    # meaning to and are interpreted strictly as a string of characters.
    #
    # For more information about using tags with Amazon Elastic Compute
    # Cloud (Amazon EC2) instances, see [Tag your Amazon EC2
    # resources](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html)
    # in the *Amazon EC2 User Guide*.
    json_operation add_tags_to_resource, "AddTagsToResource", ::AWS::SSM::AddTagsToResourceRequest, ::AWS::SSM::AddTagsToResourceResponse,
      errors: [InternalServerError, InvalidResourceId, InvalidResourceType, TooManyTagsError, TooManyUpdates]

    # Associates a related item to a Systems Manager OpsCenter OpsItem. For
    # example, you can associate an Incident Manager incident or analysis
    # with an OpsItem. Incident Manager and OpsCenter are tools in Amazon
    # Web Services Systems Manager.
    json_operation associate_ops_item_related_item, "AssociateOpsItemRelatedItem", ::AWS::SSM::AssociateOpsItemRelatedItemRequest, ::AWS::SSM::AssociateOpsItemRelatedItemResponse,
      errors: [InternalServerError, OpsItemConflictException, OpsItemInvalidParameterException, OpsItemLimitExceededException, OpsItemNotFoundException, OpsItemRelatedItemAlreadyExistsException]

    # Attempts to cancel the command specified by the Command ID. There is
    # no guarantee that the command will be terminated and the underlying
    # process stopped.
    json_operation cancel_command, "CancelCommand", ::AWS::SSM::CancelCommandRequest, ::AWS::SSM::CancelCommandResponse,
      errors: [DuplicateInstanceId, InternalServerError, InvalidCommandId, InvalidInstanceId]

    # Stops a maintenance window execution that is already in progress and
    # cancels any tasks in the window that haven't already starting running.
    # Tasks already in progress will continue to completion.
    json_operation cancel_maintenance_window_execution, "CancelMaintenanceWindowExecution", ::AWS::SSM::CancelMaintenanceWindowExecutionRequest, ::AWS::SSM::CancelMaintenanceWindowExecutionResponse,
      errors: [DoesNotExistException, InternalServerError]

    # Generates an activation code and activation ID you can use to register
    # your on-premises servers, edge devices, or virtual machine (VM) with
    # Amazon Web Services Systems Manager. Registering these machines with
    # Systems Manager makes it possible to manage them using Systems Manager
    # tools. You use the activation code and ID when installing SSM Agent on
    # machines in your hybrid environment. For more information about
    # requirements for managing on-premises machines using Systems Manager,
    # see [Using Amazon Web Services Systems Manager in hybrid and
    # multicloud
    # environments](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-hybrid-multicloud.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # **Note:**
    #
    # Amazon Elastic Compute Cloud (Amazon EC2) instances, edge devices, and
    # on-premises servers and VMs that are configured for Systems Manager
    # are all called *managed nodes*.
    json_operation create_activation, "CreateActivation", ::AWS::SSM::CreateActivationRequest, ::AWS::SSM::CreateActivationResponse,
      errors: [InternalServerError, InvalidParameters]

    # A State Manager association defines the state that you want to
    # maintain on your managed nodes. For example, an association can
    # specify that anti-virus software must be installed and running on your
    # managed nodes, or that certain ports must be closed. For static
    # targets, the association specifies a schedule for when the
    # configuration is reapplied. For dynamic targets, such as an Amazon Web
    # Services resource group or an Amazon Web Services autoscaling group,
    # State Manager, a tool in Amazon Web Services Systems Manager applies
    # the configuration when new managed nodes are added to the group. The
    # association also specifies actions to take when applying the
    # configuration. For example, an association for anti-virus software
    # might run once a day. If the software isn't installed, then State
    # Manager installs it. If the software is installed, but the service
    # isn't running, then the association might instruct State Manager to
    # start the service.
    json_operation create_association, "CreateAssociation", ::AWS::SSM::CreateAssociationRequest, ::AWS::SSM::CreateAssociationResponse,
      errors: [AssociationAlreadyExists, AssociationLimitExceeded, InternalServerError, InvalidDocument, InvalidDocumentVersion, InvalidInstanceId, InvalidOutputLocation, InvalidParameters, InvalidSchedule, InvalidTag, InvalidTarget, InvalidTargetMaps, UnsupportedPlatformType],
      traits: {response_contains_sensitive: true}

    # Associates the specified Amazon Web Services Systems Manager document
    # (SSM document) with the specified managed nodes or targets.
    #
    # When you associate a document with one or more managed nodes using IDs
    # or tags, Amazon Web Services Systems Manager Agent (SSM Agent) running
    # on the managed node processes the document and configures the node as
    # specified.
    #
    # If you associate a document with a managed node that already has an
    # associated document, the system returns the AssociationAlreadyExists
    # exception.
    json_operation create_association_batch, "CreateAssociationBatch", ::AWS::SSM::CreateAssociationBatchRequest, ::AWS::SSM::CreateAssociationBatchResponse,
      errors: [AssociationLimitExceeded, DuplicateInstanceId, InternalServerError, InvalidDocument, InvalidDocumentVersion, InvalidInstanceId, InvalidOutputLocation, InvalidParameters, InvalidSchedule, InvalidTarget, InvalidTargetMaps, UnsupportedPlatformType],
      traits: {response_contains_sensitive: true}

    # Creates a cloud connector that establishes a connection between
    # Systems Manager and a third-party cloud environment.
    json_operation create_cloud_connector, "CreateCloudConnector", ::AWS::SSM::CreateCloudConnectorRequest, ::AWS::SSM::CreateCloudConnectorResponse,
      errors: [ConflictException, InternalServerError, ServiceQuotaExceededException]

    # Creates a Amazon Web Services Systems Manager (SSM document). An SSM
    # document defines the actions that Systems Manager performs on your
    # managed nodes. For more information about SSM documents, including
    # information about supported schemas, features, and syntax, see [Amazon
    # Web Services Systems Manager
    # Documents](https://docs.aws.amazon.com/systems-manager/latest/userguide/documents.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    json_operation create_document, "CreateDocument", ::AWS::SSM::CreateDocumentRequest, ::AWS::SSM::CreateDocumentResponse,
      errors: [DocumentAlreadyExists, DocumentLimitExceeded, InternalServerError, InvalidDocumentContent, InvalidDocumentSchemaVersion, MaxDocumentSizeExceeded, NoLongerSupportedException, TooManyUpdates]

    # Creates a new maintenance window.
    #
    # **Note:**
    #
    # The value you specify for `Duration` determines the specific end time
    # for the maintenance window based on the time it begins. No maintenance
    # window tasks are permitted to start after the resulting endtime minus
    # the number of hours you specify for `Cutoff`. For example, if the
    # maintenance window starts at 3 PM, the duration is three hours, and
    # the value you specify for `Cutoff` is one hour, no maintenance window
    # tasks can start after 5 PM.
    json_operation create_maintenance_window, "CreateMaintenanceWindow", ::AWS::SSM::CreateMaintenanceWindowRequest, ::AWS::SSM::CreateMaintenanceWindowResponse,
      errors: [IdempotentParameterMismatch, InternalServerError, ResourceLimitExceededException],
      idempotency_token: true

    # Creates a new OpsItem. You must have permission in Identity and Access
    # Management (IAM) to create a new OpsItem. For more information, see
    # [Set up
    # OpsCenter](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter-setup.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # Operations engineers and IT professionals use Amazon Web Services
    # Systems Manager OpsCenter to view, investigate, and remediate
    # operational issues impacting the performance and health of their
    # Amazon Web Services resources. For more information, see [Amazon Web
    # Services Systems Manager
    # OpsCenter](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    json_operation create_ops_item, "CreateOpsItem", ::AWS::SSM::CreateOpsItemRequest, ::AWS::SSM::CreateOpsItemResponse,
      errors: [InternalServerError, OpsItemAccessDeniedException, OpsItemAlreadyExistsException, OpsItemInvalidParameterException, OpsItemLimitExceededException]

    # If you create a new application in Application Manager, Amazon Web
    # Services Systems Manager calls this API operation to specify
    # information about the new application, including the application type.
    json_operation create_ops_metadata, "CreateOpsMetadata", ::AWS::SSM::CreateOpsMetadataRequest, ::AWS::SSM::CreateOpsMetadataResponse,
      errors: [InternalServerError, OpsMetadataAlreadyExistsException, OpsMetadataInvalidArgumentException, OpsMetadataLimitExceededException, OpsMetadataTooManyUpdatesException]

    # Creates a patch baseline.
    #
    # **Note:**
    #
    # For information about valid key-value pairs in `PatchFilters` for each
    # supported operating system type, see PatchFilter.
    json_operation create_patch_baseline, "CreatePatchBaseline", ::AWS::SSM::CreatePatchBaselineRequest, ::AWS::SSM::CreatePatchBaselineResponse,
      errors: [IdempotentParameterMismatch, InternalServerError, ResourceLimitExceededException],
      idempotency_token: true

    # A resource data sync helps you view data from multiple sources in a
    # single location. Amazon Web Services Systems Manager offers two types
    # of resource data sync: `SyncToDestination` and `SyncFromSource`.
    #
    # You can configure Systems Manager Inventory to use the
    # `SyncToDestination` type to synchronize Inventory data from multiple
    # Amazon Web Services Regions to a single Amazon Simple Storage Service
    # (Amazon S3) bucket. For more information, see [Creating a resource
    # data sync for
    # Inventory](https://docs.aws.amazon.com/systems-manager/latest/userguide/inventory-create-resource-data-sync.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # You can configure Systems Manager Explorer to use the `SyncFromSource`
    # type to synchronize operational work items (OpsItems) and operational
    # data (OpsData) from multiple Amazon Web Services Regions to a single
    # Amazon S3 bucket. This type can synchronize OpsItems and OpsData from
    # multiple Amazon Web Services accounts and Amazon Web Services Regions
    # or `EntireOrganization` by using Organizations. For more information,
    # see [Setting up Systems Manager Explorer to display data from multiple
    # accounts and
    # Regions](https://docs.aws.amazon.com/systems-manager/latest/userguide/Explorer-resource-data-sync.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # A resource data sync is an asynchronous operation that returns
    # immediately. After a successful initial sync is completed, the system
    # continuously syncs data. To check the status of a sync, use the
    # ListResourceDataSync.
    #
    # **Note:**
    #
    # By default, data isn't encrypted in Amazon S3. We strongly recommend
    # that you enable encryption in Amazon S3 to ensure secure data storage.
    # We also recommend that you secure access to the Amazon S3 bucket by
    # creating a restrictive bucket policy.
    json_operation create_resource_data_sync, "CreateResourceDataSync", ::AWS::SSM::CreateResourceDataSyncRequest, ::AWS::SSM::CreateResourceDataSyncResponse,
      errors: [InternalServerError, ResourceDataSyncAlreadyExistsException, ResourceDataSyncCountExceededException, ResourceDataSyncInvalidConfigurationException]

    # Deletes an activation. You aren't required to delete an activation. If
    # you delete an activation, you can no longer use it to register
    # additional managed nodes. Deleting an activation doesn't de-register
    # managed nodes. You must manually de-register managed nodes.
    json_operation delete_activation, "DeleteActivation", ::AWS::SSM::DeleteActivationRequest, ::AWS::SSM::DeleteActivationResponse,
      errors: [InternalServerError, InvalidActivation, InvalidActivationId, TooManyUpdates]

    # Disassociates the specified Amazon Web Services Systems Manager
    # document (SSM document) from the specified managed node. If you
    # created the association by using the `Targets` parameter, then you
    # must delete the association by using the association ID.
    #
    # When you disassociate a document from a managed node, it doesn't
    # change the configuration of the node. To change the configuration
    # state of a managed node after you disassociate a document, you must
    # create a new document with the desired configuration and associate it
    # with the node.
    json_operation delete_association, "DeleteAssociation", ::AWS::SSM::DeleteAssociationRequest, ::AWS::SSM::DeleteAssociationResponse,
      errors: [AssociationDoesNotExist, InternalServerError, InvalidDocument, InvalidInstanceId, TooManyUpdates]

    # Deletes a cloud connector.
    json_operation delete_cloud_connector, "DeleteCloudConnector", ::AWS::SSM::DeleteCloudConnectorRequest, ::AWS::SSM::DeleteCloudConnectorResponse,
      errors: [ConflictException, InternalServerError, ResourceNotFoundException]

    # Deletes the Amazon Web Services Systems Manager document (SSM
    # document) and all managed node associations to the document.
    #
    # Before you delete the document, we recommend that you use
    # DeleteAssociation to disassociate all managed nodes that are
    # associated with the document.
    json_operation delete_document, "DeleteDocument", ::AWS::SSM::DeleteDocumentRequest, ::AWS::SSM::DeleteDocumentResponse,
      errors: [AssociatedInstances, InternalServerError, InvalidDocument, InvalidDocumentOperation, TooManyUpdates]

    # Delete a custom inventory type or the data associated with a custom
    # Inventory type. Deleting a custom inventory type is also referred to
    # as deleting a custom inventory schema.
    json_operation delete_inventory, "DeleteInventory", ::AWS::SSM::DeleteInventoryRequest, ::AWS::SSM::DeleteInventoryResponse,
      errors: [InternalServerError, InvalidDeleteInventoryParametersException, InvalidInventoryRequestException, InvalidOptionException, InvalidTypeNameException],
      idempotency_token: true

    # Deletes a maintenance window.
    json_operation delete_maintenance_window, "DeleteMaintenanceWindow", ::AWS::SSM::DeleteMaintenanceWindowRequest, ::AWS::SSM::DeleteMaintenanceWindowResponse,
      errors: [InternalServerError]

    # Delete an OpsItem. You must have permission in Identity and Access
    # Management (IAM) to delete an OpsItem.
    #
    # **Important:**
    #
    # Note the following important information about this operation.
    #
    # - Deleting an OpsItem is irreversible. You can't restore a deleted
    #   OpsItem.
    # - This operation uses an *eventual consistency model*, which means the
    #   system can take a few minutes to complete this operation. If you
    #   delete an OpsItem and immediately call, for example, GetOpsItem, the
    #   deleted OpsItem might still appear in the response.
    # - This operation is idempotent. The system doesn't throw an exception
    #   if you repeatedly call this operation for the same OpsItem. If the
    #   first call is successful, all additional calls return the same
    #   successful response as the first call.
    # - This operation doesn't support cross-account calls. A delegated
    #   administrator or management account can't delete OpsItems in other
    #   accounts, even if OpsCenter has been set up for cross-account
    #   administration. For more information about cross-account
    #   administration, see [Setting up OpsCenter to centrally manage
    #   OpsItems across
    #   accounts](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter-setting-up-cross-account.html)
    #   in the *Systems Manager User Guide*.
    json_operation delete_ops_item, "DeleteOpsItem", ::AWS::SSM::DeleteOpsItemRequest, ::AWS::SSM::DeleteOpsItemResponse,
      errors: [InternalServerError, OpsItemInvalidParameterException]

    # Delete OpsMetadata related to an application.
    json_operation delete_ops_metadata, "DeleteOpsMetadata", ::AWS::SSM::DeleteOpsMetadataRequest, ::AWS::SSM::DeleteOpsMetadataResponse,
      errors: [InternalServerError, OpsMetadataInvalidArgumentException, OpsMetadataNotFoundException]

    # Delete a parameter from the system. After deleting a parameter, wait
    # for at least 30 seconds to create a parameter with the same name.
    #
    # **Note:**
    #
    # This operation is authorized against the `ssm:DeleteParameter` action.
    # Denying that action alone doesn't restrict DeleteParameters, which is
    # authorized against its own action. For more information, see
    # [Restricting access to specific parameters and
    # paths](https://docs.aws.amazon.com/systems-manager/latest/userguide/ps-restrict-parameter-access.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    json_operation delete_parameter, "DeleteParameter", ::AWS::SSM::DeleteParameterRequest, ::AWS::SSM::DeleteParameterResponse,
      errors: [InternalServerError, ParameterNotFound]

    # Delete a list of parameters. After deleting a parameter, wait for at
    # least 30 seconds to create a parameter with the same name.
    #
    # **Important:**
    #
    # This operation is authorized against the `ssm:DeleteParameters`
    # action, not against `ssm:DeleteParameter`. Denying
    # `ssm:DeleteParameter` for a parameter doesn't prevent a principal from
    # deleting that parameter with this operation. For more information, see
    # [Restricting access to specific parameters and
    # paths](https://docs.aws.amazon.com/systems-manager/latest/userguide/ps-restrict-parameter-access.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    json_operation delete_parameters, "DeleteParameters", ::AWS::SSM::DeleteParametersRequest, ::AWS::SSM::DeleteParametersResponse,
      errors: [InternalServerError]

    # Deletes a patch baseline.
    json_operation delete_patch_baseline, "DeletePatchBaseline", ::AWS::SSM::DeletePatchBaselineRequest, ::AWS::SSM::DeletePatchBaselineResponse,
      errors: [InternalServerError, ResourceInUseException]

    # Deletes a resource data sync configuration. After the configuration is
    # deleted, changes to data on managed nodes are no longer synced to or
    # from the target. Deleting a sync configuration doesn't delete data.
    json_operation delete_resource_data_sync, "DeleteResourceDataSync", ::AWS::SSM::DeleteResourceDataSyncRequest, ::AWS::SSM::DeleteResourceDataSyncResponse,
      errors: [InternalServerError, ResourceDataSyncInvalidConfigurationException, ResourceDataSyncNotFoundException]

    # Deletes a Systems Manager resource policy. A resource policy helps you
    # to define the IAM entity (for example, an Amazon Web Services account)
    # that can manage your Systems Manager resources. The following
    # resources support Systems Manager resource policies.
    #
    # - `OpsItemGroup` - The resource policy for `OpsItemGroup` enables
    #   Amazon Web Services accounts to view and interact with OpsCenter
    #   operational work items (OpsItems).
    # - `Parameter` - The resource policy is used to share a parameter with
    #   other accounts using Resource Access Manager (RAM). For more
    #   information about cross-account sharing of parameters, see [Working
    #   with shared
    #   parameters](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-shared-parameters.html)
    #   in the *Amazon Web Services Systems Manager User Guide*.
    # - `Document` – Shares the document using Resource Access Manager
    #   (RAM). For more information about sharing documents, see [Sharing
    #   Systems Manager
    #   documents](https://docs.aws.amazon.com/systems-manager/latest/userguide/documents-ssm-sharing.html)
    #   in the *Amazon Web Services Systems Manager User Guide*.
    json_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::SSM::DeleteResourcePolicyRequest, ::AWS::SSM::DeleteResourcePolicyResponse,
      errors: [InternalServerError, MalformedResourcePolicyDocumentException, ResourceNotFoundException, ResourcePolicyConflictException, ResourcePolicyInvalidParameterException, ResourcePolicyNotFoundException]

    # Removes the Default Host Management Configuration (DHMC) for an Amazon
    # Web Services account and Amazon Web Services Region. After you
    # deregister DHMC, Amazon EC2 instances are no longer automatically
    # managed as managed nodes by Amazon Web Services Systems Manager.
    #
    # To use this operation, you must have the following permissions:
    #
    # - You need the `ssm:GetServiceSetting` and `ssm:ResetServiceSetting`
    #   permissions for the
    #   `/ssm/managed-instance/default-ec2-instance-management-role` service
    #   setting.
    #
    # If the registered role is service-managed, you also need the
    # `iam:DeleteRole` permission so that Amazon Web Services Systems
    # Manager can remove the role it created.
    json_operation deregister_default_host_management_configuration, "DeregisterDefaultHostManagementConfiguration", ::AWS::SSM::DeregisterDefaultHostManagementConfigurationRequest, ::AWS::SSM::DeregisterDefaultHostManagementConfigurationResponse,
      errors: [InternalServerError]

    # Removes the server or virtual machine from the list of registered
    # servers.
    #
    # If you want to reregister an on-premises server, edge device, or VM,
    # you must use a different Activation Code and Activation ID than used
    # to register the machine previously. The Activation Code and Activation
    # ID must not have already been used on the maximum number of
    # activations specified when they were created. For more information,
    # see [Deregistering managed nodes in a hybrid and multicloud
    # environment](https://docs.aws.amazon.com/systems-manager/latest/userguide/fleet-manager-deregister-hybrid-nodes.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    json_operation deregister_managed_instance, "DeregisterManagedInstance", ::AWS::SSM::DeregisterManagedInstanceRequest, ::AWS::SSM::DeregisterManagedInstanceResponse,
      errors: [InternalServerError, InvalidInstanceId]

    # Removes a patch group from a patch baseline.
    json_operation deregister_patch_baseline_for_patch_group, "DeregisterPatchBaselineForPatchGroup", ::AWS::SSM::DeregisterPatchBaselineForPatchGroupRequest, ::AWS::SSM::DeregisterPatchBaselineForPatchGroupResponse,
      errors: [InternalServerError, InvalidResourceId]

    # Removes a target from a maintenance window.
    json_operation deregister_target_from_maintenance_window, "DeregisterTargetFromMaintenanceWindow", ::AWS::SSM::DeregisterTargetFromMaintenanceWindowRequest, ::AWS::SSM::DeregisterTargetFromMaintenanceWindowResponse,
      errors: [DoesNotExistException, InternalServerError, TargetInUseException]

    # Removes a task from a maintenance window.
    json_operation deregister_task_from_maintenance_window, "DeregisterTaskFromMaintenanceWindow", ::AWS::SSM::DeregisterTaskFromMaintenanceWindowRequest, ::AWS::SSM::DeregisterTaskFromMaintenanceWindowResponse,
      errors: [DoesNotExistException, InternalServerError]

    # Describes details about the activation, such as the date and time the
    # activation was created, its expiration date, the Identity and Access
    # Management (IAM) role assigned to the managed nodes in the activation,
    # and the number of nodes registered by using this activation.
    json_operation describe_activations, "DescribeActivations", ::AWS::SSM::DescribeActivationsRequest, ::AWS::SSM::DescribeActivationsResponse,
      errors: [InternalServerError, InvalidFilter, InvalidNextToken]

    # Describes the association for the specified target or managed node. If
    # you created the association by using the `Targets` parameter, then you
    # must retrieve the association by using the association ID.
    json_operation describe_association, "DescribeAssociation", ::AWS::SSM::DescribeAssociationRequest, ::AWS::SSM::DescribeAssociationResponse,
      errors: [AssociationDoesNotExist, InternalServerError, InvalidAssociationVersion, InvalidDocument, InvalidInstanceId],
      traits: {response_contains_sensitive: true}

    # Views all executions for a specific association ID.
    json_operation describe_association_executions, "DescribeAssociationExecutions", ::AWS::SSM::DescribeAssociationExecutionsRequest, ::AWS::SSM::DescribeAssociationExecutionsResponse,
      errors: [AssociationDoesNotExist, InternalServerError, InvalidNextToken]

    # Views information about a specific execution of a specific
    # association.
    json_operation describe_association_execution_targets, "DescribeAssociationExecutionTargets", ::AWS::SSM::DescribeAssociationExecutionTargetsRequest, ::AWS::SSM::DescribeAssociationExecutionTargetsResponse,
      errors: [AssociationDoesNotExist, AssociationExecutionDoesNotExist, InternalServerError, InvalidNextToken]

    # Provides details about all active and terminated Automation
    # executions.
    json_operation describe_automation_executions, "DescribeAutomationExecutions", ::AWS::SSM::DescribeAutomationExecutionsRequest, ::AWS::SSM::DescribeAutomationExecutionsResponse,
      errors: [InternalServerError, InvalidFilterKey, InvalidFilterValue, InvalidNextToken]

    # Information about all active and terminated step executions in an
    # Automation workflow.
    json_operation describe_automation_step_executions, "DescribeAutomationStepExecutions", ::AWS::SSM::DescribeAutomationStepExecutionsRequest, ::AWS::SSM::DescribeAutomationStepExecutionsResponse,
      errors: [AutomationExecutionNotFoundException, InternalServerError, InvalidFilterKey, InvalidFilterValue, InvalidNextToken]

    # Lists all patches eligible to be included in a patch baseline.
    #
    # **Note:**
    #
    # Currently, `DescribeAvailablePatches` supports only the Amazon Linux
    # 1, Amazon Linux 2, and Windows Server operating systems.
    json_operation describe_available_patches, "DescribeAvailablePatches", ::AWS::SSM::DescribeAvailablePatchesRequest, ::AWS::SSM::DescribeAvailablePatchesResponse,
      errors: [InternalServerError]

    # Describes the specified Amazon Web Services Systems Manager document
    # (SSM document).
    json_operation describe_document, "DescribeDocument", ::AWS::SSM::DescribeDocumentRequest, ::AWS::SSM::DescribeDocumentResponse,
      errors: [InternalServerError, InvalidDocument, InvalidDocumentVersion]

    # Describes the permissions for a Amazon Web Services Systems Manager
    # document (SSM document). If you created the document, you are the
    # owner. If a document is shared, it can either be shared privately (by
    # specifying a user's Amazon Web Services account ID) or publicly
    # (*All*).
    json_operation describe_document_permission, "DescribeDocumentPermission", ::AWS::SSM::DescribeDocumentPermissionRequest, ::AWS::SSM::DescribeDocumentPermissionResponse,
      errors: [InternalServerError, InvalidDocument, InvalidDocumentOperation, InvalidNextToken, InvalidPermissionType]

    # All associations for the managed nodes.
    json_operation describe_effective_instance_associations, "DescribeEffectiveInstanceAssociations", ::AWS::SSM::DescribeEffectiveInstanceAssociationsRequest, ::AWS::SSM::DescribeEffectiveInstanceAssociationsResponse,
      errors: [InternalServerError, InvalidInstanceId, InvalidNextToken]

    # Retrieves the current effective patches (the patch and the approval
    # state) for the specified patch baseline. Applies to patch baselines
    # for Windows only.
    json_operation describe_effective_patches_for_patch_baseline, "DescribeEffectivePatchesForPatchBaseline", ::AWS::SSM::DescribeEffectivePatchesForPatchBaselineRequest, ::AWS::SSM::DescribeEffectivePatchesForPatchBaselineResponse,
      errors: [DoesNotExistException, InternalServerError, InvalidResourceId, UnsupportedOperatingSystem]

    # The status of the associations for the managed nodes.
    json_operation describe_instance_associations_status, "DescribeInstanceAssociationsStatus", ::AWS::SSM::DescribeInstanceAssociationsStatusRequest, ::AWS::SSM::DescribeInstanceAssociationsStatusResponse,
      errors: [InternalServerError, InvalidInstanceId, InvalidNextToken]

    # Provides information about one or more of your managed nodes,
    # including the operating system platform, SSM Agent version,
    # association status, and IP address. This operation does not return
    # information for nodes that are either Stopped or Terminated.
    #
    # If you specify one or more node IDs, the operation returns information
    # for those managed nodes. If you don't specify node IDs, it returns
    # information for all your managed nodes. If you specify a node ID that
    # isn't valid or a node that you don't own, you receive an error.
    #
    # **Note:**
    #
    # The `IamRole` field returned for this API operation is the role
    # assigned to an Amazon EC2 instance configured with a Systems Manager
    # Quick Setup host management configuration or the role assigned to an
    # on-premises managed node.
    json_operation describe_instance_information, "DescribeInstanceInformation", ::AWS::SSM::DescribeInstanceInformationRequest, ::AWS::SSM::DescribeInstanceInformationResponse,
      errors: [InternalServerError, InvalidFilterKey, InvalidInstanceId, InvalidInstanceInformationFilterValue, InvalidNextToken],
      traits: {response_contains_sensitive: true}

    # Retrieves information about the patches on the specified managed node
    # and their state relative to the patch baseline being used for the
    # node.
    json_operation describe_instance_patches, "DescribeInstancePatches", ::AWS::SSM::DescribeInstancePatchesRequest, ::AWS::SSM::DescribeInstancePatchesResponse,
      errors: [InternalServerError, InvalidFilter, InvalidInstanceId, InvalidNextToken]

    # Retrieves the high-level patch state of one or more managed nodes.
    json_operation describe_instance_patch_states, "DescribeInstancePatchStates", ::AWS::SSM::DescribeInstancePatchStatesRequest, ::AWS::SSM::DescribeInstancePatchStatesResponse,
      errors: [InternalServerError, InvalidNextToken],
      traits: {response_contains_sensitive: true}

    # Retrieves the high-level patch state for the managed nodes in the
    # specified patch group.
    json_operation describe_instance_patch_states_for_patch_group, "DescribeInstancePatchStatesForPatchGroup", ::AWS::SSM::DescribeInstancePatchStatesForPatchGroupRequest, ::AWS::SSM::DescribeInstancePatchStatesForPatchGroupResponse,
      errors: [InternalServerError, InvalidFilter, InvalidNextToken],
      traits: {response_contains_sensitive: true}

    # An API operation used by the Systems Manager console to display
    # information about Systems Manager managed nodes.
    json_operation describe_instance_properties, "DescribeInstanceProperties", ::AWS::SSM::DescribeInstancePropertiesRequest, ::AWS::SSM::DescribeInstancePropertiesResponse,
      errors: [InternalServerError, InvalidActivationId, InvalidDocument, InvalidFilterKey, InvalidInstanceId, InvalidInstancePropertyFilterValue, InvalidNextToken],
      traits: {response_contains_sensitive: true}

    # Describes a specific delete inventory operation.
    json_operation describe_inventory_deletions, "DescribeInventoryDeletions", ::AWS::SSM::DescribeInventoryDeletionsRequest, ::AWS::SSM::DescribeInventoryDeletionsResponse,
      errors: [InternalServerError, InvalidDeletionIdException, InvalidNextToken]

    # Lists the executions of a maintenance window. This includes
    # information about when the maintenance window was scheduled to be
    # active, and information about tasks registered and run with the
    # maintenance window.
    json_operation describe_maintenance_window_executions, "DescribeMaintenanceWindowExecutions", ::AWS::SSM::DescribeMaintenanceWindowExecutionsRequest, ::AWS::SSM::DescribeMaintenanceWindowExecutionsResponse,
      errors: [InternalServerError]

    # Retrieves the individual task executions (one per target) for a
    # particular task run as part of a maintenance window execution.
    json_operation describe_maintenance_window_execution_task_invocations, "DescribeMaintenanceWindowExecutionTaskInvocations", ::AWS::SSM::DescribeMaintenanceWindowExecutionTaskInvocationsRequest, ::AWS::SSM::DescribeMaintenanceWindowExecutionTaskInvocationsResponse,
      errors: [DoesNotExistException, InternalServerError],
      traits: {response_contains_sensitive: true}

    # For a given maintenance window execution, lists the tasks that were
    # run.
    json_operation describe_maintenance_window_execution_tasks, "DescribeMaintenanceWindowExecutionTasks", ::AWS::SSM::DescribeMaintenanceWindowExecutionTasksRequest, ::AWS::SSM::DescribeMaintenanceWindowExecutionTasksResponse,
      errors: [DoesNotExistException, InternalServerError]

    # Retrieves the maintenance windows in an Amazon Web Services account.
    json_operation describe_maintenance_windows, "DescribeMaintenanceWindows", ::AWS::SSM::DescribeMaintenanceWindowsRequest, ::AWS::SSM::DescribeMaintenanceWindowsResponse,
      errors: [InternalServerError],
      traits: {response_contains_sensitive: true}

    # Retrieves information about upcoming executions of a maintenance
    # window.
    json_operation describe_maintenance_window_schedule, "DescribeMaintenanceWindowSchedule", ::AWS::SSM::DescribeMaintenanceWindowScheduleRequest, ::AWS::SSM::DescribeMaintenanceWindowScheduleResponse,
      errors: [DoesNotExistException, InternalServerError]

    # Retrieves information about the maintenance window targets or tasks
    # that a managed node is associated with.
    json_operation describe_maintenance_windows_for_target, "DescribeMaintenanceWindowsForTarget", ::AWS::SSM::DescribeMaintenanceWindowsForTargetRequest, ::AWS::SSM::DescribeMaintenanceWindowsForTargetResponse,
      errors: [InternalServerError]

    # Lists the targets registered with the maintenance window.
    json_operation describe_maintenance_window_targets, "DescribeMaintenanceWindowTargets", ::AWS::SSM::DescribeMaintenanceWindowTargetsRequest, ::AWS::SSM::DescribeMaintenanceWindowTargetsResponse,
      errors: [DoesNotExistException, InternalServerError],
      traits: {response_contains_sensitive: true}

    # Lists the tasks in a maintenance window.
    #
    # **Note:**
    #
    # For maintenance window tasks without a specified target, you can't
    # supply values for `--max-errors` and `--max-concurrency`. Instead, the
    # system inserts a placeholder value of `1`, which may be reported in
    # the response to this command. These values don't affect the running of
    # your task and can be ignored.
    json_operation describe_maintenance_window_tasks, "DescribeMaintenanceWindowTasks", ::AWS::SSM::DescribeMaintenanceWindowTasksRequest, ::AWS::SSM::DescribeMaintenanceWindowTasksResponse,
      errors: [DoesNotExistException, InternalServerError],
      traits: {response_contains_sensitive: true}

    # Query a set of OpsItems. You must have permission in Identity and
    # Access Management (IAM) to query a list of OpsItems. For more
    # information, see [Set up
    # OpsCenter](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter-setup.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # Operations engineers and IT professionals use Amazon Web Services
    # Systems Manager OpsCenter to view, investigate, and remediate
    # operational issues impacting the performance and health of their
    # Amazon Web Services resources. For more information, see [Amazon Web
    # Services Systems Manager
    # OpsCenter](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    json_operation describe_ops_items, "DescribeOpsItems", ::AWS::SSM::DescribeOpsItemsRequest, ::AWS::SSM::DescribeOpsItemsResponse,
      errors: [InternalServerError]

    # Lists the parameters in your Amazon Web Services account or the
    # parameters shared with you when you enable the
    # [Shared](https://docs.aws.amazon.com/systems-manager/latest/APIReference/API_DescribeParameters.html#systemsmanager-DescribeParameters-request-Shared)
    # option.
    #
    # Request results are returned on a best-effort basis. If you specify
    # `MaxResults` in the request, the response includes information up to
    # the limit specified. The number of items returned, however, can be
    # between zero and the value of `MaxResults`. If the service reaches an
    # internal limit while processing the results, it stops the operation
    # and returns the matching values up to that point and a `NextToken`.
    # You can specify the `NextToken` in a subsequent call to get the next
    # set of results.
    #
    # Parameter names can't contain spaces. The service removes any spaces
    # specified for the beginning or end of a parameter name. If the
    # specified name for a parameter contains spaces between characters, the
    # request fails with a `ValidationException` error.
    #
    # **Important:**
    #
    # If you change the KMS key alias for the KMS key used to encrypt a
    # parameter, then you must also update the key alias the parameter uses
    # to reference KMS. Otherwise, `DescribeParameters` retrieves whatever
    # the original key alias was referencing.
    json_operation describe_parameters, "DescribeParameters", ::AWS::SSM::DescribeParametersRequest, ::AWS::SSM::DescribeParametersResponse,
      errors: [InternalServerError, InvalidFilterKey, InvalidFilterOption, InvalidFilterValue, InvalidNextToken]

    # Lists the patch baselines in your Amazon Web Services account.
    json_operation describe_patch_baselines, "DescribePatchBaselines", ::AWS::SSM::DescribePatchBaselinesRequest, ::AWS::SSM::DescribePatchBaselinesResponse,
      errors: [InternalServerError]

    # Lists all patch groups that have been registered with patch baselines.
    json_operation describe_patch_groups, "DescribePatchGroups", ::AWS::SSM::DescribePatchGroupsRequest, ::AWS::SSM::DescribePatchGroupsResponse,
      errors: [InternalServerError]

    # Returns high-level aggregated patch compliance state information for a
    # patch group.
    json_operation describe_patch_group_state, "DescribePatchGroupState", ::AWS::SSM::DescribePatchGroupStateRequest, ::AWS::SSM::DescribePatchGroupStateResponse,
      errors: [InternalServerError, InvalidNextToken]

    # Lists the properties of available patches organized by product,
    # product family, classification, severity, and other properties of
    # available patches. You can use the reported properties in the filters
    # you specify in requests for operations such as CreatePatchBaseline,
    # UpdatePatchBaseline, DescribeAvailablePatches, and
    # DescribePatchBaselines.
    #
    # The following section lists the properties that can be used in filters
    # for each major operating system type:
    #
    # AMAZON_LINUX
    #
    # Valid properties: `PRODUCT` | `CLASSIFICATION` | `SEVERITY`
    #
    # AMAZON_LINUX_2
    #
    # Valid properties: `PRODUCT` | `CLASSIFICATION` | `SEVERITY`
    #
    # AMAZON_LINUX_2023
    #
    # Valid properties: `PRODUCT` | `CLASSIFICATION` | `SEVERITY`
    #
    # CENTOS
    #
    # Valid properties: `PRODUCT` | `CLASSIFICATION` | `SEVERITY`
    #
    # DEBIAN
    #
    # Valid properties: `PRODUCT` | `PRIORITY`
    #
    # MACOS
    #
    # Valid properties: `PRODUCT` | `CLASSIFICATION`
    #
    # ORACLE_LINUX
    #
    # Valid properties: `PRODUCT` | `CLASSIFICATION` | `SEVERITY`
    #
    # REDHAT_ENTERPRISE_LINUX
    #
    # Valid properties: `PRODUCT` | `CLASSIFICATION` | `SEVERITY`
    #
    # SUSE
    #
    # Valid properties: `PRODUCT` | `CLASSIFICATION` | `SEVERITY`
    #
    # UBUNTU
    #
    # Valid properties: `PRODUCT` | `PRIORITY`
    #
    # WINDOWS
    #
    # Valid properties: `PRODUCT` | `PRODUCT_FAMILY` | `CLASSIFICATION` |
    # `MSRC_SEVERITY`
    json_operation describe_patch_properties, "DescribePatchProperties", ::AWS::SSM::DescribePatchPropertiesRequest, ::AWS::SSM::DescribePatchPropertiesResponse,
      errors: [InternalServerError]

    # Retrieves a list of all active sessions (both connected and
    # disconnected) or terminated sessions from the past 30 days.
    json_operation describe_sessions, "DescribeSessions", ::AWS::SSM::DescribeSessionsRequest, ::AWS::SSM::DescribeSessionsResponse,
      errors: [InternalServerError, InvalidFilterKey, InvalidNextToken]

    # Deletes the association between an OpsItem and a related item. For
    # example, this API operation can delete an Incident Manager incident
    # from an OpsItem. Incident Manager is a tool in Amazon Web Services
    # Systems Manager.
    json_operation disassociate_ops_item_related_item, "DisassociateOpsItemRelatedItem", ::AWS::SSM::DisassociateOpsItemRelatedItemRequest, ::AWS::SSM::DisassociateOpsItemRelatedItemResponse,
      errors: [InternalServerError, OpsItemConflictException, OpsItemInvalidParameterException, OpsItemNotFoundException, OpsItemRelatedItemAssociationNotFoundException]

    # Returns a credentials set to be used with just-in-time node access.
    json_operation get_access_token, "GetAccessToken", ::AWS::SSM::GetAccessTokenRequest, ::AWS::SSM::GetAccessTokenResponse,
      errors: [AccessDeniedException, InternalServerError, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Get detailed information about a particular Automation execution.
    json_operation get_automation_execution, "GetAutomationExecution", ::AWS::SSM::GetAutomationExecutionRequest, ::AWS::SSM::GetAutomationExecutionResponse,
      errors: [AutomationExecutionNotFoundException, InternalServerError]

    # Gets the state of a Amazon Web Services Systems Manager change
    # calendar at the current time or a specified time. If you specify a
    # time, `GetCalendarState` returns the state of the calendar at that
    # specific time, and returns the next time that the change calendar
    # state will transition. If you don't specify a time, `GetCalendarState`
    # uses the current time. Change Calendar entries have two possible
    # states: `OPEN` or `CLOSED`.
    #
    # If you specify more than one calendar in a request, the command
    # returns the status of `OPEN` only if all calendars in the request are
    # open. If one or more calendars in the request are closed, the status
    # returned is `CLOSED`.
    #
    # For more information about Change Calendar, a tool in Amazon Web
    # Services Systems Manager, see [Amazon Web Services Systems Manager
    # Change
    # Calendar](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-change-calendar.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    json_operation get_calendar_state, "GetCalendarState", ::AWS::SSM::GetCalendarStateRequest, ::AWS::SSM::GetCalendarStateResponse,
      errors: [InternalServerError, InvalidDocument, InvalidDocumentType, UnsupportedCalendarException]

    # Returns detailed information about a cloud connector.
    json_operation get_cloud_connector, "GetCloudConnector", ::AWS::SSM::GetCloudConnectorRequest, ::AWS::SSM::GetCloudConnectorResponse,
      errors: [InternalServerError, ResourceNotFoundException]

    # Returns detailed information about command execution for an invocation
    # or plugin. The Run Command API follows an eventual consistency model,
    # due to the distributed nature of the system supporting the API. This
    # means that the result of an API command you run that affects your
    # resources might not be immediately visible to all subsequent commands
    # you run. You should keep this in mind when you carry out an API
    # command that immediately follows a previous API command.
    #
    # `GetCommandInvocation` only gives the execution status of a plugin in
    # a document. To get the command execution status on a specific managed
    # node, use ListCommandInvocations. To get the command execution status
    # across managed nodes, use ListCommands.
    json_operation get_command_invocation, "GetCommandInvocation", ::AWS::SSM::GetCommandInvocationRequest, ::AWS::SSM::GetCommandInvocationResponse,
      errors: [InternalServerError, InvalidCommandId, InvalidInstanceId, InvalidPluginName, InvocationDoesNotExist]

    # Retrieves the Session Manager connection status for a managed node to
    # determine whether it is running and ready to receive Session Manager
    # connections.
    json_operation get_connection_status, "GetConnectionStatus", ::AWS::SSM::GetConnectionStatusRequest, ::AWS::SSM::GetConnectionStatusResponse,
      errors: [InternalServerError]

    # Retrieves the default patch baseline. Amazon Web Services Systems
    # Manager supports creating multiple default patch baselines. For
    # example, you can create a default patch baseline for each operating
    # system.
    #
    # If you don't specify an operating system value, the default patch
    # baseline for Windows is returned.
    json_operation get_default_patch_baseline, "GetDefaultPatchBaseline", ::AWS::SSM::GetDefaultPatchBaselineRequest, ::AWS::SSM::GetDefaultPatchBaselineResponse,
      errors: [InternalServerError]

    # Retrieves the current snapshot for the patch baseline the managed node
    # uses. This API is primarily used by the `AWS-RunPatchBaseline` Systems
    # Manager document (SSM document).
    #
    # **Note:**
    #
    # If you run the command locally, such as with the Command Line
    # Interface (CLI), the system attempts to use your local Amazon Web
    # Services credentials and the operation fails. To avoid this, you can
    # run the command in the Amazon Web Services Systems Manager console.
    # Use Run Command, a tool in Amazon Web Services Systems Manager, with
    # an SSM document that enables you to target a managed node with a
    # script or command. For example, run the command using the
    # `AWS-RunShellScript` document or the `AWS-RunPowerShellScript`
    # document.
    json_operation get_deployable_patch_snapshot_for_instance, "GetDeployablePatchSnapshotForInstance", ::AWS::SSM::GetDeployablePatchSnapshotForInstanceRequest, ::AWS::SSM::GetDeployablePatchSnapshotForInstanceResponse,
      errors: [InternalServerError, UnsupportedFeatureRequiredException, UnsupportedOperatingSystem]

    # Gets the contents of the specified Amazon Web Services Systems Manager
    # document (SSM document).
    json_operation get_document, "GetDocument", ::AWS::SSM::GetDocumentRequest, ::AWS::SSM::GetDocumentResponse,
      errors: [InternalServerError, InvalidDocument, InvalidDocumentVersion]

    # Initiates the process of retrieving an existing preview that shows the
    # effects that running a specified Automation runbook would have on the
    # targeted resources.
    json_operation get_execution_preview, "GetExecutionPreview", ::AWS::SSM::GetExecutionPreviewRequest, ::AWS::SSM::GetExecutionPreviewResponse,
      errors: [InternalServerError, ResourceNotFoundException]

    # Query inventory information. This includes managed node status, such
    # as `Stopped` or `Terminated`.
    json_operation get_inventory, "GetInventory", ::AWS::SSM::GetInventoryRequest, ::AWS::SSM::GetInventoryResponse,
      errors: [InternalServerError, InvalidAggregatorException, InvalidFilter, InvalidInventoryGroupException, InvalidNextToken, InvalidResultAttributeException, InvalidTypeNameException]

    # Return a list of inventory type names for the account, or return a
    # list of attribute names for a specific Inventory item type.
    json_operation get_inventory_schema, "GetInventorySchema", ::AWS::SSM::GetInventorySchemaRequest, ::AWS::SSM::GetInventorySchemaResponse,
      errors: [InternalServerError, InvalidNextToken, InvalidTypeNameException]

    # Retrieves a maintenance window.
    json_operation get_maintenance_window, "GetMaintenanceWindow", ::AWS::SSM::GetMaintenanceWindowRequest, ::AWS::SSM::GetMaintenanceWindowResponse,
      errors: [DoesNotExistException, InternalServerError],
      traits: {response_contains_sensitive: true}

    # Retrieves details about a specific a maintenance window execution.
    json_operation get_maintenance_window_execution, "GetMaintenanceWindowExecution", ::AWS::SSM::GetMaintenanceWindowExecutionRequest, ::AWS::SSM::GetMaintenanceWindowExecutionResponse,
      errors: [DoesNotExistException, InternalServerError]

    # Retrieves the details about a specific task run as part of a
    # maintenance window execution.
    json_operation get_maintenance_window_execution_task, "GetMaintenanceWindowExecutionTask", ::AWS::SSM::GetMaintenanceWindowExecutionTaskRequest, ::AWS::SSM::GetMaintenanceWindowExecutionTaskResponse,
      errors: [DoesNotExistException, InternalServerError],
      traits: {response_contains_sensitive: true}

    # Retrieves information about a specific task running on a specific
    # target.
    json_operation get_maintenance_window_execution_task_invocation, "GetMaintenanceWindowExecutionTaskInvocation", ::AWS::SSM::GetMaintenanceWindowExecutionTaskInvocationRequest, ::AWS::SSM::GetMaintenanceWindowExecutionTaskInvocationResponse,
      errors: [DoesNotExistException, InternalServerError],
      traits: {response_contains_sensitive: true}

    # Retrieves the details of a maintenance window task.
    #
    # **Note:**
    #
    # For maintenance window tasks without a specified target, you can't
    # supply values for `--max-errors` and `--max-concurrency`. Instead, the
    # system inserts a placeholder value of `1`, which may be reported in
    # the response to this command. These values don't affect the running of
    # your task and can be ignored.
    #
    # To retrieve a list of tasks in a maintenance window, instead use the
    # DescribeMaintenanceWindowTasks command.
    json_operation get_maintenance_window_task, "GetMaintenanceWindowTask", ::AWS::SSM::GetMaintenanceWindowTaskRequest, ::AWS::SSM::GetMaintenanceWindowTaskResponse,
      errors: [DoesNotExistException, InternalServerError],
      traits: {response_contains_sensitive: true}

    # Get information about an OpsItem by using the ID. You must have
    # permission in Identity and Access Management (IAM) to view information
    # about an OpsItem. For more information, see [Set up
    # OpsCenter](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter-setup.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # Operations engineers and IT professionals use Amazon Web Services
    # Systems Manager OpsCenter to view, investigate, and remediate
    # operational issues impacting the performance and health of their
    # Amazon Web Services resources. For more information, see [Amazon Web
    # Services Systems Manager
    # OpsCenter](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    json_operation get_ops_item, "GetOpsItem", ::AWS::SSM::GetOpsItemRequest, ::AWS::SSM::GetOpsItemResponse,
      errors: [InternalServerError, OpsItemAccessDeniedException, OpsItemNotFoundException]

    # View operational metadata related to an application in Application
    # Manager.
    json_operation get_ops_metadata, "GetOpsMetadata", ::AWS::SSM::GetOpsMetadataRequest, ::AWS::SSM::GetOpsMetadataResponse,
      errors: [InternalServerError, OpsMetadataInvalidArgumentException, OpsMetadataNotFoundException]

    # View a summary of operations metadata (OpsData) based on specified
    # filters and aggregators. OpsData can include information about Amazon
    # Web Services Systems Manager OpsCenter operational workitems
    # (OpsItems) as well as information about any Amazon Web Services
    # resource or service configured to report OpsData to Amazon Web
    # Services Systems Manager Explorer.
    json_operation get_ops_summary, "GetOpsSummary", ::AWS::SSM::GetOpsSummaryRequest, ::AWS::SSM::GetOpsSummaryResponse,
      errors: [InternalServerError, InvalidAggregatorException, InvalidFilter, InvalidNextToken, InvalidTypeNameException, ResourceDataSyncNotFoundException]

    # Get information about a single parameter by specifying the parameter
    # name.
    #
    # Parameter names can't contain spaces. The service removes any spaces
    # specified for the beginning or end of a parameter name. If the
    # specified name for a parameter contains spaces between characters, the
    # request fails with a `ValidationException` error.
    #
    # **Note:**
    #
    # To get information about more than one parameter at a time, use the
    # GetParameters operation.
    #
    # **Note:**
    #
    # This operation is authorized against the `ssm:GetParameter` action.
    # Denying that action alone doesn't restrict GetParameters,
    # GetParameterHistory, or GetParametersByPath, each of which is
    # authorized against its own action. For more information, see [How
    # Parameter Store authorizes parameter
    # retrieval](https://docs.aws.amazon.com/systems-manager/latest/userguide/ps-retrieval-authorization.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # **Note:**
    #
    # Parameter Store throughput defines the number of API transactions per
    # second (TPS) that Systems Manager can process. This applies to
    # `GetParameter`, `GetParameters`, and `PutParameter` API calls for your
    # Amazon Web Services account and Amazon Web Services Region. By
    # default, Parameter Store is configured with a standard throughput
    # quota suitable for low- to moderate-volume workloads. Applications
    # that retrieve configuration data infrequently or operate at smaller
    # scale can use this default setting without additional cost.
    #
    # For higher-volume workloads, you can enable higher throughput. This
    # increases the maximum number of supported transactions per second for
    # your account and Region. Increased throughput supports applications
    # and workloads that need concurrent access to multiple parameters. If
    # you experience `ThrottlingException: Rate exceeded` errors, enable
    # higher throughput. For more information, see [Changing Parameter Store
    # throughput](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-throughput.html).
    json_operation get_parameter, "GetParameter", ::AWS::SSM::GetParameterRequest, ::AWS::SSM::GetParameterResponse,
      errors: [InternalServerError, InvalidKeyId, ParameterNotFound, ParameterVersionNotFound],
      traits: {response_contains_sensitive: true}

    # Retrieves the history of all changes to a parameter.
    #
    # Parameter names can't contain spaces. The service removes any spaces
    # specified for the beginning or end of a parameter name. If the
    # specified name for a parameter contains spaces between characters, the
    # request fails with a `ValidationException` error.
    #
    # **Important:**
    #
    # If you change the KMS key alias for the KMS key used to encrypt a
    # parameter, then you must also update the key alias the parameter uses
    # to reference KMS. Otherwise, `GetParameterHistory` retrieves whatever
    # the original key alias was referencing.
    #
    # **Important:**
    #
    # This operation is authorized against the `ssm:GetParameterHistory`
    # action, not against `ssm:GetParameter`. Because parameter history
    # includes every version of a parameter, including the current one, a
    # principal who is denied `ssm:GetParameter`, `ssm:GetParameters`, and
    # `ssm:GetParametersByPath` but allowed `ssm:GetParameterHistory` can
    # still read the current value. To restrict access to a parameter value,
    # deny every action that can return it. For more information, see [How
    # Parameter Store authorizes parameter
    # retrieval](https://docs.aws.amazon.com/systems-manager/latest/userguide/ps-retrieval-authorization.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    json_operation get_parameter_history, "GetParameterHistory", ::AWS::SSM::GetParameterHistoryRequest, ::AWS::SSM::GetParameterHistoryResponse,
      errors: [InternalServerError, InvalidKeyId, InvalidNextToken, ParameterNotFound],
      traits: {response_contains_sensitive: true}

    # Get information about one or more parameters by specifying multiple
    # parameter names.
    #
    # **Note:**
    #
    # To get information about a single parameter, you can use the
    # GetParameter operation instead.
    #
    # **Important:**
    #
    # This operation is authorized against the `ssm:GetParameters` action,
    # not against `ssm:GetParameter`. Denying `ssm:GetParameter` for a
    # parameter doesn't prevent a principal from retrieving that parameter
    # with this operation. To restrict access to a parameter value, deny
    # every action that can return it. For more information, see [How
    # Parameter Store authorizes parameter
    # retrieval](https://docs.aws.amazon.com/systems-manager/latest/userguide/ps-retrieval-authorization.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # Parameter names can't contain spaces. The service removes any spaces
    # specified for the beginning or end of a parameter name. If the
    # specified name for a parameter contains spaces between characters, the
    # request fails with a `ValidationException` error.
    #
    # **Note:**
    #
    # Parameter Store throughput defines the number of API transactions per
    # second (TPS) that Systems Manager can process. This applies to
    # `GetParameter`, `GetParameters`, and `PutParameter` API calls for your
    # Amazon Web Services account and Amazon Web Services Region. By
    # default, Parameter Store is configured with a standard throughput
    # quota suitable for low- to moderate-volume workloads. Applications
    # that retrieve configuration data infrequently or operate at smaller
    # scale can use this default setting without additional cost.
    #
    # For higher-volume workloads, you can enable higher throughput. This
    # increases the maximum number of supported transactions per second for
    # your account and Region. Increased throughput supports applications
    # and workloads that need concurrent access to multiple parameters. If
    # you experience `ThrottlingException: Rate exceeded` errors, enable
    # higher throughput. For more information, see [Changing Parameter Store
    # throughput](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-throughput.html).
    json_operation get_parameters, "GetParameters", ::AWS::SSM::GetParametersRequest, ::AWS::SSM::GetParametersResponse,
      errors: [InternalServerError, InvalidKeyId],
      traits: {response_contains_sensitive: true}

    # Retrieve information about one or more parameters under a specified
    # level in a hierarchy.
    #
    # **Important:**
    #
    # This operation is authorized against the `ssm:GetParametersByPath`
    # action for the path that you specify in the request. It isn't
    # authorized against the individual parameters that it returns, and it
    # isn't authorized against `ssm:GetParameter`. A principal who is
    # allowed to call this operation for the path `/a` with `Recursive` set
    # to `true` receives every parameter under that path, including `/a/b`,
    # even if a policy explicitly denies access to `/a/b`.
    #
    # To prevent a parameter from being returned by this operation, deny the
    # `ssm:GetParametersByPath` action on every ancestor path that could
    # include the parameter in its results. For more information, see
    # [Restricting access to specific parameters and
    # paths](https://docs.aws.amazon.com/systems-manager/latest/userguide/ps-restrict-parameter-access.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # Request results are returned on a best-effort basis. If you specify
    # `MaxResults` in the request, the response includes information up to
    # the limit specified. The number of items returned, however, can be
    # between zero and the value of `MaxResults`. If the service reaches an
    # internal limit while processing the results, it stops the operation
    # and returns the matching values up to that point and a `NextToken`.
    # You can specify the `NextToken` in a subsequent call to get the next
    # set of results.
    #
    # Parameter names can't contain spaces. The service removes any spaces
    # specified for the beginning or end of a parameter name. If the
    # specified name for a parameter contains spaces between characters, the
    # request fails with a `ValidationException` error.
    json_operation get_parameters_by_path, "GetParametersByPath", ::AWS::SSM::GetParametersByPathRequest, ::AWS::SSM::GetParametersByPathResponse,
      errors: [InternalServerError, InvalidFilterKey, InvalidFilterOption, InvalidFilterValue, InvalidKeyId, InvalidNextToken],
      traits: {response_contains_sensitive: true}

    # Retrieves information about a patch baseline.
    json_operation get_patch_baseline, "GetPatchBaseline", ::AWS::SSM::GetPatchBaselineRequest, ::AWS::SSM::GetPatchBaselineResponse,
      errors: [DoesNotExistException, InternalServerError, InvalidResourceId],
      traits: {response_contains_sensitive: true}

    # Retrieves the patch baseline that should be used for the specified
    # patch group.
    json_operation get_patch_baseline_for_patch_group, "GetPatchBaselineForPatchGroup", ::AWS::SSM::GetPatchBaselineForPatchGroupRequest, ::AWS::SSM::GetPatchBaselineForPatchGroupResponse,
      errors: [InternalServerError]

    # Returns an array of the `Policy` object.
    json_operation get_resource_policies, "GetResourcePolicies", ::AWS::SSM::GetResourcePoliciesRequest, ::AWS::SSM::GetResourcePoliciesResponse,
      errors: [InternalServerError, ResourceNotFoundException, ResourcePolicyInvalidParameterException]

    # `ServiceSetting` is an account-level setting for an Amazon Web
    # Services service. This setting defines how a user interacts with or
    # uses a service or a feature of a service. For example, if an Amazon
    # Web Services service charges money to the account based on feature or
    # service usage, then the Amazon Web Services service team might create
    # a default setting of `false`. This means the user can't use this
    # feature unless they change the setting to `true` and intentionally opt
    # in for a paid feature.
    #
    # Services map a `SettingId` object to a setting value. Amazon Web
    # Services services teams define the default value for a `SettingId`.
    # You can't create a new `SettingId`, but you can overwrite the default
    # value if you have the `ssm:UpdateServiceSetting` permission for the
    # setting. Use the UpdateServiceSetting API operation to change the
    # default setting. Or use the ResetServiceSetting to change the value
    # back to the original value defined by the Amazon Web Services service
    # team.
    #
    # Query the current service setting for the Amazon Web Services account.
    json_operation get_service_setting, "GetServiceSetting", ::AWS::SSM::GetServiceSettingRequest, ::AWS::SSM::GetServiceSettingResponse,
      errors: [InternalServerError, ServiceSettingNotFound]

    # A parameter label is a user-defined alias to help you manage different
    # versions of a parameter. When you modify a parameter, Amazon Web
    # Services Systems Manager automatically saves a new version and
    # increments the version number by one. A label can help you remember
    # the purpose of a parameter when there are multiple versions.
    #
    # Parameter labels have the following requirements and restrictions.
    #
    # - A version of a parameter can have a maximum of 10 labels.
    # - You can't attach the same label to different versions of the same
    #   parameter. For example, if version 1 has the label Production, then
    #   you can't attach Production to version 2.
    # - You can move a label from one version of a parameter to another.
    # - You can't create a label when you create a new parameter. You must
    #   attach a label to a specific version of a parameter.
    # - If you no longer want to use a parameter label, then you can either
    #   delete it or move it to a different version of a parameter.
    # - A label can have a maximum of 100 characters.
    # - Labels can contain letters (case sensitive), numbers, periods (.),
    #   hyphens (-), or underscores (_).
    # - Labels can't begin with a number, "`aws`" or "`ssm`" (not case
    #   sensitive). If a label fails to meet these requirements, then the
    #   label isn't associated with a parameter and the system displays it
    #   in the list of InvalidLabels.
    # - Parameter names can't contain spaces. The service removes any spaces
    #   specified for the beginning or end of a parameter name. If the
    #   specified name for a parameter contains spaces between characters,
    #   the request fails with a `ValidationException` error.
    json_operation label_parameter_version, "LabelParameterVersion", ::AWS::SSM::LabelParameterVersionRequest, ::AWS::SSM::LabelParameterVersionResponse,
      errors: [InternalServerError, ParameterNotFound, ParameterVersionLabelLimitExceeded, ParameterVersionNotFound, TooManyUpdates]

    # Returns all State Manager associations in the current Amazon Web
    # Services account and Amazon Web Services Region. You can limit the
    # results to a specific State Manager association document or managed
    # node by specifying a filter. State Manager is a tool in Amazon Web
    # Services Systems Manager.
    json_operation list_associations, "ListAssociations", ::AWS::SSM::ListAssociationsRequest, ::AWS::SSM::ListAssociationsResponse,
      errors: [InternalServerError, InvalidNextToken]

    # Retrieves all versions of an association for a specific association
    # ID.
    json_operation list_association_versions, "ListAssociationVersions", ::AWS::SSM::ListAssociationVersionsRequest, ::AWS::SSM::ListAssociationVersionsResponse,
      errors: [AssociationDoesNotExist, InternalServerError, InvalidNextToken],
      traits: {response_contains_sensitive: true}

    # Returns a list of cloud connectors in the current Amazon Web Services
    # account and Amazon Web Services Region.
    json_operation list_cloud_connectors, "ListCloudConnectors", ::AWS::SSM::ListCloudConnectorsRequest, ::AWS::SSM::ListCloudConnectorsResponse,
      errors: [InternalServerError]

    # An invocation is copy of a command sent to a specific managed node. A
    # command can apply to one or more managed nodes. A command invocation
    # applies to one managed node. For example, if a user runs `SendCommand`
    # against three managed nodes, then a command invocation is created for
    # each requested managed node ID. `ListCommandInvocations` provide
    # status about command execution.
    json_operation list_command_invocations, "ListCommandInvocations", ::AWS::SSM::ListCommandInvocationsRequest, ::AWS::SSM::ListCommandInvocationsResponse,
      errors: [InternalServerError, InvalidCommandId, InvalidFilterKey, InvalidInstanceId, InvalidNextToken]

    # Lists the commands requested by users of the Amazon Web Services
    # account.
    json_operation list_commands, "ListCommands", ::AWS::SSM::ListCommandsRequest, ::AWS::SSM::ListCommandsResponse,
      errors: [InternalServerError, InvalidCommandId, InvalidFilterKey, InvalidInstanceId, InvalidNextToken],
      traits: {response_contains_sensitive: true}

    # For a specified resource ID, this API operation returns a list of
    # compliance statuses for different resource types. Currently, you can
    # only specify one resource ID per call. List results depend on the
    # criteria specified in the filter.
    json_operation list_compliance_items, "ListComplianceItems", ::AWS::SSM::ListComplianceItemsRequest, ::AWS::SSM::ListComplianceItemsResponse,
      errors: [InternalServerError, InvalidFilter, InvalidNextToken, InvalidResourceId, InvalidResourceType]

    # Returns a summary count of compliant and non-compliant resources for a
    # compliance type. For example, this call can return State Manager
    # associations, patches, or custom compliance types according to the
    # filter criteria that you specify.
    json_operation list_compliance_summaries, "ListComplianceSummaries", ::AWS::SSM::ListComplianceSummariesRequest, ::AWS::SSM::ListComplianceSummariesResponse,
      errors: [InternalServerError, InvalidFilter, InvalidNextToken]

    # **Important:**
    #
    # Amazon Web Services Systems Manager Change Manager is no longer open
    # to new customers. Existing customers can continue to use the service
    # as normal. For more information, see [Amazon Web Services Systems
    # Manager Change Manager availability
    # change](https://docs.aws.amazon.com/systems-manager/latest/userguide/change-manager-availability-change.html).
    #
    # Information about approval reviews for a version of a change template
    # in Change Manager.
    json_operation list_document_metadata_history, "ListDocumentMetadataHistory", ::AWS::SSM::ListDocumentMetadataHistoryRequest, ::AWS::SSM::ListDocumentMetadataHistoryResponse,
      errors: [InternalServerError, InvalidDocument, InvalidDocumentVersion, InvalidNextToken]

    # Returns all Systems Manager (SSM) documents in the current Amazon Web
    # Services account and Amazon Web Services Region. You can limit the
    # results of this request by using a filter.
    json_operation list_documents, "ListDocuments", ::AWS::SSM::ListDocumentsRequest, ::AWS::SSM::ListDocumentsResponse,
      errors: [InternalServerError, InvalidFilterKey, InvalidNextToken]

    # List all versions for a document.
    json_operation list_document_versions, "ListDocumentVersions", ::AWS::SSM::ListDocumentVersionsRequest, ::AWS::SSM::ListDocumentVersionsResponse,
      errors: [InternalServerError, InvalidDocument, InvalidNextToken]

    # A list of inventory items returned by the request.
    json_operation list_inventory_entries, "ListInventoryEntries", ::AWS::SSM::ListInventoryEntriesRequest, ::AWS::SSM::ListInventoryEntriesResponse,
      errors: [InternalServerError, InvalidFilter, InvalidInstanceId, InvalidNextToken, InvalidTypeNameException]

    # Takes in filters and returns a list of managed nodes matching the
    # filter criteria.
    json_operation list_nodes, "ListNodes", ::AWS::SSM::ListNodesRequest, ::AWS::SSM::ListNodesResponse,
      errors: [InternalServerError, InvalidFilter, InvalidNextToken, ResourceDataSyncNotFoundException, UnsupportedOperationException],
      traits: {response_contains_sensitive: true}

    # Generates a summary of managed instance/node metadata based on the
    # filters and aggregators you specify. Results are grouped by the input
    # aggregator you specify.
    json_operation list_nodes_summary, "ListNodesSummary", ::AWS::SSM::ListNodesSummaryRequest, ::AWS::SSM::ListNodesSummaryResponse,
      errors: [InternalServerError, InvalidAggregatorException, InvalidFilter, InvalidNextToken, ResourceDataSyncNotFoundException, UnsupportedOperationException]

    # Returns a list of all OpsItem events in the current Amazon Web
    # Services Region and Amazon Web Services account. You can limit the
    # results to events associated with specific OpsItems by specifying a
    # filter.
    json_operation list_ops_item_events, "ListOpsItemEvents", ::AWS::SSM::ListOpsItemEventsRequest, ::AWS::SSM::ListOpsItemEventsResponse,
      errors: [InternalServerError, OpsItemInvalidParameterException, OpsItemLimitExceededException, OpsItemNotFoundException]

    # Lists all related-item resources associated with a Systems Manager
    # OpsCenter OpsItem. OpsCenter is a tool in Amazon Web Services Systems
    # Manager.
    json_operation list_ops_item_related_items, "ListOpsItemRelatedItems", ::AWS::SSM::ListOpsItemRelatedItemsRequest, ::AWS::SSM::ListOpsItemRelatedItemsResponse,
      errors: [InternalServerError, OpsItemInvalidParameterException]

    # Amazon Web Services Systems Manager calls this API operation when
    # displaying all Application Manager OpsMetadata objects or blobs.
    json_operation list_ops_metadata, "ListOpsMetadata", ::AWS::SSM::ListOpsMetadataRequest, ::AWS::SSM::ListOpsMetadataResponse,
      errors: [InternalServerError, OpsMetadataInvalidArgumentException]

    # Returns a resource-level summary count. The summary includes
    # information about compliant and non-compliant statuses and detailed
    # compliance-item severity counts, according to the filter criteria you
    # specify.
    json_operation list_resource_compliance_summaries, "ListResourceComplianceSummaries", ::AWS::SSM::ListResourceComplianceSummariesRequest, ::AWS::SSM::ListResourceComplianceSummariesResponse,
      errors: [InternalServerError, InvalidFilter, InvalidNextToken]

    # Lists your resource data sync configurations. Includes information
    # about the last time a sync attempted to start, the last sync status,
    # and the last time a sync successfully completed.
    #
    # The number of sync configurations might be too large to return using a
    # single call to `ListResourceDataSync`. You can limit the number of
    # sync configurations returned by using the `MaxResults` parameter. To
    # determine whether there are more sync configurations to list, check
    # the value of `NextToken` in the output. If there are more sync
    # configurations to list, you can request them by specifying the
    # `NextToken` returned in the call to the parameter of a subsequent
    # call.
    json_operation list_resource_data_sync, "ListResourceDataSync", ::AWS::SSM::ListResourceDataSyncRequest, ::AWS::SSM::ListResourceDataSyncResponse,
      errors: [InternalServerError, InvalidNextToken, ResourceDataSyncInvalidConfigurationException]

    # Returns a list of the tags assigned to the specified resource.
    #
    # For information about the ID format for each supported resource type,
    # see AddTagsToResource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SSM::ListTagsForResourceRequest, ::AWS::SSM::ListTagsForResourceResponse,
      errors: [InternalServerError, InvalidResourceId, InvalidResourceType]

    # Shares a Amazon Web Services Systems Manager document (SSM
    # document)publicly or privately. If you share a document privately, you
    # must specify the Amazon Web Services user IDs for those people who can
    # use the document. If you share a document publicly, you must specify
    # *All* as the account ID.
    json_operation modify_document_permission, "ModifyDocumentPermission", ::AWS::SSM::ModifyDocumentPermissionRequest, ::AWS::SSM::ModifyDocumentPermissionResponse,
      errors: [DocumentLimitExceeded, DocumentPermissionLimit, InternalServerError, InvalidDocument, InvalidPermissionType]

    # Registers a compliance type and other compliance details on a
    # designated resource. This operation lets you register custom
    # compliance details with a resource. This call overwrites existing
    # compliance information on the resource, so you must provide a full
    # list of compliance items each time that you send the request.
    #
    # ComplianceType can be one of the following:
    #
    # - ExecutionId: The execution ID when the patch, association, or custom
    #   compliance item was applied.
    # - ExecutionType: Specify patch, association, or Custom:`string`.
    # - ExecutionTime. The time the patch, association, or custom compliance
    #   item was applied to the managed node. For State Manager
    #   associations, this represents the time when compliance status was
    #   captured by the Systems Manager service during its internal
    #   compliance aggregation workflow, not necessarily when the
    #   association was executed on the managed node. State Manager updates
    #   compliance information for all associations on an instance whenever
    #   any association executes, which may result in multiple associations
    #   showing the same execution time.
    # - Id: The patch, association, or custom compliance ID.
    # - Title: A title.
    # - Status: The status of the compliance item. For example, `approved`
    #   for patches, or `Failed` for associations.
    # - Severity: A patch severity. For example, `Critical`.
    # - DocumentName: An SSM document name. For example,
    #   `AWS-RunPatchBaseline`.
    # - DocumentVersion: An SSM document version number. For example, 4.
    # - Classification: A patch classification. For example, `security
    #   updates`.
    # - PatchBaselineId: A patch baseline ID.
    # - PatchSeverity: A patch severity. For example, `Critical`.
    # - PatchState: A patch state. For example,
    #   `InstancesWithFailedPatches`.
    # - PatchGroup: The name of a patch group.
    # - InstalledTime: The time the association, patch, or custom compliance
    #   item was applied to the resource. Specify the time by using the
    #   following format: `yyyy-MM-dd'T'HH:mm:ss'Z'`
    json_operation put_compliance_items, "PutComplianceItems", ::AWS::SSM::PutComplianceItemsRequest, ::AWS::SSM::PutComplianceItemsResponse,
      errors: [ComplianceTypeCountLimitExceededException, InternalServerError, InvalidItemContentException, InvalidResourceId, InvalidResourceType, ItemSizeLimitExceededException, TotalSizeLimitExceededException]

    # Bulk update custom inventory items on one or more managed nodes. The
    # request adds an inventory item, if it doesn't already exist, or
    # updates an inventory item, if it does exist.
    json_operation put_inventory, "PutInventory", ::AWS::SSM::PutInventoryRequest, ::AWS::SSM::PutInventoryResponse,
      errors: [CustomSchemaCountLimitExceededException, InternalServerError, InvalidInstanceId, InvalidInventoryItemContextException, InvalidItemContentException, InvalidTypeNameException, ItemContentMismatchException, ItemSizeLimitExceededException, SubTypeCountLimitExceededException, TotalSizeLimitExceededException, UnsupportedInventoryItemContextException, UnsupportedInventorySchemaVersionException]

    # Create or update a parameter in Parameter Store.
    #
    # **Note:**
    #
    # Parameter Store throughput defines the number of API transactions per
    # second (TPS) that Systems Manager can process. This applies to
    # `GetParameter`, `GetParameters`, and `PutParameter` API calls for your
    # Amazon Web Services account and Amazon Web Services Region. By
    # default, Parameter Store is configured with a standard throughput
    # quota suitable for low- to moderate-volume workloads. Applications
    # that retrieve configuration data infrequently or operate at smaller
    # scale can use this default setting without additional cost.
    #
    # For higher-volume workloads, you can enable higher throughput. This
    # increases the maximum number of supported transactions per second for
    # your account and Region. Increased throughput supports applications
    # and workloads that need concurrent access to multiple parameters. If
    # you experience `ThrottlingException: Rate exceeded` errors, enable
    # higher throughput. For more information, see [Changing Parameter Store
    # throughput](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-throughput.html).
    json_operation put_parameter, "PutParameter", ::AWS::SSM::PutParameterRequest, ::AWS::SSM::PutParameterResponse,
      errors: [HierarchyLevelLimitExceededException, HierarchyTypeMismatchException, IncompatiblePolicyException, InternalServerError, InvalidAllowedPatternException, InvalidKeyId, InvalidPolicyAttributeException, InvalidPolicyTypeException, ParameterAlreadyExists, ParameterLimitExceeded, ParameterMaxVersionLimitExceeded, ParameterPatternMismatchException, PoliciesLimitExceededException, TooManyUpdates, UnsupportedParameterType]

    # Creates or updates a Systems Manager resource policy. A resource
    # policy helps you to define the IAM entity (for example, an Amazon Web
    # Services account) that can manage your Systems Manager resources. The
    # following resources support Systems Manager resource policies.
    #
    # - `OpsItemGroup` - The resource policy for `OpsItemGroup` enables
    #   Amazon Web Services accounts to view and interact with OpsCenter
    #   operational work items (OpsItems).
    # - `Parameter` - The resource policy is used to share a parameter with
    #   other accounts using Resource Access Manager (RAM). To share a
    #   parameter, it must be in the advanced parameter tier. For
    #   information about parameter tiers, see [Managing parameter
    #   tiers](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-advanced-parameters.html).
    #   For information about changing an existing standard parameter to an
    #   advanced parameter, see [Changing a standard parameter to an
    #   advanced
    #   parameter](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-advanced-parameters.html#parameter-store-advanced-parameters-enabling).
    #   To share a `SecureString` parameter, it must be encrypted with a
    #   customer managed key, and you must share the key separately through
    #   Key Management Service. Amazon Web Services managed keys cannot be
    #   shared. Parameters encrypted with the default Amazon Web Services
    #   managed key can be updated to use a customer managed key instead.
    #   For KMS key definitions, see [KMS
    #   concepts](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html)
    #   in the *Key Management Service Developer Guide*. While you can share
    #   a parameter using the Systems Manager `PutResourcePolicy` operation,
    #   we recommend using Resource Access Manager (RAM) instead. This is
    #   because using `PutResourcePolicy` requires the extra step of
    #   promoting the parameter to a standard RAM Resource Share using the
    #   RAM
    #   [PromoteResourceShareCreatedFromPolicy](https://docs.aws.amazon.com/ram/latest/APIReference/API_PromoteResourceShareCreatedFromPolicy.html)
    #   API operation. Otherwise, the parameter won't be returned by the
    #   Systems Manager
    #   [DescribeParameters](https://docs.aws.amazon.com/systems-manager/latest/APIReference/API_DescribeParameters.html)
    #   API operation using the `--shared` option. For more information, see
    #   [Sharing a
    #   parameter](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-shared-parameters.html#share)
    #   in the *Amazon Web Services Systems Manager User Guide*
    # - `Document` – Shares the document using Resource Access Manager
    #   (RAM). For more information about sharing documents, see [Sharing
    #   Systems Manager
    #   documents](https://docs.aws.amazon.com/systems-manager/latest/userguide/documents-ssm-sharing.html)
    #   in the *Amazon Web Services Systems Manager User Guide*.
    #
    # **Important:**
    #
    # While you can share a document using the Systems Manager
    # `PutResourcePolicy` operation, we recommend using Resource Access
    # Manager (RAM) instead. Using `PutResourcePolicy` requires an extra
    # step. You must promote the document to a standard RAM Resource Share
    # using the RAM
    # [PromoteResourceShareCreatedFromPolicy](https://docs.aws.amazon.com/ram/latest/APIReference/API_PromoteResourceShareCreatedFromPolicy.html)
    # API operation. Otherwise, the Systems Manager
    # [ListDocuments](https://docs.aws.amazon.com/systems-manager/latest/APIReference/API_ListDocuments.html)
    # API operation won't return the document when filtering for shared
    # documents. The Amazon Web Services Config
    # [PutRemediationConfigurations](https://docs.aws.amazon.com/config/latest/APIReference/API_PutRemediationConfigurations.html)
    # API operation also can't use the document.
    json_operation put_resource_policy, "PutResourcePolicy", ::AWS::SSM::PutResourcePolicyRequest, ::AWS::SSM::PutResourcePolicyResponse,
      errors: [InternalServerError, MalformedResourcePolicyDocumentException, ResourceNotFoundException, ResourcePolicyConflictException, ResourcePolicyInvalidParameterException, ResourcePolicyLimitExceededException, ResourcePolicyNotFoundException]

    # Enables Default Host Management Configuration (DHMC) for the current
    # Amazon Web Services account and Amazon Web Services Region. With DHMC
    # enabled, you don't need to configure additional resources, such as an
    # instance profile, to use your Amazon EC2 instances as managed nodes in
    # Amazon Web Services Systems Manager.
    #
    # To use this operation, you must have the following permissions:
    #
    # - You need the `ssm:GetServiceSetting` and `ssm:UpdateServiceSetting`
    #   permissions for the
    #   `/ssm/managed-instance/default-ec2-instance-management-role` service
    #   setting.
    # - You need the `iam:GetRole` and `iam:PassRole` permissions for the
    #   role used for Default Host Management Configuration.
    #
    # If `PermissionModel` is `SERVICE_MANAGED`, you also need the
    # `iam:CreateRole` and `iam:AttachRolePolicy` permissions so that Amazon
    # Web Services Systems Manager can create and configure the role on your
    # behalf.
    json_operation register_default_host_management_configuration, "RegisterDefaultHostManagementConfiguration", ::AWS::SSM::RegisterDefaultHostManagementConfigurationRequest, ::AWS::SSM::RegisterDefaultHostManagementConfigurationResponse,
      errors: [InternalServerError]

    # Defines the default patch baseline for the relevant operating system.
    #
    # To reset the Amazon Web Services-predefined patch baseline as the
    # default, specify the full patch baseline Amazon Resource Name (ARN) as
    # the baseline ID value. For example, for CentOS, specify
    # `arn:aws:ssm:us-east-2:733109147000:patchbaseline/pb-0574b43a65ea646ed`
    # instead of `pb-0574b43a65ea646ed`.
    json_operation register_default_patch_baseline, "RegisterDefaultPatchBaseline", ::AWS::SSM::RegisterDefaultPatchBaselineRequest, ::AWS::SSM::RegisterDefaultPatchBaselineResponse,
      errors: [DoesNotExistException, InternalServerError, InvalidResourceId]

    # Registers a patch baseline for a patch group.
    json_operation register_patch_baseline_for_patch_group, "RegisterPatchBaselineForPatchGroup", ::AWS::SSM::RegisterPatchBaselineForPatchGroupRequest, ::AWS::SSM::RegisterPatchBaselineForPatchGroupResponse,
      errors: [AlreadyExistsException, DoesNotExistException, InternalServerError, InvalidResourceId, ResourceLimitExceededException]

    # Registers a target with a maintenance window.
    json_operation register_target_with_maintenance_window, "RegisterTargetWithMaintenanceWindow", ::AWS::SSM::RegisterTargetWithMaintenanceWindowRequest, ::AWS::SSM::RegisterTargetWithMaintenanceWindowResponse,
      errors: [DoesNotExistException, IdempotentParameterMismatch, InternalServerError, ResourceLimitExceededException],
      idempotency_token: true

    # Adds a new task to a maintenance window.
    json_operation register_task_with_maintenance_window, "RegisterTaskWithMaintenanceWindow", ::AWS::SSM::RegisterTaskWithMaintenanceWindowRequest, ::AWS::SSM::RegisterTaskWithMaintenanceWindowResponse,
      errors: [DoesNotExistException, FeatureNotAvailableException, IdempotentParameterMismatch, InternalServerError, ResourceLimitExceededException],
      idempotency_token: true

    # Removes tag keys from the specified resource.
    json_operation remove_tags_from_resource, "RemoveTagsFromResource", ::AWS::SSM::RemoveTagsFromResourceRequest, ::AWS::SSM::RemoveTagsFromResourceResponse,
      errors: [InternalServerError, InvalidResourceId, InvalidResourceType, TooManyUpdates]

    # `ServiceSetting` is an account-level setting for an Amazon Web
    # Services service. This setting defines how a user interacts with or
    # uses a service or a feature of a service. For example, if an Amazon
    # Web Services service charges money to the account based on feature or
    # service usage, then the Amazon Web Services service team might create
    # a default setting of "false". This means the user can't use this
    # feature unless they change the setting to "true" and intentionally opt
    # in for a paid feature.
    #
    # Services map a `SettingId` object to a setting value. Amazon Web
    # Services services teams define the default value for a `SettingId`.
    # You can't create a new `SettingId`, but you can overwrite the default
    # value if you have the `ssm:UpdateServiceSetting` permission for the
    # setting. Use the GetServiceSetting API operation to view the current
    # value. Use the UpdateServiceSetting API operation to change the
    # default setting.
    #
    # Reset the service setting for the account to the default value as
    # provisioned by the Amazon Web Services service team.
    json_operation reset_service_setting, "ResetServiceSetting", ::AWS::SSM::ResetServiceSettingRequest, ::AWS::SSM::ResetServiceSettingResponse,
      errors: [InternalServerError, ServiceSettingNotFound, TooManyUpdates]

    # Reconnects a session to a managed node after it has been disconnected.
    # Connections can be resumed for disconnected sessions, but not
    # terminated sessions.
    #
    # **Note:**
    #
    # This command is primarily for use by client machines to automatically
    # reconnect during intermittent network issues. It isn't intended for
    # any other use.
    json_operation resume_session, "ResumeSession", ::AWS::SSM::ResumeSessionRequest, ::AWS::SSM::ResumeSessionResponse,
      errors: [DoesNotExistException, InternalServerError]

    # Sends a signal to an Automation execution to change the current
    # behavior or status of the execution.
    json_operation send_automation_signal, "SendAutomationSignal", ::AWS::SSM::SendAutomationSignalRequest, ::AWS::SSM::SendAutomationSignalResponse,
      errors: [AutomationExecutionNotFoundException, AutomationStepNotFoundException, InternalServerError, InvalidAutomationSignalException]

    # Runs commands on one or more managed nodes.
    json_operation send_command, "SendCommand", ::AWS::SSM::SendCommandRequest, ::AWS::SSM::SendCommandResponse,
      errors: [DuplicateInstanceId, InternalServerError, InvalidDocument, InvalidDocumentVersion, InvalidInstanceId, InvalidNotificationConfig, InvalidOutputFolder, InvalidParameters, InvalidRole, MaxDocumentSizeExceeded, UnsupportedPlatformType],
      traits: {response_contains_sensitive: true}

    # Starts the workflow for just-in-time node access sessions.
    json_operation start_access_request, "StartAccessRequest", ::AWS::SSM::StartAccessRequestRequest, ::AWS::SSM::StartAccessRequestResponse,
      errors: [AccessDeniedException, InternalServerError, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Runs an association immediately and only one time. This operation can
    # be helpful when troubleshooting associations.
    json_operation start_associations_once, "StartAssociationsOnce", ::AWS::SSM::StartAssociationsOnceRequest, ::AWS::SSM::StartAssociationsOnceResponse,
      errors: [AssociationDoesNotExist, InvalidAssociation]

    # Initiates execution of an Automation runbook.
    json_operation start_automation_execution, "StartAutomationExecution", ::AWS::SSM::StartAutomationExecutionRequest, ::AWS::SSM::StartAutomationExecutionResponse,
      errors: [AutomationDefinitionNotFoundException, AutomationDefinitionVersionNotFoundException, AutomationExecutionLimitExceededException, IdempotentParameterMismatch, InternalServerError, InvalidAutomationExecutionParametersException, InvalidTarget]

    # **Important:**
    #
    # Amazon Web Services Systems Manager Change Manager is no longer open
    # to new customers. Existing customers can continue to use the service
    # as normal. For more information, see [Amazon Web Services Systems
    # Manager Change Manager availability
    # change](https://docs.aws.amazon.com/systems-manager/latest/userguide/change-manager-availability-change.html).
    #
    # Creates a change request for Change Manager. The Automation runbooks
    # specified in the change request run only after all required approvals
    # for the change request have been received.
    json_operation start_change_request_execution, "StartChangeRequestExecution", ::AWS::SSM::StartChangeRequestExecutionRequest, ::AWS::SSM::StartChangeRequestExecutionResponse,
      errors: [AutomationDefinitionNotApprovedException, AutomationDefinitionNotFoundException, AutomationDefinitionVersionNotFoundException, AutomationExecutionLimitExceededException, IdempotentParameterMismatch, InternalServerError, InvalidAutomationExecutionParametersException, NoLongerSupportedException]

    # Initiates the process of creating a preview showing the effects that
    # running a specified Automation runbook would have on the targeted
    # resources.
    json_operation start_execution_preview, "StartExecutionPreview", ::AWS::SSM::StartExecutionPreviewRequest, ::AWS::SSM::StartExecutionPreviewResponse,
      errors: [InternalServerError, ValidationException]

    # Initiates a connection to a target (for example, a managed node) for a
    # Session Manager session. Returns a URL and token that can be used to
    # open a WebSocket connection for sending input and receiving outputs.
    #
    # **Note:**
    #
    # Amazon Web Services CLI usage: `start-session` is an interactive
    # command that requires the Session Manager plugin to be installed on
    # the client machine making the call. For information, see [Install the
    # Session Manager plugin for the Amazon Web Services
    # CLI](https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-working-with-install-plugin.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # Amazon Web Services Tools for PowerShell usage: Start-SSMSession isn't
    # currently supported by Amazon Web Services Tools for PowerShell on
    # Windows local machines.
    json_operation start_session, "StartSession", ::AWS::SSM::StartSessionRequest, ::AWS::SSM::StartSessionResponse,
      errors: [InternalServerError, InvalidDocument, TargetNotConnected]

    # Stop an Automation that is currently running.
    json_operation stop_automation_execution, "StopAutomationExecution", ::AWS::SSM::StopAutomationExecutionRequest, ::AWS::SSM::StopAutomationExecutionResponse,
      errors: [AutomationExecutionNotFoundException, InternalServerError, InvalidAutomationStatusUpdateException]

    # Permanently ends a session and closes the data connection between the
    # Session Manager client and SSM Agent on the managed node. A terminated
    # session can't be resumed.
    json_operation terminate_session, "TerminateSession", ::AWS::SSM::TerminateSessionRequest, ::AWS::SSM::TerminateSessionResponse,
      errors: [InternalServerError]

    # Remove a label or labels from a parameter.
    #
    # Parameter names can't contain spaces. The service removes any spaces
    # specified for the beginning or end of a parameter name. If the
    # specified name for a parameter contains spaces between characters, the
    # request fails with a `ValidationException` error.
    json_operation unlabel_parameter_version, "UnlabelParameterVersion", ::AWS::SSM::UnlabelParameterVersionRequest, ::AWS::SSM::UnlabelParameterVersionResponse,
      errors: [InternalServerError, ParameterNotFound, ParameterVersionNotFound, TooManyUpdates]

    # Updates an association. You can update the association name and
    # version, the document version, schedule, parameters, and Amazon Simple
    # Storage Service (Amazon S3) output. When you call `UpdateAssociation`,
    # the system removes all optional parameters from the request and
    # overwrites the association with null values for those parameters. This
    # is by design. You must specify all optional parameters in the call,
    # even if you are not changing the parameters. This includes the `Name`
    # parameter. Before calling this API action, we recommend that you call
    # the DescribeAssociation API operation and make a note of all optional
    # parameters required for your `UpdateAssociation` call.
    #
    # In order to call this API operation, a user, group, or role must be
    # granted permission to call the DescribeAssociation API operation. If
    # you don't have permission to call `DescribeAssociation`, then you
    # receive the following error: `An error occurred
    # (AccessDeniedException) when calling the UpdateAssociation operation:
    # User: isn't authorized to perform: ssm:DescribeAssociation on
    # resource:`
    #
    # **Important:**
    #
    # When you update an association, the association immediately runs
    # against the specified targets. You can add the
    # `ApplyOnlyAtCronInterval` parameter to run the association during the
    # next schedule run.
    json_operation update_association, "UpdateAssociation", ::AWS::SSM::UpdateAssociationRequest, ::AWS::SSM::UpdateAssociationResponse,
      errors: [AssociationDoesNotExist, AssociationVersionLimitExceeded, InternalServerError, InvalidAssociationVersion, InvalidDocument, InvalidDocumentVersion, InvalidOutputLocation, InvalidParameters, InvalidSchedule, InvalidTarget, InvalidTargetMaps, InvalidUpdate, TooManyUpdates],
      traits: {response_contains_sensitive: true}

    # Updates the status of the Amazon Web Services Systems Manager document
    # (SSM document) associated with the specified managed node.
    #
    # `UpdateAssociationStatus` is primarily used by the Amazon Web Services
    # Systems Manager Agent (SSM Agent) to report status updates about your
    # associations and is only used for associations created with the
    # `InstanceId` legacy parameter.
    json_operation update_association_status, "UpdateAssociationStatus", ::AWS::SSM::UpdateAssociationStatusRequest, ::AWS::SSM::UpdateAssociationStatusResponse,
      errors: [AssociationDoesNotExist, InternalServerError, InvalidDocument, InvalidInstanceId, StatusUnchanged, TooManyUpdates],
      traits: {response_contains_sensitive: true}

    # Updates an existing cloud connector with new configuration details.
    json_operation update_cloud_connector, "UpdateCloudConnector", ::AWS::SSM::UpdateCloudConnectorRequest, ::AWS::SSM::UpdateCloudConnectorResponse,
      errors: [ConflictException, InternalServerError, ResourceNotFoundException, ServiceQuotaExceededException]

    # Updates one or more values for an SSM document.
    json_operation update_document, "UpdateDocument", ::AWS::SSM::UpdateDocumentRequest, ::AWS::SSM::UpdateDocumentResponse,
      errors: [DocumentVersionLimitExceeded, DuplicateDocumentContent, DuplicateDocumentVersionName, InternalServerError, InvalidDocument, InvalidDocumentContent, InvalidDocumentOperation, InvalidDocumentSchemaVersion, InvalidDocumentVersion, MaxDocumentSizeExceeded]

    # Set the default version of a document.
    #
    # **Note:**
    #
    # If you change a document version for a State Manager association,
    # Systems Manager immediately runs the association unless you previously
    # specifed the `apply-only-at-cron-interval` parameter.
    json_operation update_document_default_version, "UpdateDocumentDefaultVersion", ::AWS::SSM::UpdateDocumentDefaultVersionRequest, ::AWS::SSM::UpdateDocumentDefaultVersionResponse,
      errors: [InternalServerError, InvalidDocument, InvalidDocumentSchemaVersion, InvalidDocumentVersion]

    # **Important:**
    #
    # Amazon Web Services Systems Manager Change Manager is no longer open
    # to new customers. Existing customers can continue to use the service
    # as normal. For more information, see [Amazon Web Services Systems
    # Manager Change Manager availability
    # change](https://docs.aws.amazon.com/systems-manager/latest/userguide/change-manager-availability-change.html).
    #
    # Updates information related to approval reviews for a specific version
    # of a change template in Change Manager.
    json_operation update_document_metadata, "UpdateDocumentMetadata", ::AWS::SSM::UpdateDocumentMetadataRequest, ::AWS::SSM::UpdateDocumentMetadataResponse,
      errors: [InternalServerError, InvalidDocument, InvalidDocumentOperation, InvalidDocumentVersion, TooManyUpdates]

    # Updates an existing maintenance window. Only specified parameters are
    # modified.
    #
    # **Note:**
    #
    # The value you specify for `Duration` determines the specific end time
    # for the maintenance window based on the time it begins. No maintenance
    # window tasks are permitted to start after the resulting endtime minus
    # the number of hours you specify for `Cutoff`. For example, if the
    # maintenance window starts at 3 PM, the duration is three hours, and
    # the value you specify for `Cutoff` is one hour, no maintenance window
    # tasks can start after 5 PM.
    json_operation update_maintenance_window, "UpdateMaintenanceWindow", ::AWS::SSM::UpdateMaintenanceWindowRequest, ::AWS::SSM::UpdateMaintenanceWindowResponse,
      errors: [DoesNotExistException, InternalServerError],
      traits: {response_contains_sensitive: true}

    # Modifies the target of an existing maintenance window. You can change
    # the following:
    #
    # - Name
    # - Description
    # - Owner
    # - IDs for an ID target
    # - Tags for a Tag target
    # - From any supported tag type to another. The three supported tag
    #   types are ID target, Tag target, and resource group. For more
    #   information, see Target.
    #
    # **Note:**
    #
    # If a parameter is null, then the corresponding field isn't modified.
    json_operation update_maintenance_window_target, "UpdateMaintenanceWindowTarget", ::AWS::SSM::UpdateMaintenanceWindowTargetRequest, ::AWS::SSM::UpdateMaintenanceWindowTargetResponse,
      errors: [DoesNotExistException, InternalServerError],
      traits: {response_contains_sensitive: true}

    # Modifies a task assigned to a maintenance window. You can't change the
    # task type, but you can change the following values:
    #
    # - `TaskARN`. For example, you can change a `RUN_COMMAND` task from
    #   `AWS-RunPowerShellScript` to `AWS-RunShellScript`.
    # - `ServiceRoleArn`
    # - `TaskInvocationParameters`
    # - `Priority`
    # - `MaxConcurrency`
    # - `MaxErrors`
    #
    # **Note:**
    #
    # One or more targets must be specified for maintenance window Run
    # Command-type tasks. Depending on the task, targets are optional for
    # other maintenance window task types (Automation, Lambda, and Step
    # Functions). For more information about running tasks that don't
    # specify targets, see [Registering maintenance window tasks without
    # targets](https://docs.aws.amazon.com/systems-manager/latest/userguide/maintenance-windows-targetless-tasks.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # If the value for a parameter in `UpdateMaintenanceWindowTask` is null,
    # then the corresponding field isn't modified. If you set `Replace` to
    # true, then all fields required by the
    # RegisterTaskWithMaintenanceWindow operation are required for this
    # request. Optional fields that aren't specified are set to null.
    #
    # **Important:**
    #
    # When you update a maintenance window task that has options specified
    # in `TaskInvocationParameters`, you must provide again all the
    # `TaskInvocationParameters` values that you want to retain. The values
    # you don't specify again are removed. For example, suppose that when
    # you registered a Run Command task, you specified
    # `TaskInvocationParameters` values for `Comment`, `NotificationConfig`,
    # and `OutputS3BucketName`. If you update the maintenance window task
    # and specify only a different `OutputS3BucketName` value, the values
    # for `Comment` and `NotificationConfig` are removed.
    json_operation update_maintenance_window_task, "UpdateMaintenanceWindowTask", ::AWS::SSM::UpdateMaintenanceWindowTaskRequest, ::AWS::SSM::UpdateMaintenanceWindowTaskResponse,
      errors: [DoesNotExistException, InternalServerError],
      traits: {response_contains_sensitive: true}

    # Changes the Identity and Access Management (IAM) role that is assigned
    # to the on-premises server, edge device, or virtual machines (VM). IAM
    # roles are first assigned to these hybrid nodes during the activation
    # process. For more information, see CreateActivation.
    json_operation update_managed_instance_role, "UpdateManagedInstanceRole", ::AWS::SSM::UpdateManagedInstanceRoleRequest, ::AWS::SSM::UpdateManagedInstanceRoleResponse,
      errors: [InternalServerError, InvalidInstanceId]

    # Edit or change an OpsItem. You must have permission in Identity and
    # Access Management (IAM) to update an OpsItem. For more information,
    # see [Set up
    # OpsCenter](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter-setup.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # Operations engineers and IT professionals use Amazon Web Services
    # Systems Manager OpsCenter to view, investigate, and remediate
    # operational issues impacting the performance and health of their
    # Amazon Web Services resources. For more information, see [Amazon Web
    # Services Systems Manager
    # OpsCenter](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    json_operation update_ops_item, "UpdateOpsItem", ::AWS::SSM::UpdateOpsItemRequest, ::AWS::SSM::UpdateOpsItemResponse,
      errors: [InternalServerError, OpsItemAccessDeniedException, OpsItemAlreadyExistsException, OpsItemConflictException, OpsItemInvalidParameterException, OpsItemLimitExceededException, OpsItemNotFoundException]

    # Amazon Web Services Systems Manager calls this API operation when you
    # edit OpsMetadata in Application Manager.
    json_operation update_ops_metadata, "UpdateOpsMetadata", ::AWS::SSM::UpdateOpsMetadataRequest, ::AWS::SSM::UpdateOpsMetadataResponse,
      errors: [InternalServerError, OpsMetadataInvalidArgumentException, OpsMetadataKeyLimitExceededException, OpsMetadataNotFoundException, OpsMetadataTooManyUpdatesException]

    # Modifies an existing patch baseline. Fields not specified in the
    # request are left unchanged.
    #
    # **Note:**
    #
    # For information about valid key-value pairs in `PatchFilters` for each
    # supported operating system type, see PatchFilter.
    json_operation update_patch_baseline, "UpdatePatchBaseline", ::AWS::SSM::UpdatePatchBaselineRequest, ::AWS::SSM::UpdatePatchBaselineResponse,
      errors: [DoesNotExistException, InternalServerError],
      traits: {response_contains_sensitive: true}

    # Update a resource data sync. After you create a resource data sync for
    # a Region, you can't change the account options for that sync. For
    # example, if you create a sync in the us-east-2 (Ohio) Region and you
    # choose the `Include only the current account` option, you can't edit
    # that sync later and choose the `Include all accounts from my
    # Organizations configuration` option. Instead, you must delete the
    # first resource data sync, and create a new one.
    #
    # **Note:**
    #
    # This API operation only supports a resource data sync that was created
    # with a SyncFromSource `SyncType`.
    json_operation update_resource_data_sync, "UpdateResourceDataSync", ::AWS::SSM::UpdateResourceDataSyncRequest, ::AWS::SSM::UpdateResourceDataSyncResponse,
      errors: [InternalServerError, ResourceDataSyncConflictException, ResourceDataSyncInvalidConfigurationException, ResourceDataSyncNotFoundException]

    # `ServiceSetting` is an account-level setting for an Amazon Web
    # Services service. This setting defines how a user interacts with or
    # uses a service or a feature of a service. For example, if an Amazon
    # Web Services service charges money to the account based on feature or
    # service usage, then the Amazon Web Services service team might create
    # a default setting of "false". This means the user can't use this
    # feature unless they change the setting to "true" and intentionally opt
    # in for a paid feature.
    #
    # Services map a `SettingId` object to a setting value. Amazon Web
    # Services services teams define the default value for a `SettingId`.
    # You can't create a new `SettingId`, but you can overwrite the default
    # value if you have the `ssm:UpdateServiceSetting` permission for the
    # setting. Use the GetServiceSetting API operation to view the current
    # value. Or, use the ResetServiceSetting to change the value back to the
    # original value defined by the Amazon Web Services service team.
    #
    # Update the service setting for the account.
    json_operation update_service_setting, "UpdateServiceSetting", ::AWS::SSM::UpdateServiceSettingRequest, ::AWS::SSM::UpdateServiceSettingResponse,
      errors: [InternalServerError, ServiceSettingNotFound, TooManyUpdates]

    # Validates the configuration and connectivity of a cloud connector.
    json_operation validate_cloud_connector, "ValidateCloudConnector", ::AWS::SSM::ValidateCloudConnectorRequest, ::AWS::SSM::ValidateCloudConnectorResponse,
      errors: [InternalServerError, ResourceNotFoundException]

    def describe_activations_pages(input : DescribeActivationsRequest) : ::Iterator(DescribeActivationsResponse)
      Paginators::DescribeActivations.new(self, input)
    end

    define_kwargs_overload(:describe_activations_pages, DescribeActivationsRequest, ::Iterator(DescribeActivationsResponse))

    def describe_activations_each_item(input : DescribeActivationsRequest) : ::Iterator(Activation)
      describe_activations_pages(input).flat_map do |page|
        page.activation_list || ::Array(Activation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_activations_each_item, DescribeActivationsRequest, ::Iterator(Activation))

    def describe_association_executions_pages(input : DescribeAssociationExecutionsRequest) : ::Iterator(DescribeAssociationExecutionsResponse)
      Paginators::DescribeAssociationExecutions.new(self, input)
    end

    define_kwargs_overload(:describe_association_executions_pages, DescribeAssociationExecutionsRequest, ::Iterator(DescribeAssociationExecutionsResponse))

    def describe_association_executions_each_item(input : DescribeAssociationExecutionsRequest) : ::Iterator(AssociationExecution)
      describe_association_executions_pages(input).flat_map do |page|
        page.association_executions || ::Array(AssociationExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_association_executions_each_item, DescribeAssociationExecutionsRequest, ::Iterator(AssociationExecution))

    def describe_association_execution_targets_pages(input : DescribeAssociationExecutionTargetsRequest) : ::Iterator(DescribeAssociationExecutionTargetsResponse)
      Paginators::DescribeAssociationExecutionTargets.new(self, input)
    end

    define_kwargs_overload(:describe_association_execution_targets_pages, DescribeAssociationExecutionTargetsRequest, ::Iterator(DescribeAssociationExecutionTargetsResponse))

    def describe_association_execution_targets_each_item(input : DescribeAssociationExecutionTargetsRequest) : ::Iterator(AssociationExecutionTarget)
      describe_association_execution_targets_pages(input).flat_map do |page|
        page.association_execution_targets || ::Array(AssociationExecutionTarget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_association_execution_targets_each_item, DescribeAssociationExecutionTargetsRequest, ::Iterator(AssociationExecutionTarget))

    def describe_automation_executions_pages(input : DescribeAutomationExecutionsRequest) : ::Iterator(DescribeAutomationExecutionsResponse)
      Paginators::DescribeAutomationExecutions.new(self, input)
    end

    define_kwargs_overload(:describe_automation_executions_pages, DescribeAutomationExecutionsRequest, ::Iterator(DescribeAutomationExecutionsResponse))

    def describe_automation_executions_each_item(input : DescribeAutomationExecutionsRequest) : ::Iterator(AutomationExecutionMetadata)
      describe_automation_executions_pages(input).flat_map do |page|
        page.automation_execution_metadata_list || ::Array(AutomationExecutionMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_automation_executions_each_item, DescribeAutomationExecutionsRequest, ::Iterator(AutomationExecutionMetadata))

    def describe_automation_step_executions_pages(input : DescribeAutomationStepExecutionsRequest) : ::Iterator(DescribeAutomationStepExecutionsResponse)
      Paginators::DescribeAutomationStepExecutions.new(self, input)
    end

    define_kwargs_overload(:describe_automation_step_executions_pages, DescribeAutomationStepExecutionsRequest, ::Iterator(DescribeAutomationStepExecutionsResponse))

    def describe_automation_step_executions_each_item(input : DescribeAutomationStepExecutionsRequest) : ::Iterator(StepExecution)
      describe_automation_step_executions_pages(input).flat_map do |page|
        page.step_executions || ::Array(StepExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_automation_step_executions_each_item, DescribeAutomationStepExecutionsRequest, ::Iterator(StepExecution))

    def describe_available_patches_pages(input : DescribeAvailablePatchesRequest) : ::Iterator(DescribeAvailablePatchesResponse)
      Paginators::DescribeAvailablePatches.new(self, input)
    end

    define_kwargs_overload(:describe_available_patches_pages, DescribeAvailablePatchesRequest, ::Iterator(DescribeAvailablePatchesResponse))

    def describe_available_patches_each_item(input : DescribeAvailablePatchesRequest) : ::Iterator(Patch)
      describe_available_patches_pages(input).flat_map do |page|
        page.patches || ::Array(Patch?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_available_patches_each_item, DescribeAvailablePatchesRequest, ::Iterator(Patch))

    def describe_effective_instance_associations_pages(input : DescribeEffectiveInstanceAssociationsRequest) : ::Iterator(DescribeEffectiveInstanceAssociationsResponse)
      Paginators::DescribeEffectiveInstanceAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_effective_instance_associations_pages, DescribeEffectiveInstanceAssociationsRequest, ::Iterator(DescribeEffectiveInstanceAssociationsResponse))

    def describe_effective_instance_associations_each_item(input : DescribeEffectiveInstanceAssociationsRequest) : ::Iterator(InstanceAssociation)
      describe_effective_instance_associations_pages(input).flat_map do |page|
        page.associations || ::Array(InstanceAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_effective_instance_associations_each_item, DescribeEffectiveInstanceAssociationsRequest, ::Iterator(InstanceAssociation))

    def describe_effective_patches_for_patch_baseline_pages(input : DescribeEffectivePatchesForPatchBaselineRequest) : ::Iterator(DescribeEffectivePatchesForPatchBaselineResponse)
      Paginators::DescribeEffectivePatchesForPatchBaseline.new(self, input)
    end

    define_kwargs_overload(:describe_effective_patches_for_patch_baseline_pages, DescribeEffectivePatchesForPatchBaselineRequest, ::Iterator(DescribeEffectivePatchesForPatchBaselineResponse))

    def describe_effective_patches_for_patch_baseline_each_item(input : DescribeEffectivePatchesForPatchBaselineRequest) : ::Iterator(EffectivePatch)
      describe_effective_patches_for_patch_baseline_pages(input).flat_map do |page|
        page.effective_patches || ::Array(EffectivePatch?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_effective_patches_for_patch_baseline_each_item, DescribeEffectivePatchesForPatchBaselineRequest, ::Iterator(EffectivePatch))

    def describe_instance_associations_status_pages(input : DescribeInstanceAssociationsStatusRequest) : ::Iterator(DescribeInstanceAssociationsStatusResponse)
      Paginators::DescribeInstanceAssociationsStatus.new(self, input)
    end

    define_kwargs_overload(:describe_instance_associations_status_pages, DescribeInstanceAssociationsStatusRequest, ::Iterator(DescribeInstanceAssociationsStatusResponse))

    def describe_instance_associations_status_each_item(input : DescribeInstanceAssociationsStatusRequest) : ::Iterator(InstanceAssociationStatusInfo)
      describe_instance_associations_status_pages(input).flat_map do |page|
        page.instance_association_status_infos || ::Array(InstanceAssociationStatusInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_associations_status_each_item, DescribeInstanceAssociationsStatusRequest, ::Iterator(InstanceAssociationStatusInfo))

    def describe_instance_information_pages(input : DescribeInstanceInformationRequest) : ::Iterator(DescribeInstanceInformationResponse)
      Paginators::DescribeInstanceInformation.new(self, input)
    end

    define_kwargs_overload(:describe_instance_information_pages, DescribeInstanceInformationRequest, ::Iterator(DescribeInstanceInformationResponse))

    def describe_instance_information_each_item(input : DescribeInstanceInformationRequest) : ::Iterator(InstanceInformation)
      describe_instance_information_pages(input).flat_map do |page|
        page.instance_information_list || ::Array(InstanceInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_information_each_item, DescribeInstanceInformationRequest, ::Iterator(InstanceInformation))

    def describe_instance_patches_pages(input : DescribeInstancePatchesRequest) : ::Iterator(DescribeInstancePatchesResponse)
      Paginators::DescribeInstancePatches.new(self, input)
    end

    define_kwargs_overload(:describe_instance_patches_pages, DescribeInstancePatchesRequest, ::Iterator(DescribeInstancePatchesResponse))

    def describe_instance_patches_each_item(input : DescribeInstancePatchesRequest) : ::Iterator(PatchComplianceData)
      describe_instance_patches_pages(input).flat_map do |page|
        page.patches || ::Array(PatchComplianceData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_patches_each_item, DescribeInstancePatchesRequest, ::Iterator(PatchComplianceData))

    def describe_instance_patch_states_pages(input : DescribeInstancePatchStatesRequest) : ::Iterator(DescribeInstancePatchStatesResponse)
      Paginators::DescribeInstancePatchStates.new(self, input)
    end

    define_kwargs_overload(:describe_instance_patch_states_pages, DescribeInstancePatchStatesRequest, ::Iterator(DescribeInstancePatchStatesResponse))

    def describe_instance_patch_states_each_item(input : DescribeInstancePatchStatesRequest) : ::Iterator(InstancePatchState)
      describe_instance_patch_states_pages(input).flat_map do |page|
        page.instance_patch_states || ::Array(InstancePatchState?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_patch_states_each_item, DescribeInstancePatchStatesRequest, ::Iterator(InstancePatchState))

    def describe_instance_patch_states_for_patch_group_pages(input : DescribeInstancePatchStatesForPatchGroupRequest) : ::Iterator(DescribeInstancePatchStatesForPatchGroupResponse)
      Paginators::DescribeInstancePatchStatesForPatchGroup.new(self, input)
    end

    define_kwargs_overload(:describe_instance_patch_states_for_patch_group_pages, DescribeInstancePatchStatesForPatchGroupRequest, ::Iterator(DescribeInstancePatchStatesForPatchGroupResponse))

    def describe_instance_patch_states_for_patch_group_each_item(input : DescribeInstancePatchStatesForPatchGroupRequest) : ::Iterator(InstancePatchState)
      describe_instance_patch_states_for_patch_group_pages(input).flat_map do |page|
        page.instance_patch_states || ::Array(InstancePatchState?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_patch_states_for_patch_group_each_item, DescribeInstancePatchStatesForPatchGroupRequest, ::Iterator(InstancePatchState))

    def describe_instance_properties_pages(input : DescribeInstancePropertiesRequest) : ::Iterator(DescribeInstancePropertiesResponse)
      Paginators::DescribeInstanceProperties.new(self, input)
    end

    define_kwargs_overload(:describe_instance_properties_pages, DescribeInstancePropertiesRequest, ::Iterator(DescribeInstancePropertiesResponse))

    def describe_instance_properties_each_item(input : DescribeInstancePropertiesRequest) : ::Iterator(InstanceProperty)
      describe_instance_properties_pages(input).flat_map do |page|
        page.instance_properties || ::Array(InstanceProperty?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_properties_each_item, DescribeInstancePropertiesRequest, ::Iterator(InstanceProperty))

    def describe_inventory_deletions_pages(input : DescribeInventoryDeletionsRequest) : ::Iterator(DescribeInventoryDeletionsResponse)
      Paginators::DescribeInventoryDeletions.new(self, input)
    end

    define_kwargs_overload(:describe_inventory_deletions_pages, DescribeInventoryDeletionsRequest, ::Iterator(DescribeInventoryDeletionsResponse))

    def describe_inventory_deletions_each_item(input : DescribeInventoryDeletionsRequest) : ::Iterator(InventoryDeletionStatusItem)
      describe_inventory_deletions_pages(input).flat_map do |page|
        page.inventory_deletions || ::Array(InventoryDeletionStatusItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_inventory_deletions_each_item, DescribeInventoryDeletionsRequest, ::Iterator(InventoryDeletionStatusItem))

    def describe_maintenance_window_executions_pages(input : DescribeMaintenanceWindowExecutionsRequest) : ::Iterator(DescribeMaintenanceWindowExecutionsResponse)
      Paginators::DescribeMaintenanceWindowExecutions.new(self, input)
    end

    define_kwargs_overload(:describe_maintenance_window_executions_pages, DescribeMaintenanceWindowExecutionsRequest, ::Iterator(DescribeMaintenanceWindowExecutionsResponse))

    def describe_maintenance_window_executions_each_item(input : DescribeMaintenanceWindowExecutionsRequest) : ::Iterator(MaintenanceWindowExecution)
      describe_maintenance_window_executions_pages(input).flat_map do |page|
        page.window_executions || ::Array(MaintenanceWindowExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_maintenance_window_executions_each_item, DescribeMaintenanceWindowExecutionsRequest, ::Iterator(MaintenanceWindowExecution))

    def describe_maintenance_window_execution_task_invocations_pages(input : DescribeMaintenanceWindowExecutionTaskInvocationsRequest) : ::Iterator(DescribeMaintenanceWindowExecutionTaskInvocationsResponse)
      Paginators::DescribeMaintenanceWindowExecutionTaskInvocations.new(self, input)
    end

    define_kwargs_overload(:describe_maintenance_window_execution_task_invocations_pages, DescribeMaintenanceWindowExecutionTaskInvocationsRequest, ::Iterator(DescribeMaintenanceWindowExecutionTaskInvocationsResponse))

    def describe_maintenance_window_execution_task_invocations_each_item(input : DescribeMaintenanceWindowExecutionTaskInvocationsRequest) : ::Iterator(MaintenanceWindowExecutionTaskInvocationIdentity)
      describe_maintenance_window_execution_task_invocations_pages(input).flat_map do |page|
        page.window_execution_task_invocation_identities || ::Array(MaintenanceWindowExecutionTaskInvocationIdentity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_maintenance_window_execution_task_invocations_each_item, DescribeMaintenanceWindowExecutionTaskInvocationsRequest, ::Iterator(MaintenanceWindowExecutionTaskInvocationIdentity))

    def describe_maintenance_window_execution_tasks_pages(input : DescribeMaintenanceWindowExecutionTasksRequest) : ::Iterator(DescribeMaintenanceWindowExecutionTasksResponse)
      Paginators::DescribeMaintenanceWindowExecutionTasks.new(self, input)
    end

    define_kwargs_overload(:describe_maintenance_window_execution_tasks_pages, DescribeMaintenanceWindowExecutionTasksRequest, ::Iterator(DescribeMaintenanceWindowExecutionTasksResponse))

    def describe_maintenance_window_execution_tasks_each_item(input : DescribeMaintenanceWindowExecutionTasksRequest) : ::Iterator(MaintenanceWindowExecutionTaskIdentity)
      describe_maintenance_window_execution_tasks_pages(input).flat_map do |page|
        page.window_execution_task_identities || ::Array(MaintenanceWindowExecutionTaskIdentity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_maintenance_window_execution_tasks_each_item, DescribeMaintenanceWindowExecutionTasksRequest, ::Iterator(MaintenanceWindowExecutionTaskIdentity))

    def describe_maintenance_windows_pages(input : DescribeMaintenanceWindowsRequest) : ::Iterator(DescribeMaintenanceWindowsResponse)
      Paginators::DescribeMaintenanceWindows.new(self, input)
    end

    define_kwargs_overload(:describe_maintenance_windows_pages, DescribeMaintenanceWindowsRequest, ::Iterator(DescribeMaintenanceWindowsResponse))

    def describe_maintenance_windows_each_item(input : DescribeMaintenanceWindowsRequest) : ::Iterator(MaintenanceWindowIdentity)
      describe_maintenance_windows_pages(input).flat_map do |page|
        page.window_identities || ::Array(MaintenanceWindowIdentity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_maintenance_windows_each_item, DescribeMaintenanceWindowsRequest, ::Iterator(MaintenanceWindowIdentity))

    def describe_maintenance_window_schedule_pages(input : DescribeMaintenanceWindowScheduleRequest) : ::Iterator(DescribeMaintenanceWindowScheduleResponse)
      Paginators::DescribeMaintenanceWindowSchedule.new(self, input)
    end

    define_kwargs_overload(:describe_maintenance_window_schedule_pages, DescribeMaintenanceWindowScheduleRequest, ::Iterator(DescribeMaintenanceWindowScheduleResponse))

    def describe_maintenance_window_schedule_each_item(input : DescribeMaintenanceWindowScheduleRequest) : ::Iterator(ScheduledWindowExecution)
      describe_maintenance_window_schedule_pages(input).flat_map do |page|
        page.scheduled_window_executions || ::Array(ScheduledWindowExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_maintenance_window_schedule_each_item, DescribeMaintenanceWindowScheduleRequest, ::Iterator(ScheduledWindowExecution))

    def describe_maintenance_windows_for_target_pages(input : DescribeMaintenanceWindowsForTargetRequest) : ::Iterator(DescribeMaintenanceWindowsForTargetResponse)
      Paginators::DescribeMaintenanceWindowsForTarget.new(self, input)
    end

    define_kwargs_overload(:describe_maintenance_windows_for_target_pages, DescribeMaintenanceWindowsForTargetRequest, ::Iterator(DescribeMaintenanceWindowsForTargetResponse))

    def describe_maintenance_windows_for_target_each_item(input : DescribeMaintenanceWindowsForTargetRequest) : ::Iterator(MaintenanceWindowIdentityForTarget)
      describe_maintenance_windows_for_target_pages(input).flat_map do |page|
        page.window_identities || ::Array(MaintenanceWindowIdentityForTarget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_maintenance_windows_for_target_each_item, DescribeMaintenanceWindowsForTargetRequest, ::Iterator(MaintenanceWindowIdentityForTarget))

    def describe_maintenance_window_targets_pages(input : DescribeMaintenanceWindowTargetsRequest) : ::Iterator(DescribeMaintenanceWindowTargetsResponse)
      Paginators::DescribeMaintenanceWindowTargets.new(self, input)
    end

    define_kwargs_overload(:describe_maintenance_window_targets_pages, DescribeMaintenanceWindowTargetsRequest, ::Iterator(DescribeMaintenanceWindowTargetsResponse))

    def describe_maintenance_window_targets_each_item(input : DescribeMaintenanceWindowTargetsRequest) : ::Iterator(MaintenanceWindowTarget)
      describe_maintenance_window_targets_pages(input).flat_map do |page|
        page.targets || ::Array(MaintenanceWindowTarget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_maintenance_window_targets_each_item, DescribeMaintenanceWindowTargetsRequest, ::Iterator(MaintenanceWindowTarget))

    def describe_maintenance_window_tasks_pages(input : DescribeMaintenanceWindowTasksRequest) : ::Iterator(DescribeMaintenanceWindowTasksResponse)
      Paginators::DescribeMaintenanceWindowTasks.new(self, input)
    end

    define_kwargs_overload(:describe_maintenance_window_tasks_pages, DescribeMaintenanceWindowTasksRequest, ::Iterator(DescribeMaintenanceWindowTasksResponse))

    def describe_maintenance_window_tasks_each_item(input : DescribeMaintenanceWindowTasksRequest) : ::Iterator(MaintenanceWindowTask)
      describe_maintenance_window_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(MaintenanceWindowTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_maintenance_window_tasks_each_item, DescribeMaintenanceWindowTasksRequest, ::Iterator(MaintenanceWindowTask))

    def describe_ops_items_pages(input : DescribeOpsItemsRequest) : ::Iterator(DescribeOpsItemsResponse)
      Paginators::DescribeOpsItems.new(self, input)
    end

    define_kwargs_overload(:describe_ops_items_pages, DescribeOpsItemsRequest, ::Iterator(DescribeOpsItemsResponse))

    def describe_ops_items_each_item(input : DescribeOpsItemsRequest) : ::Iterator(OpsItemSummary)
      describe_ops_items_pages(input).flat_map do |page|
        page.ops_item_summaries || ::Array(OpsItemSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ops_items_each_item, DescribeOpsItemsRequest, ::Iterator(OpsItemSummary))

    def describe_parameters_pages(input : DescribeParametersRequest) : ::Iterator(DescribeParametersResponse)
      Paginators::DescribeParameters.new(self, input)
    end

    define_kwargs_overload(:describe_parameters_pages, DescribeParametersRequest, ::Iterator(DescribeParametersResponse))

    def describe_parameters_each_item(input : DescribeParametersRequest) : ::Iterator(ParameterMetadata)
      describe_parameters_pages(input).flat_map do |page|
        page.parameters || ::Array(ParameterMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_parameters_each_item, DescribeParametersRequest, ::Iterator(ParameterMetadata))

    def describe_patch_baselines_pages(input : DescribePatchBaselinesRequest) : ::Iterator(DescribePatchBaselinesResponse)
      Paginators::DescribePatchBaselines.new(self, input)
    end

    define_kwargs_overload(:describe_patch_baselines_pages, DescribePatchBaselinesRequest, ::Iterator(DescribePatchBaselinesResponse))

    def describe_patch_baselines_each_item(input : DescribePatchBaselinesRequest) : ::Iterator(PatchBaselineIdentity)
      describe_patch_baselines_pages(input).flat_map do |page|
        page.baseline_identities || ::Array(PatchBaselineIdentity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_patch_baselines_each_item, DescribePatchBaselinesRequest, ::Iterator(PatchBaselineIdentity))

    def describe_patch_groups_pages(input : DescribePatchGroupsRequest) : ::Iterator(DescribePatchGroupsResponse)
      Paginators::DescribePatchGroups.new(self, input)
    end

    define_kwargs_overload(:describe_patch_groups_pages, DescribePatchGroupsRequest, ::Iterator(DescribePatchGroupsResponse))

    def describe_patch_groups_each_item(input : DescribePatchGroupsRequest) : ::Iterator(PatchGroupPatchBaselineMapping)
      describe_patch_groups_pages(input).flat_map do |page|
        page.mappings || ::Array(PatchGroupPatchBaselineMapping?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_patch_groups_each_item, DescribePatchGroupsRequest, ::Iterator(PatchGroupPatchBaselineMapping))

    def describe_patch_properties_pages(input : DescribePatchPropertiesRequest) : ::Iterator(DescribePatchPropertiesResponse)
      Paginators::DescribePatchProperties.new(self, input)
    end

    define_kwargs_overload(:describe_patch_properties_pages, DescribePatchPropertiesRequest, ::Iterator(DescribePatchPropertiesResponse))

    def describe_patch_properties_each_item(input : DescribePatchPropertiesRequest) : ::Iterator(::Hash(::String, ::String))
      describe_patch_properties_pages(input).flat_map do |page|
        page.properties || ::Array(::Hash(::String, ::String)?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_patch_properties_each_item, DescribePatchPropertiesRequest, ::Iterator(::Hash(::String, ::String)))

    def describe_sessions_pages(input : DescribeSessionsRequest) : ::Iterator(DescribeSessionsResponse)
      Paginators::DescribeSessions.new(self, input)
    end

    define_kwargs_overload(:describe_sessions_pages, DescribeSessionsRequest, ::Iterator(DescribeSessionsResponse))

    def describe_sessions_each_item(input : DescribeSessionsRequest) : ::Iterator(Session)
      describe_sessions_pages(input).flat_map do |page|
        page.sessions || ::Array(Session?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_sessions_each_item, DescribeSessionsRequest, ::Iterator(Session))

    def get_inventory_pages(input : GetInventoryRequest) : ::Iterator(GetInventoryResponse)
      Paginators::GetInventory.new(self, input)
    end

    define_kwargs_overload(:get_inventory_pages, GetInventoryRequest, ::Iterator(GetInventoryResponse))

    def get_inventory_each_item(input : GetInventoryRequest) : ::Iterator(InventoryResultEntity)
      get_inventory_pages(input).flat_map do |page|
        page.entities || ::Array(InventoryResultEntity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_inventory_each_item, GetInventoryRequest, ::Iterator(InventoryResultEntity))

    def get_inventory_schema_pages(input : GetInventorySchemaRequest) : ::Iterator(GetInventorySchemaResponse)
      Paginators::GetInventorySchema.new(self, input)
    end

    define_kwargs_overload(:get_inventory_schema_pages, GetInventorySchemaRequest, ::Iterator(GetInventorySchemaResponse))

    def get_inventory_schema_each_item(input : GetInventorySchemaRequest) : ::Iterator(InventoryItemSchema)
      get_inventory_schema_pages(input).flat_map do |page|
        page.schemas || ::Array(InventoryItemSchema?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_inventory_schema_each_item, GetInventorySchemaRequest, ::Iterator(InventoryItemSchema))

    def get_ops_summary_pages(input : GetOpsSummaryRequest) : ::Iterator(GetOpsSummaryResponse)
      Paginators::GetOpsSummary.new(self, input)
    end

    define_kwargs_overload(:get_ops_summary_pages, GetOpsSummaryRequest, ::Iterator(GetOpsSummaryResponse))

    def get_ops_summary_each_item(input : GetOpsSummaryRequest) : ::Iterator(OpsEntity)
      get_ops_summary_pages(input).flat_map do |page|
        page.entities || ::Array(OpsEntity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ops_summary_each_item, GetOpsSummaryRequest, ::Iterator(OpsEntity))

    def get_parameter_history_pages(input : GetParameterHistoryRequest) : ::Iterator(GetParameterHistoryResponse)
      Paginators::GetParameterHistory.new(self, input)
    end

    define_kwargs_overload(:get_parameter_history_pages, GetParameterHistoryRequest, ::Iterator(GetParameterHistoryResponse))

    def get_parameter_history_each_item(input : GetParameterHistoryRequest) : ::Iterator(ParameterHistory)
      get_parameter_history_pages(input).flat_map do |page|
        page.parameters || ::Array(ParameterHistory?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_parameter_history_each_item, GetParameterHistoryRequest, ::Iterator(ParameterHistory))

    def get_parameters_by_path_pages(input : GetParametersByPathRequest) : ::Iterator(GetParametersByPathResponse)
      Paginators::GetParametersByPath.new(self, input)
    end

    define_kwargs_overload(:get_parameters_by_path_pages, GetParametersByPathRequest, ::Iterator(GetParametersByPathResponse))

    def get_parameters_by_path_each_item(input : GetParametersByPathRequest) : ::Iterator(Parameter)
      get_parameters_by_path_pages(input).flat_map do |page|
        page.parameters || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_parameters_by_path_each_item, GetParametersByPathRequest, ::Iterator(Parameter))

    def get_resource_policies_pages(input : GetResourcePoliciesRequest) : ::Iterator(GetResourcePoliciesResponse)
      Paginators::GetResourcePolicies.new(self, input)
    end

    define_kwargs_overload(:get_resource_policies_pages, GetResourcePoliciesRequest, ::Iterator(GetResourcePoliciesResponse))

    def get_resource_policies_each_item(input : GetResourcePoliciesRequest) : ::Iterator(GetResourcePoliciesResponseEntry)
      get_resource_policies_pages(input).flat_map do |page|
        page.policies || ::Array(GetResourcePoliciesResponseEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resource_policies_each_item, GetResourcePoliciesRequest, ::Iterator(GetResourcePoliciesResponseEntry))

    def list_associations_pages(input : ListAssociationsRequest) : ::Iterator(ListAssociationsResponse)
      Paginators::ListAssociations.new(self, input)
    end

    define_kwargs_overload(:list_associations_pages, ListAssociationsRequest, ::Iterator(ListAssociationsResponse))

    def list_associations_each_item(input : ListAssociationsRequest) : ::Iterator(Association)
      list_associations_pages(input).flat_map do |page|
        page.associations || ::Array(Association?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associations_each_item, ListAssociationsRequest, ::Iterator(Association))

    def list_association_versions_pages(input : ListAssociationVersionsRequest) : ::Iterator(ListAssociationVersionsResponse)
      Paginators::ListAssociationVersions.new(self, input)
    end

    define_kwargs_overload(:list_association_versions_pages, ListAssociationVersionsRequest, ::Iterator(ListAssociationVersionsResponse))

    def list_association_versions_each_item(input : ListAssociationVersionsRequest) : ::Iterator(AssociationVersionInfo)
      list_association_versions_pages(input).flat_map do |page|
        page.association_versions || ::Array(AssociationVersionInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_association_versions_each_item, ListAssociationVersionsRequest, ::Iterator(AssociationVersionInfo))

    def list_cloud_connectors_pages(input : ListCloudConnectorsRequest) : ::Iterator(ListCloudConnectorsResponse)
      Paginators::ListCloudConnectors.new(self, input)
    end

    define_kwargs_overload(:list_cloud_connectors_pages, ListCloudConnectorsRequest, ::Iterator(ListCloudConnectorsResponse))

    def list_cloud_connectors_each_item(input : ListCloudConnectorsRequest) : ::Iterator(CloudConnectorSummary)
      list_cloud_connectors_pages(input).flat_map do |page|
        page.cloud_connectors || ::Array(CloudConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cloud_connectors_each_item, ListCloudConnectorsRequest, ::Iterator(CloudConnectorSummary))

    def list_command_invocations_pages(input : ListCommandInvocationsRequest) : ::Iterator(ListCommandInvocationsResponse)
      Paginators::ListCommandInvocations.new(self, input)
    end

    define_kwargs_overload(:list_command_invocations_pages, ListCommandInvocationsRequest, ::Iterator(ListCommandInvocationsResponse))

    def list_command_invocations_each_item(input : ListCommandInvocationsRequest) : ::Iterator(CommandInvocation)
      list_command_invocations_pages(input).flat_map do |page|
        page.command_invocations || ::Array(CommandInvocation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_command_invocations_each_item, ListCommandInvocationsRequest, ::Iterator(CommandInvocation))

    def list_commands_pages(input : ListCommandsRequest) : ::Iterator(ListCommandsResponse)
      Paginators::ListCommands.new(self, input)
    end

    define_kwargs_overload(:list_commands_pages, ListCommandsRequest, ::Iterator(ListCommandsResponse))

    def list_commands_each_item(input : ListCommandsRequest) : ::Iterator(Command)
      list_commands_pages(input).flat_map do |page|
        page.commands || ::Array(Command?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_commands_each_item, ListCommandsRequest, ::Iterator(Command))

    def list_compliance_items_pages(input : ListComplianceItemsRequest) : ::Iterator(ListComplianceItemsResponse)
      Paginators::ListComplianceItems.new(self, input)
    end

    define_kwargs_overload(:list_compliance_items_pages, ListComplianceItemsRequest, ::Iterator(ListComplianceItemsResponse))

    def list_compliance_items_each_item(input : ListComplianceItemsRequest) : ::Iterator(ComplianceItem)
      list_compliance_items_pages(input).flat_map do |page|
        page.compliance_items || ::Array(ComplianceItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_compliance_items_each_item, ListComplianceItemsRequest, ::Iterator(ComplianceItem))

    def list_compliance_summaries_pages(input : ListComplianceSummariesRequest) : ::Iterator(ListComplianceSummariesResponse)
      Paginators::ListComplianceSummaries.new(self, input)
    end

    define_kwargs_overload(:list_compliance_summaries_pages, ListComplianceSummariesRequest, ::Iterator(ListComplianceSummariesResponse))

    def list_compliance_summaries_each_item(input : ListComplianceSummariesRequest) : ::Iterator(ComplianceSummaryItem)
      list_compliance_summaries_pages(input).flat_map do |page|
        page.compliance_summary_items || ::Array(ComplianceSummaryItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_compliance_summaries_each_item, ListComplianceSummariesRequest, ::Iterator(ComplianceSummaryItem))

    def list_documents_pages(input : ListDocumentsRequest) : ::Iterator(ListDocumentsResponse)
      Paginators::ListDocuments.new(self, input)
    end

    define_kwargs_overload(:list_documents_pages, ListDocumentsRequest, ::Iterator(ListDocumentsResponse))

    def list_documents_each_item(input : ListDocumentsRequest) : ::Iterator(DocumentIdentifier)
      list_documents_pages(input).flat_map do |page|
        page.document_identifiers || ::Array(DocumentIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_documents_each_item, ListDocumentsRequest, ::Iterator(DocumentIdentifier))

    def list_document_versions_pages(input : ListDocumentVersionsRequest) : ::Iterator(ListDocumentVersionsResponse)
      Paginators::ListDocumentVersions.new(self, input)
    end

    define_kwargs_overload(:list_document_versions_pages, ListDocumentVersionsRequest, ::Iterator(ListDocumentVersionsResponse))

    def list_document_versions_each_item(input : ListDocumentVersionsRequest) : ::Iterator(DocumentVersionInfo)
      list_document_versions_pages(input).flat_map do |page|
        page.document_versions || ::Array(DocumentVersionInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_document_versions_each_item, ListDocumentVersionsRequest, ::Iterator(DocumentVersionInfo))

    def list_nodes_pages(input : ListNodesRequest) : ::Iterator(ListNodesResponse)
      Paginators::ListNodes.new(self, input)
    end

    define_kwargs_overload(:list_nodes_pages, ListNodesRequest, ::Iterator(ListNodesResponse))

    def list_nodes_each_item(input : ListNodesRequest) : ::Iterator(Node)
      list_nodes_pages(input).flat_map do |page|
        page.nodes || ::Array(Node?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_nodes_each_item, ListNodesRequest, ::Iterator(Node))

    def list_nodes_summary_pages(input : ListNodesSummaryRequest) : ::Iterator(ListNodesSummaryResponse)
      Paginators::ListNodesSummary.new(self, input)
    end

    define_kwargs_overload(:list_nodes_summary_pages, ListNodesSummaryRequest, ::Iterator(ListNodesSummaryResponse))

    def list_nodes_summary_each_item(input : ListNodesSummaryRequest) : ::Iterator(::Hash(::String, ::String))
      list_nodes_summary_pages(input).flat_map do |page|
        page.summary || ::Array(::Hash(::String, ::String)?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_nodes_summary_each_item, ListNodesSummaryRequest, ::Iterator(::Hash(::String, ::String)))

    def list_ops_item_events_pages(input : ListOpsItemEventsRequest) : ::Iterator(ListOpsItemEventsResponse)
      Paginators::ListOpsItemEvents.new(self, input)
    end

    define_kwargs_overload(:list_ops_item_events_pages, ListOpsItemEventsRequest, ::Iterator(ListOpsItemEventsResponse))

    def list_ops_item_events_each_item(input : ListOpsItemEventsRequest) : ::Iterator(OpsItemEventSummary)
      list_ops_item_events_pages(input).flat_map do |page|
        page.summaries || ::Array(OpsItemEventSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ops_item_events_each_item, ListOpsItemEventsRequest, ::Iterator(OpsItemEventSummary))

    def list_ops_item_related_items_pages(input : ListOpsItemRelatedItemsRequest) : ::Iterator(ListOpsItemRelatedItemsResponse)
      Paginators::ListOpsItemRelatedItems.new(self, input)
    end

    define_kwargs_overload(:list_ops_item_related_items_pages, ListOpsItemRelatedItemsRequest, ::Iterator(ListOpsItemRelatedItemsResponse))

    def list_ops_item_related_items_each_item(input : ListOpsItemRelatedItemsRequest) : ::Iterator(OpsItemRelatedItemSummary)
      list_ops_item_related_items_pages(input).flat_map do |page|
        page.summaries || ::Array(OpsItemRelatedItemSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ops_item_related_items_each_item, ListOpsItemRelatedItemsRequest, ::Iterator(OpsItemRelatedItemSummary))

    def list_ops_metadata_pages(input : ListOpsMetadataRequest) : ::Iterator(ListOpsMetadataResponse)
      Paginators::ListOpsMetadata.new(self, input)
    end

    define_kwargs_overload(:list_ops_metadata_pages, ListOpsMetadataRequest, ::Iterator(ListOpsMetadataResponse))

    def list_ops_metadata_each_item(input : ListOpsMetadataRequest) : ::Iterator(OpsMetadata)
      list_ops_metadata_pages(input).flat_map do |page|
        page.ops_metadata_list || ::Array(OpsMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ops_metadata_each_item, ListOpsMetadataRequest, ::Iterator(OpsMetadata))

    def list_resource_compliance_summaries_pages(input : ListResourceComplianceSummariesRequest) : ::Iterator(ListResourceComplianceSummariesResponse)
      Paginators::ListResourceComplianceSummaries.new(self, input)
    end

    define_kwargs_overload(:list_resource_compliance_summaries_pages, ListResourceComplianceSummariesRequest, ::Iterator(ListResourceComplianceSummariesResponse))

    def list_resource_compliance_summaries_each_item(input : ListResourceComplianceSummariesRequest) : ::Iterator(ResourceComplianceSummaryItem)
      list_resource_compliance_summaries_pages(input).flat_map do |page|
        page.resource_compliance_summary_items || ::Array(ResourceComplianceSummaryItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_compliance_summaries_each_item, ListResourceComplianceSummariesRequest, ::Iterator(ResourceComplianceSummaryItem))

    def list_resource_data_sync_pages(input : ListResourceDataSyncRequest) : ::Iterator(ListResourceDataSyncResponse)
      Paginators::ListResourceDataSync.new(self, input)
    end

    define_kwargs_overload(:list_resource_data_sync_pages, ListResourceDataSyncRequest, ::Iterator(ListResourceDataSyncResponse))

    def list_resource_data_sync_each_item(input : ListResourceDataSyncRequest) : ::Iterator(ResourceDataSyncItem)
      list_resource_data_sync_pages(input).flat_map do |page|
        page.resource_data_sync_items || ::Array(ResourceDataSyncItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_data_sync_each_item, ListResourceDataSyncRequest, ::Iterator(ResourceDataSyncItem))

    def validate_cloud_connector_pages(input : ValidateCloudConnectorRequest) : ::Iterator(ValidateCloudConnectorResponse)
      Paginators::ValidateCloudConnector.new(self, input)
    end

    define_kwargs_overload(:validate_cloud_connector_pages, ValidateCloudConnectorRequest, ::Iterator(ValidateCloudConnectorResponse))

    def validate_cloud_connector_each_item(input : ValidateCloudConnectorRequest) : ::Iterator(ValidationFinding)
      validate_cloud_connector_pages(input).flat_map do |page|
        page.validation_findings || ::Array(ValidationFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:validate_cloud_connector_each_item, ValidateCloudConnectorRequest, ::Iterator(ValidationFinding))

    def wait_until_command_executed(input : GetCommandInvocationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetCommandInvocationResponse
      AWS::Waiters.poll(
        waiter_name: "CommandExecuted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetCommandInvocationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_command_invocation(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "Pending" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "InProgress" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "Delayed" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "Success" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "Cancelled" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "TimedOut" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "Cancelling" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InvocationDoesNotExist"))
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
      end.as(GetCommandInvocationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_command_executed, GetCommandInvocationRequest, GetCommandInvocationResponse)
    OPERATIONS = {
      {name: :add_tags_to_resource, input: AddTagsToResourceRequest, output: AddTagsToResourceResponse, kind: :request},
      {name: :associate_ops_item_related_item, input: AssociateOpsItemRelatedItemRequest, output: AssociateOpsItemRelatedItemResponse, kind: :request},
      {name: :cancel_command, input: CancelCommandRequest, output: CancelCommandResponse, kind: :request},
      {name: :cancel_maintenance_window_execution, input: CancelMaintenanceWindowExecutionRequest, output: CancelMaintenanceWindowExecutionResponse, kind: :request},
      {name: :create_activation, input: CreateActivationRequest, output: CreateActivationResponse, kind: :request},
      {name: :create_association, input: CreateAssociationRequest, output: CreateAssociationResponse, kind: :request},
      {name: :create_association_batch, input: CreateAssociationBatchRequest, output: CreateAssociationBatchResponse, kind: :request},
      {name: :create_cloud_connector, input: CreateCloudConnectorRequest, output: CreateCloudConnectorResponse, kind: :request},
      {name: :create_document, input: CreateDocumentRequest, output: CreateDocumentResponse, kind: :request},
      {name: :create_maintenance_window, input: CreateMaintenanceWindowRequest, output: CreateMaintenanceWindowResponse, kind: :request},
      {name: :create_ops_item, input: CreateOpsItemRequest, output: CreateOpsItemResponse, kind: :request},
      {name: :create_ops_metadata, input: CreateOpsMetadataRequest, output: CreateOpsMetadataResponse, kind: :request},
      {name: :create_patch_baseline, input: CreatePatchBaselineRequest, output: CreatePatchBaselineResponse, kind: :request},
      {name: :create_resource_data_sync, input: CreateResourceDataSyncRequest, output: CreateResourceDataSyncResponse, kind: :request},
      {name: :delete_activation, input: DeleteActivationRequest, output: DeleteActivationResponse, kind: :request},
      {name: :delete_association, input: DeleteAssociationRequest, output: DeleteAssociationResponse, kind: :request},
      {name: :delete_cloud_connector, input: DeleteCloudConnectorRequest, output: DeleteCloudConnectorResponse, kind: :request},
      {name: :delete_document, input: DeleteDocumentRequest, output: DeleteDocumentResponse, kind: :request},
      {name: :delete_inventory, input: DeleteInventoryRequest, output: DeleteInventoryResponse, kind: :request},
      {name: :delete_maintenance_window, input: DeleteMaintenanceWindowRequest, output: DeleteMaintenanceWindowResponse, kind: :request},
      {name: :delete_ops_item, input: DeleteOpsItemRequest, output: DeleteOpsItemResponse, kind: :request},
      {name: :delete_ops_metadata, input: DeleteOpsMetadataRequest, output: DeleteOpsMetadataResponse, kind: :request},
      {name: :delete_parameter, input: DeleteParameterRequest, output: DeleteParameterResponse, kind: :request},
      {name: :delete_parameters, input: DeleteParametersRequest, output: DeleteParametersResponse, kind: :request},
      {name: :delete_patch_baseline, input: DeletePatchBaselineRequest, output: DeletePatchBaselineResponse, kind: :request},
      {name: :delete_resource_data_sync, input: DeleteResourceDataSyncRequest, output: DeleteResourceDataSyncResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :deregister_default_host_management_configuration, input: DeregisterDefaultHostManagementConfigurationRequest, output: DeregisterDefaultHostManagementConfigurationResponse, kind: :request},
      {name: :deregister_managed_instance, input: DeregisterManagedInstanceRequest, output: DeregisterManagedInstanceResponse, kind: :request},
      {name: :deregister_patch_baseline_for_patch_group, input: DeregisterPatchBaselineForPatchGroupRequest, output: DeregisterPatchBaselineForPatchGroupResponse, kind: :request},
      {name: :deregister_target_from_maintenance_window, input: DeregisterTargetFromMaintenanceWindowRequest, output: DeregisterTargetFromMaintenanceWindowResponse, kind: :request},
      {name: :deregister_task_from_maintenance_window, input: DeregisterTaskFromMaintenanceWindowRequest, output: DeregisterTaskFromMaintenanceWindowResponse, kind: :request},
      {name: :describe_activations, input: DescribeActivationsRequest, output: DescribeActivationsResponse, kind: :request},
      {name: :describe_association, input: DescribeAssociationRequest, output: DescribeAssociationResponse, kind: :request},
      {name: :describe_association_executions, input: DescribeAssociationExecutionsRequest, output: DescribeAssociationExecutionsResponse, kind: :request},
      {name: :describe_association_execution_targets, input: DescribeAssociationExecutionTargetsRequest, output: DescribeAssociationExecutionTargetsResponse, kind: :request},
      {name: :describe_automation_executions, input: DescribeAutomationExecutionsRequest, output: DescribeAutomationExecutionsResponse, kind: :request},
      {name: :describe_automation_step_executions, input: DescribeAutomationStepExecutionsRequest, output: DescribeAutomationStepExecutionsResponse, kind: :request},
      {name: :describe_available_patches, input: DescribeAvailablePatchesRequest, output: DescribeAvailablePatchesResponse, kind: :request},
      {name: :describe_document, input: DescribeDocumentRequest, output: DescribeDocumentResponse, kind: :request},
      {name: :describe_document_permission, input: DescribeDocumentPermissionRequest, output: DescribeDocumentPermissionResponse, kind: :request},
      {name: :describe_effective_instance_associations, input: DescribeEffectiveInstanceAssociationsRequest, output: DescribeEffectiveInstanceAssociationsResponse, kind: :request},
      {name: :describe_effective_patches_for_patch_baseline, input: DescribeEffectivePatchesForPatchBaselineRequest, output: DescribeEffectivePatchesForPatchBaselineResponse, kind: :request},
      {name: :describe_instance_associations_status, input: DescribeInstanceAssociationsStatusRequest, output: DescribeInstanceAssociationsStatusResponse, kind: :request},
      {name: :describe_instance_information, input: DescribeInstanceInformationRequest, output: DescribeInstanceInformationResponse, kind: :request},
      {name: :describe_instance_patches, input: DescribeInstancePatchesRequest, output: DescribeInstancePatchesResponse, kind: :request},
      {name: :describe_instance_patch_states, input: DescribeInstancePatchStatesRequest, output: DescribeInstancePatchStatesResponse, kind: :request},
      {name: :describe_instance_patch_states_for_patch_group, input: DescribeInstancePatchStatesForPatchGroupRequest, output: DescribeInstancePatchStatesForPatchGroupResponse, kind: :request},
      {name: :describe_instance_properties, input: DescribeInstancePropertiesRequest, output: DescribeInstancePropertiesResponse, kind: :request},
      {name: :describe_inventory_deletions, input: DescribeInventoryDeletionsRequest, output: DescribeInventoryDeletionsResponse, kind: :request},
      {name: :describe_maintenance_window_executions, input: DescribeMaintenanceWindowExecutionsRequest, output: DescribeMaintenanceWindowExecutionsResponse, kind: :request},
      {name: :describe_maintenance_window_execution_task_invocations, input: DescribeMaintenanceWindowExecutionTaskInvocationsRequest, output: DescribeMaintenanceWindowExecutionTaskInvocationsResponse, kind: :request},
      {name: :describe_maintenance_window_execution_tasks, input: DescribeMaintenanceWindowExecutionTasksRequest, output: DescribeMaintenanceWindowExecutionTasksResponse, kind: :request},
      {name: :describe_maintenance_windows, input: DescribeMaintenanceWindowsRequest, output: DescribeMaintenanceWindowsResponse, kind: :request},
      {name: :describe_maintenance_window_schedule, input: DescribeMaintenanceWindowScheduleRequest, output: DescribeMaintenanceWindowScheduleResponse, kind: :request},
      {name: :describe_maintenance_windows_for_target, input: DescribeMaintenanceWindowsForTargetRequest, output: DescribeMaintenanceWindowsForTargetResponse, kind: :request},
      {name: :describe_maintenance_window_targets, input: DescribeMaintenanceWindowTargetsRequest, output: DescribeMaintenanceWindowTargetsResponse, kind: :request},
      {name: :describe_maintenance_window_tasks, input: DescribeMaintenanceWindowTasksRequest, output: DescribeMaintenanceWindowTasksResponse, kind: :request},
      {name: :describe_ops_items, input: DescribeOpsItemsRequest, output: DescribeOpsItemsResponse, kind: :request},
      {name: :describe_parameters, input: DescribeParametersRequest, output: DescribeParametersResponse, kind: :request},
      {name: :describe_patch_baselines, input: DescribePatchBaselinesRequest, output: DescribePatchBaselinesResponse, kind: :request},
      {name: :describe_patch_groups, input: DescribePatchGroupsRequest, output: DescribePatchGroupsResponse, kind: :request},
      {name: :describe_patch_group_state, input: DescribePatchGroupStateRequest, output: DescribePatchGroupStateResponse, kind: :request},
      {name: :describe_patch_properties, input: DescribePatchPropertiesRequest, output: DescribePatchPropertiesResponse, kind: :request},
      {name: :describe_sessions, input: DescribeSessionsRequest, output: DescribeSessionsResponse, kind: :request},
      {name: :disassociate_ops_item_related_item, input: DisassociateOpsItemRelatedItemRequest, output: DisassociateOpsItemRelatedItemResponse, kind: :request},
      {name: :get_access_token, input: GetAccessTokenRequest, output: GetAccessTokenResponse, kind: :request},
      {name: :get_automation_execution, input: GetAutomationExecutionRequest, output: GetAutomationExecutionResponse, kind: :request},
      {name: :get_calendar_state, input: GetCalendarStateRequest, output: GetCalendarStateResponse, kind: :request},
      {name: :get_cloud_connector, input: GetCloudConnectorRequest, output: GetCloudConnectorResponse, kind: :request},
      {name: :get_command_invocation, input: GetCommandInvocationRequest, output: GetCommandInvocationResponse, kind: :request},
      {name: :get_connection_status, input: GetConnectionStatusRequest, output: GetConnectionStatusResponse, kind: :request},
      {name: :get_default_patch_baseline, input: GetDefaultPatchBaselineRequest, output: GetDefaultPatchBaselineResponse, kind: :request},
      {name: :get_deployable_patch_snapshot_for_instance, input: GetDeployablePatchSnapshotForInstanceRequest, output: GetDeployablePatchSnapshotForInstanceResponse, kind: :request},
      {name: :get_document, input: GetDocumentRequest, output: GetDocumentResponse, kind: :request},
      {name: :get_execution_preview, input: GetExecutionPreviewRequest, output: GetExecutionPreviewResponse, kind: :request},
      {name: :get_inventory, input: GetInventoryRequest, output: GetInventoryResponse, kind: :request},
      {name: :get_inventory_schema, input: GetInventorySchemaRequest, output: GetInventorySchemaResponse, kind: :request},
      {name: :get_maintenance_window, input: GetMaintenanceWindowRequest, output: GetMaintenanceWindowResponse, kind: :request},
      {name: :get_maintenance_window_execution, input: GetMaintenanceWindowExecutionRequest, output: GetMaintenanceWindowExecutionResponse, kind: :request},
      {name: :get_maintenance_window_execution_task, input: GetMaintenanceWindowExecutionTaskRequest, output: GetMaintenanceWindowExecutionTaskResponse, kind: :request},
      {name: :get_maintenance_window_execution_task_invocation, input: GetMaintenanceWindowExecutionTaskInvocationRequest, output: GetMaintenanceWindowExecutionTaskInvocationResponse, kind: :request},
      {name: :get_maintenance_window_task, input: GetMaintenanceWindowTaskRequest, output: GetMaintenanceWindowTaskResponse, kind: :request},
      {name: :get_ops_item, input: GetOpsItemRequest, output: GetOpsItemResponse, kind: :request},
      {name: :get_ops_metadata, input: GetOpsMetadataRequest, output: GetOpsMetadataResponse, kind: :request},
      {name: :get_ops_summary, input: GetOpsSummaryRequest, output: GetOpsSummaryResponse, kind: :request},
      {name: :get_parameter, input: GetParameterRequest, output: GetParameterResponse, kind: :request},
      {name: :get_parameter_history, input: GetParameterHistoryRequest, output: GetParameterHistoryResponse, kind: :request},
      {name: :get_parameters, input: GetParametersRequest, output: GetParametersResponse, kind: :request},
      {name: :get_parameters_by_path, input: GetParametersByPathRequest, output: GetParametersByPathResponse, kind: :request},
      {name: :get_patch_baseline, input: GetPatchBaselineRequest, output: GetPatchBaselineResponse, kind: :request},
      {name: :get_patch_baseline_for_patch_group, input: GetPatchBaselineForPatchGroupRequest, output: GetPatchBaselineForPatchGroupResponse, kind: :request},
      {name: :get_resource_policies, input: GetResourcePoliciesRequest, output: GetResourcePoliciesResponse, kind: :request},
      {name: :get_service_setting, input: GetServiceSettingRequest, output: GetServiceSettingResponse, kind: :request},
      {name: :label_parameter_version, input: LabelParameterVersionRequest, output: LabelParameterVersionResponse, kind: :request},
      {name: :list_associations, input: ListAssociationsRequest, output: ListAssociationsResponse, kind: :request},
      {name: :list_association_versions, input: ListAssociationVersionsRequest, output: ListAssociationVersionsResponse, kind: :request},
      {name: :list_cloud_connectors, input: ListCloudConnectorsRequest, output: ListCloudConnectorsResponse, kind: :request},
      {name: :list_command_invocations, input: ListCommandInvocationsRequest, output: ListCommandInvocationsResponse, kind: :request},
      {name: :list_commands, input: ListCommandsRequest, output: ListCommandsResponse, kind: :request},
      {name: :list_compliance_items, input: ListComplianceItemsRequest, output: ListComplianceItemsResponse, kind: :request},
      {name: :list_compliance_summaries, input: ListComplianceSummariesRequest, output: ListComplianceSummariesResponse, kind: :request},
      {name: :list_document_metadata_history, input: ListDocumentMetadataHistoryRequest, output: ListDocumentMetadataHistoryResponse, kind: :request},
      {name: :list_documents, input: ListDocumentsRequest, output: ListDocumentsResponse, kind: :request},
      {name: :list_document_versions, input: ListDocumentVersionsRequest, output: ListDocumentVersionsResponse, kind: :request},
      {name: :list_inventory_entries, input: ListInventoryEntriesRequest, output: ListInventoryEntriesResponse, kind: :request},
      {name: :list_nodes, input: ListNodesRequest, output: ListNodesResponse, kind: :request},
      {name: :list_nodes_summary, input: ListNodesSummaryRequest, output: ListNodesSummaryResponse, kind: :request},
      {name: :list_ops_item_events, input: ListOpsItemEventsRequest, output: ListOpsItemEventsResponse, kind: :request},
      {name: :list_ops_item_related_items, input: ListOpsItemRelatedItemsRequest, output: ListOpsItemRelatedItemsResponse, kind: :request},
      {name: :list_ops_metadata, input: ListOpsMetadataRequest, output: ListOpsMetadataResponse, kind: :request},
      {name: :list_resource_compliance_summaries, input: ListResourceComplianceSummariesRequest, output: ListResourceComplianceSummariesResponse, kind: :request},
      {name: :list_resource_data_sync, input: ListResourceDataSyncRequest, output: ListResourceDataSyncResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :modify_document_permission, input: ModifyDocumentPermissionRequest, output: ModifyDocumentPermissionResponse, kind: :request},
      {name: :put_compliance_items, input: PutComplianceItemsRequest, output: PutComplianceItemsResponse, kind: :request},
      {name: :put_inventory, input: PutInventoryRequest, output: PutInventoryResponse, kind: :request},
      {name: :put_parameter, input: PutParameterRequest, output: PutParameterResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :register_default_host_management_configuration, input: RegisterDefaultHostManagementConfigurationRequest, output: RegisterDefaultHostManagementConfigurationResponse, kind: :request},
      {name: :register_default_patch_baseline, input: RegisterDefaultPatchBaselineRequest, output: RegisterDefaultPatchBaselineResponse, kind: :request},
      {name: :register_patch_baseline_for_patch_group, input: RegisterPatchBaselineForPatchGroupRequest, output: RegisterPatchBaselineForPatchGroupResponse, kind: :request},
      {name: :register_target_with_maintenance_window, input: RegisterTargetWithMaintenanceWindowRequest, output: RegisterTargetWithMaintenanceWindowResponse, kind: :request},
      {name: :register_task_with_maintenance_window, input: RegisterTaskWithMaintenanceWindowRequest, output: RegisterTaskWithMaintenanceWindowResponse, kind: :request},
      {name: :remove_tags_from_resource, input: RemoveTagsFromResourceRequest, output: RemoveTagsFromResourceResponse, kind: :request},
      {name: :reset_service_setting, input: ResetServiceSettingRequest, output: ResetServiceSettingResponse, kind: :request},
      {name: :resume_session, input: ResumeSessionRequest, output: ResumeSessionResponse, kind: :request},
      {name: :send_automation_signal, input: SendAutomationSignalRequest, output: SendAutomationSignalResponse, kind: :request},
      {name: :send_command, input: SendCommandRequest, output: SendCommandResponse, kind: :request},
      {name: :start_access_request, input: StartAccessRequestRequest, output: StartAccessRequestResponse, kind: :request},
      {name: :start_associations_once, input: StartAssociationsOnceRequest, output: StartAssociationsOnceResponse, kind: :request},
      {name: :start_automation_execution, input: StartAutomationExecutionRequest, output: StartAutomationExecutionResponse, kind: :request},
      {name: :start_change_request_execution, input: StartChangeRequestExecutionRequest, output: StartChangeRequestExecutionResponse, kind: :request},
      {name: :start_execution_preview, input: StartExecutionPreviewRequest, output: StartExecutionPreviewResponse, kind: :request},
      {name: :start_session, input: StartSessionRequest, output: StartSessionResponse, kind: :request},
      {name: :stop_automation_execution, input: StopAutomationExecutionRequest, output: StopAutomationExecutionResponse, kind: :request},
      {name: :terminate_session, input: TerminateSessionRequest, output: TerminateSessionResponse, kind: :request},
      {name: :unlabel_parameter_version, input: UnlabelParameterVersionRequest, output: UnlabelParameterVersionResponse, kind: :request},
      {name: :update_association, input: UpdateAssociationRequest, output: UpdateAssociationResponse, kind: :request},
      {name: :update_association_status, input: UpdateAssociationStatusRequest, output: UpdateAssociationStatusResponse, kind: :request},
      {name: :update_cloud_connector, input: UpdateCloudConnectorRequest, output: UpdateCloudConnectorResponse, kind: :request},
      {name: :update_document, input: UpdateDocumentRequest, output: UpdateDocumentResponse, kind: :request},
      {name: :update_document_default_version, input: UpdateDocumentDefaultVersionRequest, output: UpdateDocumentDefaultVersionResponse, kind: :request},
      {name: :update_document_metadata, input: UpdateDocumentMetadataRequest, output: UpdateDocumentMetadataResponse, kind: :request},
      {name: :update_maintenance_window, input: UpdateMaintenanceWindowRequest, output: UpdateMaintenanceWindowResponse, kind: :request},
      {name: :update_maintenance_window_target, input: UpdateMaintenanceWindowTargetRequest, output: UpdateMaintenanceWindowTargetResponse, kind: :request},
      {name: :update_maintenance_window_task, input: UpdateMaintenanceWindowTaskRequest, output: UpdateMaintenanceWindowTaskResponse, kind: :request},
      {name: :update_managed_instance_role, input: UpdateManagedInstanceRoleRequest, output: UpdateManagedInstanceRoleResponse, kind: :request},
      {name: :update_ops_item, input: UpdateOpsItemRequest, output: UpdateOpsItemResponse, kind: :request},
      {name: :update_ops_metadata, input: UpdateOpsMetadataRequest, output: UpdateOpsMetadataResponse, kind: :request},
      {name: :update_patch_baseline, input: UpdatePatchBaselineRequest, output: UpdatePatchBaselineResponse, kind: :request},
      {name: :update_resource_data_sync, input: UpdateResourceDataSyncRequest, output: UpdateResourceDataSyncResponse, kind: :request},
      {name: :update_service_setting, input: UpdateServiceSettingRequest, output: UpdateServiceSettingResponse, kind: :request},
      {name: :validate_cloud_connector, input: ValidateCloudConnectorRequest, output: ValidateCloudConnectorResponse, kind: :request},
    }
  end
end
