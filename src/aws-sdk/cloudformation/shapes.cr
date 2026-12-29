require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudFormation
  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::AccountFilterType, AccountFilterType,
    {None, "NONE", ""},
    {Intersection, "INTERSECTION", ""},
    {Difference, "DIFFERENCE", ""},
    {Union, "UNION", ""},
  )

  # Structure that contains the results of the account gate function which
  # CloudFormation invokes, if present, before proceeding with a StackSet
  # operation in an account and Region.
  #
  # For each account and Region, CloudFormation lets you specify a Lambda
  # function that encapsulates any requirements that must be met before
  # CloudFormation can proceed with a StackSet operation in that account and
  # Region. CloudFormation invokes the function each time a StackSet
  # operation is requested for that account and Region; if the function
  # returns `FAILED`, CloudFormation cancels the operation in that account
  # and Region, and sets the StackSet operation result status for that
  # account and Region to `FAILED`.
  #
  # For more information, see [Prevent failed StackSets deployments using
  # target account
  # gates](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-account-gating.html)
  # in the *CloudFormation User Guide*.
  class AccountGateResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status of the account gate function.
    #
    # - `SUCCEEDED`: The account gate function has determined that the
    #   account and Region passes any requirements for a StackSet operation
    #   to occur. CloudFormation proceeds with the stack operation in that
    #   account and Region.
    # - `FAILED`: The account gate function has determined that the account
    #   and Region doesn't meet the requirements for a StackSet operation to
    #   occur. CloudFormation cancels the StackSet operation in that account
    #   and Region, and sets the StackSet operation result status for that
    #   account and Region to `FAILED`.
    # - `SKIPPED`: CloudFormation has skipped calling the account gate
    #   function for this account and Region, for one of the following
    #   reasons: An account gate function hasn't been specified for the
    #   account and Region. CloudFormation proceeds with the StackSet
    #   operation in this account and Region.
    # - The `AWSCloudFormationStackSetExecutionRole` of the administration
    #   account lacks permissions to invoke the function. CloudFormation
    #   proceeds with the StackSet operation in this account and Region.
    # - Either no action is necessary, or no action is possible, on the
    #   stack. CloudFormation skips the StackSet operation in this account
    #   and Region.
    member status : (AWS::CloudFormation::AccountGateStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The reason for the account gate status assigned to this account and
    # Region for the StackSet operation.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::AccountGateStatus, AccountGateStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  # Describes the current CloudFormation limits for your account.
  #
  # CloudFormation has the following limits per account:
  #
  # - Number of concurrent resources
  # - Number of stacks
  # - Number of stack outputs
  #
  # For more information, see [Understand CloudFormation
  # quotas](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/cloudformation-limits.html)
  # in the *CloudFormation User Guide*.
  class AccountLimit
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the account limit.
    #
    # Values: `ConcurrentResourcesLimit` | `StackLimit` |
    # `StackOutputsLimit`
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The value that's associated with the account limit name.
    member value : ::Int32, "Value",
      xml_read: {name: "Value", kind: :read_i32}

    define_shape_methods
  end

  class ActivateOrganizationsAccessRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class ActivateOrganizationsAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class ActivateTypeRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The extension type.
    #
    # Conditional: You must specify `PublicTypeArn`, or `TypeName`, `Type`,
    # and `PublisherId`.
    member type_ : (AWS::CloudFormation::ThirdPartyType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # The Amazon Resource Name (ARN) of the public extension.
    #
    # Conditional: You must specify `PublicTypeArn`, or `TypeName`, `Type`,
    # and `PublisherId`.
    member public_type_arn : ::String, "PublicTypeArn",
      query: {key: "PublicTypeArn", kind: :scalar}

    # The ID of the extension publisher.
    #
    # Conditional: You must specify `PublicTypeArn`, or `TypeName`, `Type`,
    # and `PublisherId`.
    member publisher_id : ::String, "PublisherId",
      query: {key: "PublisherId", kind: :scalar}

    # The name of the extension.
    #
    # Conditional: You must specify `PublicTypeArn`, or `TypeName`, `Type`,
    # and `PublisherId`.
    member type_name : ::String, "TypeName",
      query: {key: "TypeName", kind: :scalar}

    # An alias to assign to the public extension in this account and Region.
    # If you specify an alias for the extension, CloudFormation treats the
    # alias as the extension type name within this account and Region. You
    # must use the alias to refer to the extension in your templates, API
    # calls, and CloudFormation console.
    #
    # An extension alias must be unique within a given account and Region.
    # You can activate the same public resource multiple times in the same
    # account and Region, using different type name aliases.
    member type_name_alias : ::String, "TypeNameAlias",
      query: {key: "TypeNameAlias", kind: :scalar}

    # Whether to automatically update the extension in this account and
    # Region when a new *minor* version is published by the extension
    # publisher. Major versions released by the publisher must be manually
    # updated.
    #
    # The default is `true`.
    member auto_update : ::Bool, "AutoUpdate",
      query: {key: "AutoUpdate", kind: :scalar}

    # Contains logging configuration information for an extension.
    member logging_config : AWS::CloudFormation::LoggingConfig, "LoggingConfig",
      query: {key: "LoggingConfig", kind: :nested}

    # The name of the IAM execution role to use to activate the extension.
    member execution_role_arn : ::String, "ExecutionRoleArn",
      query: {key: "ExecutionRoleArn", kind: :scalar}

    # Manually updates a previously-activated type to a new major or minor
    # version, if available. You can also use this parameter to update the
    # value of `AutoUpdate`.
    #
    # - `MAJOR`: CloudFormation updates the extension to the newest major
    #   version, if one is available.
    # - `MINOR`: CloudFormation updates the extension to the newest minor
    #   version, if one is available.
    member version_bump : (AWS::CloudFormation::VersionBump | ::String), "VersionBump",
      query: {key: "VersionBump", kind: :scalar}

    # The major version of this extension you want to activate, if multiple
    # major versions are available. The default is the latest major version.
    # CloudFormation uses the latest available *minor* version of the major
    # version selected.
    #
    # You can specify `MajorVersion` or `VersionBump`, but not both.
    member major_version : ::Int64, "MajorVersion",
      query: {key: "MajorVersion", kind: :scalar}

    define_shape_methods
  end

  class ActivateTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the activated extension in this
    # account and Region.
    member arn : ::String, "Arn",
      xml_read: {name: "Arn", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::AfterValueFrom, AfterValueFrom,
    {Template, "TEMPLATE", ""},
  )

  # The resource with the name requested already exists.
  class AlreadyExistsException < ServiceError
    query_error
  end

  # The `Annotation` data type.
  #
  # A `GetHookResult` call returns detailed information and remediation
  # guidance from Control Tower, Guard, Lambda, or custom Hooks for a Hook
  # invocation result.
  class Annotation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An identifier for the evaluation logic that was used when invoking the
    # Hook. For Control Tower, this is the control ID. For Guard, this is
    # the rule ID. For Lambda and custom Hooks, this is a user-defined
    # identifier.
    member annotation_name : ::String, "AnnotationName",
      xml_read: {name: "AnnotationName", kind: :read_text}

    # The status of the Hook invocation from the downstream service.
    member status : (AWS::CloudFormation::AnnotationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The explanation for the specific status assigned to this Hook
    # invocation. For example, "Bucket does not block public access".
    member status_message : ::String, "StatusMessage",
      xml_read: {name: "StatusMessage", kind: :read_text}

    # Suggests what to change if your Hook returns a `FAILED` status. For
    # example, "Block public access to the bucket".
    member remediation_message : ::String, "RemediationMessage",
      xml_read: {name: "RemediationMessage", kind: :read_text}

    # A URL that you can access for additional remediation guidance.
    member remediation_link : ::String, "RemediationLink",
      xml_read: {name: "RemediationLink", kind: :read_text}

    # The relative risk associated with any violations of this type.
    member severity_level : (AWS::CloudFormation::AnnotationSeverityLevel | ::String), "SeverityLevel",
      xml_read: {name: "SeverityLevel", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::AnnotationSeverityLevel, AnnotationSeverityLevel,
    {Informational, "INFORMATIONAL", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Critical, "CRITICAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::AnnotationStatus, AnnotationStatus,
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::AttributeChangeType, AttributeChangeType,
    {Add, "Add", ""},
    {Remove, "Remove", ""},
    {Modify, "Modify", ""},
    {SyncWithActual, "SyncWithActual", ""},
  )

  # Describes whether StackSets automatically deploys to Organizations
  # accounts that are added to a target organization or organizational unit
  # (OU). For more information, see [Enable or disable automatic deployments
  # for StackSets in
  # Organizations](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-manage-auto-deployment.html)
  # in the *CloudFormation User Guide*.
  class AutoDeployment
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # If set to `true`, StackSets automatically deploys additional stack
    # instances to Organizations accounts that are added to a target
    # organization or organizational unit (OU) in the specified Regions. If
    # an account is removed from a target organization or OU, StackSets
    # deletes stack instances from the account in the specified Regions.
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar},
      xml_read: {name: "Enabled", kind: :read_bool}

    # If set to `true`, stack resources are retained when an account is
    # removed from a target organization or OU. If set to `false`, stack
    # resources are deleted. Specify only if `Enabled` is set to `True`.
    member retain_stacks_on_account_removal : ::Bool, "RetainStacksOnAccountRemoval",
      query: {key: "RetainStacksOnAccountRemoval", kind: :scalar},
      xml_read: {name: "RetainStacksOnAccountRemoval", kind: :read_bool}

    # A list of StackSet ARNs that this StackSet depends on for
    # auto-deployment operations. When auto-deployment is triggered,
    # operations will be sequenced to ensure all dependencies complete
    # successfully before this StackSet's operation begins.
    member depends_on : ::Array(::String), "DependsOn",
      query: {key: "DependsOn", kind: :list},
      xml_read: {name: "DependsOn", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Detailed information concerning an error generated during the setting of
  # configuration data for a CloudFormation extension.
  class BatchDescribeTypeConfigurationsError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The error code.
    member error_code : ::String, "ErrorCode",
      xml_read: {name: "ErrorCode", kind: :read_text}

    # The error message.
    member error_message : ::String, "ErrorMessage",
      xml_read: {name: "ErrorMessage", kind: :read_text}

    # Identifying information for the configuration of a CloudFormation
    # extension.
    member type_configuration_identifier : AWS::CloudFormation::TypeConfigurationIdentifier, "TypeConfigurationIdentifier",
      xml_read: {name: "TypeConfigurationIdentifier", kind: :struct}

    define_shape_methods
  end

  class BatchDescribeTypeConfigurationsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The list of identifiers for the desired extension configurations.
    member type_configuration_identifiers : ::Array(AWS::CloudFormation::TypeConfigurationIdentifier), "TypeConfigurationIdentifiers", required: true,
      query: {key: "TypeConfigurationIdentifiers", kind: :list}

    define_shape_methods
  end

  class BatchDescribeTypeConfigurationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of information concerning any errors generated during the
    # setting of the specified configurations.
    member errors : ::Array(AWS::CloudFormation::BatchDescribeTypeConfigurationsError), "Errors",
      xml_read: {name: "Errors", kind: :list, elem: :struct}

    # A list of any of the specified extension configurations that
    # CloudFormation could not process for any reason.
    member unprocessed_type_configurations : ::Array(AWS::CloudFormation::TypeConfigurationIdentifier), "UnprocessedTypeConfigurations",
      xml_read: {name: "UnprocessedTypeConfigurations", kind: :list, elem: :struct}

    # A list of any of the specified extension configurations from the
    # CloudFormation registry.
    member type_configurations : ::Array(AWS::CloudFormation::TypeConfigurationDetails), "TypeConfigurations",
      xml_read: {name: "TypeConfigurations", kind: :list, elem: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::BeaconStackOperationStatus, BeaconStackOperationStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::BeforeValueFrom, BeforeValueFrom,
    {PreviousDeploymentState, "PREVIOUS_DEPLOYMENT_STATE", ""},
    {ActualState, "ACTUAL_STATE", ""},
  )

  # An error occurred during a CloudFormation registry operation.
  class CFNRegistryException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::CallAs, CallAs,
    {Self, "SELF", ""},
    {DelegatedAdmin, "DELEGATED_ADMIN", ""},
  )

  # The input for the CancelUpdateStack action.
  class CancelUpdateStackRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # **Note:**
    #
    # If you don't pass a parameter to `StackName`, the API returns a
    # response that describes all resources in the account.
    #
    # The IAM policy below can be added to IAM policies when you want to
    # limit resource-level permissions and avoid returning a response when
    # no parameter is sent in the request:
    #
    # `{ "Version": "2012-10-17",		 	 	 "Statement": [{ "Effect": "Deny",
    # "Action": "cloudformation:DescribeStacks", "NotResource":
    # "arn:aws:cloudformation:*:*:stack/*/*" }] }`
    #
    # The name or the unique stack ID that's associated with the stack.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # A unique identifier for this `CancelUpdateStack` request. Specify this
    # token if you plan to retry requests so that CloudFormation knows that
    # you're not attempting to cancel an update on a stack with the same
    # name. You might retry `CancelUpdateStack` requests to ensure that
    # CloudFormation successfully received them.
    member client_request_token : ::String, "ClientRequestToken",
      query: {key: "ClientRequestToken", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::Capability, Capability,
    {CapabilityIam, "CAPABILITY_IAM", ""},
    {CapabilityNamedIam, "CAPABILITY_NAMED_IAM", ""},
    {CapabilityAutoExpand, "CAPABILITY_AUTO_EXPAND", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::Category, Category,
    {Registered, "REGISTERED", ""},
    {Activated, "ACTIVATED", ""},
    {ThirdParty, "THIRD_PARTY", ""},
    {AwsTypes, "AWS_TYPES", ""},
    {AwsManaged, "AWS_MANAGED", ""},
  )

  # The `Change` structure describes the changes CloudFormation will perform
  # if you execute the change set.
  class Change
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The type of entity that CloudFormation changes.
    #
    # - `Resource` This change is for a resource.
    member type_ : (AWS::CloudFormation::ChangeType | ::String), "Type",
      xml_read: {name: "Type", kind: :enum}

    # Is either `null`, if no Hooks invoke for the resource, or contains the
    # number of Hooks that will invoke for the resource.
    member hook_invocation_count : ::Int32, "HookInvocationCount",
      xml_read: {name: "HookInvocationCount", kind: :read_i32}

    # A `ResourceChange` structure that describes the resource and action
    # that CloudFormation will perform.
    member resource_change : AWS::CloudFormation::ResourceChange, "ResourceChange",
      xml_read: {name: "ResourceChange", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ChangeAction, ChangeAction,
    {Add, "Add", ""},
    {Modify, "Modify", ""},
    {Remove, "Remove", ""},
    {Import, "Import", ""},
    {Dynamic, "Dynamic", ""},
    {SyncWithActual, "SyncWithActual", ""},
  )

  # Specifies the resource, the Hook, and the Hook version to be invoked.
  class ChangeSetHook
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The specific point in the provisioning process where the Hook is
    # invoked.
    member invocation_point : (AWS::CloudFormation::HookInvocationPoint | ::String), "InvocationPoint",
      xml_read: {name: "InvocationPoint", kind: :enum}

    # Specify the Hook failure mode for non-compliant resources in the
    # followings ways.
    #
    # - `FAIL` Stops provisioning resources.
    # - `WARN` Allows provisioning to continue with a warning message.
    member failure_mode : (AWS::CloudFormation::HookFailureMode | ::String), "FailureMode",
      xml_read: {name: "FailureMode", kind: :enum}

    # The unique name for your Hook. Specifies a three-part namespace for
    # your Hook, with a recommended pattern of
    # `Organization::Service::Hook`.
    #
    # **Note:**
    #
    # The following organization namespaces are reserved and can't be used
    # in your Hook type names:
    #
    # - `Alexa`
    # - `AMZN`
    # - `Amazon`
    # - `ASK`
    # - `AWS`
    # - `Custom`
    # - `Dev`
    member type_name : ::String, "TypeName",
      xml_read: {name: "TypeName", kind: :read_text}

    # The version ID of the type specified.
    member type_version_id : ::String, "TypeVersionId",
      xml_read: {name: "TypeVersionId", kind: :read_text}

    # The version ID of the type configuration.
    member type_configuration_version_id : ::String, "TypeConfigurationVersionId",
      xml_read: {name: "TypeConfigurationVersionId", kind: :read_text}

    # Specifies details about the target that the Hook will run against.
    member target_details : AWS::CloudFormation::ChangeSetHookTargetDetails, "TargetDetails",
      xml_read: {name: "TargetDetails", kind: :struct}

    define_shape_methods
  end

  # Specifies `RESOURCE` type target details for activated Hooks.
  class ChangeSetHookResourceTargetDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The resource's logical ID, which is defined in the stack's template.
    member logical_resource_id : ::String, "LogicalResourceId",
      xml_read: {name: "LogicalResourceId", kind: :read_text}

    # The type of CloudFormation resource, such as `AWS::S3::Bucket`.
    member resource_type : ::String, "ResourceType",
      xml_read: {name: "ResourceType", kind: :read_text}

    # Specifies the action of the resource.
    member resource_action : (AWS::CloudFormation::ChangeAction | ::String), "ResourceAction",
      xml_read: {name: "ResourceAction", kind: :enum}

    define_shape_methods
  end

  # Specifies target details for an activated Hook.
  class ChangeSetHookTargetDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Hook target type.
    member target_type : (AWS::CloudFormation::HookTargetType | ::String), "TargetType",
      xml_read: {name: "TargetType", kind: :enum}

    # Required if `TargetType` is `RESOURCE`.
    member resource_target_details : AWS::CloudFormation::ChangeSetHookResourceTargetDetails, "ResourceTargetDetails",
      xml_read: {name: "ResourceTargetDetails", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ChangeSetHooksStatus, ChangeSetHooksStatus,
    {Planning, "PLANNING", ""},
    {Planned, "PLANNED", ""},
    {Unavailable, "UNAVAILABLE", ""},
  )

  # The specified change set name or ID doesn't exit. To view valid change
  # sets for a stack, use the `ListChangeSets` operation.
  class ChangeSetNotFoundException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ChangeSetStatus, ChangeSetStatus,
    {CreatePending, "CREATE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteComplete, "DELETE_COMPLETE", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Failed, "FAILED", ""},
  )

  # The `ChangeSetSummary` structure describes a change set, its status, and
  # the stack with which it's associated.
  class ChangeSetSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the stack with which the change set is associated.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # The name of the stack with which the change set is associated.
    member stack_name : ::String, "StackName",
      xml_read: {name: "StackName", kind: :read_text}

    # The ID of the change set.
    member change_set_id : ::String, "ChangeSetId",
      xml_read: {name: "ChangeSetId", kind: :read_text}

    # The name of the change set.
    member change_set_name : ::String, "ChangeSetName",
      xml_read: {name: "ChangeSetName", kind: :read_text}

    # If the change set execution status is `AVAILABLE`, you can execute the
    # change set. If you can't execute the change set, the status indicates
    # why. For example, a change set might be in an `UNAVAILABLE` state
    # because CloudFormation is still creating it or in an `OBSOLETE` state
    # because the stack was already updated.
    member execution_status : (AWS::CloudFormation::ExecutionStatus | ::String), "ExecutionStatus",
      xml_read: {name: "ExecutionStatus", kind: :enum}

    # The state of the change set, such as `CREATE_PENDING`,
    # `CREATE_COMPLETE`, or `FAILED`.
    member status : (AWS::CloudFormation::ChangeSetStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # A description of the change set's status. For example, if your change
    # set is in the `FAILED` state, CloudFormation shows the error message.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # The start time when the change set was created, in UTC.
    member creation_time : ::Time, "CreationTime",
      xml_read: {name: "CreationTime", kind: :read_time}

    # Descriptive information about the change set.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # Specifies the current setting of `IncludeNestedStacks` for the change
    # set.
    member include_nested_stacks : ::Bool, "IncludeNestedStacks",
      xml_read: {name: "IncludeNestedStacks", kind: :read_bool}

    # The parent change set ID.
    member parent_change_set_id : ::String, "ParentChangeSetId",
      xml_read: {name: "ParentChangeSetId", kind: :read_text}

    # The root change set ID.
    member root_change_set_id : ::String, "RootChangeSetId",
      xml_read: {name: "RootChangeSetId", kind: :read_text}

    # Indicates if the change set imports resources that already exist.
    member import_existing_resources : ::Bool, "ImportExistingResources",
      xml_read: {name: "ImportExistingResources", kind: :read_bool}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ChangeSetType, ChangeSetType,
    {Create, "CREATE", ""},
    {Update, "UPDATE", ""},
    {Import, "IMPORT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ChangeSource, ChangeSource,
    {ResourceReference, "ResourceReference", ""},
    {ParameterReference, "ParameterReference", ""},
    {ResourceAttribute, "ResourceAttribute", ""},
    {DirectModification, "DirectModification", ""},
    {Automatic, "Automatic", ""},
    {NoModification, "NoModification", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ChangeType, ChangeType,
    {Resource, "Resource", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ConcurrencyMode, ConcurrencyMode,
    {StrictFailureTolerance, "STRICT_FAILURE_TOLERANCE", ""},
    {SoftFailureTolerance, "SOFT_FAILURE_TOLERANCE", ""},
  )

  # No more than 5 generated templates can be in an `InProgress` or
  # `Pending` status at one time. This error is also returned if a generated
  # template that is in an `InProgress` or `Pending` status is attempted to
  # be updated or deleted.
  class ConcurrentResourcesLimitExceededException < ServiceError
    query_error
  end

  # The input for the ContinueUpdateRollback action.
  class ContinueUpdateRollbackRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or the unique ID of the stack that you want to continue
    # rolling back.
    #
    # **Note:**
    #
    # Don't specify the name of a nested stack (a stack that was created by
    # using the `AWS::CloudFormation::Stack` resource). Instead, use this
    # operation on the parent stack (the stack that contains the
    # `AWS::CloudFormation::Stack` resource).
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # The Amazon Resource Name (ARN) of an IAM role that CloudFormation
    # assumes to roll back the stack. CloudFormation uses the role's
    # credentials to make calls on your behalf. CloudFormation always uses
    # this role for all future operations on the stack. Provided that users
    # have permission to operate on the stack, CloudFormation uses this role
    # even if the users don't have permission to pass it. Ensure that the
    # role grants least permission.
    #
    # If you don't specify a value, CloudFormation uses the role that was
    # previously associated with the stack. If no role is available,
    # CloudFormation uses a temporary session that's generated from your
    # user credentials.
    member role_arn : ::String, "RoleARN",
      query: {key: "RoleARN", kind: :scalar}

    # A list of the logical IDs of the resources that CloudFormation skips
    # during the continue update rollback operation. You can specify only
    # resources that are in the `UPDATE_FAILED` state because a rollback
    # failed. You can't specify resources that are in the `UPDATE_FAILED`
    # state for other reasons, for example, because an update was canceled.
    # To check why a resource update failed, use the DescribeStackResources
    # action, and view the resource status reason.
    #
    # **Important:**
    #
    # Specify this property to skip rolling back resources that
    # CloudFormation can't successfully roll back. We recommend that you
    # [troubleshoot](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/troubleshooting.html#troubleshooting-errors-update-rollback-failed)
    # resources before skipping them. CloudFormation sets the status of the
    # specified resources to `UPDATE_COMPLETE` and continues to roll back
    # the stack. After the rollback is complete, the state of the skipped
    # resources will be inconsistent with the state of the resources in the
    # stack template. Before performing another stack update, you must
    # update the stack or resources to be consistent with each other. If you
    # don't, subsequent stack updates might fail, and the stack will become
    # unrecoverable.
    #
    # Specify the minimum number of resources required to successfully roll
    # back your stack. For example, a failed resource update might cause
    # dependent resources to fail. In this case, it might not be necessary
    # to skip the dependent resources.
    #
    # To skip resources that are part of nested stacks, use the following
    # format: `NestedStackName.ResourceLogicalID`. If you want to specify
    # the logical ID of a stack resource (`Type:
    # AWS::CloudFormation::Stack`) in the `ResourcesToSkip` list, then its
    # corresponding embedded stack must be in one of the following states:
    # `DELETE_IN_PROGRESS`, `DELETE_COMPLETE`, or `DELETE_FAILED`.
    #
    # **Note:**
    #
    # Don't confuse a child stack's name with its corresponding logical ID
    # defined in the parent stack. For an example of a continue update
    # rollback operation with nested stacks, see [Continue rolling back from
    # failed nested stack
    # updates](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-continueupdaterollback.html#nested-stacks).
    member resources_to_skip : ::Array(::String), "ResourcesToSkip",
      query: {key: "ResourcesToSkip", kind: :list}

    # A unique identifier for this `ContinueUpdateRollback` request. Specify
    # this token if you plan to retry requests so that CloudFormation knows
    # that you're not attempting to continue the rollback to a stack with
    # the same name. You might retry `ContinueUpdateRollback` requests to
    # ensure that CloudFormation successfully received them.
    member client_request_token : ::String, "ClientRequestToken",
      query: {key: "ClientRequestToken", kind: :scalar}

    # Specifies whether CloudFormation forces the rollback to continue by
    # skipping resources currently in the `UPDATE_FAILED` state. Use this
    # instead of listing each resource individually in `ResourcesToSkip`.
    # Only resources that entered the `UPDATE_FAILED` state because a
    # rollback failed are skipped. If you don't specify a value, the default
    # is `false` and CloudFormation doesn't skip any resources.
    #
    # `ForceRollback` and `ResourcesToSkip` are mutually exclusive.
    # Specifying both in the same request returns a validation error.
    #
    # **Important:**
    #
    # We recommend that you
    # [troubleshoot](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/troubleshooting.html#troubleshooting-errors-update-rollback-failed)
    # resources before skipping them. CloudFormation sets the status of the
    # skipped resources to `UPDATE_COMPLETE` and continues to roll back the
    # stack, including resources in nested stacks. After the rollback
    # completes, the skipped resources no longer match the resources in the
    # stack template. Before performing another stack update, you must
    # update the stack or resources to be consistent with each other. If you
    # don't, subsequent stack updates might fail, and the stack will become
    # unrecoverable.
    #
    # Drift detection reports skipped resources as `NOT_CHECKED`. For
    # guidance, see [Continue rolling back an
    # update](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-continueupdaterollback.html)
    # in the *CloudFormation User Guide*.
    member force_rollback : ::Bool, "ForceRollback",
      query: {key: "ForceRollback", kind: :scalar}

    define_shape_methods
  end

  # The output for a ContinueUpdateRollback operation.
  class ContinueUpdateRollbackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # The input for the CreateChangeSet action.
  class CreateChangeSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or the unique ID of the stack for which you are creating a
    # change set. CloudFormation generates the change set by comparing this
    # stack's information with the information that you submit, such as a
    # modified template or different parameter input values.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # A structure that contains the body of the revised template, with a
    # minimum length of 1 byte and a maximum length of 51,200 bytes.
    # CloudFormation generates the change set by comparing this template
    # with the template of the stack that you specified.
    #
    # Conditional: You must specify only one of the following parameters:
    # `TemplateBody`, `TemplateURL`, or set the `UsePreviousTemplate` to
    # `true`.
    member template_body : ::String, "TemplateBody",
      query: {key: "TemplateBody", kind: :scalar}

    # The URL of the file that contains the revised template. The URL must
    # point to a template (max size: 1 MB) that's located in an Amazon S3
    # bucket or a Systems Manager document. CloudFormation generates the
    # change set by comparing this template with the stack that you
    # specified. The location for an Amazon S3 bucket must start with
    # `https://`. URLs from S3 static websites are not supported.
    #
    # Conditional: You must specify only one of the following parameters:
    # `TemplateBody`, `TemplateURL`, or set the `UsePreviousTemplate` to
    # `true`.
    member template_url : ::String, "TemplateURL",
      query: {key: "TemplateURL", kind: :scalar}

    # Whether to reuse the template that's associated with the stack to
    # create the change set.
    #
    # When using templates with the `AWS::LanguageExtensions` transform,
    # provide the template instead of using `UsePreviousTemplate` to ensure
    # new parameter values and Systems Manager parameter updates are applied
    # correctly. For more information, see [AWS::LanguageExtensions
    # transform](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/transform-aws-languageextensions.html).
    #
    # Conditional: You must specify only one of the following parameters:
    # `TemplateBody`, `TemplateURL`, or set the `UsePreviousTemplate` to
    # `true`.
    member use_previous_template : ::Bool, "UsePreviousTemplate",
      query: {key: "UsePreviousTemplate", kind: :scalar}

    # A list of `Parameter` structures that specify input parameters for the
    # change set. For more information, see the Parameter data type.
    member parameters : ::Array(AWS::CloudFormation::Parameter), "Parameters",
      query: {key: "Parameters", kind: :list}

    # In some cases, you must explicitly acknowledge that your stack
    # template contains certain capabilities in order for CloudFormation to
    # create the stack.
    #
    # - `CAPABILITY_IAM` and `CAPABILITY_NAMED_IAM` Some stack templates
    #   might include resources that can affect permissions in your Amazon
    #   Web Services account, for example, by creating new IAM users. For
    #   those stacks, you must explicitly acknowledge this by specifying one
    #   of these capabilities. The following IAM resources require you to
    #   specify either the `CAPABILITY_IAM` or `CAPABILITY_NAMED_IAM`
    #   capability. If you have IAM resources, you can specify either
    #   capability.
    # - If you have IAM resources with custom names, you *must* specify
    #   `CAPABILITY_NAMED_IAM`.
    # - If you don't specify either of these capabilities, CloudFormation
    #   returns an `InsufficientCapabilities` error.
    #
    # If your stack template contains these resources, we suggest that you
    # review all permissions associated with them and edit their permissions
    # if necessary.
    #
    # - [AWS::IAM::AccessKey](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-accesskey.html)
    # - [AWS::IAM::Group](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-group.html)
    # - [AWS::IAM::InstanceProfile](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-instanceprofile.html)
    # - [AWS::IAM::ManagedPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-managedpolicy.html)
    # - [AWS::IAM::Policy](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-policy.html)
    # - [AWS::IAM::Role](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-role.html)
    # - [AWS::IAM::User](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-user.html)
    # - [AWS::IAM::UserToGroupAddition](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-usertogroupaddition.html)
    #
    # For more information, see [Acknowledging IAM resources in
    # CloudFormation
    # templates](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities).
    #
    # `CAPABILITY_AUTO_EXPAND`
    #
    # Some template contain macros. Macros perform custom processing on
    # templates; this can include simple actions like find-and-replace
    # operations, all the way to extensive transformations of entire
    # templates. Because of this, users typically create a change set from
    # the processed template, so that they can review the changes resulting
    # from the macros before actually creating the stack. If your stack
    # template contains one or more macros, and you choose to create a stack
    # directly from the processed template, without first reviewing the
    # resulting changes in a change set, you must acknowledge this
    # capability. This includes the
    # [AWS::Include](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-include.html)
    # and
    # [AWS::Serverless](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-serverless.html)
    # transforms, which are macros hosted by CloudFormation.
    #
    # **Note:**
    #
    # This capacity doesn't apply to creating change sets, and specifying it
    # when creating change sets has no effect.
    #
    # If you want to create a stack from a stack template that contains
    # macros *and* nested stacks, you must create or update the stack
    # directly from the template using the CreateStack or UpdateStack
    # action, and specifying this capability.
    #
    # For more information about macros, see [Perform custom processing on
    # CloudFormation templates with template
    # macros](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/template-macros.html).
    #
    # **Note:**
    #
    # Only one of the `Capabilities` and `ResourceType` parameters can be
    # specified.
    member capabilities : ::Array((AWS::CloudFormation::Capability | ::String)), "Capabilities",
      query: {key: "Capabilities", kind: :list}

    # Specifies which resource types you can work with, such as
    # `AWS::EC2::Instance` or `Custom::MyCustomInstance`.
    #
    # If the list of resource types doesn't include a resource type that
    # you're updating, the stack update fails. By default, CloudFormation
    # grants permissions to all resource types. IAM uses this parameter for
    # condition keys in IAM policies for CloudFormation. For more
    # information, see [Control CloudFormation access with Identity and
    # Access
    # Management](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html)
    # in the *CloudFormation User Guide*.
    #
    # **Note:**
    #
    # Only one of the `Capabilities` and `ResourceType` parameters can be
    # specified.
    member resource_types : ::Array(::String), "ResourceTypes",
      query: {key: "ResourceTypes", kind: :list}

    # The Amazon Resource Name (ARN) of an IAM role that CloudFormation
    # assumes when executing the change set. CloudFormation uses the role's
    # credentials to make calls on your behalf. CloudFormation uses this
    # role for all future operations on the stack. Provided that users have
    # permission to operate on the stack, CloudFormation uses this role even
    # if the users don't have permission to pass it. Ensure that the role
    # grants least permission.
    #
    # If you don't specify a value, CloudFormation uses the role that was
    # previously associated with the stack. If no role is available,
    # CloudFormation uses a temporary session that is generated from your
    # user credentials.
    member role_arn : ::String, "RoleARN",
      query: {key: "RoleARN", kind: :scalar}

    # The rollback triggers for CloudFormation to monitor during stack
    # creation and updating operations, and for the specified monitoring
    # period afterwards.
    member rollback_configuration : AWS::CloudFormation::RollbackConfiguration, "RollbackConfiguration",
      query: {key: "RollbackConfiguration", kind: :nested}

    # The Amazon Resource Names (ARNs) of Amazon SNS topics that
    # CloudFormation associates with the stack. To remove all associated
    # notification topics, specify an empty list.
    member notification_ar_ns : ::Array(::String), "NotificationARNs",
      query: {key: "NotificationARNs", kind: :list}

    # Key-value pairs to associate with this stack. CloudFormation also
    # propagates these tags to resources in the stack. You can specify a
    # maximum of 50 tags.
    member tags : ::Array(AWS::CloudFormation::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # **Required.**
    # The name of the change set. The name must be unique among all change
    # sets that are associated with the specified stack.
    #
    # A change set name can contain only alphanumeric, case sensitive
    # characters, and hyphens. It must start with an alphabetical character
    # and can't exceed 128 characters.
    member change_set_name : ::String, "ChangeSetName", required: true,
      query: {key: "ChangeSetName", kind: :scalar}

    # A unique identifier for this `CreateChangeSet` request. Specify this
    # token if you plan to retry requests so that CloudFormation knows that
    # you're not attempting to create another change set with the same name.
    # You might retry `CreateChangeSet` requests to ensure that
    # CloudFormation successfully received them.
    member client_token : ::String, "ClientToken",
      query: {key: "ClientToken", kind: :scalar}

    # A description to help you identify this change set.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # The type of change set operation. To create a change set for a new
    # stack, specify `CREATE`. To create a change set for an existing stack,
    # specify `UPDATE`. To create a change set for an import operation,
    # specify `IMPORT`.
    #
    # If you create a change set for a new stack, CloudFormation creates a
    # stack with a unique stack ID, but no template or resources. The stack
    # will be in the `REVIEW_IN_PROGRESS` state until you execute the change
    # set.
    #
    # By default, CloudFormation specifies `UPDATE`. You can't use the
    # `UPDATE` type to create a change set for a new stack or the `CREATE`
    # type to create a change set for an existing stack.
    member change_set_type : (AWS::CloudFormation::ChangeSetType | ::String), "ChangeSetType",
      query: {key: "ChangeSetType", kind: :scalar}

    # The resources to import into your stack.
    member resources_to_import : ::Array(AWS::CloudFormation::ResourceToImport), "ResourcesToImport",
      query: {key: "ResourcesToImport", kind: :list}

    # Creates a change set for the all nested stacks specified in the
    # template. The default behavior of this action is set to `False`. To
    # include nested sets in a change set, specify `True`.
    member include_nested_stacks : ::Bool, "IncludeNestedStacks",
      query: {key: "IncludeNestedStacks", kind: :scalar}

    # Determines what action will be taken if stack creation fails. If this
    # parameter is specified, the `DisableRollback` parameter to the
    # [ExecuteChangeSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html)
    # API operation must not be specified. This must be one of these values:
    #
    # - `DELETE` – Deletes the stack if the stack creation fails. This is
    #   only valid when the `ChangeSetType` parameter is set to `CREATE`. If
    #   the deletion of the stack fails, the status of the stack is
    #   `DELETE_FAILED`.
    # - `DO_NOTHING` – If the stack creation fails, do nothing. This is
    #   equivalent to specifying `true` for the `DisableRollback` parameter
    #   to the
    #   [ExecuteChangeSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html)
    #   API operation.
    # - `ROLLBACK` – If the stack creation fails, roll back the stack.
    #   This is equivalent to specifying `false` for the `DisableRollback`
    #   parameter to the
    #   [ExecuteChangeSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html)
    #   API operation.
    #
    # For nested stacks, when the `OnStackFailure` parameter is set to
    # `DELETE` for the change set for the parent stack, any failure in a
    # child stack will cause the parent stack creation to fail and all
    # stacks to be deleted.
    member on_stack_failure : (AWS::CloudFormation::OnStackFailure | ::String), "OnStackFailure",
      query: {key: "OnStackFailure", kind: :scalar}

    # Indicates if the change set auto-imports resources that already exist.
    # For more information, see [Import Amazon Web Services resources into a
    # CloudFormation stack
    # automatically](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/import-resources-automatically.html)
    # in the *CloudFormation User Guide*.
    #
    # **Note:**
    #
    # This parameter can only import resources that have custom names in
    # templates. For more information, see [name
    # type](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-properties-name.html)
    # in the *CloudFormation User Guide*. To import resources that do not
    # accept custom names, such as EC2 instances, use the
    # `ResourcesToImport` parameter instead.
    member import_existing_resources : ::Bool, "ImportExistingResources",
      query: {key: "ImportExistingResources", kind: :scalar}

    # Determines how CloudFormation handles configuration drift during
    # deployment.
    #
    # - `REVERT_DRIFT` – Creates a drift-aware change set that brings
    #   actual resource states in line with template definitions. Provides a
    #   three-way comparison between actual state, previous deployment
    #   state, and desired state.
    #
    # For more information, see [Using drift-aware change
    # sets](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/drift-aware-change-sets.html)
    # in the *CloudFormation User Guide*.
    member deployment_mode : (AWS::CloudFormation::DeploymentMode | ::String), "DeploymentMode",
      query: {key: "DeploymentMode", kind: :scalar}

    # The deployment configuration for this stack operation, including the
    # deployment mode.
    member deployment_config : AWS::CloudFormation::DeploymentConfig, "DeploymentConfig",
      query: {key: "DeploymentConfig", kind: :nested}

    # Set to `true` to disable pre-deployment validations in changeset or
    # stack operations.
    #
    # Default: `false`
    member disable_validation : ::Bool, "DisableValidation",
      query: {key: "DisableValidation", kind: :scalar}

    define_shape_methods
  end

  # The output for the CreateChangeSet action.
  class CreateChangeSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the change set.
    member id : ::String, "Id",
      xml_read: {name: "Id", kind: :read_text}

    # The unique ID of the stack.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    define_shape_methods
  end

  class CreateGeneratedTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # An optional list of resources to be included in the generated
    # template.
    #
    # If no resources are specified,the template will be created without any
    # resources. Resources can be added to the template using the
    # `UpdateGeneratedTemplate` API action.
    member resources : ::Array(AWS::CloudFormation::ResourceDefinition), "Resources",
      query: {key: "Resources", kind: :list}

    # **Required.**
    # The name assigned to the generated template.
    member generated_template_name : ::String, "GeneratedTemplateName", required: true,
      query: {key: "GeneratedTemplateName", kind: :scalar}

    # An optional name or ARN of a stack to use as the base stack for the
    # generated template.
    member stack_name : ::String, "StackName",
      query: {key: "StackName", kind: :scalar}

    # The configuration details of the generated template, including the
    # `DeletionPolicy` and `UpdateReplacePolicy`.
    member template_configuration : AWS::CloudFormation::TemplateConfiguration, "TemplateConfiguration",
      query: {key: "TemplateConfiguration", kind: :nested}

    define_shape_methods
  end

  class CreateGeneratedTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the generated template.
    member generated_template_id : ::String, "GeneratedTemplateId",
      xml_read: {name: "GeneratedTemplateId", kind: :read_text}

    define_shape_methods
  end

  # The input for CreateStack action.
  class CreateStackRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name that's associated with the stack. The name must be unique in
    # the Region in which you are creating the stack.
    #
    # **Note:**
    #
    # A stack name can contain only alphanumeric characters (case sensitive)
    # and hyphens. It must start with an alphabetical character and can't be
    # longer than 128 characters.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # Structure that contains the template body with a minimum length of 1
    # byte and a maximum length of 51,200 bytes.
    #
    # Conditional: You must specify either `TemplateBody` or `TemplateURL`,
    # but not both.
    member template_body : ::String, "TemplateBody",
      query: {key: "TemplateBody", kind: :scalar}

    # The URL of a file that contains the template body. The URL must point
    # to a template (max size: 1 MB) that's located in an Amazon S3 bucket
    # or a Systems Manager document. The location for an Amazon S3 bucket
    # must start with `https://`. URLs from S3 static websites are not
    # supported.
    #
    # Conditional: You must specify either the `TemplateBody` or the
    # `TemplateURL` parameter, but not both.
    member template_url : ::String, "TemplateURL",
      query: {key: "TemplateURL", kind: :scalar}

    # A list of `Parameter` structures that specify input parameters for the
    # stack. For more information, see the
    # [Parameter](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_Parameter.html)
    # data type.
    member parameters : ::Array(AWS::CloudFormation::Parameter), "Parameters",
      query: {key: "Parameters", kind: :list}

    # Set to `true` to disable rollback of the stack if stack creation
    # failed. You can specify either `DisableRollback` or `OnFailure`, but
    # not both.
    #
    # Default: `false`
    member disable_rollback : ::Bool, "DisableRollback",
      query: {key: "DisableRollback", kind: :scalar}

    # The rollback triggers for CloudFormation to monitor during stack
    # creation and updating operations, and for the specified monitoring
    # period afterwards.
    member rollback_configuration : AWS::CloudFormation::RollbackConfiguration, "RollbackConfiguration",
      query: {key: "RollbackConfiguration", kind: :nested}

    # The amount of time that can pass before the stack status becomes
    # `CREATE_FAILED`; if `DisableRollback` is not set or is set to `false`,
    # the stack will be rolled back.
    member timeout_in_minutes : ::Int32, "TimeoutInMinutes",
      query: {key: "TimeoutInMinutes", kind: :scalar}

    # The Amazon SNS topic ARNs to publish stack related events. You can
    # find your Amazon SNS topic ARNs using the Amazon SNS console or your
    # Command Line Interface (CLI).
    member notification_ar_ns : ::Array(::String), "NotificationARNs",
      query: {key: "NotificationARNs", kind: :list}

    # In some cases, you must explicitly acknowledge that your stack
    # template contains certain capabilities in order for CloudFormation to
    # create the stack.
    #
    # - `CAPABILITY_IAM` and `CAPABILITY_NAMED_IAM` Some stack templates
    #   might include resources that can affect permissions in your Amazon
    #   Web Services account; for example, by creating new IAM users. For
    #   those stacks, you must explicitly acknowledge this by specifying one
    #   of these capabilities. The following IAM resources require you to
    #   specify either the `CAPABILITY_IAM` or `CAPABILITY_NAMED_IAM`
    #   capability. If you have IAM resources, you can specify either
    #   capability.
    # - If you have IAM resources with custom names, you *must* specify
    #   `CAPABILITY_NAMED_IAM`.
    # - If you don't specify either of these capabilities, CloudFormation
    #   returns an `InsufficientCapabilities` error.
    #
    # If your stack template contains these resources, we recommend that you
    # review all permissions associated with them and edit their permissions
    # if necessary.
    #
    # - [AWS::IAM::AccessKey](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-accesskey.html)
    # - [AWS::IAM::Group](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-group.html)
    # - [AWS::IAM::InstanceProfile](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-instanceprofile.html)
    # - [AWS::IAM::ManagedPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-managedpolicy.html)
    # - [AWS::IAM::Policy](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-policy.html)
    # - [AWS::IAM::Role](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-role.html)
    # - [AWS::IAM::User](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-user.html)
    # - [AWS::IAM::UserToGroupAddition](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-usertogroupaddition.html)
    #
    # For more information, see [Acknowledging IAM resources in
    # CloudFormation
    # templates](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities).
    #
    # `CAPABILITY_AUTO_EXPAND`
    #
    # Some template contain macros. Macros perform custom processing on
    # templates; this can include simple actions like find-and-replace
    # operations, all the way to extensive transformations of entire
    # templates. Because of this, users typically create a change set from
    # the processed template, so that they can review the changes resulting
    # from the macros before actually creating the stack. If your stack
    # template contains one or more macros, and you choose to create a stack
    # directly from the processed template, without first reviewing the
    # resulting changes in a change set, you must acknowledge this
    # capability. This includes the
    # [AWS::Include](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-include.html)
    # and
    # [AWS::Serverless](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-serverless.html)
    # transforms, which are macros hosted by CloudFormation.
    #
    # If you want to create a stack from a stack template that contains
    # macros *and* nested stacks, you must create the stack directly from
    # the template using this capability.
    #
    # **Important:**
    #
    # You should only create stacks directly from a stack template that
    # contains macros if you know what processing the macro performs.
    #
    # Each macro relies on an underlying Lambda service function for
    # processing stack templates. Be aware that the Lambda function owner
    # can update the function operation without CloudFormation being
    # notified.
    #
    # For more information, see [Perform custom processing on CloudFormation
    # templates with template
    # macros](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/template-macros.html).
    #
    # **Note:**
    #
    # Only one of the `Capabilities` and `ResourceType` parameters can be
    # specified.
    member capabilities : ::Array((AWS::CloudFormation::Capability | ::String)), "Capabilities",
      query: {key: "Capabilities", kind: :list}

    # Specifies which resource types you can work with, such as
    # `AWS::EC2::Instance` or `Custom::MyCustomInstance`.
    #
    # If the list of resource types doesn't include a resource that you're
    # creating, the stack creation fails. By default, CloudFormation grants
    # permissions to all resource types. IAM uses this parameter for
    # CloudFormation-specific condition keys in IAM policies. For more
    # information, see [Control CloudFormation access with Identity and
    # Access
    # Management](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html).
    #
    # **Note:**
    #
    # Only one of the `Capabilities` and `ResourceType` parameters can be
    # specified.
    member resource_types : ::Array(::String), "ResourceTypes",
      query: {key: "ResourceTypes", kind: :list}

    # The Amazon Resource Name (ARN) of an IAM role that CloudFormation
    # assumes to create the stack. CloudFormation uses the role's
    # credentials to make calls on your behalf. CloudFormation always uses
    # this role for all future operations on the stack. Provided that users
    # have permission to operate on the stack, CloudFormation uses this role
    # even if the users don't have permission to pass it. Ensure that the
    # role grants least privilege.
    #
    # If you don't specify a value, CloudFormation uses the role that was
    # previously associated with the stack. If no role is available,
    # CloudFormation uses a temporary session that's generated from your
    # user credentials.
    member role_arn : ::String, "RoleARN",
      query: {key: "RoleARN", kind: :scalar}

    # Determines what action will be taken if stack creation fails. This
    # must be one of: `DO_NOTHING`, `ROLLBACK`, or `DELETE`. You can specify
    # either `OnFailure` or `DisableRollback`, but not both.
    #
    # **Note:**
    #
    # Although the default setting is `ROLLBACK`, there is one exception.
    # This exception occurs when a StackSet attempts to deploy a stack
    # instance and the stack instance fails to create successfully. In this
    # case, the `CreateStack` call overrides the default setting and sets
    # the value of `OnFailure` to `DELETE`.
    #
    # Default: `ROLLBACK`
    member on_failure : (AWS::CloudFormation::OnFailure | ::String), "OnFailure",
      query: {key: "OnFailure", kind: :scalar}

    # Structure that contains the stack policy body. For more information,
    # see [Prevent updates to stack
    # resources](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/protect-stack-resources.html)
    # in the *CloudFormation User Guide*. You can specify either the
    # `StackPolicyBody` or the `StackPolicyURL` parameter, but not both.
    member stack_policy_body : ::String, "StackPolicyBody",
      query: {key: "StackPolicyBody", kind: :scalar}

    # Location of a file that contains the stack policy. The URL must point
    # to a policy (maximum size: 16 KB) located in an S3 bucket in the same
    # Region as the stack. The location for an Amazon S3 bucket must start
    # with `https://`. URLs from S3 static websites are not supported.
    #
    # You can specify either the `StackPolicyBody` or the `StackPolicyURL`
    # parameter, but not both.
    member stack_policy_url : ::String, "StackPolicyURL",
      query: {key: "StackPolicyURL", kind: :scalar}

    # Key-value pairs to associate with this stack. CloudFormation also
    # propagates these tags to the resources created in the stack. A maximum
    # number of 50 tags can be specified.
    member tags : ::Array(AWS::CloudFormation::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # A unique identifier for this `CreateStack` request. Specify this token
    # if you plan to retry requests so that CloudFormation knows that you're
    # not attempting to create a stack with the same name. You might retry
    # `CreateStack` requests to ensure that CloudFormation successfully
    # received them.
    #
    # All events initiated by a given stack operation are assigned the same
    # client request token, which you can use to track operations. For
    # example, if you execute a `CreateStack` operation with the token
    # `token1`, then all the `StackEvents` generated by that operation will
    # have `ClientRequestToken` set as `token1`.
    #
    # In the console, stack operations display the client request token on
    # the Events tab. Stack operations that are initiated from the console
    # use the token format *Console-StackOperation-ID*, which helps you
    # easily identify the stack operation . For example, if you create a
    # stack using the console, each stack event would be assigned the same
    # token in the following format:
    # `Console-CreateStack-7f59c3cf-00d2-40c7-b2ff-e75db0987002`.
    member client_request_token : ::String, "ClientRequestToken",
      query: {key: "ClientRequestToken", kind: :scalar}

    # Whether to enable termination protection on the specified stack. If a
    # user attempts to delete a stack with termination protection enabled,
    # the operation fails and the stack remains unchanged. For more
    # information, see [Protect CloudFormation stacks from being
    # deleted](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-protect-stacks.html)
    # in the *CloudFormation User Guide*. Termination protection is
    # deactivated on stacks by default.
    #
    # For [nested
    # stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html),
    # termination protection is set on the root stack and can't be changed
    # directly on the nested stack.
    member enable_termination_protection : ::Bool, "EnableTerminationProtection",
      query: {key: "EnableTerminationProtection", kind: :scalar}

    # When set to `true`, newly created resources are deleted when the
    # operation rolls back. This includes newly created resources marked
    # with a deletion policy of `Retain`.
    #
    # Default: `false`
    member retain_except_on_create : ::Bool, "RetainExceptOnCreate",
      query: {key: "RetainExceptOnCreate", kind: :scalar}

    # The deployment configuration for this stack operation, including the
    # deployment mode.
    member deployment_config : AWS::CloudFormation::DeploymentConfig, "DeploymentConfig",
      query: {key: "DeploymentConfig", kind: :nested}

    # Set to `true` to disable pre-deployment validations in changeset or
    # stack operations.
    #
    # Default: `false`
    member disable_validation : ::Bool, "DisableValidation",
      query: {key: "DisableValidation", kind: :scalar}

    define_shape_methods
  end

  class CreateStackInstancesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet that you want to create stack
    # instances from.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # [Self-managed permissions] The account IDs of one or more Amazon Web
    # Services accounts that you want to create stack instances in the
    # specified Region(s) for.
    #
    # You can specify `Accounts` or `DeploymentTargets`, but not both.
    member accounts : ::Array(::String), "Accounts",
      query: {key: "Accounts", kind: :list}

    # [Service-managed permissions] The Organizations accounts in which to
    # create stack instances in the specified Amazon Web Services Regions.
    #
    # You can specify `Accounts` or `DeploymentTargets`, but not both.
    member deployment_targets : AWS::CloudFormation::DeploymentTargets, "DeploymentTargets",
      query: {key: "DeploymentTargets", kind: :nested}

    # **Required.**
    # The names of one or more Amazon Web Services Regions where you want to
    # create stack instances using the specified Amazon Web Services
    # accounts.
    member regions : ::Array(::String), "Regions", required: true,
      query: {key: "Regions", kind: :list}

    # A list of StackSet parameters whose values you want to override in the
    # selected stack instances.
    #
    # Any overridden parameter values will be applied to all stack instances
    # in the specified accounts and Amazon Web Services Regions. When
    # specifying parameters and their values, be aware of how CloudFormation
    # sets parameter values during stack instance operations:
    #
    # - To override the current value for a parameter, include the parameter
    #   and specify its value.
    # - To leave an overridden parameter set to its present value, include
    #   the parameter and specify `UsePreviousValue` as `true`. (You can't
    #   specify both a value and set `UsePreviousValue` to `true`.)
    # - To set an overridden parameter back to the value specified in the
    #   StackSet, specify a parameter list but don't include the parameter
    #   in the list.
    # - To leave all parameters set to their present values, don't specify
    #   this property at all.
    #
    # During StackSet updates, any parameter values overridden for a stack
    # instance aren't updated, but retain their overridden value.
    #
    # You can only override the parameter *values* that are specified in the
    # StackSet; to add or delete a parameter itself, use
    # [UpdateStackSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_UpdateStackSet.html)
    # to update the StackSet template.
    member parameter_overrides : ::Array(AWS::CloudFormation::Parameter), "ParameterOverrides",
      query: {key: "ParameterOverrides", kind: :list}

    # Preferences for how CloudFormation performs this StackSet operation.
    member operation_preferences : AWS::CloudFormation::StackSetOperationPreferences, "OperationPreferences",
      query: {key: "OperationPreferences", kind: :nested}

    # The unique identifier for this StackSet operation.
    #
    # The operation ID also functions as an idempotency token, to ensure
    # that CloudFormation performs the StackSet operation only once, even if
    # you retry the request multiple times. You might retry StackSet
    # operation requests to ensure that CloudFormation successfully received
    # them.
    #
    # If you don't specify an operation ID, the SDK generates one
    # automatically.
    #
    # Repeating this StackSet operation with a new operation ID retries all
    # stack instances whose status is `OUTDATED`.
    member operation_id : ::String, "OperationId",
      query: {key: "OperationId", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @operation_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateStackInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier for this StackSet operation.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    define_shape_methods
  end

  # The output for a CreateStack action.
  class CreateStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Unique identifier of the stack.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # A unique identifier for this stack operation that can be used to track
    # the operation's progress and events.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    define_shape_methods
  end

  class CreateStackRefactorRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A description to help you identify the stack refactor.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # Determines if a new stack is created with the refactor.
    member enable_stack_creation : ::Bool, "EnableStackCreation",
      query: {key: "EnableStackCreation", kind: :scalar}

    # The mappings for the stack resource `Source` and stack resource
    # `Destination`.
    member resource_mappings : ::Array(AWS::CloudFormation::ResourceMapping), "ResourceMappings",
      query: {key: "ResourceMappings", kind: :list}

    # **Required.**
    # The stacks being refactored.
    member stack_definitions : ::Array(AWS::CloudFormation::StackDefinition), "StackDefinitions", required: true,
      query: {key: "StackDefinitions", kind: :list}

    define_shape_methods
  end

  class CreateStackRefactorResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The ID associated with the stack refactor created from the
    # CreateStackRefactor action.
    member stack_refactor_id : ::String, "StackRefactorId", required: true,
      xml_read: {name: "StackRefactorId", kind: :read_text}

    define_shape_methods
  end

  class CreateStackSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name to associate with the StackSet. The name must be unique in
    # the Region where you create your StackSet.
    #
    # **Note:**
    #
    # A stack name can contain only alphanumeric characters (case-sensitive)
    # and hyphens. It must start with an alphabetic character and can't be
    # longer than 128 characters.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # A description of the StackSet. You can use the description to identify
    # the StackSet's purpose or other important information.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # The structure that contains the template body, with a minimum length
    # of 1 byte and a maximum length of 51,200 bytes.
    #
    # Conditional: You must specify either the `TemplateBody` or the
    # `TemplateURL` parameter, but not both.
    member template_body : ::String, "TemplateBody",
      query: {key: "TemplateBody", kind: :scalar}

    # The URL of a file that contains the template body. The URL must point
    # to a template (maximum size: 1 MB) that's located in an Amazon S3
    # bucket or a Systems Manager document. The location for an Amazon S3
    # bucket must start with `https://`. S3 static website URLs are not
    # supported.
    #
    # Conditional: You must specify either the `TemplateBody` or the
    # `TemplateURL` parameter, but not both.
    member template_url : ::String, "TemplateURL",
      query: {key: "TemplateURL", kind: :scalar}

    # The stack ID you are importing into a new StackSet. Specify the Amazon
    # Resource Name (ARN) of the stack.
    member stack_id : ::String, "StackId",
      query: {key: "StackId", kind: :scalar}

    # The input parameters for the StackSet template.
    member parameters : ::Array(AWS::CloudFormation::Parameter), "Parameters",
      query: {key: "Parameters", kind: :list}

    # In some cases, you must explicitly acknowledge that your StackSet
    # template contains certain capabilities in order for CloudFormation to
    # create the StackSet and related stack instances.
    #
    # - `CAPABILITY_IAM` and `CAPABILITY_NAMED_IAM` Some stack templates
    #   might include resources that can affect permissions in your Amazon
    #   Web Services account; for example, by creating new IAM users. For
    #   those StackSets, you must explicitly acknowledge this by specifying
    #   one of these capabilities. The following IAM resources require you
    #   to specify either the `CAPABILITY_IAM` or `CAPABILITY_NAMED_IAM`
    #   capability. If you have IAM resources, you can specify either
    #   capability.
    # - If you have IAM resources with custom names, you *must* specify
    #   `CAPABILITY_NAMED_IAM`.
    # - If you don't specify either of these capabilities, CloudFormation
    #   returns an `InsufficientCapabilities` error.
    #
    # If your stack template contains these resources, we recommend that you
    # review all permissions associated with them and edit their permissions
    # if necessary.
    #
    # - [AWS::IAM::AccessKey](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-accesskey.html)
    # - [AWS::IAM::Group](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-group.html)
    # - [AWS::IAM::InstanceProfile](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-instanceprofile.html)
    # - [AWS::IAM::Policy](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-policy.html)
    # - [AWS::IAM::Role](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-role.html)
    # - [AWS::IAM::User](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-user.html)
    # - [AWS::IAM::UserToGroupAddition](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-usertogroupaddition.html)
    #
    # For more information, see [Acknowledging IAM resources in
    # CloudFormation
    # templates](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities).
    #
    # `CAPABILITY_AUTO_EXPAND`
    #
    # Some templates reference macros. If your StackSet template references
    # one or more macros, you must create the StackSet directly from the
    # processed template, without first reviewing the resulting changes in a
    # change set. To create the StackSet directly, you must acknowledge this
    # capability. For more information, see [Perform custom processing on
    # CloudFormation templates with template
    # macros](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/template-macros.html).
    #
    # **Important:**
    #
    # With service-managed permissions, CloudFormation can process macros,
    # nested stacks, and transforms in your StackSet template only when you
    # provide a custom execution role template. (Macros include the
    # [AWS::Include](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-include.html)
    # and
    # [AWS::Serverless](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-serverless.html)
    # transforms, which are macros hosted by CloudFormation.) The default
    # service-managed execution role can't provision them: if you reference
    # a macro in your template, the StackSet operation fails even when you
    # specify this capability.
    #
    # To use macros, nested stacks, or transforms with service-managed
    # permissions, specify a custom execution role template in
    # `ExecutionRoleTemplateBody` or `ExecutionRoleTemplateUrl`, and specify
    # both `CAPABILITY_NAMED_IAM` and `CAPABILITY_AUTO_EXPAND`.
    member capabilities : ::Array((AWS::CloudFormation::Capability | ::String)), "Capabilities",
      query: {key: "Capabilities", kind: :list}

    # The key-value pairs to associate with this StackSet and the stacks
    # created from it. CloudFormation also propagates these tags to
    # supported resources that are created in the stacks. A maximum number
    # of 50 tags can be specified.
    #
    # If you specify tags as part of a `CreateStackSet` action,
    # CloudFormation checks to see if you have the required IAM permission
    # to tag resources. If you don't, the entire `CreateStackSet` action
    # fails with an `access denied` error, and the StackSet is not created.
    member tags : ::Array(AWS::CloudFormation::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # The Amazon Resource Name (ARN) of the IAM role to use to create this
    # StackSet.
    #
    # Specify an IAM role only if you are using customized administrator
    # roles to control which users or groups can manage specific StackSets
    # within the same administrator account. For more information, see
    # [Grant self-managed
    # permissions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html)
    # in the *CloudFormation User Guide*.
    #
    # Valid only if the permissions model is `SELF_MANAGED`.
    member administration_role_arn : ::String, "AdministrationRoleARN",
      query: {key: "AdministrationRoleARN", kind: :scalar}

    # The name of the IAM execution role that CloudFormation uses for
    # StackSet operations in your target accounts.
    #
    # [Self-managed permissions] If you do not specify an execution role,
    # CloudFormation uses the `AWSCloudFormationStackSetExecutionRole` role
    # for the StackSet operation. Specify an IAM role only if you are using
    # customized execution roles to control which stack resources users and
    # groups can include in their StackSets.
    #
    # [Service-managed permissions] Set this name when you use custom
    # execution roles. The role that your custom execution role template
    # provisions in your target accounts must have this same name, and the
    # name must begin with `stacksets-exec-custom-`.
    member execution_role_name : ::String, "ExecutionRoleName",
      query: {key: "ExecutionRoleName", kind: :scalar}

    # Describes how the IAM roles required for StackSet operations are
    # created. By default, `SELF-MANAGED` is specified.
    #
    # - With `self-managed` permissions, you must create the administrator
    #   and execution roles required to deploy to target accounts. For more
    #   information, see [Grant self-managed
    #   permissions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html).
    # - With `service-managed` permissions, StackSets automatically creates
    #   the IAM roles required to deploy to accounts managed by
    #   Organizations. For more information, see [Activate trusted access
    #   for StackSets with
    #   Organizations](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-activate-trusted-access.html).
    member permission_model : (AWS::CloudFormation::PermissionModels | ::String), "PermissionModel",
      query: {key: "PermissionModel", kind: :scalar}

    # Describes whether StackSets automatically deploys to Organizations
    # accounts that are added to the target organization or organizational
    # unit (OU). For more information, see [Enable or disable automatic
    # deployments for StackSets in
    # Organizations](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-manage-auto-deployment.html)
    # in the *CloudFormation User Guide*.
    #
    # Required if the permissions model is `SERVICE_MANAGED`. (Not used with
    # self-managed permissions.)
    member auto_deployment : AWS::CloudFormation::AutoDeployment, "AutoDeployment",
      query: {key: "AutoDeployment", kind: :nested}

    # Specifies whether you are acting as an account administrator in the
    # organization's management account or as a delegated administrator in a
    # member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - To create a StackSet with service-managed permissions while signed
    #   in to the management account, specify `SELF`.
    # - To create a StackSet with service-managed permissions while signed
    #   in to a delegated administrator account, specify `DELEGATED_ADMIN`.
    #   Your Amazon Web Services account must be registered as a delegated
    #   admin in the management account. For more information, see [Register
    #   a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    #
    # StackSets with service-managed permissions are created in the
    # management account, including StackSets that are created by delegated
    # administrators.
    #
    # Valid only if the permissions model is `SERVICE_MANAGED`.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    # A unique identifier for this `CreateStackSet` request. Specify this
    # token if you plan to retry requests so that CloudFormation knows that
    # you're not attempting to create another StackSet with the same name.
    # You might retry `CreateStackSet` requests to ensure that
    # CloudFormation successfully received them.
    #
    # If you don't specify an operation ID, the SDK generates one
    # automatically.
    member client_request_token : ::String, "ClientRequestToken",
      query: {key: "ClientRequestToken", kind: :scalar}

    # Describes whether CloudFormation performs non-conflicting operations
    # concurrently and queues conflicting operations.
    member managed_execution : AWS::CloudFormation::ManagedExecution, "ManagedExecution",
      query: {key: "ManagedExecution", kind: :nested}

    # The body of the template that creates a custom execution role in
    # target accounts. This parameter applies only when the permissions
    # model is `SERVICE_MANAGED`.
    #
    # Conditional: Specify either `ExecutionRoleTemplateBody` or
    # `ExecutionRoleTemplateUrl`, but not both. If you don't specify either,
    # CloudFormation uses the default service-managed execution role in
    # target accounts.
    member execution_role_template_body : ::String, "ExecutionRoleTemplateBody",
      query: {key: "ExecutionRoleTemplateBody", kind: :scalar}

    # The URL of an Amazon S3 object that contains the template that creates
    # a custom execution role in target accounts. This parameter applies
    # only when the permissions model is `SERVICE_MANAGED`.
    #
    # Conditional: Specify either `ExecutionRoleTemplateBody` or
    # `ExecutionRoleTemplateUrl`, but not both. If you don't specify either,
    # CloudFormation uses the default service-managed execution role in
    # target accounts.
    member execution_role_template_url : ::String, "ExecutionRoleTemplateUrl",
      query: {key: "ExecutionRoleTemplateUrl", kind: :scalar}

    # The name of the Amazon S3 bucket that stores the execution role stack
    # template body. CloudFormation uses this bucket only when you specify a
    # custom execution role template.
    member stack_set_output_bucket : ::String, "StackSetOutputBucket",
      query: {key: "StackSetOutputBucket", kind: :scalar}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateStackSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the StackSet that you're creating.
    member stack_set_id : ::String, "StackSetId",
      xml_read: {name: "StackSetId", kind: :read_text}

    define_shape_methods
  end

  # The specified resource exists, but has been changed.
  class CreatedButModifiedException < ServiceError
    query_error
  end

  class DeactivateOrganizationsAccessRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class DeactivateOrganizationsAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeactivateTypeRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The type name of the extension in this account and Region. If you
    # specified a type name alias when enabling the extension, use the type
    # name alias.
    #
    # Conditional: You must specify either `Arn`, or `TypeName` and `Type`.
    member type_name : ::String, "TypeName",
      query: {key: "TypeName", kind: :scalar}

    # The extension type.
    #
    # Conditional: You must specify either `Arn`, or `TypeName` and `Type`.
    member type_ : (AWS::CloudFormation::ThirdPartyType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # The Amazon Resource Name (ARN) for the extension in this account and
    # Region.
    #
    # Conditional: You must specify either `Arn`, or `TypeName` and `Type`.
    member arn : ::String, "Arn",
      query: {key: "Arn", kind: :scalar}

    define_shape_methods
  end

  class DeactivateTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # The input for the DeleteChangeSet action.
  class DeleteChangeSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the change set that you want
    # to delete.
    member change_set_name : ::String, "ChangeSetName", required: true,
      query: {key: "ChangeSetName", kind: :scalar}

    # If you specified the name of a change set to delete, specify the stack
    # name or Amazon Resource Name (ARN) that's associated with it.
    member stack_name : ::String, "StackName",
      query: {key: "StackName", kind: :scalar}

    define_shape_methods
  end

  # The output for the DeleteChangeSet action.
  class DeleteChangeSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeleteGeneratedTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or Amazon Resource Name (ARN) of a generated template.
    member generated_template_name : ::String, "GeneratedTemplateName", required: true,
      query: {key: "GeneratedTemplateName", kind: :scalar}

    define_shape_methods
  end

  # The input for DeleteStack action.
  class DeleteStackRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or the unique stack ID that's associated with the stack.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # For stacks in the `DELETE_FAILED` state, a list of resource logical
    # IDs that are associated with the resources you want to retain. During
    # deletion, CloudFormation deletes the stack but doesn't delete the
    # retained resources.
    #
    # Retaining resources is useful when you can't delete a resource, such
    # as a non-empty S3 bucket, but you want to delete the stack.
    member retain_resources : ::Array(::String), "RetainResources",
      query: {key: "RetainResources", kind: :list}

    # The Amazon Resource Name (ARN) of an IAM role that CloudFormation
    # assumes to delete the stack. CloudFormation uses the role's
    # credentials to make calls on your behalf.
    #
    # If you don't specify a value, CloudFormation uses the role that was
    # previously associated with the stack. If no role is available,
    # CloudFormation uses a temporary session that's generated from your
    # user credentials.
    member role_arn : ::String, "RoleARN",
      query: {key: "RoleARN", kind: :scalar}

    # A unique identifier for this `DeleteStack` request. Specify this token
    # if you plan to retry requests so that CloudFormation knows that you're
    # not attempting to delete a stack with the same name. You might retry
    # `DeleteStack` requests to ensure that CloudFormation successfully
    # received them.
    #
    # All events initiated by a given stack operation are assigned the same
    # client request token, which you can use to track operations. For
    # example, if you execute a `CreateStack` operation with the token
    # `token1`, then all the `StackEvents` generated by that operation will
    # have `ClientRequestToken` set as `token1`.
    #
    # In the console, stack operations display the client request token on
    # the Events tab. Stack operations that are initiated from the console
    # use the token format *Console-StackOperation-ID*, which helps you
    # easily identify the stack operation . For example, if you create a
    # stack using the console, each stack event would be assigned the same
    # token in the following format:
    # `Console-CreateStack-7f59c3cf-00d2-40c7-b2ff-e75db0987002`.
    member client_request_token : ::String, "ClientRequestToken",
      query: {key: "ClientRequestToken", kind: :scalar}

    # Specifies the deletion mode for the stack. Possible values are:
    #
    # - `STANDARD` - Use the standard behavior. Specifying this value is the
    #   same as not specifying this parameter.
    # - `FORCE_DELETE_STACK` - Delete the stack if it's stuck in a
    #   `DELETE_FAILED` state due to resource deletion failure.
    member deletion_mode : (AWS::CloudFormation::DeletionMode | ::String), "DeletionMode",
      query: {key: "DeletionMode", kind: :scalar}

    # The deployment configuration for this stack operation, including the
    # deployment mode.
    member deployment_config : AWS::CloudFormation::DeploymentConfig, "DeploymentConfig",
      query: {key: "DeploymentConfig", kind: :nested}

    define_shape_methods
  end

  class DeleteStackInstancesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet that you want to delete stack
    # instances for.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # [Self-managed permissions] The account IDs of the Amazon Web Services
    # accounts that you want to delete stack instances for.
    #
    # You can specify `Accounts` or `DeploymentTargets`, but not both.
    member accounts : ::Array(::String), "Accounts",
      query: {key: "Accounts", kind: :list}

    # [Service-managed permissions] The Organizations accounts from which to
    # delete stack instances.
    #
    # You can specify `Accounts` or `DeploymentTargets`, but not both.
    member deployment_targets : AWS::CloudFormation::DeploymentTargets, "DeploymentTargets",
      query: {key: "DeploymentTargets", kind: :nested}

    # **Required.**
    # The Amazon Web Services Regions where you want to delete StackSet
    # instances.
    member regions : ::Array(::String), "Regions", required: true,
      query: {key: "Regions", kind: :list}

    # Preferences for how CloudFormation performs this StackSet operation.
    member operation_preferences : AWS::CloudFormation::StackSetOperationPreferences, "OperationPreferences",
      query: {key: "OperationPreferences", kind: :nested}

    # **Required.**
    # Removes the stack instances from the specified StackSet, but doesn't
    # delete the stacks. You can't reassociate a retained stack or add an
    # existing, saved stack to a new stack set.
    #
    # For more information, see [StackSet operation
    # options](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options).
    member retain_stacks : ::Bool, "RetainStacks", required: true,
      query: {key: "RetainStacks", kind: :scalar}

    # The unique identifier for this StackSet operation.
    #
    # If you don't specify an operation ID, the SDK generates one
    # automatically.
    #
    # The operation ID also functions as an idempotency token, to ensure
    # that CloudFormation performs the StackSet operation only once, even if
    # you retry the request multiple times. You can retry StackSet operation
    # requests to ensure that CloudFormation successfully received them.
    #
    # Repeating this StackSet operation with a new operation ID retries all
    # stack instances whose status is `OUTDATED`.
    member operation_id : ::String, "OperationId",
      query: {key: "OperationId", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @operation_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteStackInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier for this StackSet operation.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    define_shape_methods
  end

  class DeleteStackSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet that you're deleting. You can
    # obtain this value by running ListStackSets.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods
  end

  class DeleteStackSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeleteTypePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The kind of extension. The only supported value is `RESOURCE`.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type", required: true,
      query: {key: "Type", kind: :scalar}

    # **Required.**
    # The name of the private resource type whose type policy you want to
    # delete, for example `MyOrg::Storage::Bucket`.
    member type_name : ::String, "TypeName", required: true,
      query: {key: "TypeName", kind: :scalar}

    define_shape_methods
  end

  class DeleteTypePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::DeletionMode, DeletionMode,
    {Standard, "STANDARD", ""},
    {ForceDeleteStack, "FORCE_DELETE_STACK", ""},
  )

  # The deployment configuration for a stack operation, including the
  # deployment mode.
  class DeploymentConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the deployment mode for the stack operation. Possible values
    # are:
    #
    # - `STANDARD` - Use the standard deployment behavior, ensuring
    #   resources are ready to serve traffic before completing the
    #   operation. This is the default. You do not need to specify this
    #   value explicitly.
    # - `EXPRESS` - Complete the stack operation when resource configuration
    #   is applied, without waiting for resources to become ready to serve
    #   traffic. Resources continue becoming ready in the background.
    member mode : (AWS::CloudFormation::DeploymentConfigMode | ::String), "Mode",
      query: {key: "Mode", kind: :scalar},
      xml_read: {name: "Mode", kind: :enum}

    # Specifies whether to disable rollback of the stack if the stack
    # operation fails.
    #
    # Default: `false`
    member disable_rollback : ::Bool, "DisableRollback",
      query: {key: "DisableRollback", kind: :scalar},
      xml_read: {name: "DisableRollback", kind: :read_bool}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::DeploymentConfigMode, DeploymentConfigMode,
    {Standard, "STANDARD", ""},
    {Express, "EXPRESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::DeploymentMode, DeploymentMode,
    {RevertDrift, "REVERT_DRIFT", ""},
  )

  # Specifies the Organizations accounts where you want to create, update,
  # or delete stack instances. You can target either your entire
  # organization or specific accounts using organizational units (OUs) and
  # account filter options.
  #
  # CloudFormation doesn't deploy stack instances to the organization
  # management account, even if the organization management account is in
  # your organization or in an OU in your organization.
  #
  # When performing create operations, if you specify both
  # `OrganizationalUnitIds` and `Accounts`, you must also specify the
  # `AccountFilterType` property.
  class DeploymentTargets
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Web Services account IDs where you want to perform stack
    # operations. How these accounts are used depends on the
    # `AccountFilterType` property.
    #
    # If you have many account numbers, you can provide those accounts using
    # the `AccountsUrl` property instead.
    member accounts : ::Array(::String), "Accounts",
      query: {key: "Accounts", kind: :list},
      xml_read: {name: "Accounts", kind: :list, elem: :read_text}

    # The Amazon S3 URL path to a file that contains a list of Amazon Web
    # Services account IDs. The file format must be either `.csv` or `.txt`,
    # and the data can be comma-separated or new-line-separated. There is
    # currently a 10MB limit for the data (approximately 800,000 accounts).
    #
    # This property serves the same purpose as `Accounts` but allows you to
    # specify a large number of accounts.
    member accounts_url : ::String, "AccountsUrl",
      query: {key: "AccountsUrl", kind: :scalar},
      xml_read: {name: "AccountsUrl", kind: :read_text}

    # The organization root ID or organizational unit (OU) IDs where you
    # want to perform stack operations. CloudFormation will perform
    # operations on accounts within these OUs and their child OUs.
    member organizational_unit_ids : ::Array(::String), "OrganizationalUnitIds",
      query: {key: "OrganizationalUnitIds", kind: :list},
      xml_read: {name: "OrganizationalUnitIds", kind: :list, elem: :read_text}

    # Refines which accounts will have stack operations performed on them by
    # specifying how to use the `Accounts` and `OrganizationalUnitIds`
    # properties together.
    #
    # The following values determine how CloudFormation selects target
    # accounts:
    #
    # - `INTERSECTION`: Performs stack operations only on specific
    #   individual accounts within the selected OUs. Only accounts that are
    #   both specified in the `Accounts` property and belong to the
    #   specified OUs will be targeted.
    # - `DIFFERENCE`: Performs stack operations on all accounts in the
    #   selected OUs except for specific accounts listed in the `Accounts`
    #   property. This enables you to exclude certain accounts within an OU,
    #   such as suspended accounts.
    # - `UNION`: Performs stack operations on the specified OUs plus
    #   additional individual accounts listed in the `Accounts` property.
    #   This is the default value if `AccountFilterType` is not provided.
    #   This lets you target an entire OU and individual accounts from a
    #   different OU in one request. Note that `UNION` is not supported for
    #   `CreateStackInstances` operations.
    # - `NONE`: Performs stack operations on all accounts in the specified
    #   organizational units (OUs).
    member account_filter_type : (AWS::CloudFormation::AccountFilterType | ::String), "AccountFilterType",
      query: {key: "AccountFilterType", kind: :scalar},
      xml_read: {name: "AccountFilterType", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::DeprecatedStatus, DeprecatedStatus,
    {Live, "LIVE", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  class DeregisterTypeRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) of the extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member arn : ::String, "Arn",
      query: {key: "Arn", kind: :scalar}

    # The kind of extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # The name of the extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member type_name : ::String, "TypeName",
      query: {key: "TypeName", kind: :scalar}

    # The ID of a specific version of the extension. The version ID is the
    # value at the end of the Amazon Resource Name (ARN) assigned to the
    # extension version when it is registered.
    member version_id : ::String, "VersionId",
      query: {key: "VersionId", kind: :scalar}

    define_shape_methods
  end

  class DeregisterTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # The input for the DescribeAccountLimits action.
  class DescribeAccountLimitsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  # The output for the DescribeAccountLimits action.
  class DescribeAccountLimitsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An account limit structure that contain a list of CloudFormation
    # account limits and their values.
    member account_limits : ::Array(AWS::CloudFormation::AccountLimit), "AccountLimits",
      xml_read: {name: "AccountLimits", kind: :list, elem: :struct}

    # If the output exceeds 1 MB in size, a string that identifies the next
    # page of limits. If no additional page exists, this value is null.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribeChangeSetHooksRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the change set that you want
    # to describe.
    member change_set_name : ::String, "ChangeSetName", required: true,
      query: {key: "ChangeSetName", kind: :scalar}

    # If you specified the name of a change set, specify the stack name or
    # stack ID (ARN) of the change set you want to describe.
    member stack_name : ::String, "StackName",
      query: {key: "StackName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # If specified, lists only the Hooks related to the specified
    # `LogicalResourceId`.
    member logical_resource_id : ::String, "LogicalResourceId",
      query: {key: "LogicalResourceId", kind: :scalar}

    define_shape_methods
  end

  class DescribeChangeSetHooksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The change set identifier (stack ID).
    member change_set_id : ::String, "ChangeSetId",
      xml_read: {name: "ChangeSetId", kind: :read_text}

    # The change set name.
    member change_set_name : ::String, "ChangeSetName",
      xml_read: {name: "ChangeSetName", kind: :read_text}

    # List of Hook objects.
    member hooks : ::Array(AWS::CloudFormation::ChangeSetHook), "Hooks",
      xml_read: {name: "Hooks", kind: :list, elem: :struct}

    # Provides the status of the change set Hook.
    member status : (AWS::CloudFormation::ChangeSetHooksStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # Pagination token, `null` or empty if no more results.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    # The stack identifier (stack ID).
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # The stack name.
    member stack_name : ::String, "StackName",
      xml_read: {name: "StackName", kind: :read_text}

    define_shape_methods
  end

  # The input for the DescribeChangeSet action.
  class DescribeChangeSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the change set that you want
    # to describe.
    member change_set_name : ::String, "ChangeSetName", required: true,
      query: {key: "ChangeSetName", kind: :scalar}

    # If you specified the name of a change set, specify the stack name or
    # ID (ARN) of the change set you want to describe.
    member stack_name : ::String, "StackName",
      query: {key: "StackName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # If `true`, the returned changes include detailed changes in the
    # property values.
    member include_property_values : ::Bool, "IncludePropertyValues",
      query: {key: "IncludePropertyValues", kind: :scalar}

    define_shape_methods
  end

  # The output for the DescribeChangeSet action.
  class DescribeChangeSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the change set.
    member change_set_name : ::String, "ChangeSetName",
      xml_read: {name: "ChangeSetName", kind: :read_text}

    # The Amazon Resource Name (ARN) of the change set.
    member change_set_id : ::String, "ChangeSetId",
      xml_read: {name: "ChangeSetId", kind: :read_text}

    # The Amazon Resource Name (ARN) of the stack that's associated with the
    # change set.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # The name of the stack that's associated with the change set.
    member stack_name : ::String, "StackName",
      xml_read: {name: "StackName", kind: :read_text}

    # Information about the change set.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # A list of `Parameter` structures that describes the input parameters
    # and their values used to create the change set. For more information,
    # see the
    # [Parameter](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_Parameter.html)
    # data type.
    member parameters : ::Array(AWS::CloudFormation::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    # The start time when the change set was created, in UTC.
    member creation_time : ::Time, "CreationTime",
      xml_read: {name: "CreationTime", kind: :read_time}

    # If the change set execution status is `AVAILABLE`, you can execute the
    # change set. If you can't execute the change set, the status indicates
    # why. For example, a change set might be in an `UNAVAILABLE` state
    # because CloudFormation is still creating it or in an `OBSOLETE` state
    # because the stack was already updated.
    member execution_status : (AWS::CloudFormation::ExecutionStatus | ::String), "ExecutionStatus",
      xml_read: {name: "ExecutionStatus", kind: :enum}

    # The current status of the change set, such as `CREATE_PENDING`,
    # `CREATE_COMPLETE`, or `FAILED`.
    member status : (AWS::CloudFormation::ChangeSetStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # A description of the change set's status. For example, if your attempt
    # to create a change set failed, CloudFormation shows the error message.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # The drift status of the stack when the change set was created. Valid
    # values:
    #
    # - `DRIFTED` – The stack has drifted from its last deployment.
    # - `IN_SYNC` – The stack is in sync with its last deployment.
    # - `NOT_CHECKED` – CloudFormation doesn’t currently return this
    #   value.
    # - `UNKNOWN` – The drift status could not be determined.
    #
    # Only present for drift-aware change sets.
    member stack_drift_status : (AWS::CloudFormation::StackDriftStatus | ::String), "StackDriftStatus",
      xml_read: {name: "StackDriftStatus", kind: :enum}

    # The ARNs of the Amazon SNS topics that will be associated with the
    # stack if you execute the change set.
    member notification_ar_ns : ::Array(::String), "NotificationARNs",
      xml_read: {name: "NotificationARNs", kind: :list, elem: :read_text}

    # The rollback triggers for CloudFormation to monitor during stack
    # creation and updating operations, and for the specified monitoring
    # period afterwards.
    member rollback_configuration : AWS::CloudFormation::RollbackConfiguration, "RollbackConfiguration",
      xml_read: {name: "RollbackConfiguration", kind: :struct}

    # If you execute the change set, the list of capabilities that were
    # explicitly acknowledged when the change set was created.
    member capabilities : ::Array((AWS::CloudFormation::Capability | ::String)), "Capabilities",
      xml_read: {name: "Capabilities", kind: :list, elem: :enum}

    # If you execute the change set, the tags that will be associated with
    # the stack.
    member tags : ::Array(AWS::CloudFormation::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A list of `Change` structures that describes the resources
    # CloudFormation changes if you execute the change set.
    member changes : ::Array(AWS::CloudFormation::Change), "Changes",
      xml_read: {name: "Changes", kind: :list, elem: :struct}

    # If the output exceeds 1 MB, a string that identifies the next page of
    # changes. If there is no additional page, this value is null.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    # Verifies if `IncludeNestedStacks` is set to `True`.
    member include_nested_stacks : ::Bool, "IncludeNestedStacks",
      xml_read: {name: "IncludeNestedStacks", kind: :read_bool}

    # Specifies the change set ID of the parent change set in the current
    # nested change set hierarchy.
    member parent_change_set_id : ::String, "ParentChangeSetId",
      xml_read: {name: "ParentChangeSetId", kind: :read_text}

    # Specifies the change set ID of the root change set in the current
    # nested change set hierarchy.
    member root_change_set_id : ::String, "RootChangeSetId",
      xml_read: {name: "RootChangeSetId", kind: :read_text}

    # Determines what action will be taken if stack creation fails. When
    # this parameter is specified, the `DisableRollback` parameter to the
    # [ExecuteChangeSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html)
    # API operation must not be specified. This must be one of these values:
    #
    # - `DELETE` – Deletes the stack if the stack creation fails. This is
    #   only valid when the `ChangeSetType` parameter is set to `CREATE`. If
    #   the deletion of the stack fails, the status of the stack is
    #   `DELETE_FAILED`.
    # - `DO_NOTHING` – If the stack creation fails, do nothing. This is
    #   equivalent to specifying `true` for the `DisableRollback` parameter
    #   to the
    #   [ExecuteChangeSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html)
    #   API operation.
    # - `ROLLBACK` – If the stack creation fails, roll back the stack.
    #   This is equivalent to specifying `false` for the `DisableRollback`
    #   parameter to the
    #   [ExecuteChangeSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html)
    #   API operation.
    member on_stack_failure : (AWS::CloudFormation::OnStackFailure | ::String), "OnStackFailure",
      xml_read: {name: "OnStackFailure", kind: :enum}

    # Indicates if the change set imports resources that already exist.
    #
    # **Note:**
    #
    # This parameter can only import resources that have [custom
    # names](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-properties-name.html)
    # in templates. To import resources that do not accept custom names,
    # such as EC2 instances, use the [resource
    # import](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import.html)
    # feature instead.
    member import_existing_resources : ::Bool, "ImportExistingResources",
      xml_read: {name: "ImportExistingResources", kind: :read_bool}

    # The deployment mode specified when the change set was created. Valid
    # value is `REVERT_DRIFT`. Only present for drift-aware change sets.
    member deployment_mode : (AWS::CloudFormation::DeploymentMode | ::String), "DeploymentMode",
      xml_read: {name: "DeploymentMode", kind: :enum}

    # The deployment configuration specified when the change set was
    # created.
    member deployment_config : AWS::CloudFormation::DeploymentConfig, "DeploymentConfig",
      xml_read: {name: "DeploymentConfig", kind: :struct}

    define_shape_methods
  end

  class DescribeEventsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name or unique stack ID for which you want to retrieve events. If
    # you specified the name of a change set, specify the stack name or ID
    # (ARN) of the change set you want to describe.
    member stack_name : ::String, "StackName",
      query: {key: "StackName", kind: :scalar}

    # The name or Amazon Resource Name (ARN) of the change set for which you
    # want to retrieve events.
    member change_set_name : ::String, "ChangeSetName",
      query: {key: "ChangeSetName", kind: :scalar}

    # The unique identifier of the operation for which you want to retrieve
    # events.
    member operation_id : ::String, "OperationId",
      query: {key: "OperationId", kind: :scalar}

    # Filters to apply when retrieving events.
    member filters : AWS::CloudFormation::EventFilter, "Filters",
      query: {key: "Filters", kind: :nested}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  class DescribeEventsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of operation events that match the specified criteria.
    member operation_events : ::Array(AWS::CloudFormation::OperationEvent), "OperationEvents",
      xml_read: {name: "OperationEvents", kind: :list, elem: :struct}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call
    # `DescribeEvents` again and assign that token to the request object's
    # `NextToken` parameter. If the request returns all results, `NextToken`
    # is set to `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribeGeneratedTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or Amazon Resource Name (ARN) of a generated template.
    member generated_template_name : ::String, "GeneratedTemplateName", required: true,
      query: {key: "GeneratedTemplateName", kind: :scalar}

    define_shape_methods
  end

  class DescribeGeneratedTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the generated template. The format
    # is
    # `arn:${Partition}:cloudformation:${Region}:${Account}:generatedtemplate/${Id}`.
    # For example,
    # `arn:aws:cloudformation:us-east-1:123456789012:generatedtemplate/2e8465c1-9a80-43ea-a3a3-4f2d692fe6dc`.
    member generated_template_id : ::String, "GeneratedTemplateId",
      xml_read: {name: "GeneratedTemplateId", kind: :read_text}

    # The name of the generated template.
    member generated_template_name : ::String, "GeneratedTemplateName",
      xml_read: {name: "GeneratedTemplateName", kind: :read_text}

    # A list of objects describing the details of the resources in the
    # template generation.
    member resources : ::Array(AWS::CloudFormation::ResourceDetail), "Resources",
      xml_read: {name: "Resources", kind: :list, elem: :struct}

    # The status of the template generation. Supported values are:
    #
    # - `CreatePending` - the creation of the template is pending.
    # - `CreateInProgress` - the creation of the template is in progress.
    # - `DeletePending` - the deletion of the template is pending.
    # - `DeleteInProgress` - the deletion of the template is in progress.
    # - `UpdatePending` - the update of the template is pending.
    # - `UpdateInProgress` - the update of the template is in progress.
    # - `Failed` - the template operation failed.
    # - `Complete` - the template operation is complete.
    member status : (AWS::CloudFormation::GeneratedTemplateStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The reason for the current template generation status. This will
    # provide more details if a failure happened.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # The time the generated template was created.
    member creation_time : ::Time, "CreationTime",
      xml_read: {name: "CreationTime", kind: :read_time}

    # The time the generated template was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime",
      xml_read: {name: "LastUpdatedTime", kind: :read_time}

    # An object describing the progress of the template generation.
    member progress : AWS::CloudFormation::TemplateProgress, "Progress",
      xml_read: {name: "Progress", kind: :struct}

    # The stack ARN of the base stack if a base stack was provided when
    # generating the template.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # The configuration details of the generated template, including the
    # `DeletionPolicy` and `UpdateReplacePolicy`.
    member template_configuration : AWS::CloudFormation::TemplateConfiguration, "TemplateConfiguration",
      xml_read: {name: "TemplateConfiguration", kind: :struct}

    # The number of warnings generated for this template. The warnings are
    # found in the details of each of the resources in the template.
    member total_warnings : ::Int32, "TotalWarnings",
      xml_read: {name: "TotalWarnings", kind: :read_i32}

    define_shape_methods
  end

  class DescribeOrganizationsAccessRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods
  end

  class DescribeOrganizationsAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Presents the status of the `OrganizationAccess`.
    member status : (AWS::CloudFormation::OrganizationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    define_shape_methods
  end

  class DescribePublisherRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the extension publisher.
    #
    # If you don't supply a `PublisherId`, and you have registered as an
    # extension publisher, `DescribePublisher` returns information about
    # your own publisher account.
    member publisher_id : ::String, "PublisherId",
      query: {key: "PublisherId", kind: :scalar}

    define_shape_methods
  end

  class DescribePublisherResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the extension publisher.
    member publisher_id : ::String, "PublisherId",
      xml_read: {name: "PublisherId", kind: :read_text}

    # Whether the publisher is verified. Currently, all registered
    # publishers are verified.
    member publisher_status : (AWS::CloudFormation::PublisherStatus | ::String), "PublisherStatus",
      xml_read: {name: "PublisherStatus", kind: :enum}

    # The type of account used as the identity provider when registering
    # this publisher with CloudFormation.
    member identity_provider : (AWS::CloudFormation::IdentityProvider | ::String), "IdentityProvider",
      xml_read: {name: "IdentityProvider", kind: :enum}

    # The URL to the publisher's profile with the identity provider.
    member publisher_profile : ::String, "PublisherProfile",
      xml_read: {name: "PublisherProfile", kind: :read_text}

    define_shape_methods
  end

  class DescribeResourceScanRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource scan.
    member resource_scan_id : ::String, "ResourceScanId", required: true,
      query: {key: "ResourceScanId", kind: :scalar}

    define_shape_methods
  end

  class DescribeResourceScanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the resource scan. The format is
    # `arn:${Partition}:cloudformation:${Region}:${Account}:resourceScan/${Id}`.
    # An example is
    # `arn:aws:cloudformation:us-east-1:123456789012:resourceScan/f5b490f7-7ed4-428a-aa06-31ff25db0772`.
    member resource_scan_id : ::String, "ResourceScanId",
      xml_read: {name: "ResourceScanId", kind: :read_text}

    # Status of the resource scan.
    #
    # IN_PROGRESS
    #
    # The resource scan is still in progress.
    #
    # COMPLETE
    #
    # The resource scan is complete.
    #
    # EXPIRED
    #
    # The resource scan has expired.
    #
    # FAILED
    #
    # The resource scan has failed.
    member status : (AWS::CloudFormation::ResourceScanStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The reason for the resource scan status, providing more information if
    # a failure happened.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # The time that the resource scan was started.
    member start_time : ::Time, "StartTime",
      xml_read: {name: "StartTime", kind: :read_time}

    # The time that the resource scan was finished.
    member end_time : ::Time, "EndTime",
      xml_read: {name: "EndTime", kind: :read_time}

    # The percentage of the resource scan that has been completed.
    member percentage_completed : ::Float64, "PercentageCompleted",
      xml_read: {name: "PercentageCompleted", kind: :read_f64}

    # The list of resource types for the specified scan. Resource types are
    # only available for scans with a `Status` set to `COMPLETE` or
    # `FAILED`.
    member resource_types : ::Array(::String), "ResourceTypes",
      xml_read: {name: "ResourceTypes", kind: :list, elem: :read_text}

    # The number of resources that were listed. This is only available for
    # scans with a `Status` set to `COMPLETE`, `EXPIRED`, or `FAILED`.
    member resources_scanned : ::Int32, "ResourcesScanned",
      xml_read: {name: "ResourcesScanned", kind: :read_i32}

    # The number of resources that were read. This is only available for
    # scans with a `Status` set to `COMPLETE`, `EXPIRED`, or `FAILED`.
    #
    # **Note:**
    #
    # This field may be 0 if the resource scan failed with a
    # `ResourceScanLimitExceededException`.
    member resources_read : ::Int32, "ResourcesRead",
      xml_read: {name: "ResourcesRead", kind: :read_i32}

    # The scan filters that were used.
    member scan_filters : ::Array(AWS::CloudFormation::ScanFilter), "ScanFilters",
      xml_read: {name: "ScanFilters", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeStackDriftDetectionStatusRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the drift detection results of this operation.
    #
    # CloudFormation generates new results, with a new drift detection ID,
    # each time this operation is run. However, the number of drift results
    # CloudFormation retains for any given stack, and for how long, may
    # vary.
    member stack_drift_detection_id : ::String, "StackDriftDetectionId", required: true,
      query: {key: "StackDriftDetectionId", kind: :scalar}

    define_shape_methods
  end

  class DescribeStackDriftDetectionStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The ID of the stack.
    member stack_id : ::String, "StackId", required: true,
      xml_read: {name: "StackId", kind: :read_text}

    # **Required.**
    # The ID of the drift detection results of this operation.
    #
    # CloudFormation generates new results, with a new drift detection ID,
    # each time this operation is run. However, the number of reports
    # CloudFormation retains for any given stack, and for how long, may
    # vary.
    member stack_drift_detection_id : ::String, "StackDriftDetectionId", required: true,
      xml_read: {name: "StackDriftDetectionId", kind: :read_text}

    # Status of the stack's actual configuration compared to its expected
    # configuration.
    #
    # - `DRIFTED`: The stack differs from its expected template
    #   configuration. A stack is considered to have drifted if one or more
    #   of its resources have drifted.
    # - `NOT_CHECKED`: CloudFormation hasn't checked if the stack differs
    #   from its expected template configuration.
    # - `IN_SYNC`: The stack's actual configuration matches its expected
    #   template configuration.
    # - `UNKNOWN`: CloudFormation could not run drift detection for a
    #   resource in the stack. See the `DetectionStatusReason` for details.
    member stack_drift_status : (AWS::CloudFormation::StackDriftStatus | ::String), "StackDriftStatus",
      xml_read: {name: "StackDriftStatus", kind: :enum}

    # **Required.**
    # The status of the stack drift detection operation.
    #
    # - `DETECTION_COMPLETE`: The stack drift detection operation has
    #   successfully completed for all resources in the stack that support
    #   drift detection. (Resources that don't currently support stack
    #   detection remain unchecked.) If you specified logical resource IDs
    #   for CloudFormation to use as a filter for the stack drift detection
    #   operation, only the resources with those logical IDs are checked for
    #   drift.
    # - `DETECTION_FAILED`: The stack drift detection operation has failed
    #   for at least one resource in the stack. Results will be available
    #   for resources on which CloudFormation successfully completed drift
    #   detection.
    # - `DETECTION_IN_PROGRESS`: The stack drift detection operation is
    #   currently in progress.
    member detection_status : (AWS::CloudFormation::StackDriftDetectionStatus | ::String), "DetectionStatus", required: true,
      xml_read: {name: "DetectionStatus", kind: :enum}

    # The reason the stack drift detection operation has its current status.
    member detection_status_reason : ::String, "DetectionStatusReason",
      xml_read: {name: "DetectionStatusReason", kind: :read_text}

    # Total number of stack resources that have drifted. This is NULL until
    # the drift detection operation reaches a status of
    # `DETECTION_COMPLETE`. This value will be 0 for stacks whose drift
    # status is `IN_SYNC`.
    member drifted_stack_resource_count : ::Int32, "DriftedStackResourceCount",
      xml_read: {name: "DriftedStackResourceCount", kind: :read_i32}

    # **Required.**
    # Time at which the stack drift detection operation was initiated.
    member timestamp : ::Time, "Timestamp", required: true,
      xml_read: {name: "Timestamp", kind: :read_time}

    define_shape_methods
  end

  # The input for DescribeStackEvents action.
  class DescribeStackEventsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or the unique stack ID that's associated with the stack,
    # which aren't always interchangeable:
    #
    # - Running stacks: You can specify either the stack's name or its
    #   unique stack ID.
    # - Deleted stacks: You must specify the unique stack ID.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  # The output for a DescribeStackEvents action.
  class DescribeStackEventsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `StackEvents` structures.
    member stack_events : ::Array(AWS::CloudFormation::StackEvent), "StackEvents",
      xml_read: {name: "StackEvents", kind: :list, elem: :struct}

    # If the output exceeds 1 MB in size, a string that identifies the next
    # page of events. If no additional page exists, this value is null.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribeStackInstanceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or the unique stack ID of the StackSet that you want to get
    # stack instance information for.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # **Required.**
    # The ID of an Amazon Web Services account that's associated with this
    # stack instance.
    member stack_instance_account : ::String, "StackInstanceAccount", required: true,
      query: {key: "StackInstanceAccount", kind: :scalar}

    # **Required.**
    # The name of a Region that's associated with this stack instance.
    member stack_instance_region : ::String, "StackInstanceRegion", required: true,
      query: {key: "StackInstanceRegion", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods
  end

  class DescribeStackInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The stack instance that matches the specified request parameters.
    member stack_instance : AWS::CloudFormation::StackInstance, "StackInstance",
      xml_read: {name: "StackInstance", kind: :struct}

    define_shape_methods
  end

  class DescribeStackRefactorRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID associated with the stack refactor created from the
    # CreateStackRefactor action.
    member stack_refactor_id : ::String, "StackRefactorId", required: true,
      query: {key: "StackRefactorId", kind: :scalar}

    define_shape_methods
  end

  class DescribeStackRefactorResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A description to help you identify the refactor.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The ID associated with the stack refactor created from the
    # CreateStackRefactor action.
    member stack_refactor_id : ::String, "StackRefactorId",
      xml_read: {name: "StackRefactorId", kind: :read_text}

    # The unique ID for each stack.
    member stack_ids : ::Array(::String), "StackIds",
      xml_read: {name: "StackIds", kind: :list, elem: :read_text}

    # The stack refactor execution operation status that's provided after
    # calling the ExecuteStackRefactor action.
    member execution_status : (AWS::CloudFormation::StackRefactorExecutionStatus | ::String), "ExecutionStatus",
      xml_read: {name: "ExecutionStatus", kind: :enum}

    # A detailed explanation for the stack refactor `ExecutionStatus`.
    member execution_status_reason : ::String, "ExecutionStatusReason",
      xml_read: {name: "ExecutionStatusReason", kind: :read_text}

    # The stack refactor operation status that's provided after calling the
    # CreateStackRefactor action.
    member status : (AWS::CloudFormation::StackRefactorStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # A detailed explanation for the stack refactor operation `Status`.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    define_shape_methods
  end

  class DescribeStackResourceDriftsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the stack for which you want drift information.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # The resource drift status values to use as filters for the resource
    # drift results returned.
    #
    # - `DELETED`: The resource differs from its expected template
    #   configuration in that the resource has been deleted.
    # - `MODIFIED`: One or more resource properties differ from their
    #   expected template values.
    # - `IN_SYNC`: The resource's actual configuration matches its expected
    #   template configuration.
    # - `NOT_CHECKED`: CloudFormation doesn't currently return this value.
    # - `UNKNOWN`: CloudFormation could not run drift detection for the
    #   resource.
    member stack_resource_drift_status_filters : ::Array((AWS::CloudFormation::StackResourceDriftStatus | ::String)), "StackResourceDriftStatusFilters",
      query: {key: "StackResourceDriftStatusFilters", kind: :list}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    define_shape_methods
  end

  class DescribeStackResourceDriftsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Drift information for the resources that have been checked for drift
    # in the specified stack. This includes actual and expected
    # configuration values for resources where CloudFormation detects drift.
    #
    # For a given stack, there will be one `StackResourceDrift` for each
    # stack resource that has been checked for drift. Resources that haven't
    # yet been checked for drift aren't included. Resources that do not
    # currently support drift detection aren't checked, and so not included.
    # For a list of resources that support drift detection, see [Resource
    # type support for imports and drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html).
    member stack_resource_drifts : ::Array(AWS::CloudFormation::StackResourceDrift), "StackResourceDrifts", required: true,
      xml_read: {name: "StackResourceDrifts", kind: :list, elem: :struct}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call
    # `DescribeStackResourceDrifts` again and assign that token to the
    # request object's `NextToken` parameter. If the request returns all
    # results, `NextToken` is set to `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # The input for DescribeStackResource action.
  class DescribeStackResourceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or the unique stack ID that's associated with the stack,
    # which aren't always interchangeable:
    #
    # - Running stacks: You can specify either the stack's name or its
    #   unique stack ID.
    # - Deleted stacks: You must specify the unique stack ID.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # **Required.**
    # The logical name of the resource as specified in the template.
    member logical_resource_id : ::String, "LogicalResourceId", required: true,
      query: {key: "LogicalResourceId", kind: :scalar}

    define_shape_methods
  end

  # The output for a DescribeStackResource action.
  class DescribeStackResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A `StackResourceDetail` structure that contains the description of the
    # specified resource in the specified stack.
    member stack_resource_detail : AWS::CloudFormation::StackResourceDetail, "StackResourceDetail",
      xml_read: {name: "StackResourceDetail", kind: :struct}

    define_shape_methods
  end

  # The input for DescribeStackResources action.
  class DescribeStackResourcesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name or the unique stack ID that is associated with the stack,
    # which aren't always interchangeable:
    #
    # - Running stacks: You can specify either the stack's name or its
    #   unique stack ID.
    # - Deleted stacks: You must specify the unique stack ID.
    #
    # Required: Conditional. If you don't specify `StackName`, you must
    # specify `PhysicalResourceId`.
    member stack_name : ::String, "StackName",
      query: {key: "StackName", kind: :scalar}

    # The logical name of the resource as specified in the template.
    member logical_resource_id : ::String, "LogicalResourceId",
      query: {key: "LogicalResourceId", kind: :scalar}

    # The name or unique identifier that corresponds to a physical instance
    # ID of a resource supported by CloudFormation.
    #
    # For example, for an Amazon Elastic Compute Cloud (EC2) instance,
    # `PhysicalResourceId` corresponds to the `InstanceId`. You can pass the
    # EC2 `InstanceId` to `DescribeStackResources` to find which stack the
    # instance belongs to and what other resources are part of the stack.
    #
    # Required: Conditional. If you don't specify `PhysicalResourceId`, you
    # must specify `StackName`.
    member physical_resource_id : ::String, "PhysicalResourceId",
      query: {key: "PhysicalResourceId", kind: :scalar}

    define_shape_methods
  end

  # The output for a DescribeStackResources action.
  class DescribeStackResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `StackResource` structures.
    member stack_resources : ::Array(AWS::CloudFormation::StackResource), "StackResources",
      xml_read: {name: "StackResources", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeStackSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet whose description you want.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods
  end

  class DescribeStackSetOperationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or the unique stack ID of the StackSet for the stack
    # operation.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # **Required.**
    # The unique ID of the StackSet operation.
    member operation_id : ::String, "OperationId", required: true,
      query: {key: "OperationId", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods
  end

  class DescribeStackSetOperationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The specified StackSet operation.
    member stack_set_operation : AWS::CloudFormation::StackSetOperation, "StackSetOperation",
      xml_read: {name: "StackSetOperation", kind: :struct}

    define_shape_methods
  end

  class DescribeStackSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The specified StackSet.
    member stack_set : AWS::CloudFormation::StackSet, "StackSet",
      xml_read: {name: "StackSet", kind: :struct}

    define_shape_methods
  end

  # The input for DescribeStacks action.
  class DescribeStacksRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Note:**
    #
    # If you don't pass a parameter to `StackName`, the API returns a
    # response that describes all resources in the account, which can impact
    # performance. This requires `ListStacks` and `DescribeStacks`
    # permissions.
    #
    # Consider using the ListStacks API if you're not passing a parameter to
    # `StackName`.
    #
    # The IAM policy below can be added to IAM policies when you want to
    # limit resource-level permissions and avoid returning a response when
    # no parameter is sent in the request:
    #
    # { "Version": "2012-10-17",		 	 	 "Statement": [{ "Effect": "Deny",
    # "Action": "cloudformation:DescribeStacks", "NotResource":
    # "arn:aws:cloudformation:*:*:stack/*/*" }] }
    #
    # The name or the unique stack ID that's associated with the stack,
    # which aren't always interchangeable:
    #
    # - Running stacks: You can specify either the stack's name or its
    #   unique stack ID.
    # - Deleted stacks: You must specify the unique stack ID.
    member stack_name : ::String, "StackName",
      query: {key: "StackName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  # The output for a DescribeStacks action.
  class DescribeStacksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of stack structures.
    member stacks : ::Array(AWS::CloudFormation::Stack), "Stacks",
      xml_read: {name: "Stacks", kind: :list, elem: :struct}

    # If the output exceeds 1 MB in size, a string that identifies the next
    # page of stacks. If no additional page exists, this value is null.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class DescribeTypeRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The kind of extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # The name of the extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member type_name : ::String, "TypeName",
      query: {key: "TypeName", kind: :scalar}

    # The Amazon Resource Name (ARN) of the extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member arn : ::String, "Arn",
      query: {key: "Arn", kind: :scalar}

    # The ID of a specific version of the extension. The version ID is the
    # value at the end of the Amazon Resource Name (ARN) assigned to the
    # extension version when it is registered.
    #
    # If you specify a `VersionId`, `DescribeType` returns information about
    # that specific extension version. Otherwise, it returns information
    # about the default extension version.
    member version_id : ::String, "VersionId",
      query: {key: "VersionId", kind: :scalar}

    # The publisher ID of the extension publisher.
    #
    # Extensions provided by Amazon Web Services are not assigned a
    # publisher ID.
    member publisher_id : ::String, "PublisherId",
      query: {key: "PublisherId", kind: :scalar}

    # The version number of a public third-party extension.
    member public_version_number : ::String, "PublicVersionNumber",
      query: {key: "PublicVersionNumber", kind: :scalar}

    define_shape_methods
  end

  class DescribeTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the extension.
    member arn : ::String, "Arn",
      xml_read: {name: "Arn", kind: :read_text}

    # The kind of extension.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type",
      xml_read: {name: "Type", kind: :enum}

    # The name of the extension.
    #
    # If the extension is a public third-party type you have activated with
    # a type name alias, CloudFormation returns the type name alias. For
    # more information, see
    # [ActivateType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html).
    member type_name : ::String, "TypeName",
      xml_read: {name: "TypeName", kind: :read_text}

    # The ID of the default version of the extension. The default version is
    # used when the extension version isn't specified.
    #
    # This applies only to private extensions you have registered in your
    # account. For public extensions, both those provided by Amazon Web
    # Services and published by third parties, CloudFormation returns
    # `null`. For more information, see
    # [RegisterType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html).
    #
    # To set the default version of an extension, use SetTypeDefaultVersion.
    member default_version_id : ::String, "DefaultVersionId",
      xml_read: {name: "DefaultVersionId", kind: :read_text}

    # Whether the specified extension version is set as the default version.
    #
    # This applies only to private extensions you have registered in your
    # account, and extensions published by Amazon Web Services. For public
    # third-party extensions, whether they are activated in your account,
    # CloudFormation returns `null`.
    member is_default_version : ::Bool, "IsDefaultVersion",
      xml_read: {name: "IsDefaultVersion", kind: :read_bool}

    # The contract test status of the registered extension version. To
    # return the extension test status of a specific extension version, you
    # must specify `VersionId`.
    #
    # This applies only to registered private extension versions.
    # CloudFormation doesn't return this information for public extensions,
    # whether they are activated in your account.
    #
    # - `PASSED`: The extension has passed all its contract tests. An
    #   extension must have a test status of `PASSED` before it can be
    #   published. For more information, see [Publishing extensions to make
    #   them available for public
    #   use](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-publish.html)
    #   in the *CloudFormation Command Line Interface (CLI) User Guide*.
    # - `FAILED`: The extension has failed one or more contract tests.
    # - `IN_PROGRESS`: Contract tests are currently being performed on the
    #   extension.
    # - `NOT_TESTED`: Contract tests haven't been performed on the
    #   extension.
    member type_tests_status : (AWS::CloudFormation::TypeTestsStatus | ::String), "TypeTestsStatus",
      xml_read: {name: "TypeTestsStatus", kind: :enum}

    # The description of the test status. To return the extension test
    # status of a specific extension version, you must specify `VersionId`.
    #
    # This applies only to registered private extension versions.
    # CloudFormation doesn't return this information for public extensions,
    # whether they are activated in your account.
    member type_tests_status_description : ::String, "TypeTestsStatusDescription",
      xml_read: {name: "TypeTestsStatusDescription", kind: :read_text}

    # The description of the extension.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The schema that defines the extension.
    #
    # For more information, see [Resource type
    # schema](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html)
    # in the *CloudFormation Command Line Interface (CLI) User Guide* and
    # the [CloudFormation Hooks User
    # Guide](https://docs.aws.amazon.com/cloudformation-cli/latest/hooks-userguide/what-is-cloudformation-hooks.html).
    member schema : ::String, "Schema",
      xml_read: {name: "Schema", kind: :read_text}

    # For resource type extensions, the provisioning behavior of the
    # resource type. CloudFormation determines the provisioning type during
    # registration, based on the types of handlers in the schema handler
    # package submitted.
    #
    # Valid values include:
    #
    # - `FULLY_MUTABLE`: The resource type includes an update handler to
    #   process updates to the type during stack update operations.
    # - `IMMUTABLE`: The resource type doesn't include an update handler, so
    #   the type can't be updated and must instead be replaced during stack
    #   update operations.
    # - `NON_PROVISIONABLE`: The resource type doesn't include all the
    #   following handlers, and therefore can't actually be provisioned.
    #   create
    # - read
    # - delete
    member provisioning_type : (AWS::CloudFormation::ProvisioningType | ::String), "ProvisioningType",
      xml_read: {name: "ProvisioningType", kind: :enum}

    # The deprecation status of the extension version.
    #
    # Valid values include:
    #
    # - `LIVE`: The extension is activated or registered and can be used in
    #   CloudFormation operations, dependent on its provisioning behavior
    #   and visibility scope.
    # - `DEPRECATED`: The extension has been deactivated or deregistered and
    #   can no longer be used in CloudFormation operations.
    #
    # For public third-party extensions, CloudFormation returns `null`.
    member deprecated_status : (AWS::CloudFormation::DeprecatedStatus | ::String), "DeprecatedStatus",
      xml_read: {name: "DeprecatedStatus", kind: :enum}

    # Contains logging configuration information for private extensions.
    # This applies only to private extensions you have registered in your
    # account. For public extensions, both those provided by Amazon Web
    # Services and published by third parties, CloudFormation returns
    # `null`. For more information, see
    # [RegisterType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html).
    member logging_config : AWS::CloudFormation::LoggingConfig, "LoggingConfig",
      xml_read: {name: "LoggingConfig", kind: :struct}

    # For extensions that are modules, the public third-party extensions
    # that must be activated in your account in order for the module itself
    # to be activated.
    member required_activated_types : ::Array(AWS::CloudFormation::RequiredActivatedType), "RequiredActivatedTypes",
      xml_read: {name: "RequiredActivatedTypes", kind: :list, elem: :struct}

    # The Amazon Resource Name (ARN) of the IAM execution role used to
    # register the extension. This applies only to private extensions you
    # have registered in your account. For more information, see
    # [RegisterType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html).
    #
    # If the registered extension calls any Amazon Web Services APIs, you
    # must create an *[IAM execution
    # role](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)*
    # that includes the necessary permissions to call those Amazon Web
    # Services APIs, and provision that execution role in your account.
    # CloudFormation then assumes that execution role to provide your
    # extension with the appropriate credentials.
    member execution_role_arn : ::String, "ExecutionRoleArn",
      xml_read: {name: "ExecutionRoleArn", kind: :read_text}

    # The scope at which the extension is visible and usable in
    # CloudFormation operations.
    #
    # Valid values include:
    #
    # - `PRIVATE`: The extension is only visible and usable within the
    #   account in which it is registered. CloudFormation marks any
    #   extensions you register as `PRIVATE`.
    # - `PUBLIC`: The extension is publicly visible and usable within any
    #   Amazon Web Services account.
    member visibility : (AWS::CloudFormation::Visibility | ::String), "Visibility",
      xml_read: {name: "Visibility", kind: :enum}

    # The URL of the source code for the extension.
    member source_url : ::String, "SourceUrl",
      xml_read: {name: "SourceUrl", kind: :read_text}

    # The URL of a page providing detailed documentation for this extension.
    member documentation_url : ::String, "DocumentationUrl",
      xml_read: {name: "DocumentationUrl", kind: :read_text}

    # When the specified extension version was registered. This applies only
    # to:
    #
    # - Private extensions you have registered in your account. For more
    #   information, see
    #   [RegisterType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html).
    # - Public extensions you have activated in your account with
    #   auto-update specified. For more information, see
    #   [ActivateType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html).
    member last_updated : ::Time, "LastUpdated",
      xml_read: {name: "LastUpdated", kind: :read_time}

    # When the specified private extension version was registered or
    # activated in your account.
    member time_created : ::Time, "TimeCreated",
      xml_read: {name: "TimeCreated", kind: :read_time}

    # A JSON string that represent the current configuration data for the
    # extension in this account and Region.
    #
    # To set the configuration data for an extension, use
    # [SetTypeConfiguration](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_SetTypeConfiguration.html).
    member configuration_schema : ::String, "ConfigurationSchema",
      xml_read: {name: "ConfigurationSchema", kind: :read_text}

    # The publisher ID of the extension publisher.
    #
    # This applies only to public third-party extensions. For private
    # registered extensions, and extensions provided by Amazon Web Services,
    # CloudFormation returns `null`.
    member publisher_id : ::String, "PublisherId",
      xml_read: {name: "PublisherId", kind: :read_text}

    # For public extensions that have been activated for this account and
    # Region, the type name of the public extension.
    #
    # If you specified a `TypeNameAlias` when enabling the extension in this
    # account and Region, CloudFormation treats that alias as the
    # extension's type name within the account and Region, not the type name
    # of the public extension. For more information, see [Use aliases to
    # refer to
    # extensions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-alias)
    # in the *CloudFormation User Guide*.
    member original_type_name : ::String, "OriginalTypeName",
      xml_read: {name: "OriginalTypeName", kind: :read_text}

    # For public extensions that have been activated for this account and
    # Region, the Amazon Resource Name (ARN) of the public extension.
    member original_type_arn : ::String, "OriginalTypeArn",
      xml_read: {name: "OriginalTypeArn", kind: :read_text}

    # The version number of a public third-party extension.
    #
    # This applies only if you specify a public extension you have activated
    # in your account, or specify a public extension without specifying a
    # version. For all other extensions, CloudFormation returns `null`.
    member public_version_number : ::String, "PublicVersionNumber",
      xml_read: {name: "PublicVersionNumber", kind: :read_text}

    # The latest version of a public extension *that is available* for use.
    #
    # This only applies if you specify a public extension, and you don't
    # specify a version. For all other requests, CloudFormation returns
    # `null`.
    member latest_public_version : ::String, "LatestPublicVersion",
      xml_read: {name: "LatestPublicVersion", kind: :read_text}

    # Whether the extension is activated in the account and Region.
    #
    # This only applies to public third-party extensions. For all other
    # extensions, CloudFormation returns `null`.
    member is_activated : ::Bool, "IsActivated",
      xml_read: {name: "IsActivated", kind: :read_bool}

    # Whether CloudFormation automatically updates the extension in this
    # account and Region when a new *minor* version is published by the
    # extension publisher. Major versions released by the publisher must be
    # manually updated. For more information, see [Automatically use new
    # versions of
    # extensions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-auto)
    # in the *CloudFormation User Guide*.
    member auto_update : ::Bool, "AutoUpdate",
      xml_read: {name: "AutoUpdate", kind: :read_bool}

    define_shape_methods
  end

  class DescribeTypeRegistrationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier for this registration request.
    #
    # This registration token is generated by CloudFormation when you
    # initiate a registration request using RegisterType.
    member registration_token : ::String, "RegistrationToken", required: true,
      query: {key: "RegistrationToken", kind: :scalar}

    define_shape_methods
  end

  class DescribeTypeRegistrationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The current status of the extension registration request.
    member progress_status : (AWS::CloudFormation::RegistrationStatus | ::String), "ProgressStatus",
      xml_read: {name: "ProgressStatus", kind: :enum}

    # The description of the extension registration request.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The Amazon Resource Name (ARN) of the extension being registered.
    #
    # For registration requests with a `ProgressStatus` of other than
    # `COMPLETE`, this will be `null`.
    member type_arn : ::String, "TypeArn",
      xml_read: {name: "TypeArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of this specific version of the
    # extension being registered.
    #
    # For registration requests with a `ProgressStatus` of other than
    # `COMPLETE`, this will be `null`.
    member type_version_arn : ::String, "TypeVersionArn",
      xml_read: {name: "TypeVersionArn", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::DetailedStatus, DetailedStatus,
    {ConfigurationComplete, "CONFIGURATION_COMPLETE", ""},
    {ValidationFailed, "VALIDATION_FAILED", ""},
  )

  class DetectStackDriftRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the stack for which you want to detect drift.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # The logical names of any resources you want to use as filters.
    member logical_resource_ids : ::Array(::String), "LogicalResourceIds",
      query: {key: "LogicalResourceIds", kind: :list}

    define_shape_methods
  end

  class DetectStackDriftResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The ID of the drift detection results of this operation.
    #
    # CloudFormation generates new results, with a new drift detection ID,
    # each time this operation is run. However, the number of drift results
    # CloudFormation retains for any given stack, and for how long, may
    # vary.
    member stack_drift_detection_id : ::String, "StackDriftDetectionId", required: true,
      xml_read: {name: "StackDriftDetectionId", kind: :read_text}

    define_shape_methods
  end

  class DetectStackResourceDriftRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the stack to which the resource belongs.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # **Required.**
    # The logical name of the resource for which to return drift
    # information.
    member logical_resource_id : ::String, "LogicalResourceId", required: true,
      query: {key: "LogicalResourceId", kind: :scalar}

    define_shape_methods
  end

  class DetectStackResourceDriftResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Information about whether the resource's actual configuration has
    # drifted from its expected template configuration, including actual and
    # expected property values and any differences detected.
    member stack_resource_drift : AWS::CloudFormation::StackResourceDrift, "StackResourceDrift", required: true,
      xml_read: {name: "StackResourceDrift", kind: :struct}

    define_shape_methods
  end

  class DetectStackSetDriftRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the StackSet on which to perform the drift detection
    # operation.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # The user-specified preferences for how CloudFormation performs a
    # StackSet operation.
    #
    # For more information about maximum concurrent accounts and failure
    # tolerance, see [StackSet operation
    # options](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options).
    member operation_preferences : AWS::CloudFormation::StackSetOperationPreferences, "OperationPreferences",
      query: {key: "OperationPreferences", kind: :nested}

    # *The ID of the StackSet operation.*
    member operation_id : ::String, "OperationId",
      query: {key: "OperationId", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @operation_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DetectStackSetDriftResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the drift detection StackSet operation.
    #
    # You can use this operation ID with DescribeStackSetOperation to
    # monitor the progress of the drift detection operation.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::DifferenceType, DifferenceType,
    {Add, "ADD", ""},
    {Remove, "REMOVE", ""},
    {NotEqual, "NOT_EQUAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::DriftIgnoredReason, DriftIgnoredReason,
    {ManagedByAws, "MANAGED_BY_AWS", ""},
    {WriteOnlyProperty, "WRITE_ONLY_PROPERTY", ""},
    {SensitiveProperty, "SENSITIVE_PROPERTY", ""},
  )

  # The input for an EstimateTemplateCost action.
  class EstimateTemplateCostRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Structure that contains the template body with a minimum length of 1
    # byte and a maximum length of 51,200 bytes.
    #
    # Conditional: You must pass `TemplateBody` or `TemplateURL`. If both
    # are passed, only `TemplateBody` is used.
    member template_body : ::String, "TemplateBody",
      query: {key: "TemplateBody", kind: :scalar}

    # The URL of a file that contains the template body. The URL must point
    # to a template that's located in an Amazon S3 bucket or a Systems
    # Manager document. The location for an Amazon S3 bucket must start with
    # `https://`. URLs from S3 static websites are not supported.
    #
    # Conditional: You must pass `TemplateURL` or `TemplateBody`. If both
    # are passed, only `TemplateBody` is used.
    member template_url : ::String, "TemplateURL",
      query: {key: "TemplateURL", kind: :scalar}

    # A list of `Parameter` structures that specify input parameters.
    member parameters : ::Array(AWS::CloudFormation::Parameter), "Parameters",
      query: {key: "Parameters", kind: :list}

    define_shape_methods
  end

  # The output for a EstimateTemplateCost action.
  class EstimateTemplateCostResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An Amazon Web Services Simple Monthly Calculator URL with a query
    # string that describes the resources required to run the template.
    member url : ::String, "Url",
      xml_read: {name: "Url", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::EvaluationType, EvaluationType,
    {Static, "Static", ""},
    {Dynamic, "Dynamic", ""},
  )

  # Event filter allows you to focus on specific events in an operation.
  class EventFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # When set to true, only returns failed events within the operation.
    # This helps quickly identify root causes for a failed operation.
    member failed_events : ::Bool, "FailedEvents",
      query: {key: "FailedEvents", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::EventType, EventType,
    {StackEvent, "STACK_EVENT", ""},
    {ProgressEvent, "PROGRESS_EVENT", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
    {ProvisioningError, "PROVISIONING_ERROR", ""},
    {HookInvocationError, "HOOK_INVOCATION_ERROR", ""},
  )

  # The input for the ExecuteChangeSet action.
  class ExecuteChangeSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the change set that you want
    # use to update the specified stack.
    member change_set_name : ::String, "ChangeSetName", required: true,
      query: {key: "ChangeSetName", kind: :scalar}

    # If you specified the name of a change set, specify the stack name or
    # Amazon Resource Name (ARN) that's associated with the change set you
    # want to execute.
    member stack_name : ::String, "StackName",
      query: {key: "StackName", kind: :scalar}

    # A unique identifier for this `ExecuteChangeSet` request. Specify this
    # token if you plan to retry requests so that CloudFormation knows that
    # you're not attempting to execute a change set to update a stack with
    # the same name. You might retry `ExecuteChangeSet` requests to ensure
    # that CloudFormation successfully received them.
    member client_request_token : ::String, "ClientRequestToken",
      query: {key: "ClientRequestToken", kind: :scalar}

    # Preserves the state of previously provisioned resources when an
    # operation fails. This parameter can't be specified when the
    # `OnStackFailure` parameter to the
    # [CreateChangeSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_CreateChangeSet.html)
    # API operation was specified.
    #
    # - `True` - if the stack creation fails, do nothing. This is equivalent
    #   to specifying `DO_NOTHING` for the `OnStackFailure` parameter to the
    #   [CreateChangeSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_CreateChangeSet.html)
    #   API operation.
    # - `False` - if the stack creation fails, roll back the stack. This is
    #   equivalent to specifying `ROLLBACK` for the `OnStackFailure`
    #   parameter to the
    #   [CreateChangeSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_CreateChangeSet.html)
    #   API operation.
    #
    # Default: `True`
    member disable_rollback : ::Bool, "DisableRollback",
      query: {key: "DisableRollback", kind: :scalar}

    # When set to `true`, newly created resources are deleted when the
    # operation rolls back. This includes newly created resources marked
    # with a deletion policy of `Retain`.
    #
    # Default: `false`
    member retain_except_on_create : ::Bool, "RetainExceptOnCreate",
      query: {key: "RetainExceptOnCreate", kind: :scalar}

    define_shape_methods
  end

  # The output for the ExecuteChangeSet action.
  class ExecuteChangeSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class ExecuteStackRefactorRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID associated with the stack refactor created from the
    # CreateStackRefactor action.
    member stack_refactor_id : ::String, "StackRefactorId", required: true,
      query: {key: "StackRefactorId", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ExecutionStatus, ExecutionStatus,
    {Unavailable, "UNAVAILABLE", ""},
    {Available, "AVAILABLE", ""},
    {ExecuteInProgress, "EXECUTE_IN_PROGRESS", ""},
    {ExecuteComplete, "EXECUTE_COMPLETE", ""},
    {ExecuteFailed, "EXECUTE_FAILED", ""},
    {Obsolete, "OBSOLETE", ""},
  )

  # The `Export` structure describes the exported output values for a stack.
  #
  # For more information, see [Get exported outputs from a deployed
  # CloudFormation
  # stack](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-exports.html).
  class Export
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The stack that contains the exported output name and value.
    member exporting_stack_id : ::String, "ExportingStackId",
      xml_read: {name: "ExportingStackId", kind: :read_text}

    # The name of exported output value. Use this name and the
    # `Fn::ImportValue` function to import the associated value into other
    # stacks. The name is defined in the `Export` field in the associated
    # stack's `Outputs` section.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The value of the exported output, such as a resource physical ID. This
    # value is defined in the `Export` field in the associated stack's
    # `Outputs` section.
    member value : ::String, "Value",
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::GeneratedTemplateDeletionPolicy, GeneratedTemplateDeletionPolicy,
    {Delete, "DELETE", ""},
    {Retain, "RETAIN", ""},
  )

  # The generated template was not found.
  class GeneratedTemplateNotFoundException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::GeneratedTemplateResourceStatus, GeneratedTemplateResourceStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Complete, "COMPLETE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::GeneratedTemplateStatus, GeneratedTemplateStatus,
    {CreatePending, "CREATE_PENDING", ""},
    {UpdatePending, "UPDATE_PENDING", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Complete, "COMPLETE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::GeneratedTemplateUpdateReplacePolicy, GeneratedTemplateUpdateReplacePolicy,
    {Delete, "DELETE", ""},
    {Retain, "RETAIN", ""},
  )

  class GetGeneratedTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The language to use to retrieve for the generated template. Supported
    # values are:
    #
    # - `JSON`
    # - `YAML`
    member format : (AWS::CloudFormation::TemplateFormat | ::String), "Format",
      query: {key: "Format", kind: :scalar}

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the generated template. The
    # format is
    # `arn:${Partition}:cloudformation:${Region}:${Account}:generatedtemplate/${Id}`.
    # For example,
    # `arn:aws:cloudformation:us-east-1:123456789012:generatedtemplate/2e8465c1-9a80-43ea-a3a3-4f2d692fe6dc`.
    member generated_template_name : ::String, "GeneratedTemplateName", required: true,
      query: {key: "GeneratedTemplateName", kind: :scalar}

    define_shape_methods
  end

  class GetGeneratedTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status of the template generation. Supported values are:
    #
    # - `CreatePending` - the creation of the template is pending.
    # - `CreateInProgress` - the creation of the template is in progress.
    # - `DeletePending` - the deletion of the template is pending.
    # - `DeleteInProgress` - the deletion of the template is in progress.
    # - `UpdatePending` - the update of the template is pending.
    # - `UpdateInProgress` - the update of the template is in progress.
    # - `Failed` - the template operation failed.
    # - `Complete` - the template operation is complete.
    member status : (AWS::CloudFormation::GeneratedTemplateStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The template body of the generated template, in the language specified
    # by the `Language` parameter.
    member template_body : ::String, "TemplateBody",
      xml_read: {name: "TemplateBody", kind: :read_text}

    define_shape_methods
  end

  class GetHookResultRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The unique identifier (ID) of the Hook invocation result that you want
    # details about. You can get the ID from the
    # [ListHookResults](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ListHookResults.html)
    # operation.
    member hook_result_id : ::String, "HookResultId",
      query: {key: "HookResultId", kind: :scalar}

    define_shape_methods
  end

  class GetHookResultResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier of the Hook result.
    member hook_result_id : ::String, "HookResultId",
      xml_read: {name: "HookResultId", kind: :read_text}

    # The specific point in the provisioning process where the Hook is
    # invoked.
    member invocation_point : (AWS::CloudFormation::HookInvocationPoint | ::String), "InvocationPoint",
      xml_read: {name: "InvocationPoint", kind: :enum}

    # The failure mode of the invocation.
    member failure_mode : (AWS::CloudFormation::HookFailureMode | ::String), "FailureMode",
      xml_read: {name: "FailureMode", kind: :enum}

    # The name of the Hook that was invoked.
    member type_name : ::String, "TypeName",
      xml_read: {name: "TypeName", kind: :read_text}

    # The original public type name of the Hook when an alias is used.
    #
    # For example, if you activate `AWS::Hooks::GuardHook` with alias
    # `MyCompany::Custom::GuardHook`, then `TypeName` will be
    # `MyCompany::Custom::GuardHook` and `OriginalTypeName` will be
    # `AWS::Hooks::GuardHook`.
    member original_type_name : ::String, "OriginalTypeName",
      xml_read: {name: "OriginalTypeName", kind: :read_text}

    # The version identifier of the Hook that was invoked.
    member type_version_id : ::String, "TypeVersionId",
      xml_read: {name: "TypeVersionId", kind: :read_text}

    # The version identifier of the Hook configuration data that was used
    # during invocation.
    member type_configuration_version_id : ::String, "TypeConfigurationVersionId",
      xml_read: {name: "TypeConfigurationVersionId", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Hook.
    member type_arn : ::String, "TypeArn",
      xml_read: {name: "TypeArn", kind: :read_text}

    # The status of the Hook invocation. The following statuses are
    # possible:
    #
    # - `HOOK_IN_PROGRESS`: The Hook is currently running.
    # - `HOOK_COMPLETE_SUCCEEDED`: The Hook completed successfully.
    # - `HOOK_COMPLETE_FAILED`: The Hook completed but failed validation.
    # - `HOOK_FAILED`: The Hook encountered an error during execution.
    member status : (AWS::CloudFormation::HookStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # A message that provides additional details about the Hook invocation
    # status.
    member hook_status_reason : ::String, "HookStatusReason",
      xml_read: {name: "HookStatusReason", kind: :read_text}

    # The timestamp when the Hook was invoked.
    member invoked_at : ::Time, "InvokedAt",
      xml_read: {name: "InvokedAt", kind: :read_time}

    # Information about the target of the Hook invocation.
    member target : AWS::CloudFormation::HookTarget, "Target",
      xml_read: {name: "Target", kind: :struct}

    # A list of objects with additional information and guidance that can
    # help you resolve a failed Hook invocation.
    member annotations : ::Array(AWS::CloudFormation::Annotation), "Annotations",
      xml_read: {name: "Annotations", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The input for the GetStackPolicy action.
  class GetStackPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique stack ID that's associated with the stack whose
    # policy you want to get.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    define_shape_methods
  end

  # The output for the GetStackPolicy action.
  class GetStackPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Structure that contains the stack policy body. For more information,
    # see [Prevent updates to stack
    # resources](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/protect-stack-resources.html)
    # in the *CloudFormation User Guide*.
    member stack_policy_body : ::String, "StackPolicyBody",
      xml_read: {name: "StackPolicyBody", kind: :read_text}

    define_shape_methods
  end

  # The input for a GetTemplate action.
  class GetTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name or the unique stack ID that's associated with the stack,
    # which aren't always interchangeable:
    #
    # - Running stacks: You can specify either the stack's name or its
    #   unique stack ID.
    # - Deleted stacks: You must specify the unique stack ID.
    member stack_name : ::String, "StackName",
      query: {key: "StackName", kind: :scalar}

    # The name or Amazon Resource Name (ARN) of a change set for which
    # CloudFormation returns the associated template. If you specify a name,
    # you must also specify the `StackName`.
    member change_set_name : ::String, "ChangeSetName",
      query: {key: "ChangeSetName", kind: :scalar}

    # For templates that include transforms, the stage of the template that
    # CloudFormation returns. To get the user-submitted template, specify
    # `Original`. To get the template after CloudFormation has processed all
    # transforms, specify `Processed`.
    #
    # If the template doesn't include transforms, `Original` and `Processed`
    # return the same template. By default, CloudFormation specifies
    # `Processed`.
    member template_stage : (AWS::CloudFormation::TemplateStage | ::String), "TemplateStage",
      query: {key: "TemplateStage", kind: :scalar}

    define_shape_methods
  end

  # The output for GetTemplate action.
  class GetTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Structure that contains the template body.
    #
    # CloudFormation returns the same template that was used when the stack
    # was created.
    member template_body : ::String, "TemplateBody",
      xml_read: {name: "TemplateBody", kind: :read_text}

    # The stage of the template that you can retrieve. For stacks, the
    # `Original` and `Processed` templates are always available. For change
    # sets, the `Original` template is always available. After
    # CloudFormation finishes creating the change set, the `Processed`
    # template becomes available.
    member stages_available : ::Array((AWS::CloudFormation::TemplateStage | ::String)), "StagesAvailable",
      xml_read: {name: "StagesAvailable", kind: :list, elem: :enum}

    define_shape_methods
  end

  # The input for the GetTemplateSummary action.
  class GetTemplateSummaryRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Structure that contains the template body with a minimum length of 1
    # byte and a maximum length of 51,200 bytes.
    #
    # Conditional: You must specify only one of the following parameters:
    # `StackName`, `StackSetName`, `TemplateBody`, or `TemplateURL`.
    member template_body : ::String, "TemplateBody",
      query: {key: "TemplateBody", kind: :scalar}

    # The URL of a file that contains the template body. The URL must point
    # to a template (max size: 1 MB) that's located in an Amazon S3 bucket
    # or a Systems Manager document. The location for an Amazon S3 bucket
    # must start with `https://`.
    #
    # Conditional: You must specify only one of the following parameters:
    # `StackName`, `StackSetName`, `TemplateBody`, or `TemplateURL`.
    member template_url : ::String, "TemplateURL",
      query: {key: "TemplateURL", kind: :scalar}

    # The name or the stack ID that's associated with the stack, which
    # aren't always interchangeable. For running stacks, you can specify
    # either the stack's name or its unique stack ID. For deleted stack, you
    # must specify the unique stack ID.
    #
    # Conditional: You must specify only one of the following parameters:
    # `StackName`, `StackSetName`, `TemplateBody`, or `TemplateURL`.
    member stack_name : ::String, "StackName",
      query: {key: "StackName", kind: :scalar}

    # The name or unique ID of the StackSet from which the stack was
    # created.
    #
    # Conditional: You must specify only one of the following parameters:
    # `StackName`, `StackSetName`, `TemplateBody`, or `TemplateURL`.
    member stack_set_name : ::String, "StackSetName",
      query: {key: "StackSetName", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    # Specifies options for the `GetTemplateSummary` API action.
    member template_summary_config : AWS::CloudFormation::TemplateSummaryConfig, "TemplateSummaryConfig",
      query: {key: "TemplateSummaryConfig", kind: :nested}

    define_shape_methods
  end

  # The output for the GetTemplateSummary action.
  class GetTemplateSummaryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of parameter declarations that describe various properties for
    # each parameter.
    member parameters : ::Array(AWS::CloudFormation::ParameterDeclaration), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    # The value that's defined in the `Description` property of the
    # template.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The capabilities found within the template. If your template contains
    # IAM resources, you must specify the `CAPABILITY_IAM` or
    # `CAPABILITY_NAMED_IAM` value for this parameter when you use the
    # CreateStack or UpdateStack actions with your template; otherwise,
    # those actions return an `InsufficientCapabilities` error.
    #
    # For more information, see [Acknowledging IAM resources in
    # CloudFormation
    # templates](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities).
    member capabilities : ::Array((AWS::CloudFormation::Capability | ::String)), "Capabilities",
      xml_read: {name: "Capabilities", kind: :list, elem: :enum}

    # The list of resources that generated the values in the `Capabilities`
    # response element.
    member capabilities_reason : ::String, "CapabilitiesReason",
      xml_read: {name: "CapabilitiesReason", kind: :read_text}

    # A list of all the template resource types that are defined in the
    # template, such as `AWS::EC2::Instance`, `AWS::Dynamo::Table`, and
    # `Custom::MyCustomInstance`.
    member resource_types : ::Array(::String), "ResourceTypes",
      xml_read: {name: "ResourceTypes", kind: :list, elem: :read_text}

    # The Amazon Web Services template format version, which identifies the
    # capabilities of the template.
    member version : ::String, "Version",
      xml_read: {name: "Version", kind: :read_text}

    # The value that's defined for the `Metadata` property of the template.
    member metadata : ::String, "Metadata",
      xml_read: {name: "Metadata", kind: :read_text}

    # A list of the transforms that are declared in the template.
    member declared_transforms : ::Array(::String), "DeclaredTransforms",
      xml_read: {name: "DeclaredTransforms", kind: :list, elem: :read_text}

    # A list of resource identifier summaries that describe the target
    # resources of an import operation and the properties you can provide
    # during the import to identify the target resources. For example,
    # `BucketName` is a possible identifier property for an
    # `AWS::S3::Bucket` resource.
    member resource_identifier_summaries : ::Array(AWS::CloudFormation::ResourceIdentifierSummary), "ResourceIdentifierSummaries",
      xml_read: {name: "ResourceIdentifierSummaries", kind: :list, elem: :struct}

    # An object that contains any warnings returned.
    member warnings : AWS::CloudFormation::Warnings, "Warnings",
      xml_read: {name: "Warnings", kind: :struct}

    define_shape_methods
  end

  class GetTypePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The kind of extension. The only supported value is `RESOURCE`.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type", required: true,
      query: {key: "Type", kind: :scalar}

    # **Required.**
    # The name of the private resource type whose type policy you want to
    # return, for example `MyOrg::Storage::Bucket`.
    member type_name : ::String, "TypeName", required: true,
      query: {key: "TypeName", kind: :scalar}

    define_shape_methods
  end

  class GetTypePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The type policy document, in JSON format. CloudFormation returns the
    # policy in a normalized form, so key order and whitespace might differ
    # from the document that you specified in PutTypePolicy.
    member policy_document : ::String, "PolicyDocument",
      xml_read: {name: "PolicyDocument", kind: :read_text}

    # The ID of the organization in Organizations that the type policy
    # applies to.
    member organization_id : ::String, "OrganizationId",
      xml_read: {name: "OrganizationId", kind: :read_text}

    # The ID of the Amazon Web Services account that owns the resource type
    # and the type policy. This is the management account of the
    # organization.
    member owner_account_id : ::String, "OwnerAccountId",
      xml_read: {name: "OwnerAccountId", kind: :read_text}

    # The date and time when the type policy was created or last updated.
    member updated_at : ::Time, "UpdatedAt",
      xml_read: {name: "UpdatedAt", kind: :read_time}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::HandlerErrorCode, HandlerErrorCode,
    {NotUpdatable, "NotUpdatable", ""},
    {InvalidRequest, "InvalidRequest", ""},
    {AccessDenied, "AccessDenied", ""},
    {InvalidCredentials, "InvalidCredentials", ""},
    {AlreadyExists, "AlreadyExists", ""},
    {NotFound, "NotFound", ""},
    {ResourceConflict, "ResourceConflict", ""},
    {Throttling, "Throttling", ""},
    {ServiceLimitExceeded, "ServiceLimitExceeded", ""},
    {ServiceTimeout, "NotStabilized", ""},
    {GeneralServiceException, "GeneralServiceException", ""},
    {ServiceInternalError, "ServiceInternalError", ""},
    {NetworkFailure, "NetworkFailure", ""},
    {InternalFailure, "InternalFailure", ""},
    {InvalidTypeConfiguration, "InvalidTypeConfiguration", ""},
    {HandlerInternalFailure, "HandlerInternalFailure", ""},
    {NonCompliant, "NonCompliant", ""},
    {Unknown, "Unknown", ""},
    {UnsupportedTarget, "UnsupportedTarget", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::HookCategory, HookCategory,
    {Managed, "MANAGED", ""},
    {Custom, "CUSTOM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::HookFailureMode, HookFailureMode,
    {Fail, "FAIL", ""},
    {Warn, "WARN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::HookInvocationPoint, HookInvocationPoint,
    {PreProvision, "PRE_PROVISION", ""},
  )

  # The specified target doesn't have any requested Hook invocations.
  class HookResultNotFoundException < ServiceError
    query_error
  end

  # A `ListHookResults` call returns a summary of a Hook invocation.
  class HookResultSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier for this Hook invocation result.
    member hook_result_id : ::String, "HookResultId",
      xml_read: {name: "HookResultId", kind: :read_text}

    # The specific point in the provisioning process where the Hook is
    # invoked.
    member invocation_point : (AWS::CloudFormation::HookInvocationPoint | ::String), "InvocationPoint",
      xml_read: {name: "InvocationPoint", kind: :enum}

    # The failure mode of the invocation.
    member failure_mode : (AWS::CloudFormation::HookFailureMode | ::String), "FailureMode",
      xml_read: {name: "FailureMode", kind: :enum}

    # The name of the Hook that was invoked.
    member type_name : ::String, "TypeName",
      xml_read: {name: "TypeName", kind: :read_text}

    # The version of the Hook that was invoked.
    member type_version_id : ::String, "TypeVersionId",
      xml_read: {name: "TypeVersionId", kind: :read_text}

    # The version of the Hook configuration.
    member type_configuration_version_id : ::String, "TypeConfigurationVersionId",
      xml_read: {name: "TypeConfigurationVersionId", kind: :read_text}

    # The status of the Hook invocation. The following statuses are
    # possible:
    #
    # - `HOOK_IN_PROGRESS`: The Hook is currently running.
    # - `HOOK_COMPLETE_SUCCEEDED`: The Hook completed successfully.
    # - `HOOK_COMPLETE_FAILED`: The Hook completed but failed validation.
    # - `HOOK_FAILED`: The Hook encountered an error during execution.
    member status : (AWS::CloudFormation::HookStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # A description of the Hook results status. For example, if the Hook
    # result is in a failed state, this may contain additional information
    # for the failed state.
    member hook_status_reason : ::String, "HookStatusReason",
      xml_read: {name: "HookStatusReason", kind: :read_text}

    # The timestamp when the Hook was invoked.
    #
    # Only shown in responses when the request does not specify `TargetType`
    # and `TargetId` filters.
    member invoked_at : ::Time, "InvokedAt",
      xml_read: {name: "InvokedAt", kind: :read_time}

    # The target type that the Hook was invoked against.
    member target_type : (AWS::CloudFormation::ListHookResultsTargetType | ::String), "TargetType",
      xml_read: {name: "TargetType", kind: :enum}

    # The unique identifier of the Hook invocation target.
    member target_id : ::String, "TargetId",
      xml_read: {name: "TargetId", kind: :read_text}

    # The ARN of the Hook that was invoked.
    member type_arn : ::String, "TypeArn",
      xml_read: {name: "TypeArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the target stack or request token of
    # the Cloud Control API operation.
    #
    # Only shown in responses when the request does not specify `TargetType`
    # and `TargetId` filters.
    member hook_execution_target : ::String, "HookExecutionTarget",
      xml_read: {name: "HookExecutionTarget", kind: :read_text}

    # The category of the Hook, either `MANAGED` or `CUSTOM`.
    member hook_category : (AWS::CloudFormation::HookCategory | ::String), "HookCategory",
      xml_read: {name: "HookCategory", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::HookStatus, HookStatus,
    {HookInProgress, "HOOK_IN_PROGRESS", ""},
    {HookCompleteSucceeded, "HOOK_COMPLETE_SUCCEEDED", ""},
    {HookCompleteFailed, "HOOK_COMPLETE_FAILED", ""},
    {HookFailed, "HOOK_FAILED", ""},
  )

  # The `HookTarget` data type.
  class HookTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The target type.
    member target_type : (AWS::CloudFormation::HookTargetType | ::String), "TargetType", required: true,
      xml_read: {name: "TargetType", kind: :enum}

    # **Required.**
    # The target name, for example, `AWS::S3::Bucket`.
    member target_type_name : ::String, "TargetTypeName", required: true,
      xml_read: {name: "TargetTypeName", kind: :read_text}

    # **Required.**
    # The unique identifier of the Hook invocation target.
    member target_id : ::String, "TargetId", required: true,
      xml_read: {name: "TargetId", kind: :read_text}

    # **Required.**
    # The action that invoked the Hook.
    member action : (AWS::CloudFormation::HookTargetAction | ::String), "Action", required: true,
      xml_read: {name: "Action", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::HookTargetAction, HookTargetAction,
    {Create, "CREATE", ""},
    {Update, "UPDATE", ""},
    {Delete, "DELETE", ""},
    {Import, "IMPORT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::HookTargetType, HookTargetType,
    {Resource, "RESOURCE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::IdentityProvider, IdentityProvider,
    {AwsMarketplace, "AWS_Marketplace", ""},
    {GitHub, "GitHub", ""},
    {Bitbucket, "Bitbucket", ""},
  )

  class ImportStacksToStackSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the StackSet. The name must be unique in the Region where
    # you create your StackSet.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # The IDs of the stacks you are importing into a StackSet. You import up
    # to 10 stacks per StackSet at a time.
    #
    # Specify either `StackIds` or `StackIdsUrl`.
    member stack_ids : ::Array(::String), "StackIds",
      query: {key: "StackIds", kind: :list}

    # The Amazon S3 URL which contains list of stack ids to be inputted.
    #
    # Specify either `StackIds` or `StackIdsUrl`.
    member stack_ids_url : ::String, "StackIdsUrl",
      query: {key: "StackIdsUrl", kind: :scalar}

    # The list of OU ID's to which the imported stacks must be mapped as
    # deployment targets.
    member organizational_unit_ids : ::Array(::String), "OrganizationalUnitIds",
      query: {key: "OrganizationalUnitIds", kind: :list}

    # The user-specified preferences for how CloudFormation performs a
    # StackSet operation.
    #
    # For more information about maximum concurrent accounts and failure
    # tolerance, see [StackSet operation
    # options](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options).
    member operation_preferences : AWS::CloudFormation::StackSetOperationPreferences, "OperationPreferences",
      query: {key: "OperationPreferences", kind: :nested}

    # A unique, user defined, identifier for the StackSet operation.
    member operation_id : ::String, "OperationId",
      query: {key: "OperationId", kind: :scalar}

    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - For service managed StackSets, specify `DELEGATED_ADMIN`.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @operation_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ImportStacksToStackSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier for the StackSet operation.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    define_shape_methods
  end

  # The template contains resources with capabilities that weren't specified
  # in the Capabilities parameter.
  class InsufficientCapabilitiesException < ServiceError
    query_error
  end

  # The specified change set can't be used to update the stack. For example,
  # the change set status might be `CREATE_IN_PROGRESS`, or the stack status
  # might be `UPDATE_IN_PROGRESS`.
  class InvalidChangeSetStatusException < ServiceError
    query_error
  end

  # The specified operation isn't valid.
  class InvalidOperationException < ServiceError
    query_error
  end

  # Error reserved for use by the [CloudFormation
  # CLI](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html).
  # CloudFormation doesn't return this error to users.
  class InvalidStateTransitionException < ServiceError
    query_error
  end

  # The quota for the resource has already been reached.
  #
  # For information about resource and stack limitations, see
  # [CloudFormation
  # quotas](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/cloudformation-limits.html)
  # in the *CloudFormation User Guide*.
  class LimitExceededException < ServiceError
    query_error
  end

  # The input for the ListChangeSets action.
  class ListChangeSetsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or the Amazon Resource Name (ARN) of the stack for which you
    # want to list change sets.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  # The output for the ListChangeSets action.
  class ListChangeSetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `ChangeSetSummary` structures that provides the ID and
    # status of each change set for the specified stack.
    member summaries : ::Array(AWS::CloudFormation::ChangeSetSummary), "Summaries",
      xml_read: {name: "Summaries", kind: :list, elem: :struct}

    # If the output exceeds 1 MB, a string that identifies the next page of
    # change sets. If there is no additional page, this value is `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListExportsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  class ListExportsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The output for the ListExports action.
    member exports : ::Array(AWS::CloudFormation::Export), "Exports",
      xml_read: {name: "Exports", kind: :list, elem: :struct}

    # If the output exceeds 100 exported output values, a string that
    # identifies the next page of exports. If there is no additional page,
    # this value is null.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListGeneratedTemplatesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # If the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can use for the `NextToken`
    # parameter to get the next set of results. By default the
    # `ListGeneratedTemplates` API action will return at most 50 results in
    # each response. The maximum value is 100.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    define_shape_methods
  end

  class ListGeneratedTemplatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of summaries of the generated templates.
    member summaries : ::Array(AWS::CloudFormation::TemplateSummary), "Summaries",
      xml_read: {name: "Summaries", kind: :list, elem: :struct}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call
    # `ListGeneratedTemplates` again and use that value for the `NextToken`
    # parameter. If the request returns all results, `NextToken` is set to
    # an empty string.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListHookResultsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Filters results by target type. Currently, only `CHANGE_SET` and
    # `CLOUD_CONTROL` are supported filter options.
    #
    # Required when `TargetId` is specified and cannot be used otherwise.
    member target_type : (AWS::CloudFormation::ListHookResultsTargetType | ::String), "TargetType",
      query: {key: "TargetType", kind: :scalar}

    # Filters results by the unique identifier of the target the Hook was
    # invoked against.
    #
    # For change sets, this is the change set ARN. When the target is a
    # Cloud Control API operation, this value must be the `HookRequestToken`
    # returned by the Cloud Control API request. For more information on the
    # `HookRequestToken`, see
    # [ProgressEvent](https://docs.aws.amazon.com/cloudcontrolapi/latest/APIReference/API_ProgressEvent.html).
    #
    # Required when `TargetType` is specified and cannot be used otherwise.
    member target_id : ::String, "TargetId",
      query: {key: "TargetId", kind: :scalar}

    # Filters results by the ARN of the Hook. Can be used alone or in
    # combination with `Status`.
    member type_arn : ::String, "TypeArn",
      query: {key: "TypeArn", kind: :scalar}

    # Filters results by the status of Hook invocations. Can only be used in
    # combination with `TypeArn`. Valid values are:
    #
    # - `HOOK_IN_PROGRESS`: The Hook is currently running.
    # - `HOOK_COMPLETE_SUCCEEDED`: The Hook completed successfully.
    # - `HOOK_COMPLETE_FAILED`: The Hook completed but failed validation.
    # - `HOOK_FAILED`: The Hook encountered an error during execution.
    member status : (AWS::CloudFormation::HookStatus | ::String), "Status",
      query: {key: "Status", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # Filters results by Hook category. Can be used alone or with a
    # `CHANGE_SET` target. Can't be used with `TypeArn` or `Status`. Valid
    # values are:
    #
    # MANAGED
    #
    # Results from Hooks managed by Amazon Web Services.
    #
    # CUSTOM
    #
    # Results from all other Hooks, including Amazon Web Services published
    # Hooks that you activate.
    member hook_category : (AWS::CloudFormation::HookCategory | ::String), "HookCategory",
      query: {key: "HookCategory", kind: :scalar}

    define_shape_methods
  end

  class ListHookResultsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The target type.
    member target_type : (AWS::CloudFormation::ListHookResultsTargetType | ::String), "TargetType",
      xml_read: {name: "TargetType", kind: :enum}

    # The unique identifier of the Hook invocation target.
    member target_id : ::String, "TargetId",
      xml_read: {name: "TargetId", kind: :read_text}

    # A list of `HookResultSummary` structures that provides the status and
    # Hook status reason for each Hook invocation for the specified target.
    member hook_results : ::Array(AWS::CloudFormation::HookResultSummary), "HookResults",
      xml_read: {name: "HookResults", kind: :list, elem: :struct}

    # Pagination token, `null` or empty if no more results.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ListHookResultsTargetType, ListHookResultsTargetType,
    {ChangeSet, "CHANGE_SET", ""},
    {Stack, "STACK", ""},
    {Resource, "RESOURCE", ""},
    {CloudControl, "CLOUD_CONTROL", ""},
  )

  class ListImportsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the exported output value. CloudFormation returns the
    # stack names that are importing this value.
    member export_name : ::String, "ExportName", required: true,
      query: {key: "ExportName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  class ListImportsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of stack names that are importing the specified exported output
    # value.
    member imports : ::Array(::String), "Imports",
      xml_read: {name: "Imports", kind: :list, elem: :read_text}

    # A string that identifies the next page of exports. If there is no
    # additional page, this value is null.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListResourceScanRelatedResourcesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource scan.
    member resource_scan_id : ::String, "ResourceScanId", required: true,
      query: {key: "ResourceScanId", kind: :scalar}

    # **Required.**
    # The list of resources for which you want to get the related resources.
    # Up to 100 resources can be provided.
    member resources : ::Array(AWS::CloudFormation::ScannedResourceIdentifier), "Resources", required: true,
      query: {key: "Resources", kind: :list}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # If the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can use for the `NextToken`
    # parameter to get the next set of results. By default the
    # `ListResourceScanRelatedResources` API action will return up to 100
    # results in each response. The maximum value is 100.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    define_shape_methods
  end

  class ListResourceScanRelatedResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # List of up to `MaxResults` resources in the specified resource scan
    # related to the specified resources.
    member related_resources : ::Array(AWS::CloudFormation::ScannedResource), "RelatedResources",
      xml_read: {name: "RelatedResources", kind: :list, elem: :struct}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call
    # `ListResourceScanRelatedResources` again and use that value for the
    # `NextToken` parameter. If the request returns all results, `NextToken`
    # is set to an empty string.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListResourceScanResourcesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource scan.
    member resource_scan_id : ::String, "ResourceScanId", required: true,
      query: {key: "ResourceScanId", kind: :scalar}

    # If specified, the returned resources will have the specified resource
    # identifier (or one of them in the case where the resource has multiple
    # identifiers).
    member resource_identifier : ::String, "ResourceIdentifier",
      query: {key: "ResourceIdentifier", kind: :scalar}

    # If specified, the returned resources will be of any of the resource
    # types with the specified prefix.
    member resource_type_prefix : ::String, "ResourceTypePrefix",
      query: {key: "ResourceTypePrefix", kind: :scalar}

    # If specified, the returned resources will have a matching tag key.
    member tag_key : ::String, "TagKey",
      query: {key: "TagKey", kind: :scalar}

    # If specified, the returned resources will have a matching tag value.
    member tag_value : ::String, "TagValue",
      query: {key: "TagValue", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # If the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can use for the `NextToken`
    # parameter to get the next set of results. By default the
    # `ListResourceScanResources` API action will return at most 100 results
    # in each response. The maximum value is 100.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    define_shape_methods
  end

  class ListResourceScanResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # List of up to `MaxResults` resources in the specified resource scan
    # that match all of the specified filters.
    member resources : ::Array(AWS::CloudFormation::ScannedResource), "Resources",
      xml_read: {name: "Resources", kind: :list, elem: :struct}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call
    # `ListResourceScanResources` again and use that value for the
    # `NextToken` parameter. If the request returns all results, `NextToken`
    # is set to an empty string.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListResourceScansRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # If the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can use for the `NextToken`
    # parameter to get the next set of results. The default value is 10. The
    # maximum value is 100.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    # The scan type that you want to get summary information about. The
    # default is `FULL`.
    member scan_type_filter : (AWS::CloudFormation::ScanType | ::String), "ScanTypeFilter",
      query: {key: "ScanTypeFilter", kind: :scalar}

    define_shape_methods
  end

  class ListResourceScansResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The list of scans returned.
    member resource_scan_summaries : ::Array(AWS::CloudFormation::ResourceScanSummary), "ResourceScanSummaries",
      xml_read: {name: "ResourceScanSummaries", kind: :list, elem: :struct}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call
    # `ListResourceScans` again and use that value for the `NextToken`
    # parameter. If the request returns all results, `NextToken` is set to
    # an empty string.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListStackInstanceResourceDriftsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet that you want to list drifted
    # resources for.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    # The resource drift status of the stack instance.
    #
    # - `DELETED`: The resource differs from its expected template
    #   configuration in that the resource has been deleted.
    # - `MODIFIED`: One or more resource properties differ from their
    #   expected template values.
    # - `IN_SYNC`: The resource's actual configuration matches its expected
    #   template configuration.
    # - `NOT_CHECKED`: CloudFormation doesn't currently return this value.
    member stack_instance_resource_drift_statuses : ::Array((AWS::CloudFormation::StackResourceDriftStatus | ::String)), "StackInstanceResourceDriftStatuses",
      query: {key: "StackInstanceResourceDriftStatuses", kind: :list}

    # **Required.**
    # The name of the Amazon Web Services account that you want to list
    # resource drifts for.
    member stack_instance_account : ::String, "StackInstanceAccount", required: true,
      query: {key: "StackInstanceAccount", kind: :scalar}

    # **Required.**
    # The name of the Region where you want to list resource drifts.
    member stack_instance_region : ::String, "StackInstanceRegion", required: true,
      query: {key: "StackInstanceRegion", kind: :scalar}

    # **Required.**
    # The unique ID of the drift operation.
    member operation_id : ::String, "OperationId", required: true,
      query: {key: "OperationId", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods
  end

  class ListStackInstanceResourceDriftsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `StackInstanceResourceDriftsSummary` structures that contain
    # information about the specified stack instances.
    member summaries : ::Array(AWS::CloudFormation::StackInstanceResourceDriftsSummary), "Summaries",
      xml_read: {name: "Summaries", kind: :list, elem: :struct}

    # If the previous paginated request didn't return all of the remaining
    # results, the response object's `NextToken` parameter value is set to a
    # token. To retrieve the next set of results, call this action again and
    # assign that token to the request object's `NextToken` parameter. If
    # there are no remaining results, the previous response object's
    # `NextToken` parameter is set to `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListStackInstancesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet that you want to list stack
    # instances for.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    # The filter to apply to stack instances
    member filters : ::Array(AWS::CloudFormation::StackInstanceFilter), "Filters",
      query: {key: "Filters", kind: :list}

    # The name of the Amazon Web Services account that you want to list
    # stack instances for.
    member stack_instance_account : ::String, "StackInstanceAccount",
      query: {key: "StackInstanceAccount", kind: :scalar}

    # The name of the Region where you want to list stack instances.
    member stack_instance_region : ::String, "StackInstanceRegion",
      query: {key: "StackInstanceRegion", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods
  end

  class ListStackInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `StackInstanceSummary` structures that contain information
    # about the specified stack instances.
    member summaries : ::Array(AWS::CloudFormation::StackInstanceSummary), "Summaries",
      xml_read: {name: "Summaries", kind: :list, elem: :struct}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call
    # `ListStackInstances` again and assign that token to the request
    # object's `NextToken` parameter. If the request returns all results,
    # `NextToken` is set to `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListStackRefactorActionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID associated with the stack refactor created from the
    # CreateStackRefactor action.
    member stack_refactor_id : ::String, "StackRefactorId", required: true,
      query: {key: "StackRefactorId", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    define_shape_methods
  end

  class ListStackRefactorActionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The stack refactor actions.
    member stack_refactor_actions : ::Array(AWS::CloudFormation::StackRefactorAction), "StackRefactorActions", required: true,
      xml_read: {name: "StackRefactorActions", kind: :list, elem: :struct}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call this
    # action again and assign that token to the request object's `NextToken`
    # parameter. If the request returns all results, `NextToken` is set to
    # `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListStackRefactorsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Execution status to use as a filter. Specify one or more execution
    # status codes to list only stack refactors with the specified execution
    # status codes.
    member execution_status_filter : ::Array((AWS::CloudFormation::StackRefactorExecutionStatus | ::String)), "ExecutionStatusFilter",
      query: {key: "ExecutionStatusFilter", kind: :list}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    define_shape_methods
  end

  class ListStackRefactorsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Provides a summary of a stack refactor, including the following:
    #
    # - `StackRefactorId`
    # - `Status`
    # - `StatusReason`
    # - `ExecutionStatus`
    # - `ExecutionStatusReason`
    # - `Description`
    member stack_refactor_summaries : ::Array(AWS::CloudFormation::StackRefactorSummary), "StackRefactorSummaries", required: true,
      xml_read: {name: "StackRefactorSummaries", kind: :list, elem: :struct}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call this
    # action again and assign that token to the request object's `NextToken`
    # parameter. If the request returns all results, `NextToken` is set to
    # `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # The input for the ListStackResource action.
  class ListStackResourcesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or the unique stack ID that is associated with the stack,
    # which aren't always interchangeable:
    #
    # - Running stacks: You can specify either the stack's name or its
    #   unique stack ID.
    # - Deleted stacks: You must specify the unique stack ID.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  # The output for a ListStackResources action.
  class ListStackResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `StackResourceSummary` structures.
    member stack_resource_summaries : ::Array(AWS::CloudFormation::StackResourceSummary), "StackResourceSummaries",
      xml_read: {name: "StackResourceSummaries", kind: :list, elem: :struct}

    # If the output exceeds 1 MB, a string that identifies the next page of
    # stack resources. If no additional page exists, this value is null.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListStackSetAutoDeploymentTargetsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet that you want to get automatic
    # deployment targets for.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    # Specifies whether you are acting as an account administrator in the
    # organization's management account or as a delegated administrator in a
    # member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods
  end

  class ListStackSetAutoDeploymentTargetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An array of summaries of the deployment targets for the StackSet.
    member summaries : ::Array(AWS::CloudFormation::StackSetAutoDeploymentTargetSummary), "Summaries",
      xml_read: {name: "Summaries", kind: :list, elem: :struct}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call
    # [ListStackSetAutoDeploymentTargets](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ListStackSetAutoDeploymentTargets.html)
    # again and use that value for the `NextToken` parameter. If the request
    # returns all results, `NextToken` is set to an empty string.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListStackSetOperationResultsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet that you want to get operation
    # results for.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # **Required.**
    # The ID of the StackSet operation.
    member operation_id : ::String, "OperationId", required: true,
      query: {key: "OperationId", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    # The filter to apply to operation results.
    member filters : ::Array(AWS::CloudFormation::OperationResultFilter), "Filters",
      query: {key: "Filters", kind: :list}

    define_shape_methods
  end

  class ListStackSetOperationResultsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `StackSetOperationResultSummary` structures that contain
    # information about the specified operation results, for accounts and
    # Amazon Web Services Regions that are included in the operation.
    member summaries : ::Array(AWS::CloudFormation::StackSetOperationResultSummary), "Summaries",
      xml_read: {name: "Summaries", kind: :list, elem: :struct}

    # If the request doesn't return all results, `NextToken` is set to a
    # token. To retrieve the next set of results, call
    # `ListOperationResults` again and assign that token to the request
    # object's `NextToken` parameter. If there are no remaining results,
    # `NextToken` is set to `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListStackSetOperationsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet that you want to get operation
    # summaries for.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods
  end

  class ListStackSetOperationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `StackSetOperationSummary` structures that contain summary
    # information about operations for the specified StackSet.
    member summaries : ::Array(AWS::CloudFormation::StackSetOperationSummary), "Summaries",
      xml_read: {name: "Summaries", kind: :list, elem: :struct}

    # If the request doesn't return all results, `NextToken` is set to a
    # token. To retrieve the next set of results, call
    # `ListOperationResults` again and assign that token to the request
    # object's `NextToken` parameter. If there are no remaining results,
    # `NextToken` is set to `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListStackSetsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    # The status of the StackSets that you want to get summary information
    # about.
    member status : (AWS::CloudFormation::StackSetStatus | ::String), "Status",
      query: {key: "Status", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the management account or as a delegated
    # administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods
  end

  class ListStackSetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `StackSetSummary` structures that contain information about
    # the user's StackSets.
    member summaries : ::Array(AWS::CloudFormation::StackSetSummary), "Summaries",
      xml_read: {name: "Summaries", kind: :list, elem: :struct}

    # If the request doesn't return all of the remaining results,
    # `NextToken` is set to a token. To retrieve the next set of results,
    # call `ListStackInstances` again and assign that token to the request
    # object's `NextToken` parameter. If the request returns all results,
    # `NextToken` is set to `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # The input for ListStacks action.
  class ListStacksRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # Stack status to use as a filter. Specify one or more stack status
    # codes to list only stacks with the specified status codes. For a
    # complete list of stack status codes, see the `StackStatus` parameter
    # of the Stack data type.
    member stack_status_filter : ::Array((AWS::CloudFormation::StackStatus | ::String)), "StackStatusFilter",
      query: {key: "StackStatusFilter", kind: :list}

    define_shape_methods
  end

  # The output for ListStacks action.
  class ListStacksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `StackSummary` structures that contains information about
    # the specified stacks.
    member stack_summaries : ::Array(AWS::CloudFormation::StackSummary), "StackSummaries",
      xml_read: {name: "StackSummaries", kind: :list, elem: :struct}

    # If the output exceeds 1 MB in size, a string that identifies the next
    # page of stacks. If no additional page exists, this value is null.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListTypeRegistrationsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The kind of extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # The name of the extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member type_name : ::String, "TypeName",
      query: {key: "TypeName", kind: :scalar}

    # The Amazon Resource Name (ARN) of the extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member type_arn : ::String, "TypeArn",
      query: {key: "TypeArn", kind: :scalar}

    # The current status of the extension registration request.
    #
    # The default is `IN_PROGRESS`.
    member registration_status_filter : (AWS::CloudFormation::RegistrationStatus | ::String), "RegistrationStatusFilter",
      query: {key: "RegistrationStatusFilter", kind: :scalar}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  class ListTypeRegistrationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of extension registration tokens.
    #
    # Use DescribeTypeRegistration to return detailed information about a
    # type registration request.
    member registration_token_list : ::Array(::String), "RegistrationTokenList",
      xml_read: {name: "RegistrationTokenList", kind: :list, elem: :read_text}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call this
    # action again and assign that token to the request object's `NextToken`
    # parameter. If the request returns all results, `NextToken` is set to
    # `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListTypeVersionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The kind of the extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # The name of the extension for which you want version summary
    # information.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member type_name : ::String, "TypeName",
      query: {key: "TypeName", kind: :scalar}

    # The Amazon Resource Name (ARN) of the extension for which you want
    # version summary information.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member arn : ::String, "Arn",
      query: {key: "Arn", kind: :scalar}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The deprecation status of the extension versions that you want to get
    # summary information about.
    #
    # Valid values include:
    #
    # - `LIVE`: The extension version is registered and can be used in
    #   CloudFormation operations, dependent on its provisioning behavior
    #   and visibility scope.
    # - `DEPRECATED`: The extension version has been deregistered and can no
    #   longer be used in CloudFormation operations.
    #
    # The default is `LIVE`.
    member deprecated_status : (AWS::CloudFormation::DeprecatedStatus | ::String), "DeprecatedStatus",
      query: {key: "DeprecatedStatus", kind: :scalar}

    # The publisher ID of the extension publisher.
    #
    # Extensions published by Amazon aren't assigned a publisher ID.
    member publisher_id : ::String, "PublisherId",
      query: {key: "PublisherId", kind: :scalar}

    define_shape_methods
  end

  class ListTypeVersionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `TypeVersionSummary` structures that contain information
    # about the specified extension's versions.
    member type_version_summaries : ::Array(AWS::CloudFormation::TypeVersionSummary), "TypeVersionSummaries",
      xml_read: {name: "TypeVersionSummaries", kind: :list, elem: :struct}

    # If the request doesn't return all of the remaining results,
    # `NextToken` is set to a token. To retrieve the next set of results,
    # call this action again and assign that token to the request object's
    # `NextToken` parameter. If the request returns all results, `NextToken`
    # is set to `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListTypesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The scope at which the extensions are visible and usable in
    # CloudFormation operations.
    #
    # Valid values include:
    #
    # - `PRIVATE`: Extensions that are visible and usable within this
    #   account and Region. This includes: Private extensions you have
    #   registered in this account and Region.
    # - Public extensions that you have activated in this account and
    #   Region.
    #
    # `PUBLIC`: Extensions that are publicly visible and available to be
    # activated within any Amazon Web Services account. This includes
    # extensions from Amazon Web Services and third-party publishers.
    #
    # The default is `PRIVATE`.
    member visibility : (AWS::CloudFormation::Visibility | ::String), "Visibility",
      query: {key: "Visibility", kind: :scalar}

    # For resource types, the provisioning behavior of the resource type.
    # CloudFormation determines the provisioning type during registration,
    # based on the types of handlers in the schema handler package
    # submitted.
    #
    # Valid values include:
    #
    # - `FULLY_MUTABLE`: The resource type includes an update handler to
    #   process updates to the type during stack update operations.
    # - `IMMUTABLE`: The resource type doesn't include an update handler, so
    #   the type can't be updated and must instead be replaced during stack
    #   update operations.
    # - `NON_PROVISIONABLE`: The resource type doesn't include create, read,
    #   and delete handlers, and therefore can't actually be provisioned.
    #
    # The default is `FULLY_MUTABLE`.
    member provisioning_type : (AWS::CloudFormation::ProvisioningType | ::String), "ProvisioningType",
      query: {key: "ProvisioningType", kind: :scalar}

    # The deprecation status of the extension that you want to get summary
    # information about.
    #
    # Valid values include:
    #
    # - `LIVE`: The extension is registered for use in CloudFormation
    #   operations.
    # - `DEPRECATED`: The extension has been deregistered and can no longer
    #   be used in CloudFormation operations.
    member deprecated_status : (AWS::CloudFormation::DeprecatedStatus | ::String), "DeprecatedStatus",
      query: {key: "DeprecatedStatus", kind: :scalar}

    # The type of extension.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # Filter criteria to use in determining which extensions to return.
    #
    # Filters must be compatible with `Visibility` to return valid results.
    # For example, specifying `AWS_TYPES` for `Category` and `PRIVATE` for
    # `Visibility` returns an empty list of types, but specifying `PUBLIC`
    # for `Visibility` returns the desired list.
    member filters : AWS::CloudFormation::TypeFilters, "Filters",
      query: {key: "Filters", kind: :nested}

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  class ListTypesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `TypeSummary` structures that contain information about the
    # specified extensions.
    member type_summaries : ::Array(AWS::CloudFormation::TypeSummary), "TypeSummaries",
      xml_read: {name: "TypeSummaries", kind: :list, elem: :struct}

    # If the request doesn't return all the remaining results, `NextToken`
    # is set to a token. To retrieve the next set of results, call this
    # action again and assign that token to the request object's `NextToken`
    # parameter. If the request returns all results, `NextToken` is set to
    # `null`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # Contains drift information for a resource property, including actual
  # value, previous deployment value, and drift detection timestamp.
  class LiveResourceDrift
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The configuration value from the previous CloudFormation deployment.
    member previous_value : ::String, "PreviousValue",
      xml_read: {name: "PreviousValue", kind: :read_text}

    # The current live configuration value of the resource property.
    member actual_value : ::String, "ActualValue",
      xml_read: {name: "ActualValue", kind: :read_text}

    # The timestamp when drift was detected for this resource property.
    member drift_detection_timestamp : ::Time, "DriftDetectionTimestamp",
      xml_read: {name: "DriftDetectionTimestamp", kind: :read_time}

    define_shape_methods
  end

  # Contains logging configuration information for an extension.
  class LoggingConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the role that CloudFormation should
    # assume when sending log entries to CloudWatch Logs.
    member log_role_arn : ::String, "LogRoleArn", required: true,
      query: {key: "LogRoleArn", kind: :scalar},
      xml_read: {name: "LogRoleArn", kind: :read_text}

    # **Required.**
    # The Amazon CloudWatch Logs group to which CloudFormation sends error
    # logging information when invoking the extension's handlers.
    member log_group_name : ::String, "LogGroupName", required: true,
      query: {key: "LogGroupName", kind: :scalar},
      xml_read: {name: "LogGroupName", kind: :read_text}

    define_shape_methods
  end

  # Describes whether StackSets performs non-conflicting operations
  # concurrently and queues conflicting operations.
  class ManagedExecution
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # When `true`, CloudFormation performs non-conflicting operations
    # concurrently and queues conflicting operations. After conflicting
    # operations finish, CloudFormation starts queued operations in request
    # order.
    #
    # **Note:**
    #
    # If there are already running or queued operations, CloudFormation
    # queues all incoming operations even if they are non-conflicting.
    #
    # You can't modify your StackSet's execution configuration while there
    # are running or queued operations for that StackSet.
    #
    # When `false` (default), StackSets performs one operation at a time in
    # request order.
    member active : ::Bool, "Active",
      query: {key: "Active", kind: :scalar},
      xml_read: {name: "Active", kind: :read_bool}

    define_shape_methods
  end

  # Contains information about the module from which the resource was
  # created, if the resource was created from a module included in the stack
  # template.
  #
  # For more information about modules, see [Create reusable resource
  # configurations that can be included across templates with CloudFormation
  # modules](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/modules.html)
  # in the *CloudFormation User Guide*.
  class ModuleInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A concatenated list of the module type or types that contains the
    # resource. Module types are listed starting with the inner-most nested
    # module, and separated by `/`.
    #
    # In the following example, the resource was created from a module of
    # type `AWS::First::Example::MODULE`, that's nested inside a parent
    # module of type `AWS::Second::Example::MODULE`.
    #
    # `AWS::First::Example::MODULE/AWS::Second::Example::MODULE`
    member type_hierarchy : ::String, "TypeHierarchy",
      xml_read: {name: "TypeHierarchy", kind: :read_text}

    # A concatenated list of the logical IDs of the module or modules that
    # contains the resource. Modules are listed starting with the inner-most
    # nested module, and separated by `/`.
    #
    # In the following example, the resource was created from a module,
    # `moduleA`, that's nested inside a parent module, `moduleB`.
    #
    # `moduleA/moduleB`
    #
    # For more information, see [Reference module resources in
    # CloudFormation
    # templates](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/module-ref-resources.html)
    # in the *CloudFormation User Guide*.
    member logical_id_hierarchy : ::String, "LogicalIdHierarchy",
      xml_read: {name: "LogicalIdHierarchy", kind: :read_text}

    define_shape_methods
  end

  # The specified name is already in use.
  class NameAlreadyExistsException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::OnFailure, OnFailure,
    {DoNothing, "DO_NOTHING", ""},
    {Rollback, "ROLLBACK", ""},
    {Delete, "DELETE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::OnStackFailure, OnStackFailure,
    {DoNothing, "DO_NOTHING", ""},
    {Rollback, "ROLLBACK", ""},
    {Delete, "DELETE", ""},
  )

  # Contains information about a CloudFormation operation.
  class OperationEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The type of operation.
    member operation_type : (AWS::CloudFormation::OperationType | ::String), "OperationType",
      xml_read: {name: "OperationType", kind: :enum}

    # The unique identifier for the operation.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    define_shape_methods
  end

  # Contains detailed information about an event that occurred during a
  # CloudFormation operation.
  class OperationEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique identifier for this event.
    member event_id : ::String, "EventId",
      xml_read: {name: "EventId", kind: :read_text}

    # The unique ID name of the instance of the stack.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # The unique identifier of the operation this event belongs to.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    # The type of operation.
    member operation_type : (AWS::CloudFormation::OperationType | ::String), "OperationType",
      xml_read: {name: "OperationType", kind: :enum}

    # The current status of the operation.
    member operation_status : (AWS::CloudFormation::BeaconStackOperationStatus | ::String), "OperationStatus",
      xml_read: {name: "OperationStatus", kind: :enum}

    # The type of event.
    member event_type : (AWS::CloudFormation::EventType | ::String), "EventType",
      xml_read: {name: "EventType", kind: :enum}

    # The logical name of the resource as specified in the template.
    member logical_resource_id : ::String, "LogicalResourceId",
      xml_read: {name: "LogicalResourceId", kind: :read_text}

    # The name or unique identifier that corresponds to a physical instance
    # ID of a resource.
    member physical_resource_id : ::String, "PhysicalResourceId",
      xml_read: {name: "PhysicalResourceId", kind: :read_text}

    # Type of resource.
    member resource_type : ::String, "ResourceType",
      xml_read: {name: "ResourceType", kind: :read_text}

    # Time the status was updated.
    member timestamp : ::Time, "Timestamp",
      xml_read: {name: "Timestamp", kind: :read_time}

    # The time when the event started.
    member start_time : ::Time, "StartTime",
      xml_read: {name: "StartTime", kind: :read_time}

    # The time when the event ended.
    member end_time : ::Time, "EndTime",
      xml_read: {name: "EndTime", kind: :read_time}

    # Current status of the resource.
    member resource_status : (AWS::CloudFormation::ResourceStatus | ::String), "ResourceStatus",
      xml_read: {name: "ResourceStatus", kind: :enum}

    # Success or failure message associated with the resource.
    member resource_status_reason : ::String, "ResourceStatusReason",
      xml_read: {name: "ResourceStatusReason", kind: :read_text}

    # The properties used to create the resource.
    member resource_properties : ::String, "ResourceProperties",
      xml_read: {name: "ResourceProperties", kind: :read_text}

    # A unique identifier for the request that initiated this operation.
    member client_request_token : ::String, "ClientRequestToken",
      xml_read: {name: "ClientRequestToken", kind: :read_text}

    # The type name of the Hook that was invoked.
    member hook_type : ::String, "HookType",
      xml_read: {name: "HookType", kind: :read_text}

    # The status of the Hook invocation.
    member hook_status : (AWS::CloudFormation::HookStatus | ::String), "HookStatus",
      xml_read: {name: "HookStatus", kind: :enum}

    # Additional information about the Hook status.
    member hook_status_reason : ::String, "HookStatusReason",
      xml_read: {name: "HookStatusReason", kind: :read_text}

    # The point in the operation lifecycle when the Hook was invoked.
    member hook_invocation_point : (AWS::CloudFormation::HookInvocationPoint | ::String), "HookInvocationPoint",
      xml_read: {name: "HookInvocationPoint", kind: :enum}

    # Specifies how Hook failures are handled.
    member hook_failure_mode : (AWS::CloudFormation::HookFailureMode | ::String), "HookFailureMode",
      xml_read: {name: "HookFailureMode", kind: :enum}

    # Additional status information about the operation.
    member detailed_status : (AWS::CloudFormation::DetailedStatus | ::String), "DetailedStatus",
      xml_read: {name: "DetailedStatus", kind: :enum}

    # Specifies how validation failures are handled.
    member validation_failure_mode : (AWS::CloudFormation::HookFailureMode | ::String), "ValidationFailureMode",
      xml_read: {name: "ValidationFailureMode", kind: :enum}

    # The name of the validation that was performed.
    member validation_name : ::String, "ValidationName",
      xml_read: {name: "ValidationName", kind: :read_text}

    # The status of the validation.
    member validation_status : (AWS::CloudFormation::ValidationStatus | ::String), "ValidationStatus",
      xml_read: {name: "ValidationStatus", kind: :enum}

    # Additional information about the validation status.
    member validation_status_reason : ::String, "ValidationStatusReason",
      xml_read: {name: "ValidationStatusReason", kind: :read_text}

    # The path within the resource where the validation was applied.
    member validation_path : ::String, "ValidationPath",
      xml_read: {name: "ValidationPath", kind: :read_text}

    define_shape_methods
  end

  # The specified operation ID already exists.
  class OperationIdAlreadyExistsException < ServiceError
    query_error
  end

  # Another operation is currently in progress for this StackSet. Only one
  # operation can be performed for a stack set at a given time.
  class OperationInProgressException < ServiceError
    query_error
  end

  # The specified ID refers to an operation that doesn't exist.
  class OperationNotFoundException < ServiceError
    query_error
  end

  # The status that operation results are filtered by.
  class OperationResultFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The type of filter to apply.
    member name : (AWS::CloudFormation::OperationResultFilterName | ::String), "Name",
      query: {key: "Name", kind: :scalar}

    # The value to filter by.
    member values : ::String, "Values",
      query: {key: "Values", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::OperationResultFilterName, OperationResultFilterName,
    {OperationResultStatus, "OPERATION_RESULT_STATUS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::OperationStatus, OperationStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # Error reserved for use by the [CloudFormation
  # CLI](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html).
  # CloudFormation doesn't return this error to users.
  class OperationStatusCheckFailedException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::OperationType, OperationType,
    {CreateStack, "CREATE_STACK", ""},
    {UpdateStack, "UPDATE_STACK", ""},
    {DeleteStack, "DELETE_STACK", ""},
    {ContinueRollback, "CONTINUE_ROLLBACK", ""},
    {Rollback, "ROLLBACK", ""},
    {CreateChangeset, "CREATE_CHANGESET", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::OrganizationStatus, OrganizationStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {DisabledPermanently, "DISABLED_PERMANENTLY", ""},
  )

  # The `Output` data type.
  class Output
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The key associated with the output.
    member output_key : ::String, "OutputKey",
      xml_read: {name: "OutputKey", kind: :read_text}

    # The value associated with the output.
    member output_value : ::String, "OutputValue",
      xml_read: {name: "OutputValue", kind: :read_text}

    # User defined description associated with the output.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The name of the export associated with the output.
    member export_name : ::String, "ExportName",
      xml_read: {name: "ExportName", kind: :read_text}

    define_shape_methods
  end

  # The `Parameter` data type.
  class Parameter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The key associated with the parameter. If you don't specify a key and
    # value for a particular parameter, CloudFormation uses the default
    # value that's specified in your template.
    member parameter_key : ::String, "ParameterKey",
      query: {key: "ParameterKey", kind: :scalar},
      xml_read: {name: "ParameterKey", kind: :read_text}

    # The input value associated with the parameter.
    member parameter_value : ::String, "ParameterValue",
      query: {key: "ParameterValue", kind: :scalar},
      xml_read: {name: "ParameterValue", kind: :read_text}

    # During a stack update, use the existing parameter value that the stack
    # is using for a given parameter key. If you specify `true`, do not
    # specify a parameter value.
    member use_previous_value : ::Bool, "UsePreviousValue",
      query: {key: "UsePreviousValue", kind: :scalar},
      xml_read: {name: "UsePreviousValue", kind: :read_bool}

    # Read-only. The value that corresponds to a Systems Manager parameter
    # key. This field is returned only for Systems Manager parameter types
    # in the template. For more information, see [Specify existing resources
    # at runtime with CloudFormation-supplied parameter
    # types](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/cloudformation-supplied-parameter-types.html)
    # in the *CloudFormation User Guide*.
    member resolved_value : ::String, "ResolvedValue",
      query: {key: "ResolvedValue", kind: :scalar},
      xml_read: {name: "ResolvedValue", kind: :read_text}

    define_shape_methods
  end

  # A set of criteria that CloudFormation uses to validate parameter values.
  # Although other constraints might be defined in the stack template,
  # CloudFormation returns only the `AllowedValues` property.
  class ParameterConstraints
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of values that are permitted for a parameter.
    member allowed_values : ::Array(::String), "AllowedValues",
      xml_read: {name: "AllowedValues", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The `ParameterDeclaration` data type.
  class ParameterDeclaration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name that's associated with the parameter.
    member parameter_key : ::String, "ParameterKey",
      xml_read: {name: "ParameterKey", kind: :read_text}

    # The default value of the parameter.
    member default_value : ::String, "DefaultValue",
      xml_read: {name: "DefaultValue", kind: :read_text}

    # The type of parameter.
    member parameter_type : ::String, "ParameterType",
      xml_read: {name: "ParameterType", kind: :read_text}

    # Flag that indicates whether the parameter value is shown as plain text
    # in logs and in the Amazon Web Services Management Console.
    member no_echo : ::Bool, "NoEcho",
      xml_read: {name: "NoEcho", kind: :read_bool}

    # The description that's associate with the parameter.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The criteria that CloudFormation uses to validate parameter values.
    member parameter_constraints : AWS::CloudFormation::ParameterConstraints, "ParameterConstraints",
      xml_read: {name: "ParameterConstraints", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::PermissionModels, PermissionModels,
    {ServiceManaged, "SERVICE_MANAGED", ""},
    {SelfManaged, "SELF_MANAGED", ""},
  )

  # Context information that enables CloudFormation to uniquely identify a
  # resource. CloudFormation uses context key-value pairs in cases where a
  # resource's logical and physical IDs aren't enough to uniquely identify
  # that resource. Each context key-value pair specifies a resource that
  # contains the targeted resource.
  class PhysicalResourceIdContextKeyValuePair
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The resource context key.
    member key : ::String, "Key", required: true,
      xml_read: {name: "Key", kind: :read_text}

    # **Required.**
    # The resource context value.
    member value : ::String, "Value", required: true,
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::PolicyAction, PolicyAction,
    {Delete, "Delete", ""},
    {Retain, "Retain", ""},
    {Snapshot, "Snapshot", ""},
    {ReplaceAndDelete, "ReplaceAndDelete", ""},
    {ReplaceAndRetain, "ReplaceAndRetain", ""},
    {ReplaceAndSnapshot, "ReplaceAndSnapshot", ""},
  )

  # Information about a resource property whose actual value differs from
  # its expected value, as defined in the stack template and any values
  # specified as template parameters. These will be present only for
  # resources whose `StackResourceDriftStatus` is `MODIFIED`. For more
  # information, see [Detect unmanaged configuration changes to stacks and
  # resources with drift
  # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html).
  class PropertyDifference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The fully-qualified path to the resource property.
    member property_path : ::String, "PropertyPath", required: true,
      xml_read: {name: "PropertyPath", kind: :read_text}

    # **Required.**
    # The expected property value of the resource property, as defined in
    # the stack template and any values specified as template parameters.
    member expected_value : ::String, "ExpectedValue", required: true,
      xml_read: {name: "ExpectedValue", kind: :read_text}

    # **Required.**
    # The actual property value of the resource property.
    member actual_value : ::String, "ActualValue", required: true,
      xml_read: {name: "ActualValue", kind: :read_text}

    # **Required.**
    # The type of property difference.
    #
    # - `ADD`: A value has been added to a resource property that's an array
    #   or list data type.
    # - `REMOVE`: The property has been removed from the current resource
    #   configuration.
    # - `NOT_EQUAL`: The current property value differs from its expected
    #   value (as defined in the stack template and any values specified as
    #   template parameters).
    member difference_type : (AWS::CloudFormation::DifferenceType | ::String), "DifferenceType", required: true,
      xml_read: {name: "DifferenceType", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ProvisioningType, ProvisioningType,
    {NonProvisionable, "NON_PROVISIONABLE", ""},
    {Immutable, "IMMUTABLE", ""},
    {FullyMutable, "FULLY_MUTABLE", ""},
  )

  class PublishTypeRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The type of the extension.
    #
    # Conditional: You must specify `Arn`, or `TypeName` and `Type`.
    member type_ : (AWS::CloudFormation::ThirdPartyType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # The Amazon Resource Name (ARN) of the extension.
    #
    # Conditional: You must specify `Arn`, or `TypeName` and `Type`.
    member arn : ::String, "Arn",
      query: {key: "Arn", kind: :scalar}

    # The name of the extension.
    #
    # Conditional: You must specify `Arn`, or `TypeName` and `Type`.
    member type_name : ::String, "TypeName",
      query: {key: "TypeName", kind: :scalar}

    # The version number to assign to this version of the extension.
    #
    # Use the following format, and adhere to semantic versioning when
    # assigning a version number to your extension:
    #
    # `MAJOR.MINOR.PATCH`
    #
    # For more information, see [Semantic Versioning
    # 2.0.0](https://semver.org/).
    #
    # If you don't specify a version number, CloudFormation increments the
    # version number by one minor version release.
    #
    # You cannot specify a version number the first time you publish a type.
    # CloudFormation automatically sets the first version number to be
    # `1.0.0`.
    member public_version_number : ::String, "PublicVersionNumber",
      query: {key: "PublicVersionNumber", kind: :scalar}

    define_shape_methods
  end

  class PublishTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) assigned to the public extension upon
    # publication.
    member public_type_arn : ::String, "PublicTypeArn",
      xml_read: {name: "PublicTypeArn", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::PublisherStatus, PublisherStatus,
    {Verified, "VERIFIED", ""},
    {Unverified, "UNVERIFIED", ""},
  )

  class PutTypePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The kind of extension. The only supported value is `RESOURCE`.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type", required: true,
      query: {key: "Type", kind: :scalar}

    # **Required.**
    # The name of the private resource type to share, for example
    # `MyOrg::Storage::Bucket`. The resource type must be registered in the
    # management account in the current Region and must not be deprecated.
    member type_name : ::String, "TypeName", required: true,
      query: {key: "TypeName", kind: :scalar}

    # **Required.**
    # The type policy document, in JSON format, that specifies which
    # accounts in your organization can use the resource type. The document
    # can be up to 8,192 characters.
    #
    # Each statement's `Resource` must be exactly the unversioned ARN of the
    # resource type, for example
    # `arn:aws:cloudformation:us-east-1:123456789012:type/resource/MyOrg-Storage-Bucket`,
    # with no version ID and no trailing wildcard. For the full list of
    # policy requirements, see PutTypePolicy.
    member policy_document : ::String, "PolicyDocument", required: true,
      query: {key: "PolicyDocument", kind: :scalar}

    define_shape_methods
  end

  class PutTypePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class RecordHandlerProgressRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # Reserved for use by the [CloudFormation
    # CLI](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html).
    member bearer_token : ::String, "BearerToken", required: true,
      query: {key: "BearerToken", kind: :scalar}

    # **Required.**
    # Reserved for use by the [CloudFormation
    # CLI](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html).
    member operation_status : (AWS::CloudFormation::OperationStatus | ::String), "OperationStatus", required: true,
      query: {key: "OperationStatus", kind: :scalar}

    # Reserved for use by the [CloudFormation
    # CLI](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html).
    member current_operation_status : (AWS::CloudFormation::OperationStatus | ::String), "CurrentOperationStatus",
      query: {key: "CurrentOperationStatus", kind: :scalar}

    # Reserved for use by the [CloudFormation
    # CLI](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html).
    member status_message : ::String, "StatusMessage",
      query: {key: "StatusMessage", kind: :scalar}

    # Reserved for use by the [CloudFormation
    # CLI](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html).
    member error_code : (AWS::CloudFormation::HandlerErrorCode | ::String), "ErrorCode",
      query: {key: "ErrorCode", kind: :scalar}

    # Reserved for use by the [CloudFormation
    # CLI](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html).
    member resource_model : ::String, "ResourceModel",
      query: {key: "ResourceModel", kind: :scalar}

    # Reserved for use by the [CloudFormation
    # CLI](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html).
    member client_request_token : ::String, "ClientRequestToken",
      query: {key: "ClientRequestToken", kind: :scalar}

    define_shape_methods
  end

  class RecordHandlerProgressResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::RegionConcurrencyType, RegionConcurrencyType,
    {Sequential, "SEQUENTIAL", ""},
    {Parallel, "PARALLEL", ""},
  )

  # Provides visibility into the stack instances deployment stage for a
  # single Region, including per-stack-instance progress counts and a
  # completion percentage for that Region.
  class RegionalStackInstancesDeployment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status of the stack instances deployment stage can be one of the
    # following values:
    #
    # - `NOT_APPLICABLE`: The operation does not deploy stack instances,
    #   such as a drift detection operation.
    # - `NOT_STARTED`: Stack instances deployment has not started. The
    #   operation is still provisioning roles, has not begun, or failed
    #   before this stage was reached.
    # - `IN_PROGRESS`: At least one stack instance has started deploying.
    # - `SUCCEEDED`: Deployment finished and succeeded for all stack
    #   instances that were not skipped.
    # - `PARTIAL_SUCCESS`: Deployment finished with a mix of succeeded,
    #   failed, and canceled stack instances.
    # - `FAILED`: Deployment finished and every stack instance that was not
    #   skipped failed or was canceled.
    member status : (AWS::CloudFormation::StageStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The number of stack instances that deployed successfully in this
    # Region.
    member succeeded_stack_instances_count : ::Int32, "SucceededStackInstancesCount",
      xml_read: {name: "SucceededStackInstancesCount", kind: :read_i32}

    # The number of stack instances that failed to deploy in this Region.
    member failed_stack_instances_count : ::Int32, "FailedStackInstancesCount",
      xml_read: {name: "FailedStackInstancesCount", kind: :read_i32}

    # The number of stack instances in this Region that have reached a final
    # state. This count includes stack instances that succeeded, failed,
    # were skipped, or were canceled.
    member completed_stack_instances_count : ::Int32, "CompletedStackInstancesCount",
      xml_read: {name: "CompletedStackInstancesCount", kind: :read_i32}

    # The number of stack instances in this Region that have not reached a
    # final state. This is the total number of stack instances in this
    # Region minus the completed count.
    member pending_stack_instances_count : ::Int32, "PendingStackInstancesCount",
      xml_read: {name: "PendingStackInstancesCount", kind: :read_i32}

    # The number of stack instances in this Region that were canceled
    # because the operation exceeded its failure tolerance or was stopped.
    member cancelled_stack_instances_count : ::Int32, "CancelledStackInstancesCount",
      xml_read: {name: "CancelledStackInstancesCount", kind: :read_i32}

    # The number of stack instances in this Region that were skipped because
    # role provisioning failed for their target account.
    member skipped_stack_instances_count : ::Int32, "SkippedStackInstancesCount",
      xml_read: {name: "SkippedStackInstancesCount", kind: :read_i32}

    # The total number of stack instances targeted by this operation in this
    # Region.
    member total_stack_instances_count : ::Int32, "TotalStackInstancesCount",
      xml_read: {name: "TotalStackInstancesCount", kind: :read_i32}

    # The percentage of stack instances in this Region that have reached a
    # final state.
    member percentage_completed : ::Float64, "PercentageCompleted",
      xml_read: {name: "PercentageCompleted", kind: :read_f64}

    define_shape_methods
  end

  # Contains the progress information for the individual stages of a
  # StackSet operation in a single Region. Currently reports the stack
  # instances deployment stage for the Region.
  class RegionalStages
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The progress detail for the stack instances deployment stage in this
    # Region.
    member regional_stack_instances_deployment : AWS::CloudFormation::RegionalStackInstancesDeployment, "RegionalStackInstancesDeployment",
      xml_read: {name: "RegionalStackInstancesDeployment", kind: :struct}

    define_shape_methods
  end

  # Contains the progress detail for a single Region of a StackSet
  # operation. This information is returned only by
  # DescribeStackSetOperation.
  class RegionalStatusDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The progress information for the individual stages of the operation in
    # this Region.
    member stages : AWS::CloudFormation::RegionalStages, "Stages",
      xml_read: {name: "Stages", kind: :struct}

    define_shape_methods
  end

  class RegisterPublisherRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Whether you accept the [Terms and
    # Conditions](https://cloudformation-registry-documents.s3.amazonaws.com/Terms_and_Conditions_for_AWS_CloudFormation_Registry_Publishers.pdf)
    # for publishing extensions in the CloudFormation registry. You must
    # accept the terms and conditions in order to register to publish public
    # extensions to the CloudFormation registry.
    #
    # The default is `false`.
    member accept_terms_and_conditions : ::Bool, "AcceptTermsAndConditions",
      query: {key: "AcceptTermsAndConditions", kind: :scalar}

    # If you are using a Bitbucket or GitHub account for identity
    # verification, the Amazon Resource Name (ARN) for your connection to
    # that account.
    #
    # For more information, see [Prerequisite: Registering your account to
    # publish CloudFormation
    # extensions](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html#publish-extension-prereqs)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    member connection_arn : ::String, "ConnectionArn",
      query: {key: "ConnectionArn", kind: :scalar}

    define_shape_methods
  end

  class RegisterPublisherResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID assigned this account by CloudFormation for publishing
    # extensions.
    member publisher_id : ::String, "PublisherId",
      xml_read: {name: "PublisherId", kind: :read_text}

    define_shape_methods
  end

  class RegisterTypeRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The kind of extension.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # **Required.**
    # The name of the extension being registered.
    #
    # We suggest that extension names adhere to the following patterns:
    #
    # - For resource types, `company_or_organization::service::type`.
    # - For modules, `company_or_organization::service::type::MODULE`.
    # - For Hooks, `MyCompany::Testing::MyTestHook`.
    #
    # **Note:**
    #
    # The following organization namespaces are reserved and can't be used
    # in your extension names:
    #
    # - `Alexa`
    # - `AMZN`
    # - `Amazon`
    # - `AWS`
    # - `Custom`
    # - `Dev`
    member type_name : ::String, "TypeName", required: true,
      query: {key: "TypeName", kind: :scalar}

    # **Required.**
    # A URL to the S3 bucket that contains the extension project package
    # that contains the necessary files for the extension you want to
    # register.
    #
    # For information about generating a schema handler package for the
    # extension you want to register, see
    # [submit](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-cli-submit.html)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    #
    # **Note:**
    #
    # The user registering the extension must be able to access the package
    # in the S3 bucket. That's, the user needs to have
    # [GetObject](https://docs.aws.amazon.com/AmazonS3/latest/API/API_GetObject.html)
    # permissions for the schema handler package. For more information, see
    # [Actions, Resources, and Condition Keys for Amazon
    # S3](https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazons3.html)
    # in the *Identity and Access Management User Guide*.
    member schema_handler_package : ::String, "SchemaHandlerPackage", required: true,
      query: {key: "SchemaHandlerPackage", kind: :scalar}

    # Specifies logging configuration information for an extension.
    member logging_config : AWS::CloudFormation::LoggingConfig, "LoggingConfig",
      query: {key: "LoggingConfig", kind: :nested}

    # The Amazon Resource Name (ARN) of the IAM role for CloudFormation to
    # assume when invoking the extension.
    #
    # For CloudFormation to assume the specified execution role, the role
    # must contain a trust relationship with the CloudFormation service
    # principal (`resources.cloudformation.amazonaws.com`). For more
    # information about adding trust relationships, see [Modifying a role
    # trust
    # policy](https://docs.aws.amazon.com/IAM/latest/UserGuide/roles-managingrole-editing-console.html#roles-managingrole_edit-trust-policy)
    # in the *Identity and Access Management User Guide*.
    #
    # If your extension calls Amazon Web Services APIs in any of its
    # handlers, you must create an *[IAM execution
    # role](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)*
    # that includes the necessary permissions to call those Amazon Web
    # Services APIs, and provision that execution role in your account. When
    # CloudFormation needs to invoke the resource type handler,
    # CloudFormation assumes this execution role to create a temporary
    # session token, which it then passes to the resource type handler,
    # thereby supplying your resource type with the appropriate credentials.
    member execution_role_arn : ::String, "ExecutionRoleArn",
      query: {key: "ExecutionRoleArn", kind: :scalar}

    # A unique identifier that acts as an idempotency key for this
    # registration request. Specifying a client request token prevents
    # CloudFormation from generating more than one version of an extension
    # from the same registration request, even if the request is submitted
    # multiple times.
    member client_request_token : ::String, "ClientRequestToken",
      query: {key: "ClientRequestToken", kind: :scalar}

    define_shape_methods
  end

  class RegisterTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier for this registration request.
    #
    # Use this registration token when calling DescribeTypeRegistration,
    # which returns information about the status and IDs of the extension
    # registration.
    member registration_token : ::String, "RegistrationToken",
      xml_read: {name: "RegistrationToken", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::RegistrationStatus, RegistrationStatus,
    {Complete, "COMPLETE", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::RegistryType, RegistryType,
    {Resource, "RESOURCE", ""},
    {Module, "MODULE", ""},
    {Hook, "HOOK", ""},
  )

  # The input for the RemoveAlias action.
  class RemoveAliasRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The alias name to remove.
    member alias_name : ::String, "AliasName", required: true,
      query: {key: "AliasName", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::Replacement, Replacement,
    {True, "True", ""},
    {False, "False", ""},
    {Conditional, "Conditional", ""},
  )

  # For extensions that are modules, a public third-party extension that
  # must be activated in your account in order for the module itself to be
  # activated.
  #
  # For more information, see [Requirements for activating third-party
  # public
  # modules](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/module-versioning.html#requirements-for-modules)
  # in the *CloudFormation User Guide*.
  class RequiredActivatedType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An alias assigned to the public extension, in this account and Region.
    # If you specify an alias for the extension, CloudFormation treats the
    # alias as the extension type name within this account and Region. You
    # must use the alias to refer to the extension in your templates, API
    # calls, and CloudFormation console.
    member type_name_alias : ::String, "TypeNameAlias",
      xml_read: {name: "TypeNameAlias", kind: :read_text}

    # The type name of the public extension.
    #
    # If you specified a `TypeNameAlias` when enabling the extension in this
    # account and Region, CloudFormation treats that alias as the
    # extension's type name within the account and Region, not the type name
    # of the public extension. For more information, see [Use aliases to
    # refer to
    # extensions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-alias)
    # in the *CloudFormation User Guide*.
    member original_type_name : ::String, "OriginalTypeName",
      xml_read: {name: "OriginalTypeName", kind: :read_text}

    # The publisher ID of the extension publisher.
    member publisher_id : ::String, "PublisherId",
      xml_read: {name: "PublisherId", kind: :read_text}

    # A list of the major versions of the extension type that the macro
    # supports.
    member supported_major_versions : ::Array(::Int32), "SupportedMajorVersions",
      xml_read: {name: "SupportedMajorVersions", kind: :list, elem: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::RequiresRecreation, RequiresRecreation,
    {Never, "Never", ""},
    {Conditionally, "Conditionally", ""},
    {Always, "Always", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ResourceAttribute, ResourceAttribute,
    {Properties, "Properties", ""},
    {Metadata, "Metadata", ""},
    {CreationPolicy, "CreationPolicy", ""},
    {UpdatePolicy, "UpdatePolicy", ""},
    {DeletionPolicy, "DeletionPolicy", ""},
    {UpdateReplacePolicy, "UpdateReplacePolicy", ""},
    {Tags, "Tags", ""},
  )

  # The `ResourceChange` structure describes the resource and the action
  # that CloudFormation will perform on it if you execute this change set.
  class ResourceChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The action that will be taken on the physical resource when the change
    # set is executed.
    #
    # - `Delete` The resource will be deleted.
    # - `Retain` The resource will be retained.
    # - `Snapshot` The resource will have a snapshot taken.
    # - `ReplaceAndDelete` The resource will be replaced and then deleted.
    # - `ReplaceAndRetain` The resource will be replaced and then retained.
    # - `ReplaceAndSnapshot` The resource will be replaced and then have a
    #   snapshot taken.
    member policy_action : (AWS::CloudFormation::PolicyAction | ::String), "PolicyAction",
      xml_read: {name: "PolicyAction", kind: :enum}

    # The action that CloudFormation takes on the resource, such as `Add`
    # (adds a new resource), `Modify` (changes a resource), `Remove`
    # (deletes a resource), `Import` (imports a resource), `Dynamic` (exact
    # action for the resource can't be determined), or `SyncWithActual`
    # (resource will not be changed, only CloudFormation metadata will
    # change).
    member action : (AWS::CloudFormation::ChangeAction | ::String), "Action",
      xml_read: {name: "Action", kind: :enum}

    # The resource's logical ID, which is defined in the stack's template.
    member logical_resource_id : ::String, "LogicalResourceId",
      xml_read: {name: "LogicalResourceId", kind: :read_text}

    # The resource's physical ID (resource name). Resources that you are
    # adding don't have physical IDs because they haven't been created.
    member physical_resource_id : ::String, "PhysicalResourceId",
      xml_read: {name: "PhysicalResourceId", kind: :read_text}

    # The type of CloudFormation resource, such as `AWS::S3::Bucket`.
    member resource_type : ::String, "ResourceType",
      xml_read: {name: "ResourceType", kind: :read_text}

    # For the `Modify` action, indicates whether CloudFormation will replace
    # the resource by creating a new one and deleting the old one. This
    # value depends on the value of the `RequiresRecreation` property in the
    # `ResourceTargetDefinition` structure. For example, if the
    # `RequiresRecreation` field is `Always` and the `Evaluation` field is
    # `Static`, `Replacement` is `True`. If the `RequiresRecreation` field
    # is `Always` and the `Evaluation` field is `Dynamic`, `Replacement` is
    # `Conditional`.
    #
    # If you have multiple changes with different `RequiresRecreation`
    # values, the `Replacement` value depends on the change with the most
    # impact. A `RequiresRecreation` value of `Always` has the most impact,
    # followed by `Conditional`, and then `Never`.
    member replacement : (AWS::CloudFormation::Replacement | ::String), "Replacement",
      xml_read: {name: "Replacement", kind: :enum}

    # For the `Modify` action, indicates which resource attribute is
    # triggering this update, such as a change in the resource attribute's
    # `Metadata`, `Properties`, or `Tags`.
    member scope : ::Array((AWS::CloudFormation::ResourceAttribute | ::String)), "Scope",
      xml_read: {name: "Scope", kind: :list, elem: :enum}

    # The drift status of the resource. Valid values:
    #
    # - `IN_SYNC` – The resource matches its template definition.
    # - `MODIFIED` – Resource properties were modified outside
    #   CloudFormation.
    # - `DELETED` – The resource was deleted outside CloudFormation.
    # - `NOT_CHECKED` – CloudFormation doesn’t currently return this
    #   value.
    # - `UNKNOWN` – Drift status could not be determined.
    # - `UNSUPPORTED` – Resource type does not support actual state
    #   comparison.
    #
    # Only present for drift-aware change sets.
    member resource_drift_status : (AWS::CloudFormation::StackResourceDriftStatus | ::String), "ResourceDriftStatus",
      xml_read: {name: "ResourceDriftStatus", kind: :enum}

    # List of resource attributes for which drift was ignored.
    member resource_drift_ignored_attributes : ::Array(AWS::CloudFormation::ResourceDriftIgnoredAttribute), "ResourceDriftIgnoredAttributes",
      xml_read: {name: "ResourceDriftIgnoredAttributes", kind: :list, elem: :struct}

    # For the `Modify` action, a list of `ResourceChangeDetail` structures
    # that describes the changes that CloudFormation will make to the
    # resource.
    member details : ::Array(AWS::CloudFormation::ResourceChangeDetail), "Details",
      xml_read: {name: "Details", kind: :list, elem: :struct}

    # The change set ID of the nested change set.
    member change_set_id : ::String, "ChangeSetId",
      xml_read: {name: "ChangeSetId", kind: :read_text}

    # Contains information about the module from which the resource was
    # created, if the resource was created from a module included in the
    # stack template.
    member module_info : AWS::CloudFormation::ModuleInfo, "ModuleInfo",
      xml_read: {name: "ModuleInfo", kind: :struct}

    # An encoded JSON string that contains the context of the resource
    # before the change is executed.
    member before_context : ::String, "BeforeContext",
      xml_read: {name: "BeforeContext", kind: :read_text}

    # An encoded JSON string that contains the context of the resource after
    # the change is executed.
    member after_context : ::String, "AfterContext",
      xml_read: {name: "AfterContext", kind: :read_text}

    # Information about the resource's state from the previous
    # CloudFormation deployment.
    member previous_deployment_context : ::String, "PreviousDeploymentContext",
      xml_read: {name: "PreviousDeploymentContext", kind: :read_text}

    define_shape_methods
  end

  # For a resource with `Modify` as the action, the `ResourceChange`
  # structure describes the changes CloudFormation will make to that
  # resource.
  class ResourceChangeDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A `ResourceTargetDefinition` structure that describes the field that
    # CloudFormation will change and whether the resource will be recreated.
    member target : AWS::CloudFormation::ResourceTargetDefinition, "Target",
      xml_read: {name: "Target", kind: :struct}

    # Indicates whether CloudFormation can determine the target value, and
    # whether the target value will change before you execute a change set.
    #
    # For `Static` evaluations, CloudFormation can determine that the target
    # value will change, and its value. For example, if you directly modify
    # the `InstanceType` property of an EC2 instance, CloudFormation knows
    # that this property value will change, and its value, so this is a
    # `Static` evaluation.
    #
    # For `Dynamic` evaluations, can't determine the target value because it
    # depends on the result of an intrinsic function, such as a `Ref` or
    # `Fn::GetAtt` intrinsic function, when the stack is updated. For
    # example, if your template includes a reference to a resource that's
    # conditionally recreated, the value of the reference (the physical ID
    # of the resource) might change, depending on if the resource is
    # recreated. If the resource is recreated, it will have a new physical
    # ID, so all references to that resource will also be updated.
    member evaluation : (AWS::CloudFormation::EvaluationType | ::String), "Evaluation",
      xml_read: {name: "Evaluation", kind: :enum}

    # The group to which the `CausingEntity` value belongs. There are five
    # entity groups:
    #
    # - `ResourceReference` entities are `Ref` intrinsic functions that
    #   refer to resources in the template, such as `{ "Ref" :
    #   "MyEC2InstanceResource" }`.
    # - `ParameterReference` entities are `Ref` intrinsic functions that get
    #   template parameter values, such as `{ "Ref" : "MyPasswordParameter"
    #   }`.
    # - `ResourceAttribute` entities are `Fn::GetAtt` intrinsic functions
    #   that get resource attribute values, such as `{ "Fn::GetAtt" : [
    #   "MyEC2InstanceResource", "PublicDnsName" ] }`.
    # - `DirectModification` entities are changes that are made directly to
    #   the template.
    # - `Automatic` entities are `AWS::CloudFormation::Stack` resource
    #   types, which are also known as nested stacks. If you made no changes
    #   to the `AWS::CloudFormation::Stack` resource, CloudFormation sets
    #   the `ChangeSource` to `Automatic` because the nested stack's
    #   template might have changed. Changes to a nested stack's template
    #   aren't visible to CloudFormation until you run an update on the
    #   parent stack.
    # - `NoModification` entities are changes made to the template that
    #   matches the actual state of the resource.
    member change_source : (AWS::CloudFormation::ChangeSource | ::String), "ChangeSource",
      xml_read: {name: "ChangeSource", kind: :enum}

    # The identity of the entity that triggered this change. This entity is
    # a member of the group that's specified by the `ChangeSource` field.
    # For example, if you modified the value of the `KeyPairName` parameter,
    # the `CausingEntity` is the name of the parameter (`KeyPairName`).
    #
    # If the `ChangeSource` value is `DirectModification`, no value is given
    # for `CausingEntity`.
    member causing_entity : ::String, "CausingEntity",
      xml_read: {name: "CausingEntity", kind: :read_text}

    define_shape_methods
  end

  # A resource included in a generated template. This data type is used with
  # the `CreateGeneratedTemplate` and `UpdateGeneratedTemplate` API actions.
  class ResourceDefinition
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The type of the resource, such as `AWS::DynamoDB::Table`. For the list
    # of supported resources, see [Resource type support for imports and
    # drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html)
    # in the *CloudFormation User Guide*
    member resource_type : ::String, "ResourceType", required: true,
      query: {key: "ResourceType", kind: :scalar}

    # The logical resource id for this resource in the generated template.
    member logical_resource_id : ::String, "LogicalResourceId",
      query: {key: "LogicalResourceId", kind: :scalar}

    # **Required.**
    # A list of up to 256 key-value pairs that identifies the scanned
    # resource. The key is the name of one of the primary identifiers for
    # the resource. (Primary identifiers are specified in the
    # `primaryIdentifier` list in the resource schema.) The value is the
    # value of that primary identifier. For example, for a
    # `AWS::DynamoDB::Table` resource, the primary identifiers is
    # `TableName` so the key-value pair could be `"TableName":
    # "MyDDBTable"`. For more information, see
    # [primaryIdentifier](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html#schema-properties-primaryidentifier)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    member resource_identifier : ::Hash(::String, ::String), "ResourceIdentifier", required: true,
      query: {key: "ResourceIdentifier", kind: :map}

    define_shape_methods
  end

  # Details about a resource in a generated template
  class ResourceDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The type of the resource, such as `AWS::DynamoDB::Table`. For the list
    # of supported resources, see [Resource type support for imports and
    # drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html)
    # In the *CloudFormation User Guide*
    member resource_type : ::String, "ResourceType",
      xml_read: {name: "ResourceType", kind: :read_text}

    # The logical id for this resource in the final generated template.
    member logical_resource_id : ::String, "LogicalResourceId",
      xml_read: {name: "LogicalResourceId", kind: :read_text}

    # A list of up to 256 key-value pairs that identifies the resource in
    # the generated template. The key is the name of one of the primary
    # identifiers for the resource. (Primary identifiers are specified in
    # the `primaryIdentifier` list in the resource schema.) The value is the
    # value of that primary identifier. For example, for a
    # `AWS::DynamoDB::Table` resource, the primary identifiers is
    # `TableName` so the key-value pair could be `"TableName":
    # "MyDDBTable"`. For more information, see
    # [primaryIdentifier](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html#schema-properties-primaryidentifier)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    member resource_identifier : ::Hash(::String, ::String), "ResourceIdentifier",
      xml_read: {name: "ResourceIdentifier", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })}

    # Status of the processing of a resource in a generated template.
    #
    # InProgress
    #
    # The resource processing is still in progress.
    #
    # Complete
    #
    # The resource processing is complete.
    #
    # Pending
    #
    # The resource processing is pending.
    #
    # Failed
    #
    # The resource processing has failed.
    member resource_status : (AWS::CloudFormation::GeneratedTemplateResourceStatus | ::String), "ResourceStatus",
      xml_read: {name: "ResourceStatus", kind: :enum}

    # The reason for the resource detail, providing more information if a
    # failure happened.
    member resource_status_reason : ::String, "ResourceStatusReason",
      xml_read: {name: "ResourceStatusReason", kind: :read_text}

    # The warnings generated for this resource.
    member warnings : ::Array(AWS::CloudFormation::WarningDetail), "Warnings",
      xml_read: {name: "Warnings", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The `ResourceDriftIgnoredAttribute` data type.
  class ResourceDriftIgnoredAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Path of the resource attribute for which drift was ignored.
    member path : ::String, "Path",
      xml_read: {name: "Path", kind: :read_text}

    # Reason why drift was ignored for the attribute, can have 3 possible
    # values:
    #
    # - `WRITE_ONLY_PROPERTY` – Property is not included in read response
    #   for the resource’s live state.
    # - `MANAGED_BY_AWS` – Property is managed by an Amazon Web Services
    #   service and is expected to be dynamically modified.
    # - `SENSITIVE_PROPERTY` – Property has a sensitive value, such as an
    #   Amazon Web Services Secrets Manager value.
    member reason : (AWS::CloudFormation::DriftIgnoredReason | ::String), "Reason",
      xml_read: {name: "Reason", kind: :enum}

    define_shape_methods
  end

  # Describes the target resources of a specific type in your import
  # template (for example, all `AWS::S3::Bucket` resources) and the
  # properties you can provide during the import to identify resources of
  # that type.
  class ResourceIdentifierSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The template resource type of the target resources, such as
    # `AWS::S3::Bucket`.
    member resource_type : ::String, "ResourceType",
      xml_read: {name: "ResourceType", kind: :read_text}

    # The logical IDs of the target resources of the specified
    # `ResourceType`, as defined in the import template.
    member logical_resource_ids : ::Array(::String), "LogicalResourceIds",
      xml_read: {name: "LogicalResourceIds", kind: :list, elem: :read_text}

    # The resource properties you can provide during the import to identify
    # your target resources. For example, `BucketName` is a possible
    # identifier property for `AWS::S3::Bucket` resources.
    member resource_identifiers : ::Array(::String), "ResourceIdentifiers",
      xml_read: {name: "ResourceIdentifiers", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The location of the resource in a stack template.
  class ResourceLocation
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name associated with the stack.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar},
      xml_read: {name: "StackName", kind: :read_text}

    # **Required.**
    # The logical name of the resource specified in the template.
    member logical_resource_id : ::String, "LogicalResourceId", required: true,
      query: {key: "LogicalResourceId", kind: :scalar},
      xml_read: {name: "LogicalResourceId", kind: :read_text}

    define_shape_methods
  end

  # Specifies the current source of the resource and the destination of
  # where it will be moved to.
  class ResourceMapping
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The source stack `StackName` and `LogicalResourceId` for the resource
    # being refactored.
    member source : AWS::CloudFormation::ResourceLocation, "Source", required: true,
      query: {key: "Source", kind: :nested},
      xml_read: {name: "Source", kind: :struct}

    # **Required.**
    # The destination stack `StackName` and `LogicalResourceId` for the
    # resource being refactored.
    member destination : AWS::CloudFormation::ResourceLocation, "Destination", required: true,
      query: {key: "Destination", kind: :nested},
      xml_read: {name: "Destination", kind: :struct}

    define_shape_methods
  end

  # A resource scan is currently in progress. Only one can be run at a time
  # for an account in a Region.
  class ResourceScanInProgressException < ServiceError
    query_error
  end

  # The limit on resource scans has been exceeded. Reasons include:
  #
  # - Exceeded the daily quota for resource scans.
  # - A resource scan recently failed. You must wait 10 minutes before
  #   starting a new resource scan.
  # - The last resource scan failed after exceeding 100,000 resources. When
  #   this happens, you must wait 24 hours before starting a new resource
  #   scan.
  class ResourceScanLimitExceededException < ServiceError
    query_error
  end

  # The resource scan was not found.
  class ResourceScanNotFoundException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ResourceScanStatus, ResourceScanStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Complete, "COMPLETE", ""},
    {Expired, "EXPIRED", ""},
  )

  # A summary of the resource scan. This is returned by the
  # `ListResourceScan` API action.
  class ResourceScanSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the resource scan.
    member resource_scan_id : ::String, "ResourceScanId",
      xml_read: {name: "ResourceScanId", kind: :read_text}

    # Status of the resource scan.
    #
    # IN_PROGRESS
    #
    # The resource scan is still in progress.
    #
    # COMPLETE
    #
    # The resource scan is complete.
    #
    # EXPIRED
    #
    # The resource scan has expired.
    #
    # FAILED
    #
    # The resource scan has failed.
    member status : (AWS::CloudFormation::ResourceScanStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The reason for the resource scan status, providing more information if
    # a failure happened.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # The time that the resource scan was started.
    member start_time : ::Time, "StartTime",
      xml_read: {name: "StartTime", kind: :read_time}

    # The time that the resource scan was finished.
    member end_time : ::Time, "EndTime",
      xml_read: {name: "EndTime", kind: :read_time}

    # The percentage of the resource scan that has been completed.
    member percentage_completed : ::Float64, "PercentageCompleted",
      xml_read: {name: "PercentageCompleted", kind: :read_f64}

    # The scan type that has been completed.
    member scan_type : (AWS::CloudFormation::ScanType | ::String), "ScanType",
      xml_read: {name: "ScanType", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ResourceSignalStatus, ResourceSignalStatus,
    {Success, "SUCCESS", ""},
    {Failure, "FAILURE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ResourceStatus, ResourceStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {DeleteComplete, "DELETE_COMPLETE", ""},
    {DeleteSkipped, "DELETE_SKIPPED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {UpdateComplete, "UPDATE_COMPLETE", ""},
    {ImportFailed, "IMPORT_FAILED", ""},
    {ImportComplete, "IMPORT_COMPLETE", ""},
    {ImportInProgress, "IMPORT_IN_PROGRESS", ""},
    {ImportRollbackInProgress, "IMPORT_ROLLBACK_IN_PROGRESS", ""},
    {ImportRollbackFailed, "IMPORT_ROLLBACK_FAILED", ""},
    {ImportRollbackComplete, "IMPORT_ROLLBACK_COMPLETE", ""},
    {ExportFailed, "EXPORT_FAILED", ""},
    {ExportComplete, "EXPORT_COMPLETE", ""},
    {ExportInProgress, "EXPORT_IN_PROGRESS", ""},
    {ExportRollbackInProgress, "EXPORT_ROLLBACK_IN_PROGRESS", ""},
    {ExportRollbackFailed, "EXPORT_ROLLBACK_FAILED", ""},
    {ExportRollbackComplete, "EXPORT_ROLLBACK_COMPLETE", ""},
    {UpdateRollbackInProgress, "UPDATE_ROLLBACK_IN_PROGRESS", ""},
    {UpdateRollbackComplete, "UPDATE_ROLLBACK_COMPLETE", ""},
    {UpdateRollbackFailed, "UPDATE_ROLLBACK_FAILED", ""},
    {RollbackInProgress, "ROLLBACK_IN_PROGRESS", ""},
    {RollbackComplete, "ROLLBACK_COMPLETE", ""},
    {RollbackFailed, "ROLLBACK_FAILED", ""},
  )

  # The field that CloudFormation will change, such as the name of a
  # resource's property, and whether the resource will be recreated.
  class ResourceTargetDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates which resource attribute is triggering this update, such as
    # a change in the resource attribute's `Metadata`, `Properties`, or
    # `Tags`.
    member attribute : (AWS::CloudFormation::ResourceAttribute | ::String), "Attribute",
      xml_read: {name: "Attribute", kind: :enum}

    # If the `Attribute` value is `Properties`, the name of the property.
    # For all other attributes, the value is null.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # If the `Attribute` value is `Properties`, indicates whether a change
    # to this property causes the resource to be recreated. The value can be
    # `Never`, `Always`, or `Conditionally`. To determine the conditions for
    # a `Conditionally` recreation, see the update behavior for that
    # property in the [Amazon Web Services resource and property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *CloudFormation User Guide*.
    member requires_recreation : (AWS::CloudFormation::RequiresRecreation | ::String), "RequiresRecreation",
      xml_read: {name: "RequiresRecreation", kind: :enum}

    # The property path of the property.
    member path : ::String, "Path",
      xml_read: {name: "Path", kind: :read_text}

    # The value of the property before the change is executed. Large values
    # can be truncated.
    member before_value : ::String, "BeforeValue",
      xml_read: {name: "BeforeValue", kind: :read_text}

    # The value of the property after the change is executed. Large values
    # can be truncated.
    member after_value : ::String, "AfterValue",
      xml_read: {name: "AfterValue", kind: :read_text}

    # Indicates the source of the before value. Valid values:
    #
    # - `ACTUAL_STATE` – The before value represents current actual state.
    # - `PREVIOUS_DEPLOYMENT_STATE` – The before value represents the
    #   previous CloudFormation deployment state.
    #
    # Only present for drift-aware change sets.
    member before_value_from : (AWS::CloudFormation::BeforeValueFrom | ::String), "BeforeValueFrom",
      xml_read: {name: "BeforeValueFrom", kind: :enum}

    # Indicates the source of the after value. Valid value:
    #
    # - `TEMPLATE` – The after value comes from the new template.
    #
    # Only present for drift-aware change sets.
    member after_value_from : (AWS::CloudFormation::AfterValueFrom | ::String), "AfterValueFrom",
      xml_read: {name: "AfterValueFrom", kind: :enum}

    # Detailed drift information for the resource property, including actual
    # values, previous deployment values, and drift detection timestamps.
    member drift : AWS::CloudFormation::LiveResourceDrift, "Drift",
      xml_read: {name: "Drift", kind: :struct}

    # The type of change to be made to the property if the change is
    # executed.
    #
    # - `Add` The item will be added.
    # - `Remove` The item will be removed.
    # - `Modify` The item will be modified.
    # - `SyncWithActual` The drift status of this item will be reset but the
    #   item will not be modified.
    member attribute_change_type : (AWS::CloudFormation::AttributeChangeType | ::String), "AttributeChangeType",
      xml_read: {name: "AttributeChangeType", kind: :enum}

    define_shape_methods
  end

  # Describes the target resource of an import operation.
  class ResourceToImport
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The type of resource to import into your stack, such as
    # `AWS::S3::Bucket`. For a list of supported resource types, see
    # [Resource type support for imports and drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html)
    # in the *CloudFormation User Guide*.
    member resource_type : ::String, "ResourceType", required: true,
      query: {key: "ResourceType", kind: :scalar}

    # **Required.**
    # The logical ID of the target resource as specified in the template.
    member logical_resource_id : ::String, "LogicalResourceId", required: true,
      query: {key: "LogicalResourceId", kind: :scalar}

    # **Required.**
    # A key-value pair that identifies the target resource. The key is an
    # identifier property (for example, `BucketName` for `AWS::S3::Bucket`
    # resources) and the value is the actual property value (for example,
    # `MyS3Bucket`).
    member resource_identifier : ::Hash(::String, ::String), "ResourceIdentifier", required: true,
      query: {key: "ResourceIdentifier", kind: :map}

    define_shape_methods
  end

  # Provides visibility into the role provisioning stage of a StackSet
  # operation, including per-account progress counts and a completion
  # percentage. For operations that do not provision IAM roles in target
  # accounts, the `Status` is `NOT_APPLICABLE` and the progress counts are
  # omitted.
  class RoleProvisioning
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status of the role provisioning stage can be one of the following
    # values:
    #
    # - `NOT_APPLICABLE`: The operation does not provision roles. This
    #   includes self-managed operations and service-managed operations
    #   whose configuration does not require role provisioning.
    # - `NOT_STARTED`: Role provisioning has not started. The operation has
    #   not begun resolving target accounts, or it failed or stopped before
    #   the total number of target accounts was resolved.
    # - `IN_PROGRESS`: Role provisioning is actively processing target
    #   accounts.
    # - `SUCCEEDED`: Role provisioning finished and succeeded for all target
    #   accounts.
    # - `PARTIAL_SUCCESS`: Role provisioning finished, but succeeded for
    #   only a subset of target accounts; one or more accounts failed.
    # - `FAILED`: Role provisioning finished and failed for all target
    #   accounts.
    member status : (AWS::CloudFormation::StageStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The number of accounts for which role provisioning succeeded.
    member succeeded_accounts_count : ::Int32, "SucceededAccountsCount",
      xml_read: {name: "SucceededAccountsCount", kind: :read_i32}

    # The number of accounts for which role provisioning failed.
    member failed_accounts_count : ::Int32, "FailedAccountsCount",
      xml_read: {name: "FailedAccountsCount", kind: :read_i32}

    # The number of accounts that have finished role provisioning, including
    # both succeeded and failed accounts.
    member completed_accounts_count : ::Int32, "CompletedAccountsCount",
      xml_read: {name: "CompletedAccountsCount", kind: :read_i32}

    # The number of accounts that are still awaiting role provisioning.
    member pending_accounts_count : ::Int32, "PendingAccountsCount",
      xml_read: {name: "PendingAccountsCount", kind: :read_i32}

    # The percentage of accounts that have completed role provisioning.
    member percentage_completed : ::Float64, "PercentageCompleted",
      xml_read: {name: "PercentageCompleted", kind: :read_f64}

    define_shape_methods
  end

  # Structure that contains the rollback triggers for CloudFormation to
  # monitor during stack creation and updating operations, and for the
  # specified monitoring period afterwards.
  #
  # Rollback triggers enable you to have CloudFormation monitor the state of
  # your application during stack creation and updating, and to roll back
  # that operation if the application breaches the threshold of any of the
  # alarms you've specified. For more information, see [Roll back your
  # CloudFormation stack on alarm breach with rollback
  # triggers](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-rollback-triggers.html).
  class RollbackConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The triggers to monitor during stack creation or update actions.
    #
    # By default, CloudFormation saves the rollback triggers specified for a
    # stack and applies them to any subsequent update operations for the
    # stack, unless you specify otherwise. If you do specify rollback
    # triggers for this parameter, those triggers replace any list of
    # triggers previously specified for the stack. This means:
    #
    # - To use the rollback triggers previously specified for this stack, if
    #   any, don't specify this parameter.
    # - To specify new or updated rollback triggers, you must specify *all*
    #   the triggers that you want used for this stack, even triggers you've
    #   specified before (for example, when creating the stack or during a
    #   previous stack update). Any triggers that you don't include in the
    #   updated list of triggers are no longer applied to the stack.
    # - To remove all currently specified triggers, specify an empty list
    #   for this parameter.
    #
    # If a specified trigger is missing, the entire stack operation fails
    # and is rolled back.
    member rollback_triggers : ::Array(AWS::CloudFormation::RollbackTrigger), "RollbackTriggers",
      query: {key: "RollbackTriggers", kind: :list},
      xml_read: {name: "RollbackTriggers", kind: :list, elem: :struct}

    # The amount of time, in minutes, during which CloudFormation should
    # monitor all the rollback triggers after the stack creation or update
    # operation deploys all necessary resources.
    #
    # The default is 0 minutes.
    #
    # If you specify a monitoring period but don't specify any rollback
    # triggers, CloudFormation still waits the specified period of time
    # before cleaning up old resources after update operations. You can use
    # this monitoring period to perform any manual stack validation desired,
    # and manually cancel the stack creation or update (using
    # [CancelUpdateStack](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_CancelUpdateStack.html),
    # for example) as necessary.
    #
    # If you specify 0 for this parameter, CloudFormation still monitors the
    # specified rollback triggers during stack creation and update
    # operations. Then, for update operations, it begins disposing of old
    # resources immediately once the operation completes.
    member monitoring_time_in_minutes : ::Int32, "MonitoringTimeInMinutes",
      query: {key: "MonitoringTimeInMinutes", kind: :scalar},
      xml_read: {name: "MonitoringTimeInMinutes", kind: :read_i32}

    define_shape_methods
  end

  class RollbackStackRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name that's associated with the stack.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # The Amazon Resource Name (ARN) of an IAM role that CloudFormation
    # assumes to rollback the stack.
    member role_arn : ::String, "RoleARN",
      query: {key: "RoleARN", kind: :scalar}

    # A unique identifier for this `RollbackStack` request.
    member client_request_token : ::String, "ClientRequestToken",
      query: {key: "ClientRequestToken", kind: :scalar}

    # When set to `true`, newly created resources are deleted when the
    # operation rolls back. This includes newly created resources marked
    # with a deletion policy of `Retain`.
    #
    # Default: `false`
    member retain_except_on_create : ::Bool, "RetainExceptOnCreate",
      query: {key: "RetainExceptOnCreate", kind: :scalar}

    # The deployment configuration for this stack operation, including the
    # deployment mode.
    member deployment_config : AWS::CloudFormation::DeploymentConfig, "DeploymentConfig",
      query: {key: "DeploymentConfig", kind: :nested}

    define_shape_methods
  end

  class RollbackStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Unique identifier of the stack.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # A unique identifier for this rollback operation that can be used to
    # track the operation's progress and events.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    define_shape_methods
  end

  # A rollback trigger CloudFormation monitors during creation and updating
  # of stacks. If any of the alarms you specify goes to ALARM state during
  # the stack operation or within the specified monitoring period
  # afterwards, CloudFormation rolls back the entire stack operation.
  class RollbackTrigger
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the rollback trigger.
    #
    # If a specified trigger is missing, the entire stack operation fails
    # and is rolled back.
    member arn : ::String, "Arn", required: true,
      query: {key: "Arn", kind: :scalar},
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The resource type of the rollback trigger. Specify either
    # [AWS::CloudWatch::Alarm](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-cloudwatch-alarm.html)
    # or
    # [AWS::CloudWatch::CompositeAlarm](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-cloudwatch-compositealarm.html)
    # resource types.
    member type_ : ::String, "Type", required: true,
      query: {key: "Type", kind: :scalar},
      xml_read: {name: "Type", kind: :read_text}

    define_shape_methods
  end

  # A filter that is used to specify which resource types to scan.
  class ScanFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An array of strings where each string represents an Amazon Web
    # Services resource type you want to scan. Each string defines the
    # resource type using the format `AWS::ServiceName::ResourceType`, for
    # example, `AWS::DynamoDB::Table`. For the full list of supported
    # resource types, see the [Resource type
    # support](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html)
    # table in the *CloudFormation User Guide*.
    #
    # To scan all resource types within a service, you can use a wildcard,
    # represented by an asterisk (`*`). You can place an asterisk at only
    # the end of the string, for example, `AWS::S3::*`.
    member types : ::Array(::String), "Types",
      query: {key: "Types", kind: :list},
      xml_read: {name: "Types", kind: :list, elem: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ScanType, ScanType,
    {Full, "FULL", ""},
    {Partial, "PARTIAL", ""},
  )

  # A scanned resource returned by `ListResourceScanResources` or
  # `ListResourceScanRelatedResources`.
  class ScannedResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The type of the resource, such as `AWS::DynamoDB::Table`. For the list
    # of supported resources, see [Resource type support for imports and
    # drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html)
    # In the *CloudFormation User Guide*
    member resource_type : ::String, "ResourceType",
      xml_read: {name: "ResourceType", kind: :read_text}

    # A list of up to 256 key-value pairs that identifies for the scanned
    # resource. The key is the name of one of the primary identifiers for
    # the resource. (Primary identifiers are specified in the
    # `primaryIdentifier` list in the resource schema.) The value is the
    # value of that primary identifier. For example, for a
    # `AWS::DynamoDB::Table` resource, the primary identifiers is
    # `TableName` so the key-value pair could be `"TableName":
    # "MyDDBTable"`. For more information, see
    # [primaryIdentifier](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html#schema-properties-primaryidentifier)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    member resource_identifier : ::Hash(::String, ::String), "ResourceIdentifier",
      xml_read: {name: "ResourceIdentifier", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })}

    # If `true`, the resource is managed by a CloudFormation stack.
    member managed_by_stack : ::Bool, "ManagedByStack",
      xml_read: {name: "ManagedByStack", kind: :read_bool}

    define_shape_methods
  end

  # Identifies a scanned resource. This is used with the
  # `ListResourceScanRelatedResources` API action.
  class ScannedResourceIdentifier
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The type of the resource, such as `AWS::DynamoDB::Table`. For the list
    # of supported resources, see [Resource type support for imports and
    # drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html)
    # In the *CloudFormation User Guide*.
    member resource_type : ::String, "ResourceType", required: true,
      query: {key: "ResourceType", kind: :scalar}

    # **Required.**
    # A list of up to 256 key-value pairs that identifies the scanned
    # resource. The key is the name of one of the primary identifiers for
    # the resource. (Primary identifiers are specified in the
    # `primaryIdentifier` list in the resource schema.) The value is the
    # value of that primary identifier. For example, for a
    # `AWS::DynamoDB::Table` resource, the primary identifiers is
    # `TableName` so the key-value pair could be `"TableName":
    # "MyDDBTable"`. For more information, see
    # [primaryIdentifier](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html#schema-properties-primaryidentifier)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    member resource_identifier : ::Hash(::String, ::String), "ResourceIdentifier", required: true,
      query: {key: "ResourceIdentifier", kind: :map}

    define_shape_methods
  end

  # The input for the SetAlias action.
  class SetAliasRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique stack ID of the stack to assign an alias to.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # **Required.**
    # The alias to assign to the stack. The alias can then be used in place
    # of the stack name in any API call that accepts `StackName`.
    #
    # The name must be unique within the same account and Region. It cannot
    # match an existing stack name or another active alias.
    #
    # **Note:**
    #
    # An alias name can contain only alphanumeric characters
    # (case-sensitive) and hyphens. It must start with an alphabetic
    # character and can't be longer than 128 characters.
    member alias_name : ::String, "AliasName", required: true,
      query: {key: "AliasName", kind: :scalar}

    define_shape_methods
  end

  # The input for the SetStackPolicy action.
  class SetStackPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique stack ID that you want to associate a policy with.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # Structure that contains the stack policy body. For more information,
    # see [Prevent updates to stack
    # resources](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/protect-stack-resources.html)
    # in the *CloudFormation User Guide*. You can specify either the
    # `StackPolicyBody` or the `StackPolicyURL` parameter, but not both.
    member stack_policy_body : ::String, "StackPolicyBody",
      query: {key: "StackPolicyBody", kind: :scalar}

    # Location of a file that contains the stack policy. The URL must point
    # to a policy (maximum size: 16 KB) located in an Amazon S3 bucket in
    # the same Amazon Web Services Region as the stack. The location for an
    # Amazon S3 bucket must start with `https://`. URLs from S3 static
    # websites are not supported.
    #
    # You can specify either the `StackPolicyBody` or the `StackPolicyURL`
    # parameter, but not both.
    member stack_policy_url : ::String, "StackPolicyURL",
      query: {key: "StackPolicyURL", kind: :scalar}

    define_shape_methods
  end

  class SetTypeConfigurationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) for the extension in this account and
    # Region.
    #
    # For public extensions, this will be the ARN assigned when you call the
    # [ActivateType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html)
    # API operation in this account and Region. For private extensions, this
    # will be the ARN assigned when you call the
    # [RegisterType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html)
    # API operation in this account and Region.
    #
    # Do not include the extension versions suffix at the end of the ARN.
    # You can set the configuration for an extension, but not for a specific
    # extension version.
    member type_arn : ::String, "TypeArn",
      query: {key: "TypeArn", kind: :scalar}

    # **Required.**
    # The configuration data for the extension in this account and Region.
    #
    # The configuration data must be formatted as JSON and validate against
    # the extension's schema returned in the `Schema` response element of
    # [DescribeType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DescribeType.html).
    member configuration : ::String, "Configuration", required: true,
      query: {key: "Configuration", kind: :scalar}

    # An alias by which to refer to this extension configuration data.
    #
    # Conditional: Specifying a configuration alias is required when setting
    # a configuration for a resource type extension.
    member configuration_alias : ::String, "ConfigurationAlias",
      query: {key: "ConfigurationAlias", kind: :scalar}

    # The name of the extension.
    #
    # Conditional: You must specify `ConfigurationArn`, or `Type` and
    # `TypeName`.
    member type_name : ::String, "TypeName",
      query: {key: "TypeName", kind: :scalar}

    # The type of extension.
    #
    # Conditional: You must specify `ConfigurationArn`, or `Type` and
    # `TypeName`.
    member type_ : (AWS::CloudFormation::ThirdPartyType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    define_shape_methods
  end

  class SetTypeConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) for the configuration data in this
    # account and Region.
    #
    # Conditional: You must specify `ConfigurationArn`, or `Type` and
    # `TypeName`.
    member configuration_arn : ::String, "ConfigurationArn",
      xml_read: {name: "ConfigurationArn", kind: :read_text}

    define_shape_methods
  end

  class SetTypeDefaultVersionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) of the extension for which you want
    # version summary information.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member arn : ::String, "Arn",
      query: {key: "Arn", kind: :scalar}

    # The kind of extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # The name of the extension.
    #
    # Conditional: You must specify either `TypeName` and `Type`, or `Arn`.
    member type_name : ::String, "TypeName",
      query: {key: "TypeName", kind: :scalar}

    # The ID of a specific version of the extension. The version ID is the
    # value at the end of the Amazon Resource Name (ARN) assigned to the
    # extension version when it is registered.
    member version_id : ::String, "VersionId",
      query: {key: "VersionId", kind: :scalar}

    define_shape_methods
  end

  class SetTypeDefaultVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # The input for the SignalResource action.
  class SignalResourceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The stack name or unique stack ID that includes the resource that you
    # want to signal.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # **Required.**
    # The logical ID of the resource that you want to signal. The logical ID
    # is the name of the resource that given in the template.
    member logical_resource_id : ::String, "LogicalResourceId", required: true,
      query: {key: "LogicalResourceId", kind: :scalar}

    # **Required.**
    # A unique ID of the signal. When you signal Amazon EC2 instances or
    # Auto Scaling groups, specify the instance ID that you are signaling as
    # the unique ID. If you send multiple signals to a single resource (such
    # as signaling a wait condition), each signal requires a different
    # unique ID.
    member unique_id : ::String, "UniqueId", required: true,
      query: {key: "UniqueId", kind: :scalar}

    # **Required.**
    # The status of the signal, which is either success or failure. A
    # failure signal causes CloudFormation to immediately fail the stack
    # creation or update.
    member status : (AWS::CloudFormation::ResourceSignalStatus | ::String), "Status", required: true,
      query: {key: "Status", kind: :scalar}

    define_shape_methods
  end

  # The `Stack` data type.
  class Stack
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Unique identifier of the stack.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # **Required.**
    # The name associated with the stack.
    member stack_name : ::String, "StackName", required: true,
      xml_read: {name: "StackName", kind: :read_text}

    # The unique ID of the change set.
    member change_set_id : ::String, "ChangeSetId",
      xml_read: {name: "ChangeSetId", kind: :read_text}

    # A user-defined description associated with the stack.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # A list of `Parameter` structures.
    member parameters : ::Array(AWS::CloudFormation::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    # **Required.**
    # The time at which the stack was created.
    member creation_time : ::Time, "CreationTime", required: true,
      xml_read: {name: "CreationTime", kind: :read_time}

    # The time the stack was deleted.
    member deletion_time : ::Time, "DeletionTime",
      xml_read: {name: "DeletionTime", kind: :read_time}

    # The time the stack was last updated. This field will only be returned
    # if the stack has been updated at least once.
    member last_updated_time : ::Time, "LastUpdatedTime",
      xml_read: {name: "LastUpdatedTime", kind: :read_time}

    # The rollback triggers for CloudFormation to monitor during stack
    # creation and updating operations, and for the specified monitoring
    # period afterwards.
    member rollback_configuration : AWS::CloudFormation::RollbackConfiguration, "RollbackConfiguration",
      xml_read: {name: "RollbackConfiguration", kind: :struct}

    # **Required.**
    # Current status of the stack.
    member stack_status : (AWS::CloudFormation::StackStatus | ::String), "StackStatus", required: true,
      xml_read: {name: "StackStatus", kind: :enum}

    # Success/failure message associated with the stack status.
    member stack_status_reason : ::String, "StackStatusReason",
      xml_read: {name: "StackStatusReason", kind: :read_text}

    # Boolean to enable or disable rollback on stack creation failures:
    #
    # - `true`: disable rollback.
    # - `false`: enable rollback.
    member disable_rollback : ::Bool, "DisableRollback",
      xml_read: {name: "DisableRollback", kind: :read_bool}

    # The deployment configuration for the stack, including the deployment
    # mode used for stack operations.
    member deployment_config : AWS::CloudFormation::DeploymentConfig, "DeploymentConfig",
      xml_read: {name: "DeploymentConfig", kind: :struct}

    # Amazon SNS topic Amazon Resource Names (ARNs) to which stack related
    # events are published.
    member notification_ar_ns : ::Array(::String), "NotificationARNs",
      xml_read: {name: "NotificationARNs", kind: :list, elem: :read_text}

    # The amount of time within which stack creation should complete.
    member timeout_in_minutes : ::Int32, "TimeoutInMinutes",
      xml_read: {name: "TimeoutInMinutes", kind: :read_i32}

    # The capabilities allowed in the stack.
    member capabilities : ::Array((AWS::CloudFormation::Capability | ::String)), "Capabilities",
      xml_read: {name: "Capabilities", kind: :list, elem: :enum}

    # A list of output structures.
    member outputs : ::Array(AWS::CloudFormation::Output), "Outputs",
      xml_read: {name: "Outputs", kind: :list, elem: :struct}

    # The Amazon Resource Name (ARN) of an IAM role that's associated with
    # the stack. During a stack operation, CloudFormation uses this role's
    # credentials to make calls on your behalf.
    member role_arn : ::String, "RoleARN",
      xml_read: {name: "RoleARN", kind: :read_text}

    # A list of `Tag`s that specify information about the stack.
    member tags : ::Array(AWS::CloudFormation::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # Whether termination protection is enabled for the stack.
    #
    # For [nested
    # stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html),
    # termination protection is set on the root stack and can't be changed
    # directly on the nested stack. For more information, see [Protect a
    # CloudFormation stack from being
    # deleted](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-protect-stacks.html)
    # in the *CloudFormation User Guide*.
    member enable_termination_protection : ::Bool, "EnableTerminationProtection",
      xml_read: {name: "EnableTerminationProtection", kind: :read_bool}

    # For nested stacks, the stack ID of the direct parent of this stack.
    # For the first level of nested stacks, the root stack is also the
    # parent stack.
    #
    # For more information, see [Nested
    # stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html)
    # in the *CloudFormation User Guide*.
    member parent_id : ::String, "ParentId",
      xml_read: {name: "ParentId", kind: :read_text}

    # For nested stacks, the stack ID of the top-level stack to which the
    # nested stack ultimately belongs.
    #
    # For more information, see [Nested
    # stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html)
    # in the *CloudFormation User Guide*.
    member root_id : ::String, "RootId",
      xml_read: {name: "RootId", kind: :read_text}

    # Information about whether a stack's actual configuration differs, or
    # has *drifted*, from its expected configuration, as defined in the
    # stack template and any values specified as template parameters. For
    # more information, see [Detect unmanaged configuration changes to
    # stacks and resources with drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html).
    member drift_information : AWS::CloudFormation::StackDriftInformation, "DriftInformation",
      xml_read: {name: "DriftInformation", kind: :struct}

    # When set to `true`, newly created resources are deleted when the
    # operation rolls back. This includes newly created resources marked
    # with a deletion policy of `Retain`.
    #
    # Default: `false`
    member retain_except_on_create : ::Bool, "RetainExceptOnCreate",
      xml_read: {name: "RetainExceptOnCreate", kind: :read_bool}

    # Specifies the deletion mode for the stack. Possible values are:
    #
    # - `STANDARD` - Use the standard behavior. Specifying this value is the
    #   same as not specifying this parameter.
    # - `FORCE_DELETE_STACK` - Delete the stack if it's stuck in a
    #   `DELETE_FAILED` state due to resource deletion failure.
    member deletion_mode : (AWS::CloudFormation::DeletionMode | ::String), "DeletionMode",
      xml_read: {name: "DeletionMode", kind: :enum}

    # The detailed status of the resource or stack. If
    # `CONFIGURATION_COMPLETE` is present, the resource or resource
    # configuration phase has completed and the stabilization of the
    # resources is in progress. The StackSets `CONFIGURATION_COMPLETE` when
    # all of the resources in the stack have reached that event. For more
    # information, see [Understand CloudFormation stack creation
    # events](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stack-resource-configuration-complete.html)
    # in the *CloudFormation User Guide*.
    member detailed_status : (AWS::CloudFormation::DetailedStatus | ::String), "DetailedStatus",
      xml_read: {name: "DetailedStatus", kind: :enum}

    # Information about the most recent operations performed on this stack.
    member last_operations : ::Array(AWS::CloudFormation::OperationEntry), "LastOperations",
      xml_read: {name: "LastOperations", kind: :list, elem: :struct}

    # The alias assigned to the stack, if one has been set. An alias is an
    # alternative name that can be used in place of the stack name in any
    # CloudFormation API call that accepts the `StackName` parameter.
    member alias_name : ::String, "AliasName",
      xml_read: {name: "AliasName", kind: :read_text}

    define_shape_methods
  end

  # Describes the stack and the template used by the stack.
  class StackDefinition
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name associated with the stack.
    member stack_name : ::String, "StackName",
      query: {key: "StackName", kind: :scalar}

    # The file path for the stack template file.
    member template_body : ::String, "TemplateBody",
      query: {key: "TemplateBody", kind: :scalar}

    # The desired final state of the stack template.
    member template_url : ::String, "TemplateURL",
      query: {key: "TemplateURL", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackDriftDetectionStatus, StackDriftDetectionStatus,
    {DetectionInProgress, "DETECTION_IN_PROGRESS", ""},
    {DetectionFailed, "DETECTION_FAILED", ""},
    {DetectionComplete, "DETECTION_COMPLETE", ""},
  )

  # Contains information about whether the stack's actual configuration
  # differs, or has *drifted*, from its expected configuration, as defined
  # in the stack template and any values specified as template parameters. A
  # stack is considered to have drifted if one or more of its resources have
  # drifted.
  class StackDriftInformation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Status of the stack's actual configuration compared to its expected
    # template configuration.
    #
    # - `DRIFTED`: The stack differs from its expected template
    #   configuration. A stack is considered to have drifted if one or more
    #   of its resources have drifted.
    # - `NOT_CHECKED`: CloudFormation hasn't checked if the stack differs
    #   from its expected template configuration.
    # - `IN_SYNC`: The stack's actual configuration matches its expected
    #   template configuration.
    # - `UNKNOWN`: CloudFormation could not run drift detection for a
    #   resource in the stack.
    member stack_drift_status : (AWS::CloudFormation::StackDriftStatus | ::String), "StackDriftStatus", required: true,
      xml_read: {name: "StackDriftStatus", kind: :enum}

    # Most recent time when a drift detection operation was initiated on the
    # stack, or any of its individual resources that support drift
    # detection.
    member last_check_timestamp : ::Time, "LastCheckTimestamp",
      xml_read: {name: "LastCheckTimestamp", kind: :read_time}

    define_shape_methods
  end

  # Contains information about whether the stack's actual configuration
  # differs, or has *drifted*, from its expected configuration, as defined
  # in the stack template and any values specified as template parameters. A
  # stack is considered to have drifted if one or more of its resources have
  # drifted.
  class StackDriftInformationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Status of the stack's actual configuration compared to its expected
    # template configuration.
    #
    # - `DRIFTED`: The stack differs from its expected template
    #   configuration. A stack is considered to have drifted if one or more
    #   of its resources have drifted.
    # - `NOT_CHECKED`: CloudFormation hasn't checked if the stack differs
    #   from its expected template configuration.
    # - `IN_SYNC`: The stack's actual configuration matches its expected
    #   template configuration.
    # - `UNKNOWN`: CloudFormation could not run drift detection for a
    #   resource in the stack.
    member stack_drift_status : (AWS::CloudFormation::StackDriftStatus | ::String), "StackDriftStatus", required: true,
      xml_read: {name: "StackDriftStatus", kind: :enum}

    # Most recent time when a drift detection operation was initiated on the
    # stack, or any of its individual resources that support drift
    # detection.
    member last_check_timestamp : ::Time, "LastCheckTimestamp",
      xml_read: {name: "LastCheckTimestamp", kind: :read_time}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackDriftStatus, StackDriftStatus,
    {Drifted, "DRIFTED", ""},
    {InSync, "IN_SYNC", ""},
    {Unknown, "UNKNOWN", ""},
    {NotChecked, "NOT_CHECKED", ""},
  )

  # The `StackEvent` data type.
  class StackEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The unique ID name of the instance of the stack.
    member stack_id : ::String, "StackId", required: true,
      xml_read: {name: "StackId", kind: :read_text}

    # **Required.**
    # The unique identifier of this event.
    member event_id : ::String, "EventId", required: true,
      xml_read: {name: "EventId", kind: :read_text}

    # **Required.**
    # The name associated with a stack.
    member stack_name : ::String, "StackName", required: true,
      xml_read: {name: "StackName", kind: :read_text}

    # The unique identifier of the operation that generated this stack
    # event.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    # The logical name of the resource specified in the template.
    member logical_resource_id : ::String, "LogicalResourceId",
      xml_read: {name: "LogicalResourceId", kind: :read_text}

    # The name or unique identifier associated with the physical instance of
    # the resource.
    member physical_resource_id : ::String, "PhysicalResourceId",
      xml_read: {name: "PhysicalResourceId", kind: :read_text}

    # Type of resource. For more information, see [Amazon Web Services
    # resource and property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *CloudFormation User Guide*.
    member resource_type : ::String, "ResourceType",
      xml_read: {name: "ResourceType", kind: :read_text}

    # **Required.**
    # Time the status was updated.
    member timestamp : ::Time, "Timestamp", required: true,
      xml_read: {name: "Timestamp", kind: :read_time}

    # Current status of the resource.
    member resource_status : (AWS::CloudFormation::ResourceStatus | ::String), "ResourceStatus",
      xml_read: {name: "ResourceStatus", kind: :enum}

    # Success/failure message associated with the resource.
    member resource_status_reason : ::String, "ResourceStatusReason",
      xml_read: {name: "ResourceStatusReason", kind: :read_text}

    # BLOB of the properties used to create the resource.
    member resource_properties : ::String, "ResourceProperties",
      xml_read: {name: "ResourceProperties", kind: :read_text}

    # The token passed to the operation that generated this event.
    #
    # All events triggered by a given stack operation are assigned the same
    # client request token, which you can use to track operations. For
    # example, if you execute a `CreateStack` operation with the token
    # `token1`, then all the `StackEvents` generated by that operation will
    # have `ClientRequestToken` set as `token1`.
    #
    # In the console, stack operations display the client request token on
    # the Events tab. Stack operations that are initiated from the console
    # use the token format *Console-StackOperation-ID*, which helps you
    # easily identify the stack operation . For example, if you create a
    # stack using the console, each stack event would be assigned the same
    # token in the following format:
    # `Console-CreateStack-7f59c3cf-00d2-40c7-b2ff-e75db0987002`.
    member client_request_token : ::String, "ClientRequestToken",
      xml_read: {name: "ClientRequestToken", kind: :read_text}

    # The name of the Hook.
    member hook_type : ::String, "HookType",
      xml_read: {name: "HookType", kind: :read_text}

    # Provides the status of the change set Hook.
    member hook_status : (AWS::CloudFormation::HookStatus | ::String), "HookStatus",
      xml_read: {name: "HookStatus", kind: :enum}

    # Provides the reason for the Hook status.
    member hook_status_reason : ::String, "HookStatusReason",
      xml_read: {name: "HookStatusReason", kind: :read_text}

    # The specific point in the provisioning process where the Hook is
    # invoked.
    member hook_invocation_point : (AWS::CloudFormation::HookInvocationPoint | ::String), "HookInvocationPoint",
      xml_read: {name: "HookInvocationPoint", kind: :enum}

    # The unique identifier of the Hook invocation.
    member hook_invocation_id : ::String, "HookInvocationId",
      xml_read: {name: "HookInvocationId", kind: :read_text}

    # Specify the Hook failure mode for non-compliant resources in the
    # followings ways.
    #
    # - `FAIL` Stops provisioning resources.
    # - `WARN` Allows provisioning to continue with a warning message.
    member hook_failure_mode : (AWS::CloudFormation::HookFailureMode | ::String), "HookFailureMode",
      xml_read: {name: "HookFailureMode", kind: :enum}

    # An optional field that contains information about the detailed status
    # of the stack event.
    #
    # - `CONFIGURATION_COMPLETE` - all of the resources in the stack have
    #   reached that event. For more information, see [Understand
    #   CloudFormation stack creation
    #   events](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stack-resource-configuration-complete.html)
    #   in the *CloudFormation User Guide*.
    #
    # - `VALIDATION_FAILED` - template validation failed because of invalid
    #   properties in the template. The `ResourceStatusReason` field shows
    #   what properties are defined incorrectly.
    member detailed_status : (AWS::CloudFormation::DetailedStatus | ::String), "DetailedStatus",
      xml_read: {name: "DetailedStatus", kind: :enum}

    define_shape_methods
  end

  # A CloudFormation stack, in a specific account and Region, that's part of
  # a StackSet operation. A stack instance is a reference to an attempted or
  # actual stack in a given account within a given Region. A stack instance
  # can exist without a stack—for example, if the stack couldn't be
  # created for some reason. A stack instance is associated with only one
  # StackSet. Each stack instance contains the ID of its associated
  # StackSet, in addition to the ID of the actual stack and the stack
  # status.
  class StackInstance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name or unique ID of the StackSet that the stack instance is
    # associated with.
    member stack_set_id : ::String, "StackSetId",
      xml_read: {name: "StackSetId", kind: :read_text}

    # The name of the Amazon Web Services Region that the stack instance is
    # associated with.
    member region : ::String, "Region",
      xml_read: {name: "Region", kind: :read_text}

    # [Self-managed permissions] The name of the Amazon Web Services account
    # that the stack instance is associated with.
    member account : ::String, "Account",
      xml_read: {name: "Account", kind: :read_text}

    # The ID of the stack instance.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # A list of parameters from the StackSet template whose values have been
    # overridden in this stack instance.
    member parameter_overrides : ::Array(AWS::CloudFormation::Parameter), "ParameterOverrides",
      xml_read: {name: "ParameterOverrides", kind: :list, elem: :struct}

    # The status of the stack instance, in terms of its synchronization with
    # its associated stack set.
    #
    # - `INOPERABLE`: A `DeleteStackInstances` operation has failed and left
    #   the stack in an unstable state. Stacks in this state are excluded
    #   from further `UpdateStackSet` operations. You might need to perform
    #   a `DeleteStackInstances` operation, with `RetainStacks` set to
    #   `true`, to delete the stack instance, and then delete the stack
    #   manually. `INOPERABLE` can be returned here when the cause is a
    #   failed import. If it's due to a failed import, the operation can be
    #   retried once the failures are fixed. To see if this is due to a
    #   failed import, look at the `DetailedStatus` member in the
    #   `StackInstanceSummary` member that is a peer to this `Status`
    #   member.
    # - `OUTDATED`: The stack isn't currently up to date with the StackSet
    #   because: The associated stack failed during a `CreateStackSet` or
    #   `UpdateStackSet` operation.
    # - The stack was part of a `CreateStackSet` or `UpdateStackSet`
    #   operation that failed or was stopped before the stack was created or
    #   updated.
    #
    # `CURRENT`: The stack is currently up to date with the StackSet.
    member status : (AWS::CloudFormation::StackInstanceStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The detailed status of the stack instance.
    member stack_instance_status : AWS::CloudFormation::StackInstanceComprehensiveStatus, "StackInstanceStatus",
      xml_read: {name: "StackInstanceStatus", kind: :struct}

    # The explanation for the specific status code that's assigned to this
    # stack instance.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # [Service-managed permissions] The organization root ID or
    # organizational unit (OU) IDs that you specified for
    # [DeploymentTargets](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DeploymentTargets.html).
    member organizational_unit_id : ::String, "OrganizationalUnitId",
      xml_read: {name: "OrganizationalUnitId", kind: :read_text}

    # Status of the stack instance's actual configuration compared to the
    # expected template and parameter configuration of the StackSet it
    # belongs to.
    #
    # - `DRIFTED`: The stack differs from the expected template and
    #   parameter configuration of the StackSet it belongs to. A stack
    #   instance is considered to have drifted if one or more of the
    #   resources in the associated stack have drifted.
    # - `NOT_CHECKED`: CloudFormation hasn't checked if the stack instance
    #   differs from its expected StackSet configuration.
    # - `IN_SYNC`: The stack instance's actual configuration matches its
    #   expected StackSset configuration.
    # - `UNKNOWN`: This value is reserved for future use.
    member drift_status : (AWS::CloudFormation::StackDriftStatus | ::String), "DriftStatus",
      xml_read: {name: "DriftStatus", kind: :enum}

    # Most recent time when CloudFormation performed a drift detection
    # operation on the stack instance. This value will be `NULL` for any
    # stack instance that drift detection hasn't yet been performed on.
    member last_drift_check_timestamp : ::Time, "LastDriftCheckTimestamp",
      xml_read: {name: "LastDriftCheckTimestamp", kind: :read_time}

    # The last unique ID of a StackSet operation performed on a stack
    # instance.
    member last_operation_id : ::String, "LastOperationId",
      xml_read: {name: "LastOperationId", kind: :read_text}

    define_shape_methods
  end

  # The detailed status of the stack instance.
  class StackInstanceComprehensiveStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # - `CANCELLED`: The operation in the specified account and Region has
    #   been canceled. This is either because a user has stopped the
    #   StackSet operation, or because the failure tolerance of the StackSet
    #   operation has been exceeded.
    # - `FAILED`: The operation in the specified account and Region failed.
    #   If the StackSet operation fails in enough accounts within a Region,
    #   the failure tolerance for the StackSet operation as a whole might be
    #   exceeded.
    # - `FAILED_IMPORT`: The import of the stack instance in the specified
    #   account and Region failed and left the stack in an unstable state.
    #   Once the issues causing the failure are fixed, the import operation
    #   can be retried. If enough StackSet operations fail in enough
    #   accounts within a Region, the failure tolerance for the StackSet
    #   operation as a whole might be exceeded.
    # - `INOPERABLE`: A `DeleteStackInstances` operation has failed and left
    #   the stack in an unstable state. Stacks in this state are excluded
    #   from further `UpdateStackSet` operations. You might need to perform
    #   a `DeleteStackInstances` operation, with `RetainStacks` set to
    #   `true`, to delete the stack instance, and then delete the stack
    #   manually.
    # - `PENDING`: The operation in the specified account and Region has yet
    #   to start.
    # - `RUNNING`: The operation in the specified account and Region is
    #   currently in progress.
    # - `SKIPPED_SUSPENDED_ACCOUNT`: The operation in the specified account
    #   and Region has been skipped because the account was suspended at the
    #   time of the operation.
    # - `SUCCEEDED`: The operation in the specified account and Region
    #   completed successfully.
    member detailed_status : (AWS::CloudFormation::StackInstanceDetailedStatus | ::String), "DetailedStatus",
      xml_read: {name: "DetailedStatus", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackInstanceDetailedStatus, StackInstanceDetailedStatus,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
    {Inoperable, "INOPERABLE", ""},
    {SkippedSuspendedAccount, "SKIPPED_SUSPENDED_ACCOUNT", ""},
    {FailedImport, "FAILED_IMPORT", ""},
  )

  # The filter to apply to stack instances
  class StackInstanceFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The type of filter to apply.
    member name : (AWS::CloudFormation::StackInstanceFilterName | ::String), "Name",
      query: {key: "Name", kind: :scalar}

    # The status to filter by.
    member values : ::String, "Values",
      query: {key: "Values", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackInstanceFilterName, StackInstanceFilterName,
    {DetailedStatus, "DETAILED_STATUS", ""},
    {LastOperationId, "LAST_OPERATION_ID", ""},
    {DriftStatus, "DRIFT_STATUS", ""},
  )

  # The specified stack instance doesn't exist.
  class StackInstanceNotFoundException < ServiceError
    query_error
  end

  # The structure containing summary information about resource drifts for a
  # stack instance.
  class StackInstanceResourceDriftsSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The ID of the stack instance.
    member stack_id : ::String, "StackId", required: true,
      xml_read: {name: "StackId", kind: :read_text}

    # **Required.**
    # The logical name of the resource specified in the template.
    member logical_resource_id : ::String, "LogicalResourceId", required: true,
      xml_read: {name: "LogicalResourceId", kind: :read_text}

    # The name or unique identifier that corresponds to a physical instance
    # ID of a resource supported by CloudFormation.
    member physical_resource_id : ::String, "PhysicalResourceId",
      xml_read: {name: "PhysicalResourceId", kind: :read_text}

    # Context information that enables CloudFormation to uniquely identify a
    # resource. CloudFormation uses context key-value pairs in cases where a
    # resource's logical and physical IDs aren't enough to uniquely identify
    # that resource. Each context key-value pair specifies a unique resource
    # that contains the targeted resource.
    member physical_resource_id_context : ::Array(AWS::CloudFormation::PhysicalResourceIdContextKeyValuePair), "PhysicalResourceIdContext",
      xml_read: {name: "PhysicalResourceIdContext", kind: :list, elem: :struct}

    # **Required.**
    # Type of resource. For more information, see [Amazon Web Services
    # resource and property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *CloudFormation User Guide*.
    member resource_type : ::String, "ResourceType", required: true,
      xml_read: {name: "ResourceType", kind: :read_text}

    # Status of the actual configuration of the resource compared to its
    # expected configuration. These will be present only for resources whose
    # `StackInstanceResourceDriftStatus` is `MODIFIED`.
    member property_differences : ::Array(AWS::CloudFormation::PropertyDifference), "PropertyDifferences",
      xml_read: {name: "PropertyDifferences", kind: :list, elem: :struct}

    # **Required.**
    # The drift status of the resource in a stack instance.
    #
    # - `DELETED`: The resource differs from its expected template
    #   configuration in that the resource has been deleted.
    # - `MODIFIED`: One or more resource properties differ from their
    #   expected template values.
    # - `IN_SYNC`: The resource's actual configuration matches its expected
    #   template configuration.
    # - `NOT_CHECKED`: CloudFormation doesn't currently return this value.
    member stack_resource_drift_status : (AWS::CloudFormation::StackResourceDriftStatus | ::String), "StackResourceDriftStatus", required: true,
      xml_read: {name: "StackResourceDriftStatus", kind: :enum}

    # **Required.**
    # Time at which the stack instance drift detection operation was
    # initiated.
    member timestamp : ::Time, "Timestamp", required: true,
      xml_read: {name: "Timestamp", kind: :read_time}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackInstanceStatus, StackInstanceStatus,
    {Current, "CURRENT", ""},
    {Outdated, "OUTDATED", ""},
    {Inoperable, "INOPERABLE", ""},
  )

  # The structure that contains summary information about a stack instance.
  class StackInstanceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name or unique ID of the StackSet that the stack instance is
    # associated with.
    member stack_set_id : ::String, "StackSetId",
      xml_read: {name: "StackSetId", kind: :read_text}

    # The name of the Amazon Web Services Region that the stack instance is
    # associated with.
    member region : ::String, "Region",
      xml_read: {name: "Region", kind: :read_text}

    # [Self-managed permissions] The name of the Amazon Web Services account
    # that the stack instance is associated with.
    member account : ::String, "Account",
      xml_read: {name: "Account", kind: :read_text}

    # The ID of the stack instance.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # The status of the stack instance, in terms of its synchronization with
    # its associated stack set.
    #
    # - `INOPERABLE`: A `DeleteStackInstances` operation has failed and left
    #   the stack in an unstable state. Stacks in this state are excluded
    #   from further `UpdateStackSet` operations. You might need to perform
    #   a `DeleteStackInstances` operation, with `RetainStacks` set to
    #   `true`, to delete the stack instance, and then delete the stack
    #   manually. `INOPERABLE` can be returned here when the cause is a
    #   failed import. If it's due to a failed import, the operation can be
    #   retried once the failures are fixed. To see if this is due to a
    #   failed import, call the DescribeStackInstance API operation, look at
    #   the `DetailedStatus` member returned in the `StackInstanceSummary`
    #   member.
    # - `OUTDATED`: The stack isn't currently up to date with the StackSet
    #   because: The associated stack failed during a `CreateStackSet` or
    #   `UpdateStackSet` operation.
    # - The stack was part of a `CreateStackSet` or `UpdateStackSet`
    #   operation that failed or was stopped before the stack was created or
    #   updated.
    #
    # `CURRENT`: The stack is currently up to date with the StackSet.
    member status : (AWS::CloudFormation::StackInstanceStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The explanation for the specific status code assigned to this stack
    # instance.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # The detailed status of the stack instance.
    member stack_instance_status : AWS::CloudFormation::StackInstanceComprehensiveStatus, "StackInstanceStatus",
      xml_read: {name: "StackInstanceStatus", kind: :struct}

    # [Service-managed permissions] The organization root ID or
    # organizational unit (OU) IDs that you specified for
    # [DeploymentTargets](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DeploymentTargets.html).
    member organizational_unit_id : ::String, "OrganizationalUnitId",
      xml_read: {name: "OrganizationalUnitId", kind: :read_text}

    # Status of the stack instance's actual configuration compared to the
    # expected template and parameter configuration of the StackSet it
    # belongs to.
    #
    # - `DRIFTED`: The stack differs from the expected template and
    #   parameter configuration of the StackSet it belongs to. A stack
    #   instance is considered to have drifted if one or more of the
    #   resources in the associated stack have drifted.
    # - `NOT_CHECKED`: CloudFormation hasn't checked if the stack instance
    #   differs from its expected StackSet configuration.
    # - `IN_SYNC`: The stack instance's actual configuration matches its
    #   expected StackSet configuration.
    # - `UNKNOWN`: This value is reserved for future use.
    member drift_status : (AWS::CloudFormation::StackDriftStatus | ::String), "DriftStatus",
      xml_read: {name: "DriftStatus", kind: :enum}

    # Most recent time when CloudFormation performed a drift detection
    # operation on the stack instance. This value will be `NULL` for any
    # stack instance that drift detection hasn't yet been performed on.
    member last_drift_check_timestamp : ::Time, "LastDriftCheckTimestamp",
      xml_read: {name: "LastDriftCheckTimestamp", kind: :read_time}

    # The last unique ID of a StackSet operation performed on a stack
    # instance.
    member last_operation_id : ::String, "LastOperationId",
      xml_read: {name: "LastOperationId", kind: :read_text}

    define_shape_methods
  end

  # Provides visibility into the stack instances deployment stage of a
  # StackSet operation, including per-stack-instance progress counts and a
  # completion percentage. For service-managed operations that provision
  # roles, this stage begins after role provisioning finishes.
  class StackInstancesDeployment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status of the stack instances deployment stage can be one of the
    # following values:
    #
    # - `NOT_APPLICABLE`: The operation does not deploy stack instances,
    #   such as a drift detection operation.
    # - `NOT_STARTED`: Stack instances deployment has not started. The
    #   operation is still provisioning roles, has not begun, or failed
    #   before this stage was reached.
    # - `IN_PROGRESS`: At least one stack instance has started deploying.
    # - `SUCCEEDED`: Deployment finished and succeeded for all stack
    #   instances that were not skipped.
    # - `PARTIAL_SUCCESS`: Deployment finished with a mix of succeeded,
    #   failed, and canceled stack instances.
    # - `FAILED`: Deployment finished and every stack instance that was not
    #   skipped failed or was canceled.
    member status : (AWS::CloudFormation::StageStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The number of stack instances that deployed successfully.
    member succeeded_stack_instances_count : ::Int32, "SucceededStackInstancesCount",
      xml_read: {name: "SucceededStackInstancesCount", kind: :read_i32}

    # The number of stack instances that failed to deploy.
    member failed_stack_instances_count : ::Int32, "FailedStackInstancesCount",
      xml_read: {name: "FailedStackInstancesCount", kind: :read_i32}

    # The number of stack instances that have reached a final state. This
    # count includes stack instances that succeeded, failed, were skipped,
    # or were canceled.
    member completed_stack_instances_count : ::Int32, "CompletedStackInstancesCount",
      xml_read: {name: "CompletedStackInstancesCount", kind: :read_i32}

    # The number of stack instances that have not reached a final state.
    # This is the total number of stack instances minus the completed count.
    member pending_stack_instances_count : ::Int32, "PendingStackInstancesCount",
      xml_read: {name: "PendingStackInstancesCount", kind: :read_i32}

    # The number of stack instances that were canceled because the operation
    # exceeded its failure tolerance or was stopped.
    member cancelled_stack_instances_count : ::Int32, "CancelledStackInstancesCount",
      xml_read: {name: "CancelledStackInstancesCount", kind: :read_i32}

    # The number of stack instances that were skipped because role
    # provisioning failed for their target account.
    member skipped_stack_instances_count : ::Int32, "SkippedStackInstancesCount",
      xml_read: {name: "SkippedStackInstancesCount", kind: :read_i32}

    # The percentage of stack instances that have reached a final state.
    member percentage_completed : ::Float64, "PercentageCompleted",
      xml_read: {name: "PercentageCompleted", kind: :read_f64}

    define_shape_methods
  end

  # The specified stack ARN doesn't exist or stack doesn't exist
  # corresponding to the ARN in input.
  class StackNotFoundException < ServiceError
    query_error
  end

  # Describes the stack and the action that CloudFormation will perform on
  # it if you execute the stack refactor.
  class StackRefactorAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The action that CloudFormation takes on the stack.
    member action : (AWS::CloudFormation::StackRefactorActionType | ::String), "Action",
      xml_read: {name: "Action", kind: :enum}

    # The type that will be evaluated in the `StackRefactorAction`. The
    # following are potential `Entity` types:
    #
    # - `Stack`
    # - `Resource`
    member entity : (AWS::CloudFormation::StackRefactorActionEntity | ::String), "Entity",
      xml_read: {name: "Entity", kind: :enum}

    # The name or unique identifier associated with the physical instance of
    # the resource.
    member physical_resource_id : ::String, "PhysicalResourceId",
      xml_read: {name: "PhysicalResourceId", kind: :read_text}

    # A key-value pair that identifies the target resource. The key is an
    # identifier property (for example, `BucketName` for `AWS::S3::Bucket`
    # resources) and the value is the actual property value (for example,
    # `MyS3Bucket`).
    member resource_identifier : ::String, "ResourceIdentifier",
      xml_read: {name: "ResourceIdentifier", kind: :read_text}

    # A description to help you identify the refactor.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The detection type is one of the following:
    #
    # - Auto: CloudFormation figured out the mapping on its own.
    # - Manual: The customer provided the mapping in the `ResourceMapping`
    #   parameter.
    member detection : (AWS::CloudFormation::StackRefactorDetection | ::String), "Detection",
      xml_read: {name: "Detection", kind: :enum}

    # The description of the detection type.
    member detection_reason : ::String, "DetectionReason",
      xml_read: {name: "DetectionReason", kind: :read_text}

    # Assigns one or more tags to specified resources.
    member tag_resources : ::Array(AWS::CloudFormation::Tag), "TagResources",
      xml_read: {name: "TagResources", kind: :list, elem: :struct}

    # Removes one or more tags to specified resources.
    member untag_resources : ::Array(::String), "UntagResources",
      xml_read: {name: "UntagResources", kind: :list, elem: :read_text}

    # The mapping for the stack resource `Source` and stack resource
    # `Destination`.
    member resource_mapping : AWS::CloudFormation::ResourceMapping, "ResourceMapping",
      xml_read: {name: "ResourceMapping", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackRefactorActionEntity, StackRefactorActionEntity,
    {Resource, "RESOURCE", ""},
    {Stack, "STACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackRefactorActionType, StackRefactorActionType,
    {Move, "MOVE", ""},
    {Create, "CREATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackRefactorDetection, StackRefactorDetection,
    {Auto, "AUTO", ""},
    {Manual, "MANUAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackRefactorExecutionStatus, StackRefactorExecutionStatus,
    {Unavailable, "UNAVAILABLE", ""},
    {Available, "AVAILABLE", ""},
    {Obsolete, "OBSOLETE", ""},
    {ExecuteInProgress, "EXECUTE_IN_PROGRESS", ""},
    {ExecuteComplete, "EXECUTE_COMPLETE", ""},
    {ExecuteFailed, "EXECUTE_FAILED", ""},
    {RollbackInProgress, "ROLLBACK_IN_PROGRESS", ""},
    {RollbackComplete, "ROLLBACK_COMPLETE", ""},
    {RollbackFailed, "ROLLBACK_FAILED", ""},
  )

  # The specified stack refactor can't be found.
  class StackRefactorNotFoundException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackRefactorStatus, StackRefactorStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteComplete, "DELETE_COMPLETE", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # The summary of a stack refactor operation.
  class StackRefactorSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID associated with the stack refactor created from the
    # CreateStackRefactor action.
    member stack_refactor_id : ::String, "StackRefactorId",
      xml_read: {name: "StackRefactorId", kind: :read_text}

    # A description to help you identify the refactor.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The operation status that's provided after calling the
    # ExecuteStackRefactor action.
    member execution_status : (AWS::CloudFormation::StackRefactorExecutionStatus | ::String), "ExecutionStatus",
      xml_read: {name: "ExecutionStatus", kind: :enum}

    # A detailed explanation for the stack refactor `ExecutionStatus`.
    member execution_status_reason : ::String, "ExecutionStatusReason",
      xml_read: {name: "ExecutionStatusReason", kind: :read_text}

    # The stack refactor operation status that's provided after calling the
    # CreateStackRefactor action.
    member status : (AWS::CloudFormation::StackRefactorStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # A detailed explanation for the stack refactor `Status`.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    define_shape_methods
  end

  # The `StackResource` data type.
  class StackResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name associated with the stack.
    member stack_name : ::String, "StackName",
      xml_read: {name: "StackName", kind: :read_text}

    # Unique identifier of the stack.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # **Required.**
    # The logical name of the resource specified in the template.
    member logical_resource_id : ::String, "LogicalResourceId", required: true,
      xml_read: {name: "LogicalResourceId", kind: :read_text}

    # The name or unique identifier that corresponds to a physical instance
    # ID of a resource supported by CloudFormation.
    member physical_resource_id : ::String, "PhysicalResourceId",
      xml_read: {name: "PhysicalResourceId", kind: :read_text}

    # **Required.**
    # Type of resource. For more information, see [Amazon Web Services
    # resource and property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *CloudFormation User Guide*.
    member resource_type : ::String, "ResourceType", required: true,
      xml_read: {name: "ResourceType", kind: :read_text}

    # **Required.**
    # Time the status was updated.
    member timestamp : ::Time, "Timestamp", required: true,
      xml_read: {name: "Timestamp", kind: :read_time}

    # **Required.**
    # Current status of the resource.
    member resource_status : (AWS::CloudFormation::ResourceStatus | ::String), "ResourceStatus", required: true,
      xml_read: {name: "ResourceStatus", kind: :enum}

    # Success/failure message associated with the resource.
    member resource_status_reason : ::String, "ResourceStatusReason",
      xml_read: {name: "ResourceStatusReason", kind: :read_text}

    # User defined description associated with the resource.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # Information about whether the resource's actual configuration differs,
    # or has *drifted*, from its expected configuration, as defined in the
    # stack template and any values specified as template parameters. For
    # more information, see [Detect unmanaged configuration changes to
    # stacks and resources with drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html).
    member drift_information : AWS::CloudFormation::StackResourceDriftInformation, "DriftInformation",
      xml_read: {name: "DriftInformation", kind: :struct}

    # Contains information about the module from which the resource was
    # created, if the resource was created from a module included in the
    # stack template.
    member module_info : AWS::CloudFormation::ModuleInfo, "ModuleInfo",
      xml_read: {name: "ModuleInfo", kind: :struct}

    define_shape_methods
  end

  # Contains detailed information about the specified stack resource.
  class StackResourceDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name associated with the stack.
    member stack_name : ::String, "StackName",
      xml_read: {name: "StackName", kind: :read_text}

    # Unique identifier of the stack.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # **Required.**
    # The logical name of the resource specified in the template.
    member logical_resource_id : ::String, "LogicalResourceId", required: true,
      xml_read: {name: "LogicalResourceId", kind: :read_text}

    # The name or unique identifier that corresponds to a physical instance
    # ID of a resource supported by CloudFormation.
    member physical_resource_id : ::String, "PhysicalResourceId",
      xml_read: {name: "PhysicalResourceId", kind: :read_text}

    # **Required.**
    # Type of resource. For more information, see [Amazon Web Services
    # resource and property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *CloudFormation User Guide*.
    member resource_type : ::String, "ResourceType", required: true,
      xml_read: {name: "ResourceType", kind: :read_text}

    # **Required.**
    # Time the status was updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", required: true,
      xml_read: {name: "LastUpdatedTimestamp", kind: :read_time}

    # **Required.**
    # Current status of the resource.
    member resource_status : (AWS::CloudFormation::ResourceStatus | ::String), "ResourceStatus", required: true,
      xml_read: {name: "ResourceStatus", kind: :enum}

    # Success/failure message associated with the resource.
    member resource_status_reason : ::String, "ResourceStatusReason",
      xml_read: {name: "ResourceStatusReason", kind: :read_text}

    # User defined description associated with the resource.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The content of the `Metadata` attribute declared for the resource. For
    # more information, see [Metadata
    # attribute](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-attribute-metadata.html)
    # in the *CloudFormation User Guide*.
    member metadata : ::String, "Metadata",
      xml_read: {name: "Metadata", kind: :read_text}

    # Information about whether the resource's actual configuration differs,
    # or has *drifted*, from its expected configuration, as defined in the
    # stack template and any values specified as template parameters. For
    # more information, see [Detect unmanaged configuration changes to
    # stacks and resources with drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html).
    member drift_information : AWS::CloudFormation::StackResourceDriftInformation, "DriftInformation",
      xml_read: {name: "DriftInformation", kind: :struct}

    # Contains information about the module from which the resource was
    # created, if the resource was created from a module included in the
    # stack template.
    member module_info : AWS::CloudFormation::ModuleInfo, "ModuleInfo",
      xml_read: {name: "ModuleInfo", kind: :struct}

    define_shape_methods
  end

  # Contains the drift information for a resource that has been checked for
  # drift. This includes actual and expected property values for resources
  # in which CloudFormation has detected drift. Only resource properties
  # explicitly defined in the stack template are checked for drift. For more
  # information, see [Detect unmanaged configuration changes to stacks and
  # resources with drift
  # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html).
  #
  # Resources that don't currently support drift detection can't be checked.
  # For a list of resources that support drift detection, see [Resource type
  # support for imports and drift
  # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html).
  #
  # Use DetectStackResourceDrift to detect drift on individual resources, or
  # DetectStackDrift to detect drift on all resources in a given stack that
  # support drift detection.
  class StackResourceDrift
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The ID of the stack.
    member stack_id : ::String, "StackId", required: true,
      xml_read: {name: "StackId", kind: :read_text}

    # **Required.**
    # The logical name of the resource specified in the template.
    member logical_resource_id : ::String, "LogicalResourceId", required: true,
      xml_read: {name: "LogicalResourceId", kind: :read_text}

    # The name or unique identifier that corresponds to a physical instance
    # ID of a resource supported by CloudFormation.
    member physical_resource_id : ::String, "PhysicalResourceId",
      xml_read: {name: "PhysicalResourceId", kind: :read_text}

    # Context information that enables CloudFormation to uniquely identify a
    # resource. CloudFormation uses context key-value pairs in cases where a
    # resource's logical and physical IDs aren't enough to uniquely identify
    # that resource. Each context key-value pair specifies a unique resource
    # that contains the targeted resource.
    member physical_resource_id_context : ::Array(AWS::CloudFormation::PhysicalResourceIdContextKeyValuePair), "PhysicalResourceIdContext",
      xml_read: {name: "PhysicalResourceIdContext", kind: :list, elem: :struct}

    # **Required.**
    # The type of the resource.
    member resource_type : ::String, "ResourceType", required: true,
      xml_read: {name: "ResourceType", kind: :read_text}

    # A JSON structure that contains the expected property values of the
    # stack resource, as defined in the stack template and any values
    # specified as template parameters.
    #
    # For resources whose `StackResourceDriftStatus` is `DELETED`, this
    # structure will not be present.
    member expected_properties : ::String, "ExpectedProperties",
      xml_read: {name: "ExpectedProperties", kind: :read_text}

    # A JSON structure that contains the actual property values of the stack
    # resource.
    #
    # For resources whose `StackResourceDriftStatus` is `DELETED`, this
    # structure will not be present.
    member actual_properties : ::String, "ActualProperties",
      xml_read: {name: "ActualProperties", kind: :read_text}

    # A collection of the resource properties whose actual values differ
    # from their expected values. These will be present only for resources
    # whose `StackResourceDriftStatus` is `MODIFIED`.
    member property_differences : ::Array(AWS::CloudFormation::PropertyDifference), "PropertyDifferences",
      xml_read: {name: "PropertyDifferences", kind: :list, elem: :struct}

    # **Required.**
    # Status of the resource's actual configuration compared to its expected
    # configuration.
    #
    # - `DELETED`: The resource differs from its expected template
    #   configuration because the resource has been deleted.
    # - `MODIFIED`: One or more resource properties differ from their
    #   expected values (as defined in the stack template and any values
    #   specified as template parameters).
    # - `IN_SYNC`: The resource's actual configuration matches its expected
    #   template configuration.
    # - `NOT_CHECKED`: CloudFormation does not currently return this value.
    # - `UNKNOWN`: CloudFormation could not run drift detection for the
    #   resource. See the `DriftStatusReason` for details.
    member stack_resource_drift_status : (AWS::CloudFormation::StackResourceDriftStatus | ::String), "StackResourceDriftStatus", required: true,
      xml_read: {name: "StackResourceDriftStatus", kind: :enum}

    # **Required.**
    # Time at which CloudFormation performed drift detection on the stack
    # resource.
    member timestamp : ::Time, "Timestamp", required: true,
      xml_read: {name: "Timestamp", kind: :read_time}

    # Contains information about the module from which the resource was
    # created, if the resource was created from a module included in the
    # stack template.
    member module_info : AWS::CloudFormation::ModuleInfo, "ModuleInfo",
      xml_read: {name: "ModuleInfo", kind: :struct}

    # The reason for the drift status.
    member drift_status_reason : ::String, "DriftStatusReason",
      xml_read: {name: "DriftStatusReason", kind: :read_text}

    define_shape_methods
  end

  # Contains information about whether the resource's actual configuration
  # differs, or has *drifted*, from its expected configuration.
  class StackResourceDriftInformation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Status of the resource's actual configuration compared to its expected
    # configuration
    #
    # - `DELETED`: The resource differs from its expected configuration in
    #   that it has been deleted.
    # - `MODIFIED`: The resource differs from its expected configuration.
    # - `NOT_CHECKED`: CloudFormation has not checked if the resource
    #   differs from its expected configuration. Any resources that do not
    #   currently support drift detection have a status of `NOT_CHECKED`.
    #   For more information, see [Resource type support for imports and
    #   drift
    #   detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html).
    # - `IN_SYNC`: The resource's actual configuration matches its expected
    #   configuration.
    member stack_resource_drift_status : (AWS::CloudFormation::StackResourceDriftStatus | ::String), "StackResourceDriftStatus", required: true,
      xml_read: {name: "StackResourceDriftStatus", kind: :enum}

    # When CloudFormation last checked if the resource had drifted from its
    # expected configuration.
    member last_check_timestamp : ::Time, "LastCheckTimestamp",
      xml_read: {name: "LastCheckTimestamp", kind: :read_time}

    define_shape_methods
  end

  # Summarizes information about whether the resource's actual configuration
  # differs, or has *drifted*, from its expected configuration.
  class StackResourceDriftInformationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Status of the resource's actual configuration compared to its expected
    # configuration.
    #
    # - `DELETED`: The resource differs from its expected configuration in
    #   that it has been deleted.
    # - `MODIFIED`: The resource differs from its expected configuration.
    # - `NOT_CHECKED`: CloudFormation hasn't checked if the resource differs
    #   from its expected configuration. Any resources that don't currently
    #   support drift detection have a status of `NOT_CHECKED`. For more
    #   information, see [Resource type support for imports and drift
    #   detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html).
    #   If you performed a ContinueUpdateRollback operation on a stack,
    #   resources skipped using `ResourcesToSkip` or `ForceRollback` also
    #   have a status of `NOT_CHECKED`. To detect whether a skipped resource
    #   actually differs from the template, run DetectStackResourceDrift.
    #   For more information about skipping resources during rollback
    #   operations, see [Continue rolling back an
    #   update](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-continueupdaterollback.html)
    #   in the *CloudFormation User Guide*.
    # - `IN_SYNC`: The resource's actual configuration matches its expected
    #   configuration.
    member stack_resource_drift_status : (AWS::CloudFormation::StackResourceDriftStatus | ::String), "StackResourceDriftStatus", required: true,
      xml_read: {name: "StackResourceDriftStatus", kind: :enum}

    # When CloudFormation last checked if the resource had drifted from its
    # expected configuration.
    member last_check_timestamp : ::Time, "LastCheckTimestamp",
      xml_read: {name: "LastCheckTimestamp", kind: :read_time}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackResourceDriftStatus, StackResourceDriftStatus,
    {InSync, "IN_SYNC", ""},
    {Modified, "MODIFIED", ""},
    {Deleted, "DELETED", ""},
    {NotChecked, "NOT_CHECKED", ""},
    {Unknown, "UNKNOWN", ""},
    {Unsupported, "UNSUPPORTED", ""},
  )

  # Contains high-level information about the specified stack resource.
  class StackResourceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The logical name of the resource specified in the template.
    member logical_resource_id : ::String, "LogicalResourceId", required: true,
      xml_read: {name: "LogicalResourceId", kind: :read_text}

    # The name or unique identifier that corresponds to a physical instance
    # ID of the resource.
    member physical_resource_id : ::String, "PhysicalResourceId",
      xml_read: {name: "PhysicalResourceId", kind: :read_text}

    # **Required.**
    # Type of resource. (For more information, see [Amazon Web Services
    # resource and property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *CloudFormation User Guide*.)
    member resource_type : ::String, "ResourceType", required: true,
      xml_read: {name: "ResourceType", kind: :read_text}

    # **Required.**
    # Time the status was updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", required: true,
      xml_read: {name: "LastUpdatedTimestamp", kind: :read_time}

    # **Required.**
    # Current status of the resource.
    member resource_status : (AWS::CloudFormation::ResourceStatus | ::String), "ResourceStatus", required: true,
      xml_read: {name: "ResourceStatus", kind: :enum}

    # Success/failure message associated with the resource.
    member resource_status_reason : ::String, "ResourceStatusReason",
      xml_read: {name: "ResourceStatusReason", kind: :read_text}

    # Information about whether the resource's actual configuration differs,
    # or has *drifted*, from its expected configuration, as defined in the
    # stack template and any values specified as template parameters. For
    # more information, see [Detect unmanaged configuration changes to
    # stacks and resources with drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html).
    member drift_information : AWS::CloudFormation::StackResourceDriftInformationSummary, "DriftInformation",
      xml_read: {name: "DriftInformation", kind: :struct}

    # Contains information about the module from which the resource was
    # created, if the resource was created from a module included in the
    # stack template.
    member module_info : AWS::CloudFormation::ModuleInfo, "ModuleInfo",
      xml_read: {name: "ModuleInfo", kind: :struct}

    define_shape_methods
  end

  # A structure that contains information about a StackSet. With StackSets,
  # you can provision stacks across Amazon Web Services accounts and Regions
  # from a single CloudFormation template. Each stack is based on the same
  # CloudFormation template, but you can customize individual stacks using
  # parameters.
  class StackSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name that's associated with the StackSet.
    member stack_set_name : ::String, "StackSetName",
      xml_read: {name: "StackSetName", kind: :read_text}

    # The ID of the StackSet.
    member stack_set_id : ::String, "StackSetId",
      xml_read: {name: "StackSetId", kind: :read_text}

    # A description of the StackSet that you specify when the StackSet is
    # created or updated.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The status of the StackSet.
    member status : (AWS::CloudFormation::StackSetStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The structure that contains the body of the template that was used to
    # create or update the StackSet.
    member template_body : ::String, "TemplateBody",
      xml_read: {name: "TemplateBody", kind: :read_text}

    # A list of input parameters for a StackSet.
    member parameters : ::Array(AWS::CloudFormation::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    # The capabilities that are allowed in the StackSet. Some StackSet
    # templates might include resources that can affect permissions in your
    # Amazon Web Services account—for example, by creating new Identity
    # and Access Management (IAM) users. For more information, see
    # [Acknowledging IAM resources in CloudFormation
    # templates](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities).
    member capabilities : ::Array((AWS::CloudFormation::Capability | ::String)), "Capabilities",
      xml_read: {name: "Capabilities", kind: :list, elem: :enum}

    # A list of tags that specify information about the StackSet. A maximum
    # number of 50 tags can be specified.
    member tags : ::Array(AWS::CloudFormation::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # The Amazon Resource Name (ARN) of the StackSet.
    member stack_set_arn : ::String, "StackSetARN",
      xml_read: {name: "StackSetARN", kind: :read_text}

    # The Amazon Resource Name (ARN) of the IAM role used to create or
    # update the stack set.
    #
    # Use customized administrator roles to control which users or groups
    # can manage specific StackSets within the same administrator account.
    # For more information, see [Prerequisites for using CloudFormation
    # StackSets](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs.html)
    # in the *CloudFormation User Guide*.
    member administration_role_arn : ::String, "AdministrationRoleARN",
      xml_read: {name: "AdministrationRoleARN", kind: :read_text}

    # The name of the IAM execution role used to create or update the
    # StackSet.
    #
    # Use customized execution roles to control which stack resources users
    # and groups can include in their StackSets.
    member execution_role_name : ::String, "ExecutionRoleName",
      xml_read: {name: "ExecutionRoleName", kind: :read_text}

    # Detailed information about the drift status of the StackSet.
    #
    # For StackSets, contains information about the last *completed* drift
    # operation performed on the StackSet. Information about drift
    # operations currently in progress isn't included.
    member stack_set_drift_detection_details : AWS::CloudFormation::StackSetDriftDetectionDetails, "StackSetDriftDetectionDetails",
      xml_read: {name: "StackSetDriftDetectionDetails", kind: :struct}

    # Describes whether StackSets automatically deploys to Organizations
    # accounts that are added to a target organization or organizational
    # unit (OU). Valid only if the StackSet uses service-managed
    # permissions.
    member auto_deployment : AWS::CloudFormation::AutoDeployment, "AutoDeployment",
      xml_read: {name: "AutoDeployment", kind: :struct}

    # Describes how the IAM roles required for StackSet operations are
    # created.
    #
    # - With `self-managed` permissions, you must create the administrator
    #   and execution roles required to deploy to target accounts. For more
    #   information, see [Grant self-managed
    #   permissions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html).
    # - With `service-managed` permissions, StackSets automatically creates
    #   the IAM roles required to deploy to accounts managed by
    #   Organizations. For more information, see [Activate trusted access
    #   for StackSets with
    #   Organizations](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-activate-trusted-access.html).
    member permission_model : (AWS::CloudFormation::PermissionModels | ::String), "PermissionModel",
      xml_read: {name: "PermissionModel", kind: :enum}

    # [Service-managed permissions] The organization root ID or
    # organizational unit (OU) IDs that you specified for
    # [DeploymentTargets](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DeploymentTargets.html).
    member organizational_unit_ids : ::Array(::String), "OrganizationalUnitIds",
      xml_read: {name: "OrganizationalUnitIds", kind: :list, elem: :read_text}

    # Describes whether StackSets performs non-conflicting operations
    # concurrently and queues conflicting operations.
    member managed_execution : AWS::CloudFormation::ManagedExecution, "ManagedExecution",
      xml_read: {name: "ManagedExecution", kind: :struct}

    # Returns a list of all Amazon Web Services Regions the given StackSet
    # has stack instances deployed in. The Amazon Web Services Regions list
    # output is in no particular order.
    member regions : ::Array(::String), "Regions",
      xml_read: {name: "Regions", kind: :list, elem: :read_text}

    # The Amazon S3 bucket path where CloudFormation stores the execution
    # role stack template body. CloudFormation uses this bucket only when
    # you specify a custom execution role template.
    member stack_set_output_bucket_path : ::String, "StackSetOutputBucketPath",
      xml_read: {name: "StackSetOutputBucketPath", kind: :read_text}

    define_shape_methods
  end

  # One of the targets for the StackSet. Returned by the
  # [ListStackSetAutoDeploymentTargets](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ListStackSetAutoDeploymentTargets.html)
  # API operation.
  class StackSetAutoDeploymentTargetSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The organization root ID or organizational unit (OU) IDs where the
    # StackSet is targeted.
    member organizational_unit_id : ::String, "OrganizationalUnitId",
      xml_read: {name: "OrganizationalUnitId", kind: :read_text}

    # The list of Regions targeted for this organization or OU.
    member regions : ::Array(::String), "Regions",
      xml_read: {name: "Regions", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Detailed information about the drift status of the StackSet.
  #
  # For StackSets, contains information about the last *completed* drift
  # operation performed on the StackSet. Information about drift operations
  # in-progress isn't included.
  #
  # For StackSet operations, includes information about drift operations
  # currently being performed on the StackSet.
  #
  # For more information, see [Performing drift detection on CloudFormation
  # StackSets](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-drift.html)
  # in the *CloudFormation User Guide*.
  class StackSetDriftDetectionDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Status of the StackSet's actual configuration compared to its expected
    # template and parameter configuration.
    #
    # - `DRIFTED`: One or more of the stack instances belonging to the
    #   StackSet differs from the expected template and parameter
    #   configuration. A stack instance is considered to have drifted if one
    #   or more of the resources in the associated stack have drifted.
    # - `NOT_CHECKED`: CloudFormation hasn't checked the StackSet for drift.
    # - `IN_SYNC`: All of the stack instances belonging to the StackSet
    #   stack match the expected template and parameter configuration.
    member drift_status : (AWS::CloudFormation::StackSetDriftStatus | ::String), "DriftStatus",
      xml_read: {name: "DriftStatus", kind: :enum}

    # The status of the StackSet drift detection operation.
    #
    # - `COMPLETED`: The drift detection operation completed without failing
    #   on any stack instances.
    # - `FAILED`: The drift detection operation exceeded the specified
    #   failure tolerance.
    # - `PARTIAL_SUCCESS`: The drift detection operation completed without
    #   exceeding the failure tolerance for the operation.
    # - `IN_PROGRESS`: The drift detection operation is currently being
    #   performed.
    # - `STOPPED`: The user has canceled the drift detection operation.
    member drift_detection_status : (AWS::CloudFormation::StackSetDriftDetectionStatus | ::String), "DriftDetectionStatus",
      xml_read: {name: "DriftDetectionStatus", kind: :enum}

    # Most recent time when CloudFormation performed a drift detection
    # operation on the StackSet. This value will be `NULL` for any StackSet
    # that drift detection hasn't yet been performed on.
    member last_drift_check_timestamp : ::Time, "LastDriftCheckTimestamp",
      xml_read: {name: "LastDriftCheckTimestamp", kind: :read_time}

    # The total number of stack instances belonging to this StackSet.
    #
    # The total number of stack instances is equal to the total of:
    #
    # - Stack instances that match the StackSet configuration.
    # - Stack instances that have drifted from the StackSet configuration.
    # - Stack instances where the drift detection operation has failed.
    # - Stack instances currently being checked for drift.
    member total_stack_instances_count : ::Int32, "TotalStackInstancesCount",
      xml_read: {name: "TotalStackInstancesCount", kind: :read_i32}

    # The number of stack instances that have drifted from the expected
    # template and parameter configuration of the StackSet. A stack instance
    # is considered to have drifted if one or more of the resources in the
    # associated stack don't match their expected configuration.
    member drifted_stack_instances_count : ::Int32, "DriftedStackInstancesCount",
      xml_read: {name: "DriftedStackInstancesCount", kind: :read_i32}

    # The number of stack instances which match the expected template and
    # parameter configuration of the StackSet.
    member in_sync_stack_instances_count : ::Int32, "InSyncStackInstancesCount",
      xml_read: {name: "InSyncStackInstancesCount", kind: :read_i32}

    # The number of stack instances that are currently being checked for
    # drift.
    member in_progress_stack_instances_count : ::Int32, "InProgressStackInstancesCount",
      xml_read: {name: "InProgressStackInstancesCount", kind: :read_i32}

    # The number of stack instances for which the drift detection operation
    # failed.
    member failed_stack_instances_count : ::Int32, "FailedStackInstancesCount",
      xml_read: {name: "FailedStackInstancesCount", kind: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackSetDriftDetectionStatus, StackSetDriftDetectionStatus,
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {PartialSuccess, "PARTIAL_SUCCESS", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Stopped, "STOPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackSetDriftStatus, StackSetDriftStatus,
    {Drifted, "DRIFTED", ""},
    {InSync, "IN_SYNC", ""},
    {NotChecked, "NOT_CHECKED", ""},
  )

  # You can't yet delete this StackSet, because it still contains one or
  # more stack instances. Delete all stack instances from the StackSet
  # before deleting the StackSet.
  class StackSetNotEmptyException < ServiceError
    query_error
  end

  # The specified StackSet doesn't exist.
  class StackSetNotFoundException < ServiceError
    query_error
  end

  # The structure that contains information about a StackSet operation.
  class StackSetOperation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique ID of a StackSet operation.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    # The ID of the StackSet.
    member stack_set_id : ::String, "StackSetId",
      xml_read: {name: "StackSetId", kind: :read_text}

    # The type of StackSet operation: `CREATE`, `UPDATE`, or `DELETE`.
    # Create and delete operations affect only the specified stack instances
    # that are associated with the specified StackSet. Update operations
    # affect both the StackSet itself, in addition to *all* associated stack
    # instances.
    member action : (AWS::CloudFormation::StackSetOperationAction | ::String), "Action",
      xml_read: {name: "Action", kind: :enum}

    # The status of the operation.
    #
    # - `FAILED`: The operation exceeded the specified failure tolerance.
    #   The failure tolerance value that you've set for an operation is
    #   applied for each Region during stack create and update operations.
    #   If the number of failed stacks within a Region exceeds the failure
    #   tolerance, the status of the operation in the Region is set to
    #   `FAILED`. This in turn sets the status of the operation as a whole
    #   to `FAILED`, and CloudFormation cancels the operation in any
    #   remaining Regions.
    # - `QUEUED`: [Service-managed permissions] For automatic deployments
    #   that require a sequence of operations, the operation is queued to be
    #   performed. For more information, see the [StackSets status
    #   codes](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-status-codes)
    #   in the *CloudFormation User Guide*.
    # - `RUNNING`: The operation is currently being performed.
    # - `STOPPED`: The user has canceled the operation.
    # - `STOPPING`: The operation is in the process of stopping, at user
    #   request.
    # - `SUCCEEDED`: The operation completed creating or updating all the
    #   specified stacks without exceeding the failure tolerance for the
    #   operation.
    member status : (AWS::CloudFormation::StackSetOperationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The preferences for how CloudFormation performs this StackSet
    # operation.
    member operation_preferences : AWS::CloudFormation::StackSetOperationPreferences, "OperationPreferences",
      xml_read: {name: "OperationPreferences", kind: :struct}

    # For StackSet operations of action type `DELETE`, specifies whether to
    # remove the stack instances from the specified StackSet, but doesn't
    # delete the stacks. You can't re-associate a retained stack, or add an
    # existing, saved stack to a new StackSet.
    member retain_stacks : ::Bool, "RetainStacks",
      xml_read: {name: "RetainStacks", kind: :read_bool}

    # The Amazon Resource Name (ARN) of the IAM role used to perform this
    # StackSet operation.
    #
    # Use customized administrator roles to control which users or groups
    # can manage specific StackSets within the same administrator account.
    # For more information, see [Grant self-managed
    # permissions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html)
    # in the *CloudFormation User Guide*.
    member administration_role_arn : ::String, "AdministrationRoleARN",
      xml_read: {name: "AdministrationRoleARN", kind: :read_text}

    # The name of the IAM execution role used to create or update the
    # StackSet.
    #
    # Use customized execution roles to control which stack resources users
    # and groups can include in their StackSets.
    member execution_role_name : ::String, "ExecutionRoleName",
      xml_read: {name: "ExecutionRoleName", kind: :read_text}

    # The time at which the operation was initiated. Note that the creation
    # times for the stack set operation might differ from the creation time
    # of the individual stacks themselves. This is because CloudFormation
    # needs to perform preparatory work for the operation, such as
    # dispatching the work to the requested Regions, before actually
    # creating the first stacks.
    member creation_timestamp : ::Time, "CreationTimestamp",
      xml_read: {name: "CreationTimestamp", kind: :read_time}

    # The time at which the StackSet operation ended, across all accounts
    # and Regions specified. Note that this doesn't necessarily mean that
    # the StackSet operation was successful, or even attempted, in each
    # account or Region.
    member end_timestamp : ::Time, "EndTimestamp",
      xml_read: {name: "EndTimestamp", kind: :read_time}

    # The Organizations accounts affected by the stack operation. Valid only
    # if the StackSet uses service-managed permissions.
    member deployment_targets : AWS::CloudFormation::DeploymentTargets, "DeploymentTargets",
      xml_read: {name: "DeploymentTargets", kind: :struct}

    # Detailed information about the drift status of the StackSet. This
    # includes information about drift operations currently being performed
    # on the StackSet.
    #
    # This information will only be present for StackSet operations whose
    # `Action` type is `DETECT_DRIFT`.
    #
    # For more information, see [Performing drift detection on
    # CloudFormation
    # StackSets](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-drift.html)
    # in the *CloudFormation User Guide*.
    member stack_set_drift_detection_details : AWS::CloudFormation::StackSetDriftDetectionDetails, "StackSetDriftDetectionDetails",
      xml_read: {name: "StackSetDriftDetectionDetails", kind: :struct}

    # The status of the operation in details.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # Detailed information about the StackSet operation.
    member status_details : AWS::CloudFormation::StackSetOperationStatusDetails, "StatusDetails",
      xml_read: {name: "StatusDetails", kind: :struct}

    # The progress detail for each Region of the operation, keyed by Region.
    # Each entry reports the stack instances deployment progress for that
    # Region. This field is returned only by DescribeStackSetOperation. It
    # is not included in the ListStackSetOperations summary.
    member regional_status_details : ::Hash(::String, AWS::CloudFormation::RegionalStatusDetail), "RegionalStatusDetails",
      xml_read: {name: "RegionalStatusDetails", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { RegionalStatusDetail.from_xml(reader) })}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackSetOperationAction, StackSetOperationAction,
    {Create, "CREATE", ""},
    {Update, "UPDATE", ""},
    {Delete, "DELETE", ""},
    {DetectDrift, "DETECT_DRIFT", ""},
  )

  # The user-specified preferences for how CloudFormation performs a
  # StackSet operation.
  #
  # For more information about maximum concurrent accounts and failure
  # tolerance, see [StackSet operation
  # options](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options).
  #
  # **Note:**
  #
  # `StackSetOperationPreferences` don't apply to `AutoDeployment`, even if
  # it's enabled.
  class StackSetOperationPreferences
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The concurrency type of deploying StackSets operations in Regions,
    # could be in parallel or one Region at a time.
    member region_concurrency_type : (AWS::CloudFormation::RegionConcurrencyType | ::String), "RegionConcurrencyType",
      query: {key: "RegionConcurrencyType", kind: :scalar},
      xml_read: {name: "RegionConcurrencyType", kind: :enum}

    # The order of the Regions where you want to perform the stack
    # operation.
    member region_order : ::Array(::String), "RegionOrder",
      query: {key: "RegionOrder", kind: :list},
      xml_read: {name: "RegionOrder", kind: :list, elem: :read_text}

    # The number of accounts per Region this operation can fail in before
    # CloudFormation stops the operation in that Region. If the operation is
    # stopped in a Region, CloudFormation doesn't attempt the operation in
    # any subsequent Regions.
    #
    # You can specify either `FailureToleranceCount` or
    # `FailureTolerancePercentage`, but not both.
    #
    # By default, `0` is specified.
    member failure_tolerance_count : ::Int32, "FailureToleranceCount",
      query: {key: "FailureToleranceCount", kind: :scalar},
      xml_read: {name: "FailureToleranceCount", kind: :read_i32}

    # The percentage of accounts per Region this stack operation can fail in
    # before CloudFormation stops the operation in that Region. If the
    # operation is stopped in a Region, CloudFormation doesn't attempt the
    # operation in any subsequent Regions.
    #
    # When calculating the number of accounts based on the specified
    # percentage, CloudFormation rounds *down* to the next whole number.
    #
    # You can specify either `FailureToleranceCount` or
    # `FailureTolerancePercentage`, but not both.
    #
    # By default, `0` is specified.
    member failure_tolerance_percentage : ::Int32, "FailureTolerancePercentage",
      query: {key: "FailureTolerancePercentage", kind: :scalar},
      xml_read: {name: "FailureTolerancePercentage", kind: :read_i32}

    # The maximum number of accounts in which to perform this operation at
    # one time. This can depend on the value of `FailureToleranceCount`
    # depending on your `ConcurrencyMode`. `MaxConcurrentCount` is at most
    # one more than the `FailureToleranceCount` if you're using
    # `STRICT_FAILURE_TOLERANCE`.
    #
    # Note that this setting lets you specify the *maximum* for operations.
    # For large deployments, under certain circumstances the actual number
    # of accounts acted upon concurrently may be lower due to service
    # throttling.
    #
    # You can specify either `MaxConcurrentCount` or
    # `MaxConcurrentPercentage`, but not both.
    #
    # By default, `1` is specified.
    member max_concurrent_count : ::Int32, "MaxConcurrentCount",
      query: {key: "MaxConcurrentCount", kind: :scalar},
      xml_read: {name: "MaxConcurrentCount", kind: :read_i32}

    # The maximum percentage of accounts in which to perform this operation
    # at one time.
    #
    # When calculating the number of accounts based on the specified
    # percentage, CloudFormation rounds down to the next whole number. This
    # is true except in cases where rounding down would result is zero. In
    # this case, CloudFormation sets the number as one instead.
    #
    # Note that this setting lets you specify the *maximum* for operations.
    # For large deployments, under certain circumstances the actual number
    # of accounts acted upon concurrently may be lower due to service
    # throttling.
    #
    # You can specify either `MaxConcurrentCount` or
    # `MaxConcurrentPercentage`, but not both.
    #
    # By default, `1` is specified.
    member max_concurrent_percentage : ::Int32, "MaxConcurrentPercentage",
      query: {key: "MaxConcurrentPercentage", kind: :scalar},
      xml_read: {name: "MaxConcurrentPercentage", kind: :read_i32}

    # Specifies how the concurrency level behaves during the operation
    # execution.
    #
    # - `STRICT_FAILURE_TOLERANCE`: This option dynamically lowers the
    #   concurrency level to ensure the number of failed accounts never
    #   exceeds the value of `FailureToleranceCount` +1. The initial actual
    #   concurrency is set to the lower of either the value of the
    #   `MaxConcurrentCount`, or the value of `FailureToleranceCount` +1.
    #   The actual concurrency is then reduced proportionally by the number
    #   of failures. This is the default behavior. If failure tolerance or
    #   Maximum concurrent accounts are set to percentages, the behavior is
    #   similar.
    # - `SOFT_FAILURE_TOLERANCE`: This option decouples
    #   `FailureToleranceCount` from the actual concurrency. This allows
    #   StackSet operations to run at the concurrency level set by the
    #   `MaxConcurrentCount` value, or `MaxConcurrentPercentage`, regardless
    #   of the number of failures.
    member concurrency_mode : (AWS::CloudFormation::ConcurrencyMode | ::String), "ConcurrencyMode",
      query: {key: "ConcurrencyMode", kind: :scalar},
      xml_read: {name: "ConcurrencyMode", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackSetOperationResultStatus, StackSetOperationResultStatus,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # The structure that contains information about a specified operation's
  # results for a given account in a given Region.
  class StackSetOperationResultSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # [Self-managed permissions] The name of the Amazon Web Services account
    # for this operation result.
    member account : ::String, "Account",
      xml_read: {name: "Account", kind: :read_text}

    # The name of the Amazon Web Services Region for this operation result.
    member region : ::String, "Region",
      xml_read: {name: "Region", kind: :read_text}

    # The result status of the StackSet operation for the given account in
    # the given Region.
    #
    # - `CANCELLED`: The operation in the specified account and Region has
    #   been canceled. This is either because a user has stopped the
    #   StackSet operation, or because the failure tolerance of the StackSet
    #   operation has been exceeded.
    # - `FAILED`: The operation in the specified account and Region failed.
    #   If the StackSet operation fails in enough accounts within a Region,
    #   the failure tolerance for the StackSet operation as a whole might be
    #   exceeded.
    # - `RUNNING`: The operation in the specified account and Region is
    #   currently in progress.
    # - `PENDING`: The operation in the specified account and Region has yet
    #   to start.
    # - `SUCCEEDED`: The operation in the specified account and Region
    #   completed successfully.
    member status : (AWS::CloudFormation::StackSetOperationResultStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The reason for the assigned result status.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # The results of the account gate function CloudFormation invokes, if
    # present, before proceeding with StackSet operations in an account.
    member account_gate_result : AWS::CloudFormation::AccountGateResult, "AccountGateResult",
      xml_read: {name: "AccountGateResult", kind: :struct}

    # [Service-managed permissions] The organization root ID or
    # organizational unit (OU) IDs that you specified for
    # [DeploymentTargets](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DeploymentTargets.html).
    member organizational_unit_id : ::String, "OrganizationalUnitId",
      xml_read: {name: "OrganizationalUnitId", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackSetOperationStatus, StackSetOperationStatus,
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Queued, "QUEUED", ""},
  )

  # Detailed information about the StackSet operation.
  class StackSetOperationStatusDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The detailed progress information for the individual stages of the
    # StackSet operation: the role provisioning stage and the stack
    # instances deployment stage.
    member stages : AWS::CloudFormation::Stages, "Stages",
      xml_read: {name: "Stages", kind: :struct}

    # The total number of accounts targeted by this StackSet operation.
    # Self-managed operations and service-managed operations that do not
    # provision roles also report this value when it is known.
    # CloudFormation populates this value after it resolves the target
    # accounts. Until then, this field is not present.
    member total_accounts_count : ::Int32, "TotalAccountsCount",
      xml_read: {name: "TotalAccountsCount", kind: :read_i32}

    # The total number of stack instances targeted by this StackSet
    # operation. CloudFormation populates this value after it resolves the
    # target stack instances. Until then, this field is not present.
    member total_stack_instances_count : ::Int32, "TotalStackInstancesCount",
      xml_read: {name: "TotalStackInstancesCount", kind: :read_i32}

    # The number of stack instances for which the StackSet operation failed.
    member failed_stack_instances_count : ::Int32, "FailedStackInstancesCount",
      xml_read: {name: "FailedStackInstancesCount", kind: :read_i32}

    define_shape_methods
  end

  # The structures that contain summary information about the specified
  # operation.
  class StackSetOperationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique ID of the StackSet operation.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    # The type of operation: `CREATE`, `UPDATE`, or `DELETE`. Create and
    # delete operations affect only the specified stack instances that are
    # associated with the specified StackSet. Update operations affect both
    # the StackSet itself and *all* associated StackSet instances.
    member action : (AWS::CloudFormation::StackSetOperationAction | ::String), "Action",
      xml_read: {name: "Action", kind: :enum}

    # The overall status of the operation.
    #
    # - `FAILED`: The operation exceeded the specified failure tolerance.
    #   The failure tolerance value that you've set for an operation is
    #   applied for each Region during stack create and update operations.
    #   If the number of failed stacks within a Region exceeds the failure
    #   tolerance, the status of the operation in the Region is set to
    #   `FAILED`. This in turn sets the status of the operation as a whole
    #   to `FAILED`, and CloudFormation cancels the operation in any
    #   remaining Regions.
    # - `QUEUED`: [Service-managed permissions] For automatic deployments
    #   that require a sequence of operations, the operation is queued to be
    #   performed. For more information, see the [StackSet status
    #   codes](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-status-codes)
    #   in the *CloudFormation User Guide*.
    # - `RUNNING`: The operation is currently being performed.
    # - `STOPPED`: The user has canceled the operation.
    # - `STOPPING`: The operation is in the process of stopping, at user
    #   request.
    # - `SUCCEEDED`: The operation completed creating or updating all the
    #   specified stacks without exceeding the failure tolerance for the
    #   operation.
    member status : (AWS::CloudFormation::StackSetOperationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The time at which the operation was initiated. Note that the creation
    # times for the StackSet operation might differ from the creation time
    # of the individual stacks themselves. This is because CloudFormation
    # needs to perform preparatory work for the operation, such as
    # dispatching the work to the requested Regions, before actually
    # creating the first stacks.
    member creation_timestamp : ::Time, "CreationTimestamp",
      xml_read: {name: "CreationTimestamp", kind: :read_time}

    # The time at which the StackSet operation ended, across all accounts
    # and Regions specified. Note that this doesn't necessarily mean that
    # the StackSet operation was successful, or even attempted, in each
    # account or Region.
    member end_timestamp : ::Time, "EndTimestamp",
      xml_read: {name: "EndTimestamp", kind: :read_time}

    # The status of the operation in details.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # Detailed information about the StackSet operation.
    member status_details : AWS::CloudFormation::StackSetOperationStatusDetails, "StatusDetails",
      xml_read: {name: "StatusDetails", kind: :struct}

    # The user-specified preferences for how CloudFormation performs a
    # StackSet operation.
    #
    # For more information about maximum concurrent accounts and failure
    # tolerance, see [StackSet operation
    # options](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options).
    member operation_preferences : AWS::CloudFormation::StackSetOperationPreferences, "OperationPreferences",
      xml_read: {name: "OperationPreferences", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackSetStatus, StackSetStatus,
    {Active, "ACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  # The structures that contain summary information about the specified
  # StackSet.
  class StackSetSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the StackSet.
    member stack_set_name : ::String, "StackSetName",
      xml_read: {name: "StackSetName", kind: :read_text}

    # The ID of the StackSet.
    member stack_set_id : ::String, "StackSetId",
      xml_read: {name: "StackSetId", kind: :read_text}

    # A description of the StackSet that you specify when the StackSet is
    # created or updated.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The status of the StackSet.
    member status : (AWS::CloudFormation::StackSetStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # [Service-managed permissions] Describes whether StackSets
    # automatically deploys to Organizations accounts that are added to a
    # target organizational unit (OU).
    member auto_deployment : AWS::CloudFormation::AutoDeployment, "AutoDeployment",
      xml_read: {name: "AutoDeployment", kind: :struct}

    # Describes how the IAM roles required for StackSet operations are
    # created.
    #
    # - With `self-managed` permissions, you must create the administrator
    #   and execution roles required to deploy to target accounts. For more
    #   information, see [Grant self-managed
    #   permissions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html).
    # - With `service-managed` permissions, StackSets automatically creates
    #   the IAM roles required to deploy to accounts managed by
    #   Organizations. For more information, see [Activate trusted access
    #   for StackSets with
    #   Organizations](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-activate-trusted-access.html).
    member permission_model : (AWS::CloudFormation::PermissionModels | ::String), "PermissionModel",
      xml_read: {name: "PermissionModel", kind: :enum}

    # Status of the StackSet's actual configuration compared to its expected
    # template and parameter configuration.
    #
    # - `DRIFTED`: One or more of the stack instances belonging to the
    #   StackSet differs from the expected template and parameter
    #   configuration. A stack instance is considered to have drifted if one
    #   or more of the resources in the associated stack have drifted.
    # - `NOT_CHECKED`: CloudFormation hasn't checked the StackSet for drift.
    # - `IN_SYNC`: All the stack instances belonging to the StackSet match
    #   the expected template and parameter configuration.
    # - `UNKNOWN`: This value is reserved for future use.
    member drift_status : (AWS::CloudFormation::StackDriftStatus | ::String), "DriftStatus",
      xml_read: {name: "DriftStatus", kind: :enum}

    # Most recent time when CloudFormation performed a drift detection
    # operation on the StackSet. This value will be `NULL` for any StackSet
    # that drift detection hasn't yet been performed on.
    member last_drift_check_timestamp : ::Time, "LastDriftCheckTimestamp",
      xml_read: {name: "LastDriftCheckTimestamp", kind: :read_time}

    # Describes whether StackSets performs non-conflicting operations
    # concurrently and queues conflicting operations.
    member managed_execution : AWS::CloudFormation::ManagedExecution, "ManagedExecution",
      xml_read: {name: "ManagedExecution", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StackStatus, StackStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {RollbackInProgress, "ROLLBACK_IN_PROGRESS", ""},
    {RollbackFailed, "ROLLBACK_FAILED", ""},
    {RollbackComplete, "ROLLBACK_COMPLETE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {DeleteComplete, "DELETE_COMPLETE", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateCompleteCleanupInProgress, "UPDATE_COMPLETE_CLEANUP_IN_PROGRESS", ""},
    {UpdateComplete, "UPDATE_COMPLETE", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {UpdateRollbackInProgress, "UPDATE_ROLLBACK_IN_PROGRESS", ""},
    {UpdateRollbackFailed, "UPDATE_ROLLBACK_FAILED", ""},
    {UpdateRollbackCompleteCleanupInProgress, "UPDATE_ROLLBACK_COMPLETE_CLEANUP_IN_PROGRESS", ""},
    {UpdateRollbackComplete, "UPDATE_ROLLBACK_COMPLETE", ""},
    {ReviewInProgress, "REVIEW_IN_PROGRESS", ""},
    {ImportInProgress, "IMPORT_IN_PROGRESS", ""},
    {ImportComplete, "IMPORT_COMPLETE", ""},
    {ImportRollbackInProgress, "IMPORT_ROLLBACK_IN_PROGRESS", ""},
    {ImportRollbackFailed, "IMPORT_ROLLBACK_FAILED", ""},
    {ImportRollbackComplete, "IMPORT_ROLLBACK_COMPLETE", ""},
  )

  # The `StackSummary` Data Type
  class StackSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Unique stack identifier.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # **Required.**
    # The name associated with the stack.
    member stack_name : ::String, "StackName", required: true,
      xml_read: {name: "StackName", kind: :read_text}

    # The template description of the template used to create the stack.
    member template_description : ::String, "TemplateDescription",
      xml_read: {name: "TemplateDescription", kind: :read_text}

    # **Required.**
    # The time the stack was created.
    member creation_time : ::Time, "CreationTime", required: true,
      xml_read: {name: "CreationTime", kind: :read_time}

    # The time the stack was last updated. This field will only be returned
    # if the stack has been updated at least once.
    member last_updated_time : ::Time, "LastUpdatedTime",
      xml_read: {name: "LastUpdatedTime", kind: :read_time}

    # The time the stack was deleted.
    member deletion_time : ::Time, "DeletionTime",
      xml_read: {name: "DeletionTime", kind: :read_time}

    # **Required.**
    # The current status of the stack.
    member stack_status : (AWS::CloudFormation::StackStatus | ::String), "StackStatus", required: true,
      xml_read: {name: "StackStatus", kind: :enum}

    # Success/Failure message associated with the stack status.
    member stack_status_reason : ::String, "StackStatusReason",
      xml_read: {name: "StackStatusReason", kind: :read_text}

    # For nested stacks, the stack ID of the direct parent of this stack.
    # For the first level of nested stacks, the root stack is also the
    # parent stack.
    #
    # For more information, see [Nested
    # stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html)
    # in the *CloudFormation User Guide*.
    member parent_id : ::String, "ParentId",
      xml_read: {name: "ParentId", kind: :read_text}

    # For nested stacks, the stack ID of the top-level stack to which the
    # nested stack ultimately belongs.
    #
    # For more information, see [Nested
    # stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html)
    # in the *CloudFormation User Guide*.
    member root_id : ::String, "RootId",
      xml_read: {name: "RootId", kind: :read_text}

    # Summarizes information about whether a stack's actual configuration
    # differs, or has *drifted*, from its expected configuration, as defined
    # in the stack template and any values specified as template parameters.
    # For more information, see [Detect unmanaged configuration changes to
    # stacks and resources with drift
    # detection](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html).
    member drift_information : AWS::CloudFormation::StackDriftInformationSummary, "DriftInformation",
      xml_read: {name: "DriftInformation", kind: :struct}

    # Information about the most recent operations performed on this stack.
    member last_operations : ::Array(AWS::CloudFormation::OperationEntry), "LastOperations",
      xml_read: {name: "LastOperations", kind: :list, elem: :struct}

    # The alias that you assign to the stack, if any. You can use an alias
    # in place of the stack name in any CloudFormation API call that accepts
    # the `StackName` parameter.
    member alias_name : ::String, "AliasName",
      xml_read: {name: "AliasName", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::StageStatus, StageStatus,
    {Pending, "PENDING", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {PartialSuccess, "PARTIAL_SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # Contains detailed progress information for the individual stages of a
  # StackSet operation: the role provisioning stage and the stack instances
  # deployment stage.
  class Stages
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The progress detail for the role provisioning stage. For operations
    # that do not provision roles, this stage is present with a `Status` of
    # `NOT_APPLICABLE`.
    member role_provisioning : AWS::CloudFormation::RoleProvisioning, "RoleProvisioning",
      xml_read: {name: "RoleProvisioning", kind: :struct}

    # The progress detail for the stack instances deployment stage. This
    # stage reports the deployment of stack instances to the target accounts
    # and Amazon Web Services Regions, after any role provisioning has
    # finished.
    member stack_instances_deployment : AWS::CloudFormation::StackInstancesDeployment, "StackInstancesDeployment",
      xml_read: {name: "StackInstancesDeployment", kind: :struct}

    define_shape_methods
  end

  # Another operation has been performed on this StackSet since the
  # specified operation was performed.
  class StaleRequestException < ServiceError
    query_error
  end

  class StartResourceScanRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A unique identifier for this `StartResourceScan` request. Specify this
    # token if you plan to retry requests so that CloudFormation knows that
    # you're not attempting to start a new resource scan.
    member client_request_token : ::String, "ClientRequestToken",
      query: {key: "ClientRequestToken", kind: :scalar}

    # The scan filters to use.
    member scan_filters : ::Array(AWS::CloudFormation::ScanFilter), "ScanFilters",
      query: {key: "ScanFilters", kind: :list}

    define_shape_methods
  end

  class StartResourceScanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the resource scan. The format is
    # `arn:${Partition}:cloudformation:${Region}:${Account}:resourceScan/${Id}`.
    # An example is
    # `arn:aws:cloudformation:us-east-1:123456789012:resourceScan/f5b490f7-7ed4-428a-aa06-31ff25db0772`.
    member resource_scan_id : ::String, "ResourceScanId",
      xml_read: {name: "ResourceScanId", kind: :read_text}

    define_shape_methods
  end

  class StopStackSetOperationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet that you want to stop the
    # operation for.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # **Required.**
    # The ID of the stack operation.
    member operation_id : ::String, "OperationId", required: true,
      query: {key: "OperationId", kind: :scalar}

    # Specifies whether you are acting as an account administrator in the
    # organization's management account or as a delegated administrator in a
    # member account. Valid only if the StackSet uses service-managed
    # permissions.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods
  end

  class StopStackSetOperationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # The Tag type enables you to specify a key-value pair that can be used to
  # store information about an CloudFormation stack.
  class Tag
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A string used to identify this tag. You can specify a maximum of 128
    # characters for a tag key. Tags owned by Amazon Web Services have the
    # reserved prefix: `aws:`.
    member key : ::String, "Key", required: true,
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # **Required.**
    # A string that contains the value for this tag. You can specify a
    # maximum of 256 characters for a tag value.
    member value : ::String, "Value", required: true,
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # The configuration details of a generated template.
  class TemplateConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The `DeletionPolicy` assigned to resources in the generated template.
    # Supported values are:
    #
    # - `DELETE` - delete all resources when the stack is deleted.
    # - `RETAIN` - retain all resources when the stack is deleted.
    #
    # For more information, see [DeletionPolicy
    # attribute](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-attribute-deletionpolicy.html)
    # in the *CloudFormation User Guide*.
    member deletion_policy : (AWS::CloudFormation::GeneratedTemplateDeletionPolicy | ::String), "DeletionPolicy",
      query: {key: "DeletionPolicy", kind: :scalar},
      xml_read: {name: "DeletionPolicy", kind: :enum}

    # The `UpdateReplacePolicy` assigned to resources in the generated
    # template. Supported values are:
    #
    # - `DELETE` - delete all resources when the resource is replaced during
    #   an update operation.
    # - `RETAIN` - retain all resources when the resource is replaced during
    #   an update operation.
    #
    # For more information, see [UpdateReplacePolicy
    # attribute](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-attribute-updatereplacepolicy.html)
    # in the *CloudFormation User Guide*.
    member update_replace_policy : (AWS::CloudFormation::GeneratedTemplateUpdateReplacePolicy | ::String), "UpdateReplacePolicy",
      query: {key: "UpdateReplacePolicy", kind: :scalar},
      xml_read: {name: "UpdateReplacePolicy", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::TemplateFormat, TemplateFormat,
    {Json, "JSON", ""},
    {Yaml, "YAML", ""},
  )

  # The `TemplateParameter` data type.
  class TemplateParameter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name associated with the parameter.
    member parameter_key : ::String, "ParameterKey",
      xml_read: {name: "ParameterKey", kind: :read_text}

    # The default value associated with the parameter.
    member default_value : ::String, "DefaultValue",
      xml_read: {name: "DefaultValue", kind: :read_text}

    # Flag indicating whether the parameter should be displayed as plain
    # text in logs and UIs.
    member no_echo : ::Bool, "NoEcho",
      xml_read: {name: "NoEcho", kind: :read_bool}

    # User defined description associated with the parameter.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    define_shape_methods
  end

  # A summary of the progress of the template generation.
  class TemplateProgress
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The number of resources that succeeded the template generation.
    member resources_succeeded : ::Int32, "ResourcesSucceeded",
      xml_read: {name: "ResourcesSucceeded", kind: :read_i32}

    # The number of resources that failed the template generation.
    member resources_failed : ::Int32, "ResourcesFailed",
      xml_read: {name: "ResourcesFailed", kind: :read_i32}

    # The number of resources that are in-process for the template
    # generation.
    member resources_processing : ::Int32, "ResourcesProcessing",
      xml_read: {name: "ResourcesProcessing", kind: :read_i32}

    # The number of resources that are still pending the template
    # generation.
    member resources_pending : ::Int32, "ResourcesPending",
      xml_read: {name: "ResourcesPending", kind: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::TemplateStage, TemplateStage,
    {Original, "Original", ""},
    {Processed, "Processed", ""},
  )

  # The summary of a generated template.
  class TemplateSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the generated template. The format
    # is
    # `arn:${Partition}:cloudformation:${Region}:${Account}:generatedtemplate/${Id}`.
    # For example,
    # `arn:aws:cloudformation:us-east-1:123456789012:generatedtemplate/2e8465c1-9a80-43ea-a3a3-4f2d692fe6dc`.
    member generated_template_id : ::String, "GeneratedTemplateId",
      xml_read: {name: "GeneratedTemplateId", kind: :read_text}

    # The name of the generated template.
    member generated_template_name : ::String, "GeneratedTemplateName",
      xml_read: {name: "GeneratedTemplateName", kind: :read_text}

    # The status of the template generation. Supported values are:
    #
    # - `CreatePending` - the creation of the template is pending.
    # - `CreateInProgress` - the creation of the template is in progress.
    # - `DeletePending` - the deletion of the template is pending.
    # - `DeleteInProgress` - the deletion of the template is in progress.
    # - `UpdatePending` - the update of the template is pending.
    # - `UpdateInProgress` - the update of the template is in progress.
    # - `Failed` - the template operation failed.
    # - `Complete` - the template operation is complete.
    member status : (AWS::CloudFormation::GeneratedTemplateStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The reason for the current template generation status. This will
    # provide more details if a failure happened.
    member status_reason : ::String, "StatusReason",
      xml_read: {name: "StatusReason", kind: :read_text}

    # The time the generated template was created.
    member creation_time : ::Time, "CreationTime",
      xml_read: {name: "CreationTime", kind: :read_time}

    # The time the generated template was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime",
      xml_read: {name: "LastUpdatedTime", kind: :read_time}

    # The number of resources in the generated template. This is a total of
    # resources in pending, in-progress, completed, and failed states.
    member number_of_resources : ::Int32, "NumberOfResources",
      xml_read: {name: "NumberOfResources", kind: :read_i32}

    define_shape_methods
  end

  # Options for the `GetTemplateSummary` API action.
  class TemplateSummaryConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # If set to `True`, any unrecognized resource types generate warnings
    # and not an error. Any unrecognized resource types are returned in the
    # `Warnings` output parameter.
    member treat_unrecognized_resource_types_as_warnings : ::Bool, "TreatUnrecognizedResourceTypesAsWarnings",
      query: {key: "TreatUnrecognizedResourceTypesAsWarnings", kind: :scalar}

    define_shape_methods
  end

  class TestTypeRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) of the extension.
    #
    # Conditional: You must specify `Arn`, or `TypeName` and `Type`.
    member arn : ::String, "Arn",
      query: {key: "Arn", kind: :scalar}

    # The type of the extension to test.
    #
    # Conditional: You must specify `Arn`, or `TypeName` and `Type`.
    member type_ : (AWS::CloudFormation::ThirdPartyType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # The name of the extension to test.
    #
    # Conditional: You must specify `Arn`, or `TypeName` and `Type`.
    member type_name : ::String, "TypeName",
      query: {key: "TypeName", kind: :scalar}

    # The version of the extension to test.
    #
    # You can specify the version id with either `Arn`, or with `TypeName`
    # and `Type`.
    #
    # If you don't specify a version, CloudFormation uses the default
    # version of the extension in this account and Region for testing.
    member version_id : ::String, "VersionId",
      query: {key: "VersionId", kind: :scalar}

    # The S3 bucket to which CloudFormation delivers the contract test
    # execution logs.
    #
    # CloudFormation delivers the logs by the time contract testing has
    # completed and the extension has been assigned a test type status of
    # `PASSED` or `FAILED`.
    #
    # The user calling `TestType` must be able to access items in the
    # specified S3 bucket. Specifically, the user needs the following
    # permissions:
    #
    # - `GetObject`
    # - `PutObject`
    #
    # For more information, see [Actions, Resources, and Condition Keys for
    # Amazon
    # S3](https://docs.aws.amazon.com/service-authorization/latest/reference/list_amazons3.html)
    # in the *Identity and Access Management User Guide*.
    member log_delivery_bucket : ::String, "LogDeliveryBucket",
      query: {key: "LogDeliveryBucket", kind: :scalar}

    define_shape_methods
  end

  class TestTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the extension.
    member type_version_arn : ::String, "TypeVersionArn",
      xml_read: {name: "TypeVersionArn", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ThirdPartyType, ThirdPartyType,
    {Resource, "RESOURCE", ""},
    {Module, "MODULE", ""},
    {Hook, "HOOK", ""},
  )

  # A client request token already exists.
  class TokenAlreadyExistsException < ServiceError
    query_error
  end

  # Detailed information concerning the specification of a CloudFormation
  # extension in a given account and Region.
  #
  # For more information, see [Edit configuration data for extensions in
  # your
  # account](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-set-configuration.html)
  # in the *CloudFormation User Guide*.
  class TypeConfigurationDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ARN for the configuration data, in this account and Region.
    member arn : ::String, "Arn",
      xml_read: {name: "Arn", kind: :read_text}

    # The alias specified for this configuration, if one was specified when
    # the configuration was set.
    member alias_ : ::String, "Alias",
      xml_read: {name: "Alias", kind: :read_text}

    # A JSON string specifying the configuration data for the extension, in
    # this account and Region.
    #
    # If a configuration hasn't been set for a specified extension,
    # CloudFormation returns `{}`.
    member configuration : ::String, "Configuration",
      xml_read: {name: "Configuration", kind: :read_text}

    # When the configuration data was last updated for this extension.
    #
    # If a configuration hasn't been set for a specified extension,
    # CloudFormation returns `null`.
    member last_updated : ::Time, "LastUpdated",
      xml_read: {name: "LastUpdated", kind: :read_time}

    # The ARN for the extension, in this account and Region.
    #
    # For public extensions, this will be the ARN assigned when you call the
    # [ActivateType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html)
    # API operation in this account and Region. For private extensions, this
    # will be the ARN assigned when you call the
    # [RegisterType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html)
    # API operation in this account and Region.
    member type_arn : ::String, "TypeArn",
      xml_read: {name: "TypeArn", kind: :read_text}

    # The name of the extension.
    member type_name : ::String, "TypeName",
      xml_read: {name: "TypeName", kind: :read_text}

    # Whether this configuration data is the default configuration for the
    # extension.
    member is_default_configuration : ::Bool, "IsDefaultConfiguration",
      xml_read: {name: "IsDefaultConfiguration", kind: :read_bool}

    define_shape_methods
  end

  # Identifying information for the configuration of a CloudFormation
  # extension.
  class TypeConfigurationIdentifier
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ARN for the extension, in this account and Region.
    #
    # For public extensions, this will be the ARN assigned when you call the
    # [ActivateType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html)
    # API operation in this account and Region. For private extensions, this
    # will be the ARN assigned when you call the
    # [RegisterType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html)
    # API operation in this account and Region.
    member type_arn : ::String, "TypeArn",
      query: {key: "TypeArn", kind: :scalar},
      xml_read: {name: "TypeArn", kind: :read_text}

    # The alias specified for this configuration, if one was specified when
    # the configuration was set.
    member type_configuration_alias : ::String, "TypeConfigurationAlias",
      query: {key: "TypeConfigurationAlias", kind: :scalar},
      xml_read: {name: "TypeConfigurationAlias", kind: :read_text}

    # The ARN for the configuration, in this account and Region.
    member type_configuration_arn : ::String, "TypeConfigurationArn",
      query: {key: "TypeConfigurationArn", kind: :scalar},
      xml_read: {name: "TypeConfigurationArn", kind: :read_text}

    # The type of extension.
    member type_ : (AWS::CloudFormation::ThirdPartyType | ::String), "Type",
      query: {key: "Type", kind: :scalar},
      xml_read: {name: "Type", kind: :enum}

    # The name of the extension type to which this configuration applies.
    member type_name : ::String, "TypeName",
      query: {key: "TypeName", kind: :scalar},
      xml_read: {name: "TypeName", kind: :read_text}

    define_shape_methods
  end

  # The specified extension configuration can't be found.
  class TypeConfigurationNotFoundException < ServiceError
    query_error
  end

  # Filter criteria to use in determining which extensions to return.
  class TypeFilters
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The category of extensions to return.
    #
    # REGISTERED
    #
    # Private extensions that have been registered for this account and
    # Region.
    #
    # ACTIVATED
    #
    # Public extensions that have been activated for this account and
    # Region.
    #
    # THIRD_PARTY
    #
    # Extensions available for use from publishers other than Amazon. This
    # includes:
    #
    # - Private extensions registered in the account.
    # - Public extensions from publishers other than Amazon, whether
    #   activated or not.
    #
    # AWS_TYPES
    #
    # Extensions available for use from Amazon.
    #
    # AWS_MANAGED
    #
    # Hooks managed by Amazon. Use with `Type` set to `HOOK` and
    # `Visibility` set to `PUBLIC`.
    member category : (AWS::CloudFormation::Category | ::String), "Category",
      query: {key: "Category", kind: :scalar}

    # The id of the publisher of the extension.
    #
    # Extensions published by Amazon aren't assigned a publisher ID. Use the
    # `AWS_TYPES` category to specify a list of types published by Amazon.
    member publisher_id : ::String, "PublisherId",
      query: {key: "PublisherId", kind: :scalar}

    # A prefix to use as a filter for results.
    member type_name_prefix : ::String, "TypeNamePrefix",
      query: {key: "TypeNamePrefix", kind: :scalar}

    define_shape_methods
  end

  # The specified extension doesn't exist in the CloudFormation registry.
  class TypeNotFoundException < ServiceError
    query_error
  end

  # The specified resource type doesn't have a type policy. To create one,
  # use PutTypePolicy.
  class TypePolicyNotFoundException < ServiceError
    query_error
  end

  # Contains summary information about the specified CloudFormation
  # extension.
  class TypeSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The kind of extension.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type",
      xml_read: {name: "Type", kind: :enum}

    # The name of the extension.
    #
    # If you specified a `TypeNameAlias` when you call the
    # [ActivateType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html)
    # API operation in your account and Region, CloudFormation considers
    # that alias as the type name.
    member type_name : ::String, "TypeName",
      xml_read: {name: "TypeName", kind: :read_text}

    # The ID of the default version of the extension. The default version is
    # used when the extension version isn't specified.
    #
    # This applies only to private extensions you have registered in your
    # account. For public extensions, both those provided by Amazon and
    # published by third parties, CloudFormation returns `null`. For more
    # information, see
    # [RegisterType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html).
    #
    # To set the default version of an extension, use SetTypeDefaultVersion.
    member default_version_id : ::String, "DefaultVersionId",
      xml_read: {name: "DefaultVersionId", kind: :read_text}

    # The ARN of the extension.
    member type_arn : ::String, "TypeArn",
      xml_read: {name: "TypeArn", kind: :read_text}

    # When the specified extension version was registered. This applies only
    # to:
    #
    # - Private extensions you have registered in your account. For more
    #   information, see
    #   [RegisterType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html).
    # - Public extensions you have activated in your account with
    #   auto-update specified. For more information, see
    #   [ActivateType](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html).
    #
    # For all other extension types, CloudFormation returns `null`.
    member last_updated : ::Time, "LastUpdated",
      xml_read: {name: "LastUpdated", kind: :read_time}

    # The description of the extension.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The ID of the extension publisher, if the extension is published by a
    # third party. Extensions published by Amazon don't return a publisher
    # ID.
    member publisher_id : ::String, "PublisherId",
      xml_read: {name: "PublisherId", kind: :read_text}

    # For public extensions that have been activated for this account and
    # Region, the type name of the public extension.
    #
    # If you specified a `TypeNameAlias` when enabling the extension in this
    # account and Region, CloudFormation treats that alias as the
    # extension's type name within the account and Region, not the type name
    # of the public extension. For more information, see [Use aliases to
    # refer to
    # extensions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-alias)
    # in the *CloudFormation User Guide*.
    member original_type_name : ::String, "OriginalTypeName",
      xml_read: {name: "OriginalTypeName", kind: :read_text}

    # For public extensions that have been activated for this account and
    # Region, the version of the public extension to be used for
    # CloudFormation operations in this account and Region.
    #
    # How you specified `AutoUpdate` when enabling the extension affects
    # whether CloudFormation automatically updates the extension in this
    # account and Region when a new version is released. For more
    # information, see [Automatically use new versions of
    # extensions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-auto)
    # in the *CloudFormation User Guide*.
    member public_version_number : ::String, "PublicVersionNumber",
      xml_read: {name: "PublicVersionNumber", kind: :read_text}

    # For public extensions that have been activated for this account and
    # Region, the latest version of the public extension *that is
    # available*. For any extensions other than activated third-party
    # extensions, CloudFormation returns `null`.
    #
    # How you specified `AutoUpdate` when enabling the extension affects
    # whether CloudFormation automatically updates the extension in this
    # account and Region when a new version is released. For more
    # information, see [Automatically use new versions of
    # extensions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-auto)
    # in the *CloudFormation User Guide*.
    member latest_public_version : ::String, "LatestPublicVersion",
      xml_read: {name: "LatestPublicVersion", kind: :read_text}

    # The service used to verify the publisher identity.
    #
    # For more information, see [Publishing extensions to make them
    # available for public
    # use](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html)
    # in the *CloudFormation Command Line Interface (CLI) User Guide*.
    member publisher_identity : (AWS::CloudFormation::IdentityProvider | ::String), "PublisherIdentity",
      xml_read: {name: "PublisherIdentity", kind: :enum}

    # The publisher name, as defined in the public profile for that
    # publisher in the service used to verify the publisher identity.
    member publisher_name : ::String, "PublisherName",
      xml_read: {name: "PublisherName", kind: :read_text}

    # Whether the extension is activated for this account and Region.
    #
    # This applies only to third-party public extensions. Extensions
    # published by Amazon are activated by default.
    member is_activated : ::Bool, "IsActivated",
      xml_read: {name: "IsActivated", kind: :read_bool}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::TypeTestsStatus, TypeTestsStatus,
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {NotTested, "NOT_TESTED", ""},
  )

  # Contains summary information about a specific version of a
  # CloudFormation extension.
  class TypeVersionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The kind of extension.
    member type_ : (AWS::CloudFormation::RegistryType | ::String), "Type",
      xml_read: {name: "Type", kind: :enum}

    # The name of the extension.
    member type_name : ::String, "TypeName",
      xml_read: {name: "TypeName", kind: :read_text}

    # The ID of a specific version of the extension. The version ID is the
    # value at the end of the ARN assigned to the extension version when
    # it's registered.
    member version_id : ::String, "VersionId",
      xml_read: {name: "VersionId", kind: :read_text}

    # Whether the specified extension version is set as the default version.
    #
    # This applies only to private extensions you have registered in your
    # account, and extensions published by Amazon. For public third-party
    # extensions, CloudFormation returns `null`.
    member is_default_version : ::Bool, "IsDefaultVersion",
      xml_read: {name: "IsDefaultVersion", kind: :read_bool}

    # The ARN of the extension version.
    member arn : ::String, "Arn",
      xml_read: {name: "Arn", kind: :read_text}

    # When the version was registered.
    member time_created : ::Time, "TimeCreated",
      xml_read: {name: "TimeCreated", kind: :read_time}

    # The description of the extension version.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # For public extensions that have been activated for this account and
    # Region, the version of the public extension to be used for
    # CloudFormation operations in this account and Region. For any
    # extensions other than activated third-party extensions, CloudFormation
    # returns `null`.
    #
    # How you specified `AutoUpdate` when enabling the extension affects
    # whether CloudFormation automatically updates the extension in this
    # account and Region when a new version is released. For more
    # information, see [Automatically use new versions of
    # extensions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-auto)
    # in the *CloudFormation User Guide*.
    member public_version_number : ::String, "PublicVersionNumber",
      xml_read: {name: "PublicVersionNumber", kind: :read_text}

    define_shape_methods
  end

  class UpdateGeneratedTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or Amazon Resource Name (ARN) of a generated template.
    member generated_template_name : ::String, "GeneratedTemplateName", required: true,
      query: {key: "GeneratedTemplateName", kind: :scalar}

    # An optional new name to assign to the generated template.
    member new_generated_template_name : ::String, "NewGeneratedTemplateName",
      query: {key: "NewGeneratedTemplateName", kind: :scalar}

    # An optional list of resources to be added to the generated template.
    member add_resources : ::Array(AWS::CloudFormation::ResourceDefinition), "AddResources",
      query: {key: "AddResources", kind: :list}

    # A list of logical ids for resources to remove from the generated
    # template.
    member remove_resources : ::Array(::String), "RemoveResources",
      query: {key: "RemoveResources", kind: :list}

    # If `true`, update the resource properties in the generated template
    # with their current live state. This feature is useful when the
    # resource properties in your generated a template does not reflect the
    # live state of the resource properties. This happens when a user update
    # the resource properties after generating a template.
    member refresh_all_resources : ::Bool, "RefreshAllResources",
      query: {key: "RefreshAllResources", kind: :scalar}

    # The configuration details of the generated template, including the
    # `DeletionPolicy` and `UpdateReplacePolicy`.
    member template_configuration : AWS::CloudFormation::TemplateConfiguration, "TemplateConfiguration",
      query: {key: "TemplateConfiguration", kind: :nested}

    define_shape_methods
  end

  class UpdateGeneratedTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the generated template. The format
    # is
    # `arn:${Partition}:cloudformation:${Region}:${Account}:generatedtemplate/${Id}`.
    # For example,
    # `arn:aws:cloudformation:us-east-1:123456789012:generatedtemplate/2e8465c1-9a80-43ea-a3a3-4f2d692fe6dc`.
    member generated_template_id : ::String, "GeneratedTemplateId",
      xml_read: {name: "GeneratedTemplateId", kind: :read_text}

    define_shape_methods
  end

  # The input for an UpdateStack action.
  class UpdateStackRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique stack ID of the stack to update.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    # Structure that contains the template body with a minimum length of 1
    # byte and a maximum length of 51,200 bytes.
    #
    # Conditional: You must specify only one of the following parameters:
    # `TemplateBody`, `TemplateURL`, or set the `UsePreviousTemplate` to
    # `true`.
    member template_body : ::String, "TemplateBody",
      query: {key: "TemplateBody", kind: :scalar}

    # The URL of a file that contains the template body. The URL must point
    # to a template that's located in an Amazon S3 bucket or a Systems
    # Manager document. The location for an Amazon S3 bucket must start with
    # `https://`.
    #
    # Conditional: You must specify only one of the following parameters:
    # `TemplateBody`, `TemplateURL`, or set the `UsePreviousTemplate` to
    # `true`.
    member template_url : ::String, "TemplateURL",
      query: {key: "TemplateURL", kind: :scalar}

    # Reuse the existing template that is associated with the stack that you
    # are updating.
    #
    # When using templates with the `AWS::LanguageExtensions` transform,
    # provide the template instead of using `UsePreviousTemplate` to ensure
    # new parameter values and Systems Manager parameter updates are applied
    # correctly. For more information, see [AWS::LanguageExtensions
    # transform](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/transform-aws-languageextensions.html).
    #
    # Conditional: You must specify only one of the following parameters:
    # `TemplateBody`, `TemplateURL`, or set the `UsePreviousTemplate` to
    # `true`.
    member use_previous_template : ::Bool, "UsePreviousTemplate",
      query: {key: "UsePreviousTemplate", kind: :scalar}

    # Structure that contains the temporary overriding stack policy body.
    # You can specify either the `StackPolicyDuringUpdateBody` or the
    # `StackPolicyDuringUpdateURL` parameter, but not both.
    #
    # If you want to update protected resources, specify a temporary
    # overriding stack policy during this update. If you don't specify a
    # stack policy, the current policy that is associated with the stack
    # will be used.
    member stack_policy_during_update_body : ::String, "StackPolicyDuringUpdateBody",
      query: {key: "StackPolicyDuringUpdateBody", kind: :scalar}

    # Location of a file that contains the temporary overriding stack
    # policy. The URL must point to a policy (max size: 16KB) located in an
    # S3 bucket in the same Region as the stack. The location for an Amazon
    # S3 bucket must start with `https://`. URLs from S3 static websites are
    # not supported.
    #
    # You can specify either the `StackPolicyDuringUpdateBody` or the
    # `StackPolicyDuringUpdateURL` parameter, but not both.
    #
    # If you want to update protected resources, specify a temporary
    # overriding stack policy during this update. If you don't specify a
    # stack policy, the current policy that is associated with the stack
    # will be used.
    member stack_policy_during_update_url : ::String, "StackPolicyDuringUpdateURL",
      query: {key: "StackPolicyDuringUpdateURL", kind: :scalar}

    # A list of `Parameter` structures that specify input parameters for the
    # stack. For more information, see the
    # [Parameter](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_Parameter.html)
    # data type.
    member parameters : ::Array(AWS::CloudFormation::Parameter), "Parameters",
      query: {key: "Parameters", kind: :list}

    # In some cases, you must explicitly acknowledge that your stack
    # template contains certain capabilities in order for CloudFormation to
    # update the stack.
    #
    # - `CAPABILITY_IAM` and `CAPABILITY_NAMED_IAM` Some stack templates
    #   might include resources that can affect permissions in your Amazon
    #   Web Services account, for example, by creating new IAM users. For
    #   those stacks, you must explicitly acknowledge this by specifying one
    #   of these capabilities. The following IAM resources require you to
    #   specify either the `CAPABILITY_IAM` or `CAPABILITY_NAMED_IAM`
    #   capability. If you have IAM resources, you can specify either
    #   capability.
    # - If you have IAM resources with custom names, you *must* specify
    #   `CAPABILITY_NAMED_IAM`.
    # - If you don't specify either of these capabilities, CloudFormation
    #   returns an `InsufficientCapabilities` error.
    #
    # If your stack template contains these resources, we suggest that you
    # review all permissions associated with them and edit their permissions
    # if necessary.
    #
    # - [AWS::IAM::AccessKey](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-accesskey.html)
    # - [AWS::IAM::Group](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-group.html)
    # - [AWS::IAM::InstanceProfile](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-instanceprofile.html)
    # - [AWS::IAM::ManagedPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-managedpolicy.html)
    # - [AWS::IAM::Policy](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-policy.html)
    # - [AWS::IAM::Role](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-role.html)
    # - [AWS::IAM::User](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-user.html)
    # - [AWS::IAM::UserToGroupAddition](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-usertogroupaddition.html)
    #
    # For more information, see [Acknowledging IAM resources in
    # CloudFormation
    # templates](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities).
    #
    # `CAPABILITY_AUTO_EXPAND`
    #
    # Some template contain macros. Macros perform custom processing on
    # templates; this can include simple actions like find-and-replace
    # operations, all the way to extensive transformations of entire
    # templates. Because of this, users typically create a change set from
    # the processed template, so that they can review the changes resulting
    # from the macros before actually updating the stack. If your stack
    # template contains one or more macros, and you choose to update a stack
    # directly from the processed template, without first reviewing the
    # resulting changes in a change set, you must acknowledge this
    # capability. This includes the
    # [AWS::Include](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-include.html)
    # and
    # [AWS::Serverless](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-serverless.html)
    # transforms, which are macros hosted by CloudFormation.
    #
    # If you want to update a stack from a stack template that contains
    # macros *and* nested stacks, you must update the stack directly from
    # the template using this capability.
    #
    # **Important:**
    #
    # You should only update stacks directly from a stack template that
    # contains macros if you know what processing the macro performs.
    #
    # Each macro relies on an underlying Lambda service function for
    # processing stack templates. Be aware that the Lambda function owner
    # can update the function operation without CloudFormation being
    # notified.
    #
    # For more information, see [Perform custom processing on CloudFormation
    # templates with template
    # macros](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/template-macros.html).
    #
    # **Note:**
    #
    # Only one of the `Capabilities` and `ResourceType` parameters can be
    # specified.
    member capabilities : ::Array((AWS::CloudFormation::Capability | ::String)), "Capabilities",
      query: {key: "Capabilities", kind: :list}

    # Specifies which resource types you can work with, such as
    # `AWS::EC2::Instance` or `Custom::MyCustomInstance`.
    #
    # If the list of resource types doesn't include a resource that you're
    # updating, the stack update fails. By default, CloudFormation grants
    # permissions to all resource types. IAM uses this parameter for
    # CloudFormation-specific condition keys in IAM policies. For more
    # information, see [Control CloudFormation access with Identity and
    # Access
    # Management](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html).
    #
    # **Note:**
    #
    # Only one of the `Capabilities` and `ResourceType` parameters can be
    # specified.
    member resource_types : ::Array(::String), "ResourceTypes",
      query: {key: "ResourceTypes", kind: :list}

    # The Amazon Resource Name (ARN) of an IAM role that CloudFormation
    # assumes to update the stack. CloudFormation uses the role's
    # credentials to make calls on your behalf. CloudFormation always uses
    # this role for all future operations on the stack. Provided that users
    # have permission to operate on the stack, CloudFormation uses this role
    # even if the users don't have permission to pass it. Ensure that the
    # role grants least privilege.
    #
    # If you don't specify a value, CloudFormation uses the role that was
    # previously associated with the stack. If no role is available,
    # CloudFormation uses a temporary session that is generated from your
    # user credentials.
    member role_arn : ::String, "RoleARN",
      query: {key: "RoleARN", kind: :scalar}

    # The rollback triggers for CloudFormation to monitor during stack
    # creation and updating operations, and for the specified monitoring
    # period afterwards.
    member rollback_configuration : AWS::CloudFormation::RollbackConfiguration, "RollbackConfiguration",
      query: {key: "RollbackConfiguration", kind: :nested}

    # Structure that contains a new stack policy body. You can specify
    # either the `StackPolicyBody` or the `StackPolicyURL` parameter, but
    # not both.
    #
    # You might update the stack policy, for example, in order to protect a
    # new resource that you created during a stack update. If you don't
    # specify a stack policy, the current policy that is associated with the
    # stack is unchanged.
    member stack_policy_body : ::String, "StackPolicyBody",
      query: {key: "StackPolicyBody", kind: :scalar}

    # Location of a file that contains the updated stack policy. The URL
    # must point to a policy (max size: 16KB) located in an S3 bucket in the
    # same Region as the stack. The location for an Amazon S3 bucket must
    # start with `https://`. URLs from S3 static websites are not supported.
    #
    # You can specify either the `StackPolicyBody` or the `StackPolicyURL`
    # parameter, but not both.
    #
    # You might update the stack policy, for example, in order to protect a
    # new resource that you created during a stack update. If you don't
    # specify a stack policy, the current policy that is associated with the
    # stack is unchanged.
    member stack_policy_url : ::String, "StackPolicyURL",
      query: {key: "StackPolicyURL", kind: :scalar}

    # Amazon Simple Notification Service topic Amazon Resource Names (ARNs)
    # that CloudFormation associates with the stack. Specify an empty list
    # to remove all notification topics.
    member notification_ar_ns : ::Array(::String), "NotificationARNs",
      query: {key: "NotificationARNs", kind: :list}

    # Key-value pairs to associate with this stack. CloudFormation also
    # propagates these tags to supported resources in the stack. You can
    # specify a maximum number of 50 tags.
    #
    # If you don't specify this parameter, CloudFormation doesn't modify the
    # stack's tags. If you specify an empty value, CloudFormation removes
    # all associated tags.
    member tags : ::Array(AWS::CloudFormation::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # Preserve the state of previously provisioned resources when an
    # operation fails.
    #
    # Default: `False`
    member disable_rollback : ::Bool, "DisableRollback",
      query: {key: "DisableRollback", kind: :scalar}

    # A unique identifier for this `UpdateStack` request. Specify this token
    # if you plan to retry requests so that CloudFormation knows that you're
    # not attempting to update a stack with the same name. You might retry
    # `UpdateStack` requests to ensure that CloudFormation successfully
    # received them.
    #
    # All events triggered by a given stack operation are assigned the same
    # client request token, which you can use to track operations. For
    # example, if you execute a `CreateStack` operation with the token
    # `token1`, then all the `StackEvents` generated by that operation will
    # have `ClientRequestToken` set as `token1`.
    #
    # In the console, stack operations display the client request token on
    # the Events tab. Stack operations that are initiated from the console
    # use the token format *Console-StackOperation-ID*, which helps you
    # easily identify the stack operation . For example, if you create a
    # stack using the console, each stack event would be assigned the same
    # token in the following format:
    # `Console-CreateStack-7f59c3cf-00d2-40c7-b2ff-e75db0987002`.
    member client_request_token : ::String, "ClientRequestToken",
      query: {key: "ClientRequestToken", kind: :scalar}

    # When set to `true`, newly created resources are deleted when the
    # operation rolls back. This includes newly created resources marked
    # with a deletion policy of `Retain`.
    #
    # Default: `false`
    member retain_except_on_create : ::Bool, "RetainExceptOnCreate",
      query: {key: "RetainExceptOnCreate", kind: :scalar}

    # The deployment configuration for this stack operation, including the
    # deployment mode.
    member deployment_config : AWS::CloudFormation::DeploymentConfig, "DeploymentConfig",
      query: {key: "DeploymentConfig", kind: :nested}

    # Set to `true` to disable pre-deployment validations in changeset or
    # stack operations.
    #
    # Default: `false`
    member disable_validation : ::Bool, "DisableValidation",
      query: {key: "DisableValidation", kind: :scalar}

    define_shape_methods
  end

  class UpdateStackInstancesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet associated with the stack
    # instances.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # [Self-managed permissions] The account IDs of one or more Amazon Web
    # Services accounts in which you want to update parameter values for
    # stack instances. The overridden parameter values will be applied to
    # all stack instances in the specified accounts and Amazon Web Services
    # Regions.
    #
    # You can specify `Accounts` or `DeploymentTargets`, but not both.
    member accounts : ::Array(::String), "Accounts",
      query: {key: "Accounts", kind: :list}

    # [Service-managed permissions] The Organizations accounts in which you
    # want to update parameter values for stack instances. If your update
    # targets OUs, the overridden parameter values only apply to the
    # accounts that are currently in the target OUs and their child OUs.
    # Accounts added to the target OUs and their child OUs in the future
    # won't use the overridden values.
    #
    # You can specify `Accounts` or `DeploymentTargets`, but not both.
    member deployment_targets : AWS::CloudFormation::DeploymentTargets, "DeploymentTargets",
      query: {key: "DeploymentTargets", kind: :nested}

    # **Required.**
    # The names of one or more Amazon Web Services Regions in which you want
    # to update parameter values for stack instances. The overridden
    # parameter values will be applied to all stack instances in the
    # specified accounts and Amazon Web Services Regions.
    member regions : ::Array(::String), "Regions", required: true,
      query: {key: "Regions", kind: :list}

    # A list of input parameters whose values you want to update for the
    # specified stack instances.
    #
    # Any overridden parameter values will be applied to all stack instances
    # in the specified accounts and Amazon Web Services Regions. When
    # specifying parameters and their values, be aware of how CloudFormation
    # sets parameter values during stack instance update operations:
    #
    # - To override the current value for a parameter, include the parameter
    #   and specify its value.
    # - To leave an overridden parameter set to its present value, include
    #   the parameter and specify `UsePreviousValue` as `true`. (You can't
    #   specify both a value and set `UsePreviousValue` to `true`.)
    # - To set an overridden parameter back to the value specified in the
    #   StackSet, specify a parameter list but don't include the parameter
    #   in the list.
    # - To leave all parameters set to their present values, don't specify
    #   this property at all.
    #
    # During StackSet updates, any parameter values overridden for a stack
    # instance aren't updated, but retain their overridden value.
    #
    # You can only override the parameter *values* that are specified in the
    # StackSet. To add or delete a parameter itself, use `UpdateStackSet` to
    # update the StackSet template. If you add a parameter to a template,
    # before you can override the parameter value specified in the StackSet
    # you must first use
    # [UpdateStackSet](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_UpdateStackSet.html)
    # to update all stack instances with the updated template and parameter
    # value specified in the StackSet. Once a stack instance has been
    # updated with the new parameter, you can then override the parameter
    # value using `UpdateStackInstances`.
    member parameter_overrides : ::Array(AWS::CloudFormation::Parameter), "ParameterOverrides",
      query: {key: "ParameterOverrides", kind: :list}

    # Preferences for how CloudFormation performs this StackSet operation.
    member operation_preferences : AWS::CloudFormation::StackSetOperationPreferences, "OperationPreferences",
      query: {key: "OperationPreferences", kind: :nested}

    # The unique identifier for this StackSet operation.
    #
    # The operation ID also functions as an idempotency token, to ensure
    # that CloudFormation performs the StackSet operation only once, even if
    # you retry the request multiple times. You might retry StackSet
    # operation requests to ensure that CloudFormation successfully received
    # them.
    #
    # If you don't specify an operation ID, the SDK generates one
    # automatically.
    member operation_id : ::String, "OperationId",
      query: {key: "OperationId", kind: :scalar}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @operation_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateStackInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier for this StackSet operation.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    define_shape_methods
  end

  # The output for an UpdateStack action.
  class UpdateStackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Unique identifier of the stack.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    # A unique identifier for this update operation that can be used to
    # track the operation's progress and events.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    define_shape_methods
  end

  class UpdateStackSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name or unique ID of the StackSet that you want to update.
    member stack_set_name : ::String, "StackSetName", required: true,
      query: {key: "StackSetName", kind: :scalar}

    # A brief description of updates that you are making.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # The structure that contains the template body, with a minimum length
    # of 1 byte and a maximum length of 51,200 bytes.
    #
    # Conditional: You must specify only one of the following parameters:
    # `TemplateBody` or `TemplateURL`—or set `UsePreviousTemplate` to
    # true.
    member template_body : ::String, "TemplateBody",
      query: {key: "TemplateBody", kind: :scalar}

    # The URL of a file that contains the template body. The URL must point
    # to a template (maximum size: 1 MB) that is located in an Amazon S3
    # bucket or a Systems Manager document. The location for an Amazon S3
    # bucket must start with `https://`. S3 static website URLs are not
    # supported.
    #
    # Conditional: You must specify only one of the following parameters:
    # `TemplateBody` or `TemplateURL`—or set `UsePreviousTemplate` to
    # true.
    member template_url : ::String, "TemplateURL",
      query: {key: "TemplateURL", kind: :scalar}

    # Use the existing template that's associated with the StackSet that
    # you're updating.
    #
    # Conditional: You must specify only one of the following parameters:
    # `TemplateBody` or `TemplateURL`—or set `UsePreviousTemplate` to
    # true.
    member use_previous_template : ::Bool, "UsePreviousTemplate",
      query: {key: "UsePreviousTemplate", kind: :scalar}

    # A list of input parameters for the StackSet template.
    member parameters : ::Array(AWS::CloudFormation::Parameter), "Parameters",
      query: {key: "Parameters", kind: :list}

    # In some cases, you must explicitly acknowledge that your stack
    # template contains certain capabilities in order for CloudFormation to
    # update the StackSet and its associated stack instances.
    #
    # - `CAPABILITY_IAM` and `CAPABILITY_NAMED_IAM` Some stack templates
    #   might include resources that can affect permissions in your Amazon
    #   Web Services account, for example, by creating new IAM users. For
    #   those stacks sets, you must explicitly acknowledge this by
    #   specifying one of these capabilities. The following IAM resources
    #   require you to specify either the `CAPABILITY_IAM` or
    #   `CAPABILITY_NAMED_IAM` capability. If you have IAM resources, you
    #   can specify either capability.
    # - If you have IAM resources with custom names, you *must* specify
    #   `CAPABILITY_NAMED_IAM`.
    # - If you don't specify either of these capabilities, CloudFormation
    #   returns an `InsufficientCapabilities` error.
    #
    # If your stack template contains these resources, we recommend that you
    # review all permissions associated with them and edit their permissions
    # if necessary.
    #
    # - [AWS::IAM::AccessKey](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-accesskey.html)
    # - [AWS::IAM::Group](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-group.html)
    # - [AWS::IAM::InstanceProfile](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-instanceprofile.html)
    # - [AWS::IAM::Policy](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-policy.html)
    # - [AWS::IAM::Role](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-role.html)
    # - [AWS::IAM::User](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-user.html)
    # - [AWS::IAM::UserToGroupAddition](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-usertogroupaddition.html)
    #
    # For more information, see [Acknowledging IAM resources in
    # CloudFormation
    # templates](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities).
    #
    # `CAPABILITY_AUTO_EXPAND`
    #
    # Some templates reference macros. If your StackSet template references
    # one or more macros, you must update the StackSet directly from the
    # processed template, without first reviewing the resulting changes in a
    # change set. To update the StackSet directly, you must acknowledge this
    # capability. For more information, see [Perform custom processing on
    # CloudFormation templates with template
    # macros](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/template-macros.html).
    #
    # **Important:**
    #
    # With service-managed permissions, CloudFormation can process macros,
    # nested stacks, and transforms in your StackSet template only when you
    # provide a custom execution role template. (Macros include the
    # [AWS::Include](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-include.html)
    # and
    # [AWS::Serverless](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-serverless.html)
    # transforms, which are macros hosted by CloudFormation.) The default
    # service-managed execution role can't provision them: if you reference
    # a macro in your template, the StackSet operation fails even when you
    # specify this capability.
    #
    # To use macros, nested stacks, or transforms with service-managed
    # permissions, specify a custom execution role template in
    # `ExecutionRoleTemplateBody` or `ExecutionRoleTemplateUrl`, and specify
    # both `CAPABILITY_NAMED_IAM` and `CAPABILITY_AUTO_EXPAND`.
    member capabilities : ::Array((AWS::CloudFormation::Capability | ::String)), "Capabilities",
      query: {key: "Capabilities", kind: :list}

    # The key-value pairs to associate with this StackSet and the stacks
    # created from it. CloudFormation also propagates these tags to
    # supported resources that are created in the stacks. You can specify a
    # maximum number of 50 tags.
    #
    # If you specify tags for this parameter, those tags replace any list of
    # tags that are currently associated with this StackSet. This means:
    #
    # - If you don't specify this parameter, CloudFormation doesn't modify
    #   the stack's tags.
    # - If you specify *any* tags using this parameter, you must specify
    #   *all* the tags that you want associated with this StackSet, even
    #   tags you've specified before (for example, when creating the
    #   StackSet or during a previous update of the StackSet.). Any tags
    #   that you don't include in the updated list of tags are removed from
    #   the StackSet, and therefore from the stacks and resources as well.
    # - If you specify an empty value, CloudFormation removes all currently
    #   associated tags.
    #
    # If you specify new tags as part of an `UpdateStackSet` action,
    # CloudFormation checks to see if you have the required IAM permission
    # to tag resources. If you omit tags that are currently associated with
    # the StackSet from the list of tags you specify, CloudFormation assumes
    # that you want to remove those tags from the StackSet, and checks to
    # see if you have permission to untag resources. If you don't have the
    # necessary permission(s), the entire `UpdateStackSet` action fails with
    # an `access denied` error, and the StackSet is not updated.
    member tags : ::Array(AWS::CloudFormation::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # Preferences for how CloudFormation performs this StackSet operation.
    member operation_preferences : AWS::CloudFormation::StackSetOperationPreferences, "OperationPreferences",
      query: {key: "OperationPreferences", kind: :nested}

    # [Self-managed permissions] The Amazon Resource Name (ARN) of the IAM
    # role to use to update this StackSet.
    #
    # Specify an IAM role only if you are using customized administrator
    # roles to control which users or groups can manage specific StackSets
    # within the same administrator account. For more information, see
    # [Grant self-managed
    # permissions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html)
    # in the *CloudFormation User Guide*.
    #
    # If you specified a customized administrator role when you created the
    # StackSet, you must specify a customized administrator role, even if it
    # is the same customized administrator role used with this StackSet
    # previously.
    member administration_role_arn : ::String, "AdministrationRoleARN",
      query: {key: "AdministrationRoleARN", kind: :scalar}

    # The name of the IAM execution role that CloudFormation uses for
    # StackSet operations in your target accounts.
    #
    # [Self-managed permissions] The name of the IAM execution role to use
    # to update the stack set. If you do not specify an execution role,
    # CloudFormation uses the `AWSCloudFormationStackSetExecutionRole` role
    # for the StackSet operation. Specify an IAM role only if you are using
    # customized execution roles to control which stack resources users and
    # groups can include in their StackSets.
    #
    # If you specify a customized execution role, CloudFormation uses that
    # role to update the stack. If you do not specify a customized execution
    # role, CloudFormation performs the update using the role previously
    # associated with the StackSet, so long as you have permissions to
    # perform operations on the StackSet.
    #
    # [Service-managed permissions] Set this name when you use custom
    # execution roles. The role that your custom execution role template
    # provisions in your target accounts must have this same name, and the
    # name must begin with `stacksets-exec-custom-`. You don't need to
    # specify this parameter if an execution role name is already configured
    # for the StackSet and you aren't changing it.
    member execution_role_name : ::String, "ExecutionRoleName",
      query: {key: "ExecutionRoleName", kind: :scalar}

    # [Service-managed permissions] The Organizations accounts in which to
    # update associated stack instances.
    #
    # To update all the stack instances associated with this StackSet, do
    # not specify `DeploymentTargets` or `Regions`.
    #
    # If the StackSet update includes changes to the template (that is, if
    # `TemplateBody` or `TemplateURL` is specified), or the `Parameters`,
    # CloudFormation marks all stack instances with a status of `OUTDATED`
    # prior to updating the stack instances in the specified accounts and
    # Amazon Web Services Regions. If the StackSet update doesn't include
    # changes to the template or parameters, CloudFormation updates the
    # stack instances in the specified accounts and Regions, while leaving
    # all other stack instances with their existing stack instance status.
    member deployment_targets : AWS::CloudFormation::DeploymentTargets, "DeploymentTargets",
      query: {key: "DeploymentTargets", kind: :nested}

    # Describes how the IAM roles required for StackSet operations are
    # created. You cannot modify `PermissionModel` if there are stack
    # instances associated with your stack set.
    #
    # - With `self-managed` permissions, you must create the administrator
    #   and execution roles required to deploy to target accounts. For more
    #   information, see [Grant self-managed
    #   permissions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html).
    # - With `service-managed` permissions, StackSets automatically creates
    #   the IAM roles required to deploy to accounts managed by
    #   Organizations. For more information, see [Activate trusted access
    #   for StackSets with
    #   Organizations](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-activate-trusted-access.html).
    member permission_model : (AWS::CloudFormation::PermissionModels | ::String), "PermissionModel",
      query: {key: "PermissionModel", kind: :scalar}

    # [Service-managed permissions] Describes whether StackSets
    # automatically deploys to Organizations accounts that are added to a
    # target organization or organizational unit (OU). For more information,
    # see [Enable or disable automatic deployments for StackSets in
    # Organizations](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-manage-auto-deployment.html)
    # in the *CloudFormation User Guide*.
    #
    # If you specify `AutoDeployment`, don't specify `DeploymentTargets` or
    # `Regions`.
    member auto_deployment : AWS::CloudFormation::AutoDeployment, "AutoDeployment",
      query: {key: "AutoDeployment", kind: :nested}

    # The unique ID for this StackSet operation.
    #
    # The operation ID also functions as an idempotency token, to ensure
    # that CloudFormation performs the StackSet operation only once, even if
    # you retry the request multiple times. You might retry StackSet
    # operation requests to ensure that CloudFormation successfully received
    # them.
    #
    # If you don't specify an operation ID, CloudFormation generates one
    # automatically.
    #
    # Repeating this StackSet operation with a new operation ID retries all
    # stack instances whose status is `OUTDATED`.
    member operation_id : ::String, "OperationId",
      query: {key: "OperationId", kind: :scalar}

    # [Self-managed permissions] The accounts in which to update associated
    # stack instances. If you specify accounts, you must also specify the
    # Amazon Web Services Regions in which to update StackSet instances.
    #
    # To update *all* the stack instances associated with this StackSet,
    # don't specify the `Accounts` or `Regions` properties.
    #
    # If the StackSet update includes changes to the template (that is, if
    # the `TemplateBody` or `TemplateURL` properties are specified), or the
    # `Parameters` property, CloudFormation marks all stack instances with a
    # status of `OUTDATED` prior to updating the stack instances in the
    # specified accounts and Amazon Web Services Regions. If the StackSet
    # update does not include changes to the template or parameters,
    # CloudFormation updates the stack instances in the specified accounts
    # and Amazon Web Services Regions, while leaving all other stack
    # instances with their existing stack instance status.
    member accounts : ::Array(::String), "Accounts",
      query: {key: "Accounts", kind: :list}

    # The Amazon Web Services Regions in which to update associated stack
    # instances. If you specify Regions, you must also specify accounts in
    # which to update StackSet instances.
    #
    # To update *all* the stack instances associated with this StackSet, do
    # not specify the `Accounts` or `Regions` properties.
    #
    # If the StackSet update includes changes to the template (that is, if
    # the `TemplateBody` or `TemplateURL` properties are specified), or the
    # `Parameters` property, CloudFormation marks all stack instances with a
    # status of `OUTDATED` prior to updating the stack instances in the
    # specified accounts and Regions. If the StackSet update does not
    # include changes to the template or parameters, CloudFormation updates
    # the stack instances in the specified accounts and Regions, while
    # leaving all other stack instances with their existing stack instance
    # status.
    member regions : ::Array(::String), "Regions",
      query: {key: "Regions", kind: :list}

    # [Service-managed permissions] Specifies whether you are acting as an
    # account administrator in the organization's management account or as a
    # delegated administrator in a member account.
    #
    # By default, `SELF` is specified. Use `SELF` for StackSets with
    # self-managed permissions.
    #
    # - If you are signed in to the management account, specify `SELF`.
    # - If you are signed in to a delegated administrator account, specify
    #   `DELEGATED_ADMIN`. Your Amazon Web Services account must be
    #   registered as a delegated administrator in the management account.
    #   For more information, see [Register a delegated
    #   administrator](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html)
    #   in the *CloudFormation User Guide*.
    member call_as : (AWS::CloudFormation::CallAs | ::String), "CallAs",
      query: {key: "CallAs", kind: :scalar}

    # Describes whether CloudFormation performs non-conflicting operations
    # concurrently and queues conflicting operations.
    member managed_execution : AWS::CloudFormation::ManagedExecution, "ManagedExecution",
      query: {key: "ManagedExecution", kind: :nested}

    # The body of the template that creates or updates a custom execution
    # role in target accounts. This parameter applies only when the
    # permissions model is `SERVICE_MANAGED`.
    #
    # Conditional: Specify either `ExecutionRoleTemplateBody` or
    # `ExecutionRoleTemplateUrl`, but not both. If you don't specify either,
    # CloudFormation uses the default service-managed execution role in
    # target accounts.
    member execution_role_template_body : ::String, "ExecutionRoleTemplateBody",
      query: {key: "ExecutionRoleTemplateBody", kind: :scalar}

    # The URL of an Amazon S3 object that contains the template that creates
    # or updates a custom execution role in target accounts. This parameter
    # applies only when the permissions model is `SERVICE_MANAGED`.
    #
    # Conditional: Specify either `ExecutionRoleTemplateBody` or
    # `ExecutionRoleTemplateUrl`, but not both. If you don't specify either,
    # CloudFormation uses the default service-managed execution role in
    # target accounts.
    member execution_role_template_url : ::String, "ExecutionRoleTemplateUrl",
      query: {key: "ExecutionRoleTemplateUrl", kind: :scalar}

    # Specifies whether CloudFormation uses the default service-managed
    # execution role instead of a custom execution role in target accounts.
    # If you set this to `true`, CloudFormation ignores any custom execution
    # role template specified in `ExecutionRoleTemplateBody` or
    # `ExecutionRoleTemplateUrl`.
    member use_admin_execution_role : ::Bool, "UseAdminExecutionRole",
      query: {key: "UseAdminExecutionRole", kind: :scalar}

    # The name of the Amazon S3 bucket that stores the execution role stack
    # template body. CloudFormation uses this bucket only when you specify a
    # custom execution role template.
    member stack_set_output_bucket : ::String, "StackSetOutputBucket",
      query: {key: "StackSetOutputBucket", kind: :scalar}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @operation_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateStackSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique ID for this StackSet operation.
    member operation_id : ::String, "OperationId",
      xml_read: {name: "OperationId", kind: :read_text}

    define_shape_methods
  end

  class UpdateTerminationProtectionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # Whether to enable termination protection on the specified stack.
    member enable_termination_protection : ::Bool, "EnableTerminationProtection", required: true,
      query: {key: "EnableTerminationProtection", kind: :scalar}

    # **Required.**
    # The name or unique ID of the stack for which you want to set
    # termination protection.
    member stack_name : ::String, "StackName", required: true,
      query: {key: "StackName", kind: :scalar}

    define_shape_methods
  end

  class UpdateTerminationProtectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique ID of the stack.
    member stack_id : ::String, "StackId",
      xml_read: {name: "StackId", kind: :read_text}

    define_shape_methods
  end

  # The input for ValidateTemplate action.
  class ValidateTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Structure that contains the template body with a minimum length of 1
    # byte and a maximum length of 51,200 bytes.
    #
    # Conditional: You must pass `TemplateURL` or `TemplateBody`. If both
    # are passed, only `TemplateBody` is used.
    member template_body : ::String, "TemplateBody",
      query: {key: "TemplateBody", kind: :scalar}

    # The URL of a file that contains the template body. The URL must point
    # to a template (max size: 1 MB) that is located in an Amazon S3 bucket
    # or a Systems Manager document. The location for an Amazon S3 bucket
    # must start with `https://`.
    #
    # Conditional: You must pass `TemplateURL` or `TemplateBody`. If both
    # are passed, only `TemplateBody` is used.
    member template_url : ::String, "TemplateURL",
      query: {key: "TemplateURL", kind: :scalar}

    define_shape_methods
  end

  # The output for ValidateTemplate action.
  class ValidateTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of `TemplateParameter` structures.
    member parameters : ::Array(AWS::CloudFormation::TemplateParameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    # The description found within the template.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The capabilities found within the template. If your template contains
    # IAM resources, you must specify the CAPABILITY_IAM or
    # CAPABILITY_NAMED_IAM value for this parameter when you use the
    # CreateStack or UpdateStack actions with your template; otherwise,
    # those actions return an InsufficientCapabilities error.
    #
    # For more information, see [Acknowledging IAM resources in
    # CloudFormation
    # templates](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities).
    member capabilities : ::Array((AWS::CloudFormation::Capability | ::String)), "Capabilities",
      xml_read: {name: "Capabilities", kind: :list, elem: :enum}

    # The list of resources that generated the values in the `Capabilities`
    # response element.
    member capabilities_reason : ::String, "CapabilitiesReason",
      xml_read: {name: "CapabilitiesReason", kind: :read_text}

    # A list of the transforms that are declared in the template.
    member declared_transforms : ::Array(::String), "DeclaredTransforms",
      xml_read: {name: "DeclaredTransforms", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The request isn't valid. For example, the type policy document doesn't
  # meet the requirements for PutTypePolicy.
  class ValidationException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::ValidationStatus, ValidationStatus,
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::VersionBump, VersionBump,
    {Major, "MAJOR", ""},
    {Minor, "MINOR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::Visibility, Visibility,
    {Public, "PUBLIC", ""},
    {Private, "PRIVATE", ""},
    {Org, "ORG", ""},
  )

  # The warnings generated for a specific resource for this generated
  # template.
  class WarningDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The type of this warning. For more information, see [Resolve
    # write-only
    # properties](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/generate-IaC-write-only-properties.html)
    # in the *CloudFormation User Guide*.
    #
    # - `MUTUALLY_EXCLUSIVE_PROPERTIES` - The resource requires
    #   mutually-exclusive write-only properties. The IaC generator selects
    #   one set of mutually exclusive properties and converts the included
    #   properties into parameters. The parameter names have a suffix
    #   `OneOf` and the parameter descriptions indicate that the
    #   corresponding property can be replaced with other exclusive
    #   properties.
    # - `UNSUPPORTED_PROPERTIES` - Unsupported properties are present in the
    #   resource. One example of unsupported properties would be a required
    #   write-only property that is an array, because a parameter cannot be
    #   an array. Another example is an optional write-only property.
    # - `MUTUALLY_EXCLUSIVE_TYPES` - One or more required write-only
    #   properties are found in the resource, and the type of that property
    #   can be any of several types.
    #
    # **Note:**
    #
    # Currently the resource and property reference documentation does not
    # indicate if a property uses a type of `oneOf` or `anyOf`. You need to
    # look at the resource provider schema.
    member type_ : (AWS::CloudFormation::WarningType | ::String), "Type",
      xml_read: {name: "Type", kind: :enum}

    # The properties of the resource that are impacted by this warning.
    member properties : ::Array(AWS::CloudFormation::WarningProperty), "Properties",
      xml_read: {name: "Properties", kind: :list, elem: :struct}

    define_shape_methods
  end

  # A specific property that is impacted by a warning.
  class WarningProperty
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The path of the property. For example, if this is for the `S3Bucket`
    # member of the `Code` property, the property path would be
    # `Code/S3Bucket`.
    member property_path : ::String, "PropertyPath",
      xml_read: {name: "PropertyPath", kind: :read_text}

    # If `true`, the specified property is required.
    member required : ::Bool, "Required",
      xml_read: {name: "Required", kind: :read_bool}

    # The description of the property from the resource provider schema.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudFormation::WarningType, WarningType,
    {MutuallyExclusiveProperties, "MUTUALLY_EXCLUSIVE_PROPERTIES", ""},
    {UnsupportedProperties, "UNSUPPORTED_PROPERTIES", ""},
    {MutuallyExclusiveTypes, "MUTUALLY_EXCLUSIVE_TYPES", ""},
    {ExcludedProperties, "EXCLUDED_PROPERTIES", ""},
    {ExcludedResources, "EXCLUDED_RESOURCES", ""},
  )

  # Contains any warnings returned by the `GetTemplateSummary` API action.
  class Warnings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of all of the unrecognized resource types. This is only
    # returned if the `TemplateSummaryConfig` parameter has the
    # `TreatUnrecognizedResourceTypesAsWarning` configuration set to `True`.
    member unrecognized_resource_types : ::Array(::String), "UnrecognizedResourceTypes",
      xml_read: {name: "UnrecognizedResourceTypes", kind: :list, elem: :read_text}

    define_shape_methods
  end
end
