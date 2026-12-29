require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SWF
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("SimpleWorkflowService", "swf", "1.0", config, sdk_id: "SWF")
    end

    # Returns the number of closed workflow executions within the given
    # domain that meet the specified filtering criteria.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `tagFilter.tag`: String constraint. The
    #   key is `swf:tagFilter.tag`.
    # - `typeFilter.name`: String constraint. The key is
    #   `swf:typeFilter.name`.
    # - `typeFilter.version`: String constraint. The key is
    #   `swf:typeFilter.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation count_closed_workflow_executions, "CountClosedWorkflowExecutions", ::AWS::SWF::CountClosedWorkflowExecutionsRequest, ::AWS::SWF::WorkflowExecutionCount,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Returns the number of open workflow executions within the given domain
    # that meet the specified filtering criteria.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `tagFilter.tag`: String constraint. The
    #   key is `swf:tagFilter.tag`.
    # - `typeFilter.name`: String constraint. The key is
    #   `swf:typeFilter.name`.
    # - `typeFilter.version`: String constraint. The key is
    #   `swf:typeFilter.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation count_open_workflow_executions, "CountOpenWorkflowExecutions", ::AWS::SWF::CountOpenWorkflowExecutionsRequest, ::AWS::SWF::WorkflowExecutionCount,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Returns the estimated number of activity tasks in the specified task
    # list. The count returned is an approximation and isn't guaranteed to
    # be exact. If you specify a task list that no activity task was ever
    # scheduled in then `0` is returned.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the `taskList.name` parameter by using a `Condition`
    #   element with the `swf:taskList.name` key to allow the action to
    #   access only certain task lists.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation count_pending_activity_tasks, "CountPendingActivityTasks", ::AWS::SWF::CountPendingActivityTasksRequest, ::AWS::SWF::PendingTaskCount,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Returns the estimated number of decision tasks in the specified task
    # list. The count returned is an approximation and isn't guaranteed to
    # be exact. If you specify a task list that no decision task was ever
    # scheduled in then `0` is returned.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the `taskList.name` parameter by using a `Condition`
    #   element with the `swf:taskList.name` key to allow the action to
    #   access only certain task lists.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation count_pending_decision_tasks, "CountPendingDecisionTasks", ::AWS::SWF::CountPendingDecisionTasksRequest, ::AWS::SWF::PendingTaskCount,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Deletes the specified *activity type*.
    #
    # Note: Prior to deletion, activity types must first be **deprecated**.
    #
    # After an activity type has been deleted, you cannot schedule new
    # activities of that type. Activities that started before the type was
    # deleted will continue to run.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `activityType.name`: String constraint.
    #   The key is `swf:activityType.name`.
    # - `activityType.version`: String constraint. The key is
    #   `swf:activityType.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation delete_activity_type, "DeleteActivityType", ::AWS::SWF::DeleteActivityTypeRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, TypeNotDeprecatedFault, UnknownResourceFault]

    # Deletes the specified *workflow type*.
    #
    # Note: Prior to deletion, workflow types must first be **deprecated**.
    #
    # After a workflow type has been deleted, you cannot create new
    # executions of that type. Executions that started before the type was
    # deleted will continue to run.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `workflowType.name`: String constraint.
    #   The key is `swf:workflowType.name`.
    # - `workflowType.version`: String constraint. The key is
    #   `swf:workflowType.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation delete_workflow_type, "DeleteWorkflowType", ::AWS::SWF::DeleteWorkflowTypeRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, TypeNotDeprecatedFault, UnknownResourceFault]

    # Deprecates the specified *activity type*. After an activity type has
    # been deprecated, you cannot create new tasks of that activity type.
    # Tasks of this type that were scheduled before the type was deprecated
    # continue to run.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `activityType.name`: String constraint.
    #   The key is `swf:activityType.name`.
    # - `activityType.version`: String constraint. The key is
    #   `swf:activityType.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation deprecate_activity_type, "DeprecateActivityType", ::AWS::SWF::DeprecateActivityTypeRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, TypeDeprecatedFault, UnknownResourceFault]

    # Deprecates the specified domain. After a domain has been deprecated it
    # cannot be used to create new workflow executions or register new
    # types. However, you can still use visibility actions on this domain.
    # Deprecating a domain also deprecates all activity and workflow types
    # registered in the domain. Executions that were started before the
    # domain was deprecated continues to run.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation deprecate_domain, "DeprecateDomain", ::AWS::SWF::DeprecateDomainRequest, nil, return_type: Nil,
      errors: [DomainDeprecatedFault, OperationNotPermittedFault, UnknownResourceFault]

    # Deprecates the specified *workflow type*. After a workflow type has
    # been deprecated, you cannot create new executions of that type.
    # Executions that were started before the type was deprecated continues
    # to run. A deprecated workflow type may still be used when calling
    # visibility actions.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `workflowType.name`: String constraint.
    #   The key is `swf:workflowType.name`.
    # - `workflowType.version`: String constraint. The key is
    #   `swf:workflowType.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation deprecate_workflow_type, "DeprecateWorkflowType", ::AWS::SWF::DeprecateWorkflowTypeRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, TypeDeprecatedFault, UnknownResourceFault]

    # Returns information about the specified activity type. This includes
    # configuration settings provided when the type was registered and other
    # general information about the type.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `activityType.name`: String constraint.
    #   The key is `swf:activityType.name`.
    # - `activityType.version`: String constraint. The key is
    #   `swf:activityType.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation describe_activity_type, "DescribeActivityType", ::AWS::SWF::DescribeActivityTypeRequest, ::AWS::SWF::ActivityTypeDetail,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Returns information about the specified domain, including description
    # and status.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation describe_domain, "DescribeDomain", ::AWS::SWF::DescribeDomainRequest, ::AWS::SWF::DomainDetail,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Returns information about the specified workflow execution including
    # its type and some statistics.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation describe_workflow_execution, "DescribeWorkflowExecution", ::AWS::SWF::DescribeWorkflowExecutionRequest, ::AWS::SWF::WorkflowExecutionDetail,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Returns information about the specified *workflow type*. This includes
    # configuration settings specified when the type was registered and
    # other information such as creation date, current status, etc.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `workflowType.name`: String constraint.
    #   The key is `swf:workflowType.name`.
    # - `workflowType.version`: String constraint. The key is
    #   `swf:workflowType.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation describe_workflow_type, "DescribeWorkflowType", ::AWS::SWF::DescribeWorkflowTypeRequest, ::AWS::SWF::WorkflowTypeDetail,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Returns the history of the specified workflow execution. The results
    # may be split into multiple pages. To retrieve subsequent pages, make
    # the call again using the `nextPageToken` returned by the initial call.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation get_workflow_execution_history, "GetWorkflowExecutionHistory", ::AWS::SWF::GetWorkflowExecutionHistoryRequest, ::AWS::SWF::History,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Returns information about all activities registered in the specified
    # domain that match the specified name and registration status. The
    # result includes information like creation date, current status of the
    # activity, etc. The results may be split into multiple pages. To
    # retrieve subsequent pages, make the call again using the
    # `nextPageToken` returned by the initial call.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation list_activity_types, "ListActivityTypes", ::AWS::SWF::ListActivityTypesRequest, ::AWS::SWF::ActivityTypeInfos,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Returns a list of closed workflow executions in the specified domain
    # that meet the filtering criteria. The results may be split into
    # multiple pages. To retrieve subsequent pages, make the call again
    # using the nextPageToken returned by the initial call.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `tagFilter.tag`: String constraint. The
    #   key is `swf:tagFilter.tag`.
    # - `typeFilter.name`: String constraint. The key is
    #   `swf:typeFilter.name`.
    # - `typeFilter.version`: String constraint. The key is
    #   `swf:typeFilter.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation list_closed_workflow_executions, "ListClosedWorkflowExecutions", ::AWS::SWF::ListClosedWorkflowExecutionsRequest, ::AWS::SWF::WorkflowExecutionInfos,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Returns the list of domains registered in the account. The results may
    # be split into multiple pages. To retrieve subsequent pages, make the
    # call again using the nextPageToken returned by the initial call.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains. The element must be set to
    #   `arn:aws:swf::AccountID:domain/*`, where *AccountID* is the account
    #   ID, with no dashes.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation list_domains, "ListDomains", ::AWS::SWF::ListDomainsRequest, ::AWS::SWF::DomainInfos,
      errors: [OperationNotPermittedFault]

    # Returns a list of open workflow executions in the specified domain
    # that meet the filtering criteria. The results may be split into
    # multiple pages. To retrieve subsequent pages, make the call again
    # using the nextPageToken returned by the initial call.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `tagFilter.tag`: String constraint. The
    #   key is `swf:tagFilter.tag`.
    # - `typeFilter.name`: String constraint. The key is
    #   `swf:typeFilter.name`.
    # - `typeFilter.version`: String constraint. The key is
    #   `swf:typeFilter.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation list_open_workflow_executions, "ListOpenWorkflowExecutions", ::AWS::SWF::ListOpenWorkflowExecutionsRequest, ::AWS::SWF::WorkflowExecutionInfos,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # List tags for a given domain.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SWF::ListTagsForResourceRequest, ::AWS::SWF::ListTagsForResourceResponse,
      errors: [LimitExceededFault, OperationNotPermittedFault, UnknownResourceFault]

    # Returns information about workflow types in the specified domain. The
    # results may be split into multiple pages that can be retrieved by
    # making the call repeatedly.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation list_workflow_types, "ListWorkflowTypes", ::AWS::SWF::ListWorkflowTypesRequest, ::AWS::SWF::WorkflowTypeInfos,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Used by workers to get an ActivityTask from the specified activity
    # `taskList`. This initiates a long poll, where the service holds the
    # HTTP connection open and responds as soon as a task becomes available.
    # The maximum time the service holds on to the request before responding
    # is 60 seconds. If no task is available within 60 seconds, the poll
    # returns an empty result. An empty result, in this context, means that
    # an ActivityTask is returned, but that the value of taskToken is an
    # empty string. If a task is returned, the worker should use its type to
    # identify and process it correctly.
    #
    # **Important:**
    #
    # Workers should set their client side socket timeout to at least 70
    # seconds (10 seconds higher than the maximum time service may hold the
    # poll request).
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the `taskList.name` parameter by using a `Condition`
    #   element with the `swf:taskList.name` key to allow the action to
    #   access only certain task lists.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation poll_for_activity_task, "PollForActivityTask", ::AWS::SWF::PollForActivityTaskRequest, ::AWS::SWF::ActivityTask,
      errors: [LimitExceededFault, OperationNotPermittedFault, UnknownResourceFault]

    # Used by deciders to get a DecisionTask from the specified decision
    # `taskList`. A decision task may be returned for any open workflow
    # execution that is using the specified task list. The task includes a
    # paginated view of the history of the workflow execution. The decider
    # should use the workflow type and the history to determine how to
    # properly handle the task.
    #
    # This action initiates a long poll, where the service holds the HTTP
    # connection open and responds as soon a task becomes available. If no
    # decision task is available in the specified task list before the
    # timeout of 60 seconds expires, an empty result is returned. An empty
    # result, in this context, means that a DecisionTask is returned, but
    # that the value of taskToken is an empty string.
    #
    # **Important:**
    #
    # Deciders should set their client side socket timeout to at least 70
    # seconds (10 seconds higher than the timeout).
    #
    # **Important:**
    #
    # Because the number of workflow history events for a single workflow
    # execution might be very large, the result returned might be split up
    # across a number of pages. To retrieve subsequent pages, make
    # additional calls to `PollForDecisionTask` using the `nextPageToken`
    # returned by the initial call. Note that you do *not* call
    # `GetWorkflowExecutionHistory` with this `nextPageToken`. Instead, call
    # `PollForDecisionTask` again.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the `taskList.name` parameter by using a `Condition`
    #   element with the `swf:taskList.name` key to allow the action to
    #   access only certain task lists.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation poll_for_decision_task, "PollForDecisionTask", ::AWS::SWF::PollForDecisionTaskRequest, ::AWS::SWF::DecisionTask,
      errors: [LimitExceededFault, OperationNotPermittedFault, UnknownResourceFault]

    # Used by activity workers to report to the service that the
    # ActivityTask represented by the specified `taskToken` is still making
    # progress. The worker can also specify details of the progress, for
    # example percent complete, using the `details` parameter. This action
    # can also be used by the worker as a mechanism to check if cancellation
    # is being requested for the activity task. If a cancellation is being
    # attempted for the specified task, then the boolean `cancelRequested`
    # flag returned by the service is set to `true`.
    #
    # This action resets the `taskHeartbeatTimeout` clock. The
    # `taskHeartbeatTimeout` is specified in RegisterActivityType.
    #
    # This action doesn't in itself create an event in the workflow
    # execution history. However, if the task times out, the workflow
    # execution history contains a `ActivityTaskTimedOut` event that
    # contains the information from the last heartbeat generated by the
    # activity worker.
    #
    # **Note:**
    #
    # The `taskStartToCloseTimeout` of an activity type is the maximum
    # duration of an activity task, regardless of the number of
    # RecordActivityTaskHeartbeat requests received. The
    # `taskStartToCloseTimeout` is also specified in RegisterActivityType.
    #
    # **Note:**
    #
    # This operation is only useful for long-lived activities to report
    # liveliness of the task and to determine if a cancellation is being
    # attempted.
    #
    # **Important:**
    #
    # If the `cancelRequested` flag returns `true`, a cancellation is being
    # attempted. If the worker can cancel the activity, it should respond
    # with RespondActivityTaskCanceled. Otherwise, it should ignore the
    # cancellation request.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation record_activity_task_heartbeat, "RecordActivityTaskHeartbeat", ::AWS::SWF::RecordActivityTaskHeartbeatRequest, ::AWS::SWF::ActivityTaskStatus,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Registers a new *activity type* along with its configuration settings
    # in the specified domain.
    #
    # **Important:**
    #
    # A `TypeAlreadyExists` fault is returned if the type already exists in
    # the domain. You cannot change any configuration settings of the type
    # after its registration, and it must be registered as a new version.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `defaultTaskList.name`: String
    #   constraint. The key is `swf:defaultTaskList.name`.
    # - `name`: String constraint. The key is `swf:name`.
    # - `version`: String constraint. The key is `swf:version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation register_activity_type, "RegisterActivityType", ::AWS::SWF::RegisterActivityTypeRequest, nil, return_type: Nil,
      errors: [LimitExceededFault, OperationNotPermittedFault, TypeAlreadyExistsFault, UnknownResourceFault]

    # Registers a new domain.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - You cannot use an IAM policy to control domain access for this
    #   action. The name of the domain being registered is available as the
    #   resource of this action.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation register_domain, "RegisterDomain", ::AWS::SWF::RegisterDomainRequest, nil, return_type: Nil,
      errors: [DomainAlreadyExistsFault, LimitExceededFault, OperationNotPermittedFault, TooManyTagsFault]

    # Registers a new *workflow type* and its configuration settings in the
    # specified domain.
    #
    # The retention period for the workflow history is set by the
    # RegisterDomain action.
    #
    # **Important:**
    #
    # If the type already exists, then a `TypeAlreadyExists` fault is
    # returned. You cannot change the configuration settings of a workflow
    # type once it is registered and it must be registered as a new version.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `defaultTaskList.name`: String
    #   constraint. The key is `swf:defaultTaskList.name`.
    # - `name`: String constraint. The key is `swf:name`.
    # - `version`: String constraint. The key is `swf:version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation register_workflow_type, "RegisterWorkflowType", ::AWS::SWF::RegisterWorkflowTypeRequest, nil, return_type: Nil,
      errors: [LimitExceededFault, OperationNotPermittedFault, TypeAlreadyExistsFault, UnknownResourceFault]

    # Records a `WorkflowExecutionCancelRequested` event in the currently
    # running workflow execution identified by the given domain, workflowId,
    # and runId. This logically requests the cancellation of the workflow
    # execution as a whole. It is up to the decider to take appropriate
    # actions when it receives an execution history with this event.
    #
    # **Note:**
    #
    # If the runId isn't specified, the `WorkflowExecutionCancelRequested`
    # event is recorded in the history of the current open workflow
    # execution with the specified workflowId in the domain.
    #
    # **Note:**
    #
    # Because this action allows the workflow to properly clean up and
    # gracefully close, it should be used instead of
    # TerminateWorkflowExecution when possible.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation request_cancel_workflow_execution, "RequestCancelWorkflowExecution", ::AWS::SWF::RequestCancelWorkflowExecutionRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Used by workers to tell the service that the ActivityTask identified
    # by the `taskToken` was successfully canceled. Additional `details` can
    # be provided using the `details` argument.
    #
    # These `details` (if provided) appear in the `ActivityTaskCanceled`
    # event added to the workflow history.
    #
    # **Important:**
    #
    # Only use this operation if the `canceled` flag of a
    # RecordActivityTaskHeartbeat request returns `true` and if the activity
    # can be safely undone or abandoned.
    #
    # A task is considered open from the time that it is scheduled until it
    # is closed. Therefore a task is reported as open while a worker is
    # processing it. A task is closed after it has been specified in a call
    # to RespondActivityTaskCompleted, RespondActivityTaskCanceled,
    # RespondActivityTaskFailed, or the task has [timed
    # out](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dg-basic.html#swf-dev-timeout-types).
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation respond_activity_task_canceled, "RespondActivityTaskCanceled", ::AWS::SWF::RespondActivityTaskCanceledRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Used by workers to tell the service that the ActivityTask identified
    # by the `taskToken` completed successfully with a `result` (if
    # provided). The `result` appears in the `ActivityTaskCompleted` event
    # in the workflow history.
    #
    # **Important:**
    #
    # If the requested task doesn't complete successfully, use
    # RespondActivityTaskFailed instead. If the worker finds that the task
    # is canceled through the `canceled` flag returned by
    # RecordActivityTaskHeartbeat, it should cancel the task, clean up and
    # then call RespondActivityTaskCanceled.
    #
    # A task is considered open from the time that it is scheduled until it
    # is closed. Therefore a task is reported as open while a worker is
    # processing it. A task is closed after it has been specified in a call
    # to RespondActivityTaskCompleted, RespondActivityTaskCanceled,
    # RespondActivityTaskFailed, or the task has [timed
    # out](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dg-basic.html#swf-dev-timeout-types).
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation respond_activity_task_completed, "RespondActivityTaskCompleted", ::AWS::SWF::RespondActivityTaskCompletedRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Used by workers to tell the service that the ActivityTask identified
    # by the `taskToken` has failed with `reason` (if specified). The
    # `reason` and `details` appear in the `ActivityTaskFailed` event added
    # to the workflow history.
    #
    # A task is considered open from the time that it is scheduled until it
    # is closed. Therefore a task is reported as open while a worker is
    # processing it. A task is closed after it has been specified in a call
    # to RespondActivityTaskCompleted, RespondActivityTaskCanceled,
    # RespondActivityTaskFailed, or the task has [timed
    # out](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dg-basic.html#swf-dev-timeout-types).
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation respond_activity_task_failed, "RespondActivityTaskFailed", ::AWS::SWF::RespondActivityTaskFailedRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Used by deciders to tell the service that the DecisionTask identified
    # by the `taskToken` has successfully completed. The `decisions`
    # argument specifies the list of decisions made while processing the
    # task.
    #
    # A `DecisionTaskCompleted` event is added to the workflow history. The
    # `executionContext` specified is attached to the event in the workflow
    # execution history.
    #
    # **Access Control**
    #
    # If an IAM policy grants permission to use
    # `RespondDecisionTaskCompleted`, it can express permissions for the
    # list of decisions in the `decisions` parameter. Each of the decisions
    # has one or more parameters, much like a regular API call. To allow for
    # policies to be as readable as possible, you can express permissions on
    # decisions as if they were actual API calls, including applying
    # conditions to some parameters. For more information, see [Using IAM to
    # Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation respond_decision_task_completed, "RespondDecisionTaskCompleted", ::AWS::SWF::RespondDecisionTaskCompletedRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Records a `WorkflowExecutionSignaled` event in the workflow execution
    # history and creates a decision task for the workflow execution
    # identified by the given domain, workflowId and runId. The event is
    # recorded with the specified user defined signalName and input (if
    # provided).
    #
    # **Note:**
    #
    # If a runId isn't specified, then the `WorkflowExecutionSignaled` event
    # is recorded in the history of the current open workflow with the
    # matching workflowId in the domain.
    #
    # **Note:**
    #
    # If the specified workflow execution isn't open, this method fails with
    # `UnknownResource`.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation signal_workflow_execution, "SignalWorkflowExecution", ::AWS::SWF::SignalWorkflowExecutionRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Starts an execution of the workflow type in the specified domain using
    # the provided `workflowId` and input data.
    #
    # This action returns the newly started workflow execution.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `tagList.member.0`: The key is
    #   `swf:tagList.member.0`.
    # - `tagList.member.1`: The key is `swf:tagList.member.1`.
    # - `tagList.member.2`: The key is `swf:tagList.member.2`.
    # - `tagList.member.3`: The key is `swf:tagList.member.3`.
    # - `tagList.member.4`: The key is `swf:tagList.member.4`.
    # - `taskList`: String constraint. The key is `swf:taskList.name`.
    # - `workflowType.name`: String constraint. The key is
    #   `swf:workflowType.name`.
    # - `workflowType.version`: String constraint. The key is
    #   `swf:workflowType.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation start_workflow_execution, "StartWorkflowExecution", ::AWS::SWF::StartWorkflowExecutionRequest, ::AWS::SWF::Run,
      errors: [DefaultUndefinedFault, LimitExceededFault, OperationNotPermittedFault, TypeDeprecatedFault, UnknownResourceFault, WorkflowExecutionAlreadyStartedFault]

    # Add a tag to a Amazon SWF domain.
    #
    # **Note:**
    #
    # Amazon SWF supports a maximum of 50 tags per resource.
    json_operation tag_resource, "TagResource", ::AWS::SWF::TagResourceRequest, nil, return_type: Nil,
      errors: [LimitExceededFault, OperationNotPermittedFault, TooManyTagsFault, UnknownResourceFault]

    # Records a `WorkflowExecutionTerminated` event and forces closure of
    # the workflow execution identified by the given domain, runId, and
    # workflowId. The child policy, registered with the workflow type or
    # specified when starting this execution, is applied to any open child
    # workflow executions of this workflow execution.
    #
    # **Important:**
    #
    # If the identified workflow execution was in progress, it is terminated
    # immediately.
    #
    # **Note:**
    #
    # If a runId isn't specified, then the `WorkflowExecutionTerminated`
    # event is recorded in the history of the current open workflow with the
    # matching workflowId in the domain.
    #
    # **Note:**
    #
    # You should consider using RequestCancelWorkflowExecution action
    # instead because it allows the workflow to gracefully close while
    # TerminateWorkflowExecution doesn't.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation terminate_workflow_execution, "TerminateWorkflowExecution", ::AWS::SWF::TerminateWorkflowExecutionRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, UnknownResourceFault]

    # Undeprecates a previously deprecated *activity type*. After an
    # activity type has been undeprecated, you can create new tasks of that
    # activity type.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `activityType.name`: String constraint.
    #   The key is `swf:activityType.name`.
    # - `activityType.version`: String constraint. The key is
    #   `swf:activityType.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation undeprecate_activity_type, "UndeprecateActivityType", ::AWS::SWF::UndeprecateActivityTypeRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, TypeAlreadyExistsFault, UnknownResourceFault]

    # Undeprecates a previously deprecated domain. After a domain has been
    # undeprecated it can be used to create new workflow executions or
    # register new types.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - You cannot use an IAM policy to constrain this action's parameters.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation undeprecate_domain, "UndeprecateDomain", ::AWS::SWF::UndeprecateDomainRequest, nil, return_type: Nil,
      errors: [DomainAlreadyExistsFault, OperationNotPermittedFault, UnknownResourceFault]

    # Undeprecates a previously deprecated *workflow type*. After a workflow
    # type has been undeprecated, you can create new executions of that
    # type.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not exactly reflect recent updates and changes.
    #
    # **Access Control**
    #
    # You can use IAM policies to control this action's access to Amazon SWF
    # resources as follows:
    #
    # - Use a `Resource` element with the domain name to limit the action to
    #   only specified domains.
    # - Use an `Action` element to allow or deny permission to call this
    #   action.
    # - Constrain the following parameters by using a `Condition` element
    #   with the appropriate keys. `workflowType.name`: String constraint.
    #   The key is `swf:workflowType.name`.
    # - `workflowType.version`: String constraint. The key is
    #   `swf:workflowType.version`.
    #
    # If the caller doesn't have sufficient permissions to invoke the
    # action, or the parameter values fall outside the specified
    # constraints, the action fails. The associated event attribute's
    # `cause` parameter is set to `OPERATION_NOT_PERMITTED`. For details and
    # example IAM policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    json_operation undeprecate_workflow_type, "UndeprecateWorkflowType", ::AWS::SWF::UndeprecateWorkflowTypeRequest, nil, return_type: Nil,
      errors: [OperationNotPermittedFault, TypeAlreadyExistsFault, UnknownResourceFault]

    # Remove a tag from a Amazon SWF domain.
    json_operation untag_resource, "UntagResource", ::AWS::SWF::UntagResourceRequest, nil, return_type: Nil,
      errors: [LimitExceededFault, OperationNotPermittedFault, UnknownResourceFault]

    def get_workflow_execution_history_pages(input : GetWorkflowExecutionHistoryRequest) : ::Iterator(History)
      Paginators::GetWorkflowExecutionHistory.new(self, input)
    end

    define_kwargs_overload(:get_workflow_execution_history_pages, GetWorkflowExecutionHistoryRequest, ::Iterator(History))

    def get_workflow_execution_history_each_item(input : GetWorkflowExecutionHistoryRequest) : ::Iterator(HistoryEvent)
      get_workflow_execution_history_pages(input).flat_map do |page|
        page.events || ::Array(HistoryEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_workflow_execution_history_each_item, GetWorkflowExecutionHistoryRequest, ::Iterator(HistoryEvent))

    def list_activity_types_pages(input : ListActivityTypesRequest) : ::Iterator(ActivityTypeInfos)
      Paginators::ListActivityTypes.new(self, input)
    end

    define_kwargs_overload(:list_activity_types_pages, ListActivityTypesRequest, ::Iterator(ActivityTypeInfos))

    def list_activity_types_each_item(input : ListActivityTypesRequest) : ::Iterator(ActivityTypeInfo)
      list_activity_types_pages(input).flat_map do |page|
        page.type_infos || ::Array(ActivityTypeInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_activity_types_each_item, ListActivityTypesRequest, ::Iterator(ActivityTypeInfo))

    def list_closed_workflow_executions_pages(input : ListClosedWorkflowExecutionsRequest) : ::Iterator(WorkflowExecutionInfos)
      Paginators::ListClosedWorkflowExecutions.new(self, input)
    end

    define_kwargs_overload(:list_closed_workflow_executions_pages, ListClosedWorkflowExecutionsRequest, ::Iterator(WorkflowExecutionInfos))

    def list_closed_workflow_executions_each_item(input : ListClosedWorkflowExecutionsRequest) : ::Iterator(WorkflowExecutionInfo)
      list_closed_workflow_executions_pages(input).flat_map do |page|
        page.execution_infos || ::Array(WorkflowExecutionInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_closed_workflow_executions_each_item, ListClosedWorkflowExecutionsRequest, ::Iterator(WorkflowExecutionInfo))

    def list_domains_pages(input : ListDomainsRequest) : ::Iterator(DomainInfos)
      Paginators::ListDomains.new(self, input)
    end

    define_kwargs_overload(:list_domains_pages, ListDomainsRequest, ::Iterator(DomainInfos))

    def list_domains_each_item(input : ListDomainsRequest) : ::Iterator(DomainInfo)
      list_domains_pages(input).flat_map do |page|
        page.domain_infos || ::Array(DomainInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domains_each_item, ListDomainsRequest, ::Iterator(DomainInfo))

    def list_open_workflow_executions_pages(input : ListOpenWorkflowExecutionsRequest) : ::Iterator(WorkflowExecutionInfos)
      Paginators::ListOpenWorkflowExecutions.new(self, input)
    end

    define_kwargs_overload(:list_open_workflow_executions_pages, ListOpenWorkflowExecutionsRequest, ::Iterator(WorkflowExecutionInfos))

    def list_open_workflow_executions_each_item(input : ListOpenWorkflowExecutionsRequest) : ::Iterator(WorkflowExecutionInfo)
      list_open_workflow_executions_pages(input).flat_map do |page|
        page.execution_infos || ::Array(WorkflowExecutionInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_open_workflow_executions_each_item, ListOpenWorkflowExecutionsRequest, ::Iterator(WorkflowExecutionInfo))

    def list_workflow_types_pages(input : ListWorkflowTypesRequest) : ::Iterator(WorkflowTypeInfos)
      Paginators::ListWorkflowTypes.new(self, input)
    end

    define_kwargs_overload(:list_workflow_types_pages, ListWorkflowTypesRequest, ::Iterator(WorkflowTypeInfos))

    def list_workflow_types_each_item(input : ListWorkflowTypesRequest) : ::Iterator(WorkflowTypeInfo)
      list_workflow_types_pages(input).flat_map do |page|
        page.type_infos || ::Array(WorkflowTypeInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_types_each_item, ListWorkflowTypesRequest, ::Iterator(WorkflowTypeInfo))

    def poll_for_decision_task_pages(input : PollForDecisionTaskRequest) : ::Iterator(DecisionTask)
      Paginators::PollForDecisionTask.new(self, input)
    end

    define_kwargs_overload(:poll_for_decision_task_pages, PollForDecisionTaskRequest, ::Iterator(DecisionTask))

    def poll_for_decision_task_each_item(input : PollForDecisionTaskRequest) : ::Iterator(HistoryEvent)
      poll_for_decision_task_pages(input).flat_map do |page|
        page.events || ::Array(HistoryEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:poll_for_decision_task_each_item, PollForDecisionTaskRequest, ::Iterator(HistoryEvent))
    OPERATIONS = {
      {name: :count_closed_workflow_executions, input: CountClosedWorkflowExecutionsRequest, output: WorkflowExecutionCount, kind: :request},
      {name: :count_open_workflow_executions, input: CountOpenWorkflowExecutionsRequest, output: WorkflowExecutionCount, kind: :request},
      {name: :count_pending_activity_tasks, input: CountPendingActivityTasksRequest, output: PendingTaskCount, kind: :request},
      {name: :count_pending_decision_tasks, input: CountPendingDecisionTasksRequest, output: PendingTaskCount, kind: :request},
      {name: :delete_activity_type, input: DeleteActivityTypeRequest, output: Nil, kind: :request},
      {name: :delete_workflow_type, input: DeleteWorkflowTypeRequest, output: Nil, kind: :request},
      {name: :deprecate_activity_type, input: DeprecateActivityTypeRequest, output: Nil, kind: :request},
      {name: :deprecate_domain, input: DeprecateDomainRequest, output: Nil, kind: :request},
      {name: :deprecate_workflow_type, input: DeprecateWorkflowTypeRequest, output: Nil, kind: :request},
      {name: :describe_activity_type, input: DescribeActivityTypeRequest, output: ActivityTypeDetail, kind: :request},
      {name: :describe_domain, input: DescribeDomainRequest, output: DomainDetail, kind: :request},
      {name: :describe_workflow_execution, input: DescribeWorkflowExecutionRequest, output: WorkflowExecutionDetail, kind: :request},
      {name: :describe_workflow_type, input: DescribeWorkflowTypeRequest, output: WorkflowTypeDetail, kind: :request},
      {name: :get_workflow_execution_history, input: GetWorkflowExecutionHistoryRequest, output: History, kind: :request},
      {name: :list_activity_types, input: ListActivityTypesRequest, output: ActivityTypeInfos, kind: :request},
      {name: :list_closed_workflow_executions, input: ListClosedWorkflowExecutionsRequest, output: WorkflowExecutionInfos, kind: :request},
      {name: :list_domains, input: ListDomainsRequest, output: DomainInfos, kind: :request},
      {name: :list_open_workflow_executions, input: ListOpenWorkflowExecutionsRequest, output: WorkflowExecutionInfos, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_workflow_types, input: ListWorkflowTypesRequest, output: WorkflowTypeInfos, kind: :request},
      {name: :poll_for_activity_task, input: PollForActivityTaskRequest, output: ActivityTask, kind: :request},
      {name: :poll_for_decision_task, input: PollForDecisionTaskRequest, output: DecisionTask, kind: :request},
      {name: :record_activity_task_heartbeat, input: RecordActivityTaskHeartbeatRequest, output: ActivityTaskStatus, kind: :request},
      {name: :register_activity_type, input: RegisterActivityTypeRequest, output: Nil, kind: :request},
      {name: :register_domain, input: RegisterDomainRequest, output: Nil, kind: :request},
      {name: :register_workflow_type, input: RegisterWorkflowTypeRequest, output: Nil, kind: :request},
      {name: :request_cancel_workflow_execution, input: RequestCancelWorkflowExecutionRequest, output: Nil, kind: :request},
      {name: :respond_activity_task_canceled, input: RespondActivityTaskCanceledRequest, output: Nil, kind: :request},
      {name: :respond_activity_task_completed, input: RespondActivityTaskCompletedRequest, output: Nil, kind: :request},
      {name: :respond_activity_task_failed, input: RespondActivityTaskFailedRequest, output: Nil, kind: :request},
      {name: :respond_decision_task_completed, input: RespondDecisionTaskCompletedRequest, output: Nil, kind: :request},
      {name: :signal_workflow_execution, input: SignalWorkflowExecutionRequest, output: Nil, kind: :request},
      {name: :start_workflow_execution, input: StartWorkflowExecutionRequest, output: Run, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :terminate_workflow_execution, input: TerminateWorkflowExecutionRequest, output: Nil, kind: :request},
      {name: :undeprecate_activity_type, input: UndeprecateActivityTypeRequest, output: Nil, kind: :request},
      {name: :undeprecate_domain, input: UndeprecateDomainRequest, output: Nil, kind: :request},
      {name: :undeprecate_workflow_type, input: UndeprecateWorkflowTypeRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
    }
  end
end
